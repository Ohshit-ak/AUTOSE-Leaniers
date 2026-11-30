import ContractForge
open ContractForge

-- 2.1.1/I1: The VMU will create the vouchers and sell it to clients through distributors
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  vouchers : List String
  distributing : List String
  deriving DecidableEq, Repr

structure Output where
  sold : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vouchers.Nodup ∧ i.distributing.Nodup
  post := fun i o => o.sold.Nodup ∧
    o.sold.length = i.vouchers.length ∧
    ∀ v ∈ o.sold, ∃ d ∈ i.distributing, v = d

example : Spec.pre { vouchers := ["V1", "V2"], distributing := ["D1", "D2"] } ∧
          Spec.post { vouchers := ["V1", "V2"], distributing := ["D1", "D2"] }
                    { sold := ["D1", "D2"] } := by
  unfold Spec; decide
