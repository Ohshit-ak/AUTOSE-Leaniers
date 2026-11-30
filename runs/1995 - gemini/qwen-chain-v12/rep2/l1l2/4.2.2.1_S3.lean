import ContractForge
open ContractForge

-- 4.2.2.1/S3: This means the video data signals must be encoded digitally and transferred via the WAN to remote sites.

-- L0 spec

structure Input where
  videoData : List String
  deriving DecidableEq, Repr

structure Output where
  encodedData : List String
  transferred : Bool
  deriving DecidableEq, Repr

-- IMPL: Digital encoding and WAN transfer

def Spec : Contract Input Output where
  pre  := fun i => i.videoData.length > 0
  post := fun i o => o.transferred ↔
    (∀ v ∈ i.videoData, o.encodedData.contains v) ∧
    o.encodedData.length = i.videoData.length

example : Spec.pre { videoData := ["frame1", "frame2", "frame3"] } ∧
          Spec.post { videoData := ["frame1", "frame2", "frame3"] }
                    { encodedData := ["frame1", "frame2", "frame3"], transferred := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { encodedData := x.videoData, transferred := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
