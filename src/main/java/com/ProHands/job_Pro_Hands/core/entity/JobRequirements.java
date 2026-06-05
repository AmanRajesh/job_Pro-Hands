package com.ProHands.job_Pro_Hands.core.entity;

import com.ProHands.job_Pro_Hands.common.GenderPreference;
import jakarta.persistence.*;
import lombok.*;
import java.time.OffsetDateTime;
import java.util.UUID;

@Entity
@Table(name = "job_requirements")
@Getter @Setter
@NoArgsConstructor @AllArgsConstructor
public class JobRequirements {

    @Id
    @Column(name = "job_id")
    private UUID jobId;

    @OneToOne
    @MapsId
    @JoinColumn(name = "job_id")
    private Job job;

    @Column(name = "min_age")
    private Integer minAge;

    @Column(name = "max_age")
    private Integer maxAge;

    @Column(name = "education_required", length = 100)
    private String educationRequired;

    @Enumerated(EnumType.STRING)
    @Column(name = "gender_preference", length = 20)
    private GenderPreference genderPreference;

    @Column(name = "physically_fit_required", nullable = false)
    private Boolean physicallyFitRequired = false;

    @Column(name = "created_at", nullable = false)
    private OffsetDateTime createdAt;

    @Column(name = "updated_at", nullable = false)
    private OffsetDateTime updatedAt;
}