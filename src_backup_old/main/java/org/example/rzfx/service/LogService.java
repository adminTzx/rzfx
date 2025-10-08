package org.example.rzfx.service;

import cn.hutool.core.util.StrUtil;
import cn.hutool.crypto.digest.MD5;
import com.alibaba.fastjson.JSON;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.example.rzfx.dto.LogQueryDTO;
import org.example.rzfx.dto.LogStatDTO;
import org.example.rzfx.dto.PageResult;
import org.example.rzfx.entity.Log;
import org.example.rzfx.mapper.LogMapper;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Service;
import javax.annotation.Resource;
import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;

/**
 * 日志服务
 */
@Service
public class LogService extends ServiceImpl<LogMapper, Log> {
    
    @Resource
    private RedisTemplate<String, Object> redisTemplate;
    
    @Resource
    private RedisService redisService;
    
    @Resource
    private LogMapper logMapper;
    
    /**
     * 查询日志（带缓存）
     */
    public PageResult<Log> queryLogs(LogQueryDTO queryDTO) {
        // 生成缓存key
        String cacheKey = "log:query:" + MD5.create().digestHex(JSON.toJSONString(queryDTO));
        
        // 尝试从缓存获取
        Object cached = redisTemplate.opsForValue().get(cacheKey);
        if (cached != null) {
            return (PageResult<Log>) cached;
        }
        
        // 构建查询条件
        LambdaQueryWrapper<Log> wrapper = new LambdaQueryWrapper<>();
        
        if (queryDTO.getStartTime() != null) {
            wrapper.ge(Log::getTimestamp, queryDTO.getStartTime());
        }
        if (queryDTO.getEndTime() != null) {
            wrapper.le(Log::getTimestamp, queryDTO.getEndTime());
        }
        if (StrUtil.isNotBlank(queryDTO.getLogLevel())) {
            wrapper.eq(Log::getLogLevel, queryDTO.getLogLevel());
        }
        if (StrUtil.isNotBlank(queryDTO.getSystemType())) {
            wrapper.eq(Log::getSystemType, queryDTO.getSystemType());
        }
        if (queryDTO.getSourceId() != null) {
            wrapper.eq(Log::getSourceId, queryDTO.getSourceId());
        }
        if (StrUtil.isNotBlank(queryDTO.getKeyword())) {
            wrapper.like(Log::getContent, queryDTO.getKeyword());
        }
        
        // 排序
        if ("asc".equalsIgnoreCase(queryDTO.getOrderDirection())) {
            wrapper.orderByAsc(Log::getTimestamp);
        } else {
            wrapper.orderByDesc(Log::getTimestamp);
        }
        
        // 分页查询
        Page<Log> page = new Page<>(queryDTO.getPageNum(), queryDTO.getPageSize());
        IPage<Log> result = this.page(page, wrapper);
        
        PageResult<Log> pageResult = new PageResult<>(
            queryDTO.getPageNum(),
            queryDTO.getPageSize(),
            result.getTotal(),
            result.getRecords()
        );
        
        // 缓存结果（1小时）
        redisTemplate.opsForValue().set(cacheKey, pageResult, 1, TimeUnit.HOURS);
        
        return pageResult;
    }
    
    /**
     * 保存日志（带去重）
     */
    public void saveLog(Log log) {
        // 生成唯一hash
        String uniqueHash = MD5.create().digestHex(log.getContent() + log.getTimestamp());
        log.setUniqueHash(uniqueHash);
        
        // 检查是否已存在
        LambdaQueryWrapper<Log> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(Log::getUniqueHash, uniqueHash);
        if (this.count(wrapper) > 0) {
            // 日志已存在，忽略
            return;
        }
        
        this.save(log);
    }
    
    /**
     * 统计日志
     */
    public LogStatDTO statLogs(LocalDateTime startTime, LocalDateTime endTime) {
        LogStatDTO statDTO = new LogStatDTO();
        
        String startTimeStr = startTime.toString();
        String endTimeStr = endTime.toString();
        
        // 日志级别分布
        List<Map<String, Object>> levelDist = logMapper.statLogLevelDistribution(startTimeStr, endTimeStr);
        Map<String, Long> levelMap = levelDist.stream()
            .collect(Collectors.toMap(
                m -> (String) m.get("logLevel"),
                m -> ((Number) m.get("count")).longValue()
            ));
        statDTO.setLevelDistribution(levelMap);
        
        // 系统类型分布
        List<Map<String, Object>> systemDist = logMapper.statSystemDistribution(startTimeStr, endTimeStr);
        Map<String, Long> systemMap = systemDist.stream()
            .collect(Collectors.toMap(
                m -> (String) m.get("systemType"),
                m -> ((Number) m.get("count")).longValue()
            ));
        statDTO.setSystemDistribution(systemMap);
        
        // 日志量趋势
        List<Map<String, Object>> trendData = logMapper.statLogTrend(startTimeStr, endTimeStr);
        List<LogStatDTO.TimeSeriesItem> trendList = trendData.stream()
            .map(m -> {
                LogStatDTO.TimeSeriesItem item = new LogStatDTO.TimeSeriesItem();
                item.setTime((String) m.get("time"));
                item.setCount(((Number) m.get("count")).longValue());
                return item;
            })
            .collect(Collectors.toList());
        statDTO.setLogTrend(trendList);
        
        // 总日志数和错误日志数
        LambdaQueryWrapper<Log> totalWrapper = new LambdaQueryWrapper<>();
        totalWrapper.ge(Log::getTimestamp, startTime).le(Log::getTimestamp, endTime);
        statDTO.setTotalCount(this.count(totalWrapper));
        
        LambdaQueryWrapper<Log> errorWrapper = new LambdaQueryWrapper<>();
        errorWrapper.ge(Log::getTimestamp, startTime).le(Log::getTimestamp, endTime)
                   .eq(Log::getLogLevel, "ERROR");
        statDTO.setErrorCount(this.count(errorWrapper));
        
        return statDTO;
    }
    
    /**
     * 删除过期日志
     */
    public void deleteExpiredLogs(int retentionDays) {
        LocalDateTime expireTime = LocalDateTime.now().minusDays(retentionDays);
        LambdaQueryWrapper<Log> wrapper = new LambdaQueryWrapper<>();
        wrapper.lt(Log::getCreateTime, expireTime);
        this.remove(wrapper);
    }
}

