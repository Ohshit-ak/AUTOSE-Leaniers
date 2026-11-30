import ContractForge
open ContractForge

-- 2.5.1/S1: Contact information for key response partner organizations should be stored in a local instance of a public health directory for associating to a health event, as described in section 2.2.2 Health event Data of this document.
-- compiles: True · rejects_bad_example: None · checked: False

structure ContactInfo where
  organization : String
  phone        : String
  email        : String
  address      : String
  deriving DecidableEq, Repr

structure Input where
  healthEvents : List String
  responsePartners : List ContactInfo
  deriving DecidableEq, Repr

structure Output where
  healthEvents : List String
  responsePartners : List ContactInfo
  associatedEvents : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.responsePartners.Nodup
  post := fun i o => o.healthEvents = i.healthEvents ∧
                     o.responsePartners = i.responsePartners ∧
                     o.associatedEvents.length ≤ i.healthEvents.length ∧
                     (∀ e ∈ o.associatedEvents, ∃ p ∈ i.responsePartners, p.organization = e)

example : Spec.pre { healthEvents := ["E1", "E2"], responsePartners := [{ organization := "Org1", phone := "1234567890", email := "org1@example.com", address := "123 Main St" }] } ∧ Spec.post { healthEvents := ["E1", "E2"], responsePartners := [{ organization := "Org1", phone := "1234567890", email := "org1@example.com", address := "123 Main St" }] } { healthEvents := ["E1", "E2"], responsePartners := [{ organization := "Org1", phone := "1234567890", email := "org1@example.com", address := "123 Main St" }], associatedEvents := [] } := by
  unfold Spec; decide
