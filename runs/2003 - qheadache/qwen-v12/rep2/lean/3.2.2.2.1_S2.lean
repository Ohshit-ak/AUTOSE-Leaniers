import ContractForge
open ContractForge

-- 3.2.2.2.1/S2: Enter your name : ", an Edit Box that can contain 20 characters and a pushbutton with the label "OK".
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  name : String
  length : Nat
  deriving DecidableEq, Repr

structure Output where
  name : String
  length : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.length ≤ 20 ∧ i.name.length ≤ i.length
  post := fun i o => o.name = i.name ∧ o.length = i.length

example : Spec.pre { name := "Alice", length := 5 } ∧
          Spec.post { name := "Alice", length := 5 } { name := "Alice", length := 5 } := by
  unfold Spec; decide
