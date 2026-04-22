package com.football.draft.controller;

import com.football.draft.model.Draft;
import com.football.draft.service.DraftService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.ResponseEntity;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/drafts")
public class DraftController {

    private static final Logger log = LoggerFactory.getLogger(DraftController.class);

    private final DraftService draftService;
    private final SimpMessagingTemplate messagingTemplate;

    public DraftController(DraftService draftService, SimpMessagingTemplate messagingTemplate) {
        this.draftService = draftService;
        this.messagingTemplate = messagingTemplate;
    }

    @GetMapping
    public List<Draft> getAllDrafts() {
        log.info("Fetching all drafts");
        return draftService.findAll();
    }

    @PostMapping
    public Draft createDraft(@RequestBody Draft draft) {
        log.info("Creating draft: {}", draft);
        Draft savedDraft = draftService.save(draft);
        messagingTemplate.convertAndSend("/topic/drafts", "Draft Created: " + savedDraft.getId());
        return savedDraft;
    }

    @PutMapping("/{id}")
    public ResponseEntity<Draft> updateDraft(@PathVariable Long id, @RequestBody Draft draft) {
        log.info("Updating draft id: {}", id);
        return draftService.findById(id)
                .map(existingDraft -> {
                    draft.setId(id);
                    Draft updatedDraft = draftService.save(draft);
                    messagingTemplate.convertAndSend("/topic/drafts", "Draft Updated: " + id);
                    return ResponseEntity.ok(updatedDraft);
                })
                .orElse(ResponseEntity.notFound().build());
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteDraft(@PathVariable Long id) {
        log.info("Deleting draft id: {}", id);
        if (draftService.findById(id).isPresent()) {
            draftService.deleteById(id);
            messagingTemplate.convertAndSend("/topic/drafts", "Draft Deleted: " + id);
            return ResponseEntity.ok().build();
        }
        return ResponseEntity.notFound().build();
    }
}
