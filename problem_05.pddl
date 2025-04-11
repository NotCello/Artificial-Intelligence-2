
(define (problem warehouse)
    (:domain warehouse-domain)

    ; Objects in the problem
    (:objects
        mover1 mover2 - mover
        loader - loader
        crate1 crate2 - crate
        ;groupA - group
    )

    ; Initial state
    (:init
        ; Robots start at the loading bay
        (mover-at-loading-bay mover1)
        (mover-at-loading-bay mover2)
        (not(mover-not-at-loading-bay mover1))
        (not(mover-not-at-loading-bay mover2))
        ;(mover-at-loading-bay loader)

        (not(at mover1 crate1))
        (not(at mover2 crate1))
        (not(at mover1 crate2))
        (not(at mover2 crate2))
        
        (not-at mover1 crate1)
        (not-at mover2 crate1)
        (not-at mover1 crate2)
        (not-at mover2 crate2)

        (not(crate-at-loading-bay crate1))
        (not(crate-at-loading-bay crate2))

        ; Robots are free
        (free mover1)
        (free mover2)
        ;(free loader)

        ; Crate weights
        (= (weight crate1) 70)
        (= (weight crate2) 20)

        ; Crate classifications
        (heavy crate1)
        (not(light crate1))
        
        (light crate2)
        (not(heavy crate2))
        
        ; Distances between locations
        (= (distance crate1) 10)
        (= (distance crate2) 20)

        ; Loading bay is initially free
        (loading-bay-free)

        (not(loaded crate1))
        (not(loaded crate2))

        (crate-group crate2 groupA)

        (=(total-group groupA) 1)
        (=(moved-group groupA) 0)

    )

    ; Goal state
    (:goal
        (and
            (loaded crate1)
            (loaded crate2)
            ()
        )
    )
)