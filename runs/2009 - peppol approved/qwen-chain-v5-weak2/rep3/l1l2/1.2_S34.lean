import ContractForge
open ContractForge

-- 1.2/S34: Currently a new version of the Austrian Federal Procurement Act is elaborated which will probably change the necessity for the Economic Operator to just give a declaration on oath concerning the Economic Operator's suitability.

-- L0 spec

structure Input where
  declaration : String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.declaration ≠ ""
  post := fun i o => (o.accepted = true ↔ i.declaration = "I declare that I am suitable for this tender") ∧
                     (o.accepted = false → o.message = "Invalid declaration")

example : Spec.pre { declaration := "I declare that I am suitable for this tender" } ∧
          Spec.post { declaration := "I declare that I am suitable for this tender" }
                    { accepted := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  accepted : Bool
  deriving DecidableEq, Repr

def ComputeAcceptanceContract : Contract Input Mid where
  pre  := fun i => i.declaration ≠ ""
  post := fun i m => m.accepted = true ↔ i.declaration = "I declare that I am suitable for this tender"

def FormatMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => m.accepted = true → o.message = "" ∧
                     m.accepted = false → o.message = "Invalid declaration"
