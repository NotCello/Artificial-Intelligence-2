; Domain file for warehouse problem

(define (domain warehouse)

    (:requirements :strips :fluents :durative-actions :typing :negative-preconditions :equality)

    (:types 
        robot crate location
    )

    (:predicates
        (at ?r - robot ?loc - location) ; Robot is at a location
        (at-crate ?c - crate ?loc - location) ; Crate is at a location
        (free ?r - robot) ; Robot is free to perform actions
        (loaded ?c - crate) ; Crate is loaded on the conveyor belt
        (loading-bay-free); Loading bay is free
        (light ?c - crate) ; Crate is light
        (heavy ?c - crate) ; Crate is heavy
        (robot-at-loading-bay ?r - robot) ; Robot is at the loading bay
    )

    (:functions
        (distance ?from - location ?to - location) ; Distance between locations
        (weight ?c - crate) ; Weight of a crate
    )

    ; Action: Move a robot to a location
    (:durative-action move
        :parameters (?r - robot ?from - location ?to - location)
        :duration (= ?duration (/ (distance ?from ?to) 10))
         :condition (and
            (at start (free ?r))                       ; Robot deve essere libero per spostarsi all'inizio
            (over all (at ?r ?from))                   ; Robot rimane "at" durante l'azione
            (at start (not (robot-at-loading-bay ?r))) ; Verifica iniziale personalizzata
        )
        :effect (and
            (at start (not (at ?r ?from)))             ; Robot non si trova più nel luogo di partenza
            (at end (at ?r ?to))                       ; Robot si trova nella destinazione
  )
    )

    ; Action: Move a light crate with one robot
    (:durative-action move-light-crate
        :parameters (?r - robot ?c - crate ?from - location ?to - location)
        :duration (= ?duration (/ (* (distance ?from ?to) (weight ?c)) 100))
        :condition (and
            (at ?r ?from)
            (at-crate ?c ?from)
            (free ?r)
            (light ?c)
        )
        :effect (and
            (not (at-crate ?c ?from))
            (at-crate ?c ?to)
        )
    )

    ; Action: Move a heavy crate with two robots
    (:durative-action move-heavy-crate
        :parameters (?r1 - robot ?r2 - robot ?c - crate ?from - location ?to - location)
        :duration (= ?duration (/ (* (distance ?from ?to) (weight ?c)) 100))
        :condition (and
            (at ?r1 ?from)
            (at ?r2 ?from)
            (at-crate ?c ?from)
            (free ?r1)
            (free ?r2)
            (heavy ?c)
        )
        :effect (and
            (not (at-crate ?c ?from))
            (at-crate ?c ?to)
        )
    )

    ; Action: Move a light crate with two robots
    (:durative-action move-light-crate-two-robots
        :parameters (?r1 - robot ?r2 - robot ?c - crate ?from - location ?to - location)
        :duration (= ?duration (/ (* (distance ?from ?to) (weight ?c)) 150))
        :condition (and
            (at ?r1 ?from)
            (at ?r2 ?from)
            (at-crate ?c ?from)
            (free ?r1)
            (free ?r2)
            (light ?c)
        )
        :effect (and
            (not (at-crate ?c ?from))
            (at-crate ?c ?to)
        )
    )

    ; Action: Load a crate onto the conveyor belt
    (:durative-action load-crate
        :parameters (?loader - robot ?c - crate ?loc - location)
        :duration (= ?duration 4)
        :condition (and
            (at ?loader ?loc)
            (at-crate ?c ?loc)
            (loading-bay-free)
        )
        :effect (and
            (not (at-crate ?c ?loc))
            (loaded ?c)
            (not (loading-bay-free))
            (at ?loader ?loc)
        )
    )
)