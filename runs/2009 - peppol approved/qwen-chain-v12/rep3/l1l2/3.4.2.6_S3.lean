import ContractForge
open ContractForge

-- 3.4.2.6/S3: (Bausa O. and Boujraf A. 2009) Requirement In stage 4 it MUST be possible to discover the verified electronic address for an identified party.

-- L0 spec

structure Input where
  parties : List String
  verifiedAddresses : List String
  deriving DecidableEq, Repr

structure Output where
  addresses : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.parties.Nodup
  post := fun i o => o.addresses.length = i.parties.length ∧
                     (∀ p ∈ i.parties, o.addresses.contains p →
                      ∃ v ∈ i.verifiedAddresses, o.addresses.find? (· = p) = some v)

example : Spec.pre { parties := ["Alice", "Bob"], verifiedAddresses := ["alice@example.com", "bob@example.com"] } ∧
          Spec.post { parties := ["Alice", "Bob"], verifiedAddresses := ["alice@example.com", "bob@example.com"] }
                    { addresses := ["alice@example.com", "bob@example.com"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { addresses := x.parties }
