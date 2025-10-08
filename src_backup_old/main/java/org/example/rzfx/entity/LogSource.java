package org.example.rzfx.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 日志采集源实体
 */
@Data
@TableName("log_source")
public class LogSource implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    /**
     * 采集源ID
     */
    @TableId(type = IdType.AUTO)
    private Long id;
    
    /**
     * 采集源名称
     */
    private String sourceName;
    
    /**
     * 类型（file-文件/network-网络）
     */
    private String sourceType;
    
    /**
     * 配置参数JSON
     */
    private String config;
    
    /**
     * 状态（1-启用,0-禁用）
     */
    private Integer status;
    
    /**
     * 文件断点偏移量
     */
    private Long lastOffset;
    
    /**
     * 最后心跳时间
     */
    private LocalDateTime lastHeartbeat;
    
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

