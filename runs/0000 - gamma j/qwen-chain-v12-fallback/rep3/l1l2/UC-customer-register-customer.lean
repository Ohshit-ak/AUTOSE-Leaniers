import ContractForge
open ContractForge

-- UC-customer-register-customer: Register Customer: Register a new customer account with the system.

-- L0 spec

structure Customer where
  name   : String
  email  : String
  deriving DecidableEq, Repr

structure Input where
  customer : Customer
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  cookie     : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.customer.name ≠ "" ∧ i.customer.email ≠ ""
  post := fun i o => o.registered = true ∧
                     (o.cookie = "" → o.registered = false) ∧
                     (o.cookie ≠ "" → o.registered = true) ∧
                     o.cookie = "session-cookie-for-" ++ i.customer.name

example : Spec.pre { customer := { name := "John Doe", email := "johndoe@example.com" } } ∧
          Spec.post { customer := { name := "John Doe", email := "johndoe@example.com" } }
                    { registered := true, cookie := "session-cookie-for-John Doe" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  cookie : String
  deriving DecidableEq, Repr

def RegistrationContract : Contract Input Mid where
  pre  := fun i => i.customer.name ≠ "" ∧ i.customer.email ≠ ""
  post := fun i m => m.cookie = "session-cookie-for-" ++ i.customer.name

def FinalizeRegistrationContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.registered = true ∧
                     (o.cookie = "" → o.registered = false) ∧
                     (o.cookie ≠ "" → o.registered = true) ∧
                     o.cookie = m.cookie

theorem po1 : Contract.Compatible RegistrationContract FinalizeRegistrationContract := by
  discharge_po1 [RegistrationContract, FinalizeRegistrationContract, Spec]

theorem po2 : Contract.Refines (RegistrationContract.seq FinalizeRegistrationContract) Spec := by
  discharge_po2 [RegistrationContract, FinalizeRegistrationContract, Spec]

-- L2 RegistrationContract (success=True)

def RegistrationContractImpl (x : Input) : Mid :=
  { cookie := "session-cookie-for-" ++ x.customer.name }

theorem RegistrationContractImpl_ok : RegistrationContract.Satisfies RegistrationContractImpl := by
  discharge_po3 [RegistrationContract, RegistrationContractImpl]

-- L2 FinalizeRegistrationContract (success=False)

def FinalizeRegistrationContractImpl (x : Mid) : Output :=
  { registered := x.cookie ≠ "",
    cookie := x.cookie }
