import ContractForge
open ContractForge

-- 3.2.5.2.1/S2: Create Tactical Communications Messages to include United States Message Text Format (USMTF), Tactical Fire (TACFIRE), Over The Horizon Gold (OTH-Gold), and Intelligence and Electronic Warfare Character Oriented Message Catalog (IEWCOMCAT) For Transmission (specific message types will be identified in the all applicable TCS to C4I IDDs) [SSS230] 2.
-- compiles: True · rejects_bad_example: True · checked: True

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
