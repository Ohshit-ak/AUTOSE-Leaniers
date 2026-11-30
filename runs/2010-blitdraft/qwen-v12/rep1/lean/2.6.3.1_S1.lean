import ContractForge
open ContractForge

-- 2.6.3.1/S1: The Development Team shall perform weekly integrations of the [SYSTEM NAME] system and deploy these system updates to the Staging environment.
-- compiles: True · rejects_bad_example: True · checked: True

structure SystemState where
  version : Nat
  deployed : Bool
  deriving DecidableEq, Repr

structure IntegrationState where
  version : Nat
  deployed : Bool
  deriving DecidableEq, Repr

def Spec : Contract SystemState IntegrationState where
  pre  := fun i => i.version > 0
  post := fun i o => o.version = i.version + 1 ∧
                     o.deployed = true

example : Spec.pre { version := 10, deployed := false } ∧
          Spec.post { version := 10, deployed := false }
                    { version := 11, deployed := true } := by
  unfold Spec; decide
