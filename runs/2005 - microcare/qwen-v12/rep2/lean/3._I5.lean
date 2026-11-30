import ContractForge
open ContractForge

-- 3./I5: The VSP will send the collected claim forms monthly and send it to MSIU field office.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  claims : List String
  monthly : Bool
  deriving DecidableEq, Repr

structure Output where
  processed : Bool
  count     : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.claims.Nodup
  post := fun i o => (o.processed = true ↔ i.monthly) ∧
                     (o.count = i.claims.length)

example : Spec.pre { claims := ["claim1", "claim2"], monthly := true } ∧
          Spec.post { claims := ["claim1", "claim2"], monthly := true }
                    { processed := true, count := 2 } := by
  unfold Spec; decide

example : Spec.pre { claims := ["claim1", "claim2"], monthly := false } ∧
          Spec.post { claims := ["claim1", "claim2"], monthly := false }
                    { processed := false, count := 2 } := by
  unfold Spec; decide
