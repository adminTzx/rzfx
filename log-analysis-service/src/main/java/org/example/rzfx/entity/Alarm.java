package org.example.rzfx.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 告警记录实体
 */
@Data
@TableName("alarm")
public class Alarm implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    /**
     * 告警ID
     */
    @TableId(type = IdType.AUTO)
    private Long id;
    
    /**
     * 规则ID
     */
    private Long ruleId;
    
    /**
     * 规则名称
     */
    private String ruleName;
    
    /**
     * 触发日志数量
     */
    private Integer logCount;
    
    /**
     * 告警内容详情
     */
    private String alarmContent;
    
    /**
     * 发生时间
     */
    private LocalDateTime alarmTime;
    
    /**
     * 状态（0-未处理/1-已处理）
     */
    private Integer status;
    
    /**
     * 处理人ID
     */
    private Long handlerId;
    
    /**
     * 处理人姓名（非数据库字段）
     */
    @TableField(exist = false)
    private String handlerName;
    
    /**
     * 处理时间
     */
    private LocalDateTime handleTime;
    
    /**
     * 处理备注
     */
    private String remark;
    
    /**
     * 创建时间
     */
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;
}

