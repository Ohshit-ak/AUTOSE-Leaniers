import ContractForge
open ContractForge

-- Design Constraints/S2#6: The following part will explain how the systems will validate every information during claim entry.

-- L0 spec

structure Claim where
  amount : Nat
  code   : String
  deriving DecidableEq, Repr

structure Input where
  claims    : List Claim
  maxAmount : Nat
  deriving DecidableEq, Repr

structure Output where
  valid     : Bool
  accepted  : List Claim
  rejected  : List Claim
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.claims.Nodup ∧ i.maxAmount > 0
  post := fun i o => 
    (o.valid = true ↔ 
      o.accepted.Nodup ∧ o.rejected.Nodup ∧ 
      o.accepted.length + o.rejected.length = i.claims.length) ∧
    (o.accepted.length = 0 → o.valid = false) ∧
    (o.accepted.length > 0 → 
      ∀ c ∈ o.accepted, 
        c.amount ≤ i.maxAmount ∧ 
        (∃ c' ∈ i.claims, c' = c ∧ c'.amount ≤ i.maxAmount)) ∧
    (o.rejected.length = 0 → o.valid = false) ∧
    (o.rejected.length > 0 → 
      ∀ c ∈ o.rejected, 
        c.amount > i.maxAmount ∧ 
        (∃ c' ∈ i.claims, c' = c ∧ c'.amount > i.maxAmount))

example : Spec.pre { claims := [{ amount := 50, code := "C1" }, { amount := 60, code := "C2" }], maxAmount := 70 } ∧ Spec.post { claims := [{ amount := 50, code := "C1" }, { amount := 60, code := "C2" }], maxAmount := 70 } { valid := false, accepted := [], rejected := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  accepted  : List Claim
  rejected  : List Claim
  maxAmount : Nat
  deriving DecidableEq, Repr

def FilterClaimsContract : Contract Input Mid where
  pre  := fun i => i.claims.Nodup ∧ i.maxAmount > 0
  post := fun i m => (m.accepted.Nodup ∧ m.rejected.Nodup ∧ 
    m.accepted.length + m.rejected.length = i.claims.length ∧
    ∀ c ∈ m.accepted, 
      c.amount ≤ i.maxAmount ∧ 
      (∃ c' ∈ i.claims, c' = c ∧ c'.amount ≤ i.maxAmount) ∧
    ∀ c ∈ m.rejected, 
      c.amount > i.maxAmount ∧ 
      (∃ c' ∈ i.claims, c' = c ∧ c'.amount > i.maxAmount)) ∧ m.maxAmount = i.maxAmount

def ConstructOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.valid = true ↔ 
    o.accepted.Nodup ∧ o.rejected.Nodup ∧ 
    o.accepted.length + o.rejected.length = m.accepted.length + m.rejected.length ∧
    (o.accepted.length = 0 → o.valid = false) ∧
    (o.accepted.length > 0 → 
      ∀ c ∈ o.accepted, 
        c.amount ≤ m.maxAmount ∧ 
        (∃ c' ∈ m.accepted, c' = c ∧ c'.amount ≤ m.maxAmount)) ∧
    (o.rejected.length = 0 → o.valid = false) ∧
    (o.rejected.length > 0 → 
      ∀ c ∈ o.rejected, 
        c.amount > m.maxAmount ∧ 
        (∃ c' ∈ m.rejected, c' = c ∧ c'.amount > m.maxAmount))


