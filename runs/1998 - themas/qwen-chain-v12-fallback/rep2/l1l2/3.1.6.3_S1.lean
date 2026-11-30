import ContractForge
open ContractForge

-- 3.1.6.3/S1: This process shall recognize the values for the requested heating or cooling unit and the ON or OFF status that is being requested.

-- L0 spec

structure Request where
  unit   : Nat
  status : String
  deriving DecidableEq, Repr

structure Input where
  heatingUnits : List Nat
  coolingUnits : List Nat
  unit         : Nat
  status       : String
  deriving DecidableEq, Repr

structure Output where
  hcsignal : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.heatingUnits.Nodup ∧ i.coolingUnits.Nodup
  post := fun i o => (o.hcsignal = "H" ↔ ∃ u ∈ i.heatingUnits, u = i.unit ∧ i.status = "ON") ∧
                     (o.hcsignal = "C" ↔ ∃ u ∈ i.coolingUnits, u = i.unit ∧ i.status = "ON") ∧
                     (o.hcsignal = "O" ↔ (i.status = "OFF" ∨ (i.unit ∉ i.heatingUnits ∧ i.unit ∉ i.coolingUnits)))

example : Spec.pre { heatingUnits := [1, 2], coolingUnits := [3, 4], unit := 1, status := "ON" } ∧
          Spec.post { heatingUnits := [1, 2], coolingUnits := [3, 4], unit := 1, status := "ON" }
                    { hcsignal := "H" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { hcsignal := if ∃ u ∈ x.heatingUnits, u = x.unit ∧ x.status = "ON" then "H" else if ∃ u ∈ x.coolingUnits, u = x.unit ∧ x.status = "ON" then "C" else if (x.status = "OFF" ∨ (x.unit ∉ x.heatingUnits ∧ x.unit ∉ x.coolingUnits)) then "O" else "N" }
