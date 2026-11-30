import ContractForge
open ContractForge

-- 5.2.2.47: 5.2.2.47 An audible and visual indication of the incoming call shall be provided when a Cab radio receives a group or broadcast call. (M)

-- L0 spec

structure Input where
  cabId : Nat
  callType : String
  deriving DecidableEq, Repr

structure Output where
  cabId : Nat
  alert : Bool
  indication : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callType = "group" ∨ i.callType = "broadcast"
  post := fun i o => o.cabId = i.cabId ∧
                     (o.alert = true ∨ o.indication = true) ∧
                     (o.alert = true ↔ (o.indication = true ↔ (i.callType = "group" ∨ i.callType = "broadcast")))

example : Spec.pre { cabId := 123, callType := "group" } ∧
          Spec.post { cabId := 123, callType := "group" }
                     { cabId := 123, alert := true, indication := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { cabId := x.cabId,
    alert := decide (x.callType = "group" ∨ x.callType = "broadcast"),
    indication := decide (x.callType = "group" ∨ x.callType = "broadcast") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
