import ContractForge
open ContractForge

-- 3.2.2.2.1/S2: Enter your name : ", an Edit Box that can contain 20 characters and a pushbutton with the label "OK".
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  name : String
  nameLength : Nat
  deriving DecidableEq, Repr

structure Output where
  name : String
  nameLength : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name.length ≤ 20
  post := fun i o => o.name = i.name ∧ o.nameLength = i.nameLength

example : Spec.pre { name := "JohnDoe", nameLength := 8 } ∧
          Spec.post { name := "JohnDoe", nameLength := 8 }
                    { name := "JohnDoe", nameLength := 8 } := by
  unfold Spec; decide
