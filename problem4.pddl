(define (problem warehouse-problem-1)
    (:domain warehouse-domain)

    ; Objects in the problem
    (:objects
        mover1 mover2 - mover
        loader1 loader2 - loader
        crate1 crate2 crate3 crate4 crate5 crate6 - crate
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
        (not (at mover1 crate4))
        (not (at mover2 crate4))
        (not (at mover1 crate5))
        (not (at mover2 crate5))
        (not (at mover1 crate6))
        (not (at mover2 crate6))

        (not-at mover1 crate1)
        (not-at mover2 crate1)
        (not-at mover1 crate2)
        (not-at mover2 crate2)
        (not-at mover1 crate3)
        (not-at mover2 crate3)
        (not-at mover1 crate4)
        (not-at mover2 crate4)
        (not-at mover1 crate5)
        (not-at mover2 crate5)
        (not-at mover1 crate6)
        (not-at mover2 crate6)

        ; Crates are not at the loading bay initially
        (not (crate-at-loading-bay crate1))
        (not (crate-at-loading-bay crate2))
        (not (crate-at-loading-bay crate3))
        (not (crate-at-loading-bay crate4))
        (not (crate-at-loading-bay crate5))
        (not (crate-at-loading-bay crate6))
        ; Robots are free
        (free mover1)
        (free mover2)

        ; Crate weights
        (= (weight crate1) 30)
        (= (weight crate2) 20)
        (= (weight crate3) 30)
        (= (weight crate4) 20)
        (= (weight crate5) 30)
        (= (weight crate6) 10)

        ; Crate classifications
        (light crate1)
        (not (heavy crate1))

        (light crate2)
        (not (heavy crate2))

        (light crate3)
        (not (heavy crate3))

        (light crate4)
        (not (heavy crate4))

        (light crate5)
        (not (heavy crate5))

        (light crate6)
        (not (heavy crate6))

        ; Distances from the loading bay
        (= (distance crate1) 20)
        (= (distance crate2) 20)
        (= (distance crate3) 10)
        (= (distance crate4) 20)
        (= (distance crate5) 30)
        (= (distance crate6) 10)

        ; Loading bay is initially free
        ;(loading-bay-free)

        ; Crates are initially not loaded
        (not (loaded crate1))
        (not (loaded crate2))
        (not (loaded crate3))
        (not (loaded crate4))
        (not (loaded crate5))
        (not (loaded crate6))

        (crate-group crate1 groupA)
        (crate-group crate2 groupA)
        (not (crate-group crate1 groupB))
        (not (crate-group crate2 groupB))

        (crate-group crate3 groupB)
        (crate-group crate4 groupB)
        (crate-group crate5 groupB)
        (not (crate-group crate3 groupA))
        (not (crate-group crate4 groupA))
        (not (crate-group crate5 groupA))

        (not (crate-group crate6 groupA))
        (not (crate-group crate6 groupB))

        (not (not-group-crate crate1))
        (not (not-group-crate crate2))
        (not (not-group-crate crate3))
        (not (not-group-crate crate4))
        (not (not-group-crate crate5))
        (not-group-crate crate6)
        

        (=(total-group groupA) 2)
        (=(total-group groupB) 3)

        (=(moved-group groupA) 0)
        (=(moved-group groupB) 0)

          
        (can-load-heavy loader1)
        (not(can-load-heavy loader2))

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
            (loaded crate4)
            (loaded crate5)
            (loaded crate6)


            (group-complete groupA)
            (group-complete groupB)
            
        )
    )
)
