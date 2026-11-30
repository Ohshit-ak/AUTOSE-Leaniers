import ContractForge
open ContractForge

-- 3.2.2.2/S1: The TCS shall be capable of being interoperable with the installed payloads across the 5 levels of UAV interaction. [SSS012] The TCS will have the capability to control and monitor the AV payload(s). [SSS147] The TCS shall have the capability to receive data from and control payloads on an AV that is being controlled from another TCS. [SSS148] The TCS shall provide the necessary system capabilities required for payload control beyond line of sight via uplink command of two air vehicles of the same type using sequential communication techniques. [SSS149] Sequential communication means alternatively communicating with one air vehicle and then the other.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  av1 : Option String
  av2 : Option String
  command : String
  deriving DecidableEq, Repr

structure Output where
  av1 : Option String
  av2 : Option String
  status : String
  deriving DecidableEq, Repr

-- IMPL: Sequential communication techniques

def Spec : Contract Input Output where
  pre  := fun i => i.av1.isSome ∨ i.av2.isSome
  post := fun i o => (o.av1 = i.av1 ∧ o.av2 = i.av2 ∧ o.status = "Command sent") ↔
                     (i.av1.isSome → i.av2.isNone) ∧
                     (i.av2.isSome → i.av1.isNone) ∧
                     (i.av1.isSome ∨ i.av2.isSome →
                      (o.av1 = i.av1 ∨ o.av2 = i.av2) ∧
                      (o.status = "Command sent"))

example : Spec.pre { av1 := some "AV1", av2 := none, command := "Control" } ∧
          Spec.post { av1 := some "AV1", av2 := none, command := "Control" }
                    { av1 := some "AV1", av2 := none, status := "Command sent" } := by
  unfold Spec; decide
