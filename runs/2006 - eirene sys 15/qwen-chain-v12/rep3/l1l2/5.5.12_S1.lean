import ContractForge
open ContractForge

-- 5.5.12/S1: Unless otherwise indicated at time of entry, calls from the stored numbers list shall be initiated as voice calls.

-- L0 spec

structure Input where
  callNumber : String
  callType   : Option String
  callsList  : List String
  deriving DecidableEq, Repr

structure Output where
  callInitiated : Bool
  callType      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callNumber ∈ i.callsList
  post := fun i o => (o.callInitiated = true ↔
    (o.callType = "voice" ∧ i.callType = none)) ∧
    (o.callType = "voice" ↔ i.callType = none)

example : Spec.pre { callNumber := "12345", callType := none, callsList := ["12345", "67890"] } ∧
          Spec.post { callNumber := "12345", callType := none, callsList := ["12345", "67890"] }
                    { callInitiated := true, callType := "voice" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { callInitiated := decide (x.callType = none),
    callType := if x.callType = none then "voice" else "none" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
