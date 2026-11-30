import ContractForge
open ContractForge

-- 3.2.2.2/S1: The TCS shall be capable of being interoperable with the installed payloads across the 5 levels of UAV interaction. [SSS012] The TCS will have the capability to control and monitor the AV payload(s). [SSS147] The TCS shall have the capability to receive data from and control payloads on an AV that is being controlled from another TCS. [SSS148] The TCS shall provide the necessary system capabilities required for payload control beyond line of sight via uplink command of two air vehicles of the same type using sequential communication techniques. [SSS149] Sequential communication means alternatively communicating with one air vehicle and then the other.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { tcsId := x.tcsId,
    payloadId := x.payloadId,
    data := x.data,
    controlStatus := decide ((∃ j ∈ [0, 1], x.data.length > 0 ∧
                       (j = 0 → x.data.any (fun d => d = "start") ∧
                       x.data.any (fun d => d = "end")) ∧
                       (j = 1 → x.data.any (fun d => d = "start1") ∧
                       x.data.any (fun d => d = "end1")))) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
