; Domain file for warehouse problem

(define (domain warehouse-domain)

    (:requirements :strips :fluents :durative-actions :typing :negative-preconditions :equality)

    (:types 
        mover loader crate loading-bay
    )

    (:predicates
        (at ?m - mover ?c - crate) ; Robot is at a crate
        ;(at-crate ?c - crate ?r - location) ; Crate is at a location
        (free ?m - mover) ; Robot is free to perform actions
        (loaded ?c - crate) ; Crate is loaded on the conveyor belt
        (loading-bay-free ?loading - loading-bay); Loading bay is free
        (mover-at-loading-bay ?m - mover) ; Robot is at the loading bay
        (crate-at-loading-bay ?c - crate) ; Crate is at the loading bay
        ;(robot-at-crate) ; Robot is at crate
        (light ?c - crate) ; Crate is light
        (heavy ?c - crate) ; Crate is heavy
    )

    (:functions
        (distance ?c - crate) ; Distance between crate and loading bay
        (weight ?c - crate) ; Weight of a crate
    )

    ; Action: Move a robot to a location
    (:durative-action move
        :parameters (?m - mover ?c - crate)
        :duration (= ?duration (/ (distance ?c) 10))
        :condition (and
            (at start (free ?m))
            ;(over all (not(free ?m)))
            (at start (mover-at-loading-bay ?m))
            (at start (not(at ?m ?c))) ; Robot is not at the crate
            )

        
        :effect (and
            (at start (not(free ?m)))
            (at end(at ?m ?c)) ; Robot is at the crate
            (at end(free ?m))
            (at end (not(mover-at-loading-bay ?m))) ; Robot is not at the loading bay anymore 
        )
    
    )
    ; Action: Move a light crate with one robot
    (:durative-action move-light-crate
        :parameters (?m - mover ?c - crate)
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 100))
        :condition (and
            (at start (free ?m))
            ;(over all (not(free ?m)))
            (at start(not(mover-at-loading-bay ?m)))
            (at start (light ?c))
            (at start(at ?m ?c)) ; Robot is at the crate
            (at start(> (distance ?c) 0))

        )
        :effect (and
            (at start (not(free ?m)))
            (at end(free ?m))
            (at end (not (at ?m ?c))) ; Robot is not at the crate anymore
            (at end (mover-at-loading-bay ?m))
            (at end (crate-at-loading-bay ?c))
            ;(at end(= (distance ?c) 0)); Distance to the crate is now 0
        )
    )

    ; Action: Move a heavy crate with two robots
    (:durative-action move-heavy-crate
        :parameters (?m1 - mover ?m2 - mover ?c - crate)
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 100))
        :condition (and
            (at start (at ?m1 ?c))
            (at start (at ?m2 ?c))
            (at start (free ?m1))
            (at start (free ?m2))
           ; (over all (not (free ?m1)))
            ;(over all (not (free ?m2)))
            (at start (not (mover-at-loading-bay ?m1)))
            (at start (not (mover-at-loading-bay ?m2)))
            (at start (heavy ?c))
        )
        :effect (and
            (at start (not(free ?m1)))
            (at start (not(free ?m2)))
            (at end (free ?m1))
            (at end (free ?m2))
            (at end (mover-at-loading-bay ?m1))
            (at end (mover-at-loading-bay ?m2))
            ;(at end (= (distance ?c) 0))
            (at end(not (at ?m1 ?c)))
            (at end (not (at ?m2 ?c)))
            (at end (crate-at-loading-bay ?c))
        )
    )

    ; Action: Move a light crate with two robots
    (:durative-action move-light-crate-two-robots
        :parameters (?m1 - mover ?m2 - mover ?c - crate)
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 150))
        :condition (and
            (at start (at ?m1 ?c))
            (at start (at ?m2 ?c))
            ;(over all (not(free ?m1)))
            ;(over all (not(free ?m2)))
            (at start (not(mover-at-loading-bay ?m1)))
            (at start (not(mover-at-loading-bay ?m2)))
            (at start (free ?m1))
            (at start (free ?m2))
            (at start (light ?c))
        )
        :effect (and
            (at start (not(free ?m1)))
            (at start (not(free ?m2)))
            (at end (free ?m1))
            (at end (free ?m2))
            (at end (mover-at-loading-bay ?m1)) ; Robot 1 is at the loading bay
            (at end (mover-at-loading-bay ?m2)) ; Robot 2 is at the loading bay
            ;(= (distance ?c) 0) ; Distance to the crate is now 0    
            (at end (not (at ?m1 ?c))) ; Robot 1 is not at the crate anymore
            (at end (not (at ?m2 ?c))) ; Robot 2 is not at the crate anymore
            (at end (crate-at-loading-bay ?c)) ; Crate is at the loading bay
        )
    )
        ;----------------------------------------------------------------------------
    ; Action: Load a crate onto the conveyor belt
    (:durative-action load-crate
        :parameters (?loader - loader ?c - crate)
        :duration (= ?duration 4)
        :condition (and
            (at start (crate-at-loading-bay ?c))
            (at start (loading-bay-free))
            ;(over all(not (loading-bay-free)))
            ;(= (distance ?c) 0)
        )
        :effect (and
            (at end (loaded ?c))
            (at end (not (crate-at-loading-bay ?c))) ; Crate is not at the loading bay anymore
            (at end (loading-bay-free))
        )
    )
)