import ContractForge
open ContractForge

-- 2.3.3.3/S1: Systems supporting OM should be able to create new contacts from existing case records, and should also identify the contact type.
-- compiles: True · rejects_bad_example: None · checked: True

structure Contact where
  id          : Nat
  caseId      : Nat
  contactType : String
  deriving DecidableEq, Repr

structure CaseRecord where
  id          : Nat
  patientName : String
  deriving DecidableEq, Repr

structure Input where
  caseRecords : List CaseRecord
  deriving DecidableEq, Repr

structure Output where
  newContacts : List Contact
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.caseRecords.Nodup
  post := fun i o => o.newContacts.Nodup ∧
                     (∀ c ∈ o.newContacts, ∃ cr ∈ i.caseRecords, c.caseId = cr.id ∧
                      (c.contactType = "close" ∨ c.contactType = "casual" ∨ c.contactType = "unknown")) ∧
                     (o.newContacts = [] ↔ i.caseRecords = [])

example : Spec.pre { caseRecords := [] } ∧ Spec.post { caseRecords := [] } { newContacts := [] } := by
  unfold Spec; decide
