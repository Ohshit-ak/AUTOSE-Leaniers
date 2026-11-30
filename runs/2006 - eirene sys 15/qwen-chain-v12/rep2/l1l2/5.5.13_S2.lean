import ContractForge
open ContractForge

-- 5.5.13/S2: It shall be possible to store a priority in association with a stored number.

-- L0 spec

structure Priority where
  value : Nat
  deriving DecidableEq, Repr

structure Number where
  value : String
  priority : Option Priority
  deriving DecidableEq, Repr

structure Input where
  numbers : List Number
  deriving DecidableEq, Repr

structure Output where
  numbers : List Number
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.numbers = i.numbers

example : Spec.pre { numbers := [{ value := "123456", priority := some { value := 1 } },
                                  { value := "789012", priority := none }] } ∧
          Spec.post { numbers := [{ value := "123456", priority := some { value := 1 } },
                                  { value := "789012", priority := none }] }
                    { numbers := [{ value := "123456", priority := some { value := 1 } },
                                  { value := "789012", priority := none }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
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
