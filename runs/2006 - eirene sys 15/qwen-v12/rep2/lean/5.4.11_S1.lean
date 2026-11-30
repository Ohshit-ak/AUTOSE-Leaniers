import ContractForge
open ContractForge

-- 5.4.11/S1: On-train functions for equipment physically connected to the Cab radio shall be registered or deregistered automatically based on a USSD message (see section 11) sent by the Cab radio.
-- compiles: True · rejects_bad_example: None · checked: True

structure Equipment where
  id : Nat
  registered : Bool
  deriving DecidableEq, Repr

structure Input where
  ussdMessage : String
  equipments : List Equipment
  deriving DecidableEq, Repr

structure Output where
  equipments : List Equipment
  deriving DecidableEq, Repr

-- The input records the USSD message and the list of equipment.
-- The output should reflect the updated state of the equipment based on the USSD message.

def Spec : Contract Input Output where
  pre  := fun i => i.ussdMessage ≠ ""
  post := fun i o => (∀ e ∈ o.equipments, e.registered ↔
    ∃ e' ∈ i.equipments, e'.id = e.id ∧ e'.registered = (i.ussdMessage.contains "register" = true))

example : Spec.pre { ussdMessage := "register", equipments := [{ id := 1, registered := false }] } ∧ Spec.post { ussdMessage := "register", equipments := [{ id := 1, registered := false }] } { equipments := [] } := by
  unfold Spec; decide
