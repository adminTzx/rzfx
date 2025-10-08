package org.example.rzfx.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;
import org.example.rzfx.entity.OpLog;

/**
 * 操作日志Mapper
 */
@Mapper
public interface OpLogMapper extends BaseMapper<OpLog> {
}

