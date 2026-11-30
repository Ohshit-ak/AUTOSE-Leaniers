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
  revisions   : List String
  updates     : List String
  deriving DecidableEq, Repr

-- IMPL: The revisions and updates will be implemented in subsequent results of WP 2.
def Spec : Contract Input Output where
  pre  := fun _ => true
  post := fun i o => o.implemented = true ∧
                     (o.revisions = i.revisions ∧ o.updates = i.updates)

example : Spec.pre { revisions := ["Rev1", "Rev2"], updates := ["Up1", "Up2"] } ∧
          Spec.post { revisions := ["Rev1", "Rev2"], updates := ["Up1", "Up2"] }
                    { implemented := true, revisions := ["Rev1", "Rev2"], updates := ["Up1", "Up2"] } := by
  unfold Spec; decide
