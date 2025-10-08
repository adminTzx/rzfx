package org.example.rzfx.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 告警规则实体
 */
@Data
@TableName("alarm_rule")
public class AlarmRule implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    /**
     * 规则ID
     */
    @TableId(type = IdType.AUTO)
    private Long id;
    
    /**
     * 规则名称
     */
    private String ruleName;
    
    /**
     * 触发条件JSON
     */
    private String conditionJson;
    
    /**
     * 是否启用（1-启用,0-禁用）
     */
    private Integer enabled;
    
    /**
     * 通知邮箱，多个用逗号分隔
     */
    private String notifyEmail;
    
    /**
     * 规则描述
     */
    private String description;
    
    /**
     * 逻辑删除(0-未删除,1-已删除)
     */
    @TableLogic
    private Integer deleted;
    
    /**
     * 创建时间
     */
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;
    
    /**
     * 更新时间
     */
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}

