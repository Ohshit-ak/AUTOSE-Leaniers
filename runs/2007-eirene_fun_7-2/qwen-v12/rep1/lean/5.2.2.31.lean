import ContractForge
open ContractForge

-- 5.2.2.31: 5.2.2.31 The lead driver shall be able to terminate the entire call. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  leadDriver : Bool
  terminating : Bool
  deriving DecidableEq, Repr

structure Input where
  leadDriver : Bool
  terminating : Bool
  deriving DecidableEq, Repr

structure Output where
  leadDriver : Bool
  terminating : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.leadDriver = true
  post := fun i o => o.terminating = true

example : Spec.pre { leadDriver := true, terminating := false } ∧
          Spec.post { leadDriver := true, terminating := false }
                    { leadDriver := true, terminating := true } := by
  unfold Spec; decide
