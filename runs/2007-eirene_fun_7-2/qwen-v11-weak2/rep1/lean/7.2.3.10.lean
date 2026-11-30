import ContractForge
open ContractForge

-- 7.2.3.10: 7.2.3.10 It shall be possible to register and deregister a functional number in the following way: Initiated by the user and transmitted to the ground: user enters functional number which is transmitted to the network. (M)
-- compiles: True · rejects_bad_example: None · checked: True

structure FunctionalNumber where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  number : Nat
  registered : Option Nat
  deriving DecidableEq, Repr

structure Output where
  registered : Option Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registered = none
  post := fun i o => o.registered = some i.number ↔ i.registered = some i.number

example : Spec.pre { number := 1234, registered := none } ∧ Spec.post { number := 1234, registered := none } { registered := none } := by
  unfold Spec; decide
