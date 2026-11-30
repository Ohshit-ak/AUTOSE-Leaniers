import ContractForge
open ContractForge

-- 3.3.4.1/I3: Exchange of control information, in the form of commands and status information. (Bi-directional traffic) (see also Section 3.1.1 on page 3- 1). •Collection and transfer (for archiving or remote access) of raw astronomical

-- L0 spec

structure Input where
  command : String
  status  : String
  deriving DecidableEq, Repr

structure Output where
  response : String
  status   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.command ≠ "" ∧ i.status ≠ ""
  post := fun i o => o.status = i.status ∧
                     (o.response = "OK" ↔ i.command ≠ "") ∧
                     (o.response = "ERROR" ↔ i.command = "")

example : Spec.pre { command := "START", status := "OK" } ∧
          Spec.post { command := "START", status := "OK" }
                    { response := "OK", status := "OK" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { response := if x.command ≠ "" then "OK" else if x.command = "" then "ERROR" else "FILL",
    status := x.status }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
