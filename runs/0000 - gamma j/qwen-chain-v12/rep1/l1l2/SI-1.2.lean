import ContractForge
open ContractForge

-- SI-1.2: Through programmatic interface, WebOrder will transmit information of items ordered by customers to the Inventory management system.

-- L0 spec

structure Item where
  name   : String
  amount : Nat
  deriving DecidableEq, Repr

structure Input where
  items : List Item
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.items.Nodup
  post := fun i o => (o.accepted = true ↔
    ∀ it ∈ i.items, 0 < it.amount) ∧
    (o.accepted = false → o.message = "Order contains zero or negative amounts.")

example : Spec.pre { items := [{ name := "book", amount := 5 }, { name := "pen", amount := 3 }] } ∧
          Spec.post { items := [{ name := "book", amount := 5 }, { name := "pen", amount := 3 }] }
                    { accepted := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  accepted : Bool
  deriving DecidableEq, Repr

def CheckAmountsContract : Contract Input Mid where
  pre  := fun i => i.items.Nodup
  post := fun i m => m.accepted = true ↔
    ∀ it ∈ i.items, 0 < it.amount

def FormatMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (m.accepted = true → o.accepted = true) ∧
                     (m.accepted = false → o.accepted = false ∧ o.message = "Order contains zero or negative amounts.")

theorem po1 : Contract.Compatible CheckAmountsContract FormatMessageContract := by
  discharge_po1 [CheckAmountsContract, FormatMessageContract, Spec]

theorem po2 : Contract.Refines (CheckAmountsContract.seq FormatMessageContract) Spec := by
  discharge_po2 [CheckAmountsContract, FormatMessageContract, Spec]

-- L2 CheckAmountsContract (success=True)

def CheckAmountsContractImpl (x : Input) : Mid :=
  { accepted := decide (∀ it ∈ x.items, 0 < it.amount) }

theorem CheckAmountsContractImpl_ok : CheckAmountsContract.Satisfies CheckAmountsContractImpl := by
  discharge_po3 [CheckAmountsContract, CheckAmountsContractImpl]

-- L2 FormatMessageContract (success=True)

def FormatMessageContractImpl (x : Mid) : Output :=
  { accepted := if x.accepted = true then true else if x.accepted = false then false else false,
    message := if x.accepted = false then "Order contains zero or negative amounts." else "" }

theorem FormatMessageContractImpl_ok : FormatMessageContract.Satisfies FormatMessageContractImpl := by
  discharge_po3 [FormatMessageContract, FormatMessageContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FormatMessageContractImpl ∘ CheckAmountsContractImpl) :=
  Contract.system_sound po1 po2 CheckAmountsContractImpl_ok FormatMessageContractImpl_ok
