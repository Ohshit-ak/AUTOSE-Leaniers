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
  message : String
  quantity : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.countermeasure ≠ "" ∧ 0 < i.quantity
  post := fun i o => o.sent = true ∧
                     (o.message = "Countermeasure request sent successfully." ↔
                      i.quantity = 0) ∧
                     (o.message = "Countermeasure request failed to send." ↔
                      i.quantity > 0)

example : Spec.pre { countermeasure := "vaccine", quantity := 1, recipient := "hospital" } ∧ Spec.post { countermeasure := "vaccine", quantity := 1, recipient := "hospital" } { sent := true, message := "Countermeasure request failed to send.", quantity := 0 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sent := true,
    message := if x.quantity = 0 then "Countermeasure request sent successfully." else if x.quantity > 0 then "Countermeasure request failed to send." else "Invalid quantity",
    quantity := x.quantity }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
