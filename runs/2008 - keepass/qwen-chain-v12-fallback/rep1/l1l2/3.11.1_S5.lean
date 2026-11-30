import ContractForge
open ContractForge

-- 3.11.1/S5: Then the user can change the group, title, user name, password, URL, notes, expiration date and attachment file.

-- L0 spec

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
  group     : String
  title     : String
  username  : String
  password  : String
  url       : String
  notes     : String
  expiration : String
  attachment: Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.group     = i.entry.group     ∧
                      o.title      = i.entry.title      ∧
                      o.username   = i.entry.username   ∧
                      o.password   = i.entry.password   ∧
                      o.url        = i.entry.url        ∧
                      o.notes      = i.entry.notes      ∧
                      o.expiration = i.entry.expiration ∧
                      o.attachment = i.entry.attachment) ∨
                     (o.group     = i.entry.group     ∧
                      o.title      = i.entry.title      ∧
                      o.username   = i.entry.username   ∧
                      o.password   = i.entry.password   ∧
                      o.url        = i.entry.url        ∧
                      o.notes      = i.entry.notes      ∧
                      o.expiration = i.entry.expiration ∧
                      o.attachment = none)

example : Spec.pre { entry := { group := "Finance", title := "Bank Account", username := "user1", password := "pass1", url := "http://bank.com", notes := "Important", expiration := "2023-12-31", attachment := some "file.pdf" } } ∧
          Spec.post { entry := { group := "Finance", title := "Bank Account", username := "user1", password := "pass1", url := "http://bank.com", notes := "Important", expiration := "2023-12-31", attachment := some "file.pdf" } }
                    { group := "Finance", title := "Bank Account", username := "user1", password := "pass1", url := "http://bank.com", notes := "Important", expiration := "2023-12-31", attachment := some "file.pdf" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { group     := x.entry.group,
    title     := x.entry.title,
    username  := x.entry.username,
    password  := x.entry.password,
    url       := x.entry.url,
    notes     := x.entry.notes,
    expiration := x.entry.expiration,
    attachment := x.entry.attachment }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
