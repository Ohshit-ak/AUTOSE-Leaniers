import ContractForge
open ContractForge

-- 5.2.2.31: 5.2.2.31 The lead driver shall be able to terminate the entire call. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  leadDriver : Bool
  duration  : Nat
  deriving DecidableEq, Repr

structure Input where
  leadDriver : Bool
  duration   : Nat
  deriving DecidableEq, Repr

structure Output where
  terminated : Bool
  duration   : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.leadDriver
  post := fun i o => o.terminated = true ↔ i.leadDriver

example : Spec.pre { leadDriver := true, duration := 10 } ∧
          Spec.post { leadDriver := true, duration := 10 }
                    { terminated := true, duration := 10 } := by
  unfold Spec; decide
