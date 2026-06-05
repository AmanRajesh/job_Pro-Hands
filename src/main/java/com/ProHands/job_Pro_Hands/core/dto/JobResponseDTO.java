package com.ProHands.job_Pro_Hands.core.dto;

import com.ProHands.job_Pro_Hands.common.*;
import lombok.Data;
import java.math.BigDecimal;
import java.util.UUID;

@Data
public class JobResponseDTO {
    private UUID jobId;
    private String title;
    private String category;
    private String subCategory;
    private String shortDescription;
    private Double latitude;
    private Double longitude;
    private SalaryType salaryType;
    private BigDecimal minSalary;
    private BigDecimal maxSalary;
    private EmploymentType employmentType;
    private ShiftType shiftType;
    private Integer openings;
}