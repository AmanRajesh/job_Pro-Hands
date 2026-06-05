package com.ProHands.job_Pro_Hands.core.dto;

import lombok.Data;
import java.util.List;
import java.util.UUID;

@Data
public class JobSearchFilterDTO {
    private Double latitude;
    private Double longitude;
    private Double radiusInKm;

    // Relational and Scalar Filters (All Optional)
    private UUID providerId;
    private List<Long> mandatorySkillIds;
    private List<Long> preferredSkillIds;
    private List<Long> languageIds;
    private Boolean foodProvided;
    private Boolean accommodationProvided;
}