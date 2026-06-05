package com.ProHands.job_Pro_Hands.core.entity;

import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.util.UUID;

@Entity
@Table(name = "job_work_details")
@Getter @Setter
@NoArgsConstructor @AllArgsConstructor
public class JobWorkDetails {

    @Id
    @Column(name = "job_id")
    private UUID jobId;

    @OneToOne
    @MapsId
    @JoinColumn(name = "job_id")
    private Job job;

    @Column(name = "working_hours_per_day")
    private Integer workingHoursPerDay;

    @Column(name = "weekly_offs")
    private Integer weeklyOffs;

    @Column(name = "immediate_joining", nullable = false)
    private Boolean immediateJoining = false;

    @Column(name = "joining_date")
    private LocalDate joiningDate;

    @Column(name = "created_at", nullable = false)
    private OffsetDateTime createdAt;

    @Column(name = "updated_at", nullable = false)
    private OffsetDateTime updatedAt;
}