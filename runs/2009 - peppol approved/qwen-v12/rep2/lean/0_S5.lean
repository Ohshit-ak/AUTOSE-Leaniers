import ContractForge
open ContractForge

-- 0/S5: The following description responds to these comments and criticism by arguing how and where revisions and updates of the work presented in this deliverable will be implemented in subsequent results of WP 2.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  revisions : List String
  updates   : List String
  deriving DecidableEq, Repr

structure Output where
  implemented : Bool
  deriving DecidableEq, Repr

-- IMPL: The revisions and updates will be implemented by checking if the revisions
-- are present in the updates list and marking the result as implemented if all
-- revisions are found.

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.implemented = true ↔ i.revisions.all (fun rev => i.updates.contains rev)

example : Spec.pre { revisions := ["fix grammar", "add examples"], updates := ["fix grammar", "add examples", "improve formatting"] } ∧
          Spec.post { revisions := ["fix grammar", "add examples"], updates := ["fix grammar", "add examples", "improve formatting"] }
                    { implemented := true } := by
  unfold Spec; decide
