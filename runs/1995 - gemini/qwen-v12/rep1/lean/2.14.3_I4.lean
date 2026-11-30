import ContractForge
open ContractForge

-- 2.14.3/I4: Gemini software developers should maintain accurate change logs showing software modifications as they are applied to the system software.
-- compiles: False · rejects_bad_example: None · checked: False

structure ChangeLogEntry where
  timestamp : Nat
  author    : String
  description : String
  deriving DecidableEq, Repr

structure Input where
  modifications : List String
  timestamp     : Nat
  author        : String
  description   : String
  deriving DecidableEq, Repr

structure Output where
  changeLogs : List ChangeLogEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.modifications ≠ [] ∧ i.timestamp > 0 ∧ i.author ≠ ""
  post := fun i o => o.changeLogs.length = i.modifications.length ∧
                     ∀ i' ∈ i.modifications, ∃ e ∈ o.changeLogs, e.timestamp = i'.length + i.timestamp ∧
                     e.author = i.author ∧ e.description = i.description

example : Spec.pre { modifications := ["fix bug", "add feature"], timestamp := 123456, author := "Alice", description := "Fixed a bug and added a new feature" } ∧
          Spec.post { modifications := ["fix bug", "add feature"], timestamp := 123456, author := "Alice", description := "Fixed a bug and added a new feature" }
                    { changeLogs := [{ timestamp := 123456, author := "Alice", description := "Fixed a bug" }, { timestamp := 123457, author := "Alice", description := "Added a feature" }] } := by
  unfold Spec; decide
