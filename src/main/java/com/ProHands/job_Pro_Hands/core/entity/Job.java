package com.ProHands.job_Pro_Hands.core.entity;

import com.ProHands.job_Pro_Hands.common.*;
import com.ProHands.job_Pro_Hands.masterdata.entity.Language;
import com.ProHands.job_Pro_Hands.masterdata.entity.Skill;
import com.ProHands.job_Pro_Hands.masterdata.entity.SkillSpecialization;
import jakarta.persistence.*;
import lombok.*;
import org.locationtech.jts.geom.Point;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.util.HashSet;
import java.util.Set;
import java.util.UUID;

@Entity
@Table(name = "jobs")
@Getter @Setter
@NoArgsConstructor @AllArgsConstructor
public class Job {

    @Id
    @Column(name = "job_id")
    private UUID jobId;

    @Column(name = "provider_id", nullable = false)
    private UUID providerId;

    @Column(columnDefinition = "geography(Point, 4326)", nullable = false)
    private Point location;

    @Enumerated(EnumType.STRING)
    @Column(name = "provider_type", nullable = false)
    private ProviderType providerType;

    @Column(nullable = false, length = 150)
    private String title;

    @Column(nullable = false, length = 100)
    private String category;

    @Column(name = "sub_category", length = 100)
    private String subCategory;

    @Column(nullable = false, columnDefinition = "TEXT")
    private String description;

    @Column(name = "short_description", length = 500)
    private String shortDescription;

    @Enumerated(EnumType.STRING)
    @Column(name = "salary_type", nullable = false)
    private SalaryType salaryType;

    @Column(name = "min_salary", nullable = false)
    private BigDecimal minSalary;

    @Column(name = "max_salary")
    private BigDecimal maxSalary;

    @Column(name = "overtime_available", nullable = false)
    private Boolean overtimeAvailable = false;

    @Column(name = "overtime_rate")
    private BigDecimal overtimeRate;

    @Enumerated(EnumType.STRING)
    @Column(name = "employment_type", nullable = false)
    private EmploymentType employmentType;

    @Column(nullable = false)
    private Integer openings;

    @Column(name = "experience_required_months", nullable = false)
    private Integer experienceRequiredMonths;

    @Enumerated(EnumType.STRING)
    @Column(name = "shift_type", nullable = false)
    private ShiftType shiftType;

    @Column(name = "application_deadline", nullable = false)
    private LocalDate applicationDeadline;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private JobStatus status;

    @Column(name = "expires_at")
    private OffsetDateTime expiresAt;

    @Version
    @Column(nullable = false)
    private Long version;

    @Column(name = "created_at", nullable = false, updatable = false)
    private OffsetDateTime createdAt;

    @Column(name = "updated_at", nullable = false)
    private OffsetDateTime updatedAt;

    @Column(name = "created_by")
    private UUID createdBy;

    @Column(name = "updated_by")
    private UUID updatedBy;
    @Column(name = "deleted_at")
    private OffsetDateTime deletedAt;
    // --- Master Data Relationships ---

    // 1. Mandatory Skills (Filtered from job_skills table)
    @ManyToMany
    @JoinTable(
            name = "job_skills",
            joinColumns = @JoinColumn(name = "job_id"),
            inverseJoinColumns = @JoinColumn(name = "skill_id")
    )
    @org.hibernate.annotations.SQLJoinTableRestriction("mandatory = true")
    private Set<Skill> mandatorySkills = new HashSet<>();

    // 2. Preferred Skills (Filtered from job_skills table)
    @ManyToMany
    @JoinTable(
            name = "job_skills",
            joinColumns = @JoinColumn(name = "job_id"),
            inverseJoinColumns = @JoinColumn(name = "skill_id")
    )
    @org.hibernate.annotations.SQLJoinTableRestriction("mandatory = false")
    private Set<Skill> preferredSkills = new HashSet<>();

    // 3. Languages
    @ManyToMany
    @JoinTable(
            name = "job_languages",
            joinColumns = @JoinColumn(name = "job_id"),
            inverseJoinColumns = @JoinColumn(name = "language_id")
    )
    private Set<Language> languages = new HashSet<>();
    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(
            name = "job_mandatory_specializations",
            joinColumns = @JoinColumn(name = "job_id"),
            inverseJoinColumns = @JoinColumn(name = "specialization_id")
    )
    private Set<SkillSpecialization> mandatorySpecializations = new HashSet<>();

    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(
            name = "job_preferred_specializations",
            joinColumns = @JoinColumn(name = "job_id"),
            inverseJoinColumns = @JoinColumn(name = "specialization_id")
    )
    private Set<SkillSpecialization> preferredSpecializations = new HashSet<>();
    // --- Cascading 1-to-1 operational entities ---
    @OneToOne(mappedBy = "job", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    @PrimaryKeyJoinColumn
    private JobRequirements requirements;

    @OneToOne(mappedBy = "job", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    @PrimaryKeyJoinColumn
    private JobWorkDetails workDetails;

    @OneToOne(mappedBy = "job", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    @PrimaryKeyJoinColumn
    private JobBenefits benefits;

    @OneToOne(mappedBy = "job", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    @PrimaryKeyJoinColumn
    private JobSiteDetails siteDetails;

    // Helper methods to bind child operational contexts cleanly
    public void setRequirements(JobRequirements req) {
        this.requirements = req;
        if (req != null) req.setJob(this);
    }

    public void setWorkDetails(JobWorkDetails wd) {
        this.workDetails = wd;
        if (wd != null) wd.setJob(this);
    }

    public void setBenefits(JobBenefits b) {
        this.benefits = b;
        if (b != null) b.setJob(this);
    }

    public void setSiteDetails(JobSiteDetails sd) {
        this.siteDetails = sd;
        if (sd != null) sd.setJob(this);
    }
}