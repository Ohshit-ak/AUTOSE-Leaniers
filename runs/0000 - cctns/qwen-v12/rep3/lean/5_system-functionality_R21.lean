import ContractForge
open ContractForge

-- 5/system-functionality/R21: The system should support selective encryption of the stored data
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  data : List String
  encryptionKeys : List String
  selective : List Nat
  deriving DecidableEq, Repr

structure Output where
  encryptedData : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data.length = i.selective.length
  post := fun i o => o.encryptedData.length = i.data.length ∧
                     (o.encryptedData = i.data.map (fun (data, sel, key) =>
                       if sel > 0 then
                         -- IMPL: Encryption algorithm
                         "encrypted" -- placeholder for actual encryption
                       else
                         data
                     ) where
                       data := i.data,
                       sel := i.selective,
                       key := i.encryptionKeys)

example : Spec.pre { data := ["a", "b", "c"], encryptionKeys := ["k1", "k2", "k3"],
                     selective := [1, 0, 1] } ∧
          Spec.post { data := ["a", "b", "c"], encryptionKeys := ["k1", "k2", "k3"],
                      selective := [1, 0, 1] }
                    { encryptedData := ["encrypted", "b", "encrypted"] } := by
  unfold Spec; decide
