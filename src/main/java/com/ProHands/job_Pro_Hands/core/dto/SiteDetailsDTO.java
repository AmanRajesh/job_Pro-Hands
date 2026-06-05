package com.ProHands.job_Pro_Hands.core.dto;

import lombok.Data;

@Data
public class SiteDetailsDTO {
    private Boolean toolsProvided;
    private Boolean ownToolsRequired;
    private Boolean fieldWork ;
    private Boolean siteWork ;
    private Boolean heavyLiftingRequired ;
    private Boolean travelRequired ;
    private Boolean safetyEquipmentProvided ;
}