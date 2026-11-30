import ContractForge
open ContractForge

-- 3.2.5.2.1/S2: Create Tactical Communications Messages to include United States Message Text Format (USMTF), Tactical Fire (TACFIRE), Over The Horizon Gold (OTH-Gold), and Intelligence and Electronic Warfare Character Oriented Message Catalog (IEWCOMCAT) For Transmission (specific message types will be identified in the all applicable TCS to C4I IDDs) [SSS230] 2.
-- compiles: True · rejects_bad_example: None · checked: True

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
