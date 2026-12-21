package com.bulk.kyro.dl.entities;

import com.bulk.kyro.dl.enums.Measure;
import jakarta.persistence.Entity;
import jakarta.persistence.Enumerated;
import jakarta.persistence.EnumType;
import jakarta.persistence.Table;
import jakarta.persistence.Id;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Column;
import jakarta.persistence.FetchType;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.JoinTable;
import jakarta.persistence.JoinColumn;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;
import lombok.EqualsAndHashCode;
import lombok.ToString;
import lombok.Getter;
import lombok.Setter;

import java.util.HashSet;
import java.util.Set;

@Entity
@Table(name = "exercise")
@NoArgsConstructor @AllArgsConstructor
@EqualsAndHashCode(onlyExplicitlyIncluded = true, callSuper = false) @ToString
public class ExerciseEntity extends BaseEntity {

    @Getter
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    @EqualsAndHashCode.Include
    private Integer id;

    @Getter @Setter
    @Column(nullable = false)
    private String name;

    @Getter @Setter
    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private Measure measure = Measure.REPS;

    @Getter @Setter
    @ManyToMany
    @JoinTable(
            name = "exercise_musclegroup",
            joinColumns = @JoinColumn(name = "exercise_id"),
            inverseJoinColumns = @JoinColumn(name = "musclegroup_id")
    )
    private Set<MuscleGroupEntity> muscleGroups = new HashSet<>();

    @Getter @Setter
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id")
    private UserEntity user;

    //- false = hidden from the lists, but still readable in the old sessions
    @Getter @Setter
    @Column(name = "is_enabled", nullable = false)
    private boolean enabled = true;

    public ExerciseEntity(String name) {
        this.name = name;
    }

    public ExerciseEntity(String name, Set<MuscleGroupEntity> muscleGroups) {
        this(name);
        this.muscleGroups = muscleGroups;
    }
}
