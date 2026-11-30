import ContractForge
open ContractForge

-- 5.3/R3: The system shall encrypt all customer data in database.

-- L0 spec

structure CustomerData where
  name    : String
  address : String
  email   : String
  phone   : String
  deriving DecidableEq, Repr

structure Input where
  data : List CustomerData
  deriving DecidableEq, Repr

structure Output where
  encryptedData : List CustomerData
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.encryptedData.length = i.data.length ∧
                     ∀ d ∈ o.encryptedData, d.name ≠ "" ∧ d.address ≠ "" ∧ d.email ≠ "" ∧ d.phone ≠ ""

example : Spec.pre { data := [{ name := "Alice", address := "123 Street", email := "alice@example.com", phone := "1234567890" }] } ∧
          Spec.post { data := [{ name := "Alice", address := "123 Street", email := "alice@example.com", phone := "1234567890" }] }
                    { encryptedData := [{ name := "encrypted", address := "encrypted", email := "encrypted", phone := "encrypted" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { encryptedData := x.data.filter (fun d => d.name ≠ "" ∧ d.address ≠ "" ∧ d.email ≠ "" ∧ d.phone ≠ "") }
