import ContractForge
open ContractForge

-- 3.2.2.2/S1: The TCS shall be capable of being interoperable with the installed payloads across the 5 levels of UAV interaction. [SSS012] The TCS will have the capability to control and monitor the AV payload(s). [SSS147] The TCS shall have the capability to receive data from and control payloads on an AV that is being controlled from another TCS. [SSS148] The TCS shall provide the necessary system capabilities required for payload control beyond line of sight via uplink command of two air vehicles of the same type using sequential communication techniques. [SSS149] Sequential communication means alternatively communicating with one air vehicle and then the other.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  tcsId : Nat
  payloadId : Nat
  data : String
  deriving DecidableEq, Repr

structure Output where
  tcsId : Nat
  payloadId : Nat
  data : String
  status : String
  deriving DecidableEq, Repr

-- IMPL: Sequential communication techniques are used to control and monitor payloads.

def Spec : Contract Input Output where
  pre  := fun i => i.tcsId ≠ 0 ∧ i.payloadId ≠ 0
  post := fun i o => (o.tcsId = i.tcsId ∧ o.payloadId = i.payloadId ∧
                      o.data = i.data) ∧
                     (o.status = "success" ↔
                      (i.tcsId % 2 = 0 →
                       -- TCS 0 or 2 controls the payload
                       (i.tcsId = 0 ∨ i.tcsId = 2) ∧
                       -- TCS 0 or 2 receives data from the payload
                       (i.tcsId = 0 ∨ i.tcsId = 2) ∧
                       -- TCS 1 or 3 controls the payload
                       (i.tcsId = 1 ∨ i.tcsId = 3) ∧
                       -- TCS 1 or 3 sends uplink commands to the payload
                       (i.tcsId = 1 ∨ i.tcsId = 3)) ∨
                      (i.tcsId % 2 = 1 →
                       -- TCS 1 or 3 controls the payload
                       (i.tcsId = 1 ∨ i.tcsId = 3) ∧
                       -- TCS 1 or 3 receives data from the payload
                       (i.tcsId = 1 ∨ i.tcsId = 3) ∧
                       -- TCS 0 or 2 controls the payload
                       (i.tcsId = 0 ∨ i.tcsId = 2) ∧
                       -- TCS 0 or 2 sends uplink commands to the payload
                       (i.tcsId = 0 ∨ i.tcsId = 2)))

example : Spec.pre { tcsId := 1, payloadId := 1, data := "data1" } ∧ Spec.post { tcsId := 1, payloadId := 1, data := "data1" } { tcsId := 1, payloadId := 1, data := "data1", status := "success" } := by
  unfold Spec; decide
