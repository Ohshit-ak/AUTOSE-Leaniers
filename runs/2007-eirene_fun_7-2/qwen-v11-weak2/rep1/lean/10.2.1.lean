import ContractForge
open ContractForge

-- 10.2.1: 10.2.1 A number of levels of priority shall be required in order to offer different grades of service to different users and calls. Five levels of priority shall be defined: (M) Railway emergency; control-command (safety); public emergency and group calls between drivers in the same area; railway operation; railway information.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  priority : Nat
  deriving DecidableEq, Repr

structure Output where
  level : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.priority ≥ 1 ∧ i.priority ≤ 5
  post := fun i o => (o.level = 0 ↔ i.priority = 5) ∧
                     (o.level = 1 ↔ i.priority = 4) ∧
                     (o.level = 2 ↔ i.priority = 3) ∧
                     (o.level = 3 ↔ i.priority = 2) ∧
                     (o.level = 4 ↔ i.priority = 1) ∧
                     (o.level = 5 ↔ i.priority = 0)

example : Spec.pre { priority := 3 } ∧
          Spec.post { priority := 3 }
                    { level := 2 } := by
  unfold Spec; decide
