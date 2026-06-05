package com.ProHands.job_Pro_Hands.masterdata.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SkillSpecializationDTO {
    private Long specializationId;
    private String specializationName;
}