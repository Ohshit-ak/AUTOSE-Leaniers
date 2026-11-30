import ContractForge
open ContractForge

-- 14.6.1/S1: Users shall be prevented from joining a dedicated shunting group by the EIRENE terminal application unless a valid functional number for the group has been successfully registered to the GSM-R network by their terminal.

-- L0 spec

structure FunctionalNumber where
  number : String
  registered : Bool
  deriving DecidableEq, Repr

structure ShuntingGroup where
  functionalNumber : String
  members : List String
  deriving DecidableEq, Repr

structure Input where
  terminalId : String
  group : ShuntingGroup
  functionalNumber : FunctionalNumber
  deriving DecidableEq, Repr

structure Output where
  joined : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber.registered
  post := fun i o => (o.joined = true ↔
    i.functionalNumber.number = i.group.functionalNumber ∧
    i.terminalId = i.group.members.headD "not a member") ∧
    (o.joined = false →
    i.functionalNumber.number ≠ i.group.functionalNumber ∨
    i.terminalId ≠ i.group.members.headD "not a member")

example : Spec.pre { terminalId := "T1", group := { functionalNumber := "FN1", members := ["T1", "T2"] },
                     functionalNumber := { number := "FN1", registered := true } } ∧
          Spec.post { terminalId := "T1", group := { functionalNumber := "FN1", members := ["T1", "T2"] },
                      functionalNumber := { number := "FN1", registered := true } }
                    { joined := true } := by
  unfold Spec; decide

example : Spec.pre { terminalId := "T1", group := { functionalNumber := "FN1", members := ["T1", "T2"] },
                     functionalNumber := { number := "FN2", registered := true } } ∧
          Spec.post { terminalId := "T1", group := { functionalNumber := "FN1", members := ["T1", "T2"] },
                      functionalNumber := { number := "FN2", registered := true } }
                    { joined := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { joined := decide (x.functionalNumber.number = x.group.functionalNumber ∧
    x.terminalId = x.group.members.headD "not a member") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
