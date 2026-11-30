import ContractForge
open ContractForge

-- 1.2/S34: Currently a new version of the Austrian Federal Procurement Act is elaborated which will probably change the necessity for the Economic Operator to just give a declaration on oath concerning the Economic Operator's suitability.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  declarationOnOath : Bool
  deriving DecidableEq, Repr

structure Output where
  declarationOnOath : Bool
  suitabilityDeclared : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.declarationOnOath
  post := fun i o => o.declarationOnOath = i.declarationOnOath ∧
                     (o.suitabilityDeclared = true ↔ i.declarationOnOath)

example : Spec.pre { declarationOnOath := true } ∧
          Spec.post { declarationOnOath := true }
                    { declarationOnOath := true, suitabilityDeclared := true } := by
  unfold Spec; decide
