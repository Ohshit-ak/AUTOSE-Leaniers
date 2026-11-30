import ContractForge
open ContractForge

-- 5.2.2v: 5.2.2v The use of Push-To-Talk for all types of communications is acceptable if needed for ergonomic reasons or to avoid the noise of the cab being transmitted to the other party. (I)

-- L0 spec

structure Call where
  type : String
  deriving DecidableEq, Repr

structure Input where
  pushToTalk : Bool
  cabNoise   : Bool
  call       : Call
  deriving DecidableEq, Repr

structure Output where
  accepted   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.pushToTalk ∨ ¬i.cabNoise
  post := fun i o => o.accepted = true ↔
    (i.pushToTalk = true ∧ (i.cabNoise = false ∨ i.call.type = "ergonomic") ∨
     i.pushToTalk = false ∧ (i.cabNoise = true ∨ i.call.type = "emergency"))

example : Spec.pre { pushToTalk := true, cabNoise := false, call := { type := "ergonomic" } } ∧
          Spec.post { pushToTalk := true, cabNoise := false, call := { type := "ergonomic" } }
                    { accepted := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := decide ((x.pushToTalk = true ∧ (x.cabNoise = false ∨ x.call.type = "ergonomic") ∨
     x.pushToTalk = false ∧ (x.cabNoise = true ∨ x.call.type = "emergency"))) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
