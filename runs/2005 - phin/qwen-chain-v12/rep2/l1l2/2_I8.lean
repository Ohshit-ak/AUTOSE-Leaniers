import ContractForge
open ContractForge

-- 2/I8: 2.8 System Security and Availability: Security of OM data includes the protection of data from corruption and access by unauthorized individuals, as well as the protection of the actual systems supporting OM from sabotage or other failure. A plan must be established for continuing activities when systems supporting OM are unavailable.

-- L0 spec

structure Input where
  data : String
  deriving DecidableEq, Repr

structure Output where
  data : String
  status : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data ≠ ""
  post := fun i o => o.data = i.data ∧
                     (o.status = "available" ↔ true) ∧
                     (o.status = "unavailable" ↔ false)

example : Spec.pre { data := "OM data" } ∧
          Spec.post { data := "OM data" }
                    { data := "OM data", status := "available" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { data := x.data,
    status := if true then "available" else if false then "unavailable" else "unavailable" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
