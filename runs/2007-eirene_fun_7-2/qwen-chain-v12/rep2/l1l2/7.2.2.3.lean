import ContractForge
open ContractForge

-- 7.2.2.3: 7.2.2.3 For some users, particularly for shunting team leaders, up to twenty valid numbers may be stored for one controller type. In these cases, the identities of the controllers corresponding to these valid numbers shall be displayed with an audible and visual prompt for one to be selected. The number of the controller selected shall then be used to establish the call. If no selection is made by the user within 10 seconds the radio shall abandon the call attempt. (O)

-- L0 spec

structure Controller where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Input where
  controllers : List Controller
  controllerType : String
  userSelection : Option Nat
  deriving DecidableEq, Repr

structure Output where
  selectedController : Nat
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.controllers.Nodup ∧ i.controllers.length ≤ 20
  post := fun i o => (o.selectedController = i.userSelection.getD 0 ∧
                      o.elapsedMicros ≤ 10000000) ↔
                 (i.userSelection.isSome →
                  ∃ c ∈ i.controllers, c.id = i.userSelection.getD 0) ∧
                 (i.userSelection.isNone →
                  o.elapsedMicros = 10000000)

example : Spec.pre { controllers := [{ id := 1, name := "Controller1" },
                                      { id := 2, name := "Controller2" }],
                     controllerType := "type1",
                     userSelection := some 1 } ∧
          Spec.post { controllers := [{ id := 1, name := "Controller1" },
                                      { id := 2, name := "Controller2" }],
                      controllerType := "type1",
                      userSelection := some 1 }
                    { selectedController := 1, elapsedMicros := 5000000 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { selectedController := x.userSelection.getD 0,
    elapsedMicros := if x.userSelection.isSome then
                      let c := x.controllers.find? (fun c' => c'.id = x.userSelection.getD 0);
                      match c with
                      | some c' => 5000000
                      | none => 10000000
                  else
                      10000000 }
