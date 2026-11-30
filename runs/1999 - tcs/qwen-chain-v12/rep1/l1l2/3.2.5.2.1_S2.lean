import ContractForge
open ContractForge

-- 3.2.5.2.1/S2: Create Tactical Communications Messages to include United States Message Text Format (USMTF), Tactical Fire (TACFIRE), Over The Horizon Gold (OTH-Gold), and Intelligence and Electronic Warfare Character Oriented Message Catalog (IEWCOMCAT) For Transmission (specific message types will be identified in the all applicable TCS to C4I IDDs) [SSS230] 2.

-- L0 spec

structure Input where
  messages : List String
  deriving DecidableEq, Repr

structure Output where
  usmtf    : List String
  tacfire  : List String
  othgold  : List String
  iewcomcat : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.messages.Nodup
  post := fun i o => 
    o.usmtf = i.messages.filter (fun m => m.all (fun c => c.isAlphanum)) ∧
    o.tacfire = i.messages.filter (fun m => m.all (fun c => c.isAlphanum) ∧ m.length = 4) ∧
    o.othgold = i.messages.filter (fun m => m.all (fun c => c.isAlphanum) ∧ m.length = 6) ∧
    o.iewcomcat = i.messages.filter (fun m => m.all (fun c => c.isAlphanum) ∧ m.length = 8)

example : Spec.pre { messages := [] } ∧ Spec.post { messages := [] } { usmtf := [], tacfire := [], othgold := [], iewcomcat := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { usmtf := x.messages.filter (fun m => m.all (fun c => c.isAlphanum)),
    tacfire := x.messages.filter (fun m => m.all (fun c => c.isAlphanum) ∧ m.length = 4),
    othgold := x.messages.filter (fun m => m.all (fun c => c.isAlphanum) ∧ m.length = 6),
    iewcomcat := x.messages.filter (fun m => m.all (fun c => c.isAlphanum) ∧ m.length = 8) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
