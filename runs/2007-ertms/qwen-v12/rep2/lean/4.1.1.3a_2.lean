import ContractForge
open ContractForge

-- 4.1.1.3a#2: It shall be possible to send information on adhesion conditions from trackside.
-- compiles: True · rejects_bad_example: None · checked: True

structure AdhesionCondition where
  frictionCoefficient : Nat
  temperature         : Nat
  trackCondition      : String
  deriving DecidableEq, Repr

structure Input where
  condition : AdhesionCondition
  deriving DecidableEq, Repr

structure Output where
  condition : AdhesionCondition
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.condition.frictionCoefficient = i.condition.frictionCoefficient ∧
                     o.condition.temperature = i.condition.temperature ∧
                     o.condition.trackCondition = i.condition.trackCondition

example : Spec.pre { condition := { frictionCoefficient := 10, temperature := 25, trackCondition := "dry" } } ∧
          Spec.post { condition := { frictionCoefficient := 10, temperature := 25, trackCondition := "dry" } }
                    { condition := { frictionCoefficient := 10, temperature := 25, trackCondition := "dry" } } := by
  unfold Spec; decide
