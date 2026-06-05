package com.ProHands.job_Pro_Hands.masterdata.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SkillResponseDTO {
    private Long skillId;
    private String skillName;

    // This is the magic line that creates the nested JSON array!
    private List<SkillSpecializationDTO> specializations;
}