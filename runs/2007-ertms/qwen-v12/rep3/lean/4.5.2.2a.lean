import ContractForge
open ContractForge

-- 4.5.2.2a: The driver shall select an override control according to the permission received.
-- compiles: True · rejects_bad_example: True · checked: True

structure OverrideControl where
  id : Nat
  description : String
  deriving DecidableEq, Repr

structure Input where
  overrideControls : List OverrideControl
  permission      : String
  deriving DecidableEq, Repr

structure Output where
  selectedControl : OverrideControl
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.permission ≠ ""
  post := fun i o => 
    ∃ c ∈ i.overrideControls, c.description = i.permission ∧
    o.selectedControl = c

example : Spec.pre { overrideControls := [{ id := 1, description := "Override A" },
                                           { id := 2, description := "Override B" }],
                     permission := "Override A" } ∧
          Spec.post { overrideControls := [{ id := 1, description := "Override A" },
                                            { id := 2, description := "Override B" }],
                      permission := "Override A" }
                    { selectedControl := { id := 1, description := "Override A" } } := by
  unfold Spec; decide
