import ContractForge
open ContractForge

-- 5.7.9/S1: The "Subscriber Identity Module" (SIM card) shall be physically integrated with the radio set and shall not be able to be removed except by maintenance staff.
-- compiles: True · rejects_bad_example: True · checked: True

structure SIMCard where
  integrated : Bool
  deriving DecidableEq, Repr

structure Radio where
  simCard : SIMCard
  deriving DecidableEq, Repr

structure Input where
  radio : Radio
  deriving DecidableEq, Repr

structure Output where
  radio : Radio
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.radio.simCard.integrated = true
  post := fun i o => o.radio.simCard.integrated = true ∧
                     (o.radio.simCard.integrated = false ↔
                      i.radio.simCard.integrated = false ∧
                      o.radio.simCard.integrated = i.radio.simCard.integrated)

example : Spec.pre { radio := { simCard := { integrated := true } } } ∧
          Spec.post { radio := { simCard := { integrated := true } } }
                    { radio := { simCard := { integrated := true } } } := by
  unfold Spec; decide
