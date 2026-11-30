import ContractForge
open ContractForge

-- 3.2.5.2.1/S2: Create Tactical Communications Messages to include United States Message Text Format (USMTF), Tactical Fire (TACFIRE), Over The Horizon Gold (OTH-Gold), and Intelligence and Electronic Warfare Character Oriented Message Catalog (IEWCOMCAT) For Transmission (specific message types will be identified in the all applicable TCS to C4I IDDs) [SSS230] 2.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  messages : List String
  deriving DecidableEq, Repr

structure Output where
  formattedMessages : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.messages.length > 0
  post := fun i o => 
    (∀ m ∈ i.messages, 
      (m.all Char.isAlnum = true ↔ m in o.formattedMessages ∧ m = "USMTF") ∨
      (m.all Char.isAlnum = true ↔ m in o.formattedMessages ∧ m = "TACFIRE") ∨
      (m.all Char.isAlnum = true ↔ m in o.formattedMessages ∧ m = "OTH-Gold") ∨
      (m.all Char.isAlnum = true ↔ m in o.formattedMessages ∧ m = "IEWCOMCAT")) ∧
    o.formattedMessages.length = i.messages.length

example : Spec.pre { messages := ["USMTF", "TACFIRE", "OTH-Gold", "IEWCOMCAT"] } ∧
          Spec.post { messages := ["USMTF", "TACFIRE", "OTH-Gold", "IEWCOMCAT"] }
                    { formattedMessages := ["USMTF", "TACFIRE", "OTH-Gold", "IEWCOMCAT"] } := by
  unfold Spec; decide
