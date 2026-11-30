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

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => (o.cabRadio ≠ "" ∧ o.generalRadio ≠ "" ∧ o.operationalRadio ≠ "") ∧
                     (o.cabRadio ≠ i.generalRadio ∧ o.cabRadio ≠ i.operationalRadio) ∧
                     (o.generalRadio ≠ i.cabRadio ∧ o.generalRadio ≠ i.operationalRadio) ∧
                     (o.operationalRadio ≠ i.cabRadio ∧ o.operationalRadio ≠ i.generalRadio)

example : Spec.pre { cabRadio := "CabRadio1", generalRadio := "GeneralRadio1", operationalRadio := "OperationalRadio1" } ∧ Spec.post { cabRadio := "CabRadio1", generalRadio := "GeneralRadio1", operationalRadio := "OperationalRadio1" } { cabRadio := "a", generalRadio := "a", operationalRadio := "a" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { cabRadio := x.cabRadio, generalRadio := x.generalRadio, operationalRadio := x.operationalRadio }
