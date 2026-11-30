import ContractForge
open ContractForge

-- 5.2.2.74: 5.2.2.74 The driver shall be able to terminate communications (voice or data) by selecting another call. (M) Forward calls to driver handheld

-- L0 spec

structure Input where
  calls : List String
  deriving DecidableEq, Repr

structure Output where
  calls : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls.length ≥ 5
  post := fun i o => o.calls.length = i.calls.length - 1 ∧
                     (i.calls.contains "another_call" → o.calls.contains "another_call") ∧
                     (o.calls.length = 4 → o.calls.contains "another_call")

example : Spec.pre { calls := ["call1", "call2", "call3", "call4", "call5", "another_call"] } ∧
          Spec.post { calls := ["call1", "call2", "call3", "call4", "call5", "another_call"] }
                    { calls := ["call1", "call2", "call3", "call4", "another_call"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { calls := x.calls.drop 1 }
