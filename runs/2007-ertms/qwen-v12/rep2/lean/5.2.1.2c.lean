import ContractForge
open ContractForge

-- 5.2.1.2c: In ETCS with RBC this restriction on performance shall, if possible be transmitted to the RBC.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  failure : Bool
  deriving DecidableEq, Repr

structure Output where
  transmitted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.failure = true
  post := fun i o => (o.transmitted = true ↔ i.failure = true)

example : Spec.pre { failure := true } ∧ Spec.post { failure := true } { transmitted := true } := by
  unfold Spec; decide
