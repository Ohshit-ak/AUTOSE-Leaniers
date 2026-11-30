import ContractForge
open ContractForge

-- 5.2.3.40: 5.2.3.40 It shall be possible for the driver to find and display stored numbers and their information. (M)

-- L0 spec

structure StoredNumber where
  number : Nat
  information : String
  deriving DecidableEq, Repr

structure Input where
  numbers : List StoredNumber
  deriving DecidableEq, Repr

structure Output where
  numbers : List StoredNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.numbers.Nodup
  post := fun i o => List.Perm i.numbers o.numbers ∧
                     (o.numbers.length ≤ i.numbers.length)

example : Spec.pre { numbers := [{ number := 5, information := "Test info" }] } ∧
          Spec.post { numbers := [{ number := 5, information := "Test info" }] }
                    { numbers := [{ number := 5, information := "Test info" }] } := by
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
