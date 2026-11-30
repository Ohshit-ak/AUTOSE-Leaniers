import ContractForge
open ContractForge

-- 3.21.1/S3: When TAN are created, they appear as typical entries which in the field title contain "TAN" so that KeePass will know it's a TAN.
-- compiles: True · rejects_bad_example: None · checked: False

structure TANEntry where
  title  : String
  content: String
  deriving DecidableEq, Repr

structure Input where
  entries : List TANEntry
  deriving DecidableEq, Repr

structure Output where
  entries : List TANEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.entries.Nodup ∧
                     ∀ e ∈ o.entries, e.title.toList.any (fun c => c == 'T')

example : Spec.pre { entries := [{ title := "TAN-123", content := "Some content" },
                                  { title := "Not-TAN", content := "Other content" }] } ∧
          Spec.post { entries := [{ title := "TAN-123", content := "Some content" },
                                   { title := "Not-TAN", content := "Other content" }] }
                    { entries := [{ title := "TAN-123", content := "Some content" },
                                  { title := "Not-TAN", content := "Other content" }] } := by
  unfold Spec; decide
