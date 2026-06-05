package com.ProHands.job_Pro_Hands.core.dto;

import com.ProHands.job_Pro_Hands.common.GenderPreference;
import lombok.Data;

@Data
public class RequirementsDTO {
    private Integer minAge;
    private Integer maxAge;
    private String educationRequired;
    private GenderPreference genderPreference;
    private Boolean physicallyFitRequired ;
}