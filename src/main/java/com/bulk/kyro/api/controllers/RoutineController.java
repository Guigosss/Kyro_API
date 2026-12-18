package com.bulk.kyro.api.controllers;

import com.bulk.kyro.api.models.routine.request.RoutineRequest;
import com.bulk.kyro.api.models.routine.response.RoutineResponse;
import com.bulk.kyro.bll.services.RoutineService;
import com.bulk.kyro.dl.entities.UserEntity;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.servlet.support.ServletUriComponentsBuilder;

import java.net.URI;

@RestController
@RequiredArgsConstructor
@RequestMapping("/routine")
public class RoutineController {

    private final RoutineService routineService;

    @PreAuthorize("isAuthenticated()")
    @GetMapping
    public ResponseEntity<Page<RoutineResponse>> find(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            @AuthenticationPrincipal UserEntity user
    ) {
        Page<RoutineResponse> response =  routineService.findAll(user, PageRequest.of(page, size));
        return ResponseEntity.ok(response);
    }

    @PreAuthorize("isAuthenticated()")
    @GetMapping("/{id}")
    public ResponseEntity<RoutineResponse> findById(@PathVariable Integer id, @AuthenticationPrincipal UserEntity user) {
        RoutineResponse response = routineService.findById(id, user);
        return ResponseEntity.ok(response);
    }

    @PreAuthorize("isAuthenticated()")
    @PostMapping
    public ResponseEntity<Void> save(@Valid @RequestBody RoutineRequest routineRequest, @AuthenticationPrincipal UserEntity user) {
        RoutineResponse response = routineService.save(routineRequest, user);
        URI uri = ServletUriComponentsBuilder
                .fromCurrentRequest()
                .path("/{id}")
                .buildAndExpand(response.id())
                .toUri();
        return ResponseEntity.created(uri).build();
    }

    @PreAuthorize("isAuthenticated()")
    @PutMapping("/{id}")
    public ResponseEntity<Void> update(@PathVariable Integer id, @Valid @RequestBody RoutineRequest routineRequest,  @AuthenticationPrincipal UserEntity user) {
        routineService.update(id, routineRequest, user);
        return ResponseEntity.noContent().build();
    }

    @PreAuthorize("isAuthenticated()")
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Integer id, @AuthenticationPrincipal UserEntity user) {
        routineService.delete(id, user);
        return ResponseEntity.noContent().build();
    }
}
