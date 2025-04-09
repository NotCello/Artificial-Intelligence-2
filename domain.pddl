(define (domain warehouse)
  (:requirements :typing :durative-actions :fluents :numeric-fluents :duration-inequalities :strips :negative-preconditions :equality)

  (:types
    robot location crate - object
    mover loader - robot
  )

  (:predicates
    (at ?r - mover ?l - location)                  ; mover robot r is at location l
    (crate_at ?c - crate ?l - location)            ; crate c is at location l
    (carrying ?m - mover ?c - crate)               ; mover m is carrying crate c
    (carrying_together ?m1 ?m2 - mover ?c - crate) ; movers m1 and m2 are carrying crate c together
    (free ?m - mover)                              ; mover m is free (not carrying anything)
    (loading_bay_clear)                            ; loading bay is clear
    (loading_bay ?l - location)                    ; l is the loading bay location
    (on_conveyor ?c - crate)                       ; crate c is on the conveyor belt
    (loader_free ?ld - loader)                     ; loader ld is free
  )

  (:functions
    (weight ?c - crate)      ; weight of crate in kg
    (distance ?l - location) ; distance from l to loading bay in distance units
    ; (total-time)             ; total time elapsed (for metric)
  )

  ;; MOVER ACTIONS
  ;;--------------------------------------------------------------------------------

  ;; Move a free mover robot with no crate
  (:durative-action move
    :parameters (?m - mover ?from - location ?to - location)
    :duration (= ?duration (/ (distance ?to) 10))
    :condition (and (at start (at ?m ?from)) (at start (free ?m))
    )
    :effect (and
      (at start (not (at ?m ?from)))
      (at end (at ?m ?to))
    )
  )

  ;; Single mover picks up a light crate
  (:durative-action pick_up_light
    :parameters (?m - mover ?c - crate ?l - location)
    :duration (= ?duration 0.1)
    :condition (and
      (at start (at ?m ?l))
      (at start (crate_at ?c ?l))
      (at start (free ?m))
      (at start (< (weight ?c) 50))
    )
    :effect (and
      (at start (not (free ?m)))
      (at start (not (crate_at ?c ?l)))
      (at end (carrying ?m ?c))
    )
  )

  ;; Two movers pick up a crate together (light or heavy)
  (:durative-action pick_up_together
    :parameters (?m1 ?m2 - mover ?c - crate ?l - location)
    :duration (= ?duration 0.1)
    :condition (and
      (at start (at ?m1 ?l))
      (at start (at ?m2 ?l))
      (at start (free ?m1))
      (at start (free ?m2))
      (at start (crate_at ?c ?l))
      (at start (not (= ?m1 ?m2)))
    )
    :effect (and
      (at start (not (free ?m1)))
      (at start (not (free ?m2)))
      (at start (not (crate_at ?c ?l)))
      (at end (carrying_together ?m1 ?m2 ?c))
    )
  )

  ;; Single mover transports a light crate
  (:durative-action move_light_crate
    :parameters (?m - mover ?c - crate ?from - location ?to - location)
    :duration (= ?duration (/ (* (distance ?from) (weight ?c)) 100))
    :condition (and
      (at start (at ?m ?from))
      (at start (carrying ?m ?c))
      (at start (< (weight ?c) 50))
    )
    :effect (and
      (at start (not (at ?m ?from)))
      (at end (at ?m ?to))
    )
  )

  ;; Two movers transport a crate together (for light crates)
  (:durative-action move_light_crate_together
    :parameters (?m1 ?m2 - mover ?c - crate ?from - location ?to - location)
    :duration (= ?duration (/ (* (distance ?from) (weight ?c)) 150))
    :condition (and
      (at start (at ?m1 ?from))
      (at start (at ?m2 ?from))
      (at start (carrying_together ?m1 ?m2 ?c))
      (at start (< (weight ?c) 50)) ; Light crates
    )
    :effect (and
      (at start (not (at ?m1 ?from)))
      (at start (not (at ?m2 ?from)))
      (at end (at ?m1 ?to))
      (at end (at ?m2 ?to))
    )
  )

  ;; Two movers transport a crate together (for heavy crates)
  (:durative-action move_heavy_crate_together
    :parameters (?m1 ?m2 - mover ?c - crate ?from - location ?to - location)
    :duration (= ?duration (/ (* (distance ?from) (weight ?c)) 100))
    :condition (and
      (at start (at ?m1 ?from))
      (at start (at ?m2 ?from))
      (at start (carrying_together ?m1 ?m2 ?c))
      (at start (>= (weight ?c) 50)) ; Heavy crates
    )
    :effect (and
      (at start (not (at ?m1 ?from)))
      (at start (not (at ?m2 ?from)))
      (at end (at ?m1 ?to))
      (at end (at ?m2 ?to))
    )
  )

  ;; Single mover drops a light crate at the loading bay
  (:durative-action drop_light_crate
    :parameters (?m - mover ?c - crate ?l - location)
    :duration (= ?duration 0.1)
    :condition (and
      (at start (at ?m ?l))
      (at start (carrying ?m ?c))
      (at start (loading_bay ?l))
      (at start (loading_bay_clear))
      (at start (< (weight ?c) 50))
    )
    :effect (and
      (at start (not (carrying ?m ?c)))
      (at start (not (loading_bay_clear)))
      (at end (free ?m))
      (at end (crate_at ?c ?l))
    )
  )

  ;; Two movers drop a crate at the loading bay
  (:durative-action drop_crate_together
    :parameters (?m1 ?m2 - mover ?c - crate ?l - location)
    :duration (= ?duration 0.1)
    :condition (and
      (at start (at ?m1 ?l))
      (at start (at ?m2 ?l))
      (at start (carrying_together ?m1 ?m2 ?c))
      (at start (loading_bay ?l))
      (at start (loading_bay_clear))
    )
    :effect (and
      (at start (not (carrying_together ?m1 ?m2 ?c)))
      (at start (not (loading_bay_clear)))
      (at end (free ?m1))
      (at end (free ?m2))
      (at end (crate_at ?c ?l))
    )
  )

  ;; LOADER ACTION
  ;;--------------------------------------------------------------------------------

  ;; Loader loads a crate onto the conveyor belt
  (:durative-action load_crate
    :parameters (?ld - loader ?c - crate ?loc - location)
    :duration (= ?duration 4)
    :condition (and
      (at start (crate_at ?c ?loc))
      (at start (loading_bay ?loc))
      (at start (loader_free ?ld))
    )
    :effect (and
      (at start (not (loader_free ?ld)))
      (at start (not (crate_at ?c ?loc)))
      (at end (on_conveyor ?c))
      (at end (loading_bay_clear))
      (at end (loader_free ?ld))
    )
  )
)
