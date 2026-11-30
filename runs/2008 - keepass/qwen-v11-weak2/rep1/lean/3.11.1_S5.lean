import ContractForge
open ContractForge

-- 3.11.1/S5: Then the user can change the group, title, user name, password, URL, notes, expiration date and attachment file.
-- compiles: True · rejects_bad_example: True · checked: True

structure Entry where
  group     : String
  title     : String
  username  : String
  password  : String
  url       : String
  notes     : String
  expiration : String
  attachment: Option String
  deriving DecidableEq, Repr

structure Input where
  entry : Entry
  deriving DecidableEq, Repr

structure Output where
  entry : Entry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o =>
    (o.entry.group     = i.entry.group     ↔ i.entry.group     = "")
    ∧ (o.entry.title      = i.entry.title      ↔ i.entry.title      = "")
    ∧ (o.entry.username   = i.entry.username   ↔ i.entry.username   = "")
    ∧ (o.entry.password   = i.entry.password   ↔ i.entry.password   = "")
    ∧ (o.entry.url        = i.entry.url        ↔ i.entry.url        = "")
    ∧ (o.entry.notes      = i.entry.notes      ↔ i.entry.notes      = "")
    ∧ (o.entry.expiration = i.entry.expiration ↔ i.entry.expiration = "")
    ∧ (o.entry.attachment = i.entry.attachment ↔ i.entry.attachment = none)
    ∧ (o.entry.group     ≠ i.entry.group     → o.entry.group     = "")
    ∧ (o.entry.title      ≠ i.entry.title      → o.entry.title      = "")
    ∧ (o.entry.username   ≠ i.entry.username   → o.entry.username   = "")
    ∧ (o.entry.password   ≠ i.entry.password   → o.entry.password   = "")
    ∧ (o.entry.url        ≠ i.entry.url        → o.entry.url        = "")
    ∧ (o.entry.notes      ≠ i.entry.notes      → o.entry.notes      = "")
    ∧ (o.entry.expiration ≠ i.entry.expiration → o.entry.expiration = "")
    ∧ (o.entry.attachment ≠ i.entry.attachment → o.entry.attachment = none)

example : Spec.pre { entry := { group := "", title := "", username := "", password := "", url := "", notes := "", expiration := "", attachment := none } } ∧
          Spec.post { entry := { group := "", title := "", username := "", password := "", url := "", notes := "", expiration := "", attachment := none } }
                    { entry := { group := "", title := "", username := "", password := "", url := "", notes := "", expiration := "", attachment := none } } := by
  unfold Spec; decide
