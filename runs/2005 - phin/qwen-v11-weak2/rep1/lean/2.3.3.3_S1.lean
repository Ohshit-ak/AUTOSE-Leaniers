import ContractForge
open ContractForge

-- 2.3.3.3/S1: Systems supporting OM should be able to create new contacts from existing case records, and should also identify the contact type.
-- compiles: True · rejects_bad_example: True · checked: True

structure Contact where
  name    : String
  type    : String
  deriving DecidableEq, Repr

structure Case where
  name    : String
  type    : String
  deriving DecidableEq, Repr

structure Input where
  cases   : List Case
  deriving DecidableEq, Repr

structure Output where
  contacts : List Contact
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cases.Nodup
  post := fun i o => 
    (∀ c ∈ i.cases, ∃ contact ∈ o.contacts, contact.name = c.name ∧ contact.type = c.type) ∧
    o.contacts.Nodup

example : Spec.pre { cases := [{ name := "Alice", type := "Patient" },
                                { name := "Bob", type := "Healthcare Worker" }] } ∧
          Spec.post { cases := [{ name := "Alice", type := "Patient" },
                                 { name := "Bob", type := "Healthcare Worker" }] }
                    { contacts := [{ name := "Alice", type := "Patient" },
                                   { name := "Bob", type := "Healthcare Worker" }] } := by
  unfold Spec; decide
