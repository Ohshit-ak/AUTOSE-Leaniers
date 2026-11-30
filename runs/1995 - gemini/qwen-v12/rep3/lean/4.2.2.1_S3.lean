import ContractForge
open ContractForge

-- 4.2.2.1/S3: This means the video data signals must be encoded digitally and transferred via the WAN to remote sites.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  videoData : List String
  deriving DecidableEq, Repr

structure Output where
  encodedData : List String
  transferred : Bool
  deriving DecidableEq, Repr

-- IMPL: Digital encoding and transfer over WAN

def Spec : Contract Input Output where
  pre  := fun i => i.videoData.length > 0
  post := fun i o => o.transferred ↔
    (o.encodedData.length = i.videoData.length ∧
     o.encodedData.all (fun s => s.length > 0) →
     o.transferred = true) ∧
    (o.transferred = false ↔ o.encodedData = [])

example : Spec.pre { videoData := ["frame1", "frame2", "frame3"] } ∧
          Spec.post { videoData := ["frame1", "frame2", "frame3"] }
                    { transferred := true, encodedData := ["encoded1", "encoded2", "encoded3"] } := by
  unfold Spec; decide

example : ¬ Spec.post { videoData := ["frame1", "frame2", "frame3"] } { encodedData := [], transferred := false } := by
  unfold Spec; decide
