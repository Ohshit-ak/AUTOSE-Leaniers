import ContractForge
open ContractForge

-- 3.2.4.9/S3: Validation values (e.g. certified "Yes/No" statements) should only be applied to networks where sufficient context specific data is available in order to approve this value.

-- L0 spec

structure Network where
  id         : Nat
  contextData: String
  certified  : Option Bool
  deriving DecidableEq, Repr

structure Input where
  network : Network
  deriving DecidableEq, Repr

structure Output where
  certified : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.network.contextData ≠ ""
  post := fun i o => (o.certified = true ↔ i.network.certified.getD false) ∧
                     (o.certified = false ↔ i.network.certified = none)

example : Spec.pre { network := { id := 1, contextData := "data available", certified := some true } } ∧
          Spec.post { network := { id := 1, contextData := "data available", certified := some true } }
                    { certified := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { certified := decide (x.network.certified.getD false) }
