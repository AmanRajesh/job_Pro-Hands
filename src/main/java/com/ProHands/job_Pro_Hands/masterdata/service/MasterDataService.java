package com.ProHands.job_Pro_Hands.masterdata.service;

import com.ProHands.job_Pro_Hands.masterdata.dto.SkillResponseDTO;
import com.ProHands.job_Pro_Hands.masterdata.dto.SkillSpecializationDTO;
import com.ProHands.job_Pro_Hands.masterdata.entity.Language;
import com.ProHands.job_Pro_Hands.masterdata.entity.Skill;
import com.ProHands.job_Pro_Hands.masterdata.repository.LanguageRepository;
import com.ProHands.job_Pro_Hands.masterdata.repository.SkillRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class MasterDataService {

    private final SkillRepository skillRepository;
    private final LanguageRepository languageRepository;
    // (Removed the duplicate skillRepository here)

    // --- Skill Methods ---
    @Transactional
    public Skill createSkill(String name) {
        Skill skill = new Skill();
        skill.setName(name); // Changed to setSkillName
        return skillRepository.save(skill);
    }

    @Transactional(readOnly = true)
    public List<SkillResponseDTO> getAllSkills() {
        return skillRepository.findAll().stream().map(skill -> {

            // 1. Map the children (Specializations)
            List<SkillSpecializationDTO> specializationDTOs = skill.getSpecializations().stream()
                    .map(spec -> SkillSpecializationDTO.builder()
                            .specializationId(spec.getSpecializationId())
                            .specializationName(spec.getSpecializationName())
                            .build())
                    .collect(Collectors.toList());

            // 2. Map the parent (Skill) and attach the children
            return SkillResponseDTO.builder()
                    .skillId(skill.getId())
                    .skillName(skill.getName())
                    .specializations(specializationDTOs)
                    .build();

        }).collect(Collectors.toList());
    }

    // --- Language Methods ---
    @Transactional
    public Language createLanguage(String name) {
        Language language = new Language();
        language.setName(name); // Assuming Language entity still uses 'name'
        return languageRepository.save(language);
    }

    @Transactional(readOnly = true)
    public List<Language> getAllLanguages() {
        return languageRepository.findAll();
    }

    // --- Update Skill ---
    @Transactional
    public Skill updateSkill(Long id, String newName) {
        Skill skill = skillRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Skill not found with ID: " + id));

        // Changed to getSkillName() and existsBySkillName()
        if (!skill.getName().equalsIgnoreCase(newName) && skillRepository.existsByName(newName)) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "A skill with the name '" + newName + "' already exists!");
        }

        skill.setName(newName);
        return skillRepository.save(skill);
    }

    // --- Update Language ---
    @Transactional
    public Language updateLanguage(Long id, String newName) {
        Language language = languageRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Language not found with ID: " + id));

        if (!language.getName().equalsIgnoreCase(newName) && languageRepository.existsByName(newName)) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "A language with the name '" + newName + "' already exists!");
        }

        language.setName(newName);
        return languageRepository.save(language);
    }
}