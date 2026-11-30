import ContractForge
open ContractForge

-- 5.1/S6: The VCD should encompass this change.
-- compiles: True · rejects_bad_example: True · checked: True

structure ChangeType where
  kind : String
  deriving DecidableEq, Repr

structure Entity where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure ChangeDetail where
  before : Entity
  after  : Entity
  deriving DecidableEq, Repr

structure VCD where
  changeType : ChangeType
  entities   : List Entity
  details    : ChangeDetail
  deriving DecidableEq, Repr

structure Input where
  changeType : ChangeType
  entities   : List Entity
  details    : ChangeDetail
  deriving DecidableEq, Repr

structure Output where
  vcd : VCD
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.changeType.kind ≠ "" ∧ i.entities.Nodup ∧ i.details.before ≠ i.details.after
  post := fun i o => o.vcd.changeType = i.changeType ∧ o.vcd.entities = i.entities ∧ o.vcd.details = i.details

example : Spec.pre { changeType := { kind := "update" },
                     entities := [{ id := 1, name := "entity1" }],
                     details := { before := { id := 1, name := "entity1" },
                                  after := { id := 1, name := "entity2" } } } ∧
          Spec.post { changeType := { kind := "update" },
                      entities := [{ id := 1, name := "entity1" }],
                      details := { before := { id := 1, name := "entity1" },
                                   after := { id := 1, name := "entity2" } } }
                    { vcd := { changeType := { kind := "update" },
                               entities := [{ id := 1, name := "entity1" }],
                               details := { before := { id := 1, name := "entity1" },
                                            after := { id := 1, name := "entity2" } } } } := by
  unfold Spec; decide
