(define (problem warehouse-problem-0.5)
  (:domain warehouse)
  
  (:objects
    mover1 mover2 - mover
    loader1 - loader
    loading-bay loc1 loc2 - location
    crate1 crate2 - crate
  )
  
  (:init
    ; Set up loading bay
    (loading_bay loading-bay)
    (loading_bay_clear)
    
    ; Initial positions of mover robots (both at loading bay)
    (at mover1 loading-bay)
    (at mover2 loading-bay)
    (free mover1)
    (free mover2)
    
    ; Loader is free
    (loader_free loader1)
    
    ; Crate positions as specified in Problem 0.5
    (crate_at crate1 loc1)  ; heavy crate at loc1
    (crate_at crate2 loc2)  ; light crate at loc2
    
    ; Crate weights as specified in Problem 0.5
    (= (weight crate1) 70)  ; Heavy crate (70kg)
    (= (weight crate2) 20)  ; Light crate (20kg)
    
    ; Distances from locations to loading bay as specified
    (= (distance loading-bay) 0)
    (= (distance loc1) 10)  ; 10 units from loading bay
    (= (distance loc2) 20)  ; 20 units from loading bay
    
    ; Initialize total-time
    (= (total-time) 0)
  )
  
  (:goal
    (and
      ; Both crates need to be on the conveyor
      (on_conveyor crate1)
      (on_conveyor crate2)
    )
  )
  
  ; Optimize for minimum makespan
  (:metric minimize (total-time))
)
