package org.example.rzfx.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 采集监控实体
 */
@Data
@TableName("collect_monitor")
public class CollectMonitor implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    /**
     * 主键
     */
    @TableId(type = IdType.AUTO)
    private Long id;
    
    /**
     * 采集源ID
     */
    private Long sourceId;
    
    /**
     * 成功条数
     */
    private Integer successCount;
    
    /**
     * 失败条数
     */
    private Integer failCount;
    
    /**
     * 最后采集时间
     */
    private LocalDateTime lastCollectTime;
    
    /**
     * 最近心跳
     */
    private LocalDateTime lastHeartbeat;
    
    /**
     * 错误信息
     */
    private String errorMsg;
    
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

