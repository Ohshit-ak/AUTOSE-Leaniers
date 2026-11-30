import ContractForge
open ContractForge

-- 3.2.1.2/S1: For those payloads identified in Table 3-2, the TCS shall be able to generate payload planning information to be uplinked to the AV separate from a flight route plan. [SSS103] The TCS shall provide the system functionality necessary to generate a payload plan that, as a minimum, shall include the following information: [SSS104]
-- compiles: True · rejects_bad_example: True · checked: True

structure Payload where
  name   : String
  weight : Nat
  power  : Nat
  deriving DecidableEq, Repr

structure Input where
  payloads : List Payload
  deriving DecidableEq, Repr

structure Output where
  payloadPlan : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.payloads.Nodup
  post := fun i o => o.payloadPlan ≠ "" ∧
                     o.payloadPlan.toList.all (fun c => c.isAlpha ∨ c == ' ') = true ∧
                     (o.payloadPlan = "Payload plan generated" ↔
                      i.payloads.all (fun p => p.weight + p.power ≤ 100))

example : Spec.pre { payloads := [{ name := "Payload1", weight := 50, power := 50 },
                                   { name := "Payload2", weight := 40, power := 40 }] } ∧
          Spec.post { payloads := [{ name := "Payload1", weight := 50, power := 50 },
                                   { name := "Payload2", weight := 40, power := 40 }] }
                    { payloadPlan := "Payload plan generated" } := by
  unfold Spec; decide
