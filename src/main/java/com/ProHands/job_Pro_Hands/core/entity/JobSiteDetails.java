package com.ProHands.job_Pro_Hands.core.entity;

import jakarta.persistence.*;
import lombok.*;
import java.time.OffsetDateTime;
import java.util.UUID;

@Entity
@Table(name = "job_site_details")
@Getter @Setter
@NoArgsConstructor @AllArgsConstructor
public class JobSiteDetails {

    @Id
    @Column(name = "job_id")
    private UUID jobId;

    @OneToOne
    @MapsId
    @JoinColumn(name = "job_id")
    private Job job;

    @Column(name = "tools_provided", nullable = false)
    private Boolean toolsProvided = false;

    @Column(name = "own_tools_required", nullable = false)
    private Boolean ownToolsRequired = false;

    @Column(name = "field_work", nullable = false)
    private Boolean fieldWork = false;

    @Column(name = "site_work", nullable = false)
    private Boolean siteWork = false;

    @Column(name = "heavy_lifting_required", nullable = false)
    private Boolean heavyLiftingRequired = false;

    @Column(name = "travel_required", nullable = false)
    private Boolean travelRequired = false;

    @Column(name = "safety_equipment_provided", nullable = false)
    private Boolean safetyEquipmentProvided = false;

    @Column(name = "created_at", nullable = false)
    private OffsetDateTime createdAt;

    @Column(name = "updated_at", nullable = false)
    private OffsetDateTime updatedAt;
}