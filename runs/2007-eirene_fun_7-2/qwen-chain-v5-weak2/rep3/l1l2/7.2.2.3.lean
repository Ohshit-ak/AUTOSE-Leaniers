import ContractForge
open ContractForge

-- 7.2.2.3: 7.2.2.3 For some users, particularly for shunting team leaders, up to twenty valid numbers may be stored for one controller type. In these cases, the identities of the controllers corresponding to these valid numbers shall be displayed with an audible and visual prompt for one to be selected. The number of the controller selected shall then be used to establish the call. If no selection is made by the user within 10 seconds the radio shall abandon the call attempt. (O)

-- L0 spec

structure Controller where
  id : Nat
  deriving DecidableEq, Repr

structure Input where
  validNumbers : List Nat
  numControllers : Nat
  elapsedMicros : Nat
  selected : Nat
  deriving DecidableEq, Repr

structure Output where
  selected : Nat
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.validNumbers.Nodup ∧ 1 ≤ i.numControllers ∧ i.numControllers ≤ 20
  post := fun i o => o.selected ∈ i.validNumbers ∧
                     o.elapsedMicros ≤ 10000000

example : Spec.pre { validNumbers := [1, 2, 3], numControllers := 3, elapsedMicros := 9000000, selected := 2 } ∧
          Spec.post { validNumbers := [1, 2, 3], numControllers := 3, elapsedMicros := 9000000, selected := 2 }
                    { selected := 2, elapsedMicros := 9000000 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { selected := x.selected, elapsedMicros := min x.elapsedMicros 10000000 }
