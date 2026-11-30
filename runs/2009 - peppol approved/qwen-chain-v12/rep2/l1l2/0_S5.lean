import ContractForge
open ContractForge

-- 0/S5: The following description responds to these comments and criticism by arguing how and where revisions and updates of the work presented in this deliverable will be implemented in subsequent results of WP 2.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { implemented := decide (x.revisions.all (fun rev => x.updates.contains rev)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
