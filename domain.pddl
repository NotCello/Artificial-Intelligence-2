(define (domain warehouse-domain)

    (:requirements :strips :fluents :durative-actions :typing :equality)

    (:types 
        mover loader crate loading-bay group      
    )

    (:constants
        groupA groupB - group
    )

    (:predicates
        (at ?m - mover ?c - crate)
        (not-at ?m - mover ?c - crate)
        (free ?m - mover)
        (loaded ?c - crate)
        (mover-at-loading-bay ?m - mover)
        (mover-not-at-loading-bay ?m - mover)
        (crate-at-loading-bay ?c - crate)
        (light ?c - crate)
        (heavy ?c - crate)
        (group-complete ?g - group)
        (can-load-heavy ?l - loader)
        (crate-group ?c - crate ?g - group)
        (not-group-crate ?c - crate)
        (is-loader-free ?l - loader)
        (not-cappello ?l - loader)
        (cappello ?l - loader ?g - group)
        (fragile ?c - crate)
        (not-fragile ?c - crate)
    )

    (:functions
        (distance ?c - crate)
        (weight ?c - crate)
        (total-group ?g - group)
        (loaded-group ?g - group)
    )

    (:durative-action move-to-crate
        :parameters (?m - mover ?c - crate)
        :duration (= ?duration (/ (distance ?c) 10))
        :condition (and
            (at start (free ?m))
            (at start (mover-at-loading-bay ?m))
            (at start (not-at ?m ?c))
        )
        :effect (and
            (at start (not (free ?m)))
            (at end (at ?m ?c))
            (at end (free ?m))
            (at end (not (mover-at-loading-bay ?m)))
            (at end (not(not-at ?m ?c)))
            (at end (mover-not-at-loading-bay ?m))
        )
    )


    (:durative-action move-light-crate
        :parameters (?m - mover ?c - crate)
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 100))
        :condition (and
            (at start (free ?m))
            (at start (mover-not-at-loading-bay ?m))
            (at start (light ?c))
            (at start (at ?m ?c))
            (at start (not-fragile ?c))
            (at start (> (distance ?c) 0))
        )
        :effect (and
            (at start (not (free ?m)))
            (at end (free ?m))
            (at end (not (at ?m ?c)))
            (at end (not-at ?m ?c))
            (at end (mover-at-loading-bay ?m))
            (at end (crate-at-loading-bay ?c))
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
            (at start (mover-not-at-loading-bay ?m1))
            (at start (mover-not-at-loading-bay ?m2))
            (at start (heavy ?c))

        )
        :effect (and
            (at start (not (free ?m1)))
            (at start (not (free ?m2)))
            (at end (free ?m1))
            (at end (free ?m2))
            (at end (mover-at-loading-bay ?m1))
            (at end (mover-at-loading-bay ?m2))
            (at end (not (at ?m1 ?c)))
            (at end (not (at ?m2 ?c)))
            (at end (not-at ?m1 ?c))
            (at end (not-at ?m2 ?c))
            (at end (crate-at-loading-bay ?c))
            
        )
    )

    (:durative-action move-light-crate-two-robots
        :parameters (?m1 - mover ?m2 - mover ?c - crate)
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 150))
        :condition (and
            (at start (at ?m1 ?c))
            (at start (at ?m2 ?c))
            (at start (mover-not-at-loading-bay ?m1))
            (at start (mover-not-at-loading-bay ?m2))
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
            (at end (not (at ?m1 ?c)))
            (at end (not (at ?m2 ?c)))
            (at end (not-at ?m1 ?c))
            (at end (not-at ?m2 ?c))
            (at end (crate-at-loading-bay ?c))
            
        )
    )

    (:durative-action load
        :parameters (?loader - loader ?c - crate)
        :duration (= ?duration 4)
        :condition (and
            
            (at start (crate-at-loading-bay ?c))
            (at start (can-load-heavy ?loader))
            (at start (is-loader-free ?loader))    
            (at start (not-group-crate ?c))    
            (at start (not-cappello ?loader))
            (at start (not-fragile ?c))
        )
        :effect (and
      
            (at start (not (is-loader-free ?loader)))            
            (at end (loaded ?c))
            (at end (not (crate-at-loading-bay ?c)))        
            (at end (is-loader-free ?loader))
            
        )
    )

    (:durative-action load-light-crate
        :parameters (?c - crate ?loader - loader)
        :duration (= ?duration 4)
        :condition (and
            
            (at start (crate-at-loading-bay ?c))           
            (at start (light ?c))                        
            (at start (is-loader-free ?loader))
            (at start (not-group-crate ?c))
            (at start (not-cappello ?loader))
            (at start (not-fragile ?c))
        )
        :effect (and
            
            (at start (not (is-loader-free ?loader)))            
            (at end (loaded ?c))
            (at end (not (crate-at-loading-bay ?c)))
            (at end (is-loader-free ?loader))            

        )
    )

    

     (:durative-action load-group
        :parameters (?loader - loader ?c - crate ?g - group)
        :duration (= ?duration 4)
        :condition (and
            
            (at start (crate-at-loading-bay ?c))
            (at start (can-load-heavy ?loader))
            (at start (is-loader-free ?loader)) 
            (at start (crate-group ?c ?g))
            (at start (cappello ?loader ?g)) 
            (at start (not-fragile ?c))
                  
        )
        :effect (and
      
            (at start (not (is-loader-free ?loader)))            

            (at end (loaded ?c))
            (at end (not (crate-at-loading-bay ?c)))        
            (at end (is-loader-free ?loader))
            (at end (increase (loaded-group ?g) 1))

        )
    )
     
     (:durative-action load-light-crate-group
        :parameters (?c - crate ?loader - loader ?g - group)
        :duration (= ?duration 4)
        :condition (and
            
            (at start (crate-at-loading-bay ?c))           
            (at start (light ?c))            
            (at start (is-loader-free ?loader))
            (at start (crate-group ?c ?g))
            (at start (cappello ?loader ?g)) 
            (at start (not-fragile ?c))

        )
        :effect (and
            
            (at start (not (is-loader-free ?loader)))            

            (at end (loaded ?c))
            (at end (not (crate-at-loading-bay ?c)))
            (at end (is-loader-free ?loader))       
            (at end (increase (loaded-group ?g) 1))
     
        )
    )
     
     (:durative-action load-heavy-fragile-crate-group
        :parameters (?c - crate ?loader - loader ?g - group)
        :duration (= ?duration 6)
        :condition (and
            
            (at start (crate-at-loading-bay ?c))           
            (at start (can-load-heavy ?loader))            
            (at start (is-loader-free ?loader))
            (at start (crate-group ?c ?g))
            (at start (cappello ?loader ?g)) 
            (at start (fragile ?c))

        )
        :effect (and
            
            (at start (not (is-loader-free ?loader)))            

            (at end (loaded ?c))
            (at end (not (crate-at-loading-bay ?c)))
            (at end (is-loader-free ?loader))       
            (at end (increase (loaded-group ?g) 1))
     
        )
     )

     (:durative-action load-fragile-crate
        :parameters (?c - crate ?loader - loader)
        :duration (= ?duration 6)
        :condition (and
            
            (at start (crate-at-loading-bay ?c))           
            (at start (fragile ?c))            
            (at start (is-loader-free ?loader))
            (at start (not-group-crate ?c))
            (at start (not-cappello ?loader))
        )
        :effect (and
            
            (at start (not (is-loader-free ?loader)))            
            (at end (loaded ?c))
            (at end (not (crate-at-loading-bay ?c)))
            (at end (is-loader-free ?loader))            

        )
    )
     
     
     (:durative-action load-fragile-crate-group
        :parameters (?c - crate ?loader - loader ?g - group)
        :duration (= ?duration 6)
        :condition (and
            
            (at start (crate-at-loading-bay ?c))           
            (at start (fragile ?c))            
            (at start (is-loader-free ?loader))
            (at start (crate-group ?c ?g))
            (at start (cappello ?loader ?g)) 

        )
        :effect (and
            
            (at start (not (is-loader-free ?loader)))            

            (at end (loaded ?c))
            (at end (not (crate-at-loading-bay ?c)))
            (at end (is-loader-free ?loader))       
            (at end (increase (loaded-group ?g) 1))
     
        )
    )
     
     (:durative-action load-fragile-heavy-create
        :parameters (?loader - loader ?c - crate)
        :duration (= ?duration 6)
        :condition (and
            
            (at start (crate-at-loading-bay ?c))
            (at start (can-load-heavy ?loader))
            (at start (is-loader-free ?loader))    
            (at start (not-group-crate ?c))    
            (at start (not-cappello ?loader))
            (at start (fragile ?c))
        )
        :effect (and
      
            (at start (not (is-loader-free ?loader)))            
            (at end (loaded ?c))
            (at end (not (crate-at-loading-bay ?c)))        
            (at end (is-loader-free ?loader))
            
        )
    )


    (:action finalize-group
        :parameters (?g - group)
        :precondition (>= (loaded-group ?g) (total-group ?g))
        :effect (and 
            (group-complete ?g)
        )
    )

    (:action metti-cappello-insieme
        :parameters (?l1 - loader ?l2 - loader ?g - group)
        :precondition (and (not-cappello ?l1 ) (not-cappello ?l2))
        :effect (and (not (not-cappello ?l1)) (not(not-cappello ?l2))
                    (cappello ?l1 ?g) (cappello ?l2 ?g)
                )
         
    )
    
    (:action togli-cappello-insieme
        :parameters ( ?l1 - loader ?l2 - loader ?g - group) 
        :precondition (and (cappello ?l1 ?g) (cappello ?l2 ?g) (group-complete ?g))
        :effect (and (not (cappello ?l1 ?g)) (not (cappello ?l2 ?g))
                    (not-cappello ?l1) (not-cappello ?l2))
    )
    
)
