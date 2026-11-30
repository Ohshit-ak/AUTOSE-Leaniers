import ContractForge
open ContractForge

-- 2.5.10/S1: Systems supporting OM must be able to create and send messages for countermeasure administration requests.

-- L0 spec

structure Input where
  countermeasure : String
  quantity       : Nat
  recipient      : String
  deriving DecidableEq, Repr

structure Output where
  sent : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.countermeasure ≠ "" ∧ 0 < i.quantity
  post := fun i o => o.sent = true ↔
    -- IMPL: Simple message creation and sending
    (i.countermeasure.length ≤ 50 ∧ i.recipient.length ≤ 100 ∧ 1 ≤ i.quantity)

example : Spec.pre { countermeasure := "vaccine", quantity := 1000, recipient := "hospital" } ∧
          Spec.post { countermeasure := "vaccine", quantity := 1000, recipient := "hospital" }
                    { sent := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sent := decide ((x.countermeasure.length ≤ 50 ∧ x.recipient.length ≤ 100 ∧ 1 ≤ x.quantity)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
