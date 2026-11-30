import ContractForge
open ContractForge

-- 3.2.2.2/S1: The TCS shall be capable of being interoperable with the installed payloads across the 5 levels of UAV interaction. [SSS012] The TCS will have the capability to control and monitor the AV payload(s). [SSS147] The TCS shall have the capability to receive data from and control payloads on an AV that is being controlled from another TCS. [SSS148] The TCS shall provide the necessary system capabilities required for payload control beyond line of sight via uplink command of two air vehicles of the same type using sequential communication techniques. [SSS149] Sequential communication means alternatively communicating with one air vehicle and then the other.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  tcsId : Nat
  payloadId : Nat
  data : List String
  deriving DecidableEq, Repr

structure Output where
  tcsId : Nat
  payloadId : Nat
  data : List String
  controlStatus : Bool
  deriving DecidableEq, Repr

-- IMPL: Sequential communication techniques are used to control and monitor payloads.

def Spec : Contract Input Output where
  pre  := fun i => i.tcsId ≠ 0 ∧ i.payloadId ≠ 0
  post := fun i o => o.tcsId = i.tcsId ∧ o.payloadId = i.payloadId ∧
                     (o.controlStatus = true ↔
                      (∃ j ∈ [0, 1], i.data.length > 0 ∧
                       (j = 0 → i.data.any (fun d => d = "start") ∧
                       i.data.any (fun d => d = "end")) ∧
                       (j = 1 → i.data.any (fun d => d = "start1") ∧
                       i.data.any (fun d => d = "end1"))))

example : Spec.pre { tcsId := 1, payloadId := 2, data := ["start", "end"] } ∧
          Spec.post { tcsId := 1, payloadId := 2, data := ["start", "end"] }
                    { tcsId := 1, payloadId := 2, data := ["start", "end"], controlStatus := true } := by
  unfold Spec; decide
