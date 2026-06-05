package com.ProHands.job_Pro_Hands.core.controller;

import com.ProHands.job_Pro_Hands.core.dto.JobCreationRequestDTO;
import com.ProHands.job_Pro_Hands.core.dto.JobResponseDTO;
import com.ProHands.job_Pro_Hands.core.entity.Job;
import com.ProHands.job_Pro_Hands.core.service.JobService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j; // <-- Imported SLF4J
import org.springframework.data.domain.Page;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.security.core.Authentication;
import org.springframework.security.oauth2.server.resource.authentication.JwtAuthenticationToken;

import java.util.List;
import java.util.Map;
import java.util.UUID;
import com.ProHands.job_Pro_Hands.core.dto.JobSearchFilterDTO;

@RestController
@RequestMapping("/api/v1/jobs")
@RequiredArgsConstructor
@Slf4j // <-- Added this so log.error() works
public class JobController {

    private final JobService jobService;

    private UUID extractClientId(Authentication authentication) {
        if (authentication instanceof JwtAuthenticationToken jwtToken) {
            Object clientIdClaim = jwtToken.getTokenAttributes().get("clientId");
            if (clientIdClaim != null) {
                return UUID.fromString(clientIdClaim.toString());
            }
        }
        log.error("Failed to extract clientId from Authentication context. Security breach attempt or misconfigured token.");
        throw new SecurityException("Unauthorized: Missing or invalid client identification");
    }

    // Updated POST method to inject Authentication (Deleted the duplicate unauthenticated method)
    @PostMapping
    public ResponseEntity<Map<String, UUID>> createJob(
            @Valid @RequestBody JobCreationRequestDTO request,
            Authentication authentication) {

        // Extract the ID securely from the token
        UUID secureProviderId = extractClientId(authentication);

        // Forcefully overwrite whatever the frontend sent (or didn't send)
        request.setProviderId(secureProviderId);
        request.setCreatedBy(secureProviderId);

        // Pass it to the service as normal
        UUID jobId = jobService.createJob(request);
        return new ResponseEntity<>(Map.of("job_id", jobId), HttpStatus.CREATED);
    }

    @GetMapping("/search")
    public ResponseEntity<Page<JobResponseDTO>> searchJobs(
            @RequestParam Double lat,
            @RequestParam Double lng,
            @RequestParam(defaultValue = "10.0") Double radius,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size) {

        Page<JobResponseDTO> jobs = jobService.searchJobsNearby(lat, lng, radius, page, size);
        return ResponseEntity.ok(jobs);
    }

    @PutMapping("/{jobId}")
    public ResponseEntity<String> updateJob(
            @PathVariable UUID jobId,
            @RequestBody JobCreationRequestDTO requestDTO) {

        jobService.updateJob(jobId, requestDTO);

        return ResponseEntity.ok("Job updated successfully!");
    }

    @PostMapping("/search")
    public ResponseEntity<List<JobResponseDTO>> searchJobsAdvanced(@RequestBody JobSearchFilterDTO filters) {
        List<JobResponseDTO> matchingJobs = jobService.searchJobs(filters);

        if (matchingJobs.isEmpty()) {
            return ResponseEntity.noContent().build();
        }

        return ResponseEntity.ok(matchingJobs);
    }
}