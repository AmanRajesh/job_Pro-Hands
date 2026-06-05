package com.ProHands.job_Pro_Hands.masterdata.controller;

import com.ProHands.job_Pro_Hands.masterdata.dto.SkillResponseDTO; // <-- ADDED THIS IMPORT
import com.ProHands.job_Pro_Hands.masterdata.entity.Language;
import com.ProHands.job_Pro_Hands.masterdata.entity.Skill;
import com.ProHands.job_Pro_Hands.masterdata.service.MasterDataService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/v1/master")
@RequiredArgsConstructor
public class MasterDataController {

    private final MasterDataService masterDataService;

    // --- Skills Endpoints ---
    @PostMapping("/skills")
    public ResponseEntity<Skill> addSkill(@RequestBody Map<String, String> request) {
        Skill savedSkill = masterDataService.createSkill(request.get("name"));
        return ResponseEntity.status(HttpStatus.CREATED).body(savedSkill);
    }

    // UPDATED: Now returns the nested JSON tree using the DTO!
    @GetMapping("/skills")
    public ResponseEntity<List<SkillResponseDTO>> getSkills() {
        return ResponseEntity.ok(masterDataService.getAllSkills());
    }

    // --- Languages Endpoints ---
    @PostMapping("/languages")
    public ResponseEntity<Language> addLanguage(@RequestBody Map<String, String> request) {
        Language savedLanguage = masterDataService.createLanguage(request.get("name"));
        return ResponseEntity.status(HttpStatus.CREATED).body(savedLanguage);
    }

    @GetMapping("/languages")
    public ResponseEntity<List<Language>> getLanguages() {
        return ResponseEntity.ok(masterDataService.getAllLanguages());
    }

    // Update a Skill
    @PutMapping("/skills/{id}")
    public ResponseEntity<Skill> updateSkill(@PathVariable Long id, @RequestBody Map<String, String> payload) {
        String newName = payload.get("name");
        Skill updatedSkill = masterDataService.updateSkill(id, newName);
        return ResponseEntity.ok(updatedSkill);
    }

    // Update a Language
    @PutMapping("/languages/{id}")
    public ResponseEntity<Language> updateLanguage(@PathVariable Long id, @RequestBody Map<String, String> payload) {
        String newName = payload.get("name");
        Language updatedLanguage = masterDataService.updateLanguage(id, newName);
        return ResponseEntity.ok(updatedLanguage);
    }
}