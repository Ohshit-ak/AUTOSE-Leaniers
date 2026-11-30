import ContractForge
open ContractForge

-- 5.4.11/S1: On-train functions for equipment physically connected to the Cab radio shall be registered or deregistered automatically based on a USSD message (see section 11) sent by the Cab radio.

-- L0 spec

structure Input where
  functions : List String
  deriving DecidableEq, Repr

structure Output where
  functions : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True  -- No assumptions about the initial state
  post := fun i o => (o.functions = i.functions ∧
                      (i.functions.Nodup ↔ o.functions.Nodup)) ∧
                   (i.functions.all (fun f => f.length > 0) ↔
                    o.functions.all (fun f => f.length > 0))

example : Spec.pre { functions := ["func1", "func2"] } ∧
          Spec.post { functions := ["func1", "func2"] }
                    { functions := ["func1", "func2"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { functions := x.functions }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
