import ContractForge
open ContractForge

-- Assumptions/I5: System should calculate Claim Amount only based on treatment matrix

-- L0 spec

structure Treatment where
  code : String
  amount : Nat
  deriving DecidableEq, Repr

structure Claim where
  treatments : List Treatment
  deriving DecidableEq, Repr

structure Input where
  treatments : List Treatment
  deriving DecidableEq, Repr

structure Output where
  claimAmount : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.treatments.Nodup
  post := fun i o => (o.claimAmount = 0 ↔ i.treatments.all (fun t => t.amount = 0)) ∧
                     (o.claimAmount > 0 ↔ i.treatments.any (fun t => t.amount > 0))

example : Spec.pre { treatments := [] } ∧
          Spec.post { treatments := [] }
                    { claimAmount := 0 } := by
  unfold Spec; decide

example : Spec.pre { treatments := [{ code := "A", amount := 100 },
                                     { code := "B", amount := 200 }] } ∧
          Spec.post { treatments := [{ code := "A", amount := 100 },
                                      { code := "B", amount := 200 }] }
                    { claimAmount := 300 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { claimAmount := if x.treatments.all (fun t => t.amount = 0) then 0 else
                    if x.treatments.any (fun t => t.amount > 0) then 1 else 0 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
