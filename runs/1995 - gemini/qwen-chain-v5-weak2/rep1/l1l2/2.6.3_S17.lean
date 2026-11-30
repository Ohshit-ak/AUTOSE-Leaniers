import ContractForge
open ContractForge

-- 2.6.3/S17: However it must be recognized that:

-- L0 spec

structure Input where
  visitorID : Nat
  instrumentID : Nat
  deriving DecidableEq, Repr

structure Output where
  recognized : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.visitorID ≠ 0 ∧ i.instrumentID ≠ 0
  post := fun i o => (o.recognized = true ↔
    i.visitorID = i.instrumentID) ∧
    (o.recognized = false → o.message = "Visitor and instrument IDs do not match.")

example : Spec.pre { visitorID := 1, instrumentID := 1 } ∧
          Spec.post { visitorID := 1, instrumentID := 1 }
                    { recognized := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  match_ : Bool
  deriving DecidableEq, Repr

def ComputeMatchContract : Contract Input Mid where
  pre  := fun i => i.visitorID ≠ 0 ∧ i.instrumentID ≠ 0
  post := fun i m => m.match_ = (i.visitorID = i.instrumentID)

def GenerateOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (m.match_ = true ↔ o.recognized = true) ∧
                     (m.match_ = false → o.message = "Visitor and instrument IDs do not match.")

theorem po1 : Contract.Compatible ComputeMatchContract GenerateOutputContract := by
  discharge_po1 [ComputeMatchContract, GenerateOutputContract, Spec]

theorem po2 : Contract.Refines (ComputeMatchContract.seq GenerateOutputContract) Spec := by
  discharge_po2 [ComputeMatchContract, GenerateOutputContract, Spec]

-- L2 ComputeMatchContract (success=True)

def ComputeMatchContractImpl (x : Input) : Mid :=
  { match_ := x.visitorID = x.instrumentID }

theorem ComputeMatchContractImpl_ok : ComputeMatchContract.Satisfies ComputeMatchContractImpl := by
  discharge_po3 [ComputeMatchContract, ComputeMatchContractImpl]

-- L2 GenerateOutputContract (success=True)

def GenerateOutputContractImpl (x : Mid) : Output :=
  { recognized := decide (x.match_ = true),
    message := if x.match_ = false then "Visitor and instrument IDs do not match." else "" }

theorem GenerateOutputContractImpl_ok : GenerateOutputContract.Satisfies GenerateOutputContractImpl := by
  discharge_po3 [GenerateOutputContract, GenerateOutputContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (GenerateOutputContractImpl ∘ ComputeMatchContractImpl) :=
  Contract.system_sound po1 po2 ComputeMatchContractImpl_ok GenerateOutputContractImpl_ok
