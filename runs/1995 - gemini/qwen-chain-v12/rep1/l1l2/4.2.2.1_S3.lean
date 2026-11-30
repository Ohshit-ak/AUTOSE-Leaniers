import ContractForge
open ContractForge

-- 4.2.2.1/S3: This means the video data signals must be encoded digitally and transferred via the WAN to remote sites.

-- L0 spec

structure Input where
  videoData : String
  encoding  : String
  deriving DecidableEq, Repr

structure Output where
  transferred : Bool
  deriving DecidableEq, Repr

-- IMPL: The video data must be encoded digitally and transferred via the WAN to remote sites.

def Spec : Contract Input Output where
  pre  := fun i => i.encoding = "digital"
  post := fun i o => o.transferred = true

example : Spec.pre { videoData := "data123", encoding := "digital" } ∧
          Spec.post { videoData := "data123", encoding := "digital" }
                    { transferred := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { transferred := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
