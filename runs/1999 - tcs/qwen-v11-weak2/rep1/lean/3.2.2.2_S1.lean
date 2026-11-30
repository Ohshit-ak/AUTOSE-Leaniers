import ContractForge
open ContractForge

-- 3.2.2.2/S1: The TCS shall be capable of being interoperable with the installed payloads across the 5 levels of UAV interaction. [SSS012] The TCS will have the capability to control and monitor the AV payload(s). [SSS147] The TCS shall have the capability to receive data from and control payloads on an AV that is being controlled from another TCS. [SSS148] The TCS shall provide the necessary system capabilities required for payload control beyond line of sight via uplink command of two air vehicles of the same type using sequential communication techniques. [SSS149] Sequential communication means alternatively communicating with one air vehicle and then the other.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  tcsId : Nat
  payloadId : Nat
  data : List String
  deriving DecidableEq, Repr

structure Output where
  tcsId : Nat
  payloadId : Nat
  data : List String
  deriving DecidableEq, Repr

-- IMPL: Sequential communication techniques

def Spec : Contract Input Output where
  pre  := fun i => i.tcsId ≠ 0 ∧ i.payloadId ≠ 0
  post := fun i o => o.tcsId = i.tcsId ∧ o.payloadId = i.payloadId ∧
                     (o.data.length = i.data.length ∧
                      (∃ j, 0 ≤ j ∧ j < o.data.length ∧
                       (j % 2 = 0 → o.data.j = i.data.j) ∧
                       (j % 2 = 1 → o.data.j = i.data.(j - 1))))

example : Spec.pre { tcsId := 1, payloadId := 2, data := ["data1", "data2", "data3", "data4"] } ∧
          Spec.post { tcsId := 1, payloadId := 2, data := ["data1", "data2", "data3", "data4"] }
                    { tcsId := 1, payloadId := 2, data := ["data1", "data2", "data3", "data4"] } := by
  unfold Spec; decide
