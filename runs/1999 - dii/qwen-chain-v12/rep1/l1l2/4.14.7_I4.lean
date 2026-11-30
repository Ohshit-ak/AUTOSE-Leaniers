import ContractForge
open ContractForge

-- 4.14.7/I4: COE Chief Engineer's Role. The COE Chief Engineer will approve a single Point of Contact (POC) for a COI to manage the tags within that COI. The COE Chief Engineer will reserve ultimate authority to mediate any unresolved disputes within all COIs.

-- L0 spec

structure Input where
  coeChiefEngineerApproval : Bool
  pocForCOI                : String
  disputes                 : List String
  disputesResolved         : Bool
  deriving DecidableEq, Repr

structure Output where
  approvedPOC              : String
  reservedAuthority        : Bool
  disputesResolved         : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.coeChiefEngineerApproval = true
  post := fun i o => (o.approvedPOC = i.pocForCOI ↔ i.coeChiefEngineerApproval = true) ∧
                     (o.reservedAuthority = true) ∧
                     (o.disputesResolved = true ↔ i.disputes.Nodup ∧ i.disputes.all (fun d => d ≠ "")) ∧
                     (o.disputesResolved = false ↔ i.disputesResolved = false)

example : Spec.pre { coeChiefEngineerApproval := true, pocForCOI := "JohnDoe", disputes := ["dispute1", "dispute2"], disputesResolved := true } ∧ Spec.post { coeChiefEngineerApproval := true, pocForCOI := "JohnDoe", disputes := ["dispute1", "dispute2"], disputesResolved := true } { approvedPOC := "JohnDoe", reservedAuthority := true, disputesResolved := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { approvedPOC := if x.coeChiefEngineerApproval = true then x.pocForCOI else x.pocForCOI,
    reservedAuthority := true,
    disputesResolved := decide (x.disputes.Nodup ∧ x.disputes.all (fun d => d ≠ "")) }
