import ContractForge
open ContractForge

-- 4.14.7/I4: COE Chief Engineer's Role. The COE Chief Engineer will approve a single Point of Contact (POC) for a COI to manage the tags within that COI. The COE Chief Engineer will reserve ultimate authority to mediate any unresolved disputes within all COIs.
-- compiles: True · rejects_bad_example: True · checked: True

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
