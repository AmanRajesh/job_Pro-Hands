package com.ProHands.job_Pro_Hands.core.entity;

import jakarta.persistence.*;
import lombok.*;
import java.time.OffsetDateTime;
import java.util.UUID;

@Entity
@Table(name = "job_benefits")
@Getter @Setter
@NoArgsConstructor @AllArgsConstructor
public class JobBenefits {

    @Id
    @Column(name = "job_id")
    private UUID jobId;

    @OneToOne
    @MapsId
    @JoinColumn(name = "job_id")
    private Job job;

    @Column(name = "accommodation_provided", nullable = false)
    private Boolean accommodationProvided = false;

    @Column(name = "food_provided", nullable = false)
    private Boolean foodProvided = false;

    @Column(name = "transport_provided", nullable = false)
    private Boolean transportProvided = false;

    @Column(name = "uniform_provided", nullable = false)
    private Boolean uniformProvided = false;

    @Column(name = "insurance_provided", nullable = false)
    private Boolean insuranceProvided = false;

    @Column(name = "pf_provided", nullable = false)
    private Boolean pfProvided = false;

    @Column(name = "esi_provided", nullable = false)
    private Boolean esiProvided = false;

    @Column(name = "created_at", nullable = false)
    private OffsetDateTime createdAt;

    @Column(name = "updated_at", nullable = false)
    private OffsetDateTime updatedAt;
}