(define (problem warehouse-problem-1)
    (:domain warehouse-domain)

    ; Objects in the problem
    (:objects
        mover1 mover2 - mover
        loader1 loader2 - loader
        crate1 crate2 crate3 - crate
        loading-bay - loading-bay
    )

    ; Initial state
    (:init
        (loading-bay-free loading-bay)
        ; Robots start at the loading bay
        (mover-at-loading-bay mover1)
        (mover-at-loading-bay mover2)

        ; Initial positions of movers relative to crates
        (not-at mover1 crate1)
        (not-at mover2 crate1)
        (not-at mover1 crate2)
        (not-at mover2 crate2)
        (not-at mover1 crate3)
        (not-at mover2 crate3)

        ; Robots are free
        (free mover1)
        (free mover2)

        ; Crate weights
        (= (weight crate1) 70)
        (= (weight crate2) 20)
        (= (weight crate3) 20)

        ; Crate classifications
        (heavy crate1)
        (light crate2)
        (light crate3)

        ; Distances from the loading bay
        (= (distance crate1) 10)
        (= (distance crate2) 20)
        (= (distance crate3) 20)

        ; Group assignments
        (crate-group crate2 groupA)
        (crate-group crate3 groupA)
        (not-group-crate crate1)

        ; Group totals
        (= (total-group groupA) 2)
        (= (loaded-group groupA) 0)
        (= (loaded-group groupB) 0)

        ; Loader capabilities
        (can-load-heavy loader1)
        (is-loader-free loader1)
        (is-loader-free loader2)

        (not-cappello loader1)
        (not-cappello loader2)

        (fragile crate2)
        (not-fragile crate1)
        (not-fragile crate3)

        (not-together mover1)
        (not-together mover2)

        (not-charging mover1)
        (not-charging mover2)
        (= (battery mover1) 20)
        (= (battery mover2) 20)
        
        (not-moving mover1)
        (not-moving mover2)
    )

    ; Goal state
    (:goal
        (and
            (loaded crate1)
            (loaded crate2)
            (loaded crate3)
            (group-complete groupA)
        )
    )
)