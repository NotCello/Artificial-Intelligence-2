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
        (not-free ?m - mover)  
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
        (loading-bay-free ?lb - loading-bay)
        (not-loading-bay-free ?lb - loading-bay) 
        (together ?m1 - mover ?m2 - mover)
        (not-together ?m - mover)

        (mover-with-crate ?m - mover ?c - crate)
        (is-charging ?m - mover)
        (not-charging ?m - mover)
        (is-moving ?m - mover)
        (not-moving ?m - mover)
    )
        
    

    (:functions
        (distance ?c - crate)
        (weight ?c - crate)
        (total-group ?g - group)
        (loaded-group ?g - group)
        (battery ?m - mover)
    )

    (:durative-action move-to-crate
        :parameters (?m - mover ?c - crate)
        :duration (= ?duration (/ (distance ?c) 10))
        :condition (and
            (at start (free ?m))
            (at start (mover-at-loading-bay ?m))
            (at start (not-at ?m ?c))
            (at start (>= (battery ?m) (/ (distance ?c) 10)))  
            (at start (not-charging ?m))   
        )
        :effect (and
            (at start (not (free ?m)))
            (at end (at ?m ?c))
            (at end (free ?m))
            (at end (not (mover-at-loading-bay ?m)))
            (at end (not(not-at ?m ?c)))
            (at end (mover-not-at-loading-bay ?m))
            (at end (decrease (battery ?m) (/ (distance ?c) 10)))
            (at start (is-moving ?m))
            (at end (not (is-moving ?m)))
            (at start (not(not-moving ?m)))
            (at end (not-moving ?m))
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
            (at start (>= (battery ?m) (/ (* (distance ?c) (weight ?c)) 100)))
            
        )
        :effect (and
            
            (at start (not (free ?m)))
            (at start (not-free ?m))
            
            (at end (not (at ?m ?c)))
            (at end (not-at ?m ?c))
            (at end (mover-at-loading-bay ?m))

            (at end (mover-with-crate ?m ?c))
            (at end (decrease (battery ?m) (/ (* (distance ?c) (weight ?c)) 100)))
            (at start (is-moving ?m))
            (at end (not (is-moving ?m)))
            (at start (not(not-moving ?m)))
            (at end (not-moving ?m))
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
            (at start (>= (battery ?m1) (/ (* (distance ?c) (weight ?c)) 100)))
            (at start (>= (battery ?m2) (/ (* (distance ?c) (weight ?c)) 100)))

        )
        :effect (and
            
            (at start (not (free ?m1)))
            (at start (not-free ?m1))
            (at start (not (free ?m2)))
            (at start (not-free ?m2))


            (at end (mover-at-loading-bay ?m1))
            (at end (mover-at-loading-bay ?m2))
            (at end (not (at ?m1 ?c)))
            (at end (not (at ?m2 ?c)))
            (at end (not-at ?m1 ?c))
            (at end (not-at ?m2 ?c))
            
            (at end (together ?m1 ?m2))
            (at end (not (not-together ?m1)))
            (at end (not (not-together ?m2)))

            (at end (mover-with-crate ?m1 ?c))
            (at end (mover-with-crate ?m2 ?c))

            (at end (decrease (battery ?m1) (/ (* (distance ?c) (weight ?c)) 100)))
            (at end (decrease (battery ?m2) (/ (* (distance ?c) (weight ?c)) 100)))
            
            (at start (is-moving ?m1))
            (at end (not (is-moving ?m1)))
            (at start (not(not-moving ?m1)))
            (at end (not-moving ?m1))
            (at start (is-moving ?m2))
            (at end (not (is-moving ?m2)))
            (at start (not(not-moving ?m2)))
            (at end (not-moving ?m2))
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
            (at start (>= (battery ?m1) (/ (* (distance ?c) (weight ?c)) 150)))
            (at start (>= (battery ?m2) (/ (* (distance ?c) (weight ?c)) 150)))

        )
        :effect (and
            
            (at start (not (free ?m1)))
            (at start (not-free ?m1))
            (at start (not (free ?m2)))
            (at start (not-free ?m2))

            (at end (mover-at-loading-bay ?m1))
            (at end (mover-at-loading-bay ?m2))
            (at end (not (at ?m1 ?c)))
            (at end (not (at ?m2 ?c)))
            (at end (not-at ?m1 ?c))
            (at end (not-at ?m2 ?c))
            
            (at end (together ?m1 ?m2))
            (at end (not (not-together ?m1)))
            (at end (not (not-together ?m2)))

            (at end (mover-with-crate ?m1 ?c))
            (at end (mover-with-crate ?m2 ?c))

            (at end (decrease (battery ?m1) (/ (* (distance ?c) (weight ?c)) 150)))
            (at end (decrease (battery ?m2) (/ (* (distance ?c) (weight ?c)) 150)))

            (at start (is-moving ?m1))
            (at end (not (is-moving ?m1)))
            (at start (not(not-moving ?m1)))
            (at end (not-moving ?m1))
            (at start (is-moving ?m2))
            (at end (not (is-moving ?m2)))
            (at start (not(not-moving ?m2)))
            (at end (not-moving ?m2))
        )
    )

    (:durative-action load
        :parameters (?loader - loader ?c - crate ?lb - loading-bay)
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
            (at start (not (crate-at-loading-bay ?c)))        
            (at end (is-loader-free ?loader))
            (at start (loading-bay-free ?lb))
            (at start (not (not-loading-bay-free ?lb)))
            
        )
    )

    (:durative-action load-light-crate
        :parameters (?c - crate ?loader - loader ?lb - loading-bay)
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
            (at start (not (crate-at-loading-bay ?c)))
            (at end (is-loader-free ?loader))      
            (at start (loading-bay-free ?lb))
            (at start (not (not-loading-bay-free ?lb)))      

        )
    )

    

     (:durative-action load-group
        :parameters (?loader - loader ?c - crate ?g - group ?lb - loading-bay)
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
            (at start (not (crate-at-loading-bay ?c)))        
            (at end (is-loader-free ?loader))
            (at end (increase (loaded-group ?g) 1))
            (at start (loading-bay-free ?lb))
            (at start (not (not-loading-bay-free ?lb)))
        )
    )
     
     (:durative-action load-light-crate-group
        :parameters (?c - crate ?loader - loader ?g - group ?lb - loading-bay)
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
            (at start (not (crate-at-loading-bay ?c)))
            (at end (is-loader-free ?loader))       
            (at end (increase (loaded-group ?g) 1))
            (at start (loading-bay-free ?lb))
            (at start (not (not-loading-bay-free ?lb)))
     
        )
    )
     
     (:durative-action load-heavy-fragile-group
        :parameters (?c - crate ?loader - loader ?g - group ?lb - loading-bay)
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
            (at start (not (crate-at-loading-bay ?c)))
            (at end (is-loader-free ?loader))       
            (at end (increase (loaded-group ?g) 1))
            (at start (loading-bay-free ?lb))
            (at start (not (not-loading-bay-free ?lb)))
     
        )
     )

     (:durative-action load-fragile-crate
        :parameters (?c - crate ?loader - loader ?lb - loading-bay)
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
            (at start (not (crate-at-loading-bay ?c)))
            (at end (is-loader-free ?loader)) 
            (at start (loading-bay-free ?lb))
            (at start (not (not-loading-bay-free ?lb)))          

        )
    )
     
     
     (:durative-action load-fragile-group
        :parameters (?c - crate ?loader - loader ?g - group ?lb - loading-bay)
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
            (at start (not (crate-at-loading-bay ?c)))
            (at end (is-loader-free ?loader))       
            (at end (increase (loaded-group ?g) 1))
            (at start (loading-bay-free ?lb))
            (at start (not (not-loading-bay-free ?lb)))
     
        )
    )
     
     (:durative-action load-fragile-heavy-create
        :parameters (?loader - loader ?c - crate ?lb - loading-bay)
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
            (at start (not (crate-at-loading-bay ?c)))        
            (at end (is-loader-free ?loader))
            (at start (loading-bay-free ?lb))
            (at start (not (not-loading-bay-free ?lb)))
            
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


    (:action drop
        :parameters (?m - mover ?c - crate ?lb - loading-bay )
        :precondition (and 
            
            (mover-at-loading-bay ?m) 
            (not-free ?m)
            (loading-bay-free ?lb)
            (not-together ?m)
            (mover-with-crate ?m ?c)
            
            )
        
        :effect (and 
            
             (crate-at-loading-bay ?c)
             (free ?m)
             (not (not-free ?m))
             (not-loading-bay-free ?lb)
             (not (loading-bay-free ?lb))
             (not (mover-with-crate ?m ?c))

             
        )             
    )     


    (:action drop-together
        :parameters (?m1 ?m2 - mover ?c - crate ?lb - loading-bay )
        :precondition (and 
            
            (mover-at-loading-bay ?m1) 
            (not-free ?m1)

            (mover-at-loading-bay ?m2) 
            (not-free ?m2)

            (loading-bay-free ?lb)
            (together ?m1 ?m2)

            (mover-with-crate ?m1 ?c)
            (mover-with-crate ?m2 ?c)
            
            )
        
        :effect (and 
            
             (crate-at-loading-bay ?c)
             (free ?m1)
             (not (not-free ?m1))
             (free ?m2)
             (not (not-free ?m2))
             (not-loading-bay-free ?lb)
             (not (loading-bay-free ?lb))

            (not-together ?m1)
            (not-together ?m2)
            (not (together ?m1 ?m2))

            (not (mover-with-crate ?m1 ?c))
            (not (mover-with-crate ?m2 ?c))
             
        )             
    ) 

    (:durative-action charge-battery
        :parameters (?m - mover ?lb - loading-bay)
        :duration (= ?duration 5)
        :condition (and 
            (over all (mover-at-loading-bay ?m))
            (at start (not-charging ?m))
            (over all (not-moving ?m))
        )
        :effect (and             
            (at end (mover-at-loading-bay ?m))
            (at end (assign (battery ?m) 20))
            (at start (is-charging ?m))
            (at end (not (is-charging ?m)))
            (at start (not (not-charging ?m)))
            (at end (not-charging ?m))        
        )
        
    )
        
)