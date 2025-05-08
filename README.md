NOTE

- con estensione della batteria, per il problem3 non è possibile trovare un plan.
mettendo ad esempio
    (= (battery mover1) 100)
    (= (battery mover2) 100)
il plan viene trovato correttamente

- aggunto predicato is-moving (e not-moving) come effetto delle azioni move-*, condizione necessaria per l'azione charge-battery, altrimenti si verificano comportamenti indesiderati.

infatti l'azione move-to-crate ha come effetto not(mover-at-loading-bay) solo at end, e pertanto durante la move il robot poteva eseguire charge-battery.


# Flowchart
```mermaid
flowchart TD
    %% Main states
    Start([Start]) --> Init[Initialize Warehouse]
    Init --> RobotState{Robot State}
    Init --> CrateState{Crate State}
    Init --> LoaderState{Loader State}
    
    %% Robot states and actions
    RobotState --> |Free & At Loading Bay| MoveR[Move to Crate]
    MoveR --> |At Crate| MoveCrate{Move Crate Type}
    
    MoveCrate --> |Light Crate| MoveLightC[Move Light Crate]
    MoveCrate --> |Heavy Crate| MoveHeavyC[Move Heavy Crate w/ 2 Robots]
    MoveCrate --> |Light + 2 Robots| MoveLightTwoR[Move Light Crate w/ 2 Robots]
    
    MoveLightC --> |At Loading Bay| DropC[Drop Crate]
    MoveHeavyC --> |At Loading Bay| DropTogetherC[Drop Crate Together]
    MoveLightTwoR --> |At Loading Bay| DropTogetherC
    
    DropC --> RobotState
    DropTogetherC --> RobotState
    ChargeB --> RobotState
    
    %% Crate states and loading actions
    CrateState --> |At Loading Bay| LoadingAction{Loading Action}
    
    LoadingAction --> |Regular Crate| LoadC[Load Crate]
    LoadingAction --> |Light Crate| LoadLightC[Load Light Crate]
    LoadingAction --> |Group Crate| LoadGroupC[Load Group Crate]
    LoadingAction --> |Light Group Crate| LoadLightGroupC[Load Light Group Crate]
    LoadingAction --> |Fragile Crate| LoadFragileC[Load Fragile Crate]
    LoadingAction --> |Fragile Group Crate| LoadFragileGroupC[Load Fragile Group Crate]
    LoadingAction --> |Heavy Fragile Group| LoadHeavyFragileG[Load Heavy Fragile Group]
    LoadingAction --> |Fragile Heavy Crate| LoadFragileHeavyC[Load Fragile Heavy Crate]
    
    LoadC --> |Loaded| LoadedCrates[Loaded Crates]
    LoadLightC --> |Loaded| LoadedCrates
    LoadGroupC --> |Loaded| LoadedCrates
    LoadLightGroupC --> |Loaded| LoadedCrates
    LoadFragileC --> |Loaded| LoadedCrates
    LoadFragileGroupC --> |Loaded| LoadedCrates
    LoadHeavyFragileG --> |Loaded| LoadedCrates
    LoadFragileHeavyC --> |Loaded| LoadedCrates
    
    %% Group tracking
    LoadedCrates --> |Group Crates| GroupTracking[Group Tracking]
    GroupTracking --> |Group Complete| FinalizeG[Finalize Group]
    
    %% Loader management
    LoaderState --> |Not Wearing Hat| MettiCappello[Assign Loaders to Group]
    LoaderState --> |Wearing Hat & Group Complete| TogliCappello[Remove Loaders from Group]
    
    MettiCappello --> LoaderState
    TogliCappello --> LoaderState
    FinalizeG --> |Group Complete| GroupComplete[Group Complete]
    
    %% Battery management for robots
    RobotState --> |Low Battery| NeedCharge[Need Charge]
    NeedCharge --> ChargeB[Charge Battery]
    
    %% Legend
    classDef state fill:#f9f,stroke:#333,stroke-width:2px;
    classDef action fill:#bbf,stroke:#333,stroke-width:2px;
    classDef decision fill:#bfb,stroke:#333,stroke-width:2px;
    
    class RobotState,CrateState,LoaderState,GroupComplete,LoadedCrates,NeedCharge state;
    class MoveR,MoveLightC,MoveHeavyC,MoveLightTwoR,DropC,DropTogetherC,ChargeB,LoadC,LoadLightC,LoadGroupC,LoadLightGroupC,LoadFragileC,LoadFragileGroupC,LoadHeavyFragileG,LoadFragileHeavyC,MettiCappello,TogliCappello,FinalizeG action;
    class MoveCrate,LoadingAction decision;

```