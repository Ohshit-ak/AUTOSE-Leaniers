import ContractForge
open ContractForge

-- 10.2.1: 10.2.1 A number of levels of priority shall be required in order to offer different grades of service to different users and calls. Five levels of priority shall be defined: (M) Railway emergency; control-command (safety); public emergency and group calls between drivers in the same area; railway operation; railway information.

-- L0 spec

structure PriorityLevel where
  name : String
  deriving DecidableEq, Repr

structure Input where
  priorities : List PriorityLevel
  deriving DecidableEq, Repr

structure Output where
  assigned : Bool
  level    : PriorityLevel
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.priorities.Nodup ∧
                 (i.priorities.length = 5 ∧
                  (∃ l1 ∈ i.priorities, l1.name = "Railway emergency; control-command (safety)") ∧
                  (∃ l2 ∈ i.priorities, l2.name = "Public emergency and group calls between drivers in the same area") ∧
                  (∃ l3 ∈ i.priorities, l3.name = "Railway operation") ∧
                  (∃ l4 ∈ i.priorities, l4.name = "Railway information"))
  post := fun i o => o.assigned = true ↔
                      (∃ l ∈ i.priorities, l.name = "Railway emergency; control-command (safety)" ∧
                                           o.level = l) ∨
                      (∃ l ∈ i.priorities, l.name = "Public emergency and group calls between drivers in the same area" ∧
                                           o.level = l) ∨
                      (∃ l ∈ i.priorities, l.name = "Railway operation" ∧
                                           o.level = l) ∨
                      (∃ l ∈ i.priorities, l.name = "Railway information" ∧
                                           o.level = l)

example : Spec.pre { priorities := [{ name := "Railway emergency; control-command (safety)" },
                                     { name := "Public emergency and group calls between drivers in the same area" },
                                     { name := "Railway operation" },
                                     { name := "Railway information" },
                                     { name := "Other" }] } ∧
          Spec.post { priorities := [{ name := "Railway emergency; control-command (safety)" },
                                      { name := "Public emergency and group calls between drivers in the same area" },
                                      { name := "Railway operation" },
                                      { name := "Railway information" },
                                      { name := "Other" }] }
                    { assigned := true, level := { name := "Railway operation" } } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { assigned := true,
    level := x.priorities.find? (fun l => l.name = "Railway emergency; control-command (safety)") get_or_default
      <| x.priorities.find? (fun l => l.name = "Public emergency and group calls between drivers in the same area") get_or_default
      <| x.priorities.find? (fun l => l.name = "Railway operation") get_or_default
      <| x.priorities.find? (fun l => l.name = "Railway information") get_or_default
      <| { name := "Other" } }
