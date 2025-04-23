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
    )

    (:functions
        (distance ?c - crate)
        (weight ?c - crate)
        (total-group ?g - group)
        (moved-group ?g - group)
    )

    (:durative-action move-crate-not-in-a-group
        :parameters (?m - mover ?c - crate)
        :duration (= ?duration (/ (distance ?c) 10))
        :condition (and
            (at start (free ?m))
            (at start (mover-at-loading-bay ?m))
            (at start (not-at ?m ?c))
            (at start (not-group-crate ?c))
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

    (:durative-action move-crate-in-a-group
        :parameters (?m - mover ?c - crate ?g - group)
        :duration (= ?duration (/ (distance ?c) 10))
        :condition (and
            (at start (free ?m))
            (at start (mover-at-loading-bay ?m))
            (at start (not-at ?m ?c))
            (at start (crate-group ?c ?g))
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
            (at start (> (distance ?c) 0))
            (at start (not-group-crate ?c))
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
            (at start (not-group-crate ?c))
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
            
        )
    )

    (:durative-action move-heavy-group
        :parameters (?m1 - mover ?m2 - mover ?c - crate ?g - group)
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 100))
        :condition (and
            (at start (at ?m1 ?c))
            (at start (at ?m2 ?c))
            (at start (free ?m1))
            (at start (free ?m2))
            (at start (mover-not-at-loading-bay ?m1))
            (at start (mover-not-at-loading-bay ?m2))
            (at start (heavy ?c))
            (at start (crate-group ?c ?g))
            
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
            (at end (increase (moved-group ?g) 1))
        )
    )

    (:durative-action move-light-crate-two-robots
        :parameters (?m1 - mover ?m2 - mover ?c - crate ?g - group)
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 150))
        :condition (and
            (at start (at ?m1 ?c))
            (at start (at ?m2 ?c))
            (at start (mover-not-at-loading-bay ?m1))
            (at start (mover-not-at-loading-bay ?m2))
            (at start (free ?m1))
            (at start (free ?m2))
            (at start (light ?c))
            (at start (not-group-crate ?c))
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
        )
        :effect (and
            
            (at start (not (is-loader-free ?loader)))            

            (at end (loaded ?c))
            (at end (not (crate-at-loading-bay ?c)))
            (at end (is-loader-free ?loader))            
            
        )
    )

    (:durative-action move-light-group
        :parameters (?m1 - mover ?c - crate ?g - group)
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 100))
        :condition (and
            (at start (at ?m1 ?c))
            (at start (mover-not-at-loading-bay ?m1))
            (at start (free ?m1))
            (at start (light ?c))
            (at start (crate-group ?c ?g))
        )
        :effect (and
            (at start (not (free ?m1)))
            (at end (free ?m1))
            (at end (mover-at-loading-bay ?m1))
            (at end (not (at ?m1 ?c)))
            (at end (not-at ?m1 ?c))
            (at end (crate-at-loading-bay ?c))
            (at end (increase (moved-group ?g) 1))
        )
    )

    

    (:action finalize-group
        :parameters (?g - group)
        :precondition (>= (moved-group ?g) (total-group ?g))
        :effect (and 
            (group-complete ?g)
        )
    )
)
