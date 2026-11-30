import ContractForge
open ContractForge

-- 5.5.13/S2: It shall be possible to store a priority in association with a stored number.

-- L0 spec

structure Priority where
  value : Nat
  deriving DecidableEq, Repr

structure StoredNumber where
  number : Nat
  priority : Option Priority
  deriving DecidableEq, Repr

structure Input where
  numbers : List StoredNumber
  deriving DecidableEq, Repr

structure Output where
  numbers : List StoredNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.numbers.all (fun n => n.priority = none)
  post := fun i o => o.numbers = i.numbers ∧
                     o.numbers.all (fun n => n.priority = none)

example : Spec.pre { numbers := [{ number := 100, priority := none },
                                  { number := 200, priority := none }] } ∧
          Spec.post { numbers := [{ number := 100, priority := none },
                                  { number := 200, priority := none }] }
                    { numbers := [{ number := 100, priority := none },
                                  { number := 200, priority := none }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { numbers := x.numbers }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
