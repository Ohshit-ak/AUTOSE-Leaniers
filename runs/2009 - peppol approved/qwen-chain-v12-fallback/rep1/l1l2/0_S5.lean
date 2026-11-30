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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { implemented := true,
    revisions := x.revisions,
    updates := x.updates }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
