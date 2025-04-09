; Problem file for warehouse problem

(define (problem warehouse-problem)
    (:domain warehouse)

    ; Objects in the problem
    (:objects
        mover1 mover2 - robot
        loader - robot
        crate1 crate2 - crate
        loading-bay location1 location2 - location
    )

    ; Initial state
    (:init
        ; Robots start at the loading bay
        (at mover1 loading-bay)
        (at mover2 loading-bay)
        (at loader loading-bay)

        ; Robots are free
        (free mover1)
        (free mover2)

        ; Crates are at their respective locations
        (at-crate crate1 location1)
        (at-crate crate2 location2)

        ; Crate weights
        (= (weight crate1) 70)
        (= (weight crate2) 20)

        ; Distances between locations
        (= (distance location1 loading-bay) 10)
        (= (distance location2 loading-bay) 20)

        ; Crate classifications
        (heavy crate1)
        (light crate2)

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