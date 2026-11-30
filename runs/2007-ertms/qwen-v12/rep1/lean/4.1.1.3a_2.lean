import ContractForge
open ContractForge

-- 4.1.1.3a#2: It shall be possible to send information on adhesion conditions from trackside.
-- compiles: True · rejects_bad_example: True · checked: True

structure AdhesionCondition where
  friction : Nat
  temperature : Nat
  speed : Nat
  deriving DecidableEq, Repr

structure Input where
  condition : AdhesionCondition
  deriving DecidableEq, Repr

structure Output where
  conditionSent : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.conditionSent = true

example : Spec.pre { condition := { friction := 5, temperature := 100, speed := 200 } } ∧
          Spec.post { condition := { friction := 5, temperature := 100, speed := 200 } }
                    { conditionSent := true } := by
  unfold Spec; decide
