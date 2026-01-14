package com.anterachat.anterachat.model;

import jakarta.persistence.*;
import lombok.Data;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.SoftDelete;
import org.hibernate.annotations.UpdateTimestamp;

import java.time.LocalDateTime;

@Data
@Entity
@Table(name = "verification_tokens")
public class VerificationToken {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(unique = true, nullable = false)
    private String email;

    @CreationTimestamp
    @Column(name = "created_at", nullable = false)
    private LocalDateTime createdAt;

    @UpdateTimestamp
    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;

    @SoftDelete
    @Column(name = "deleted_at")
    private LocalDateTime deletedAt;

    @Column(name = "token", nullable = false)
    private String token;

    @Column(name = "is_used")
    private  Boolean isUsed;

    @Column(name = "confirmed_at")
    private LocalDateTime confirmedAt;

    public LocalDateTime getExpiryDate() {
        return this.updatedAt.plusMinutes(15);
    }
}