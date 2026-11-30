import ContractForge
open ContractForge

-- 11.3.9/S1: The result of the registration procedure shall be sent back to the mobile.

-- L0 spec

structure PhoneNumber where
  number : String
  deriving DecidableEq, Repr

structure Mobile where
  number : String
  deriving DecidableEq, Repr

structure Input where
  name : String
  number : String
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  message : String
  number : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.number ≠ ""
  post := fun i o => (o.success = true ↔
    i.number = o.number) ∧
    (o.success = false → o.message = "Invalid mobile number")

example : Spec.pre { name := "Alice", number := "1234567890" } ∧
          Spec.post { name := "Alice", number := "1234567890" }
                    { success := true, message := "", number := "1234567890" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { success := x.number ≠ "", message := "", number := x.number }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
