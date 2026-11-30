import ContractForge
open ContractForge

-- 3.14.1/S6: Doing this he will be transferred at KeePass website and choose the language he wants for downloading.
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  language : String
  deriving DecidableEq, Repr

structure Output where
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.language ≠ ""
  post := fun i o => o.message = "Language changed to " ++ i.language ++ "." ∧
                     (o.message = "Language changed to " ++ i.language ++ "." ↔
                      o.message ≠ "No language change available.")

example : Spec.pre { language := "en" } ∧
          Spec.post { language := "en" }
                    { message := "Language changed to en." } := by
  unfold Spec; decide
