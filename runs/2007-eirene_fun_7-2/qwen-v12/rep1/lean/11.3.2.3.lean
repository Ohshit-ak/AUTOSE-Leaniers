import ContractForge
open ContractForge

-- 11.3.2.3: 11.3.2.3 It shall be possible to register up to ten functional numbers to items of equipment physically connected to the Cab radio within 30 seconds. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  functionalNumbers : List String
  items             : List String
  deriving DecidableEq, Repr

structure Output where
  registeredNumbers : List String
  elapsedMicros    : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumbers.length ≤ 10 ∧ i.items.length > 0
  post := fun i o => o.registeredNumbers.length = i.functionalNumbers.length ∧
                     o.registeredNumbers.length ≤ 10 ∧
                     o.registeredNumbers.length = i.items.length ∧
                     o.elapsedMicros ≤ 30000000

example : Spec.pre { functionalNumbers := ["1", "2", "3"], items := ["item1", "item2", "item3"] } ∧
          Spec.post { functionalNumbers := ["1", "2", "3"], items := ["item1", "item2", "item3"] }
                     { registeredNumbers := ["1", "2", "3"], elapsedMicros := 25000000 } := by
  unfold Spec; decide
