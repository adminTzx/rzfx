package org.example.rzfx.dto;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * 日志导出DTO
 */
@Data
public class LogExportDTO {
    
    /**
     * 开始时间
     */
    private LocalDateTime startTime;
    
    /**
     * 结束时间
     */
    private LocalDateTime endTime;
    
    /**
     * 日志级别
     */
    private String logLevel;
    
    /**
     * 系统类型
     */
    private String systemType;
    
    /**
     * 关键字
     */
    private String keyword;
    
    /**
     * 导出格式（csv/excel）
     */
    private String format = "csv";
}

