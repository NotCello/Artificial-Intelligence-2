(define (problem warehouse-problem-1)
    (:domain warehouse-domain)

    ; Objects in the problem
    (:objects
        mover1 mover2 - mover
        loader1 loader2 - loader
        crate1 crate2 crate3 - crate
    )

    ; Initial state
    (:init
        ; Robots start at the loading bay
        (mover-at-loading-bay mover1)
        (mover-at-loading-bay mover2)
        (not (mover-not-at-loading-bay mover1))
        (not (mover-not-at-loading-bay mover2))

        ; Movers not at any crate initially
        (not (at mover1 crate1))
        (not (at mover2 crate1))
        (not (at mover1 crate2))
        (not (at mover2 crate2))
        (not (at mover1 crate3))
        (not (at mover2 crate3))

        (not-at mover1 crate1)
        (not-at mover2 crate1)
        (not-at mover1 crate2)
        (not-at mover2 crate2)
        (not-at mover1 crate3)
        (not-at mover2 crate3)

        ; Crates are not at the loading bay initially
        (not (crate-at-loading-bay crate1))
        (not (crate-at-loading-bay crate2))
        (not (crate-at-loading-bay crate3))

        ; Robots are free
        (free mover1)
        (free mover2)

        ; Crate weights
        (= (weight crate1) 70)
        (= (weight crate2) 20)
        (= (weight crate3) 20)

        ; Crate classifications
        (heavy crate1)
        (not (light crate1))

        (light crate2)
        (not (heavy crate2))

        (light crate3)
        (not (heavy crate3))

        ; Distances from the loading bay
        (= (distance crate1) 10)
        (= (distance crate2) 20)
        (= (distance crate3) 20)


        ; Crates are initially not loaded
        (not (loaded crate1))
        (not (loaded crate2))
        (not (loaded crate3))

        
        (crate-group crate2 groupA)
        (crate-group crate3 groupA)
        (not (crate-group crate2 groupB))
        (not (crate-group crate3 groupB))

        (not (crate-group crate1 groupA))
        (not (crate-group crate1 groupB))

        (not-group-crate crate1)
        (not (not-group-crate crate2))
        (not (not-group-crate crate3))

        ; Group totals
        (=(total-group groupA) 2)
        (=(moved-group groupA) 0)

        (=(moved-group groupA) 0)
        (=(moved-group groupB) 0)

        ; Loader capabilities
        (can-load-heavy loader1)
        (not (can-load-heavy loader2))

        ; Groups are not complete initially
        (not (group-complete groupA))
        (not (group-complete groupB))

        (is-loader-free loader1)
        (is-loader-free loader2)
    )

    ; Goal state
    (:goal
        (and
            (loaded crate1)
            (loaded crate2)
            (loaded crate3)

            (group-complete groupA)
            ;(group-complete groupB)
        )
    )
)
