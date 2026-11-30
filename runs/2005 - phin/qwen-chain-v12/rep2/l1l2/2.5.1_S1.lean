import ContractForge
open ContractForge

-- 2.5.1/S1: Contact information for key response partner organizations should be stored in a local instance of a public health directory for associating to a health event, as described in section 2.2.2 Health event Data of this document.

-- L0 spec

structure ContactInfo where
  organization : String
  phone        : String
  email        : String
  address      : String
  deriving DecidableEq, Repr

structure Input where
  healthEvents : List String
  contacts     : List ContactInfo
  deriving DecidableEq, Repr

structure Output where
  associatedEvents : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.contacts.Nodup
  post := fun i o => 
    (∀ c ∈ i.contacts, 
      ∃ e ∈ i.healthEvents, 
      o.associatedEvents.contains e ∧ 
      (c.organization = "" ↔ e = "")) ∧
    o.associatedEvents.length = i.healthEvents.length

example : Spec.pre { healthEvents := ["event1", "event2"], 
                     contacts := [{ organization := "OrgA", phone := "1234567890", 
                                    email := "orga@example.com", address := "123 Main St" },
                                  { organization := "OrgB", phone := "0987654321", 
                                    email := "orgb@example.com", address := "456 Elm St" }] } ∧
          Spec.post { healthEvents := ["event1", "event2"], 
                      contacts := [{ organization := "OrgA", phone := "1234567890", 
                                     email := "orga@example.com", address := "123 Main St" },
                                   { organization := "OrgB", phone := "0987654321", 
                                     email := "orgb@example.com", address := "456 Elm St" }] }
                    { associatedEvents := ["event1", "event2"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { associatedEvents := x.healthEvents }
