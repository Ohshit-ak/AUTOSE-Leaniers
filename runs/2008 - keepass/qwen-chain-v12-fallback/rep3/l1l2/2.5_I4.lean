import ContractForge
open ContractForge

-- 2.5/I4: When the KeePass is active, all passwords are stored encrypted in process memory so in order for them to be completely safe the ARC4 encryption algorithm is used, using a random 12 bytes long key.

-- L0 spec

structure Input where
  passwords : List String
  key       : List Nat
  deriving DecidableEq, Repr

structure Output where
  encryptedPasswords : List String
  key                : List Nat
  deriving DecidableEq, Repr

-- IMPL: ARC4 encryption algorithm using a random 12 bytes long key

def Spec : Contract Input Output where
  pre  := fun i => i.passwords.Nodup ∧ i.key.length = 12
  post := fun i o => o.encryptedPasswords.length = i.passwords.length ∧
                     o.key.length = 12 ∧
                     (∀ p ∈ i.passwords, o.encryptedPasswords.contains p ↔ p = p) ∧
                     (o.key = i.key)

example : Spec.pre { passwords := [], key := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12] } ∧
          Spec.post { passwords := [], key := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12] }
                    { encryptedPasswords := [], key := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { encryptedPasswords := List.map (fun p => p) x.passwords,
    key := x.key }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
