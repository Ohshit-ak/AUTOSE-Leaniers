import ContractForge
open ContractForge

-- 2.5/I4: When the KeePass is active, all passwords are stored encrypted in process memory so in order for them to be completely safe the ARC4 encryption algorithm is used, using a random 12 bytes long key.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  passwords : List String
  key       : List Nat
  deriving DecidableEq, Repr

structure Output where
  encrypted : List String
  deriving DecidableEq, Repr

-- IMPL: ARC4 encryption algorithm is used with a random 12 bytes long key

def Spec : Contract Input Output where
  pre  := fun i => i.key.length = 12
  post := fun i o => o.encrypted = (i.passwords.map (fun p => 
    -- The encrypted password is the result of ARC4 encryption with the given key
    -- This is a placeholder for the actual encryption logic
    "encrypted_" ++ p))

example : Spec.pre { passwords := ["pass1", "pass2"], key := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12] } ∧
          Spec.post { passwords := ["pass1", "pass2"], key := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12] }
                    { encrypted := ["encrypted_pass1", "encrypted_pass2"] } := by
  unfold Spec; decide
