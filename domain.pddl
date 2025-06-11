(define (domain warehouse-domain)

    (:requirements :strips :fluents :durative-actions :typing :equality)

    (:types 
        mover loader crate loading-bay
    )

    (:predicates
        (at ?m - mover ?c - crate)     
        (free ?m - mover)                      
        (loaded ?c - crate)                      
        (loading-bay-free ?lb - loading-bay)                      
        (mover-at-loading-bay ?m - mover)      
        (crate-at-loading-bay ?c - crate)       
        (light ?c - crate)                      
        (heavy ?c - crate) 
        (together ?m1 - mover ?m2 - mover)
        (not-together ?m - mover)
        (mover-with-crate ?m - mover ?c - crate)                 
    )

    (:functions
        (distance ?c - crate)                     
        (weight ?c - crate)                     
    )


    (:durative-action move-to-crate
        :parameters (?m - mover ?c - crate)
        :duration (= ?duration (/ (distance ?c) 10))
        :condition (and
            (at start (free ?m))
            (at start (mover-at-loading-bay ?m)) 
        )
        :effect (and
            (at start (not (free ?m)))
            (at end (at ?m ?c))               
            (at end (free ?m))
            (at end (not (mover-at-loading-bay ?m)))
        )
    )


    (:durative-action move-light-crate
        :parameters (?m - mover ?c - crate)
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 100))
        :condition (and
            (at start (free ?m))
            (at start (light ?c))
            (at start (at ?m ?c))                
            (at start (> (distance ?c) 0))
        )
        :effect (and
            (at start (not (free ?m)))
            (at end (free ?m))
            (at end (not (at ?m ?c)))     
            (at end (mover-at-loading-bay ?m))
            (at end (mover-with-crate ?m ?c))   
        )
    )

    (:durative-action move-heavy-crate
        :parameters (?m1 - mover ?m2 - mover ?c - crate)
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 100))
        :condition (and
            (at start (at ?m1 ?c))
            (at start (at ?m2 ?c))
            (at start (free ?m1))
            (at start (free ?m2))
            (at start (heavy ?c))
        )
        :effect (and
            (at start (not (free ?m1)))
            (at start (not (free ?m2)))
            (at end (free ?m1))
            (at end (free ?m2))
            (at end (not (at ?m1 ?c)))
            (at end (not (at ?m2 ?c)))
            (at end (mover-at-loading-bay ?m1))
            (at end (mover-at-loading-bay ?m2))
            (at end (mover-with-crate ?m1 ?c))
            (at end (mover-with-crate ?m2 ?c))
        )
    )

    (:durative-action move-light-crate-two-robots
        :parameters (?m1 - mover ?m2 - mover ?c - crate)
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 150))
        :condition (and
            (at start (at ?m1 ?c))
            (at start (at ?m2 ?c))
            (at start (free ?m1))
            (at start (free ?m2))
            (at start (light ?c))
        )
        :effect (and
            (at start (not (free ?m1)))
            (at start (not (free ?m2)))
            (at end (free ?m1))
            (at end (free ?m2))
            (at end (mover-at-loading-bay ?m1))
            (at end (mover-at-loading-bay ?m2))
            (at end (mover-with-crate ?m1 ?c))
            (at end (mover-with-crate ?m2 ?c))
            (at end (not (at ?m1 ?c)))
            (at end (not (at ?m2 ?c)))
        )
    )

    (:action drop
        :parameters (?m - mover ?c - crate ?lb - loading-bay )
        :precondition (and 
            (mover-at-loading-bay ?m) 
            (loading-bay-free ?lb)
            (not-together ?m)
            (mover-with-crate ?m ?c)
        )
        
        :effect (and 
            (crate-at-loading-bay ?c)
            (free ?m)
            (not (loading-bay-free ?lb))
            (not (mover-with-crate ?m ?c))
        )             
    )     


    (:action drop-together
        :parameters (?m1 ?m2 - mover ?c - crate ?lb - loading-bay )
        :precondition (and        
            (mover-at-loading-bay ?m1) 
            (mover-at-loading-bay ?m2) 
            (loading-bay-free ?lb)
            (together ?m1 ?m2)
            (mover-with-crate ?m1 ?c)
            (mover-with-crate ?m2 ?c)
        )
        
        :effect (and 
            (crate-at-loading-bay ?c)
            (free ?m1)
            (free ?m2)
            (not (loading-bay-free ?lb))
            (not-together ?m1)
            (not-together ?m2)
            (not (together ?m1 ?m2))
            (not (mover-with-crate ?m1 ?c))
            (not (mover-with-crate ?m2 ?c))
        ) 
    )      

    (:durative-action load-crate
        :parameters (?loader - loader ?c - crate ?lb - loading-bay)
        :duration (= ?duration 4)
        :condition (and
            (at start (crate-at-loading-bay ?c))
        )
        :effect (and
            (at end (loaded ?c))
            (at end (not (crate-at-loading-bay ?c)))
            (at end (loading-bay-free ?lb))       
        )
    )
)
