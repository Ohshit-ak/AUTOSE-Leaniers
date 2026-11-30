import ContractForge
open ContractForge

-- i/S2: Each distributor will have unique code and detailed descriptions such as name, address, locations and type of business etc. such valid information will help us track information related to sales and distributions.

-- L0 spec

structure Distributor where
  code      : String
  name      : String
  address   : String
  locations : List String
  businessType : String
  deriving DecidableEq, Repr

structure Input where
  distributors : List Distributor
  deriving DecidableEq, Repr

structure Output where
  distributors : List Distributor
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.distributors.Nodup ∧
                   i.distributors.all (fun d => d.code ≠ "" ∧
                                               d.name ≠ "" ∧
                                               d.address ≠ "" ∧
                                               d.locations.Nodup ∧
                                               d.businessType ≠ "")
  post := fun i o => o.distributors = i.distributors.filter (fun d => d.code ≠ "" ∧
                                                                      d.name ≠ "" ∧
                                                                      d.address ≠ "" ∧
                                                                      d.locations.Nodup ∧
                                                                      d.businessType ≠ "")

example : Spec.pre { distributors := [{ code := "D1", name := "Distributor A", address := "123 Main St", locations := ["Office 1"], businessType := "Retail" },
                                       { code := "D2", name := "Distributor B", address := "456 Elm St", locations := ["Office 2"], businessType := "Wholesale" }] } ∧
          Spec.post { distributors := [{ code := "D1", name := "Distributor A", address := "123 Main St", locations := ["Office 1"], businessType := "Retail" },
                                        { code := "D2", name := "Distributor B", address := "456 Elm St", locations := ["Office 2"], businessType := "Wholesale" }] }
                    { distributors := [{ code := "D1", name := "Distributor A", address := "123 Main St", locations := ["Office 1"], businessType := "Retail" },
                                       { code := "D2", name := "Distributor B", address := "456 Elm St", locations := ["Office 2"], businessType := "Wholesale" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { distributors := x.distributors.filter (fun d => d.code ≠ "" ∧
                                                                      d.name ≠ "" ∧
                                                                      d.address ≠ "" ∧
                                                                      d.locations.Nodup ∧
                                                                      d.businessType ≠ "") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
