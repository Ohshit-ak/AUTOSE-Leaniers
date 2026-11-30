import ContractForge
open ContractForge

-- 5.5.11/S1: Stored number access shall be provided to initiate the following calls: (M)

-- L0 spec

structure Input where
  storedNumbers : List String
  deriving DecidableEq, Repr

structure Output where
  callInitiated : Bool
  callType      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.storedNumbers ≠ []
  post := fun i o => (o.callInitiated = true ↔ ∃ s ∈ i.storedNumbers, s = "M") ∧
                     (o.callInitiated = false → o.callType = "Other")

example : Spec.pre { storedNumbers := ["M", "123"] } ∧
          Spec.post { storedNumbers := ["M", "123"] }
                    { callInitiated := true, callType := "M" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  callInitiated : Bool
  callType      : String
  deriving DecidableEq, Repr

def InitiateCallContract : Contract Input Mid where
  pre  := fun i => i.storedNumbers ≠ []
  post := fun i m => m.callInitiated = true ↔ ∃ s ∈ i.storedNumbers, s = "M"

def DetermineCallTypeContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (m.callInitiated = false → o.callType = "Other")
