import ContractForge
open ContractForge

-- 5.2.2.31: 5.2.2.31 The lead driver shall be able to terminate the entire call. (M)

-- L0 spec

structure Call where
  leadDriver : Bool
  participants : List String
  deriving DecidableEq, Repr

structure Input where
  leadDriver : Bool
  participants : List String
  deriving DecidableEq, Repr

structure Output where
  leadDriver : Bool
  participants : List String
  callTerminated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.leadDriver
  post := fun i o => o.callTerminated = true ∧
                     (o.leadDriver = i.leadDriver ∧
                      o.participants = i.participants)

example : Spec.pre { leadDriver := true, participants := ["Alice", "Bob"] } ∧
          Spec.post { leadDriver := true, participants := ["Alice", "Bob"] }
                    { callTerminated := true, leadDriver := true, participants := ["Alice", "Bob"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { leadDriver := x.leadDriver,
    participants := x.participants,
    callTerminated := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
