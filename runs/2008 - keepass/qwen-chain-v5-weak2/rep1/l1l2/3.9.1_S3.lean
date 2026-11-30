import ContractForge
open ContractForge

-- 3.9.1/S3: After that a menu of options to choose from appears and the user can select to search for: title, user name, password, URL, notes, group name.

-- L0 spec

structure Input where
  title     : Option String
  username  : Option String
  password  : Option String
  url       : Option String
  notes     : Option String
  groupName : Option String
  deriving DecidableEq, Repr

structure Output where
  results : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => 
    (∀ r ∈ o.results, 
      (i.title.isSome → r = "title") ∧
      (i.username.isSome → r = "username") ∧
      (i.password.isSome → r = "password") ∧
      (i.url.isSome → r = "url") ∧
      (i.notes.isSome → r = "notes") ∧
      (i.groupName.isSome → r = "group name"))

example : Spec.pre { title := some "Title", username := some "User", password := none, url := none, notes := none, groupName := none } ∧ Spec.post { title := some "Title", username := some "User", password := none, url := none, notes := none, groupName := none } { results := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { results := 
      match x.title with
      | some t => "title" :: (match x.username with
                               | some u => "username" :: (match x.password with
                                                          | some p => "password" :: (match x.url with
                                                                     | some u => "url" :: (match x.notes with
                                                                                          | some n => "notes" :: (match x.groupName with
                                                                                                                  | some g => "group name" :: []
                                                                                                                  | none => [])
                                                                                          | none => [])
                                                                     | none => [])
                                                          | none => [])
                               | none => [])
      | none => []
  }
