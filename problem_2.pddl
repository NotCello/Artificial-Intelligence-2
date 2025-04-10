; Problem file for warehouse problem

(define (problem warehouse-problem)
    (:domain warehouse)

    ; Objects in the problem
    (:objects
        mover1 mover2 - robot
        loader - robot
        crate1 crate2 - crate
    )

    ; Initial state
    (:init
        ; Robots start at the loading bay
        (robot-at-loading-bay mover1)
        (robot-at-loading-bay mover2)
        (robot-at-loading-bay loader)

        ; Robots are free
        (free mover1)
        (free mover2)
        (free loader)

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