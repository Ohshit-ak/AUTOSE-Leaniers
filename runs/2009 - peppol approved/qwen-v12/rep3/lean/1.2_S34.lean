import ContractForge
open ContractForge

-- 1.2/S34: Currently a new version of the Austrian Federal Procurement Act is elaborated which will probably change the necessity for the Economic Operator to just give a declaration on oath concerning the Economic Operator's suitability.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  declaration : String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  reason   : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.declaration ≠ ""
  post := fun i o => (o.accepted = true ↔ i.declaration = "I declare under penalty of perjury that I am suitable.") ∧
                     (o.accepted = false → o.reason = some "The declaration did not match the required format.")

example : Spec.pre { declaration := "I declare under penalty of perjury that I am suitable." } ∧
          Spec.post { declaration := "I declare under penalty of perjury that I am suitable." }
                    { accepted := true, reason := none } := by
  unfold Spec; decide
