package org.example.rzfx.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;
import org.example.rzfx.entity.Alarm;

/**
 * 告警记录Mapper
 */
@Mapper
public interface AlarmMapper extends BaseMapper<Alarm> {
}

