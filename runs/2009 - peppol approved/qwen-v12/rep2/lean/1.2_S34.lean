import ContractForge
open ContractForge

-- 1.2/S34: Currently a new version of the Austrian Federal Procurement Act is elaborated which will probably change the necessity for the Economic Operator to just give a declaration on oath concerning the Economic Operator's suitability.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  declaration : String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.declaration ≠ ""
  post := fun i o => (o.accepted = true ↔ i.declaration = "I declare that I am suitable for this tender.") ∧
                     (o.accepted = false → o.message = "The declaration does not match the required format.")

example : Spec.pre { declaration := "I declare that I am suitable for this tender." } ∧
          Spec.post { declaration := "I declare that I am suitable for this tender." }
                    { accepted := true, message := "" } := by
  unfold Spec; decide
