import ContractForge
open ContractForge

-- Assumptions/I2#2: The user will not alter any information about treatment, which is populating from the system

-- L0 spec

structure Treatment where
  id   : Nat
  name : String
  deriving DecidableEq, Repr

structure Input where
  treatments : List Treatment
  userActions : List String
  deriving DecidableEq, Repr

structure Output where
  updatedTreatments : List Treatment
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.userActions.length = 0
  post := fun i o => o.updatedTreatments = i.treatments

example : Spec.pre { treatments := [{ id := 1, name := "Treatment A" }],
                     userActions := [] } ∧
          Spec.post { treatments := [{ id := 1, name := "Treatment A" }],
                      userActions := [] }
                    { updatedTreatments := [{ id := 1, name := "Treatment A" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { updatedTreatments := x.treatments }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
