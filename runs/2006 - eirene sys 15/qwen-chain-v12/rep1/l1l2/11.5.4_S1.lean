import ContractForge
open ContractForge

-- 11.5.4/S1: The user-to-user information element in the SETUP, ALERT or CONNECT messages, as defined in [EN 301 515, Index [16]], shall be used to transfer the functional number of the calling party to the called party.

-- L0 spec

structure Input where
  messageType : String -- "SETUP", "ALERT", or "CONNECT"
  functionalNumber : String
  deriving DecidableEq, Repr

structure Output where
  functionalNumber : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.messageType ∈ ["SETUP", "ALERT", "CONNECT"]
  post := fun i o => o.functionalNumber = i.functionalNumber

example : Spec.pre { messageType := "SETUP", functionalNumber := "12345" } ∧
          Spec.post { messageType := "SETUP", functionalNumber := "12345" }
                    { functionalNumber := "12345" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { functionalNumber := x.functionalNumber }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
