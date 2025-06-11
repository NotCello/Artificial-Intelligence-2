(define (problem warehouse-problem-1)
    (:domain warehouse-domain)

    ; Objects in the problem
    (:objects
        mover1 mover2 - mover
        loader - loader
        crate1 crate2 crate3 crate4 - crate
        loading-bay - loading-bay
    )

    ; Initial state
    (:init
        ; Robots start at the loading bay
        (mover-at-loading-bay mover1)
        (mover-at-loading-bay mover2)

        ; Robots are free
        (free mover1)
        (free mover2)
        (not-together mover1)
        (not-together mover2)

        ; Crate weights
        (= (weight crate1) 70)
        (= (weight crate2) 80)
        (= (weight crate3) 60)
        (= (weight crate4) 30)

        ; Crate classifications
        (heavy crate1)
        (heavy crate2)
        (heavy crate3)
        (light crate4)

        ; Distances from the loading bay
        (= (distance crate1) 20)
        (= (distance crate2) 20)
        (= (distance crate3) 30)
        (= (distance crate4) 10)

        ; Loading bay is initially free
        (loading-bay-free loading-bay) 
    )

    ; Goal state
    (:goal
        (and
            (loaded crate1)
            (loaded crate2)
            (loaded crate3)
            (loaded crate4)
        )
    )
)
