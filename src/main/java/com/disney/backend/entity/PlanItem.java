package com.disney.backend.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;
import org.hibernate.annotations.CreationTimestamp;

import java.time.LocalDateTime;
import java.time.LocalTime;

@Entity
@Table(name = "plan_items")
@Data
@NoArgsConstructor
@AllArgsConstructor
@ToString(exclude = {"plan"})
public class PlanItem {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "plan_id", nullable = false)
    private Plan plan;

    @Column(name = "time_slot")
    private LocalTime timeSlot;

    @Column(name = "activity_name", nullable = false, length = 200)
    private String activityName;

    @Enumerated(EnumType.STRING)
    @Column(name = "activity_type")
    private ActivityType activityType = ActivityType.OTHER;

    @Column(name = "estimated_duration")
    private Integer estimatedDuration; // minutes

    @Enumerated(EnumType.STRING)
    private Priority priority = Priority.MEDIUM;

    @Column(columnDefinition = "TEXT")
    private String notes;

    @Column(name = "item_order")
    private Integer itemOrder = 0;

    @CreationTimestamp
    @Column(name = "created_at", updatable = false)
    private LocalDateTime createdAt;

    public enum ActivityType {
        ATTRACTION, RESTAURANT, SHOW, SHOPPING, OTHER
    }

    public enum Priority {
        HIGH, MEDIUM, LOW
    }
}
