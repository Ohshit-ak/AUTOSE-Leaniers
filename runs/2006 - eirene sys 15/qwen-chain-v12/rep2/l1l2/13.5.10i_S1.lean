import ContractForge
open ContractForge

-- 13.5.10i/S1: Confirmation centres shall be capable of decoding messages in either format A or B.

-- L0 spec

structure Input where
  message : String
  deriving DecidableEq, Repr

structure Output where
  decoded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message ≠ ""
  post := fun i o => o.decoded = true ↔
    (i.message.toList.all (fun c => c == 'A' ∨ c == 'B') = true)

example : Spec.pre { message := "AB" } ∧
          Spec.post { message := "AB" }
                    { decoded := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { decoded := decide ((x.message.toList.all (fun c => c == 'A' ∨ c == 'B') = true)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
