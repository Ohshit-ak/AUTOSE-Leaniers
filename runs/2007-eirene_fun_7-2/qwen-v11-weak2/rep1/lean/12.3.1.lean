import ContractForge
open ContractForge

-- 12.3.1: 12.3.1 The maximum length of a message segment shall be 96 characters. A message can include several segments. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  message : String
  deriving DecidableEq, Repr

structure Output where
  segments : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message.length ≤ 96
  post := fun i o => o.segments.length ≤ (i.message.length + 95) / 96 ∧
                     o.segments.all (fun s => s.length ≤ 96) ∧
                     (o.segments.map String.length).sum = i.message.length

example : Spec.pre { message := "a" } ∧
          Spec.post { message := "a" } { segments := ["a"] } := by
  unfold Spec; decide
