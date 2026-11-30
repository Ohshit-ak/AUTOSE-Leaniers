import ContractForge
open ContractForge

-- 2.6.3.1/S1: The Development Team shall perform weekly integrations of the [SYSTEM NAME] system and deploy these system updates to the Staging environment.
-- compiles: True · rejects_bad_example: True · checked: True

structure SystemStatus where
  version : Nat
  deployed : Bool
  deriving DecidableEq, Repr

structure Input where
  version : Nat
  deploying : Bool
  deriving DecidableEq, Repr

structure Output where
  version : Nat
  deployed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.version > 0 ∧ i.deploying
  post := fun i o => o.version = i.version ∧
                     o.deployed = true

example : Spec.pre { version := 1, deploying := true } ∧
          Spec.post { version := 1, deploying := true }
                    { version := 1, deployed := true } := by
  unfold Spec; decide
