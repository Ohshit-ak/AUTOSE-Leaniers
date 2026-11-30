import ContractForge
open ContractForge

-- 14.2.4: 14.2.4 It shall be possible for all mobile members of the shunting group (except the driver) to transmit a link assurance signal. (M)

-- L0 spec

structure Member where
  isDriver : Bool
  deriving DecidableEq, Repr

structure Input where
  members : List Member
  deriving DecidableEq, Repr

structure Output where
  assured : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.members.length ≥ 2
  post := fun i o => o.assured = true ↔
    ∃ m1 ∈ i.members, ¬m1.isDriver ∧
    ∃ m2 ∈ i.members, ¬m2.isDriver ∧
    m1 ≠ m2

example : Spec.pre { members := [{ isDriver := true }, { isDriver := false }, { isDriver := false }] } ∧ Spec.post { members := [{ isDriver := true }, { isDriver := false }, { isDriver := false }] } { assured := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { assured := decide (∃ m1 ∈ x.members, ¬m1.isDriver ∧
    ∃ m2 ∈ x.members, ¬m2.isDriver ∧
    m1 ≠ m2) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
