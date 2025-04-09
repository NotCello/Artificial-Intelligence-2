; Domain file for warehouse problem

(define (domain warehouse)

    (:requirements :strips :fluents :durative-actions :typing :negative-preconditions :equality)

    (:types 
        robot crate loading-bay
    )

    (:predicates
        (at ?r - robot ?c - crate) ; Robot is at a crate
        ;(at-crate ?c - crate ?r - location) ; Crate is at a location
        (free ?r - robot) ; Robot is free to perform actions
        (loaded ?c - crate) ; Crate is loaded on the conveyor belt
        (loading-bay-free); Loading bay is free
        (robot-at-loading-bay ?r - robot) ; Robot is at the loading bay
        ;(robot-at-crate) ; Robot is at crate
        (light ?c - crate) ; Crate is light
        (heavy ?c - crate) ; Crate is heavy
        (robot-at-loading-bay ?r - robot) ; Robot is at the loading bay
    )

    (:functions
        (distance ?c - crate) ; Distance between crate and loading bay
        (weight ?c - crate) ; Weight of a crate
    )

    ; Action: Move a robot to a location
    (:durative-action move
        :parameters (?r - robot ?c - crate)
        :duration (= ?duration (/ (distance ?c) 10))
        :condition (and
            (free ?r)
            (over all (not(free ?r)))
            (robot-at-loading-bay ?r)
            (not(at ?r ?c)) ; Robot is not at the crate
            ;(at start (free ?r))
            ;(over all (at ?r ?c)) ; Robot is at the crate
            ;(at start (not (robot-at-loading-bay ?r)))
            )
        )

        
        :effect (and
            (at ?r ?c) ; Robot is at the crate
            (free ?r)  
            (not(robot-at-loading-bay ?r)) ; Robot is not at the loading bay anymore 
        )
    )

    ; Action: Move a light crate with one robot
    (:durative-action move-light-crate
        :parameters (?r - robot ?c - crate)
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 100))
        :condition (and
            (free ?r)
            (over all (not(free ?r)))
            (not(robot-at-loading-bay ?r))
            (light ?c)
            (at ?r ?c) ; Robot is at the crate

        )
        :effect (and
            (free ?r)
            (not (at ?r ?c)) ; Robot is not at the crate anymore
            (robot-at-loading-bay ?r)
            (= (distance ?c) 0) ; Distance to the crate is now 0
        )
    )

    ; Action: Move a heavy crate with two robots
    (:durative-action move-heavy-crate
        :parameters (?r1 - robot ?r2 - robot ?c - crate)
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 100))
        :condition (and
            (at ?r1 ?c)
            (at ?r2 ?c)
            (free ?r1)
            (free ?r2)
            (over all (not(free ?r1)))
            (over all (not(free ?r2)))
            (not(robot-at-loading-bay ?r1))
            (not(robot-at-loading-bay ?r2))
            (heavy ?c)
        )
        :effect (and
            (free ?r1)
            (free ?r2)
            (robot-at-loading-bay ?r1) ; Robot 1 is at the loading bay
            (robot-at-loading-bay ?r2) ; Robot 2 is at the loading bay
            (= (distance ?c) 0) ; Distance to the crate is now 0    
            (not (at ?r1 ?c)) ; Robot 1 is not at the crate anymore
            (not (at ?r2 ?c)) ; Robot 2 is not at the crate anymore
    
    )

    ; Action: Move a light crate with two robots
    (:durative-action move-light-crate-two-robots
        :parameters (?r1 - robot ?r2 - robot ?c - crate)
        :duration (= ?duration (/ (* (distance ?from ?to) (weight ?c)) 150))
        :condition (and
            (at ?r1 ?c)
            (at ?r2 ?c)
            (over all (not(free ?r1)))
            (over all (not(free ?r2)))
            (not(robot-at-loading-bay ?r1))
            (not(robot-at-loading-bay ?r2))
            (free ?r1)
            (free ?r2)
            (light ?c)
        )
        :effect (and
            (free ?r1)
            (free ?r2)
            (robot-at-loading-bay ?r1) ; Robot 1 is at the loading bay
            (robot-at-loading-bay ?r2) ; Robot 2 is at the loading bay
            (= (distance ?c) 0) ; Distance to the crate is now 0    
            (not (at ?r1 ?c)) ; Robot 1 is not at the crate anymore
            (not (at ?r2 ?c)) ; Robot 2 is not at the crate anymore
        )
    )
;----------------------------------------------------------------------------
    ; Action: Load a crate onto the conveyor belt
    (:durative-action load-crate
        :parameters (?loader - robot ?c - crate)
        :duration (= ?duration 4)
        :condition (and
            (at ?loader ?loc)
            (at-crate ?c ?loc)
            (over all(not (loading-bay-free)))
        )
        :effect (and
            (not (at-crate ?c ?loc))
            (loaded ?c)
            (loading-bay-free)
            (at ?loader ?loc)
        )
    )
)