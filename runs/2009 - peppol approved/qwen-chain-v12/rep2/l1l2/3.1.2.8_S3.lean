import ContractForge
open ContractForge

-- 3.1.2.8/S3: If an economic operator decides to participate in a particular Call for Tender he can directly retrieve the relevant criteria and evidences by using the information published in the Call for Tender.

-- L0 spec

structure CallForTender where
  criteria : List String
  evidences : List String
  deriving DecidableEq, Repr

structure Input where
  tenderId : Nat
  deriving DecidableEq, Repr

structure Output where
  criteria : List String
  evidences : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.tenderId > 0
  post := fun i o => o.criteria = [toString i.tenderId, toString i.tenderId] ∧
                     o.evidences = [toString i.tenderId, toString i.tenderId]

example : Spec.pre { tenderId := 1 } ∧ Spec.post { tenderId := 1 } { criteria := ["1", "1"], evidences := ["1", "1"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { criteria := [toString x.tenderId, toString x.tenderId],
    evidences := [toString x.tenderId, toString x.tenderId] }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
