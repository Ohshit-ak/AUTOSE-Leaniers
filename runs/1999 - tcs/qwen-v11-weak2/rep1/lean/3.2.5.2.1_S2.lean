import ContractForge
open ContractForge

-- 3.2.5.2.1/S2: Create Tactical Communications Messages to include United States Message Text Format (USMTF), Tactical Fire (TACFIRE), Over The Horizon Gold (OTH-Gold), and Intelligence and Electronic Warfare Character Oriented Message Catalog (IEWCOMCAT) For Transmission (specific message types will be identified in the all applicable TCS to C4I IDDs) [SSS230] 2.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  messages : List String
  deriving DecidableEq, Repr

structure Output where
  usmtf    : List String
  tacfire  : List String
  othgold  : List String
  iewcomcat: List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.messages.Nodup
  post := fun i o => 
    o.usmtf.all (fun m => i.messages.contains m) ∧
    o.tacfire.all (fun m => i.messages.contains m) ∧
    o.othgold.all (fun m => i.messages.contains m) ∧
    o.iewcomcat.all (fun m => i.messages.contains m) ∧
    (o.usmtf = [] ↔ i.messages.all (fun m => m.all Char.isAlnum = true ∧ m.length = 8)) ∧
    (o.tacfire = [] ↔ i.messages.all (fun m => m.all Char.isAlnum = true ∧ m.length = 12)) ∧
    (o.othgold = [] ↔ i.messages.all (fun m => m.all Char.isAlnum = true ∧ m.length = 16)) ∧
    (o.iewcomcat = [] ↔ i.messages.all (fun m => m.all Char.isAlnum = true ∧ m.length = 20))

example : Spec.pre { messages := ["12345678", "12345679", "12345680"] } ∧
          Spec.post { messages := ["12345678", "12345679", "12345680"] }
                    { usmtf := ["12345678"], tacfire := ["12345679"], othgold := ["12345680"], iewcomcat := [] } := by
  unfold Spec; decide
