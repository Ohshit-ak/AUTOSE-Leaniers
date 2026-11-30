import ContractForge
open ContractForge

-- 2.3.3.3/S1: Systems supporting OM should be able to create new contacts from existing case records, and should also identify the contact type.

-- L0 spec

structure Contact where
  name     : String
  age      : Nat
  contactType : String
  deriving DecidableEq, Repr

structure CaseRecord where
  patientName : String
  patientAge  : Nat
  contactType : String
  deriving DecidableEq, Repr

structure Input where
  caseRecords : List CaseRecord
  newContacts : List Contact
  deriving DecidableEq, Repr

structure Output where
  caseRecords : List CaseRecord
  newContacts : List Contact
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.caseRecords.Nodup && i.newContacts.Nodup
  post := fun i o => 
    ∀ cr ∈ i.caseRecords, cr ∈ o.caseRecords ∧ cr = cr
    ∧ 
    ∀ nc ∈ i.newContacts, ∃ cr ∈ i.caseRecords, nc.name = cr.patientName ∧ nc.age = cr.patientAge ∧ nc.contactType = cr.contactType

example : Spec.pre { caseRecords := [{ patientName := "Alice", patientAge := 30, contactType := "Family" }],
                     newContacts := [{ name := "Alice", age := 30, contactType := "Family" }] } ∧
          Spec.post { caseRecords := [{ patientName := "Alice", patientAge := 30, contactType := "Family" }],
                      newContacts := [{ name := "Alice", age := 30, contactType := "Family" }] }
                    { caseRecords := [{ patientName := "Alice", patientAge := 30, contactType := "Family" }],
                      newContacts := [{ name := "Alice", age := 30, contactType := "Family" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { caseRecords := x.caseRecords, 
    newContacts := x.newContacts }
