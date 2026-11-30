import ContractForge
open ContractForge

-- 2.3.3.3/S1: Systems supporting OM should be able to create new contacts from existing case records, and should also identify the contact type.

-- L0 spec

structure Contact where
  name        : String
  contactType : String
  deriving DecidableEq, Repr

structure CaseRecord where
  name        : String
  contactType : String
  deriving DecidableEq, Repr

structure Input where
  caseRecords : List CaseRecord
  deriving DecidableEq, Repr

structure Output where
  newContacts : List Contact
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.caseRecords.Nodup
  post := fun i o => o.newContacts.length = i.caseRecords.length ∧
                     ∀ c ∈ i.caseRecords, ∃ nc ∈ o.newContacts, nc.name = c.name ∧
                     nc.contactType = c.contactType

example : Spec.pre { caseRecords := [{ name := "Alice", contactType := "Family" },
                                      { name := "Bob", contactType := "Work" }] } ∧
          Spec.post { caseRecords := [{ name := "Alice", contactType := "Family" },
                                       { name := "Bob", contactType := "Work" }] }
                    { newContacts := [{ name := "Alice", contactType := "Family" },
                                      { name := "Bob", contactType := "Work" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { newContacts := x.caseRecords.map (fun c => { name := c.name, contactType := c.contactType })}

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  first
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); (repeat' split) <;> simp_all <;> (first | done | (simp_all; done) | omega | grind | decide))
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); cases x <;> simp_all <;> (repeat' split) <;> (first | done | (simp_all; done) | omega | grind | decide))

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
