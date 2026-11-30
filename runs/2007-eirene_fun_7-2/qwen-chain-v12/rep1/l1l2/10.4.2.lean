import ContractForge
open ContractForge

-- 10.4.2: 10.4.2 Activating a group on the mobile shall allow a user to receive a call from that group. (M)

-- L0 spec

structure Group where
  name : String
  deriving DecidableEq, Repr

structure Input where
  groups   : List Group
  userId   : Nat
  groupName : String
  deriving DecidableEq, Repr

structure Output where
  receivedCall : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.groupName ≠ ""
  post := fun i o => (o.receivedCall = true ↔
    ∃ g ∈ i.groups, g.name = i.groupName)

example : Spec.pre { groups := [{ name := "GroupA" }, { name := "GroupB" }],
                     userId := 1, groupName := "GroupA" } ∧
          Spec.post { groups := [{ name := "GroupA" }, { name := "GroupB" }],
                      userId := 1, groupName := "GroupA" }
                    { receivedCall := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { receivedCall := decide (∃ g ∈ x.groups, g.name = x.groupName) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
