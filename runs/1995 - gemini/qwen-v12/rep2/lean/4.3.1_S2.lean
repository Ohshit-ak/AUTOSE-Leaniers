import ContractForge
open ContractForge

-- 4.3.1/S2: EPICS consists of a set of hardware and software components from which a control system can be created.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  components : List String
  deriving DecidableEq, Repr

structure Output where
  systemCreated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.components.Nodup
  post := fun i o => o.systemCreated = true ↔ i.components.length > 0

example : Spec.pre { components := ["component1", "component2"] } ∧
          Spec.post { components := ["component1", "component2"] }
                    { systemCreated := true } := by
  unfold Spec; decide
