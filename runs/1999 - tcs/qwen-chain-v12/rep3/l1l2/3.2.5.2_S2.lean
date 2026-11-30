import ContractForge
open ContractForge

-- 3.2.5.2/S2: Processing will include formatting, storing, routing, and display.

-- L0 spec

structure Input where
  data : String
  format : String
  routing : String
  deriving DecidableEq, Repr

structure Output where
  stored : String
  displayed : String
  routed : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data ≠ "" ∧ i.format ≠ "" ∧ i.routing ≠ ""
  post := fun i o => o.stored = i.data ∧
                     o.displayed = i.data ++ " (" ++ i.format ++ ")" ∧
                     o.routed = i.routing

example : Spec.pre { data := "example", format := "txt", routing := "to server" } ∧
          Spec.post { data := "example", format := "txt", routing := "to server" }
                    { stored := "example", displayed := "example (txt)", routed := "to server" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { stored := x.data,
    displayed := x.data ++ " (" ++ x.format ++ ")",
    routed := x.routing }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
