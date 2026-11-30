import ContractForge
open ContractForge

-- 2.14.4/I3: .Gemini subsystem should be as self-contained and autonomous as possible, thereby decreasing the functional width of the interface to the rest of the Gemini system.

-- L0 spec

structure Input where
  data : String
  state : String
  deriving DecidableEq, Repr

structure Output where
  result : String
  state  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.state = i.state) ∧
                     (o.result = i.data) ∧
                     (o.state = i.state) -- The output state should not change unless explicitly modified

example : Spec.pre { data := "test", state := "initial" } ∧
          Spec.post { data := "test", state := "initial" }
                    { result := "test", state := "initial" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { result := x.data,
    state := x.state }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
