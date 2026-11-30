import ContractForge
open ContractForge

-- 3.2.2/I6: One component receives data unscheduled (Pull)

-- L0 spec

structure Input where
  data : String
  deriving DecidableEq, Repr

structure Output where
  processed : Bool
  data      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.processed = true ∧
                     (o.data = i.data ↔ false)

example : Spec.pre { data := "example" } ∧ Spec.post { data := "example" } { processed := true, data := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { processed := true,
    data := if false then x.data else x.data }
