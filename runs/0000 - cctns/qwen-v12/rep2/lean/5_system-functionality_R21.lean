import ContractForge
open ContractForge

-- 5/system-functionality/R21: The system should support selective encryption of the stored data
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  data : List String
  keys : List String
  deriving DecidableEq, Repr

structure Output where
  encryptedData : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data ≠ [] ∧ i.keys ≠ []
  post := fun i o => o.encryptedData.length = i.data.length ∧
                     (∀ j ∈ o.encryptedData, j ≠ i.data[j] ∧
                      ∃ k ∈ i.keys, k ≠ "" ∧ j = if k ≠ "" then "encrypted" else i.data[j])

example : Spec.pre { data := ["data1", "data2"], keys := ["key1", "key2"] } ∧
          Spec.post { data := ["data1", "data2"], keys := ["key1", "key2"] }
                    { encryptedData := ["encrypted", "data2"] } := by
  unfold Spec; decide
