import ContractForge
open ContractForge

-- 3.14.1/S6: Doing this he will be transferred at KeePass website and choose the language he wants for downloading.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  language : String
  deriving DecidableEq, Repr

structure Output where
  transferred : Bool
  message     : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.language ≠ ""
  post := fun i o => o.transferred = true ∧
                     (o.message = "Successfully transferred to KeePass website." ↔
                      o.transferred = true) ∧
                     (o.message = "Language selection failed." ↔
                      o.transferred = false)

example : Spec.pre { language := "en" } ∧
          Spec.post { language := "en" }
                    { transferred := true, message := "Successfully transferred to KeePass website." } := by
  unfold Spec; decide
