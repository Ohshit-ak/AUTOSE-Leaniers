import ContractForge
open ContractForge

-- 5.6.2/S1: As a train approaches the limits of the coverage of the PLMN it is registered with, it will be necessary for it to register with the next PLMN providing coverage.

-- L0 spec

structure Input where
  currentPlmn : String
  nextPlmn    : String
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  newPlmn    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentPlmn ≠ "" ∧ i.nextPlmn ≠ ""
  post := fun i o => (o.registered = true ↔ i.currentPlmn = i.nextPlmn) ∧
                     (o.registered = false → o.newPlmn = i.nextPlmn)

example : Spec.pre { currentPlmn := "PLMN123", nextPlmn := "PLMN456" } ∧
          Spec.post { currentPlmn := "PLMN123", nextPlmn := "PLMN456" }
                    { registered := false, newPlmn := "PLMN456" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  registered : Bool
  nextPlmn : String
  deriving DecidableEq, Repr

def CheckPlmnContract : Contract Input Mid where
  pre  := fun i => i.currentPlmn ≠ "" ∧ i.nextPlmn ≠ ""
  post := fun i m => (m.registered = true ↔ i.currentPlmn = i.nextPlmn) ∧ m.nextPlmn = i.nextPlmn

def UpdateOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.registered = true ↔ m.registered) ∧
                     (o.registered = false → o.newPlmn = m.nextPlmn)



theorem po1 : Contract.Compatible CheckPlmnContract UpdateOutputContract := by
  discharge_po1 [CheckPlmnContract, UpdateOutputContract, Spec]

theorem po2 : Contract.Refines (CheckPlmnContract.seq UpdateOutputContract) Spec := by
  discharge_po2 [CheckPlmnContract, UpdateOutputContract, Spec]

-- L2 CheckPlmnContract (success=True)

def CheckPlmnContractImpl (x : Input) : Mid :=
  { registered := decide (x.currentPlmn = x.nextPlmn),
    nextPlmn := x.nextPlmn }

theorem CheckPlmnContractImpl_ok : CheckPlmnContract.Satisfies CheckPlmnContractImpl := by
  discharge_po3 [CheckPlmnContract, CheckPlmnContractImpl]

-- L2 UpdateOutputContract (success=True)

def UpdateOutputContractImpl (x : Mid) : Output :=
  { registered := decide (x.registered),
    newPlmn := if x.registered then x.nextPlmn else x.nextPlmn }

theorem UpdateOutputContractImpl_ok : UpdateOutputContract.Satisfies UpdateOutputContractImpl := by
  discharge_po3 [UpdateOutputContract, UpdateOutputContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (UpdateOutputContractImpl ∘ CheckPlmnContractImpl) :=
  Contract.system_sound po1 po2 CheckPlmnContractImpl_ok UpdateOutputContractImpl_ok
