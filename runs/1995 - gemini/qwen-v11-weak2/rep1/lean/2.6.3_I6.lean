import ContractForge
open ContractForge

-- 2.6.3/I6: maintenance of operations tables (such as filter lists) which can become part of an observation's permanent record
-- compiles: True · rejects_bad_example: None · checked: True

structure Operation where
  id     : Nat
  filter : List String
  deriving DecidableEq, Repr

structure Input where
  operations : List Operation
  deriving DecidableEq, Repr

structure Output where
  operations : List Operation
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.operations.Nodup
  post := fun i o => o.operations = i.operations.filter (fun op => op.filter.Nodup)

example : Spec.pre { operations := [{ id := 1, filter := ["a", "b"] },
                                     { id := 2, filter := ["c"] }] } ∧
          Spec.post { operations := [{ id := 1, filter := ["a", "b"] },
                                      { id := 2, filter := ["c"] }] }
                    { operations := [{ id := 1, filter := ["a", "b"] },
                                     { id := 2, filter := ["c"] }] } := by
  unfold Spec; decide
