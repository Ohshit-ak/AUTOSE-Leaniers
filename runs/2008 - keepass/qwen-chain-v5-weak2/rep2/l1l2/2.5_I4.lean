import ContractForge
open ContractForge

-- 2.5/I4: When the KeePass is active, all passwords are stored encrypted in process memory so in order for them to be completely safe the ARC4 encryption algorithm is used, using a random 12 bytes long key.

-- L0 spec

structure Input where
  passwords : List String
  active    : Bool
  key       : Option (List Nat) -- 12 bytes long key
  deriving DecidableEq, Repr

structure Output where
  passwords : List String
  active    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.active
  post := fun i o => (o.active = i.active ∧
                      (o.passwords.length = i.passwords.length ∧
                       ∀ p ∈ o.passwords, p ≠ "")) ↔
                     (i.key.isSome →
                      (∀ p ∈ i.passwords, p ≠ "" ∧
                       ∃ k ∈ i.key, k.Nodup ∧ k.length = 12))

-- IMPL: ARC4 encryption algorithm is used with a random 12 bytes long key
example : Spec.pre { passwords := ["pass1", "pass2"], active := true, key := some [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12] } ∧
          Spec.post { passwords := ["pass1", "pass2"], active := true, key := some [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12] }
                    { passwords := ["encrypted1", "encrypted2"], active := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { passwords := x.passwords, active := x.active }
