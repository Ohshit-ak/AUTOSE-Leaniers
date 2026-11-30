import ContractForge
open ContractForge

-- 5.2.2v: 5.2.2v The use of Push-To-Talk for all types of communications is acceptable if needed for ergonomic reasons or to avoid the noise of the cab being transmitted to the other party. (I)
-- compiles: True · rejects_bad_example: True · checked: True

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
