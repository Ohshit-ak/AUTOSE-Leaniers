import ContractForge
open ContractForge

-- 5.2.2.17: 5.2.2.17 If the system is not able to connect the call, an audible and visual indication shall be provided to the driver. (M) Send Railway emergency call
-- compiles: True · rejects_bad_example: True · checked: True

structure CallRequest where
  driverId : Nat
  callType : String
  deriving DecidableEq, Repr

structure Input where
  connected : Bool
  callRequests : List CallRequest
  visualAlert : Bool
  audibleAlert : Bool
  deriving DecidableEq, Repr

structure Output where
  callResults : List CallRequest
  visualAlert : Bool
  audibleAlert : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.connected = false
  post := fun i o => (o.callResults = i.callRequests ∧
                      o.visualAlert = i.visualAlert ∧
                      o.audibleAlert = i.audibleAlert) ↔
                     (∃ cr ∈ i.callRequests, cr.callType = "Railway emergency call")

example : Spec.pre { connected := false,
                     callRequests := [{ driverId := 1, callType := "Railway emergency call" }],
                     visualAlert := true, audibleAlert := true } ∧
          Spec.post { connected := false,
                      callRequests := [{ driverId := 1, callType := "Railway emergency call" }],
                      visualAlert := true, audibleAlert := true }
                    { callResults := [{ driverId := 1, callType := "Railway emergency call" }],
                      visualAlert := true, audibleAlert := true } := by
  unfold Spec; decide
