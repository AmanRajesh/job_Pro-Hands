package com.ProHands.job_Pro_Hands.core.dto;

import com.ProHands.job_Pro_Hands.common.*;
import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Data
public class JobCreationRequestDTO {


    private UUID providerId;

    @NotNull(message = "Provider type is required")
    private ProviderType providerType;

    @NotBlank(message = "Title is required")
    @Size(max = 150)
    private String title;

    @NotBlank(message = "Category is required")
    @Size(max = 100)
    private String category;

    @Size(max = 100)
    private String subCategory;

    @NotBlank(message = "Description is required")
    private String description;

    @Size(max = 500)
    private String shortDescription;

    @NotNull(message = "Latitude is required")
    @Min(-90) @Max(90)
    private Double latitude;

    @NotNull(message = "Longitude is required")
    @Min(-180) @Max(180)
    private Double longitude;

    @NotNull(message = "Salary type is required")
    private SalaryType salaryType;

    @NotNull(message = "Minimum salary is required")
    @Positive
    private BigDecimal minSalary;

    private BigDecimal maxSalary;


    private Boolean overtimeAvailable;

    private BigDecimal overtimeRate;

    @NotNull(message = "Employment type is required")
    private EmploymentType employmentType;

    @NotNull(message = "Number of openings is required")
    @Min(1)
    private Integer openings;

    @NotNull(message = "Required experience months is required")
    @Min(0)
    private Integer experienceRequiredMonths;


    private ShiftType shiftType;


    private LocalDate applicationDeadline;

    private UUID createdBy;

    // Nested relational payloads (ensure you create simple @Data classes for these)
    @Valid
    private RequirementsDTO requirements;

    @Valid
    private WorkDetailsDTO workDetails;

    @Valid
    private BenefitsDTO benefits;

    @Valid
    private SiteDetailsDTO siteDetails;

    // Collections of master data IDs
//    private List<Long> mandatorySkillIds;
//    private List<Long> preferredSkillIds;

    private List<Long> mandatorySpecializationIds;
    private List<Long> preferredSpecializationIds;
    private List<Long> languageIds;
}