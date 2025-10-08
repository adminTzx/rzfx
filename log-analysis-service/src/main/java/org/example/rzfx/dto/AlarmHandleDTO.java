package org.example.rzfx.dto;

import lombok.Data;
import javax.validation.constraints.NotNull;

/**
 * 告警处理DTO
 */
@Data
public class AlarmHandleDTO {
    
    @NotNull(message = "告警ID不能为空")
    private Long alarmId;
    
    /**
     * 处理备注
     */
    private String remark;
}

