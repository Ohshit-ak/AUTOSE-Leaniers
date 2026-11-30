import ContractForge
open ContractForge

-- 7.2.2.14: 7.2.2.14 Where available, the functional identity of the calling party shall be displayed. (M) Receive incoming group or broadcast voice call

-- L0 spec

structure Input where
  callerId : String
  callType : String -- "group" or "broadcast"
  deriving DecidableEq, Repr

structure Output where
  callerId : String
  callType : String
  displayed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callType ∈ ["group", "broadcast"]
  post := fun i o => o.callType = i.callType ∧
                     (o.displayed = true ↔ o.callType = "group" ∨ o.callType = "broadcast")

example : Spec.pre { callerId := "admin", callType := "group" } ∧
          Spec.post { callerId := "admin", callType := "group" }
                    { callerId := "admin", callType := "group", displayed := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { callerId := x.callerId,
    callType := x.callType,
    displayed := decide (x.callType = "group" ∨ x.callType = "broadcast") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
