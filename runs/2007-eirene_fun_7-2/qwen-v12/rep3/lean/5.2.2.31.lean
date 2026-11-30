import ContractForge
open ContractForge

-- 5.2.2.31: 5.2.2.31 The lead driver shall be able to terminate the entire call. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  drivers : List String
  active  : Bool
  deriving DecidableEq, Repr

structure Input where
  drivers : List String
  active  : Bool
  deriving DecidableEq, Repr

structure Output where
  drivers : List String
  active  : Bool
  terminated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.active = true
  post := fun i o => o.terminated = true ∧
                     o.drivers = i.drivers ∧
                     o.active = false

example : Spec.pre { drivers := ["lead", "backup"], active := true } ∧
          Spec.post { drivers := ["lead", "backup"], active := true }
                     { drivers := ["lead", "backup"], active := false, terminated := true } := by
  unfold Spec; decide
