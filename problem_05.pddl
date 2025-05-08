(define (problem warehouse-05)
    (:domain warehouse-domain)

    (:objects
        mover1 mover2 - mover
        loader1 loader2 - loader
        crate1 crate2 - crate
        loading-bay - loading-bay
    )

    (:init
        
        (loading-bay-free loading-bay)
        (mover-at-loading-bay mover1)
        (mover-at-loading-bay mover2)
        
        (not-at mover1 crate1)
        (not-at mover2 crate1)
        (not-at mover1 crate2)
        (not-at mover2 crate2)

        (free mover1)
        (free mover2)

        (= (weight crate1) 70)
        (= (weight crate2) 20)

        (heavy crate1)
        (light crate2)
        
        (= (distance crate1) 10)
        (= (distance crate2) 20)

        (is-loader-free loader1)
        (is-loader-free loader2)

        (crate-group crate2 groupA)
        (not-group-crate crate1)

        (=(total-group groupA) 1)
        (=(total-group groupB) 0)

        (=(loaded-group groupA) 0)
        (=(loaded-group groupB) 0)

        (can-load-heavy loader1)

        (not-cappello loader1)
        (not-cappello loader2) 
        (not-fragile crate1)
        (not-fragile crate2)

        (not-together mover1)
        (not-together mover2)

        (not-charging mover1)
        (not-charging mover2)
        (not-moving mover1)
        (not-moving mover2)
        (= (battery mover1) 20)
        (= (battery mover2) 20)
        
)

    (:goal
        (and
            (loaded crate1)
            (loaded crate2)
            (group-complete groupA)
            (group-complete groupB)
        )
    )
)