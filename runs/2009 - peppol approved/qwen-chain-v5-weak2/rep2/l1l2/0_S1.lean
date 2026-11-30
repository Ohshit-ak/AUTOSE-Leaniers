import ContractForge
open ContractForge

-- 0/S1: This preface provides a short overview about the comments received from the EC and other sources and how these comments and remarks will be taken into consideration in future/ongoing work.

-- L0 spec

structure Comment where
  text : String
  deriving DecidableEq, Repr

structure Input where
  comments : List Comment
  deriving DecidableEq, Repr

structure Output where
  updated : Bool
  message : String
  comments : List Comment
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.comments.length > 0
  post := fun i o => o.updated = true ∧
                     (o.message = "Comments received and processed." ↔ i.comments.length = o.comments.length) ∧
                     (o.message = "No new comments." ↔ o.comments.length = 0)

example : Spec.pre { comments := [{ text := "EC comments" }] } ∧
          Spec.post { comments := [{ text := "EC comments" }] }
                    { updated := true, message := "Comments received and processed.", comments := [{ text := "EC comments" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { updated := true,
    message := if x.comments.length = 0 then "No new comments." else "Comments received and processed.",
    comments := x.comments }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
