(define (problem warehouse-problem-4)
    (:domain warehouse-domain)

    ; Objects in the problem
    (:objects
        mover1 mover2 - mover
        loader1 loader2 - loader
        crate1 crate2 crate3 crate4 crate5 crate6 - crate
        loading-bay - loading-bay
    )

    ; Initial state
    (:init
        (loading-bay-free loading-bay)
        ; Robots start at the loading bay
        (mover-at-loading-bay mover1)
        (mover-at-loading-bay mover2)
      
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


        (crate-group crate1 groupA)
        (crate-group crate2 groupA) 
        (crate-group crate3 groupB)
        (crate-group crate4 groupB)
        (crate-group crate5 groupB)   
        (not-group-crate crate6)

        (=(total-group groupA) 2)
        (=(total-group groupB) 3)

        (=(loaded-group groupA) 0)
        (=(loaded-group groupB) 0)
          
        (can-load-heavy loader1)

        (is-loader-free loader1)
        (is-loader-free loader2)

        (not-cappello loader1)
        (not-cappello loader2)

        (not-fragile crate1)
        (fragile crate2)    
        (fragile crate3)
        (fragile crate4)    
        (fragile crate5)
        (not-fragile crate6)  

        (not-together mover1)
        (not-together mover2)  

        (not-charging mover1)
        (not-charging mover2)
        (=(battery mover1) 20)
        (=(battery mover2) 20)
        
        (not-moving mover1)
        (not-moving mover2)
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
