import ContractForge
open ContractForge

-- 3.3.4.1/I3: Exchange of control information, in the form of commands and status information. (Bi-directional traffic) (see also Section 3.1.1 on page 3- 1). •Collection and transfer (for archiving or remote access) of raw astronomical

-- L0 spec

structure ControlCommand where
  command : String
  status  : String
  deriving DecidableEq, Repr

structure Input where
  commands : List ControlCommand
  deriving DecidableEq, Repr

structure Output where
  responses : List ControlCommand
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.commands.Nodup
  post := fun i o => o.responses.length = i.commands.length ∧
                     ∀ c, c ∈ i.commands → o.responses.contains c

example : Spec.pre { commands := [{ command := "start", status := "OK" },
                                   { command := "stop", status := "OK" }] } ∧
          Spec.post { commands := [{ command := "start", status := "OK" },
                                    { command := "stop", status := "OK" }] }
                    { responses := [{ command := "start", status := "OK" },
                                    { command := "stop", status := "OK" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { responses := x.commands }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
