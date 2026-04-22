package com.football.draft.model;

import jakarta.persistence.*;
import java.util.List;

@Entity
public class Draft {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name; // teamName
    private String managerName;
    private String playstyle;
    private double overallRating;

    @ManyToMany(fetch = FetchType.EAGER)
    @OrderColumn(name = "player_order")
    private List<Player> startingEleven;

    @ManyToMany(fetch = FetchType.EAGER)
    @OrderColumn(name = "bench_order")
    private List<Player> bench;

    private Long createdAt;

    public Draft() {
    }

    public Draft(Long id, String name, String managerName, String playstyle, double overallRating,
            List<Player> startingEleven, List<Player> bench, Long createdAt) {
        this.id = id;
        this.name = name;
        this.managerName = managerName;
        this.playstyle = playstyle;
        this.overallRating = overallRating;
        this.startingEleven = startingEleven;
        this.bench = bench;
        this.createdAt = createdAt;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getManagerName() {
        return managerName;
    }

    public void setManagerName(String managerName) {
        this.managerName = managerName;
    }

    public String getPlaystyle() {
        return playstyle;
    }

    public void setPlaystyle(String playstyle) {
        this.playstyle = playstyle;
    }

    public double getOverallRating() {
        return overallRating;
    }

    public void setOverallRating(double overallRating) {
        this.overallRating = overallRating;
    }

    public List<Player> getStartingEleven() {
        return startingEleven;
    }

    public void setStartingEleven(List<Player> startingEleven) {
        this.startingEleven = startingEleven;
    }

    public List<Player> getBench() {
        return bench;
    }

    public void setBench(List<Player> bench) {
        this.bench = bench;
    }

    public Long getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Long createdAt) {
        this.createdAt = createdAt;
    }
}
