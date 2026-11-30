import ContractForge
open ContractForge

-- 3.14.1/S6: Doing this he will be transferred at KeePass website and choose the language he wants for downloading.

-- L0 spec

structure Input where
  language : String
  deriving DecidableEq, Repr

structure Output where
  transferred : Bool
  message     : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.language ≠ ""
  post := fun i o => o.transferred = true ∧
                     (o.message = "Successfully transferred to KeePass website." ↔
                      o.transferred = true) ∧
                     (o.message = "Language selection failed." ↔
                      o.transferred = false)

example : Spec.pre { language := "en" } ∧
          Spec.post { language := "en" }
                    { transferred := true, message := "Successfully transferred to KeePass website." } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { transferred := true,
    message := if true then "Successfully transferred to KeePass website." else "Language selection failed." }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
