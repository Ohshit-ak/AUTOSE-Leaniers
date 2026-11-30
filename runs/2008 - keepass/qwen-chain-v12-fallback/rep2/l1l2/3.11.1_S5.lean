import ContractForge
open ContractForge

-- 3.11.1/S5: Then the user can change the group, title, user name, password, URL, notes, expiration date and attachment file.

-- L0 spec

structure Input where
  group     : String
  title     : String
  username  : String
  password  : String
  url       : String
  notes     : String
  expires   : String
  attachment: Option String
  deriving DecidableEq, Repr

structure Output where
  group     : String
  title     : String
  username  : String
  password  : String
  url       : String
  notes     : String
  expires   : String
  attachment: Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.group = i.group ∧
                     o.title = i.title ∧
                     o.username = i.username ∧
                     o.password = i.password ∧
                     o.url = i.url ∧
                     o.notes = i.notes ∧
                     o.expires = i.expires ∧
                     o.attachment = i.attachment

example : Spec.pre { group := "group1", title := "title1", username := "user1",
                     password := "pass1", url := "http://example.com", notes := "notes1",
                     expires := "2023-12-31", attachment := some "file.txt" } ∧
          Spec.post { group := "group1", title := "title1", username := "user1",
                      password := "pass1", url := "http://example.com", notes := "notes1",
                      expires := "2023-12-31", attachment := some "file.txt" }
                    { group := "group1", title := "title1", username := "user1",
                      password := "pass1", url := "http://example.com", notes := "notes1",
                      expires := "2023-12-31", attachment := some "file.txt" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { group := x.group,
    title := x.title,
    username := x.username,
    password := x.password,
    url := x.url,
    notes := x.notes,
    expires := x.expires,
    attachment := x.attachment }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
