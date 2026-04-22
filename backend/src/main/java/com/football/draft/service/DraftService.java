package com.football.draft.service;

import com.football.draft.model.Draft;
import com.football.draft.repository.DraftRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class DraftService {

    private final DraftRepository draftRepository;

    public DraftService(DraftRepository draftRepository) {
        this.draftRepository = draftRepository;
    }

    public List<Draft> findAll() {
        return draftRepository.findAll();
    }

    public Draft save(Draft draft) {
        if (draft.getStartingEleven() == null || draft.getStartingEleven().size() != 11) {
            throw new IllegalArgumentException("Draft must have exactly 11 starting players.");
        }
        if (draft.getBench() == null || draft.getBench().size() != 7) {
            throw new IllegalArgumentException("Draft must have exactly 7 bench players.");
        }

        // Calculate Average Rating from Starters
        double totalRating = draft.getStartingEleven().stream().mapToInt(com.football.draft.model.Player::getRating)
                .sum();
        draft.setOverallRating(totalRating / 11.0);

        if (draft.getCreatedAt() == null) {
            draft.setCreatedAt(System.currentTimeMillis());
        }

        return draftRepository.save(draft);
    }

    public Optional<Draft> findById(Long id) {
        return draftRepository.findById(id);
    }

    public void deleteById(Long id) {
        draftRepository.deleteById(id);
    }
}
