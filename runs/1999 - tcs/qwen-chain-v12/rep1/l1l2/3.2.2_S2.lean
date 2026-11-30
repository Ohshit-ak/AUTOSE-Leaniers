import ContractForge
open ContractForge

-- 3.2.2/S2: While flying two MAE AVs Beyond Line Of Sight (BLOS), the TCS shall provide full control functionality of each AV. [SSS108] AV specific components used to perform ground based closed loop command and control functions for TCS shall be initialized upon operator selection of a specific AV. [SSS109] The TCS shall transmit command and control information to the AV via the uplink to the AV [SSS110], and receive AV telemetry and payload information via downlink from the AV [SSS111].

-- L0 spec

structure Input where
  av1 : String  -- name of the first AV
  av2 : String  -- name of the second AV
  operatorSelection : String  -- selected AV name
  deriving DecidableEq, Repr

structure Output where
  controlFunctionality : Bool  -- true if full control functionality is provided
  telemetryReceived : Bool     -- true if telemetry is received
  payloadReceived : Bool       -- true if payload information is received
  deriving DecidableEq, Repr

-- IMPL: TCS shall provide full control functionality of each AV and transmit/receive data
def Spec : Contract Input Output where
  pre  := fun i => true  -- no preconditions
  post := fun i o => o.controlFunctionality = true ∧
                     (i.operatorSelection = i.av1 → o.telemetryReceived = true) ∧
                     (i.operatorSelection = i.av2 → o.payloadReceived = true)

example : Spec.pre { av1 := "AV1", av2 := "AV2", operatorSelection := "AV1" } ∧
          Spec.post { av1 := "AV1", av2 := "AV2", operatorSelection := "AV1" }
                    { controlFunctionality := true, telemetryReceived := true, payloadReceived := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { controlFunctionality := true,
    telemetryReceived := if x.operatorSelection = x.av1 then true else false,
    payloadReceived := if x.operatorSelection = x.av2 then true else false }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
