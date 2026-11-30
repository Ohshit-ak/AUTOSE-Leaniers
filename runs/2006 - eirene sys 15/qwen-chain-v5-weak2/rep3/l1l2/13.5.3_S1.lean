import ContractForge
open ContractForge

-- 13.5.3/S1: Confirmation of Railway emergency calls shall be implemented using the User to User Signalling supplementary service (UUS1).

-- L0 spec

structure Input where
  callId : Nat
  timestamp : Nat
  emergency : Bool
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  timestamp : Nat
  deriving DecidableEq, Repr

-- IMPL: User to User Signalling supplementary service (UUS1)

def Spec : Contract Input Output where
  pre  := fun i => i.emergency = true
  post := fun i o => o.confirmed = true ∧ o.timestamp = i.timestamp

example : Spec.pre { callId := 123, timestamp := 1628456789, emergency := true } ∧
          Spec.post { callId := 123, timestamp := 1628456789, emergency := true }
                    { confirmed := true, timestamp := 1628456789 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { confirmed := true,
    timestamp := x.timestamp }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
