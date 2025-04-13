(define (domain warehouse-domain)

    (:requirements :strips :fluents :durative-actions :typing :equality)

    (:types 
        mover loader crate loading-bay group      
    )

    (:constants
        groupA groupB - group
        ;loader1 loader2 - loader
    )

    (:predicates
        (at ?m - mover ?c - crate)                ; Il mover è in corrispondenza della crate
        (not-at ?m - mover ?c - crate)            ; Predicato complementare a (at ?m ?c)
        (free ?m - mover)                         ; Il mover è libero di agire
        (loaded ?c - crate)                       ; Crate caricata sulla linea trasportatrice
        ;(loading-bay-free)                        ; La zona di carico è libera
        (mover-at-loading-bay ?m - mover)         ; Il mover si trova alla loading bay
        (mover-not-at-loading-bay ?m - mover)     ; Predicato complementare a (mover-at-loading-bay ?m)
        (crate-at-loading-bay ?c - crate)         ; La crate è in corrispondenza della loading bay
        (light ?c - crate)                        ; Crate leggera
        (heavy ?c - crate)                        ; Crate pesante
        (crate-group ?c - crate ?g - group)       ; associa la crate ad un gruppo
        (group-complete ?g - group)               ; Gruppo completo
        (loader-bay-free ?l - loader)             ; La zona di carico è libera
        (can-load-heavy ?l - loader)               ; Il loader sa caricare casse pesanti

    )

    (:functions
        (distance ?c - crate)                     ; Distanza tra la crate e la loading bay
        (weight ?c - crate)                       ; Peso della crate
        (total-group ?g - group)                   ; Numero totale di crate nel gruppo
        (moved-group ?g - group)                    ; Numero di crate già caricate nel gruppo

    )

    ;; Azione: Muove un mover verso una crate
    (:durative-action move
        :parameters (?m - mover ?c - crate)
        :duration (= ?duration (/ (distance ?c) 10))
        :condition (and
            (at start (free ?m))
            (at start (mover-at-loading-bay ?m))
            (at start (not-at ?m ?c))              ; Usa il predicato positivo complementare
        )
        :effect (and
            (at start (not (free ?m)))
            (at end (at ?m ?c))                    ; Il mover raggiunge la crate
            (at end (free ?m))
            (at end (not (mover-at-loading-bay ?m))) 
            (at end (not-at ?m ?c))                ; Rimuove il complemento, ora che (at ?m ?c) è vero
            (at end (mover-not-at-loading-bay ?m))   ; Aggiorna il predicato complementare
        )
    )

    ;; Azione: Muovi una crate leggera con un solo mover
    (:durative-action move-light-crate
        :parameters (?m - mover ?c - crate)
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 100))
        :condition (and
            (at start (free ?m))
            (at start (mover-not-at-loading-bay ?m))  ; È richiesto che il mover NON sia alla loading bay
            (at start (light ?c))
            (at start (at ?m ?c))                     ; Il mover deve trovarsi già in corrispondenza della crate
            (at start (> (distance ?c) 0))
        )
        :effect (and
            (at start (not (free ?m)))
            (at end (free ?m))
            (at end (not (at ?m ?c)))                ; Il mover non è più in corrispondenza della crate
            (at end (not-at ?m ?c))
            (at end (mover-at-loading-bay ?m))        ; Il mover raggiunge la loading bay
            (at end (crate-at-loading-bay ?c))        ; La crate ora si trova in loading bay
        )
    )

    ;; Azione: Muovi una crate pesante con due mover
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

    ;; Azione: Muovi una crate leggera con due mover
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

    ;; Azione: Carica una crate sulla linea trasportatrice
    (:durative-action load
        :parameters (?loader - loader ?c - crate)
        :duration (= ?duration 4)
        :condition (and
            (at start (crate-at-loading-bay ?c))
            (at start (loader-bay-free ?loader)) ; La zona di carico è libera
            ;(at start (not(light ?c))) ; La crate è pesante
            (at start (can-load-heavy ?loader)) ; Il loader è in grado di caricare casse pesanti
        )
        :effect (and
            (at end (loaded ?c))
            (at end (not (crate-at-loading-bay ?c))) ; La crate non è più in loading bay
            (at end (loader-bay-free ?loader))             ; La zona di carico risulta libera alla fine
        )
    )

        ;; Azione: Carica una crate sulla linea trasportatrice
    (:durative-action load-light-crate
        :parameters (?c -crate ?loader - loader)
        :duration (= ?duration 4)
        :condition (and
            (at start (crate-at-loading-bay ?c))
            (at start (loader-bay-free ?loader)) ; La zona di carico è libera
            (at start (light ?c)) ; La crate è leggera
            ;(= ?loader loader2) ; Il loader è il secondo
        )
        :effect (and
            (at end (loaded ?c))
            (at end (not (crate-at-loading-bay ?c)))        ; La crate non è più in loading bay
            (at end (loader-bay-free ?loader))             ; La zona di carico risulta libera alla fine
        )
    )


    ;; Azione: Muovi una crate leggera con due mover
    (:durative-action move-light-groupA
        :parameters (?m1 - mover ?c - crate ?g - group)
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 100))
        :condition (and
            (at start (at ?m1 ?c))
            ;(at start (at ?m2 ?c))
            (at start (mover-not-at-loading-bay ?m1))
            ;(at start (mover-not-at-loading-bay ?m2))
            (at start (free ?m1))
            ;(at start (free ?m2))
            (at start (light ?c))
            
            (at start (crate-group ?c ?g)) ; La crate è parte del gruppo A                
            
        )
        :effect (and
            (at start (not (free ?m1)))
            ;(at start (not (free ?m2)))
            (at end (free ?m1))
            ;(at end (free ?m2))
            (at end (mover-at-loading-bay ?m1))
            ;(at end (mover-at-loading-bay ?m2))
            (at end (not (at ?m1 ?c)))
            ;(at end (not (at ?m2 ?c)))
            (at end (not-at ?m1 ?c))
            ;(at end (not-at ?m2 ?c))
            (at end (crate-at-loading-bay ?c))
            ;(at end (loaded ?c))
            (at end (increase (moved-group ?g) 1))

        )
    )

    ;; Azione: Muovi una crate leggera con due mover
    (:durative-action move-heavy-groupA
        :parameters (?m1 - mover ?c - crate ?g - group)
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 100))
        :condition (and
            (at start (at ?m1 ?c))
            ;(at start (at ?m2 ?c))
            (at start (mover-not-at-loading-bay ?m1))
            ;(at start (mover-not-at-loading-bay ?m2))
            (at start (free ?m1))
            ;(at start (free ?m2))
            (at start (heavy ?c))
            
            (at start (crate-group ?c ?g)) ; La crate è parte del gruppo A                
            
        )
        :effect (and
            (at start (not (free ?m1)))
            ;(at start (not (free ?m2)))
            (at end (free ?m1))
            ;(at end (free ?m2))
            (at end (mover-at-loading-bay ?m1))
            ;(at end (mover-at-loading-bay ?m2))
            (at end (not (at ?m1 ?c)))
            ;(at end (not (at ?m2 ?c)))
            (at end (not-at ?m1 ?c))
            ;(at end (not-at ?m2 ?c))
            (at end (crate-at-loading-bay ?c))
            ;(at end (loaded ?c))
            (at end (increase (moved-group ?g) 1))

        )
    )

    (:action finalize-group
        :parameters ( ?g - group)
        :precondition (>= (moved-group ?g) (total-group ?g))
            ;(crate-group ?c ?g)
            ;(loaded ?c)
        
        :effect (and 
            (group-complete ?g) ; Il gruppo è completo
        )
    )
    

    ;; Azione: Muovi una crate leggera con due mover
    (:durative-action move-light-groupB
        :parameters (?m1 - mover ?m2 - mover ?c - crate ?g - group )
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 100))
        :condition (and
            (at start (at ?m1 ?c))
            ;(at start (at ?m2 ?c))
            (at start (mover-not-at-loading-bay ?m1))
            ;(at start (mover-not-at-loading-bay ?m2))
            (at start (free ?m1))
            ;(at start (free ?m2))
            (at start (light ?c))

            (at start (crate-group ?c ?g)) ; La crate è parte del gruppo B
            ;(at start (group-complete-A ?g))
            ;(at start (not (loaded ?c)))       ; La crate non è caricata
            (at start (group-complete groupA))
            
        )
        :effect (and
            (at start (not (free ?m1)))
            ;(at start (not (free ?m2)))
            (at end (free ?m1))
            ;(at end (free ?m2))
            (at end (mover-at-loading-bay ?m1))
            ;(at end (mover-at-loading-bay ?m2))
            (at end (not (at ?m1 ?c)))
            ;(at end (not (at ?m2 ?c)))
            (at end (not-at ?m1 ?c))
            ;(at end (not-at ?m2 ?c))
            (at end (crate-at-loading-bay ?c))

            ;(at end (loaded ?c))
            (at end (increase (moved-group ?g) 1))
        )
    )

    ;; Azione: Muovi una crate leggera con due mover
    (:durative-action move-heavy-groupB
        :parameters (?m1 - mover ?m2 - mover ?c - crate ?g - group )
        :duration (= ?duration (/ (* (distance ?c) (weight ?c)) 100))
        :condition (and
            (at start (at ?m1 ?c))
            ;(at start (at ?m2 ?c))
            (at start (mover-not-at-loading-bay ?m1))
            ;(at start (mover-not-at-loading-bay ?m2))
            (at start (free ?m1))
            ;(at start (free ?m2))
            (at start (heavy ?c))

            (at start (crate-group ?c ?g)) ; La crate è parte del gruppo B
            ;(at start (group-complete-A ?g))
            ;(at start (not (loaded ?c)))       ; La crate non è caricata
            (at start (group-complete groupA))
            
        )
        :effect (and
            (at start (not (free ?m1)))
            ;(at start (not (free ?m2)))
            (at end (free ?m1))
            ;(at end (free ?m2))
            (at end (mover-at-loading-bay ?m1))
            ;(at end (mover-at-loading-bay ?m2))
            (at end (not (at ?m1 ?c)))
            ;(at end (not (at ?m2 ?c)))
            (at end (not-at ?m1 ?c))
            ;(at end (not-at ?m2 ?c))
            (at end (crate-at-loading-bay ?c))

            ;(at end (loaded ?c))
            (at end (increase (moved-group ?g) 1))
        )
    )

    (:action finalize-groupB
        :parameters (?c - crate ?g - group)
        :precondition (>= (moved-group ?g) (total-group ?g))
            ;(crate-group ?c ?g)
            ;(loaded ?c)
        
        :effect (and 
            (group-complete ?g) ; Il gruppo B è completo
        )
    )
)
