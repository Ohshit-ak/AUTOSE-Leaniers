import ContractForge
open ContractForge

-- Assumptions/I5: System should calculate Claim Amount only based on treatment matrix

-- L0 spec

structure Treatment where
  treatmentCode : String
  amount        : Nat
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
  post := fun i o => o.claimAmount = (i.treatments.map (fun t => t.amount)).sum

example : Spec.pre { treatments := [{ treatmentCode := "A1", amount := 500 },
                                      { treatmentCode := "A2", amount := 750 }] } ∧
          Spec.post { treatments := [{ treatmentCode := "A1", amount := 500 },
                                      { treatmentCode := "A2", amount := 750 }] }
                    { claimAmount := 1250 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { claimAmount := (x.treatments.map (fun t => t.amount)).sum }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
