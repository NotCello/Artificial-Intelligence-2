(define (problem warehouse-problem-0.5)
  (:domain warehouse)

  ;; --------------------------------------------------
  ;; OBJECT DECLARATIONS
  ;; --------------------------------------------------
  (:objects
    mover1 mover2 - mover
    loader1 - loader
    loading-bay loc1 loc2 - location
    crate1 crate2 - crate
  )

  ;; --------------------------------------------------
  ;; INITIAL CONDITIONS
  ;; --------------------------------------------------
  (:init
    ;; Mark the loading-bay as a loading bay and clear
    (loading_bay loading-bay)
    (loading_bay_clear)

    ;; Movers start at the loading bay, both are free
    (at mover1 loading-bay)
    (at mover2 loading-bay)
    (free mover1)
    (free mover2)

    ;; Loader is free
    (loader_free loader1)

    ;; Crate positions:
    ;;   crate1 (heavy) is at loc1 (10 units away)
    ;;   crate2 (light) is at loc2 (20 units away)
    (crate_at crate1 loc1)
    (crate_at crate2 loc2)

    ;; Weights
    (= (weight crate1) 70)    ; Heavy crate
    (= (weight crate2) 20)    ; Light crate

    ;; Distances to loading bay
    (= (distance loading-bay) 0)
    (= (distance loc1) 10)
    (= (distance loc2) 20)

    ;; Initialize total-time
    (= (total-time) 0)

    ;; Optional note: crate1 and crate2 belong to group A (extension 1).
    ;; This is NOT modeled directly as a predicate, but you can reference it in comments.
  )

  ;; --------------------------------------------------
  ;; GOAL
  ;; Both crates must end up on the conveyor belt
  ;; --------------------------------------------------
  (:goal
    (and
      (on_conveyor crate1)
      (on_conveyor crate2)
    )
  )

  ;; --------------------------------------------------
  ;; METRIC: MINIMIZE TOTAL-TIME
  ;; --------------------------------------------------
  (:metric minimize (total-time))
)
