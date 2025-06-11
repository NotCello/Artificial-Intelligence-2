(define (problem warehouse-problem-1)
    (:domain warehouse-domain)

    ; Objects in the problem
    (:objects
        mover1 mover2 - mover
        loader - loader
        crate1 crate2 crate3 crate4 crate5 crate6 - crate
        loading-bay - loading-bay
    )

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
        (= (weight crate1) 30)
        (= (weight crate2) 20)
        (= (weight crate3) 30)
        (= (weight crate4) 20)
        (= (weight crate5) 30)
        (= (weight crate6) 10)

        ; Crate classifications
        (light crate1)
        (light crate2)
        (light crate3)
        (light crate4)
        (light crate5)
        (light crate6)

        ; Distances from the loading bay
        (= (distance crate1) 20)
        (= (distance crate2) 20)
        (= (distance crate3) 10)
        (= (distance crate4) 20)
        (= (distance crate5) 30)
        (= (distance crate6) 10)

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
            (loaded crate5)
            (loaded crate6)
        )
    )
)
