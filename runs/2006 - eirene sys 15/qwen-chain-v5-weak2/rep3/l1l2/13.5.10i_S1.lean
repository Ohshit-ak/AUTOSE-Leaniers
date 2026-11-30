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
    (i.message.toList.all Char.isDigit = true ∧ i.message.length = 6) ∨
    (i.message.toList.all (fun c => c == 'A' ∨ c == 'B' ∨ c == 'C' ∨ c == 'D' ∨ c == 'E' ∨ c == 'F' ∨ c == 'G' ∨ c == 'H' ∨ c == 'I' ∨ c == 'J' ∨ c == 'K' ∨ c == 'L' ∨ c == 'M' ∨ c == 'N' ∨ c == 'O' ∨ c == 'P' ∨ c == 'Q' ∨ c == 'R' ∨ c == 'S' ∨ c == 'T' ∨ c == 'U' ∨ c == 'V' ∨ c == 'W' ∨ c == 'X' ∨ c == 'Y' ∨ c == 'Z') = true ∧ i.message.length = 10)

example : Spec.pre { message := "123456" } ∧ Spec.post { message := "123456" } { decoded := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { decoded := decide ((x.message.toList.all Char.isDigit = true ∧ x.message.length = 6) ∨
    (x.message.toList.all (fun c => c == 'A' ∨ c == 'B' ∨ c == 'C' ∨ c == 'D' ∨ c == 'E' ∨ c == 'F' ∨ c == 'G' ∨ c == 'H' ∨ c == 'I' ∨ c == 'J' ∨ c == 'K' ∨ c == 'L' ∨ c == 'M' ∨ c == 'N' ∨ c == 'O' ∨ c == 'P' ∨ c == 'Q' ∨ c == 'R' ∨ c == 'S' ∨ c == 'T' ∨ c == 'U' ∨ c == 'V' ∨ c == 'W' ∨ c == 'X' ∨ c == 'Y' ∨ c == 'Z') = true ∧ x.message.length = 10)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
