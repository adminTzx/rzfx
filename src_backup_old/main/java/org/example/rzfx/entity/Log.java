package org.example.rzfx.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 日志实体
 */
@Data
@TableName("log")
public class Log implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    /**
     * 日志ID
     */
    @TableId(type = IdType.AUTO)
    private Long id;
    
    /**
     * 采集源ID
     */
    private Long sourceId;
    
    /**
     * 日志时间戳
     */
    private LocalDateTime timestamp;
    
    /**
     * 日志级别(DEBUG/INFO/WARN/ERROR)
     */
    private String logLevel;
    
    /**
     * 所属系统
     */
    private String systemType;
    
    /**
     * 原始内容
     */
    private String content;
    
    /**
     * 提取字段JSON
     */
    private String fields;
    
    /**
     * 内容+时间戳hash去重
     */
    private String uniqueHash;
    
    /**
     * 入库时间
     */
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;
}

