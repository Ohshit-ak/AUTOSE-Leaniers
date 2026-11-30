import ContractForge
open ContractForge

-- 7.2.3.9i: 7.2.3.9i It shall be possible for a user to override the automatic network selection manually. This function shall not be available during calls. (M) Register and deregister functional number
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  userRegistered : Bool
  callsInProgress : Bool
  manualSelection : Bool
  networkSelection : String
  deriving DecidableEq, Repr

structure Output where
  userRegistered : Bool
  callsInProgress : Bool
  manualSelection : Bool
  networkSelection : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.userRegistered = true ∧ ¬i.callsInProgress
  post := fun i o => (o.manualSelection = i.manualSelection ∧
                      o.networkSelection = i.networkSelection) ↔
                     (i.manualSelection = true ∧ ¬i.callsInProgress)

example : Spec.pre { userRegistered := true, callsInProgress := false, manualSelection := false, networkSelection := "network1" } ∧
          Spec.post { userRegistered := true, callsInProgress := false, manualSelection := true, networkSelection := "network1" }
                    { userRegistered := true, callsInProgress := false, manualSelection := true, networkSelection := "network1" } := by
  unfold Spec; decide
