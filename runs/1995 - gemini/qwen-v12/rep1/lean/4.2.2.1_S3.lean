import ContractForge
open ContractForge

-- 4.2.2.1/S3: This means the video data signals must be encoded digitally and transferred via the WAN to remote sites.
-- compiles: True · rejects_bad_example: True · checked: True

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
