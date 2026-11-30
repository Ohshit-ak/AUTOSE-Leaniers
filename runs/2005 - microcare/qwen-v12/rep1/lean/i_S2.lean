import ContractForge
open ContractForge

-- i/S2: Each distributor will have unique code and detailed descriptions such as name, address, locations and type of business etc. such valid information will help us track information related to sales and distributions.
-- compiles: True · rejects_bad_example: None · checked: True

structure Distributor where
  code      : String
  name      : String
  address   : String
  locations : List String
  type      : String
  deriving DecidableEq, Repr

structure Input where
  distributors : List Distributor
  deriving DecidableEq, Repr

structure Output where
  distributors : List Distributor
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.distributors.all (fun d => 
    d.code ≠ "" ∧
    d.name ≠ "" ∧
    d.address ≠ "" ∧
    d.locations.Nodup ∧
    d.type ≠ "")
  post := fun i o => 
    o.distributors.length = i.distributors.length ∧
    ∀ d ∈ i.distributors, 
      o.distributors.contains d

example : Spec.pre { distributors := [{ code := "D1", name := "ABC", address := "123 Main St", locations := ["Office", "Warehouse"], type := "Wholesale" }] } ∧
          Spec.post { distributors := [{ code := "D1", name := "ABC", address := "123 Main St", locations := ["Office", "Warehouse"], type := "Wholesale" }] }
                    { distributors := [{ code := "D1", name := "ABC", address := "123 Main St", locations := ["Office", "Warehouse"], type := "Wholesale" }] } := by
  unfold Spec; decide
