import ContractForge
open ContractForge

-- 5.3.12/S1: The Cab radio shall be able to receive, display and store incoming short (SMS) text messages (see section 12).

-- L0 spec

structure Input where
  messages : List String
  deriving DecidableEq, Repr

structure Output where
  displayed : String
  stored    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.messages.length ≤ 1 ∧ i.messages.any (fun m => m.length ≤ 160)
  post := fun i o => o.displayed = i.messages.head?.getD "" ∧
                     o.stored = i.messages.head?.getD "" ∧
                     o.displayed = o.stored

example : Spec.pre { messages := ["short message"] } ∧
          Spec.post { messages := ["short message"] }
                    { displayed := "short message", stored := "short message" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  displayed : String
  deriving DecidableEq, Repr

def ComputeDisplayedContract : Contract Input Mid where
  pre  := fun i => i.messages.length ≤ 1 ∧ i.messages.any (fun m => m.length ≤ 160)
  post := fun i m => m.displayed = i.messages.head?.getD ""

def StoreDisplayedContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.stored = m.displayed ∧ o.displayed = o.stored

theorem po1 : Contract.Compatible ComputeDisplayedContract StoreDisplayedContract := by
  discharge_po1 [ComputeDisplayedContract, StoreDisplayedContract, Spec]

theorem po2 : Contract.Refines (ComputeDisplayedContract.seq StoreDisplayedContract) Spec := by
  discharge_po2 [ComputeDisplayedContract, StoreDisplayedContract, Spec]

-- L2 ComputeDisplayedContract (success=True)

def ComputeDisplayedContractImpl (x : Input) : Mid :=
  { displayed := x.messages.head?.getD "" }

theorem ComputeDisplayedContractImpl_ok : ComputeDisplayedContract.Satisfies ComputeDisplayedContractImpl := by
  discharge_po3 [ComputeDisplayedContract, ComputeDisplayedContractImpl]

-- L2 StoreDisplayedContract (success=True)

def StoreDisplayedContractImpl (x : Mid) : Output :=
  { displayed := x.displayed,
    stored := x.displayed }

theorem StoreDisplayedContractImpl_ok : StoreDisplayedContract.Satisfies StoreDisplayedContractImpl := by
  discharge_po3 [StoreDisplayedContract, StoreDisplayedContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (StoreDisplayedContractImpl ∘ ComputeDisplayedContractImpl) :=
  Contract.system_sound po1 po2 ComputeDisplayedContractImpl_ok StoreDisplayedContractImpl_ok
