import ContractForge
open ContractForge

-- 4.1.2: 4.1.2 Three distinct mobile radio types are required, based on the type of role they will perform and the environment in which they will operate, as follows: (I) a) Cab radio for use by the driver of a train and/or by other on-train systems, eg ERTMS/ETCS; b) General purpose radio for general use by railway personnel; c) Operational radio for use by railway personnel involved in train operations such as shunting and trackside maintenance. Note: It is possible that the General purpose and Operational radios may have a number of variants to meet railway requirements (eg handheld and vehicle mounted).

-- L0 spec

structure Input where
  cabRadio   : String
  generalRadio : String
  operationalRadio : String
  deriving DecidableEq, Repr

structure Output where
  cabRadio   : String
  generalRadio : String
  operationalRadio : String
  deriving DecidableEq, Repr

-- Define a helper function to check the validity of the radios
def ValidRadio (radio : String) : Bool :=
  radio = "Cab" ∨ radio = "General" ∨ radio = "Operational"

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => (o.cabRadio = "Cab" ∨ o.cabRadio = "") ∧
                     (o.generalRadio = "General" ∨ o.generalRadio = "") ∧
                     (o.operationalRadio = "Operational" ∨ o.operationalRadio = "") ∧
                     (o.cabRadio ≠ "" → ValidRadio o.cabRadio) ∧
                     (o.generalRadio ≠ "" → ValidRadio o.generalRadio) ∧
                     (o.operationalRadio ≠ "" → ValidRadio o.operationalRadio)

example : Spec.pre { cabRadio := "Cab", generalRadio := "General", operationalRadio := "Operational" } ∧
          Spec.post { cabRadio := "Cab", generalRadio := "General", operationalRadio := "Operational" }
                    { cabRadio := "Cab", generalRadio := "General", operationalRadio := "Operational" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { cabRadio := if x.cabRadio = "" then "" else if ValidRadio x.cabRadio then x.cabRadio else "",
    generalRadio := if x.generalRadio = "" then "" else if ValidRadio x.generalRadio then x.generalRadio else "",
    operationalRadio := if x.operationalRadio = "" then "" else if ValidRadio x.operationalRadio then x.operationalRadio else "" }
