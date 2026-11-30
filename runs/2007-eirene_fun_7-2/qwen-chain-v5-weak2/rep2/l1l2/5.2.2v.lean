import ContractForge
open ContractForge

-- 5.2.2v: 5.2.2v The use of Push-To-Talk for all types of communications is acceptable if needed for ergonomic reasons or to avoid the noise of the cab being transmitted to the other party. (I)

-- L0 spec

structure Call where
  type : String
  deriving DecidableEq, Repr

structure Input where
  pushToTalk : Bool
  callType   : Call
  deriving DecidableEq, Repr

structure Output where
  accepted   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.pushToTalk = true
  post := fun i o => o.accepted = true ↔
    (i.callType.type = "ergonomic" ∨ i.callType.type = "noise_reduction")

example : Spec.pre { pushToTalk := true, callType := { type := "ergonomic" } } ∧
          Spec.post { pushToTalk := true, callType := { type := "ergonomic" } }
                    { accepted := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := decide ((x.callType.type = "ergonomic" ∨ x.callType.type = "noise_reduction")) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
