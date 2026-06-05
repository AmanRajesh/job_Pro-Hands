package com.ProHands.job_Pro_Hands.core.dto;

import lombok.Data;
import java.time.LocalDate;

@Data
public class WorkDetailsDTO {
    private Integer workingHoursPerDay;
    private Integer weeklyOffs;
    private Boolean immediateJoining ;
    private LocalDate joiningDate;
}