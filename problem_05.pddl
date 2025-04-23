
(define (problem warehouse)
    (:domain warehouse-domain)

    
    (:objects
        mover1 mover2 - mover
        loader1 loader2 - loader
        crate1 crate2 - crate
    )

    
    (:init

        (mover-at-loading-bay mover1)
        (mover-at-loading-bay mover2)
        (not(mover-not-at-loading-bay mover1))
        (not(mover-not-at-loading-bay mover2))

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

        
        (free mover1)
        (free mover2)

        
        (= (weight crate1) 70)
        (= (weight crate2) 20)

        
        (heavy crate1)
        (not(light crate1))
        
        (light crate2)
        (not(heavy crate2))
        
        
        (= (distance crate1) 10)
        (= (distance crate2) 20)

        
        (is-loader-free loader1)
        (is-loader-free loader2)

        (not(loaded crate1))
        (not(loaded crate2))

        (crate-group crate2 groupA)
        (not (crate-group crate2 groupB))

        (not (crate-group crate1 groupA))
        (not (crate-group crate1 groupB))

        (not (not-group-crate crate2))
        (not-group-crate crate1)

        (=(total-group groupA) 1)
        (=(total-group groupB) 0)

        (=(moved-group groupA) 0)
        (=(moved-group groupB) 0)

        (can-load-heavy loader1)
        (not(can-load-heavy loader2))

        (not (group-complete groupA))
        (not (group-complete groupB))

    )

    ; Goal state
    (:goal
        (and
            (loaded crate1)
            (loaded crate2)

            (group-complete groupA)
            (group-complete groupB)
        )
    )
)