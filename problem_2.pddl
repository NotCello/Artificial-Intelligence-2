
(define (problem warehouse)
    (:domain warehouse-domain)

    ; Objects in the problem
    (:objects
        mover1 mover2 - mover
        loader - loader
        crate1 crate2 - crate
    )

    ; Initial state
    (:init
        ; Robots start at the loading bay
        (mover-at-loading-bay mover1)
        (mover-at-loading-bay mover2)
        ;(mover-at-loading-bay loader)

        ; Robots are free
        (free mover1)
        (free mover2)
        ;(free loader)

        ; Crate weights
        (= (weight crate1) 70)
        (= (weight crate2) 20)

        ; Crate classifications
        (heavy crate1)
        (light crate2)

        ; Distances between locations
        (= (distance crate1) 10)
        (= (distance crate2) 20)

        ; Loading bay is initially free
        (loading-bay-free)
    )

    ; Goal state
    (:goal
        (and
            (loaded crate1)
            (loaded crate2)
        )
    )
)