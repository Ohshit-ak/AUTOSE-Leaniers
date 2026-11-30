import ContractForge
open ContractForge

-- 10.2.1: 10.2.1 A number of levels of priority shall be required in order to offer different grades of service to different users and calls. Five levels of priority shall be defined: (M) Railway emergency; control-command (safety); public emergency and group calls between drivers in the same area; railway operation; railway information.

-- L0 spec

structure Input where
  priority : Nat
  deriving DecidableEq, Repr

structure Output where
  level : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.priority ≥ 1 ∧ i.priority ≤ 5
  post := fun i o => (o.level = 0 ↔ i.priority = 5) ∧
                     (o.level = 1 ↔ i.priority = 4) ∧
                     (o.level = 2 ↔ i.priority = 3) ∧
                     (o.level = 3 ↔ i.priority = 2) ∧
                     (o.level = 4 ↔ i.priority = 1) ∧
                     (o.level = 5 ↔ i.priority = 0)

example : Spec.pre { priority := 3 } ∧
          Spec.post { priority := 3 }
                    { level := 2 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { level := if x.priority = 5 then 0 else if x.priority = 4 then 1 else if x.priority = 3 then 2 else if x.priority = 2 then 3 else if x.priority = 1 then 4 else if x.priority = 0 then 5 else 5 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
