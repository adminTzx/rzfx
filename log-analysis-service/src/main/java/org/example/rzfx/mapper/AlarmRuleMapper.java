package org.example.rzfx.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;
import org.example.rzfx.entity.AlarmRule;

/**
 * 告警规则Mapper
 */
@Mapper
public interface AlarmRuleMapper extends BaseMapper<AlarmRule> {
}

