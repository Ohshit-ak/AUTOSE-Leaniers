import ContractForge
open ContractForge

-- 5/system-functionality/R21: The system should support selective encryption of the stored data
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  data : List String
  encryptionKeys : List String
  deriving DecidableEq, Repr

structure Output where
  encryptedData : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data ≠ [] ∧ i.encryptionKeys ≠ []
  post := fun i o => o.encryptedData = i.data.map (fun d => if i.encryptionKeys.contains d then "encrypted" else d)

example : Spec.pre { data := ["data1", "data2"], encryptionKeys := ["key1", "key2"] } ∧
          Spec.post { data := ["data1", "data2"], encryptionKeys := ["key1", "key2"] }
                    { encryptedData := ["encrypted", "data2"] } := by
  unfold Spec; decide
