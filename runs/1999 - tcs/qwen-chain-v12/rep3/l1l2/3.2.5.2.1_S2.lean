import ContractForge
open ContractForge

-- 3.2.5.2.1/S2: Create Tactical Communications Messages to include United States Message Text Format (USMTF), Tactical Fire (TACFIRE), Over The Horizon Gold (OTH-Gold), and Intelligence and Electronic Warfare Character Oriented Message Catalog (IEWCOMCAT) For Transmission (specific message types will be identified in the all applicable TCS to C4I IDDs) [SSS230] 2.

-- L0 spec

structure Input where
  messageType : String
  text        : String
  deriving DecidableEq, Repr

structure Output where
  usmtf      : String
  tacfire    : String
  othgold    : String
  iewcomcat  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.messageType ≠ ""
  post := fun i o => (i.messageType = "USMTF" ↔ o.usmtf ≠ "") ∧
                     (i.messageType = "TACFIRE" ↔ o.tacfire ≠ "") ∧
                     (i.messageType = "OTH-Gold" ↔ o.othgold ≠ "") ∧
                     (i.messageType = "IEWCOMCAT" ↔ o.iewcomcat ≠ "")

example : Spec.pre { messageType := "USMTF", text := "Test message" } ∧
          Spec.post { messageType := "USMTF", text := "Test message" }
                    { usmtf := "Test message", tacfire := "", othgold := "", iewcomcat := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { usmtf := if x.messageType = "USMTF" then x.text else "", 
    tacfire := if x.messageType = "TACFIRE" then x.text else "", 
    othgold := if x.messageType = "OTH-Gold" then x.text else "", 
    iewcomcat := if x.messageType = "IEWCOMCAT" then x.text else "" }
