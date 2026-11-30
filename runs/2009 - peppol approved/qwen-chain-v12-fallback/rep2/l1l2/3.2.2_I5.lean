import ContractForge
open ContractForge

-- 3.2.2/I5: One component sends data unscheduled to another one (Push)

-- L0 spec

structure Input where
  data : String
  deriving DecidableEq, Repr

structure Output where
  received : Bool
  dataSent : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.received = true ∧
                     (o.dataSent = i.data ↔ false)

example : Spec.pre { data := "test" } ∧ Spec.post { data := "test" } { received := true, dataSent := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { received := true,
    dataSent := if false then x.data else x.data }
