import ContractForge
open ContractForge

-- 5.2.2.31: 5.2.2.31 The lead driver shall be able to terminate the entire call. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  leadDriver : Bool
  participants : List String
  deriving DecidableEq, Repr

structure Input where
  leadDriver : Bool
  participants : List String
  deriving DecidableEq, Repr

structure Output where
  leadDriver : Bool
  participants : List String
  callTerminated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.leadDriver
  post := fun i o => o.callTerminated = true ∧
                     (o.leadDriver = i.leadDriver ∧
                      o.participants = i.participants)

example : Spec.pre { leadDriver := true, participants := ["Alice", "Bob"] } ∧
          Spec.post { leadDriver := true, participants := ["Alice", "Bob"] }
                    { callTerminated := true, leadDriver := true, participants := ["Alice", "Bob"] } := by
  unfold Spec; decide
