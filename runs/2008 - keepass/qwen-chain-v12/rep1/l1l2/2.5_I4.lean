import ContractForge
open ContractForge

-- 2.5/I4: When the KeePass is active, all passwords are stored encrypted in process memory so in order for them to be completely safe the ARC4 encryption algorithm is used, using a random 12 bytes long key.

-- L0 spec

structure Input where
  passwords : List String
  active    : Bool
  encrypted : Bool
  deriving DecidableEq, Repr

structure Output where
  passwords : List String
  active    : Bool
  encrypted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.active
  post := fun i o => o.active = i.active ∧
                     o.encrypted = true ∧
                     (o.passwords.length = i.passwords.length ∧
                      ∀ p ∈ o.passwords, p ≠ "")

-- IMPL: ARC4 encryption algorithm is used with a random 12 bytes long key
example : Spec.pre { passwords := ["pass1", "pass2"], active := true, encrypted := true } ∧
          Spec.post { passwords := ["pass1", "pass2"], active := true, encrypted := true }
                    { passwords := ["pass1", "pass2"], active := true, encrypted := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { passwords := x.passwords.filter (fun p => decide (p ≠ "")),
    active := x.active,
    encrypted := true }
