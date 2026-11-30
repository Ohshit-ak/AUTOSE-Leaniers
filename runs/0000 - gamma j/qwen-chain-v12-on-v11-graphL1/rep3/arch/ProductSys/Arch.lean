import ContractForge
open ContractForge

-- L1 architecture of ProductSys (generated; statements by the harness)

-- locked context sha 6883e7c83ba7; chain: ElapseMicro → Name → Order → Account → Password → Email → Product → Category → CreditCard → Session → Track

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace Domain
-- STATUS: REVIEWED 2026-11-06 (compiles; definitions identical to GammaJ_L0.lean lines 205-245 plus DecidableEq, Repr deriving)
/-!
# GAMMA-J Web Store — shared domain types (L1)

Extracted from `benchmark/gammaj/GammaJ_L0.lean` (hand-written gold): `Product`, `CartLine`,
`Cart`, `Account`, `Order` and the helpers `qtyOf`, `itemCount`, `totalCost`, unchanged
except that every structure derives `DecidableEq, Repr` (so equality of values and lists of
them is decidable). Lean core only. Locked during L1: the harness hashes this file.
-/

/-- A product in the store. Prices are in cents. -/
structure Product where
  id    : String
  price : Nat
  deriving DecidableEq, Repr

/-- One line of a shopping cart. -/
structure CartLine where
  product : Product
  qty     : Nat
  deriving DecidableEq, Repr

/-- A shopping cart. -/
abbrev Cart := List CartLine

/-- Units of the product with id `pid` in the cart. -/
def qtyOf (c : Cart) (pid : String) : Nat :=
  ((c.filter (fun l => l.product.id == pid)).map (·.qty)).sum

/-- Number of items in the cart (sum of quantities). -/
def itemCount (c : Cart) : Nat := (c.map (·.qty)).sum

/-- Total cost of the cart in cents. -/
def totalCost (c : Cart) : Nat := (c.map (fun l => l.qty * l.product.price)).sum

/-- A registered customer account. -/
structure Account where
  email    : String
  password : String
  name     : String
  billing  : String
  shipping : String
  deriving DecidableEq, Repr

/-- A placed order. -/
structure Order where
  lines : Cart
  total : Nat
  deriving DecidableEq, Repr

-- Decidable over `List`: these evaluate with `decide`.
example : itemCount [⟨⟨"AB12345", 500⟩, 2⟩] = 2 := by decide
example : totalCost [⟨⟨"AB12345", 500⟩, 2⟩] = 1000 := by decide
example : qtyOf [⟨⟨"AB12345", 500⟩, 2⟩, ⟨⟨"ZZ00001", 100⟩, 1⟩] "AB12345" = 2 := by decide
example : (⟨"a@b.in", "pass1234", "Ada", "x", "x"⟩ : Account) ∈
    [(⟨"a@b.in", "pass1234", "Ada", "x", "x"⟩ : Account)] := by decide
end Domain

namespace L0_1_4_s2
-- 1.4/S2
structure Input where
  items : Nat
  deriving DecidableEq, Repr

structure Output where
  items : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.items = 100
  post := fun i o => o.items = i.items ∧
                     (o.items = 100 ↔ true)
end L0_1_4_s2

namespace L0_1_4_s3
-- 1.4/S3
structure Code where
  value : Nat
  deriving DecidableEq, Repr

structure Input where
  inventory : List Code
  purchases : List Code
  deriving DecidableEq, Repr

structure Output where
  inventory : List Code
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.purchases.Nodup
  post := fun i o => o.inventory = i.inventory ++ i.purchases
end L0_1_4_s3

namespace L0_1_4_s4
-- 1.4/S4
structure Input where
  items : Nat
  deriving DecidableEq, Repr

structure Output where
  items : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 20000 ≤ i.items
  post := fun i o => o.items = i.items ∧
                     (o.items = i.items ↔ 20000 ≤ i.items)
end L0_1_4_s4

namespace L0_3_1_3_s1
-- 3.1.3/S1
structure CustomerProfile where
  name        : String
  email       : String
  phone       : String
  purchaseHistory : List String
  confirmedOrders : List String
  deriving DecidableEq, Repr

structure Input where
  name        : String
  email       : String
  phone       : String
  purchaseHistory : List String
  confirmedOrders : List String
  deriving DecidableEq, Repr

structure Output where
  profileCreated : Bool
  profile        : CustomerProfile
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ "" ∧ i.email ≠ "" ∧ i.phone ≠ ""
  post := fun i o => (o.profileCreated = true ↔
    o.profile.name = i.name ∧ o.profile.email = i.email ∧ o.profile.phone = i.phone ∧
    o.profile.purchaseHistory = i.purchaseHistory ∧
    o.profile.confirmedOrders = i.confirmedOrders) ∧
    (o.profileCreated = false ↔
      (o.profile.purchaseHistory = [] ∧ o.profile.confirmedOrders = []))
end L0_3_1_3_s1

namespace L0_3_1_3_s2
-- 3.1.3/S2
structure Account where
  username : String
  password : String
  deriving DecidableEq, Repr

structure Input where
  username : String
  password : String
  registered : List Account
  failedAttempts : Nat
  deriving DecidableEq, Repr

structure Output where
  logged : Bool
  failedAttempts : Nat
  message : String
  deriving DecidableEq, Repr

-- A username is valid if it is non-empty and consists only of alphanumeric characters.
def ValidUsername (u : String) : Bool :=
  u ≠ "" ∧ u.toList.all (·.isAlphanum)

-- A password is valid if it is non-empty.
def ValidPassword (p : String) : Bool :=
  p ≠ ""

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ ValidUsername i.username ∧ ValidPassword i.password
  post := fun i o => o.logged = true ↔
    (i.username ≠ "" ∧ ValidUsername i.username ∧ ValidPassword i.password) ∧
    (o.failedAttempts = i.failedAttempts + 1 ↔ o.message = "Failed login attempt.") ∧
    (o.message = "Account registered." ↔ o.failedAttempts = 0) ∧
    (o.message = "Logged in." ↔ o.logged = true) ∧
    (o.message = "Logged out." ↔ o.logged = false) ∧
    (o.logged = true ↔ ∃ a ∈ i.registered, a.username = i.username) ∧
    (o.failedAttempts = i.failedAttempts + 1 ↔ o.message = "Failed login attempt.") ∧
    (o.failedAttempts = i.failedAttempts ↔ o.message = "Logged out.")
end L0_3_1_3_s2

namespace L0_3_1_3_s3
-- 3.1.3/S3
structure CreditCard where
  number : String
  cvv    : Nat
  expiry : String
  deriving DecidableEq, Repr

structure Address where
  street  : String
  city    : String
  state   : String
  zipCode : Nat
  deriving DecidableEq, Repr

structure CustomerProfile where
  name        : String
  email       : String
  creditCards : List CreditCard
  addresses   : List Address
  deriving DecidableEq, Repr

structure Input where
  profiles : List CustomerProfile
  deriving DecidableEq, Repr

structure Output where
  profiles : List CustomerProfile
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.profiles.all (fun p => p.name ≠ "" ∧ p.email ≠ "" ∧ p.creditCards.Nodup ∧ p.addresses.Nodup)
  post := fun i o => o.profiles = i.profiles ∧
                     (∀ p ∈ o.profiles, p.name ≠ "" ∧ p.email ≠ "" ∧ p.creditCards.Nodup ∧ p.addresses.Nodup)
end L0_3_1_3_s3

namespace L0_3_2_3_s1
-- 3.2.3/S1
structure Category where
  id     : Nat
  name   : String
  parent : Option Nat
  deriving DecidableEq, Repr

structure Input where
  categories : List Category
  deriving DecidableEq, Repr

structure Output where
  categories : List Category
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.categories.Nodup
  post := fun i o => o.categories = i.categories ∧
                     o.categories.Nodup
end L0_3_2_3_s1

namespace L0_3_2_3_s2
-- 3.2.3/S2
structure Category where
  id : Nat
  name : String
  parent : Option Nat
  deriving DecidableEq, Repr

structure Product where
  id : Nat
  name : String
  price : Nat
  category : Nat
  details : String
  deriving DecidableEq, Repr

structure Input where
  categories : List Category
  products : List Product
  deriving DecidableEq, Repr

structure Output where
  categories : List Category
  products : List Product
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.categories.Nodup ∧ i.products.Nodup
  post := fun i o => o.categories = i.categories ∧
                     o.products = i.products
end L0_3_2_3_s2

namespace L0_3_3_3_s1
-- 3.3.3/S1
structure Product where
  name : String
  price : Nat
  deriving DecidableEq, Repr

structure Input where
  cart : List Product
  productToAdd : Product
  deriving DecidableEq, Repr

structure Output where
  cart : List Product
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.cart.length = i.cart.length + 1 ∧
                     o.cart.contains i.productToAdd
end L0_3_3_3_s1

namespace L0_3_3_3_s2
-- 3.3.3/S2
structure CartItem where
  name : String
  price : Nat
  quantity : Nat
  deriving DecidableEq, Repr

structure Input where
  items : List CartItem
  deriving DecidableEq, Repr

structure Output where
  itemCount : Nat
  totalCost : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.items.Nodup
  post := fun i o => o.itemCount = (i.items.map (fun x => x.quantity)).sum ∧
                     o.totalCost = (i.items.map (fun x => x.quantity * x.price)).sum
end L0_3_3_3_s2

namespace L0_3_4_3_s1
-- 3.4.3/S1
structure Cart where
  items : List String
  deriving DecidableEq, Repr

structure Customer where
  name : String
  address : String
  deriving DecidableEq, Repr

structure Input where
  cart : Cart
  customer : Customer
  confirming : Bool
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.confirming = true
  post := fun i o => (o.confirmed = true ↔ i.cart.items.Nodup) ∧
                     (o.confirmed = false → o.message = "Order cannot be confirmed: items are not unique")
end L0_3_4_3_s1

namespace L0_3_4_3_s2
-- 3.4.3/S2
structure Order where
  items    : List String
  quantity : Nat
  deriving DecidableEq, Repr

structure Input where
  currentOrder : Order
  revisedOrder : Option Order
  deriving DecidableEq, Repr

structure Output where
  currentOrder : Order
  revisedOrder : Option Order
  confirmed    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.revisedOrder.isSome
  post := fun i o => (o.confirmed = true ↔
    (o.currentOrder = i.currentOrder ∧ o.revisedOrder = i.revisedOrder) ∨
    (o.currentOrder = i.revisedOrder.getD i.currentOrder ∧ o.revisedOrder = none)) ∧
    (o.revisedOrder = i.revisedOrder → o.confirmed = false)
end L0_3_4_3_s2

namespace L0_3_4_3_s3
-- 3.4.3/S3
structure Order where
  id      : Nat
  items   : List String
  total   : Nat
  deriving DecidableEq, Repr

structure Input where
  orderDetails : Order
  deriving DecidableEq, Repr

structure Output where
  sentEmail : Bool
  order     : Order
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.orderDetails.id ≠ 0
  post := fun i o => o.sentEmail = true ∧
                     o.order.id = i.orderDetails.id ∧
                     o.order.items = i.orderDetails.items ∧
                     o.order.total = i.orderDetails.total
end L0_3_4_3_s3

namespace L0_5_1_r1
-- 5.1/R1
structure Input where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.elapsedMicros < 60000000 ∧
                     (o.elapsedMicros = 0 → i.elapsedMicros = 0)
end L0_5_1_r1

namespace L0_5_1_r4
-- 5.1/R4
structure Input where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.elapsedMicros < 2000
  post := fun i o => o.elapsedMicros = i.elapsedMicros + 0 ∧
                     o.elapsedMicros < 2000
end L0_5_1_r4

namespace L0_5_1_r5
-- 5.1/R5
structure Input where
  product : String
  results : List String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  results : List String
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.product ≠ ""
  post := fun i o => o.results.length ≤ 100 ∧
                     o.elapsedMicros < 1000000 ∧
                     (o.results = [] ↔ i.results = []) ∧
                     (o.elapsedMicros = 0 ↔ i.elapsedMicros = 0)
end L0_5_1_r5

namespace L0_5_1_r6
-- 5.1/R6
structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros < 1000000
end L0_5_1_r6

namespace L0_5_1_r7
-- 5.1/R7
structure Input where
  cardNumber : String
  deriving DecidableEq, Repr

structure Output where
  valid     : Bool
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (i.cardNumber = "1234567890123456") ∧
    o.elapsedMicros < 2000000
end L0_5_1_r7

namespace L0_5_1_r8
-- 5.1/R8
structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros < 2000000
end L0_5_1_r8

namespace L0_5_3_r1
-- 5.3/R1
structure CreditCard where
  number : String
  name   : String
  month  : Nat
  year   : Nat
  cvv    : Nat
  deriving DecidableEq, Repr

structure Input where
  cards : List CreditCard
  deriving DecidableEq, Repr

structure Output where
  valid : List CreditCard
  fraudulent : List CreditCard
  deriving DecidableEq, Repr

-- Define the fraudList as a helper
def fraudList : List (String × Nat × Nat × Nat) := 
  [("1234567890123456", 1, 2023, 123), ("9876543210987654", 2, 2024, 456)]

def Spec : Contract Input Output where
  pre  := fun i => i.cards.length > 0
  post := fun i o => o.valid.length + o.fraudulent.length = i.cards.length ∧
                     (∀ c ∈ o.valid, ¬(c ∈ o.fraudulent)) ∧
                     (∀ c ∈ o.fraudulent, (c.number, c.month, c.year, c.cvv) ∈ fraudList) ∧
                     (∀ c ∈ i.cards, c ∈ o.valid ↔ ¬(c.number, c.month, c.year, c.cvv) ∈ fraudList)
end L0_5_3_r1

namespace L0_5_3_r3
-- 5.3/R3
structure Input where
  customerData : List String
  deriving DecidableEq, Repr

structure Output where
  encryptedData : List String
  deriving DecidableEq, Repr

-- Define the encryption function
def encrypt (s : String) : String := "encrypted_" ++ s

def Spec : Contract Input Output where
  pre  := fun i => i.customerData.Nodup
  post := fun i o => o.encryptedData.Nodup ∧
                     ∀ s ∈ i.customerData, s ≠ "" ∧
                     o.encryptedData.contains (encrypt s) ∧
                     (encrypt s).length = s.length
end L0_5_3_r3

namespace L0_5_3_r4
-- 5.3/R4
structure Input where
  ip : String
  failedAttempts : Nat
  deriving DecidableEq, Repr

structure Output where
  ip : String
  blocked : Bool
  failedAttempts : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.failedAttempts < 10
  post := fun i o => (o.blocked = true ↔ i.failedAttempts + 1 ≥ 10) ∧
                     o.failedAttempts = i.failedAttempts + 1
end L0_5_3_r4

namespace L0_5_3_r5
-- 5.3/R5
structure Account where
  username : String
  password : String
  failedAttempts : Nat
  deriving DecidableEq, Repr

structure Input where
  accounts : List Account
  username : String
  password : String
  deriving DecidableEq, Repr

structure Output where
  accounts : List Account
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ ""
  post := fun i o =>
    (o.accepted = true ↔
      ∃ a ∈ i.accounts, a.username = i.username ∧
      (a.failedAttempts < 3 ∧ a.password = i.password)) ∧
    (o.accepted = false →
      ∃ a ∈ i.accounts, a.username = i.username ∧
      (a.failedAttempts = 3 ∨ a.failedAttempts > 3 ∧ a.password ≠ i.password)) ∧
    ∀ a ∈ o.accounts, a.failedAttempts = a.failedAttempts + (if o.accepted then 0 else 1)
end L0_5_3_r5

namespace L0_5_5_r1
-- 5.5/R1
structure Item where
  name   : String
  source : String
  rating : Nat
  deriving DecidableEq, Repr

structure Input where
  query          : String
  items          : List Item
  includeArchive : Bool
  deriving DecidableEq, Repr

structure Output where
  results : List Item
  message : String
  deriving DecidableEq, Repr

-- an item may be returned: it matches the query, its source is switched on,
-- and it is not filtered out (rating 0 is never shown)
def Wanted (i : Input) (it : Item) : Bool :=
  it.name == i.query && (i.includeArchive || it.source != "archive") && 0 < it.rating

-- IMPL: Dijkstra's shortest path algorithm is used to find the optimal search results
def Spec : Contract Input Output where
  pre  := fun i => i.query ≠ ""
  post := fun i o =>
    (∀ it ∈ o.results, it ∈ i.items ∧ Wanted i it = true) ∧
    (o.results.length < 100 → ∀ it ∈ i.items, Wanted i it = true → it ∈ o.results) ∧
    o.results.length ≤ 100 ∧
    List.Pairwise (fun a b => a.rating ≥ b.rating) o.results ∧
    (o.message = "No results were found." ↔ o.results = [])
end L0_5_5_r1

namespace L0_5_5_r2
-- 5.5/R2
structure CreditCard where
  number : String
  expMonth : Nat
  expYear : Nat
  cvv : Nat
  deriving DecidableEq, Repr

structure Input where
  creditCard : Option CreditCard
  failedAttempts : Nat
  validationPassed : Bool
  deriving DecidableEq, Repr

structure Output where
  creditCard : Option CreditCard
  failedAttempts : Nat
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.creditCard ≠ none
  post := fun i o => (o.accepted = true ↔ i.validationPassed) ∧
                     o.creditCard = i.creditCard ∧
                     o.failedAttempts = i.failedAttempts + 1
end L0_5_5_r2

namespace L0_5_5_r5
-- 5.5/R5
structure Input where
  email : String
  deriving DecidableEq, Repr

structure Output where
  exists_ : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.email ≠ ""
  post := fun i o => o.exists_ = true ↔ i.email.toList.all Char.isLower = true ∧
                     i.email.contains '@' ∧
                     i.email.contains '.' ∧
                     i.email.length ≥ 6
end L0_5_5_r5

namespace L0_ci_1
-- CI-1
structure Input where
  customerEmail : String
  deliveryAddress : String
  items : List String
  trackingNumber : String
  deriving DecidableEq, Repr

structure Output where
  emailSent : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.customerEmail ≠ "" ∧ i.deliveryAddress ≠ "" ∧ i.items.Nodup ∧ i.trackingNumber ≠ ""
  post := fun i o => o.emailSent = true ∧
                     o.message = "Your order has been confirmed. Your items will be delivered to " ++ i.deliveryAddress ++ " with tracking number " ++ i.trackingNumber
end L0_ci_1

namespace L0_ci_2
-- CI-2
structure Input where
  queryFrom : String
  queryType : String
  deriving DecidableEq, Repr

structure Output where
  emailSent : Bool
  emailTo   : String
  emailBody : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.queryType = "technical"
  post := fun i o => o.emailSent = true ∧
                     o.emailTo = "admin@example.com" ∧
                     o.emailBody = "Query from: " ++ i.queryFrom ++ " Type: " ++ i.queryType
end L0_ci_2

namespace L0_dd_credit_card_no
-- DD-credit-card-no
structure Input where
  raw : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    i.raw.length = 16 ∧
    i.raw.toList.all (·.isDigit) = true
end L0_dd_credit_card_no

namespace L0_dd_e_mail_id
-- DD-e-mail-id
structure Input where
  raw : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    i.raw.length = 50 ∧
    i.raw.toList.all Char.isAlphanum = true
end L0_dd_e_mail_id

namespace L0_dd_item_id
-- DD-item-id
structure Input where
  raw : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (i.raw.length = 7) ∧
    i.raw.toList.all Char.isAlphanum = true
end L0_dd_item_id

namespace L0_dd_item_name
-- DD-item-name
structure Input where
  raw : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (1 ≤ i.raw.length ∧ i.raw.length ≤ 50 ∧
     i.raw.toList.all (·.isAlpha) = true)
end L0_dd_item_name

namespace L0_dd_name
-- DD-name
structure Input where
  raw : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (1 ≤ i.raw.length ∧ i.raw.length ≤ 100 ∧
     i.raw.toList.all (·.isAlpha) = true)
end L0_dd_name

namespace L0_dd_order_no
-- DD-order-no
structure Input where
  raw : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (i.raw.length = 9 ∧
     i.raw.toList.all Char.isAlphanum = true)
end L0_dd_order_no

namespace L0_dd_password
-- DD-password
structure Input where
  raw : String
  min_length : Nat := 4
  max_length : Nat := 10
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.raw.length ≥ i.min_length ∧ i.raw.length ≤ i.max_length
  post := fun i o => (o.valid = true ↔
    i.raw.length ≥ i.min_length ∧ i.raw.length ≤ i.max_length ∧
    i.raw.toList.all (·.isAlphanum) = true) ∧
    (o.valid = false ↔
    i.raw.length < i.min_length)
end L0_dd_password

namespace L0_dd_price
-- DD-price
structure Input where
  value : Nat
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔ i.value ≤ 9999
end L0_dd_price

namespace L0_dd_quantity
-- DD-quantity
structure Input where
  value : Nat
  max_ref : Nat
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔ 1 ≤ i.value ∧ i.value ≤ i.max_ref
end L0_dd_quantity

namespace L0_dd_text_description
-- DD-text-description
structure Input where
  raw : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (1 ≤ i.raw.length ∧ i.raw.length ≤ 100 ∧
     i.raw.toList.all (·.isAlpha) = true)
end L0_dd_text_description

namespace L0_dd_total
-- DD-total
structure Input where
  value : Nat
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔ i.value ≤ 9999
end L0_dd_total

namespace L0_dd_tracking_no
-- DD-tracking-no
structure Input where
  raw : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    i.raw.length = 20 ∧
    i.raw.toList.all Char.isAlphanum = true
end L0_dd_tracking_no

namespace L0_dd_user_id
-- DD-user-id
structure Input where
  raw : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (4 ≤ i.raw.length ∧ i.raw.length ≤ 10) ∧
    i.raw.toList.all Char.isAlphanum = true
end L0_dd_user_id

namespace L0_si_1_2
-- SI-1.2
structure Input where
  itemsOrdered : List String
  deriving DecidableEq, Repr

structure Output where
  itemsReceived : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.itemsOrdered.Nodup
  post := fun i o => o.itemsReceived = i.itemsOrdered ∧
                     (o.itemsReceived.length = i.itemsOrdered.length)
end L0_si_1_2

namespace L0_uc_administrator_add_user
-- UC-administrator-add-user
structure Account where
  username : String
  password : String
  role     : String
  privileges : String
  deriving DecidableEq, Repr

structure Input where
  username : String
  password : String
  role     : String
  privileges : String
  deriving DecidableEq, Repr

structure Output where
  username : String
  password : String
  role     : String
  privileges : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧
                 (i.role = "customer" ∨ i.role = "sales person" ∨ i.role = "administrator") ∧
                 (i.privileges = "read" ∨ i.role = "customer")
  post := fun i o => o.username = i.username ∧ o.password = i.password ∧
                     (o.role = i.role ∧ o.privileges = "read" ∨
                      o.role = "customer" ∧ o.privileges = i.privileges)
end L0_uc_administrator_add_user

namespace L0_uc_administrator_change_user_properties
-- UC-administrator-change-user-properties
structure User where
  username : String
  password : String
  privileges : Nat
  deriving DecidableEq, Repr

structure Input where
  username : String
  newPassword : String
  newPrivileges : Nat
  deriving DecidableEq, Repr

structure Output where
  username : String
  password : String
  privileges : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ ""
  post := fun i o => o.username = i.username ∧
                     o.password = i.newPassword ∧
                     o.privileges = i.newPrivileges
end L0_uc_administrator_change_user_properties

namespace L0_uc_administrator_install_plug_ins
-- UC-administrator-install-plug-ins
structure PlugIn where
  name : String
  version : String
  deriving DecidableEq, Repr

structure Input where
  installedPlugIns : List PlugIn
  newPlugIn : PlugIn
  deriving DecidableEq, Repr

structure Output where
  installedPlugIns : List PlugIn
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.newPlugIn.name ≠ "" ∧ i.newPlugIn.version ≠ "" ∧
                  (i.installedPlugIns ++ [i.newPlugIn]).Nodup
  post := fun i o => o.installedPlugIns = i.installedPlugIns ++ [i.newPlugIn] ∧
                     o.installedPlugIns.Nodup
end L0_uc_administrator_install_plug_ins

namespace L0_uc_administrator_login_administrator
-- UC-administrator-login-administrator
structure Account where
  username : String
  password : String
  email    : String
  role     : String
  deriving DecidableEq, Repr

structure Input where
  accounts : List Account
  username : String
  password : String
  deriving DecidableEq, Repr

structure Output where
  loggedIn : Bool
  cookie   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => ∃ a ∈ i.accounts, a.role = "Administrator" ∧ a.username = i.username ∧ a.password = i.password
  post := fun i o => o.loggedIn = true ∧
                     (o.cookie ≠ "" ↔ i.accounts.any (fun a => a.username = i.username ∧ a.password = i.password))
end L0_uc_administrator_login_administrator

namespace L0_uc_administrator_logout_administrator
-- UC-administrator-logout-administrator
structure Session where
  user     : String
  logged_in: Bool
  deriving DecidableEq, Repr

structure Input where
  session : Session
  deriving DecidableEq, Repr

structure Output where
  session : Session
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.session.logged_in
  post := fun i o => o.session.logged_in = false ∧
                     o.session.user = i.session.user
end L0_uc_administrator_logout_administrator

namespace L0_uc_administrator_manage_plug_in_options
-- UC-administrator-manage-plug-in-options
structure PlugInOption where
  name   : String
  value  : String
  enabled : Bool
  deriving DecidableEq, Repr

structure Input where
  plugInName : String
  options    : List PlugInOption
  newOptions : List PlugInOption
  deriving DecidableEq, Repr

structure Output where
  plugInName : String
  options    : List PlugInOption
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.plugInName ≠ "" ∧ i.options.Nodup ∧ i.newOptions.Nodup
  post := fun i o =>
    (o.plugInName = i.plugInName) ∧
    (o.options.length = i.options.length) ∧
    (∀ opt ∈ o.options, ∃ newOpt ∈ i.newOptions, newOpt.name = opt.name ∧ newOpt.value = opt.value ∧ newOpt.enabled = opt.enabled)
end L0_uc_administrator_manage_plug_in_options

namespace L0_uc_customer_add_item_to_cart
-- UC-customer-add-item-to-cart
structure Input where
  signedIn : Bool
  items    : List String
  cookie   : String
  deriving DecidableEq, Repr

structure Output where
  signedIn : Bool
  items    : List String
  cookie   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.signedIn = true
  post := fun i o => (o.signedIn = i.signedIn ∧ o.items = i.items) ∧
                     (o.cookie ≠ "" ↔ i.items.Nodup)
end L0_uc_customer_add_item_to_cart

namespace L0_uc_customer_edit_customer_details
-- UC-customer-edit-customer-details
structure Account where
  username : String
  email    : String
  phone    : String
  deriving DecidableEq, Repr

structure Input where
  signedIn : Bool
  changes  : Account
  deriving DecidableEq, Repr

structure Output where
  signedIn : Bool
  changes  : Account
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.signedIn = true
  post := fun i o => o.signedIn = i.signedIn ∧
                     (o.changes.username = i.changes.username ↔ i.changes.username ≠ "") ∧
                     (o.changes.email = i.changes.email ↔ i.changes.email ≠ "") ∧
                     (o.changes.phone = i.changes.phone ↔ i.changes.phone ≠ "")
end L0_uc_customer_edit_customer_details

namespace L0_uc_customer_login_customer
-- UC-customer-login-customer
structure Input where
  username : String
  password : String
  email    : String
  deriving DecidableEq, Repr

structure Output where
  loggedIn : Bool
  cookie   : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧ i.email ≠ ""
  post := fun i o => (o.loggedIn = true ↔
    i.username = "registeredUsername" ∧ i.password = "registeredPassword" ∧
    i.email = "registeredEmail") ∧
    (o.loggedIn = false →
      (o.cookie = some "cookieValue" ↔ i.username = "incorrectUsername" ∧
       i.password = "incorrectPassword" ∧ i.email = "registeredEmail"))
end L0_uc_customer_login_customer

namespace L0_uc_customer_logout_customer
-- UC-customer-logout-customer
structure Input where
  signedIn : Bool
  deriving DecidableEq, Repr

structure Output where
  signedIn : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.signedIn = true
  post := fun i o => o.signedIn = false
end L0_uc_customer_logout_customer

namespace L0_uc_customer_register_customer
-- UC-customer-register-customer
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
                     (o.cookie ≠ "" ↔ i.customer.email ≠ "")
end L0_uc_customer_register_customer

namespace L0_uc_sales_person_login_sales_person
-- UC-sales-person-login-sales-person
structure Input where
  username : String
  password : String
  email    : String
  cookie   : Option String
  deriving DecidableEq, Repr

structure Output where
  loggedIn : Bool
  cookie   : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.username ≠ "" ∧ i.password ≠ "" ∧ i.email ≠ ""
  post := fun i o => (o.loggedIn = true ↔
    (o.cookie.isSome → o.cookie.getD "" ≠ "") ∧
    (o.cookie.isNone → i.email.toList.any (· = ' '))) ∧
    (o.loggedIn = false → o.cookie = i.cookie ∧
    (i.cookie.isNone → o.loggedIn = false ∧
    o.cookie = i.cookie ∧
    i.email.toList.any (· = ' ') = true ∧
    i.password.toList.all Char.isAlphanum = true))
end L0_uc_sales_person_login_sales_person

namespace L0_uc_sales_person_logout_sales_person
-- UC-sales-person-logout-sales-person
structure Session where
  username : String
  deriving DecidableEq, Repr

structure Input where
  username : String
  logged_in : Bool
  deriving DecidableEq, Repr

structure Output where
  username : String
  logged_in : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.logged_in = true
  post := fun i o => o.username = i.username ∧ o.logged_in = false
end L0_uc_sales_person_logout_sales_person

namespace L0_uc_sales_person_remove_product
-- UC-sales-person-remove-product
structure Product where
  name   : String
  price  : Nat
  deriving DecidableEq, Repr

structure Input where
  products : List Product
  name     : String
  price    : Nat
  deriving DecidableEq, Repr

structure Output where
  products : List Product
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.products.Nodup
  post := fun i o => o.products.length = i.products.length - 1 ∧
                     ∃ p ∈ i.products, p.name = i.name ∧ p.price = i.price ∧
                     ∀ p ∈ o.products, p.name ≠ i.name ∨ p.price ≠ i.price
end L0_uc_sales_person_remove_product

namespace L0_uc_sales_person_update_product_attributes
-- UC-sales-person-update-product-attributes
structure Product where
  name   : String
  price  : Nat
  stock  : Nat
  rating : Nat
  deriving DecidableEq, Repr

structure Input where
  name   : String
  price  : Nat
  stock  : Nat
  rating : Nat
  deriving DecidableEq, Repr

structure Output where
  name   : String
  price  : Nat
  stock  : Nat
  rating : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ "" ∧ 0 < i.price ∧ 0 < i.stock ∧ 0 < i.rating
  post := fun i o => o.name = i.name ∧
                     o.price = i.price ∧
                     o.stock = i.stock ∧
                     o.rating = i.rating ∧
                     (0 < o.stock ∧ 0 < o.rating)
end L0_uc_sales_person_update_product_attributes

/-- Messages of ProductSys: a request to and a response from each operation. -/
inductive ProductSysMsg where
  | req_1_4_s2 (i : L0_1_4_s2.Input)
  | res_1_4_s2 (o : L0_1_4_s2.Output)
  | req_1_4_s3 (i : L0_1_4_s3.Input)
  | res_1_4_s3 (o : L0_1_4_s3.Output)
  | req_1_4_s4 (i : L0_1_4_s4.Input)
  | res_1_4_s4 (o : L0_1_4_s4.Output)
  | req_3_1_3_s1 (i : L0_3_1_3_s1.Input)
  | res_3_1_3_s1 (o : L0_3_1_3_s1.Output)
  | req_3_1_3_s2 (i : L0_3_1_3_s2.Input)
  | res_3_1_3_s2 (o : L0_3_1_3_s2.Output)
  | req_3_1_3_s3 (i : L0_3_1_3_s3.Input)
  | res_3_1_3_s3 (o : L0_3_1_3_s3.Output)
  | req_3_2_3_s1 (i : L0_3_2_3_s1.Input)
  | res_3_2_3_s1 (o : L0_3_2_3_s1.Output)
  | req_3_2_3_s2 (i : L0_3_2_3_s2.Input)
  | res_3_2_3_s2 (o : L0_3_2_3_s2.Output)
  | req_3_3_3_s1 (i : L0_3_3_3_s1.Input)
  | res_3_3_3_s1 (o : L0_3_3_3_s1.Output)
  | req_3_3_3_s2 (i : L0_3_3_3_s2.Input)
  | res_3_3_3_s2 (o : L0_3_3_3_s2.Output)
  | req_3_4_3_s1 (i : L0_3_4_3_s1.Input)
  | res_3_4_3_s1 (o : L0_3_4_3_s1.Output)
  | req_3_4_3_s2 (i : L0_3_4_3_s2.Input)
  | res_3_4_3_s2 (o : L0_3_4_3_s2.Output)
  | req_3_4_3_s3 (i : L0_3_4_3_s3.Input)
  | res_3_4_3_s3 (o : L0_3_4_3_s3.Output)
  | req_5_1_r1 (i : L0_5_1_r1.Input)
  | res_5_1_r1 (o : L0_5_1_r1.Output)
  | req_5_1_r4 (i : L0_5_1_r4.Input)
  | res_5_1_r4 (o : L0_5_1_r4.Output)
  | req_5_1_r5 (i : L0_5_1_r5.Input)
  | res_5_1_r5 (o : L0_5_1_r5.Output)
  | req_5_1_r6 (i : L0_5_1_r6.Input)
  | res_5_1_r6 (o : L0_5_1_r6.Output)
  | req_5_1_r7 (i : L0_5_1_r7.Input)
  | res_5_1_r7 (o : L0_5_1_r7.Output)
  | req_5_1_r8 (i : L0_5_1_r8.Input)
  | res_5_1_r8 (o : L0_5_1_r8.Output)
  | req_5_3_r1 (i : L0_5_3_r1.Input)
  | res_5_3_r1 (o : L0_5_3_r1.Output)
  | req_5_3_r3 (i : L0_5_3_r3.Input)
  | res_5_3_r3 (o : L0_5_3_r3.Output)
  | req_5_3_r4 (i : L0_5_3_r4.Input)
  | res_5_3_r4 (o : L0_5_3_r4.Output)
  | req_5_3_r5 (i : L0_5_3_r5.Input)
  | res_5_3_r5 (o : L0_5_3_r5.Output)
  | req_5_5_r1 (i : L0_5_5_r1.Input)
  | res_5_5_r1 (o : L0_5_5_r1.Output)
  | req_5_5_r2 (i : L0_5_5_r2.Input)
  | res_5_5_r2 (o : L0_5_5_r2.Output)
  | req_5_5_r5 (i : L0_5_5_r5.Input)
  | res_5_5_r5 (o : L0_5_5_r5.Output)
  | req_ci_1 (i : L0_ci_1.Input)
  | res_ci_1 (o : L0_ci_1.Output)
  | req_ci_2 (i : L0_ci_2.Input)
  | res_ci_2 (o : L0_ci_2.Output)
  | req_dd_credit_card_no (i : L0_dd_credit_card_no.Input)
  | res_dd_credit_card_no (o : L0_dd_credit_card_no.Output)
  | req_dd_e_mail_id (i : L0_dd_e_mail_id.Input)
  | res_dd_e_mail_id (o : L0_dd_e_mail_id.Output)
  | req_dd_item_id (i : L0_dd_item_id.Input)
  | res_dd_item_id (o : L0_dd_item_id.Output)
  | req_dd_item_name (i : L0_dd_item_name.Input)
  | res_dd_item_name (o : L0_dd_item_name.Output)
  | req_dd_name (i : L0_dd_name.Input)
  | res_dd_name (o : L0_dd_name.Output)
  | req_dd_order_no (i : L0_dd_order_no.Input)
  | res_dd_order_no (o : L0_dd_order_no.Output)
  | req_dd_password (i : L0_dd_password.Input)
  | res_dd_password (o : L0_dd_password.Output)
  | req_dd_price (i : L0_dd_price.Input)
  | res_dd_price (o : L0_dd_price.Output)
  | req_dd_quantity (i : L0_dd_quantity.Input)
  | res_dd_quantity (o : L0_dd_quantity.Output)
  | req_dd_text_description (i : L0_dd_text_description.Input)
  | res_dd_text_description (o : L0_dd_text_description.Output)
  | req_dd_total (i : L0_dd_total.Input)
  | res_dd_total (o : L0_dd_total.Output)
  | req_dd_tracking_no (i : L0_dd_tracking_no.Input)
  | res_dd_tracking_no (o : L0_dd_tracking_no.Output)
  | req_dd_user_id (i : L0_dd_user_id.Input)
  | res_dd_user_id (o : L0_dd_user_id.Output)
  | req_si_1_2 (i : L0_si_1_2.Input)
  | res_si_1_2 (o : L0_si_1_2.Output)
  | req_uc_administrator_add_user (i : L0_uc_administrator_add_user.Input)
  | res_uc_administrator_add_user (o : L0_uc_administrator_add_user.Output)
  | req_uc_administrator_change_user_properties (i : L0_uc_administrator_change_user_properties.Input)
  | res_uc_administrator_change_user_properties (o : L0_uc_administrator_change_user_properties.Output)
  | req_uc_administrator_install_plug_ins (i : L0_uc_administrator_install_plug_ins.Input)
  | res_uc_administrator_install_plug_ins (o : L0_uc_administrator_install_plug_ins.Output)
  | req_uc_administrator_login_administrator (i : L0_uc_administrator_login_administrator.Input)
  | res_uc_administrator_login_administrator (o : L0_uc_administrator_login_administrator.Output)
  | req_uc_administrator_logout_administrator (i : L0_uc_administrator_logout_administrator.Input)
  | res_uc_administrator_logout_administrator (o : L0_uc_administrator_logout_administrator.Output)
  | req_uc_administrator_manage_plug_in_options (i : L0_uc_administrator_manage_plug_in_options.Input)
  | res_uc_administrator_manage_plug_in_options (o : L0_uc_administrator_manage_plug_in_options.Output)
  | req_uc_customer_add_item_to_cart (i : L0_uc_customer_add_item_to_cart.Input)
  | res_uc_customer_add_item_to_cart (o : L0_uc_customer_add_item_to_cart.Output)
  | req_uc_customer_edit_customer_details (i : L0_uc_customer_edit_customer_details.Input)
  | res_uc_customer_edit_customer_details (o : L0_uc_customer_edit_customer_details.Output)
  | req_uc_customer_login_customer (i : L0_uc_customer_login_customer.Input)
  | res_uc_customer_login_customer (o : L0_uc_customer_login_customer.Output)
  | req_uc_customer_logout_customer (i : L0_uc_customer_logout_customer.Input)
  | res_uc_customer_logout_customer (o : L0_uc_customer_logout_customer.Output)
  | req_uc_customer_register_customer (i : L0_uc_customer_register_customer.Input)
  | res_uc_customer_register_customer (o : L0_uc_customer_register_customer.Output)
  | req_uc_sales_person_login_sales_person (i : L0_uc_sales_person_login_sales_person.Input)
  | res_uc_sales_person_login_sales_person (o : L0_uc_sales_person_login_sales_person.Output)
  | req_uc_sales_person_logout_sales_person (i : L0_uc_sales_person_logout_sales_person.Input)
  | res_uc_sales_person_logout_sales_person (o : L0_uc_sales_person_logout_sales_person.Output)
  | req_uc_sales_person_remove_product (i : L0_uc_sales_person_remove_product.Input)
  | res_uc_sales_person_remove_product (o : L0_uc_sales_person_remove_product.Output)
  | req_uc_sales_person_update_product_attributes (i : L0_uc_sales_person_update_product_attributes.Input)
  | res_uc_sales_person_update_product_attributes (o : L0_uc_sales_person_update_product_attributes.Output)

/-- The system spec of ProductSys: every L0 spec of the group, one case per operation. -/
def ProductSysSystemSpec : Contract ProductSysMsg ProductSysMsg where
  pre := fun m => match m with
    | .req_1_4_s2 i => L0_1_4_s2.Spec.pre i
    | .req_1_4_s3 i => L0_1_4_s3.Spec.pre i
    | .req_1_4_s4 i => L0_1_4_s4.Spec.pre i
    | .req_3_1_3_s1 i => L0_3_1_3_s1.Spec.pre i
    | .req_3_1_3_s2 i => L0_3_1_3_s2.Spec.pre i
    | .req_3_1_3_s3 i => L0_3_1_3_s3.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_3_s2 i => L0_3_2_3_s2.Spec.pre i
    | .req_3_3_3_s1 i => L0_3_3_3_s1.Spec.pre i
    | .req_3_3_3_s2 i => L0_3_3_3_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_3_s2 i => L0_3_4_3_s2.Spec.pre i
    | .req_3_4_3_s3 i => L0_3_4_3_s3.Spec.pre i
    | .req_5_1_r1 i => L0_5_1_r1.Spec.pre i
    | .req_5_1_r4 i => L0_5_1_r4.Spec.pre i
    | .req_5_1_r5 i => L0_5_1_r5.Spec.pre i
    | .req_5_1_r6 i => L0_5_1_r6.Spec.pre i
    | .req_5_1_r7 i => L0_5_1_r7.Spec.pre i
    | .req_5_1_r8 i => L0_5_1_r8.Spec.pre i
    | .req_5_3_r1 i => L0_5_3_r1.Spec.pre i
    | .req_5_3_r3 i => L0_5_3_r3.Spec.pre i
    | .req_5_3_r4 i => L0_5_3_r4.Spec.pre i
    | .req_5_3_r5 i => L0_5_3_r5.Spec.pre i
    | .req_5_5_r1 i => L0_5_5_r1.Spec.pre i
    | .req_5_5_r2 i => L0_5_5_r2.Spec.pre i
    | .req_5_5_r5 i => L0_5_5_r5.Spec.pre i
    | .req_ci_1 i => L0_ci_1.Spec.pre i
    | .req_ci_2 i => L0_ci_2.Spec.pre i
    | .req_dd_credit_card_no i => L0_dd_credit_card_no.Spec.pre i
    | .req_dd_e_mail_id i => L0_dd_e_mail_id.Spec.pre i
    | .req_dd_item_id i => L0_dd_item_id.Spec.pre i
    | .req_dd_item_name i => L0_dd_item_name.Spec.pre i
    | .req_dd_name i => L0_dd_name.Spec.pre i
    | .req_dd_order_no i => L0_dd_order_no.Spec.pre i
    | .req_dd_password i => L0_dd_password.Spec.pre i
    | .req_dd_price i => L0_dd_price.Spec.pre i
    | .req_dd_quantity i => L0_dd_quantity.Spec.pre i
    | .req_dd_text_description i => L0_dd_text_description.Spec.pre i
    | .req_dd_total i => L0_dd_total.Spec.pre i
    | .req_dd_tracking_no i => L0_dd_tracking_no.Spec.pre i
    | .req_dd_user_id i => L0_dd_user_id.Spec.pre i
    | .req_si_1_2 i => L0_si_1_2.Spec.pre i
    | .req_uc_administrator_add_user i => L0_uc_administrator_add_user.Spec.pre i
    | .req_uc_administrator_change_user_properties i => L0_uc_administrator_change_user_properties.Spec.pre i
    | .req_uc_administrator_install_plug_ins i => L0_uc_administrator_install_plug_ins.Spec.pre i
    | .req_uc_administrator_login_administrator i => L0_uc_administrator_login_administrator.Spec.pre i
    | .req_uc_administrator_logout_administrator i => L0_uc_administrator_logout_administrator.Spec.pre i
    | .req_uc_administrator_manage_plug_in_options i => L0_uc_administrator_manage_plug_in_options.Spec.pre i
    | .req_uc_customer_add_item_to_cart i => L0_uc_customer_add_item_to_cart.Spec.pre i
    | .req_uc_customer_edit_customer_details i => L0_uc_customer_edit_customer_details.Spec.pre i
    | .req_uc_customer_login_customer i => L0_uc_customer_login_customer.Spec.pre i
    | .req_uc_customer_logout_customer i => L0_uc_customer_logout_customer.Spec.pre i
    | .req_uc_customer_register_customer i => L0_uc_customer_register_customer.Spec.pre i
    | .req_uc_sales_person_login_sales_person i => L0_uc_sales_person_login_sales_person.Spec.pre i
    | .req_uc_sales_person_logout_sales_person i => L0_uc_sales_person_logout_sales_person.Spec.pre i
    | .req_uc_sales_person_remove_product i => L0_uc_sales_person_remove_product.Spec.pre i
    | .req_uc_sales_person_update_product_attributes i => L0_uc_sales_person_update_product_attributes.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_1_4_s2 i => ∃ o, m' = .res_1_4_s2 o ∧ L0_1_4_s2.Spec.post i o
    | .req_1_4_s3 i => ∃ o, m' = .res_1_4_s3 o ∧ L0_1_4_s3.Spec.post i o
    | .req_1_4_s4 i => ∃ o, m' = .res_1_4_s4 o ∧ L0_1_4_s4.Spec.post i o
    | .req_3_1_3_s1 i => ∃ o, m' = .res_3_1_3_s1 o ∧ L0_3_1_3_s1.Spec.post i o
    | .req_3_1_3_s2 i => ∃ o, m' = .res_3_1_3_s2 o ∧ L0_3_1_3_s2.Spec.post i o
    | .req_3_1_3_s3 i => ∃ o, m' = .res_3_1_3_s3 o ∧ L0_3_1_3_s3.Spec.post i o
    | .req_3_2_3_s1 i => ∃ o, m' = .res_3_2_3_s1 o ∧ L0_3_2_3_s1.Spec.post i o
    | .req_3_2_3_s2 i => ∃ o, m' = .res_3_2_3_s2 o ∧ L0_3_2_3_s2.Spec.post i o
    | .req_3_3_3_s1 i => ∃ o, m' = .res_3_3_3_s1 o ∧ L0_3_3_3_s1.Spec.post i o
    | .req_3_3_3_s2 i => ∃ o, m' = .res_3_3_3_s2 o ∧ L0_3_3_3_s2.Spec.post i o
    | .req_3_4_3_s1 i => ∃ o, m' = .res_3_4_3_s1 o ∧ L0_3_4_3_s1.Spec.post i o
    | .req_3_4_3_s2 i => ∃ o, m' = .res_3_4_3_s2 o ∧ L0_3_4_3_s2.Spec.post i o
    | .req_3_4_3_s3 i => ∃ o, m' = .res_3_4_3_s3 o ∧ L0_3_4_3_s3.Spec.post i o
    | .req_5_1_r1 i => ∃ o, m' = .res_5_1_r1 o ∧ L0_5_1_r1.Spec.post i o
    | .req_5_1_r4 i => ∃ o, m' = .res_5_1_r4 o ∧ L0_5_1_r4.Spec.post i o
    | .req_5_1_r5 i => ∃ o, m' = .res_5_1_r5 o ∧ L0_5_1_r5.Spec.post i o
    | .req_5_1_r6 i => ∃ o, m' = .res_5_1_r6 o ∧ L0_5_1_r6.Spec.post i o
    | .req_5_1_r7 i => ∃ o, m' = .res_5_1_r7 o ∧ L0_5_1_r7.Spec.post i o
    | .req_5_1_r8 i => ∃ o, m' = .res_5_1_r8 o ∧ L0_5_1_r8.Spec.post i o
    | .req_5_3_r1 i => ∃ o, m' = .res_5_3_r1 o ∧ L0_5_3_r1.Spec.post i o
    | .req_5_3_r3 i => ∃ o, m' = .res_5_3_r3 o ∧ L0_5_3_r3.Spec.post i o
    | .req_5_3_r4 i => ∃ o, m' = .res_5_3_r4 o ∧ L0_5_3_r4.Spec.post i o
    | .req_5_3_r5 i => ∃ o, m' = .res_5_3_r5 o ∧ L0_5_3_r5.Spec.post i o
    | .req_5_5_r1 i => ∃ o, m' = .res_5_5_r1 o ∧ L0_5_5_r1.Spec.post i o
    | .req_5_5_r2 i => ∃ o, m' = .res_5_5_r2 o ∧ L0_5_5_r2.Spec.post i o
    | .req_5_5_r5 i => ∃ o, m' = .res_5_5_r5 o ∧ L0_5_5_r5.Spec.post i o
    | .req_ci_1 i => ∃ o, m' = .res_ci_1 o ∧ L0_ci_1.Spec.post i o
    | .req_ci_2 i => ∃ o, m' = .res_ci_2 o ∧ L0_ci_2.Spec.post i o
    | .req_dd_credit_card_no i => ∃ o, m' = .res_dd_credit_card_no o ∧ L0_dd_credit_card_no.Spec.post i o
    | .req_dd_e_mail_id i => ∃ o, m' = .res_dd_e_mail_id o ∧ L0_dd_e_mail_id.Spec.post i o
    | .req_dd_item_id i => ∃ o, m' = .res_dd_item_id o ∧ L0_dd_item_id.Spec.post i o
    | .req_dd_item_name i => ∃ o, m' = .res_dd_item_name o ∧ L0_dd_item_name.Spec.post i o
    | .req_dd_name i => ∃ o, m' = .res_dd_name o ∧ L0_dd_name.Spec.post i o
    | .req_dd_order_no i => ∃ o, m' = .res_dd_order_no o ∧ L0_dd_order_no.Spec.post i o
    | .req_dd_password i => ∃ o, m' = .res_dd_password o ∧ L0_dd_password.Spec.post i o
    | .req_dd_price i => ∃ o, m' = .res_dd_price o ∧ L0_dd_price.Spec.post i o
    | .req_dd_quantity i => ∃ o, m' = .res_dd_quantity o ∧ L0_dd_quantity.Spec.post i o
    | .req_dd_text_description i => ∃ o, m' = .res_dd_text_description o ∧ L0_dd_text_description.Spec.post i o
    | .req_dd_total i => ∃ o, m' = .res_dd_total o ∧ L0_dd_total.Spec.post i o
    | .req_dd_tracking_no i => ∃ o, m' = .res_dd_tracking_no o ∧ L0_dd_tracking_no.Spec.post i o
    | .req_dd_user_id i => ∃ o, m' = .res_dd_user_id o ∧ L0_dd_user_id.Spec.post i o
    | .req_si_1_2 i => ∃ o, m' = .res_si_1_2 o ∧ L0_si_1_2.Spec.post i o
    | .req_uc_administrator_add_user i => ∃ o, m' = .res_uc_administrator_add_user o ∧ L0_uc_administrator_add_user.Spec.post i o
    | .req_uc_administrator_change_user_properties i => ∃ o, m' = .res_uc_administrator_change_user_properties o ∧ L0_uc_administrator_change_user_properties.Spec.post i o
    | .req_uc_administrator_install_plug_ins i => ∃ o, m' = .res_uc_administrator_install_plug_ins o ∧ L0_uc_administrator_install_plug_ins.Spec.post i o
    | .req_uc_administrator_login_administrator i => ∃ o, m' = .res_uc_administrator_login_administrator o ∧ L0_uc_administrator_login_administrator.Spec.post i o
    | .req_uc_administrator_logout_administrator i => ∃ o, m' = .res_uc_administrator_logout_administrator o ∧ L0_uc_administrator_logout_administrator.Spec.post i o
    | .req_uc_administrator_manage_plug_in_options i => ∃ o, m' = .res_uc_administrator_manage_plug_in_options o ∧ L0_uc_administrator_manage_plug_in_options.Spec.post i o
    | .req_uc_customer_add_item_to_cart i => ∃ o, m' = .res_uc_customer_add_item_to_cart o ∧ L0_uc_customer_add_item_to_cart.Spec.post i o
    | .req_uc_customer_edit_customer_details i => ∃ o, m' = .res_uc_customer_edit_customer_details o ∧ L0_uc_customer_edit_customer_details.Spec.post i o
    | .req_uc_customer_login_customer i => ∃ o, m' = .res_uc_customer_login_customer o ∧ L0_uc_customer_login_customer.Spec.post i o
    | .req_uc_customer_logout_customer i => ∃ o, m' = .res_uc_customer_logout_customer o ∧ L0_uc_customer_logout_customer.Spec.post i o
    | .req_uc_customer_register_customer i => ∃ o, m' = .res_uc_customer_register_customer o ∧ L0_uc_customer_register_customer.Spec.post i o
    | .req_uc_sales_person_login_sales_person i => ∃ o, m' = .res_uc_sales_person_login_sales_person o ∧ L0_uc_sales_person_login_sales_person.Spec.post i o
    | .req_uc_sales_person_logout_sales_person i => ∃ o, m' = .res_uc_sales_person_logout_sales_person o ∧ L0_uc_sales_person_logout_sales_person.Spec.post i o
    | .req_uc_sales_person_remove_product i => ∃ o, m' = .res_uc_sales_person_remove_product o ∧ L0_uc_sales_person_remove_product.Spec.post i o
    | .req_uc_sales_person_update_product_attributes i => ∃ o, m' = .res_uc_sales_person_update_product_attributes o ∧ L0_uc_sales_person_update_product_attributes.Spec.post i o
    | _ => False

-- ===== component ElapseMicro =====

def ElapseMicro_pre_5_1_r1 (i : L0_5_1_r1.Input) : Prop := True
def ElapseMicro_post_5_1_r1 (i : L0_5_1_r1.Input) (o : L0_5_1_r1.Output) : Prop :=
  o.elapsedMicros < 60000000 ∧ (o.elapsedMicros = 0 → i.elapsedMicros = 0)

def ElapseMicro_pre_5_1_r4 (i : L0_5_1_r4.Input) : Prop := i.elapsedMicros < 2000
def ElapseMicro_post_5_1_r4 (i : L0_5_1_r4.Input) (o : L0_5_1_r4.Output) : Prop := o.elapsedMicros = i.elapsedMicros + 0 ∧ o.elapsedMicros < 2000

def ElapseMicro_pre_5_1_r6 (i : L0_5_1_r6.Input) : Prop := True
def ElapseMicro_post_5_1_r6 (i : L0_5_1_r6.Input) (o : L0_5_1_r6.Output) : Prop := o.elapsedMicros < 1000000

def ElapseMicro_pre_5_1_r7 (i : L0_5_1_r7.Input) : Prop := True
def ElapseMicro_post_5_1_r7 (i : L0_5_1_r7.Input) (o : L0_5_1_r7.Output) : Prop :=
  o.valid = true ↔
    (i.cardNumber = "1234567890123456") ∧
    o.elapsedMicros < 2000000

def ElapseMicro_pre_5_1_r8 (i : L0_5_1_r8.Input) : Prop := True
def ElapseMicro_post_5_1_r8 (i : L0_5_1_r8.Input) (o : L0_5_1_r8.Output) : Prop := o.elapsedMicros < 2000000

/-- Component ElapseMicro: owns 5.1/R1, 5.1/R4, 5.1/R6, 5.1/R7, 5.1/R8. -/
def ElapseMicroContract : Contract ProductSysMsg ProductSysMsg where
  pre := fun m => match m with
    | .req_1_4_s2 i => L0_1_4_s2.Spec.pre i
    | .req_1_4_s3 i => L0_1_4_s3.Spec.pre i
    | .req_1_4_s4 i => L0_1_4_s4.Spec.pre i
    | .req_3_1_3_s1 i => L0_3_1_3_s1.Spec.pre i
    | .req_3_1_3_s2 i => L0_3_1_3_s2.Spec.pre i
    | .req_3_1_3_s3 i => L0_3_1_3_s3.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_3_s2 i => L0_3_2_3_s2.Spec.pre i
    | .req_3_3_3_s1 i => L0_3_3_3_s1.Spec.pre i
    | .req_3_3_3_s2 i => L0_3_3_3_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_3_s2 i => L0_3_4_3_s2.Spec.pre i
    | .req_3_4_3_s3 i => L0_3_4_3_s3.Spec.pre i
    | .req_5_1_r1 i => ElapseMicro_pre_5_1_r1 i
    | .req_5_1_r4 i => ElapseMicro_pre_5_1_r4 i
    | .req_5_1_r5 i => L0_5_1_r5.Spec.pre i
    | .req_5_1_r6 i => ElapseMicro_pre_5_1_r6 i
    | .req_5_1_r7 i => ElapseMicro_pre_5_1_r7 i
    | .req_5_1_r8 i => ElapseMicro_pre_5_1_r8 i
    | .req_5_3_r1 i => L0_5_3_r1.Spec.pre i
    | .req_5_3_r3 i => L0_5_3_r3.Spec.pre i
    | .req_5_3_r4 i => L0_5_3_r4.Spec.pre i
    | .req_5_3_r5 i => L0_5_3_r5.Spec.pre i
    | .req_5_5_r1 i => L0_5_5_r1.Spec.pre i
    | .req_5_5_r2 i => L0_5_5_r2.Spec.pre i
    | .req_5_5_r5 i => L0_5_5_r5.Spec.pre i
    | .req_ci_1 i => L0_ci_1.Spec.pre i
    | .req_ci_2 i => L0_ci_2.Spec.pre i
    | .req_dd_credit_card_no i => L0_dd_credit_card_no.Spec.pre i
    | .req_dd_e_mail_id i => L0_dd_e_mail_id.Spec.pre i
    | .req_dd_item_id i => L0_dd_item_id.Spec.pre i
    | .req_dd_item_name i => L0_dd_item_name.Spec.pre i
    | .req_dd_name i => L0_dd_name.Spec.pre i
    | .req_dd_order_no i => L0_dd_order_no.Spec.pre i
    | .req_dd_password i => L0_dd_password.Spec.pre i
    | .req_dd_price i => L0_dd_price.Spec.pre i
    | .req_dd_quantity i => L0_dd_quantity.Spec.pre i
    | .req_dd_text_description i => L0_dd_text_description.Spec.pre i
    | .req_dd_total i => L0_dd_total.Spec.pre i
    | .req_dd_tracking_no i => L0_dd_tracking_no.Spec.pre i
    | .req_dd_user_id i => L0_dd_user_id.Spec.pre i
    | .req_si_1_2 i => L0_si_1_2.Spec.pre i
    | .req_uc_administrator_add_user i => L0_uc_administrator_add_user.Spec.pre i
    | .req_uc_administrator_change_user_properties i => L0_uc_administrator_change_user_properties.Spec.pre i
    | .req_uc_administrator_install_plug_ins i => L0_uc_administrator_install_plug_ins.Spec.pre i
    | .req_uc_administrator_login_administrator i => L0_uc_administrator_login_administrator.Spec.pre i
    | .req_uc_administrator_logout_administrator i => L0_uc_administrator_logout_administrator.Spec.pre i
    | .req_uc_administrator_manage_plug_in_options i => L0_uc_administrator_manage_plug_in_options.Spec.pre i
    | .req_uc_customer_add_item_to_cart i => L0_uc_customer_add_item_to_cart.Spec.pre i
    | .req_uc_customer_edit_customer_details i => L0_uc_customer_edit_customer_details.Spec.pre i
    | .req_uc_customer_login_customer i => L0_uc_customer_login_customer.Spec.pre i
    | .req_uc_customer_logout_customer i => L0_uc_customer_logout_customer.Spec.pre i
    | .req_uc_customer_register_customer i => L0_uc_customer_register_customer.Spec.pre i
    | .req_uc_sales_person_login_sales_person i => L0_uc_sales_person_login_sales_person.Spec.pre i
    | .req_uc_sales_person_logout_sales_person i => L0_uc_sales_person_logout_sales_person.Spec.pre i
    | .req_uc_sales_person_remove_product i => L0_uc_sales_person_remove_product.Spec.pre i
    | .req_uc_sales_person_update_product_attributes i => L0_uc_sales_person_update_product_attributes.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_5_1_r1 i => ∃ o, m' = .res_5_1_r1 o ∧ ElapseMicro_post_5_1_r1 i o
    | .req_5_1_r4 i => ∃ o, m' = .res_5_1_r4 o ∧ ElapseMicro_post_5_1_r4 i o
    | .req_5_1_r6 i => ∃ o, m' = .res_5_1_r6 o ∧ ElapseMicro_post_5_1_r6 i o
    | .req_5_1_r7 i => ∃ o, m' = .res_5_1_r7 o ∧ ElapseMicro_post_5_1_r7 i o
    | .req_5_1_r8 i => ∃ o, m' = .res_5_1_r8 o ∧ ElapseMicro_post_5_1_r8 i o
    | _ => m' = m

theorem trace_pre_ElapseMicro_5_1_r1 : ∀ i : L0_5_1_r1.Input, L0_5_1_r1.Spec.pre i → ElapseMicro_pre_5_1_r1 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, L0_5_1_r1.Spec, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; done)
  | (simp_all [ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, L0_5_1_r1.Spec, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; omega)
  | (simp_all [ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, L0_5_1_r1.Spec, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; decide)
  | (simp_all [ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, L0_5_1_r1.Spec, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; grind)
  | (unfold ElapseMicro_pre_5_1_r1 ElapseMicro_post_5_1_r1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, L0_5_1_r1.Spec, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8])

theorem trace_post_ElapseMicro_5_1_r1 : ∀ (i : L0_5_1_r1.Input) (o : L0_5_1_r1.Output), L0_5_1_r1.Spec.pre i → ElapseMicro_post_5_1_r1 i o → L0_5_1_r1.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, L0_5_1_r1.Spec, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; done)
  | (simp_all [ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, L0_5_1_r1.Spec, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; omega)
  | (simp_all [ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, L0_5_1_r1.Spec, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; decide)
  | (simp_all [ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, L0_5_1_r1.Spec, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; grind)
  | (unfold ElapseMicro_pre_5_1_r1 ElapseMicro_post_5_1_r1 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, L0_5_1_r1.Spec, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8])

theorem trace_pre_ElapseMicro_5_1_r4 : ∀ i : L0_5_1_r4.Input, L0_5_1_r4.Spec.pre i → ElapseMicro_pre_5_1_r4 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, L0_5_1_r4.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; done)
  | (simp_all [ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, L0_5_1_r4.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; omega)
  | (simp_all [ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, L0_5_1_r4.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; decide)
  | (simp_all [ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, L0_5_1_r4.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; grind)
  | (unfold ElapseMicro_pre_5_1_r4 ElapseMicro_post_5_1_r4 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, L0_5_1_r4.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8])

theorem trace_post_ElapseMicro_5_1_r4 : ∀ (i : L0_5_1_r4.Input) (o : L0_5_1_r4.Output), L0_5_1_r4.Spec.pre i → ElapseMicro_post_5_1_r4 i o → L0_5_1_r4.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, L0_5_1_r4.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; done)
  | (simp_all [ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, L0_5_1_r4.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; omega)
  | (simp_all [ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, L0_5_1_r4.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; decide)
  | (simp_all [ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, L0_5_1_r4.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; grind)
  | (unfold ElapseMicro_pre_5_1_r4 ElapseMicro_post_5_1_r4 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, L0_5_1_r4.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8])

theorem trace_pre_ElapseMicro_5_1_r6 : ∀ i : L0_5_1_r6.Input, L0_5_1_r6.Spec.pre i → ElapseMicro_pre_5_1_r6 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, L0_5_1_r6.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; done)
  | (simp_all [ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, L0_5_1_r6.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; omega)
  | (simp_all [ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, L0_5_1_r6.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; decide)
  | (simp_all [ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, L0_5_1_r6.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; grind)
  | (unfold ElapseMicro_pre_5_1_r6 ElapseMicro_post_5_1_r6 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, L0_5_1_r6.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8])

theorem trace_post_ElapseMicro_5_1_r6 : ∀ (i : L0_5_1_r6.Input) (o : L0_5_1_r6.Output), L0_5_1_r6.Spec.pre i → ElapseMicro_post_5_1_r6 i o → L0_5_1_r6.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, L0_5_1_r6.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; done)
  | (simp_all [ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, L0_5_1_r6.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; omega)
  | (simp_all [ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, L0_5_1_r6.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; decide)
  | (simp_all [ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, L0_5_1_r6.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; grind)
  | (unfold ElapseMicro_pre_5_1_r6 ElapseMicro_post_5_1_r6 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, L0_5_1_r6.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8])

theorem trace_pre_ElapseMicro_5_1_r7 : ∀ i : L0_5_1_r7.Input, L0_5_1_r7.Spec.pre i → ElapseMicro_pre_5_1_r7 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, L0_5_1_r7.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; done)
  | (simp_all [ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, L0_5_1_r7.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; omega)
  | (simp_all [ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, L0_5_1_r7.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; decide)
  | (simp_all [ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, L0_5_1_r7.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; grind)
  | (unfold ElapseMicro_pre_5_1_r7 ElapseMicro_post_5_1_r7 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, L0_5_1_r7.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8])

theorem trace_post_ElapseMicro_5_1_r7 : ∀ (i : L0_5_1_r7.Input) (o : L0_5_1_r7.Output), L0_5_1_r7.Spec.pre i → ElapseMicro_post_5_1_r7 i o → L0_5_1_r7.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, L0_5_1_r7.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; done)
  | (simp_all [ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, L0_5_1_r7.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; omega)
  | (simp_all [ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, L0_5_1_r7.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; decide)
  | (simp_all [ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, L0_5_1_r7.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8]; grind)
  | (unfold ElapseMicro_pre_5_1_r7 ElapseMicro_post_5_1_r7 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7, L0_5_1_r7.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8])

theorem trace_pre_ElapseMicro_5_1_r8 : ∀ i : L0_5_1_r8.Input, L0_5_1_r8.Spec.pre i → ElapseMicro_pre_5_1_r8 i := by
  intros
  first
  | (simp_all [ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8, L0_5_1_r8.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7]; done)
  | (simp_all [ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8, L0_5_1_r8.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7]; omega)
  | (simp_all [ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8, L0_5_1_r8.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7]; decide)
  | (simp_all [ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8, L0_5_1_r8.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7]; grind)
  | (unfold ElapseMicro_pre_5_1_r8 ElapseMicro_post_5_1_r8 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8, L0_5_1_r8.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7])

theorem trace_post_ElapseMicro_5_1_r8 : ∀ (i : L0_5_1_r8.Input) (o : L0_5_1_r8.Output), L0_5_1_r8.Spec.pre i → ElapseMicro_post_5_1_r8 i o → L0_5_1_r8.Spec.post i o := by
  intros
  first
  | (simp_all [ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8, L0_5_1_r8.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7]; done)
  | (simp_all [ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8, L0_5_1_r8.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7]; omega)
  | (simp_all [ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8, L0_5_1_r8.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7]; decide)
  | (simp_all [ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8, L0_5_1_r8.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7]; grind)
  | (unfold ElapseMicro_pre_5_1_r8 ElapseMicro_post_5_1_r8 at *; simp_all; done)
  | (simp_all [ElapseMicro_pre_5_1_r8, ElapseMicro_post_5_1_r8, L0_5_1_r8.Spec, ElapseMicro_pre_5_1_r1, ElapseMicro_post_5_1_r1, ElapseMicro_pre_5_1_r4, ElapseMicro_post_5_1_r4, ElapseMicro_pre_5_1_r6, ElapseMicro_post_5_1_r6, ElapseMicro_pre_5_1_r7, ElapseMicro_post_5_1_r7])

-- ===== component Name =====

def Name_pre_uc_administrator_install_plug_ins (i : L0_uc_administrator_install_plug_ins.Input) : Prop := 
  i.newPlugIn.name ≠ "" ∧ i.newPlugIn.version ≠ "" ∧ (i.installedPlugIns ++ [i.newPlugIn]).Nodup

def Name_post_uc_administrator_install_plug_ins (i : L0_uc_administrator_install_plug_ins.Input) (o : L0_uc_administrator_install_plug_ins.Output) : Prop := 
  o.installedPlugIns = i.installedPlugIns ++ [i.newPlugIn] ∧ o.installedPlugIns.Nodup

def Name_pre_uc_administrator_manage_plug_in_options (i : L0_uc_administrator_manage_plug_in_options.Input) : Prop := 
  i.plugInName ≠ "" ∧ i.options.Nodup ∧ i.newOptions.Nodup

def Name_post_uc_administrator_manage_plug_in_options (i : L0_uc_administrator_manage_plug_in_options.Input) (o : L0_uc_administrator_manage_plug_in_options.Output) : Prop := 
  o.plugInName = i.plugInName ∧ o.options.length = i.options.length ∧ 
  ∀ opt ∈ o.options, ∃ newOpt ∈ i.newOptions, newOpt.name = opt.name ∧ newOpt.value = opt.value ∧ newOpt.enabled = opt.enabled

def Name_pre_uc_sales_person_remove_product (i : L0_uc_sales_person_remove_product.Input) : Prop := i.products.Nodup
def Name_post_uc_sales_person_remove_product (i : L0_uc_sales_person_remove_product.Input) (o : L0_uc_sales_person_remove_product.Output) : Prop := 
  o.products.length = i.products.length - 1 ∧
  ∃ p ∈ i.products, p.name = i.name ∧ p.price = i.price ∧
  ∀ p ∈ o.products, p.name ≠ i.name ∨ p.price ≠ i.price

def Name_pre_uc_sales_person_update_product_attributes (i : L0_uc_sales_person_update_product_attributes.Input) : Prop := i.name ≠ "" ∧ 0 < i.price ∧ 0 < i.stock ∧ 0 < i.rating
def Name_post_uc_sales_person_update_product_attributes (i : L0_uc_sales_person_update_product_attributes.Input) (o : L0_uc_sales_person_update_product_attributes.Output) : Prop := o.name = i.name ∧ o.price = i.price ∧ o.stock = i.stock ∧ o.rating = i.rating ∧ (0 < o.stock ∧ 0 < o.rating)

/-- Component Name: owns UC-administrator-install-plug-ins, UC-administrator-manage-plug-in-options, UC-sales-person-remove-product, UC-sales-person-update-product-attributes. -/
def NameContract : Contract ProductSysMsg ProductSysMsg where
  pre := fun m => match m with
    | .req_1_4_s2 i => L0_1_4_s2.Spec.pre i
    | .req_1_4_s3 i => L0_1_4_s3.Spec.pre i
    | .req_1_4_s4 i => L0_1_4_s4.Spec.pre i
    | .req_3_1_3_s1 i => L0_3_1_3_s1.Spec.pre i
    | .req_3_1_3_s2 i => L0_3_1_3_s2.Spec.pre i
    | .req_3_1_3_s3 i => L0_3_1_3_s3.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_3_s2 i => L0_3_2_3_s2.Spec.pre i
    | .req_3_3_3_s1 i => L0_3_3_3_s1.Spec.pre i
    | .req_3_3_3_s2 i => L0_3_3_3_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_3_s2 i => L0_3_4_3_s2.Spec.pre i
    | .req_3_4_3_s3 i => L0_3_4_3_s3.Spec.pre i
    | .req_5_1_r1 i => L0_5_1_r1.Spec.pre i
    | .req_5_1_r4 i => L0_5_1_r4.Spec.pre i
    | .req_5_1_r5 i => L0_5_1_r5.Spec.pre i
    | .req_5_1_r6 i => L0_5_1_r6.Spec.pre i
    | .req_5_1_r7 i => L0_5_1_r7.Spec.pre i
    | .req_5_1_r8 i => L0_5_1_r8.Spec.pre i
    | .req_5_3_r1 i => L0_5_3_r1.Spec.pre i
    | .req_5_3_r3 i => L0_5_3_r3.Spec.pre i
    | .req_5_3_r4 i => L0_5_3_r4.Spec.pre i
    | .req_5_3_r5 i => L0_5_3_r5.Spec.pre i
    | .req_5_5_r1 i => L0_5_5_r1.Spec.pre i
    | .req_5_5_r2 i => L0_5_5_r2.Spec.pre i
    | .req_5_5_r5 i => L0_5_5_r5.Spec.pre i
    | .req_ci_1 i => L0_ci_1.Spec.pre i
    | .req_ci_2 i => L0_ci_2.Spec.pre i
    | .req_dd_credit_card_no i => L0_dd_credit_card_no.Spec.pre i
    | .req_dd_e_mail_id i => L0_dd_e_mail_id.Spec.pre i
    | .req_dd_item_id i => L0_dd_item_id.Spec.pre i
    | .req_dd_item_name i => L0_dd_item_name.Spec.pre i
    | .req_dd_name i => L0_dd_name.Spec.pre i
    | .req_dd_order_no i => L0_dd_order_no.Spec.pre i
    | .req_dd_password i => L0_dd_password.Spec.pre i
    | .req_dd_price i => L0_dd_price.Spec.pre i
    | .req_dd_quantity i => L0_dd_quantity.Spec.pre i
    | .req_dd_text_description i => L0_dd_text_description.Spec.pre i
    | .req_dd_total i => L0_dd_total.Spec.pre i
    | .req_dd_tracking_no i => L0_dd_tracking_no.Spec.pre i
    | .req_dd_user_id i => L0_dd_user_id.Spec.pre i
    | .req_si_1_2 i => L0_si_1_2.Spec.pre i
    | .req_uc_administrator_add_user i => L0_uc_administrator_add_user.Spec.pre i
    | .req_uc_administrator_change_user_properties i => L0_uc_administrator_change_user_properties.Spec.pre i
    | .req_uc_administrator_install_plug_ins i => Name_pre_uc_administrator_install_plug_ins i
    | .req_uc_administrator_login_administrator i => L0_uc_administrator_login_administrator.Spec.pre i
    | .req_uc_administrator_logout_administrator i => L0_uc_administrator_logout_administrator.Spec.pre i
    | .req_uc_administrator_manage_plug_in_options i => Name_pre_uc_administrator_manage_plug_in_options i
    | .req_uc_customer_add_item_to_cart i => L0_uc_customer_add_item_to_cart.Spec.pre i
    | .req_uc_customer_edit_customer_details i => L0_uc_customer_edit_customer_details.Spec.pre i
    | .req_uc_customer_login_customer i => L0_uc_customer_login_customer.Spec.pre i
    | .req_uc_customer_logout_customer i => L0_uc_customer_logout_customer.Spec.pre i
    | .req_uc_customer_register_customer i => L0_uc_customer_register_customer.Spec.pre i
    | .req_uc_sales_person_login_sales_person i => L0_uc_sales_person_login_sales_person.Spec.pre i
    | .req_uc_sales_person_logout_sales_person i => L0_uc_sales_person_logout_sales_person.Spec.pre i
    | .req_uc_sales_person_remove_product i => Name_pre_uc_sales_person_remove_product i
    | .req_uc_sales_person_update_product_attributes i => Name_pre_uc_sales_person_update_product_attributes i
    | _ => True
  post := fun m m' => match m with
    | .req_uc_administrator_install_plug_ins i => ∃ o, m' = .res_uc_administrator_install_plug_ins o ∧ Name_post_uc_administrator_install_plug_ins i o
    | .req_uc_administrator_manage_plug_in_options i => ∃ o, m' = .res_uc_administrator_manage_plug_in_options o ∧ Name_post_uc_administrator_manage_plug_in_options i o
    | .req_uc_sales_person_remove_product i => ∃ o, m' = .res_uc_sales_person_remove_product o ∧ Name_post_uc_sales_person_remove_product i o
    | .req_uc_sales_person_update_product_attributes i => ∃ o, m' = .res_uc_sales_person_update_product_attributes o ∧ Name_post_uc_sales_person_update_product_attributes i o
    | _ => m' = m

theorem trace_pre_Name_uc_administrator_install_plug_ins : ∀ i : L0_uc_administrator_install_plug_ins.Input, L0_uc_administrator_install_plug_ins.Spec.pre i → Name_pre_uc_administrator_install_plug_ins i := by
  intros
  first
  | (simp_all [Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, L0_uc_administrator_install_plug_ins.Spec, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; done)
  | (simp_all [Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, L0_uc_administrator_install_plug_ins.Spec, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; omega)
  | (simp_all [Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, L0_uc_administrator_install_plug_ins.Spec, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; decide)
  | (simp_all [Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, L0_uc_administrator_install_plug_ins.Spec, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; grind)
  | (unfold Name_pre_uc_administrator_install_plug_ins Name_post_uc_administrator_install_plug_ins at *; simp_all; done)
  | (simp_all [Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, L0_uc_administrator_install_plug_ins.Spec, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes])

theorem trace_post_Name_uc_administrator_install_plug_ins : ∀ (i : L0_uc_administrator_install_plug_ins.Input) (o : L0_uc_administrator_install_plug_ins.Output), L0_uc_administrator_install_plug_ins.Spec.pre i → Name_post_uc_administrator_install_plug_ins i o → L0_uc_administrator_install_plug_ins.Spec.post i o := by
  intros
  first
  | (simp_all [Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, L0_uc_administrator_install_plug_ins.Spec, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; done)
  | (simp_all [Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, L0_uc_administrator_install_plug_ins.Spec, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; omega)
  | (simp_all [Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, L0_uc_administrator_install_plug_ins.Spec, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; decide)
  | (simp_all [Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, L0_uc_administrator_install_plug_ins.Spec, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; grind)
  | (unfold Name_pre_uc_administrator_install_plug_ins Name_post_uc_administrator_install_plug_ins at *; simp_all; done)
  | (simp_all [Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, L0_uc_administrator_install_plug_ins.Spec, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes])

theorem trace_pre_Name_uc_administrator_manage_plug_in_options : ∀ i : L0_uc_administrator_manage_plug_in_options.Input, L0_uc_administrator_manage_plug_in_options.Spec.pre i → Name_pre_uc_administrator_manage_plug_in_options i := by
  intros
  first
  | (simp_all [Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, L0_uc_administrator_manage_plug_in_options.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; done)
  | (simp_all [Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, L0_uc_administrator_manage_plug_in_options.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; omega)
  | (simp_all [Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, L0_uc_administrator_manage_plug_in_options.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; decide)
  | (simp_all [Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, L0_uc_administrator_manage_plug_in_options.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; grind)
  | (unfold Name_pre_uc_administrator_manage_plug_in_options Name_post_uc_administrator_manage_plug_in_options at *; simp_all; done)
  | (simp_all [Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, L0_uc_administrator_manage_plug_in_options.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes])

theorem trace_post_Name_uc_administrator_manage_plug_in_options : ∀ (i : L0_uc_administrator_manage_plug_in_options.Input) (o : L0_uc_administrator_manage_plug_in_options.Output), L0_uc_administrator_manage_plug_in_options.Spec.pre i → Name_post_uc_administrator_manage_plug_in_options i o → L0_uc_administrator_manage_plug_in_options.Spec.post i o := by
  intros
  first
  | (simp_all [Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, L0_uc_administrator_manage_plug_in_options.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; done)
  | (simp_all [Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, L0_uc_administrator_manage_plug_in_options.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; omega)
  | (simp_all [Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, L0_uc_administrator_manage_plug_in_options.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; decide)
  | (simp_all [Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, L0_uc_administrator_manage_plug_in_options.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; grind)
  | (unfold Name_pre_uc_administrator_manage_plug_in_options Name_post_uc_administrator_manage_plug_in_options at *; simp_all; done)
  | (simp_all [Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, L0_uc_administrator_manage_plug_in_options.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes])

theorem trace_pre_Name_uc_sales_person_remove_product : ∀ i : L0_uc_sales_person_remove_product.Input, L0_uc_sales_person_remove_product.Spec.pre i → Name_pre_uc_sales_person_remove_product i := by
  intros
  first
  | (simp_all [Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, L0_uc_sales_person_remove_product.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; done)
  | (simp_all [Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, L0_uc_sales_person_remove_product.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; omega)
  | (simp_all [Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, L0_uc_sales_person_remove_product.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; decide)
  | (simp_all [Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, L0_uc_sales_person_remove_product.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; grind)
  | (unfold Name_pre_uc_sales_person_remove_product Name_post_uc_sales_person_remove_product at *; simp_all; done)
  | (simp_all [Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, L0_uc_sales_person_remove_product.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes])

theorem trace_post_Name_uc_sales_person_remove_product : ∀ (i : L0_uc_sales_person_remove_product.Input) (o : L0_uc_sales_person_remove_product.Output), L0_uc_sales_person_remove_product.Spec.pre i → Name_post_uc_sales_person_remove_product i o → L0_uc_sales_person_remove_product.Spec.post i o := by
  intros
  first
  | (simp_all [Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, L0_uc_sales_person_remove_product.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; done)
  | (simp_all [Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, L0_uc_sales_person_remove_product.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; omega)
  | (simp_all [Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, L0_uc_sales_person_remove_product.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; decide)
  | (simp_all [Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, L0_uc_sales_person_remove_product.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes]; grind)
  | (unfold Name_pre_uc_sales_person_remove_product Name_post_uc_sales_person_remove_product at *; simp_all; done)
  | (simp_all [Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product, L0_uc_sales_person_remove_product.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes])

theorem trace_pre_Name_uc_sales_person_update_product_attributes : ∀ i : L0_uc_sales_person_update_product_attributes.Input, L0_uc_sales_person_update_product_attributes.Spec.pre i → Name_pre_uc_sales_person_update_product_attributes i := by
  intros
  first
  | (simp_all [Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes, L0_uc_sales_person_update_product_attributes.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product]; done)
  | (simp_all [Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes, L0_uc_sales_person_update_product_attributes.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product]; omega)
  | (simp_all [Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes, L0_uc_sales_person_update_product_attributes.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product]; decide)
  | (simp_all [Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes, L0_uc_sales_person_update_product_attributes.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product]; grind)
  | (unfold Name_pre_uc_sales_person_update_product_attributes Name_post_uc_sales_person_update_product_attributes at *; simp_all; done)
  | (simp_all [Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes, L0_uc_sales_person_update_product_attributes.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product])

theorem trace_post_Name_uc_sales_person_update_product_attributes : ∀ (i : L0_uc_sales_person_update_product_attributes.Input) (o : L0_uc_sales_person_update_product_attributes.Output), L0_uc_sales_person_update_product_attributes.Spec.pre i → Name_post_uc_sales_person_update_product_attributes i o → L0_uc_sales_person_update_product_attributes.Spec.post i o := by
  intros
  first
  | (simp_all [Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes, L0_uc_sales_person_update_product_attributes.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product]; done)
  | (simp_all [Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes, L0_uc_sales_person_update_product_attributes.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product]; omega)
  | (simp_all [Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes, L0_uc_sales_person_update_product_attributes.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product]; decide)
  | (simp_all [Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes, L0_uc_sales_person_update_product_attributes.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product]; grind)
  | (unfold Name_pre_uc_sales_person_update_product_attributes Name_post_uc_sales_person_update_product_attributes at *; simp_all; done)
  | (simp_all [Name_pre_uc_sales_person_update_product_attributes, Name_post_uc_sales_person_update_product_attributes, L0_uc_sales_person_update_product_attributes.Spec, Name_pre_uc_administrator_install_plug_ins, Name_post_uc_administrator_install_plug_ins, Name_pre_uc_administrator_manage_plug_in_options, Name_post_uc_administrator_manage_plug_in_options, Name_pre_uc_sales_person_remove_product, Name_post_uc_sales_person_remove_product])

-- ===== component Order =====

def Order_pre_3_4_3_s2 (i : L0_3_4_3_s2.Input) : Prop := i.revisedOrder.isSome
def Order_post_3_4_3_s2 (i : L0_3_4_3_s2.Input) (o : L0_3_4_3_s2.Output) : Prop := 
  (o.confirmed = true ↔
    (o.currentOrder = i.currentOrder ∧ o.revisedOrder = i.revisedOrder) ∨
    (o.currentOrder = i.revisedOrder.getD i.currentOrder ∧ o.revisedOrder = none)) ∧
  (o.revisedOrder = i.revisedOrder → o.confirmed = false)

def Order_pre_3_4_3_s3 (i : L0_3_4_3_s3.Input) : Prop := i.orderDetails.id ≠ 0
def Order_post_3_4_3_s3 (i : L0_3_4_3_s3.Input) (o : L0_3_4_3_s3.Output) : Prop := o.sentEmail = true ∧ o.order.id = i.orderDetails.id ∧ o.order.items = i.orderDetails.items ∧ o.order.total = i.orderDetails.total

def Order_pre_dd_order_no (i : L0_dd_order_no.Input) : Prop := True
def Order_post_dd_order_no (i : L0_dd_order_no.Input) (o : L0_dd_order_no.Output) : Prop := o.valid = true ↔ (i.raw.length = 9 ∧ i.raw.toList.all Char.isAlphanum = true)

def Order_pre_si_1_2 (i : L0_si_1_2.Input) : Prop := i.itemsOrdered.Nodup
def Order_post_si_1_2 (i : L0_si_1_2.Input) (o : L0_si_1_2.Output) : Prop := o.itemsReceived = i.itemsOrdered ∧ o.itemsReceived.length = i.itemsOrdered.length

def Order_pre_uc_customer_logout_customer (i : L0_uc_customer_logout_customer.Input) : Prop := i.signedIn = true
def Order_post_uc_customer_logout_customer (i : L0_uc_customer_logout_customer.Input) (o : L0_uc_customer_logout_customer.Output) : Prop := o.signedIn = false

/-- Component Order: owns 3.4.3/S2, 3.4.3/S3, DD-order-no, SI-1.2, UC-customer-logout-customer. -/
def OrderContract : Contract ProductSysMsg ProductSysMsg where
  pre := fun m => match m with
    | .req_1_4_s2 i => L0_1_4_s2.Spec.pre i
    | .req_1_4_s3 i => L0_1_4_s3.Spec.pre i
    | .req_1_4_s4 i => L0_1_4_s4.Spec.pre i
    | .req_3_1_3_s1 i => L0_3_1_3_s1.Spec.pre i
    | .req_3_1_3_s2 i => L0_3_1_3_s2.Spec.pre i
    | .req_3_1_3_s3 i => L0_3_1_3_s3.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_3_s2 i => L0_3_2_3_s2.Spec.pre i
    | .req_3_3_3_s1 i => L0_3_3_3_s1.Spec.pre i
    | .req_3_3_3_s2 i => L0_3_3_3_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_3_s2 i => Order_pre_3_4_3_s2 i
    | .req_3_4_3_s3 i => Order_pre_3_4_3_s3 i
    | .req_5_1_r1 i => L0_5_1_r1.Spec.pre i
    | .req_5_1_r4 i => L0_5_1_r4.Spec.pre i
    | .req_5_1_r5 i => L0_5_1_r5.Spec.pre i
    | .req_5_1_r6 i => L0_5_1_r6.Spec.pre i
    | .req_5_1_r7 i => L0_5_1_r7.Spec.pre i
    | .req_5_1_r8 i => L0_5_1_r8.Spec.pre i
    | .req_5_3_r1 i => L0_5_3_r1.Spec.pre i
    | .req_5_3_r3 i => L0_5_3_r3.Spec.pre i
    | .req_5_3_r4 i => L0_5_3_r4.Spec.pre i
    | .req_5_3_r5 i => L0_5_3_r5.Spec.pre i
    | .req_5_5_r1 i => L0_5_5_r1.Spec.pre i
    | .req_5_5_r2 i => L0_5_5_r2.Spec.pre i
    | .req_5_5_r5 i => L0_5_5_r5.Spec.pre i
    | .req_ci_1 i => L0_ci_1.Spec.pre i
    | .req_ci_2 i => L0_ci_2.Spec.pre i
    | .req_dd_credit_card_no i => L0_dd_credit_card_no.Spec.pre i
    | .req_dd_e_mail_id i => L0_dd_e_mail_id.Spec.pre i
    | .req_dd_item_id i => L0_dd_item_id.Spec.pre i
    | .req_dd_item_name i => L0_dd_item_name.Spec.pre i
    | .req_dd_name i => L0_dd_name.Spec.pre i
    | .req_dd_order_no i => Order_pre_dd_order_no i
    | .req_dd_password i => L0_dd_password.Spec.pre i
    | .req_dd_price i => L0_dd_price.Spec.pre i
    | .req_dd_quantity i => L0_dd_quantity.Spec.pre i
    | .req_dd_text_description i => L0_dd_text_description.Spec.pre i
    | .req_dd_total i => L0_dd_total.Spec.pre i
    | .req_dd_tracking_no i => L0_dd_tracking_no.Spec.pre i
    | .req_dd_user_id i => L0_dd_user_id.Spec.pre i
    | .req_si_1_2 i => Order_pre_si_1_2 i
    | .req_uc_administrator_add_user i => L0_uc_administrator_add_user.Spec.pre i
    | .req_uc_administrator_change_user_properties i => L0_uc_administrator_change_user_properties.Spec.pre i
    | .req_uc_administrator_install_plug_ins i => L0_uc_administrator_install_plug_ins.Spec.pre i
    | .req_uc_administrator_login_administrator i => L0_uc_administrator_login_administrator.Spec.pre i
    | .req_uc_administrator_logout_administrator i => L0_uc_administrator_logout_administrator.Spec.pre i
    | .req_uc_administrator_manage_plug_in_options i => L0_uc_administrator_manage_plug_in_options.Spec.pre i
    | .req_uc_customer_add_item_to_cart i => L0_uc_customer_add_item_to_cart.Spec.pre i
    | .req_uc_customer_edit_customer_details i => L0_uc_customer_edit_customer_details.Spec.pre i
    | .req_uc_customer_login_customer i => L0_uc_customer_login_customer.Spec.pre i
    | .req_uc_customer_logout_customer i => Order_pre_uc_customer_logout_customer i
    | .req_uc_customer_register_customer i => L0_uc_customer_register_customer.Spec.pre i
    | .req_uc_sales_person_login_sales_person i => L0_uc_sales_person_login_sales_person.Spec.pre i
    | .req_uc_sales_person_logout_sales_person i => L0_uc_sales_person_logout_sales_person.Spec.pre i
    | .req_uc_sales_person_remove_product i => L0_uc_sales_person_remove_product.Spec.pre i
    | .req_uc_sales_person_update_product_attributes i => L0_uc_sales_person_update_product_attributes.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_4_3_s2 i => ∃ o, m' = .res_3_4_3_s2 o ∧ Order_post_3_4_3_s2 i o
    | .req_3_4_3_s3 i => ∃ o, m' = .res_3_4_3_s3 o ∧ Order_post_3_4_3_s3 i o
    | .req_dd_order_no i => ∃ o, m' = .res_dd_order_no o ∧ Order_post_dd_order_no i o
    | .req_si_1_2 i => ∃ o, m' = .res_si_1_2 o ∧ Order_post_si_1_2 i o
    | .req_uc_customer_logout_customer i => ∃ o, m' = .res_uc_customer_logout_customer o ∧ Order_post_uc_customer_logout_customer i o
    | _ => m' = m

theorem trace_pre_Order_3_4_3_s2 : ∀ i : L0_3_4_3_s2.Input, L0_3_4_3_s2.Spec.pre i → Order_pre_3_4_3_s2 i := by
  intros
  first
  | (simp_all [Order_pre_3_4_3_s2, Order_post_3_4_3_s2, L0_3_4_3_s2.Spec, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; done)
  | (simp_all [Order_pre_3_4_3_s2, Order_post_3_4_3_s2, L0_3_4_3_s2.Spec, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; omega)
  | (simp_all [Order_pre_3_4_3_s2, Order_post_3_4_3_s2, L0_3_4_3_s2.Spec, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; decide)
  | (simp_all [Order_pre_3_4_3_s2, Order_post_3_4_3_s2, L0_3_4_3_s2.Spec, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; grind)
  | (unfold Order_pre_3_4_3_s2 Order_post_3_4_3_s2 at *; simp_all; done)
  | (simp_all [Order_pre_3_4_3_s2, Order_post_3_4_3_s2, L0_3_4_3_s2.Spec, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer])

theorem trace_post_Order_3_4_3_s2 : ∀ (i : L0_3_4_3_s2.Input) (o : L0_3_4_3_s2.Output), L0_3_4_3_s2.Spec.pre i → Order_post_3_4_3_s2 i o → L0_3_4_3_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Order_pre_3_4_3_s2, Order_post_3_4_3_s2, L0_3_4_3_s2.Spec, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; done)
  | (simp_all [Order_pre_3_4_3_s2, Order_post_3_4_3_s2, L0_3_4_3_s2.Spec, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; omega)
  | (simp_all [Order_pre_3_4_3_s2, Order_post_3_4_3_s2, L0_3_4_3_s2.Spec, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; decide)
  | (simp_all [Order_pre_3_4_3_s2, Order_post_3_4_3_s2, L0_3_4_3_s2.Spec, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; grind)
  | (unfold Order_pre_3_4_3_s2 Order_post_3_4_3_s2 at *; simp_all; done)
  | (simp_all [Order_pre_3_4_3_s2, Order_post_3_4_3_s2, L0_3_4_3_s2.Spec, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer])

theorem trace_pre_Order_3_4_3_s3 : ∀ i : L0_3_4_3_s3.Input, L0_3_4_3_s3.Spec.pre i → Order_pre_3_4_3_s3 i := by
  intros
  first
  | (simp_all [Order_pre_3_4_3_s3, Order_post_3_4_3_s3, L0_3_4_3_s3.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; done)
  | (simp_all [Order_pre_3_4_3_s3, Order_post_3_4_3_s3, L0_3_4_3_s3.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; omega)
  | (simp_all [Order_pre_3_4_3_s3, Order_post_3_4_3_s3, L0_3_4_3_s3.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; decide)
  | (simp_all [Order_pre_3_4_3_s3, Order_post_3_4_3_s3, L0_3_4_3_s3.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; grind)
  | (unfold Order_pre_3_4_3_s3 Order_post_3_4_3_s3 at *; simp_all; done)
  | (simp_all [Order_pre_3_4_3_s3, Order_post_3_4_3_s3, L0_3_4_3_s3.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer])

theorem trace_post_Order_3_4_3_s3 : ∀ (i : L0_3_4_3_s3.Input) (o : L0_3_4_3_s3.Output), L0_3_4_3_s3.Spec.pre i → Order_post_3_4_3_s3 i o → L0_3_4_3_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Order_pre_3_4_3_s3, Order_post_3_4_3_s3, L0_3_4_3_s3.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; done)
  | (simp_all [Order_pre_3_4_3_s3, Order_post_3_4_3_s3, L0_3_4_3_s3.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; omega)
  | (simp_all [Order_pre_3_4_3_s3, Order_post_3_4_3_s3, L0_3_4_3_s3.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; decide)
  | (simp_all [Order_pre_3_4_3_s3, Order_post_3_4_3_s3, L0_3_4_3_s3.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; grind)
  | (unfold Order_pre_3_4_3_s3 Order_post_3_4_3_s3 at *; simp_all; done)
  | (simp_all [Order_pre_3_4_3_s3, Order_post_3_4_3_s3, L0_3_4_3_s3.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer])

theorem trace_pre_Order_dd_order_no : ∀ i : L0_dd_order_no.Input, L0_dd_order_no.Spec.pre i → Order_pre_dd_order_no i := by
  intros
  first
  | (simp_all [Order_pre_dd_order_no, Order_post_dd_order_no, L0_dd_order_no.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; done)
  | (simp_all [Order_pre_dd_order_no, Order_post_dd_order_no, L0_dd_order_no.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; omega)
  | (simp_all [Order_pre_dd_order_no, Order_post_dd_order_no, L0_dd_order_no.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; decide)
  | (simp_all [Order_pre_dd_order_no, Order_post_dd_order_no, L0_dd_order_no.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; grind)
  | (unfold Order_pre_dd_order_no Order_post_dd_order_no at *; simp_all; done)
  | (simp_all [Order_pre_dd_order_no, Order_post_dd_order_no, L0_dd_order_no.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer])

theorem trace_post_Order_dd_order_no : ∀ (i : L0_dd_order_no.Input) (o : L0_dd_order_no.Output), L0_dd_order_no.Spec.pre i → Order_post_dd_order_no i o → L0_dd_order_no.Spec.post i o := by
  intros
  first
  | (simp_all [Order_pre_dd_order_no, Order_post_dd_order_no, L0_dd_order_no.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; done)
  | (simp_all [Order_pre_dd_order_no, Order_post_dd_order_no, L0_dd_order_no.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; omega)
  | (simp_all [Order_pre_dd_order_no, Order_post_dd_order_no, L0_dd_order_no.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; decide)
  | (simp_all [Order_pre_dd_order_no, Order_post_dd_order_no, L0_dd_order_no.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; grind)
  | (unfold Order_pre_dd_order_no Order_post_dd_order_no at *; simp_all; done)
  | (simp_all [Order_pre_dd_order_no, Order_post_dd_order_no, L0_dd_order_no.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_si_1_2, Order_post_si_1_2, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer])

theorem trace_pre_Order_si_1_2 : ∀ i : L0_si_1_2.Input, L0_si_1_2.Spec.pre i → Order_pre_si_1_2 i := by
  intros
  first
  | (simp_all [Order_pre_si_1_2, Order_post_si_1_2, L0_si_1_2.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; done)
  | (simp_all [Order_pre_si_1_2, Order_post_si_1_2, L0_si_1_2.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; omega)
  | (simp_all [Order_pre_si_1_2, Order_post_si_1_2, L0_si_1_2.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; decide)
  | (simp_all [Order_pre_si_1_2, Order_post_si_1_2, L0_si_1_2.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; grind)
  | (unfold Order_pre_si_1_2 Order_post_si_1_2 at *; simp_all; done)
  | (simp_all [Order_pre_si_1_2, Order_post_si_1_2, L0_si_1_2.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer])

theorem trace_post_Order_si_1_2 : ∀ (i : L0_si_1_2.Input) (o : L0_si_1_2.Output), L0_si_1_2.Spec.pre i → Order_post_si_1_2 i o → L0_si_1_2.Spec.post i o := by
  intros
  first
  | (simp_all [Order_pre_si_1_2, Order_post_si_1_2, L0_si_1_2.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; done)
  | (simp_all [Order_pre_si_1_2, Order_post_si_1_2, L0_si_1_2.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; omega)
  | (simp_all [Order_pre_si_1_2, Order_post_si_1_2, L0_si_1_2.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; decide)
  | (simp_all [Order_pre_si_1_2, Order_post_si_1_2, L0_si_1_2.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer]; grind)
  | (unfold Order_pre_si_1_2 Order_post_si_1_2 at *; simp_all; done)
  | (simp_all [Order_pre_si_1_2, Order_post_si_1_2, L0_si_1_2.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer])

theorem trace_pre_Order_uc_customer_logout_customer : ∀ i : L0_uc_customer_logout_customer.Input, L0_uc_customer_logout_customer.Spec.pre i → Order_pre_uc_customer_logout_customer i := by
  intros
  first
  | (simp_all [Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer, L0_uc_customer_logout_customer.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2]; done)
  | (simp_all [Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer, L0_uc_customer_logout_customer.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2]; omega)
  | (simp_all [Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer, L0_uc_customer_logout_customer.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2]; decide)
  | (simp_all [Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer, L0_uc_customer_logout_customer.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2]; grind)
  | (unfold Order_pre_uc_customer_logout_customer Order_post_uc_customer_logout_customer at *; simp_all; done)
  | (simp_all [Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer, L0_uc_customer_logout_customer.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2])

theorem trace_post_Order_uc_customer_logout_customer : ∀ (i : L0_uc_customer_logout_customer.Input) (o : L0_uc_customer_logout_customer.Output), L0_uc_customer_logout_customer.Spec.pre i → Order_post_uc_customer_logout_customer i o → L0_uc_customer_logout_customer.Spec.post i o := by
  intros
  first
  | (simp_all [Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer, L0_uc_customer_logout_customer.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2]; done)
  | (simp_all [Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer, L0_uc_customer_logout_customer.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2]; omega)
  | (simp_all [Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer, L0_uc_customer_logout_customer.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2]; decide)
  | (simp_all [Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer, L0_uc_customer_logout_customer.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2]; grind)
  | (unfold Order_pre_uc_customer_logout_customer Order_post_uc_customer_logout_customer at *; simp_all; done)
  | (simp_all [Order_pre_uc_customer_logout_customer, Order_post_uc_customer_logout_customer, L0_uc_customer_logout_customer.Spec, Order_pre_3_4_3_s2, Order_post_3_4_3_s2, Order_pre_3_4_3_s3, Order_post_3_4_3_s3, Order_pre_dd_order_no, Order_post_dd_order_no, Order_pre_si_1_2, Order_post_si_1_2])

-- ===== component Account =====

def Account_pre_3_1_3_s3 (i : L0_3_1_3_s3.Input) : Prop := i.profiles.all (fun p => p.name ≠ "" ∧ p.email ≠ "" ∧ p.creditCards.Nodup ∧ p.addresses.Nodup)
def Account_post_3_1_3_s3 (i : L0_3_1_3_s3.Input) (o : L0_3_1_3_s3.Output) : Prop := o.profiles = i.profiles ∧ (∀ p ∈ o.profiles, p.name ≠ "" ∧ p.email ≠ "" ∧ p.creditCards.Nodup ∧ p.addresses.Nodup)

def Account_pre_3_4_3_s1 (i : L0_3_4_3_s1.Input) : Prop := i.confirming = true
def Account_post_3_4_3_s1 (i : L0_3_4_3_s1.Input) (o : L0_3_4_3_s1.Output) : Prop := 
  (o.confirmed = true ↔ i.cart.items.Nodup) ∧
  (o.confirmed = false → o.message = "Order cannot be confirmed: items are not unique")

def Account_pre_5_3_r4 (i : L0_5_3_r4.Input) : Prop := i.failedAttempts < 10
def Account_post_5_3_r4 (i : L0_5_3_r4.Input) (o : L0_5_3_r4.Output) : Prop := 
  (o.blocked = true ↔ i.failedAttempts + 1 ≥ 10) ∧ o.failedAttempts = i.failedAttempts + 1

def Account_pre_dd_credit_card_no (i : L0_dd_credit_card_no.Input) : Prop := True
def Account_post_dd_credit_card_no (i : L0_dd_credit_card_no.Input) (o : L0_dd_credit_card_no.Output) : Prop := o.valid = true ↔
  i.raw.length = 16 ∧
  i.raw.toList.all (·.isDigit) = true

def Account_pre_dd_name (i : L0_dd_name.Input) : Prop := True
def Account_post_dd_name (i : L0_dd_name.Input) (o : L0_dd_name.Output) : Prop := o.valid = true ↔
  (1 ≤ i.raw.length ∧ i.raw.length ≤ 100 ∧
   i.raw.toList.all (·.isAlpha) = true)

def Account_pre_dd_user_id (i : L0_dd_user_id.Input) : Prop := True
def Account_post_dd_user_id (i : L0_dd_user_id.Input) (o : L0_dd_user_id.Output) : Prop := o.valid = true ↔
  (4 ≤ i.raw.length ∧ i.raw.length ≤ 10) ∧
  i.raw.toList.all Char.isAlphanum = true

def Account_pre_uc_customer_edit_customer_details (i : L0_uc_customer_edit_customer_details.Input) : Prop := i.signedIn = true
def Account_post_uc_customer_edit_customer_details (i : L0_uc_customer_edit_customer_details.Input) (o : L0_uc_customer_edit_customer_details.Output) : Prop := o.signedIn = i.signedIn ∧
  (o.changes.username = i.changes.username ↔ i.changes.username ≠ "") ∧
  (o.changes.email = i.changes.email ↔ i.changes.email ≠ "") ∧
  (o.changes.phone = i.changes.phone ↔ i.changes.phone ≠ "")

def Account_pre_uc_customer_register_customer (i : L0_uc_customer_register_customer.Input) : Prop := i.customer.name ≠ "" ∧ i.customer.email ≠ ""
def Account_post_uc_customer_register_customer (i : L0_uc_customer_register_customer.Input) (o : L0_uc_customer_register_customer.Output) : Prop := o.registered = true ∧ (o.cookie ≠ "" ↔ i.customer.email ≠ "")

-- harness fallback for 3.1.3/S1 (trace `post` not proved): its contract is its L0 spec
def Account_pre_3_1_3_s1 (i : L0_3_1_3_s1.Input) : Prop := L0_3_1_3_s1.Spec.pre i
def Account_post_3_1_3_s1 (i : L0_3_1_3_s1.Input) (o : L0_3_1_3_s1.Output) : Prop := L0_3_1_3_s1.Spec.post i o

-- harness fallback for 5.3/R3 (`post` rejects the L0 example): its contract is its L0 spec
def Account_pre_5_3_r3 (i : L0_5_3_r3.Input) : Prop := L0_5_3_r3.Spec.pre i
def Account_post_5_3_r3 (i : L0_5_3_r3.Input) (o : L0_5_3_r3.Output) : Prop := L0_5_3_r3.Spec.post i o

-- harness fallback for DD-e-mail-id (trace `pre` not proved): its contract is its L0 spec
def Account_pre_dd_e_mail_id (i : L0_dd_e_mail_id.Input) : Prop := L0_dd_e_mail_id.Spec.pre i
def Account_post_dd_e_mail_id (i : L0_dd_e_mail_id.Input) (o : L0_dd_e_mail_id.Output) : Prop := L0_dd_e_mail_id.Spec.post i o

/-- Component Account: owns 3.1.3/S1, 3.1.3/S3, 3.4.3/S1, 5.3/R3, 5.3/R4, DD-credit-card-no, DD-e-mail-id, DD-name, DD-user-id, UC-customer-edit-customer-details, UC-customer-register-customer. -/
def AccountContract : Contract ProductSysMsg ProductSysMsg where
  pre := fun m => match m with
    | .req_1_4_s2 i => L0_1_4_s2.Spec.pre i
    | .req_1_4_s3 i => L0_1_4_s3.Spec.pre i
    | .req_1_4_s4 i => L0_1_4_s4.Spec.pre i
    | .req_3_1_3_s1 i => Account_pre_3_1_3_s1 i
    | .req_3_1_3_s2 i => L0_3_1_3_s2.Spec.pre i
    | .req_3_1_3_s3 i => Account_pre_3_1_3_s3 i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_3_s2 i => L0_3_2_3_s2.Spec.pre i
    | .req_3_3_3_s1 i => L0_3_3_3_s1.Spec.pre i
    | .req_3_3_3_s2 i => L0_3_3_3_s2.Spec.pre i
    | .req_3_4_3_s1 i => Account_pre_3_4_3_s1 i
    | .req_3_4_3_s2 i => L0_3_4_3_s2.Spec.pre i
    | .req_3_4_3_s3 i => L0_3_4_3_s3.Spec.pre i
    | .req_5_1_r1 i => L0_5_1_r1.Spec.pre i
    | .req_5_1_r4 i => L0_5_1_r4.Spec.pre i
    | .req_5_1_r5 i => L0_5_1_r5.Spec.pre i
    | .req_5_1_r6 i => L0_5_1_r6.Spec.pre i
    | .req_5_1_r7 i => L0_5_1_r7.Spec.pre i
    | .req_5_1_r8 i => L0_5_1_r8.Spec.pre i
    | .req_5_3_r1 i => L0_5_3_r1.Spec.pre i
    | .req_5_3_r3 i => Account_pre_5_3_r3 i
    | .req_5_3_r4 i => Account_pre_5_3_r4 i
    | .req_5_3_r5 i => L0_5_3_r5.Spec.pre i
    | .req_5_5_r1 i => L0_5_5_r1.Spec.pre i
    | .req_5_5_r2 i => L0_5_5_r2.Spec.pre i
    | .req_5_5_r5 i => L0_5_5_r5.Spec.pre i
    | .req_ci_1 i => L0_ci_1.Spec.pre i
    | .req_ci_2 i => L0_ci_2.Spec.pre i
    | .req_dd_credit_card_no i => Account_pre_dd_credit_card_no i
    | .req_dd_e_mail_id i => Account_pre_dd_e_mail_id i
    | .req_dd_item_id i => L0_dd_item_id.Spec.pre i
    | .req_dd_item_name i => L0_dd_item_name.Spec.pre i
    | .req_dd_name i => Account_pre_dd_name i
    | .req_dd_order_no i => L0_dd_order_no.Spec.pre i
    | .req_dd_password i => L0_dd_password.Spec.pre i
    | .req_dd_price i => L0_dd_price.Spec.pre i
    | .req_dd_quantity i => L0_dd_quantity.Spec.pre i
    | .req_dd_text_description i => L0_dd_text_description.Spec.pre i
    | .req_dd_total i => L0_dd_total.Spec.pre i
    | .req_dd_tracking_no i => L0_dd_tracking_no.Spec.pre i
    | .req_dd_user_id i => Account_pre_dd_user_id i
    | .req_si_1_2 i => L0_si_1_2.Spec.pre i
    | .req_uc_administrator_add_user i => L0_uc_administrator_add_user.Spec.pre i
    | .req_uc_administrator_change_user_properties i => L0_uc_administrator_change_user_properties.Spec.pre i
    | .req_uc_administrator_install_plug_ins i => L0_uc_administrator_install_plug_ins.Spec.pre i
    | .req_uc_administrator_login_administrator i => L0_uc_administrator_login_administrator.Spec.pre i
    | .req_uc_administrator_logout_administrator i => L0_uc_administrator_logout_administrator.Spec.pre i
    | .req_uc_administrator_manage_plug_in_options i => L0_uc_administrator_manage_plug_in_options.Spec.pre i
    | .req_uc_customer_add_item_to_cart i => L0_uc_customer_add_item_to_cart.Spec.pre i
    | .req_uc_customer_edit_customer_details i => Account_pre_uc_customer_edit_customer_details i
    | .req_uc_customer_login_customer i => L0_uc_customer_login_customer.Spec.pre i
    | .req_uc_customer_logout_customer i => L0_uc_customer_logout_customer.Spec.pre i
    | .req_uc_customer_register_customer i => Account_pre_uc_customer_register_customer i
    | .req_uc_sales_person_login_sales_person i => L0_uc_sales_person_login_sales_person.Spec.pre i
    | .req_uc_sales_person_logout_sales_person i => L0_uc_sales_person_logout_sales_person.Spec.pre i
    | .req_uc_sales_person_remove_product i => L0_uc_sales_person_remove_product.Spec.pre i
    | .req_uc_sales_person_update_product_attributes i => L0_uc_sales_person_update_product_attributes.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_1_3_s1 i => ∃ o, m' = .res_3_1_3_s1 o ∧ Account_post_3_1_3_s1 i o
    | .req_3_1_3_s3 i => ∃ o, m' = .res_3_1_3_s3 o ∧ Account_post_3_1_3_s3 i o
    | .req_3_4_3_s1 i => ∃ o, m' = .res_3_4_3_s1 o ∧ Account_post_3_4_3_s1 i o
    | .req_5_3_r3 i => ∃ o, m' = .res_5_3_r3 o ∧ Account_post_5_3_r3 i o
    | .req_5_3_r4 i => ∃ o, m' = .res_5_3_r4 o ∧ Account_post_5_3_r4 i o
    | .req_dd_credit_card_no i => ∃ o, m' = .res_dd_credit_card_no o ∧ Account_post_dd_credit_card_no i o
    | .req_dd_e_mail_id i => ∃ o, m' = .res_dd_e_mail_id o ∧ Account_post_dd_e_mail_id i o
    | .req_dd_name i => ∃ o, m' = .res_dd_name o ∧ Account_post_dd_name i o
    | .req_dd_user_id i => ∃ o, m' = .res_dd_user_id o ∧ Account_post_dd_user_id i o
    | .req_uc_customer_edit_customer_details i => ∃ o, m' = .res_uc_customer_edit_customer_details o ∧ Account_post_uc_customer_edit_customer_details i o
    | .req_uc_customer_register_customer i => ∃ o, m' = .res_uc_customer_register_customer o ∧ Account_post_uc_customer_register_customer i o
    | _ => m' = m

theorem trace_pre_Account_3_1_3_s1 : ∀ i : L0_3_1_3_s1.Input, L0_3_1_3_s1.Spec.pre i → Account_pre_3_1_3_s1 i := by
  intro i h
  exact h

theorem trace_post_Account_3_1_3_s1 : ∀ (i : L0_3_1_3_s1.Input) (o : L0_3_1_3_s1.Output), L0_3_1_3_s1.Spec.pre i → Account_post_3_1_3_s1 i o → L0_3_1_3_s1.Spec.post i o := by
  intro i o _ h
  exact h

theorem trace_pre_Account_3_1_3_s3 : ∀ i : L0_3_1_3_s3.Input, L0_3_1_3_s3.Spec.pre i → Account_pre_3_1_3_s3 i := by
  intros
  first
  | (simp_all [Account_pre_3_1_3_s3, Account_post_3_1_3_s3, L0_3_1_3_s3.Spec, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; done)
  | (simp_all [Account_pre_3_1_3_s3, Account_post_3_1_3_s3, L0_3_1_3_s3.Spec, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; omega)
  | (simp_all [Account_pre_3_1_3_s3, Account_post_3_1_3_s3, L0_3_1_3_s3.Spec, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; decide)
  | (simp_all [Account_pre_3_1_3_s3, Account_post_3_1_3_s3, L0_3_1_3_s3.Spec, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; grind)
  | (unfold Account_pre_3_1_3_s3 Account_post_3_1_3_s3 at *; simp_all; done)
  | (simp_all [Account_pre_3_1_3_s3, Account_post_3_1_3_s3, L0_3_1_3_s3.Spec, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id])

theorem trace_post_Account_3_1_3_s3 : ∀ (i : L0_3_1_3_s3.Input) (o : L0_3_1_3_s3.Output), L0_3_1_3_s3.Spec.pre i → Account_post_3_1_3_s3 i o → L0_3_1_3_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Account_pre_3_1_3_s3, Account_post_3_1_3_s3, L0_3_1_3_s3.Spec, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; done)
  | (simp_all [Account_pre_3_1_3_s3, Account_post_3_1_3_s3, L0_3_1_3_s3.Spec, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; omega)
  | (simp_all [Account_pre_3_1_3_s3, Account_post_3_1_3_s3, L0_3_1_3_s3.Spec, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; decide)
  | (simp_all [Account_pre_3_1_3_s3, Account_post_3_1_3_s3, L0_3_1_3_s3.Spec, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; grind)
  | (unfold Account_pre_3_1_3_s3 Account_post_3_1_3_s3 at *; simp_all; done)
  | (simp_all [Account_pre_3_1_3_s3, Account_post_3_1_3_s3, L0_3_1_3_s3.Spec, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id])

theorem trace_pre_Account_3_4_3_s1 : ∀ i : L0_3_4_3_s1.Input, L0_3_4_3_s1.Spec.pre i → Account_pre_3_4_3_s1 i := by
  intros
  first
  | (simp_all [Account_pre_3_4_3_s1, Account_post_3_4_3_s1, L0_3_4_3_s1.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; done)
  | (simp_all [Account_pre_3_4_3_s1, Account_post_3_4_3_s1, L0_3_4_3_s1.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; omega)
  | (simp_all [Account_pre_3_4_3_s1, Account_post_3_4_3_s1, L0_3_4_3_s1.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; decide)
  | (simp_all [Account_pre_3_4_3_s1, Account_post_3_4_3_s1, L0_3_4_3_s1.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; grind)
  | (unfold Account_pre_3_4_3_s1 Account_post_3_4_3_s1 at *; simp_all; done)
  | (simp_all [Account_pre_3_4_3_s1, Account_post_3_4_3_s1, L0_3_4_3_s1.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id])

theorem trace_post_Account_3_4_3_s1 : ∀ (i : L0_3_4_3_s1.Input) (o : L0_3_4_3_s1.Output), L0_3_4_3_s1.Spec.pre i → Account_post_3_4_3_s1 i o → L0_3_4_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Account_pre_3_4_3_s1, Account_post_3_4_3_s1, L0_3_4_3_s1.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; done)
  | (simp_all [Account_pre_3_4_3_s1, Account_post_3_4_3_s1, L0_3_4_3_s1.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; omega)
  | (simp_all [Account_pre_3_4_3_s1, Account_post_3_4_3_s1, L0_3_4_3_s1.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; decide)
  | (simp_all [Account_pre_3_4_3_s1, Account_post_3_4_3_s1, L0_3_4_3_s1.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; grind)
  | (unfold Account_pre_3_4_3_s1 Account_post_3_4_3_s1 at *; simp_all; done)
  | (simp_all [Account_pre_3_4_3_s1, Account_post_3_4_3_s1, L0_3_4_3_s1.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id])

theorem trace_pre_Account_5_3_r3 : ∀ i : L0_5_3_r3.Input, L0_5_3_r3.Spec.pre i → Account_pre_5_3_r3 i := by
  intro i h
  exact h

theorem trace_post_Account_5_3_r3 : ∀ (i : L0_5_3_r3.Input) (o : L0_5_3_r3.Output), L0_5_3_r3.Spec.pre i → Account_post_5_3_r3 i o → L0_5_3_r3.Spec.post i o := by
  intro i o _ h
  exact h

theorem trace_pre_Account_5_3_r4 : ∀ i : L0_5_3_r4.Input, L0_5_3_r4.Spec.pre i → Account_pre_5_3_r4 i := by
  intros
  first
  | (simp_all [Account_pre_5_3_r4, Account_post_5_3_r4, L0_5_3_r4.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; done)
  | (simp_all [Account_pre_5_3_r4, Account_post_5_3_r4, L0_5_3_r4.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; omega)
  | (simp_all [Account_pre_5_3_r4, Account_post_5_3_r4, L0_5_3_r4.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; decide)
  | (simp_all [Account_pre_5_3_r4, Account_post_5_3_r4, L0_5_3_r4.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; grind)
  | (unfold Account_pre_5_3_r4 Account_post_5_3_r4 at *; simp_all; done)
  | (simp_all [Account_pre_5_3_r4, Account_post_5_3_r4, L0_5_3_r4.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id])

theorem trace_post_Account_5_3_r4 : ∀ (i : L0_5_3_r4.Input) (o : L0_5_3_r4.Output), L0_5_3_r4.Spec.pre i → Account_post_5_3_r4 i o → L0_5_3_r4.Spec.post i o := by
  intros
  first
  | (simp_all [Account_pre_5_3_r4, Account_post_5_3_r4, L0_5_3_r4.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; done)
  | (simp_all [Account_pre_5_3_r4, Account_post_5_3_r4, L0_5_3_r4.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; omega)
  | (simp_all [Account_pre_5_3_r4, Account_post_5_3_r4, L0_5_3_r4.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; decide)
  | (simp_all [Account_pre_5_3_r4, Account_post_5_3_r4, L0_5_3_r4.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; grind)
  | (unfold Account_pre_5_3_r4 Account_post_5_3_r4 at *; simp_all; done)
  | (simp_all [Account_pre_5_3_r4, Account_post_5_3_r4, L0_5_3_r4.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id])

theorem trace_pre_Account_dd_credit_card_no : ∀ i : L0_dd_credit_card_no.Input, L0_dd_credit_card_no.Spec.pre i → Account_pre_dd_credit_card_no i := by
  intros
  first
  | (simp_all [Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, L0_dd_credit_card_no.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; done)
  | (simp_all [Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, L0_dd_credit_card_no.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; omega)
  | (simp_all [Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, L0_dd_credit_card_no.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; decide)
  | (simp_all [Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, L0_dd_credit_card_no.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; grind)
  | (unfold Account_pre_dd_credit_card_no Account_post_dd_credit_card_no at *; simp_all; done)
  | (simp_all [Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, L0_dd_credit_card_no.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id])

theorem trace_post_Account_dd_credit_card_no : ∀ (i : L0_dd_credit_card_no.Input) (o : L0_dd_credit_card_no.Output), L0_dd_credit_card_no.Spec.pre i → Account_post_dd_credit_card_no i o → L0_dd_credit_card_no.Spec.post i o := by
  intros
  first
  | (simp_all [Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, L0_dd_credit_card_no.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; done)
  | (simp_all [Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, L0_dd_credit_card_no.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; omega)
  | (simp_all [Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, L0_dd_credit_card_no.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; decide)
  | (simp_all [Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, L0_dd_credit_card_no.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; grind)
  | (unfold Account_pre_dd_credit_card_no Account_post_dd_credit_card_no at *; simp_all; done)
  | (simp_all [Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, L0_dd_credit_card_no.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id])

theorem trace_pre_Account_dd_e_mail_id : ∀ i : L0_dd_e_mail_id.Input, L0_dd_e_mail_id.Spec.pre i → Account_pre_dd_e_mail_id i := by
  intro i h
  exact h

theorem trace_post_Account_dd_e_mail_id : ∀ (i : L0_dd_e_mail_id.Input) (o : L0_dd_e_mail_id.Output), L0_dd_e_mail_id.Spec.pre i → Account_post_dd_e_mail_id i o → L0_dd_e_mail_id.Spec.post i o := by
  intro i o _ h
  exact h

theorem trace_pre_Account_dd_name : ∀ i : L0_dd_name.Input, L0_dd_name.Spec.pre i → Account_pre_dd_name i := by
  intros
  first
  | (simp_all [Account_pre_dd_name, Account_post_dd_name, L0_dd_name.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; done)
  | (simp_all [Account_pre_dd_name, Account_post_dd_name, L0_dd_name.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; omega)
  | (simp_all [Account_pre_dd_name, Account_post_dd_name, L0_dd_name.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; decide)
  | (simp_all [Account_pre_dd_name, Account_post_dd_name, L0_dd_name.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; grind)
  | (unfold Account_pre_dd_name Account_post_dd_name at *; simp_all; done)
  | (simp_all [Account_pre_dd_name, Account_post_dd_name, L0_dd_name.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id])

theorem trace_post_Account_dd_name : ∀ (i : L0_dd_name.Input) (o : L0_dd_name.Output), L0_dd_name.Spec.pre i → Account_post_dd_name i o → L0_dd_name.Spec.post i o := by
  intros
  first
  | (simp_all [Account_pre_dd_name, Account_post_dd_name, L0_dd_name.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; done)
  | (simp_all [Account_pre_dd_name, Account_post_dd_name, L0_dd_name.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; omega)
  | (simp_all [Account_pre_dd_name, Account_post_dd_name, L0_dd_name.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; decide)
  | (simp_all [Account_pre_dd_name, Account_post_dd_name, L0_dd_name.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; grind)
  | (unfold Account_pre_dd_name Account_post_dd_name at *; simp_all; done)
  | (simp_all [Account_pre_dd_name, Account_post_dd_name, L0_dd_name.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id])

theorem trace_pre_Account_dd_user_id : ∀ i : L0_dd_user_id.Input, L0_dd_user_id.Spec.pre i → Account_pre_dd_user_id i := by
  intros
  first
  | (simp_all [Account_pre_dd_user_id, Account_post_dd_user_id, L0_dd_user_id.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; done)
  | (simp_all [Account_pre_dd_user_id, Account_post_dd_user_id, L0_dd_user_id.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; omega)
  | (simp_all [Account_pre_dd_user_id, Account_post_dd_user_id, L0_dd_user_id.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; decide)
  | (simp_all [Account_pre_dd_user_id, Account_post_dd_user_id, L0_dd_user_id.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; grind)
  | (unfold Account_pre_dd_user_id Account_post_dd_user_id at *; simp_all; done)
  | (simp_all [Account_pre_dd_user_id, Account_post_dd_user_id, L0_dd_user_id.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id])

theorem trace_post_Account_dd_user_id : ∀ (i : L0_dd_user_id.Input) (o : L0_dd_user_id.Output), L0_dd_user_id.Spec.pre i → Account_post_dd_user_id i o → L0_dd_user_id.Spec.post i o := by
  intros
  first
  | (simp_all [Account_pre_dd_user_id, Account_post_dd_user_id, L0_dd_user_id.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; done)
  | (simp_all [Account_pre_dd_user_id, Account_post_dd_user_id, L0_dd_user_id.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; omega)
  | (simp_all [Account_pre_dd_user_id, Account_post_dd_user_id, L0_dd_user_id.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; decide)
  | (simp_all [Account_pre_dd_user_id, Account_post_dd_user_id, L0_dd_user_id.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; grind)
  | (unfold Account_pre_dd_user_id Account_post_dd_user_id at *; simp_all; done)
  | (simp_all [Account_pre_dd_user_id, Account_post_dd_user_id, L0_dd_user_id.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id])

theorem trace_pre_Account_uc_customer_edit_customer_details : ∀ i : L0_uc_customer_edit_customer_details.Input, L0_uc_customer_edit_customer_details.Spec.pre i → Account_pre_uc_customer_edit_customer_details i := by
  intros
  first
  | (simp_all [Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, L0_uc_customer_edit_customer_details.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; done)
  | (simp_all [Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, L0_uc_customer_edit_customer_details.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; omega)
  | (simp_all [Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, L0_uc_customer_edit_customer_details.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; decide)
  | (simp_all [Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, L0_uc_customer_edit_customer_details.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; grind)
  | (unfold Account_pre_uc_customer_edit_customer_details Account_post_uc_customer_edit_customer_details at *; simp_all; done)
  | (simp_all [Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, L0_uc_customer_edit_customer_details.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id])

theorem trace_post_Account_uc_customer_edit_customer_details : ∀ (i : L0_uc_customer_edit_customer_details.Input) (o : L0_uc_customer_edit_customer_details.Output), L0_uc_customer_edit_customer_details.Spec.pre i → Account_post_uc_customer_edit_customer_details i o → L0_uc_customer_edit_customer_details.Spec.post i o := by
  intros
  first
  | (simp_all [Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, L0_uc_customer_edit_customer_details.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; done)
  | (simp_all [Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, L0_uc_customer_edit_customer_details.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; omega)
  | (simp_all [Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, L0_uc_customer_edit_customer_details.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; decide)
  | (simp_all [Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, L0_uc_customer_edit_customer_details.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; grind)
  | (unfold Account_pre_uc_customer_edit_customer_details Account_post_uc_customer_edit_customer_details at *; simp_all; done)
  | (simp_all [Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, L0_uc_customer_edit_customer_details.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id])

theorem trace_pre_Account_uc_customer_register_customer : ∀ i : L0_uc_customer_register_customer.Input, L0_uc_customer_register_customer.Spec.pre i → Account_pre_uc_customer_register_customer i := by
  intros
  first
  | (simp_all [Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, L0_uc_customer_register_customer.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; done)
  | (simp_all [Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, L0_uc_customer_register_customer.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; omega)
  | (simp_all [Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, L0_uc_customer_register_customer.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; decide)
  | (simp_all [Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, L0_uc_customer_register_customer.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; grind)
  | (unfold Account_pre_uc_customer_register_customer Account_post_uc_customer_register_customer at *; simp_all; done)
  | (simp_all [Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, L0_uc_customer_register_customer.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id])

theorem trace_post_Account_uc_customer_register_customer : ∀ (i : L0_uc_customer_register_customer.Input) (o : L0_uc_customer_register_customer.Output), L0_uc_customer_register_customer.Spec.pre i → Account_post_uc_customer_register_customer i o → L0_uc_customer_register_customer.Spec.post i o := by
  intros
  first
  | (simp_all [Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, L0_uc_customer_register_customer.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; done)
  | (simp_all [Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, L0_uc_customer_register_customer.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; omega)
  | (simp_all [Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, L0_uc_customer_register_customer.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; decide)
  | (simp_all [Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, L0_uc_customer_register_customer.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id]; grind)
  | (unfold Account_pre_uc_customer_register_customer Account_post_uc_customer_register_customer at *; simp_all; done)
  | (simp_all [Account_pre_uc_customer_register_customer, Account_post_uc_customer_register_customer, L0_uc_customer_register_customer.Spec, Account_pre_3_1_3_s3, Account_post_3_1_3_s3, Account_pre_3_4_3_s1, Account_post_3_4_3_s1, Account_pre_5_3_r4, Account_post_5_3_r4, Account_pre_dd_credit_card_no, Account_post_dd_credit_card_no, Account_pre_dd_name, Account_post_dd_name, Account_pre_dd_user_id, Account_post_dd_user_id, Account_pre_uc_customer_edit_customer_details, Account_post_uc_customer_edit_customer_details, Account_pre_3_1_3_s1, Account_post_3_1_3_s1, Account_pre_5_3_r3, Account_post_5_3_r3, Account_pre_dd_e_mail_id, Account_post_dd_e_mail_id])

-- ===== component Password =====

def Password_pre_5_3_r5 (i : L0_5_3_r5.Input) : Prop := i.username ≠ ""
def Password_post_5_3_r5 (i : L0_5_3_r5.Input) (o : L0_5_3_r5.Output) : Prop := 
  (o.accepted = true ↔
    ∃ a ∈ i.accounts, a.username = i.username ∧
    (a.failedAttempts < 3 ∧ a.password = i.password)) ∧
  (o.accepted = false →
    ∃ a ∈ i.accounts, a.username = i.username ∧
    (a.failedAttempts = 3 ∨ a.failedAttempts > 3 ∧ a.password ≠ i.password)) ∧
  ∀ a ∈ o.accounts, a.failedAttempts = a.failedAttempts + (if o.accepted then 0 else 1)

def Password_pre_dd_password (i : L0_dd_password.Input) : Prop := i.raw.length ≥ i.min_length ∧ i.raw.length ≤ i.max_length
def Password_post_dd_password (i : L0_dd_password.Input) (o : L0_dd_password.Output) : Prop := 
  (o.valid = true ↔
    i.raw.length ≥ i.min_length ∧ i.raw.length ≤ i.max_length ∧
    i.raw.toList.all (·.isAlphanum) = true) ∧
    (o.valid = false ↔
    i.raw.length < i.min_length)

def Password_pre_uc_administrator_change_user_properties (i : L0_uc_administrator_change_user_properties.Input) : Prop := i.username ≠ ""
def Password_post_uc_administrator_change_user_properties (i : L0_uc_administrator_change_user_properties.Input) (o : L0_uc_administrator_change_user_properties.Output) : Prop := o.username = i.username ∧ o.password = i.newPassword ∧ o.privileges = i.newPrivileges

def Password_pre_uc_administrator_login_administrator (i : L0_uc_administrator_login_administrator.Input) : Prop := 
  i.accounts.any (fun a => a.role = "Administrator" ∧ a.username = i.username ∧ a.password = i.password)

def Password_post_uc_administrator_login_administrator (i : L0_uc_administrator_login_administrator.Input) (o : L0_uc_administrator_login_administrator.Output) : Prop := 
  o.loggedIn = true ∧ (o.cookie ≠ "" ↔ i.accounts.any (fun a => a.username = i.username ∧ a.password = i.password))

-- harness fallback for 3.1.3/S2 (no valid contract from the model): its contract is its L0 spec
def Password_pre_3_1_3_s2 (i : L0_3_1_3_s2.Input) : Prop := L0_3_1_3_s2.Spec.pre i
def Password_post_3_1_3_s2 (i : L0_3_1_3_s2.Input) (o : L0_3_1_3_s2.Output) : Prop := L0_3_1_3_s2.Spec.post i o

-- harness fallback for UC-administrator-add-user (trace `post` not proved): its contract is its L0 spec
def Password_pre_uc_administrator_add_user (i : L0_uc_administrator_add_user.Input) : Prop := L0_uc_administrator_add_user.Spec.pre i
def Password_post_uc_administrator_add_user (i : L0_uc_administrator_add_user.Input) (o : L0_uc_administrator_add_user.Output) : Prop := L0_uc_administrator_add_user.Spec.post i o

/-- Component Password: owns 3.1.3/S2, 5.3/R5, DD-password, UC-administrator-add-user, UC-administrator-change-user-properties, UC-administrator-login-administrator. -/
def PasswordContract : Contract ProductSysMsg ProductSysMsg where
  pre := fun m => match m with
    | .req_1_4_s2 i => L0_1_4_s2.Spec.pre i
    | .req_1_4_s3 i => L0_1_4_s3.Spec.pre i
    | .req_1_4_s4 i => L0_1_4_s4.Spec.pre i
    | .req_3_1_3_s1 i => L0_3_1_3_s1.Spec.pre i
    | .req_3_1_3_s2 i => Password_pre_3_1_3_s2 i
    | .req_3_1_3_s3 i => L0_3_1_3_s3.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_3_s2 i => L0_3_2_3_s2.Spec.pre i
    | .req_3_3_3_s1 i => L0_3_3_3_s1.Spec.pre i
    | .req_3_3_3_s2 i => L0_3_3_3_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_3_s2 i => L0_3_4_3_s2.Spec.pre i
    | .req_3_4_3_s3 i => L0_3_4_3_s3.Spec.pre i
    | .req_5_1_r1 i => L0_5_1_r1.Spec.pre i
    | .req_5_1_r4 i => L0_5_1_r4.Spec.pre i
    | .req_5_1_r5 i => L0_5_1_r5.Spec.pre i
    | .req_5_1_r6 i => L0_5_1_r6.Spec.pre i
    | .req_5_1_r7 i => L0_5_1_r7.Spec.pre i
    | .req_5_1_r8 i => L0_5_1_r8.Spec.pre i
    | .req_5_3_r1 i => L0_5_3_r1.Spec.pre i
    | .req_5_3_r3 i => L0_5_3_r3.Spec.pre i
    | .req_5_3_r4 i => L0_5_3_r4.Spec.pre i
    | .req_5_3_r5 i => Password_pre_5_3_r5 i
    | .req_5_5_r1 i => L0_5_5_r1.Spec.pre i
    | .req_5_5_r2 i => L0_5_5_r2.Spec.pre i
    | .req_5_5_r5 i => L0_5_5_r5.Spec.pre i
    | .req_ci_1 i => L0_ci_1.Spec.pre i
    | .req_ci_2 i => L0_ci_2.Spec.pre i
    | .req_dd_credit_card_no i => L0_dd_credit_card_no.Spec.pre i
    | .req_dd_e_mail_id i => L0_dd_e_mail_id.Spec.pre i
    | .req_dd_item_id i => L0_dd_item_id.Spec.pre i
    | .req_dd_item_name i => L0_dd_item_name.Spec.pre i
    | .req_dd_name i => L0_dd_name.Spec.pre i
    | .req_dd_order_no i => L0_dd_order_no.Spec.pre i
    | .req_dd_password i => Password_pre_dd_password i
    | .req_dd_price i => L0_dd_price.Spec.pre i
    | .req_dd_quantity i => L0_dd_quantity.Spec.pre i
    | .req_dd_text_description i => L0_dd_text_description.Spec.pre i
    | .req_dd_total i => L0_dd_total.Spec.pre i
    | .req_dd_tracking_no i => L0_dd_tracking_no.Spec.pre i
    | .req_dd_user_id i => L0_dd_user_id.Spec.pre i
    | .req_si_1_2 i => L0_si_1_2.Spec.pre i
    | .req_uc_administrator_add_user i => Password_pre_uc_administrator_add_user i
    | .req_uc_administrator_change_user_properties i => Password_pre_uc_administrator_change_user_properties i
    | .req_uc_administrator_install_plug_ins i => L0_uc_administrator_install_plug_ins.Spec.pre i
    | .req_uc_administrator_login_administrator i => Password_pre_uc_administrator_login_administrator i
    | .req_uc_administrator_logout_administrator i => L0_uc_administrator_logout_administrator.Spec.pre i
    | .req_uc_administrator_manage_plug_in_options i => L0_uc_administrator_manage_plug_in_options.Spec.pre i
    | .req_uc_customer_add_item_to_cart i => L0_uc_customer_add_item_to_cart.Spec.pre i
    | .req_uc_customer_edit_customer_details i => L0_uc_customer_edit_customer_details.Spec.pre i
    | .req_uc_customer_login_customer i => L0_uc_customer_login_customer.Spec.pre i
    | .req_uc_customer_logout_customer i => L0_uc_customer_logout_customer.Spec.pre i
    | .req_uc_customer_register_customer i => L0_uc_customer_register_customer.Spec.pre i
    | .req_uc_sales_person_login_sales_person i => L0_uc_sales_person_login_sales_person.Spec.pre i
    | .req_uc_sales_person_logout_sales_person i => L0_uc_sales_person_logout_sales_person.Spec.pre i
    | .req_uc_sales_person_remove_product i => L0_uc_sales_person_remove_product.Spec.pre i
    | .req_uc_sales_person_update_product_attributes i => L0_uc_sales_person_update_product_attributes.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_1_3_s2 i => ∃ o, m' = .res_3_1_3_s2 o ∧ Password_post_3_1_3_s2 i o
    | .req_5_3_r5 i => ∃ o, m' = .res_5_3_r5 o ∧ Password_post_5_3_r5 i o
    | .req_dd_password i => ∃ o, m' = .res_dd_password o ∧ Password_post_dd_password i o
    | .req_uc_administrator_add_user i => ∃ o, m' = .res_uc_administrator_add_user o ∧ Password_post_uc_administrator_add_user i o
    | .req_uc_administrator_change_user_properties i => ∃ o, m' = .res_uc_administrator_change_user_properties o ∧ Password_post_uc_administrator_change_user_properties i o
    | .req_uc_administrator_login_administrator i => ∃ o, m' = .res_uc_administrator_login_administrator o ∧ Password_post_uc_administrator_login_administrator i o
    | _ => m' = m

theorem trace_pre_Password_3_1_3_s2 : ∀ i : L0_3_1_3_s2.Input, L0_3_1_3_s2.Spec.pre i → Password_pre_3_1_3_s2 i := by
  intro i h
  exact h

theorem trace_post_Password_3_1_3_s2 : ∀ (i : L0_3_1_3_s2.Input) (o : L0_3_1_3_s2.Output), L0_3_1_3_s2.Spec.pre i → Password_post_3_1_3_s2 i o → L0_3_1_3_s2.Spec.post i o := by
  intro i o _ h
  exact h

theorem trace_pre_Password_5_3_r5 : ∀ i : L0_5_3_r5.Input, L0_5_3_r5.Spec.pre i → Password_pre_5_3_r5 i := by
  intros
  first
  | (simp_all [Password_pre_5_3_r5, Password_post_5_3_r5, L0_5_3_r5.Spec, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; done)
  | (simp_all [Password_pre_5_3_r5, Password_post_5_3_r5, L0_5_3_r5.Spec, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; omega)
  | (simp_all [Password_pre_5_3_r5, Password_post_5_3_r5, L0_5_3_r5.Spec, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; decide)
  | (simp_all [Password_pre_5_3_r5, Password_post_5_3_r5, L0_5_3_r5.Spec, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; grind)
  | (unfold Password_pre_5_3_r5 Password_post_5_3_r5 at *; simp_all; done)
  | (simp_all [Password_pre_5_3_r5, Password_post_5_3_r5, L0_5_3_r5.Spec, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user])

theorem trace_post_Password_5_3_r5 : ∀ (i : L0_5_3_r5.Input) (o : L0_5_3_r5.Output), L0_5_3_r5.Spec.pre i → Password_post_5_3_r5 i o → L0_5_3_r5.Spec.post i o := by
  intros
  first
  | (simp_all [Password_pre_5_3_r5, Password_post_5_3_r5, L0_5_3_r5.Spec, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; done)
  | (simp_all [Password_pre_5_3_r5, Password_post_5_3_r5, L0_5_3_r5.Spec, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; omega)
  | (simp_all [Password_pre_5_3_r5, Password_post_5_3_r5, L0_5_3_r5.Spec, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; decide)
  | (simp_all [Password_pre_5_3_r5, Password_post_5_3_r5, L0_5_3_r5.Spec, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; grind)
  | (unfold Password_pre_5_3_r5 Password_post_5_3_r5 at *; simp_all; done)
  | (simp_all [Password_pre_5_3_r5, Password_post_5_3_r5, L0_5_3_r5.Spec, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user])

theorem trace_pre_Password_dd_password : ∀ i : L0_dd_password.Input, L0_dd_password.Spec.pre i → Password_pre_dd_password i := by
  intros
  first
  | (simp_all [Password_pre_dd_password, Password_post_dd_password, L0_dd_password.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; done)
  | (simp_all [Password_pre_dd_password, Password_post_dd_password, L0_dd_password.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; omega)
  | (simp_all [Password_pre_dd_password, Password_post_dd_password, L0_dd_password.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; decide)
  | (simp_all [Password_pre_dd_password, Password_post_dd_password, L0_dd_password.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; grind)
  | (unfold Password_pre_dd_password Password_post_dd_password at *; simp_all; done)
  | (simp_all [Password_pre_dd_password, Password_post_dd_password, L0_dd_password.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user])

theorem trace_post_Password_dd_password : ∀ (i : L0_dd_password.Input) (o : L0_dd_password.Output), L0_dd_password.Spec.pre i → Password_post_dd_password i o → L0_dd_password.Spec.post i o := by
  intros
  first
  | (simp_all [Password_pre_dd_password, Password_post_dd_password, L0_dd_password.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; done)
  | (simp_all [Password_pre_dd_password, Password_post_dd_password, L0_dd_password.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; omega)
  | (simp_all [Password_pre_dd_password, Password_post_dd_password, L0_dd_password.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; decide)
  | (simp_all [Password_pre_dd_password, Password_post_dd_password, L0_dd_password.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; grind)
  | (unfold Password_pre_dd_password Password_post_dd_password at *; simp_all; done)
  | (simp_all [Password_pre_dd_password, Password_post_dd_password, L0_dd_password.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user])

theorem trace_pre_Password_uc_administrator_add_user : ∀ i : L0_uc_administrator_add_user.Input, L0_uc_administrator_add_user.Spec.pre i → Password_pre_uc_administrator_add_user i := by
  intro i h
  exact h

theorem trace_post_Password_uc_administrator_add_user : ∀ (i : L0_uc_administrator_add_user.Input) (o : L0_uc_administrator_add_user.Output), L0_uc_administrator_add_user.Spec.pre i → Password_post_uc_administrator_add_user i o → L0_uc_administrator_add_user.Spec.post i o := by
  intro i o _ h
  exact h

theorem trace_pre_Password_uc_administrator_change_user_properties : ∀ i : L0_uc_administrator_change_user_properties.Input, L0_uc_administrator_change_user_properties.Spec.pre i → Password_pre_uc_administrator_change_user_properties i := by
  intros
  first
  | (simp_all [Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, L0_uc_administrator_change_user_properties.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; done)
  | (simp_all [Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, L0_uc_administrator_change_user_properties.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; omega)
  | (simp_all [Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, L0_uc_administrator_change_user_properties.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; decide)
  | (simp_all [Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, L0_uc_administrator_change_user_properties.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; grind)
  | (unfold Password_pre_uc_administrator_change_user_properties Password_post_uc_administrator_change_user_properties at *; simp_all; done)
  | (simp_all [Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, L0_uc_administrator_change_user_properties.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user])

theorem trace_post_Password_uc_administrator_change_user_properties : ∀ (i : L0_uc_administrator_change_user_properties.Input) (o : L0_uc_administrator_change_user_properties.Output), L0_uc_administrator_change_user_properties.Spec.pre i → Password_post_uc_administrator_change_user_properties i o → L0_uc_administrator_change_user_properties.Spec.post i o := by
  intros
  first
  | (simp_all [Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, L0_uc_administrator_change_user_properties.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; done)
  | (simp_all [Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, L0_uc_administrator_change_user_properties.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; omega)
  | (simp_all [Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, L0_uc_administrator_change_user_properties.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; decide)
  | (simp_all [Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, L0_uc_administrator_change_user_properties.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; grind)
  | (unfold Password_pre_uc_administrator_change_user_properties Password_post_uc_administrator_change_user_properties at *; simp_all; done)
  | (simp_all [Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, L0_uc_administrator_change_user_properties.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user])

theorem trace_pre_Password_uc_administrator_login_administrator : ∀ i : L0_uc_administrator_login_administrator.Input, L0_uc_administrator_login_administrator.Spec.pre i → Password_pre_uc_administrator_login_administrator i := by
  intros
  first
  | (simp_all [Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, L0_uc_administrator_login_administrator.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; done)
  | (simp_all [Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, L0_uc_administrator_login_administrator.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; omega)
  | (simp_all [Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, L0_uc_administrator_login_administrator.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; decide)
  | (simp_all [Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, L0_uc_administrator_login_administrator.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; grind)
  | (unfold Password_pre_uc_administrator_login_administrator Password_post_uc_administrator_login_administrator at *; simp_all; done)
  | (simp_all [Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, L0_uc_administrator_login_administrator.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user])

theorem trace_post_Password_uc_administrator_login_administrator : ∀ (i : L0_uc_administrator_login_administrator.Input) (o : L0_uc_administrator_login_administrator.Output), L0_uc_administrator_login_administrator.Spec.pre i → Password_post_uc_administrator_login_administrator i o → L0_uc_administrator_login_administrator.Spec.post i o := by
  intros
  first
  | (simp_all [Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, L0_uc_administrator_login_administrator.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; done)
  | (simp_all [Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, L0_uc_administrator_login_administrator.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; omega)
  | (simp_all [Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, L0_uc_administrator_login_administrator.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; decide)
  | (simp_all [Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, L0_uc_administrator_login_administrator.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user]; grind)
  | (unfold Password_pre_uc_administrator_login_administrator Password_post_uc_administrator_login_administrator at *; simp_all; done)
  | (simp_all [Password_pre_uc_administrator_login_administrator, Password_post_uc_administrator_login_administrator, L0_uc_administrator_login_administrator.Spec, Password_pre_5_3_r5, Password_post_5_3_r5, Password_pre_dd_password, Password_post_dd_password, Password_pre_uc_administrator_change_user_properties, Password_post_uc_administrator_change_user_properties, Password_pre_3_1_3_s2, Password_post_3_1_3_s2, Password_pre_uc_administrator_add_user, Password_post_uc_administrator_add_user])

-- ===== component Email =====

def Email_pre_5_5_r5 (i : L0_5_5_r5.Input) : Prop := i.email ≠ ""
def Email_post_5_5_r5 (i : L0_5_5_r5.Input) (o : L0_5_5_r5.Output) : Prop := 
  o.exists_ = true ↔ i.email.toList.all Char.isLower = true ∧
  i.email.contains '@' ∧
  i.email.contains '.' ∧
  i.email.length ≥ 6

def Email_pre_ci_2 (i : L0_ci_2.Input) : Prop := i.queryType = "technical"
def Email_post_ci_2 (i : L0_ci_2.Input) (o : L0_ci_2.Output) : Prop := 
  o.emailSent = true ∧
  o.emailTo = "admin@example.com" ∧
  o.emailBody = "Query from: " ++ i.queryFrom ++ " Type: " ++ i.queryType

-- harness fallback for UC-customer-login-customer (trace `post` not proved): its contract is its L0 spec
def Email_pre_uc_customer_login_customer (i : L0_uc_customer_login_customer.Input) : Prop := L0_uc_customer_login_customer.Spec.pre i
def Email_post_uc_customer_login_customer (i : L0_uc_customer_login_customer.Input) (o : L0_uc_customer_login_customer.Output) : Prop := L0_uc_customer_login_customer.Spec.post i o

-- harness fallback for UC-sales-person-login-sales-person (trace `post` not proved): its contract is its L0 spec
def Email_pre_uc_sales_person_login_sales_person (i : L0_uc_sales_person_login_sales_person.Input) : Prop := L0_uc_sales_person_login_sales_person.Spec.pre i
def Email_post_uc_sales_person_login_sales_person (i : L0_uc_sales_person_login_sales_person.Input) (o : L0_uc_sales_person_login_sales_person.Output) : Prop := L0_uc_sales_person_login_sales_person.Spec.post i o

/-- Component Email: owns 5.5/R5, CI-2, UC-customer-login-customer, UC-sales-person-login-sales-person. -/
def EmailContract : Contract ProductSysMsg ProductSysMsg where
  pre := fun m => match m with
    | .req_1_4_s2 i => L0_1_4_s2.Spec.pre i
    | .req_1_4_s3 i => L0_1_4_s3.Spec.pre i
    | .req_1_4_s4 i => L0_1_4_s4.Spec.pre i
    | .req_3_1_3_s1 i => L0_3_1_3_s1.Spec.pre i
    | .req_3_1_3_s2 i => L0_3_1_3_s2.Spec.pre i
    | .req_3_1_3_s3 i => L0_3_1_3_s3.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_3_s2 i => L0_3_2_3_s2.Spec.pre i
    | .req_3_3_3_s1 i => L0_3_3_3_s1.Spec.pre i
    | .req_3_3_3_s2 i => L0_3_3_3_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_3_s2 i => L0_3_4_3_s2.Spec.pre i
    | .req_3_4_3_s3 i => L0_3_4_3_s3.Spec.pre i
    | .req_5_1_r1 i => L0_5_1_r1.Spec.pre i
    | .req_5_1_r4 i => L0_5_1_r4.Spec.pre i
    | .req_5_1_r5 i => L0_5_1_r5.Spec.pre i
    | .req_5_1_r6 i => L0_5_1_r6.Spec.pre i
    | .req_5_1_r7 i => L0_5_1_r7.Spec.pre i
    | .req_5_1_r8 i => L0_5_1_r8.Spec.pre i
    | .req_5_3_r1 i => L0_5_3_r1.Spec.pre i
    | .req_5_3_r3 i => L0_5_3_r3.Spec.pre i
    | .req_5_3_r4 i => L0_5_3_r4.Spec.pre i
    | .req_5_3_r5 i => L0_5_3_r5.Spec.pre i
    | .req_5_5_r1 i => L0_5_5_r1.Spec.pre i
    | .req_5_5_r2 i => L0_5_5_r2.Spec.pre i
    | .req_5_5_r5 i => Email_pre_5_5_r5 i
    | .req_ci_1 i => L0_ci_1.Spec.pre i
    | .req_ci_2 i => Email_pre_ci_2 i
    | .req_dd_credit_card_no i => L0_dd_credit_card_no.Spec.pre i
    | .req_dd_e_mail_id i => L0_dd_e_mail_id.Spec.pre i
    | .req_dd_item_id i => L0_dd_item_id.Spec.pre i
    | .req_dd_item_name i => L0_dd_item_name.Spec.pre i
    | .req_dd_name i => L0_dd_name.Spec.pre i
    | .req_dd_order_no i => L0_dd_order_no.Spec.pre i
    | .req_dd_password i => L0_dd_password.Spec.pre i
    | .req_dd_price i => L0_dd_price.Spec.pre i
    | .req_dd_quantity i => L0_dd_quantity.Spec.pre i
    | .req_dd_text_description i => L0_dd_text_description.Spec.pre i
    | .req_dd_total i => L0_dd_total.Spec.pre i
    | .req_dd_tracking_no i => L0_dd_tracking_no.Spec.pre i
    | .req_dd_user_id i => L0_dd_user_id.Spec.pre i
    | .req_si_1_2 i => L0_si_1_2.Spec.pre i
    | .req_uc_administrator_add_user i => L0_uc_administrator_add_user.Spec.pre i
    | .req_uc_administrator_change_user_properties i => L0_uc_administrator_change_user_properties.Spec.pre i
    | .req_uc_administrator_install_plug_ins i => L0_uc_administrator_install_plug_ins.Spec.pre i
    | .req_uc_administrator_login_administrator i => L0_uc_administrator_login_administrator.Spec.pre i
    | .req_uc_administrator_logout_administrator i => L0_uc_administrator_logout_administrator.Spec.pre i
    | .req_uc_administrator_manage_plug_in_options i => L0_uc_administrator_manage_plug_in_options.Spec.pre i
    | .req_uc_customer_add_item_to_cart i => L0_uc_customer_add_item_to_cart.Spec.pre i
    | .req_uc_customer_edit_customer_details i => L0_uc_customer_edit_customer_details.Spec.pre i
    | .req_uc_customer_login_customer i => Email_pre_uc_customer_login_customer i
    | .req_uc_customer_logout_customer i => L0_uc_customer_logout_customer.Spec.pre i
    | .req_uc_customer_register_customer i => L0_uc_customer_register_customer.Spec.pre i
    | .req_uc_sales_person_login_sales_person i => Email_pre_uc_sales_person_login_sales_person i
    | .req_uc_sales_person_logout_sales_person i => L0_uc_sales_person_logout_sales_person.Spec.pre i
    | .req_uc_sales_person_remove_product i => L0_uc_sales_person_remove_product.Spec.pre i
    | .req_uc_sales_person_update_product_attributes i => L0_uc_sales_person_update_product_attributes.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_5_5_r5 i => ∃ o, m' = .res_5_5_r5 o ∧ Email_post_5_5_r5 i o
    | .req_ci_2 i => ∃ o, m' = .res_ci_2 o ∧ Email_post_ci_2 i o
    | .req_uc_customer_login_customer i => ∃ o, m' = .res_uc_customer_login_customer o ∧ Email_post_uc_customer_login_customer i o
    | .req_uc_sales_person_login_sales_person i => ∃ o, m' = .res_uc_sales_person_login_sales_person o ∧ Email_post_uc_sales_person_login_sales_person i o
    | _ => m' = m

theorem trace_pre_Email_5_5_r5 : ∀ i : L0_5_5_r5.Input, L0_5_5_r5.Spec.pre i → Email_pre_5_5_r5 i := by
  intros
  first
  | (simp_all [Email_pre_5_5_r5, Email_post_5_5_r5, L0_5_5_r5.Spec, Email_pre_ci_2, Email_post_ci_2, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person]; done)
  | (simp_all [Email_pre_5_5_r5, Email_post_5_5_r5, L0_5_5_r5.Spec, Email_pre_ci_2, Email_post_ci_2, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person]; omega)
  | (simp_all [Email_pre_5_5_r5, Email_post_5_5_r5, L0_5_5_r5.Spec, Email_pre_ci_2, Email_post_ci_2, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person]; decide)
  | (simp_all [Email_pre_5_5_r5, Email_post_5_5_r5, L0_5_5_r5.Spec, Email_pre_ci_2, Email_post_ci_2, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person]; grind)
  | (unfold Email_pre_5_5_r5 Email_post_5_5_r5 at *; simp_all; done)
  | (simp_all [Email_pre_5_5_r5, Email_post_5_5_r5, L0_5_5_r5.Spec, Email_pre_ci_2, Email_post_ci_2, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person])

theorem trace_post_Email_5_5_r5 : ∀ (i : L0_5_5_r5.Input) (o : L0_5_5_r5.Output), L0_5_5_r5.Spec.pre i → Email_post_5_5_r5 i o → L0_5_5_r5.Spec.post i o := by
  intros
  first
  | (simp_all [Email_pre_5_5_r5, Email_post_5_5_r5, L0_5_5_r5.Spec, Email_pre_ci_2, Email_post_ci_2, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person]; done)
  | (simp_all [Email_pre_5_5_r5, Email_post_5_5_r5, L0_5_5_r5.Spec, Email_pre_ci_2, Email_post_ci_2, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person]; omega)
  | (simp_all [Email_pre_5_5_r5, Email_post_5_5_r5, L0_5_5_r5.Spec, Email_pre_ci_2, Email_post_ci_2, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person]; decide)
  | (simp_all [Email_pre_5_5_r5, Email_post_5_5_r5, L0_5_5_r5.Spec, Email_pre_ci_2, Email_post_ci_2, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person]; grind)
  | (unfold Email_pre_5_5_r5 Email_post_5_5_r5 at *; simp_all; done)
  | (simp_all [Email_pre_5_5_r5, Email_post_5_5_r5, L0_5_5_r5.Spec, Email_pre_ci_2, Email_post_ci_2, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person])

theorem trace_pre_Email_ci_2 : ∀ i : L0_ci_2.Input, L0_ci_2.Spec.pre i → Email_pre_ci_2 i := by
  intros
  first
  | (simp_all [Email_pre_ci_2, Email_post_ci_2, L0_ci_2.Spec, Email_pre_5_5_r5, Email_post_5_5_r5, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person]; done)
  | (simp_all [Email_pre_ci_2, Email_post_ci_2, L0_ci_2.Spec, Email_pre_5_5_r5, Email_post_5_5_r5, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person]; omega)
  | (simp_all [Email_pre_ci_2, Email_post_ci_2, L0_ci_2.Spec, Email_pre_5_5_r5, Email_post_5_5_r5, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person]; decide)
  | (simp_all [Email_pre_ci_2, Email_post_ci_2, L0_ci_2.Spec, Email_pre_5_5_r5, Email_post_5_5_r5, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person]; grind)
  | (unfold Email_pre_ci_2 Email_post_ci_2 at *; simp_all; done)
  | (simp_all [Email_pre_ci_2, Email_post_ci_2, L0_ci_2.Spec, Email_pre_5_5_r5, Email_post_5_5_r5, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person])

theorem trace_post_Email_ci_2 : ∀ (i : L0_ci_2.Input) (o : L0_ci_2.Output), L0_ci_2.Spec.pre i → Email_post_ci_2 i o → L0_ci_2.Spec.post i o := by
  intros
  first
  | (simp_all [Email_pre_ci_2, Email_post_ci_2, L0_ci_2.Spec, Email_pre_5_5_r5, Email_post_5_5_r5, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person]; done)
  | (simp_all [Email_pre_ci_2, Email_post_ci_2, L0_ci_2.Spec, Email_pre_5_5_r5, Email_post_5_5_r5, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person]; omega)
  | (simp_all [Email_pre_ci_2, Email_post_ci_2, L0_ci_2.Spec, Email_pre_5_5_r5, Email_post_5_5_r5, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person]; decide)
  | (simp_all [Email_pre_ci_2, Email_post_ci_2, L0_ci_2.Spec, Email_pre_5_5_r5, Email_post_5_5_r5, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person]; grind)
  | (unfold Email_pre_ci_2 Email_post_ci_2 at *; simp_all; done)
  | (simp_all [Email_pre_ci_2, Email_post_ci_2, L0_ci_2.Spec, Email_pre_5_5_r5, Email_post_5_5_r5, Email_pre_uc_customer_login_customer, Email_post_uc_customer_login_customer, Email_pre_uc_sales_person_login_sales_person, Email_post_uc_sales_person_login_sales_person])

theorem trace_pre_Email_uc_customer_login_customer : ∀ i : L0_uc_customer_login_customer.Input, L0_uc_customer_login_customer.Spec.pre i → Email_pre_uc_customer_login_customer i := by
  intro i h
  exact h

theorem trace_post_Email_uc_customer_login_customer : ∀ (i : L0_uc_customer_login_customer.Input) (o : L0_uc_customer_login_customer.Output), L0_uc_customer_login_customer.Spec.pre i → Email_post_uc_customer_login_customer i o → L0_uc_customer_login_customer.Spec.post i o := by
  intro i o _ h
  exact h

theorem trace_pre_Email_uc_sales_person_login_sales_person : ∀ i : L0_uc_sales_person_login_sales_person.Input, L0_uc_sales_person_login_sales_person.Spec.pre i → Email_pre_uc_sales_person_login_sales_person i := by
  intro i h
  exact h

theorem trace_post_Email_uc_sales_person_login_sales_person : ∀ (i : L0_uc_sales_person_login_sales_person.Input) (o : L0_uc_sales_person_login_sales_person.Output), L0_uc_sales_person_login_sales_person.Spec.pre i → Email_post_uc_sales_person_login_sales_person i o → L0_uc_sales_person_login_sales_person.Spec.post i o := by
  intro i o _ h
  exact h

-- ===== component Product =====

def Product_pre_1_4_s2 (i : L0_1_4_s2.Input) : Prop := i.items = 100
def Product_post_1_4_s2 (i : L0_1_4_s2.Input) (o : L0_1_4_s2.Output) : Prop := 
  o.items = i.items ∧ (o.items = 100 ↔ true)

def Product_pre_1_4_s3 (i : L0_1_4_s3.Input) : Prop := i.purchases.Nodup
def Product_post_1_4_s3 (i : L0_1_4_s3.Input) (o : L0_1_4_s3.Output) : Prop := 
  o.inventory = i.inventory ++ i.purchases

def Product_pre_1_4_s4 (i : L0_1_4_s4.Input) : Prop := 20000 ≤ i.items
def Product_post_1_4_s4 (i : L0_1_4_s4.Input) (o : L0_1_4_s4.Output) : Prop := 
  o.items = i.items ∧ (o.items = i.items ↔ 20000 ≤ i.items)

def Product_pre_3_3_3_s1 (i : L0_3_3_3_s1.Input) : Prop := true
def Product_post_3_3_3_s1 (i : L0_3_3_3_s1.Input) (o : L0_3_3_3_s1.Output) : Prop := 
  o.cart.length = i.cart.length + 1 ∧ o.cart.contains i.productToAdd

def Product_pre_3_3_3_s2 (i : L0_3_3_3_s2.Input) : Prop := i.items.Nodup
def Product_post_3_3_3_s2 (i : L0_3_3_3_s2.Input) (o : L0_3_3_3_s2.Output) : Prop := 
  o.itemCount = (i.items.map (fun x => x.quantity)).sum ∧
  o.totalCost = (i.items.map (fun x => x.quantity * x.price)).sum

def Product_pre_5_1_r5 (i : L0_5_1_r5.Input) : Prop := i.product ≠ ""
def Product_post_5_1_r5 (i : L0_5_1_r5.Input) (o : L0_5_1_r5.Output) : Prop := 
  o.results.length ≤ 100 ∧
  o.elapsedMicros < 1000000 ∧
  (o.results = [] ↔ i.results = []) ∧
  (o.elapsedMicros = 0 ↔ i.elapsedMicros = 0)

def Product_pre_5_5_r1 (i : L0_5_5_r1.Input) : Prop := i.query ≠ ""
def Product_post_5_5_r1 (i : L0_5_5_r1.Input) (o : L0_5_5_r1.Output) : Prop := 
  (∀ it ∈ o.results, it ∈ i.items ∧ L0_5_5_r1.Wanted i it = true) ∧
  (o.results.length < 100 → ∀ it ∈ i.items, L0_5_5_r1.Wanted i it = true → it ∈ o.results) ∧
  o.results.length ≤ 100 ∧
  List.Pairwise (fun a b => a.rating ≥ b.rating) o.results ∧
  (o.message = "No results were found." ↔ o.results = [])

def Product_pre_dd_item_id (i : L0_dd_item_id.Input) : Prop := True
def Product_post_dd_item_id (i : L0_dd_item_id.Input) (o : L0_dd_item_id.Output) : Prop := 
  o.valid = true ↔
  (i.raw.length = 7) ∧
  i.raw.toList.all Char.isAlphanum = true

def Product_pre_dd_item_name (i : L0_dd_item_name.Input) : Prop := True
def Product_post_dd_item_name (i : L0_dd_item_name.Input) (o : L0_dd_item_name.Output) : Prop := 
  o.valid = true ↔
    (1 ≤ i.raw.length ∧ i.raw.length ≤ 50 ∧
     i.raw.toList.all (·.isAlpha) = true)

def Product_pre_dd_price (i : L0_dd_price.Input) : Prop := True
def Product_post_dd_price (i : L0_dd_price.Input) (o : L0_dd_price.Output) : Prop := 
  o.valid = true ↔ i.value ≤ 9999

def Product_pre_dd_quantity (i : L0_dd_quantity.Input) : Prop := True
def Product_post_dd_quantity (i : L0_dd_quantity.Input) (o : L0_dd_quantity.Output) : Prop := 
  o.valid = true ↔ 1 ≤ i.value ∧ i.value ≤ i.max_ref

def Product_pre_dd_text_description (i : L0_dd_text_description.Input) : Prop := True
def Product_post_dd_text_description (i : L0_dd_text_description.Input) (o : L0_dd_text_description.Output) : Prop := 
  o.valid = true ↔
    (1 ≤ i.raw.length ∧ i.raw.length ≤ 100 ∧
     i.raw.toList.all (·.isAlpha) = true)

def Product_pre_dd_total (i : L0_dd_total.Input) : Prop := True
def Product_post_dd_total (i : L0_dd_total.Input) (o : L0_dd_total.Output) : Prop := 
  o.valid = true ↔ i.value ≤ 9999

def Product_pre_uc_customer_add_item_to_cart (i : L0_uc_customer_add_item_to_cart.Input) : Prop := i.signedIn = true
def Product_post_uc_customer_add_item_to_cart (i : L0_uc_customer_add_item_to_cart.Input) (o : L0_uc_customer_add_item_to_cart.Output) : Prop := 
  (o.signedIn = i.signedIn ∧ o.items = i.items) ∧
  (o.cookie ≠ "" ↔ i.items.Nodup)

/-- Component Product: owns 1.4/S2, 1.4/S3, 1.4/S4, 3.3.3/S1, 3.3.3/S2, 5.1/R5, 5.5/R1, DD-item-id, DD-item-name, DD-price, DD-quantity, DD-text-description, DD-total, UC-customer-add-item-to-cart. -/
def ProductContract : Contract ProductSysMsg ProductSysMsg where
  pre := fun m => match m with
    | .req_1_4_s2 i => Product_pre_1_4_s2 i
    | .req_1_4_s3 i => Product_pre_1_4_s3 i
    | .req_1_4_s4 i => Product_pre_1_4_s4 i
    | .req_3_1_3_s1 i => L0_3_1_3_s1.Spec.pre i
    | .req_3_1_3_s2 i => L0_3_1_3_s2.Spec.pre i
    | .req_3_1_3_s3 i => L0_3_1_3_s3.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_3_s2 i => L0_3_2_3_s2.Spec.pre i
    | .req_3_3_3_s1 i => Product_pre_3_3_3_s1 i
    | .req_3_3_3_s2 i => Product_pre_3_3_3_s2 i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_3_s2 i => L0_3_4_3_s2.Spec.pre i
    | .req_3_4_3_s3 i => L0_3_4_3_s3.Spec.pre i
    | .req_5_1_r1 i => L0_5_1_r1.Spec.pre i
    | .req_5_1_r4 i => L0_5_1_r4.Spec.pre i
    | .req_5_1_r5 i => Product_pre_5_1_r5 i
    | .req_5_1_r6 i => L0_5_1_r6.Spec.pre i
    | .req_5_1_r7 i => L0_5_1_r7.Spec.pre i
    | .req_5_1_r8 i => L0_5_1_r8.Spec.pre i
    | .req_5_3_r1 i => L0_5_3_r1.Spec.pre i
    | .req_5_3_r3 i => L0_5_3_r3.Spec.pre i
    | .req_5_3_r4 i => L0_5_3_r4.Spec.pre i
    | .req_5_3_r5 i => L0_5_3_r5.Spec.pre i
    | .req_5_5_r1 i => Product_pre_5_5_r1 i
    | .req_5_5_r2 i => L0_5_5_r2.Spec.pre i
    | .req_5_5_r5 i => L0_5_5_r5.Spec.pre i
    | .req_ci_1 i => L0_ci_1.Spec.pre i
    | .req_ci_2 i => L0_ci_2.Spec.pre i
    | .req_dd_credit_card_no i => L0_dd_credit_card_no.Spec.pre i
    | .req_dd_e_mail_id i => L0_dd_e_mail_id.Spec.pre i
    | .req_dd_item_id i => Product_pre_dd_item_id i
    | .req_dd_item_name i => Product_pre_dd_item_name i
    | .req_dd_name i => L0_dd_name.Spec.pre i
    | .req_dd_order_no i => L0_dd_order_no.Spec.pre i
    | .req_dd_password i => L0_dd_password.Spec.pre i
    | .req_dd_price i => Product_pre_dd_price i
    | .req_dd_quantity i => Product_pre_dd_quantity i
    | .req_dd_text_description i => Product_pre_dd_text_description i
    | .req_dd_total i => Product_pre_dd_total i
    | .req_dd_tracking_no i => L0_dd_tracking_no.Spec.pre i
    | .req_dd_user_id i => L0_dd_user_id.Spec.pre i
    | .req_si_1_2 i => L0_si_1_2.Spec.pre i
    | .req_uc_administrator_add_user i => L0_uc_administrator_add_user.Spec.pre i
    | .req_uc_administrator_change_user_properties i => L0_uc_administrator_change_user_properties.Spec.pre i
    | .req_uc_administrator_install_plug_ins i => L0_uc_administrator_install_plug_ins.Spec.pre i
    | .req_uc_administrator_login_administrator i => L0_uc_administrator_login_administrator.Spec.pre i
    | .req_uc_administrator_logout_administrator i => L0_uc_administrator_logout_administrator.Spec.pre i
    | .req_uc_administrator_manage_plug_in_options i => L0_uc_administrator_manage_plug_in_options.Spec.pre i
    | .req_uc_customer_add_item_to_cart i => Product_pre_uc_customer_add_item_to_cart i
    | .req_uc_customer_edit_customer_details i => L0_uc_customer_edit_customer_details.Spec.pre i
    | .req_uc_customer_login_customer i => L0_uc_customer_login_customer.Spec.pre i
    | .req_uc_customer_logout_customer i => L0_uc_customer_logout_customer.Spec.pre i
    | .req_uc_customer_register_customer i => L0_uc_customer_register_customer.Spec.pre i
    | .req_uc_sales_person_login_sales_person i => L0_uc_sales_person_login_sales_person.Spec.pre i
    | .req_uc_sales_person_logout_sales_person i => L0_uc_sales_person_logout_sales_person.Spec.pre i
    | .req_uc_sales_person_remove_product i => L0_uc_sales_person_remove_product.Spec.pre i
    | .req_uc_sales_person_update_product_attributes i => L0_uc_sales_person_update_product_attributes.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_1_4_s2 i => ∃ o, m' = .res_1_4_s2 o ∧ Product_post_1_4_s2 i o
    | .req_1_4_s3 i => ∃ o, m' = .res_1_4_s3 o ∧ Product_post_1_4_s3 i o
    | .req_1_4_s4 i => ∃ o, m' = .res_1_4_s4 o ∧ Product_post_1_4_s4 i o
    | .req_3_3_3_s1 i => ∃ o, m' = .res_3_3_3_s1 o ∧ Product_post_3_3_3_s1 i o
    | .req_3_3_3_s2 i => ∃ o, m' = .res_3_3_3_s2 o ∧ Product_post_3_3_3_s2 i o
    | .req_5_1_r5 i => ∃ o, m' = .res_5_1_r5 o ∧ Product_post_5_1_r5 i o
    | .req_5_5_r1 i => ∃ o, m' = .res_5_5_r1 o ∧ Product_post_5_5_r1 i o
    | .req_dd_item_id i => ∃ o, m' = .res_dd_item_id o ∧ Product_post_dd_item_id i o
    | .req_dd_item_name i => ∃ o, m' = .res_dd_item_name o ∧ Product_post_dd_item_name i o
    | .req_dd_price i => ∃ o, m' = .res_dd_price o ∧ Product_post_dd_price i o
    | .req_dd_quantity i => ∃ o, m' = .res_dd_quantity o ∧ Product_post_dd_quantity i o
    | .req_dd_text_description i => ∃ o, m' = .res_dd_text_description o ∧ Product_post_dd_text_description i o
    | .req_dd_total i => ∃ o, m' = .res_dd_total o ∧ Product_post_dd_total i o
    | .req_uc_customer_add_item_to_cart i => ∃ o, m' = .res_uc_customer_add_item_to_cart o ∧ Product_post_uc_customer_add_item_to_cart i o
    | _ => m' = m

theorem trace_pre_Product_1_4_s2 : ∀ i : L0_1_4_s2.Input, L0_1_4_s2.Spec.pre i → Product_pre_1_4_s2 i := by
  intros
  first
  | (simp_all [Product_pre_1_4_s2, Product_post_1_4_s2, L0_1_4_s2.Spec, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_1_4_s2, Product_post_1_4_s2, L0_1_4_s2.Spec, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_1_4_s2, Product_post_1_4_s2, L0_1_4_s2.Spec, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_1_4_s2, Product_post_1_4_s2, L0_1_4_s2.Spec, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_1_4_s2 Product_post_1_4_s2 at *; simp_all; done)
  | (simp_all [Product_pre_1_4_s2, Product_post_1_4_s2, L0_1_4_s2.Spec, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_post_Product_1_4_s2 : ∀ (i : L0_1_4_s2.Input) (o : L0_1_4_s2.Output), L0_1_4_s2.Spec.pre i → Product_post_1_4_s2 i o → L0_1_4_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Product_pre_1_4_s2, Product_post_1_4_s2, L0_1_4_s2.Spec, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_1_4_s2, Product_post_1_4_s2, L0_1_4_s2.Spec, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_1_4_s2, Product_post_1_4_s2, L0_1_4_s2.Spec, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_1_4_s2, Product_post_1_4_s2, L0_1_4_s2.Spec, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_1_4_s2 Product_post_1_4_s2 at *; simp_all; done)
  | (simp_all [Product_pre_1_4_s2, Product_post_1_4_s2, L0_1_4_s2.Spec, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_pre_Product_1_4_s3 : ∀ i : L0_1_4_s3.Input, L0_1_4_s3.Spec.pre i → Product_pre_1_4_s3 i := by
  intros
  first
  | (simp_all [Product_pre_1_4_s3, Product_post_1_4_s3, L0_1_4_s3.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_1_4_s3, Product_post_1_4_s3, L0_1_4_s3.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_1_4_s3, Product_post_1_4_s3, L0_1_4_s3.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_1_4_s3, Product_post_1_4_s3, L0_1_4_s3.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_1_4_s3 Product_post_1_4_s3 at *; simp_all; done)
  | (simp_all [Product_pre_1_4_s3, Product_post_1_4_s3, L0_1_4_s3.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_post_Product_1_4_s3 : ∀ (i : L0_1_4_s3.Input) (o : L0_1_4_s3.Output), L0_1_4_s3.Spec.pre i → Product_post_1_4_s3 i o → L0_1_4_s3.Spec.post i o := by
  intros
  first
  | (simp_all [Product_pre_1_4_s3, Product_post_1_4_s3, L0_1_4_s3.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_1_4_s3, Product_post_1_4_s3, L0_1_4_s3.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_1_4_s3, Product_post_1_4_s3, L0_1_4_s3.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_1_4_s3, Product_post_1_4_s3, L0_1_4_s3.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_1_4_s3 Product_post_1_4_s3 at *; simp_all; done)
  | (simp_all [Product_pre_1_4_s3, Product_post_1_4_s3, L0_1_4_s3.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_pre_Product_1_4_s4 : ∀ i : L0_1_4_s4.Input, L0_1_4_s4.Spec.pre i → Product_pre_1_4_s4 i := by
  intros
  first
  | (simp_all [Product_pre_1_4_s4, Product_post_1_4_s4, L0_1_4_s4.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_1_4_s4, Product_post_1_4_s4, L0_1_4_s4.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_1_4_s4, Product_post_1_4_s4, L0_1_4_s4.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_1_4_s4, Product_post_1_4_s4, L0_1_4_s4.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_1_4_s4 Product_post_1_4_s4 at *; simp_all; done)
  | (simp_all [Product_pre_1_4_s4, Product_post_1_4_s4, L0_1_4_s4.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_post_Product_1_4_s4 : ∀ (i : L0_1_4_s4.Input) (o : L0_1_4_s4.Output), L0_1_4_s4.Spec.pre i → Product_post_1_4_s4 i o → L0_1_4_s4.Spec.post i o := by
  intros
  first
  | (simp_all [Product_pre_1_4_s4, Product_post_1_4_s4, L0_1_4_s4.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_1_4_s4, Product_post_1_4_s4, L0_1_4_s4.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_1_4_s4, Product_post_1_4_s4, L0_1_4_s4.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_1_4_s4, Product_post_1_4_s4, L0_1_4_s4.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_1_4_s4 Product_post_1_4_s4 at *; simp_all; done)
  | (simp_all [Product_pre_1_4_s4, Product_post_1_4_s4, L0_1_4_s4.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_pre_Product_3_3_3_s1 : ∀ i : L0_3_3_3_s1.Input, L0_3_3_3_s1.Spec.pre i → Product_pre_3_3_3_s1 i := by
  intros
  first
  | (simp_all [Product_pre_3_3_3_s1, Product_post_3_3_3_s1, L0_3_3_3_s1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_3_3_3_s1, Product_post_3_3_3_s1, L0_3_3_3_s1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_3_3_3_s1, Product_post_3_3_3_s1, L0_3_3_3_s1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_3_3_3_s1, Product_post_3_3_3_s1, L0_3_3_3_s1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_3_3_3_s1 Product_post_3_3_3_s1 at *; simp_all; done)
  | (simp_all [Product_pre_3_3_3_s1, Product_post_3_3_3_s1, L0_3_3_3_s1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_post_Product_3_3_3_s1 : ∀ (i : L0_3_3_3_s1.Input) (o : L0_3_3_3_s1.Output), L0_3_3_3_s1.Spec.pre i → Product_post_3_3_3_s1 i o → L0_3_3_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Product_pre_3_3_3_s1, Product_post_3_3_3_s1, L0_3_3_3_s1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_3_3_3_s1, Product_post_3_3_3_s1, L0_3_3_3_s1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_3_3_3_s1, Product_post_3_3_3_s1, L0_3_3_3_s1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_3_3_3_s1, Product_post_3_3_3_s1, L0_3_3_3_s1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_3_3_3_s1 Product_post_3_3_3_s1 at *; simp_all; done)
  | (simp_all [Product_pre_3_3_3_s1, Product_post_3_3_3_s1, L0_3_3_3_s1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_pre_Product_3_3_3_s2 : ∀ i : L0_3_3_3_s2.Input, L0_3_3_3_s2.Spec.pre i → Product_pre_3_3_3_s2 i := by
  intros
  first
  | (simp_all [Product_pre_3_3_3_s2, Product_post_3_3_3_s2, L0_3_3_3_s2.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_3_3_3_s2, Product_post_3_3_3_s2, L0_3_3_3_s2.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_3_3_3_s2, Product_post_3_3_3_s2, L0_3_3_3_s2.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_3_3_3_s2, Product_post_3_3_3_s2, L0_3_3_3_s2.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_3_3_3_s2 Product_post_3_3_3_s2 at *; simp_all; done)
  | (simp_all [Product_pre_3_3_3_s2, Product_post_3_3_3_s2, L0_3_3_3_s2.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_post_Product_3_3_3_s2 : ∀ (i : L0_3_3_3_s2.Input) (o : L0_3_3_3_s2.Output), L0_3_3_3_s2.Spec.pre i → Product_post_3_3_3_s2 i o → L0_3_3_3_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Product_pre_3_3_3_s2, Product_post_3_3_3_s2, L0_3_3_3_s2.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_3_3_3_s2, Product_post_3_3_3_s2, L0_3_3_3_s2.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_3_3_3_s2, Product_post_3_3_3_s2, L0_3_3_3_s2.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_3_3_3_s2, Product_post_3_3_3_s2, L0_3_3_3_s2.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_3_3_3_s2 Product_post_3_3_3_s2 at *; simp_all; done)
  | (simp_all [Product_pre_3_3_3_s2, Product_post_3_3_3_s2, L0_3_3_3_s2.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_pre_Product_5_1_r5 : ∀ i : L0_5_1_r5.Input, L0_5_1_r5.Spec.pre i → Product_pre_5_1_r5 i := by
  intros
  first
  | (simp_all [Product_pre_5_1_r5, Product_post_5_1_r5, L0_5_1_r5.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_5_1_r5, Product_post_5_1_r5, L0_5_1_r5.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_5_1_r5, Product_post_5_1_r5, L0_5_1_r5.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_5_1_r5, Product_post_5_1_r5, L0_5_1_r5.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_5_1_r5 Product_post_5_1_r5 at *; simp_all; done)
  | (simp_all [Product_pre_5_1_r5, Product_post_5_1_r5, L0_5_1_r5.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_post_Product_5_1_r5 : ∀ (i : L0_5_1_r5.Input) (o : L0_5_1_r5.Output), L0_5_1_r5.Spec.pre i → Product_post_5_1_r5 i o → L0_5_1_r5.Spec.post i o := by
  intros
  first
  | (simp_all [Product_pre_5_1_r5, Product_post_5_1_r5, L0_5_1_r5.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_5_1_r5, Product_post_5_1_r5, L0_5_1_r5.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_5_1_r5, Product_post_5_1_r5, L0_5_1_r5.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_5_1_r5, Product_post_5_1_r5, L0_5_1_r5.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_5_1_r5 Product_post_5_1_r5 at *; simp_all; done)
  | (simp_all [Product_pre_5_1_r5, Product_post_5_1_r5, L0_5_1_r5.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_pre_Product_5_5_r1 : ∀ i : L0_5_5_r1.Input, L0_5_5_r1.Spec.pre i → Product_pre_5_5_r1 i := by
  intros
  first
  | (simp_all [Product_pre_5_5_r1, Product_post_5_5_r1, L0_5_5_r1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_5_5_r1.Wanted]; done)
  | (simp_all [Product_pre_5_5_r1, Product_post_5_5_r1, L0_5_5_r1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_5_5_r1.Wanted]; omega)
  | (simp_all [Product_pre_5_5_r1, Product_post_5_5_r1, L0_5_5_r1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_5_5_r1.Wanted]; decide)
  | (simp_all [Product_pre_5_5_r1, Product_post_5_5_r1, L0_5_5_r1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_5_5_r1.Wanted]; grind)
  | (unfold Product_pre_5_5_r1 Product_post_5_5_r1 at *; simp_all; done)
  | (simp_all [Product_pre_5_5_r1, Product_post_5_5_r1, L0_5_5_r1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_5_5_r1.Wanted])

theorem trace_post_Product_5_5_r1 : ∀ (i : L0_5_5_r1.Input) (o : L0_5_5_r1.Output), L0_5_5_r1.Spec.pre i → Product_post_5_5_r1 i o → L0_5_5_r1.Spec.post i o := by
  intros
  first
  | (simp_all [Product_pre_5_5_r1, Product_post_5_5_r1, L0_5_5_r1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_5_5_r1.Wanted]; done)
  | (simp_all [Product_pre_5_5_r1, Product_post_5_5_r1, L0_5_5_r1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_5_5_r1.Wanted]; omega)
  | (simp_all [Product_pre_5_5_r1, Product_post_5_5_r1, L0_5_5_r1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_5_5_r1.Wanted]; decide)
  | (simp_all [Product_pre_5_5_r1, Product_post_5_5_r1, L0_5_5_r1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_5_5_r1.Wanted]; grind)
  | (unfold Product_pre_5_5_r1 Product_post_5_5_r1 at *; simp_all; done)
  | (simp_all [Product_pre_5_5_r1, Product_post_5_5_r1, L0_5_5_r1.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_5_5_r1.Wanted])

theorem trace_pre_Product_dd_item_id : ∀ i : L0_dd_item_id.Input, L0_dd_item_id.Spec.pre i → Product_pre_dd_item_id i := by
  intros
  first
  | (simp_all [Product_pre_dd_item_id, Product_post_dd_item_id, L0_dd_item_id.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_dd_item_id, Product_post_dd_item_id, L0_dd_item_id.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_dd_item_id, Product_post_dd_item_id, L0_dd_item_id.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_dd_item_id, Product_post_dd_item_id, L0_dd_item_id.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_dd_item_id Product_post_dd_item_id at *; simp_all; done)
  | (simp_all [Product_pre_dd_item_id, Product_post_dd_item_id, L0_dd_item_id.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_post_Product_dd_item_id : ∀ (i : L0_dd_item_id.Input) (o : L0_dd_item_id.Output), L0_dd_item_id.Spec.pre i → Product_post_dd_item_id i o → L0_dd_item_id.Spec.post i o := by
  intros
  first
  | (simp_all [Product_pre_dd_item_id, Product_post_dd_item_id, L0_dd_item_id.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_dd_item_id, Product_post_dd_item_id, L0_dd_item_id.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_dd_item_id, Product_post_dd_item_id, L0_dd_item_id.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_dd_item_id, Product_post_dd_item_id, L0_dd_item_id.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_dd_item_id Product_post_dd_item_id at *; simp_all; done)
  | (simp_all [Product_pre_dd_item_id, Product_post_dd_item_id, L0_dd_item_id.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_pre_Product_dd_item_name : ∀ i : L0_dd_item_name.Input, L0_dd_item_name.Spec.pre i → Product_pre_dd_item_name i := by
  intros
  first
  | (simp_all [Product_pre_dd_item_name, Product_post_dd_item_name, L0_dd_item_name.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_dd_item_name, Product_post_dd_item_name, L0_dd_item_name.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_dd_item_name, Product_post_dd_item_name, L0_dd_item_name.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_dd_item_name, Product_post_dd_item_name, L0_dd_item_name.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_dd_item_name Product_post_dd_item_name at *; simp_all; done)
  | (simp_all [Product_pre_dd_item_name, Product_post_dd_item_name, L0_dd_item_name.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_post_Product_dd_item_name : ∀ (i : L0_dd_item_name.Input) (o : L0_dd_item_name.Output), L0_dd_item_name.Spec.pre i → Product_post_dd_item_name i o → L0_dd_item_name.Spec.post i o := by
  intros
  first
  | (simp_all [Product_pre_dd_item_name, Product_post_dd_item_name, L0_dd_item_name.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_dd_item_name, Product_post_dd_item_name, L0_dd_item_name.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_dd_item_name, Product_post_dd_item_name, L0_dd_item_name.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_dd_item_name, Product_post_dd_item_name, L0_dd_item_name.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_dd_item_name Product_post_dd_item_name at *; simp_all; done)
  | (simp_all [Product_pre_dd_item_name, Product_post_dd_item_name, L0_dd_item_name.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_pre_Product_dd_price : ∀ i : L0_dd_price.Input, L0_dd_price.Spec.pre i → Product_pre_dd_price i := by
  intros
  first
  | (simp_all [Product_pre_dd_price, Product_post_dd_price, L0_dd_price.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_dd_price, Product_post_dd_price, L0_dd_price.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_dd_price, Product_post_dd_price, L0_dd_price.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_dd_price, Product_post_dd_price, L0_dd_price.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_dd_price Product_post_dd_price at *; simp_all; done)
  | (simp_all [Product_pre_dd_price, Product_post_dd_price, L0_dd_price.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_post_Product_dd_price : ∀ (i : L0_dd_price.Input) (o : L0_dd_price.Output), L0_dd_price.Spec.pre i → Product_post_dd_price i o → L0_dd_price.Spec.post i o := by
  intros
  first
  | (simp_all [Product_pre_dd_price, Product_post_dd_price, L0_dd_price.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_dd_price, Product_post_dd_price, L0_dd_price.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_dd_price, Product_post_dd_price, L0_dd_price.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_dd_price, Product_post_dd_price, L0_dd_price.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_dd_price Product_post_dd_price at *; simp_all; done)
  | (simp_all [Product_pre_dd_price, Product_post_dd_price, L0_dd_price.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_pre_Product_dd_quantity : ∀ i : L0_dd_quantity.Input, L0_dd_quantity.Spec.pre i → Product_pre_dd_quantity i := by
  intros
  first
  | (simp_all [Product_pre_dd_quantity, Product_post_dd_quantity, L0_dd_quantity.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_dd_quantity, Product_post_dd_quantity, L0_dd_quantity.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_dd_quantity, Product_post_dd_quantity, L0_dd_quantity.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_dd_quantity, Product_post_dd_quantity, L0_dd_quantity.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_dd_quantity Product_post_dd_quantity at *; simp_all; done)
  | (simp_all [Product_pre_dd_quantity, Product_post_dd_quantity, L0_dd_quantity.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_post_Product_dd_quantity : ∀ (i : L0_dd_quantity.Input) (o : L0_dd_quantity.Output), L0_dd_quantity.Spec.pre i → Product_post_dd_quantity i o → L0_dd_quantity.Spec.post i o := by
  intros
  first
  | (simp_all [Product_pre_dd_quantity, Product_post_dd_quantity, L0_dd_quantity.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_dd_quantity, Product_post_dd_quantity, L0_dd_quantity.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_dd_quantity, Product_post_dd_quantity, L0_dd_quantity.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_dd_quantity, Product_post_dd_quantity, L0_dd_quantity.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_dd_quantity Product_post_dd_quantity at *; simp_all; done)
  | (simp_all [Product_pre_dd_quantity, Product_post_dd_quantity, L0_dd_quantity.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_pre_Product_dd_text_description : ∀ i : L0_dd_text_description.Input, L0_dd_text_description.Spec.pre i → Product_pre_dd_text_description i := by
  intros
  first
  | (simp_all [Product_pre_dd_text_description, Product_post_dd_text_description, L0_dd_text_description.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_dd_text_description, Product_post_dd_text_description, L0_dd_text_description.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_dd_text_description, Product_post_dd_text_description, L0_dd_text_description.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_dd_text_description, Product_post_dd_text_description, L0_dd_text_description.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_dd_text_description Product_post_dd_text_description at *; simp_all; done)
  | (simp_all [Product_pre_dd_text_description, Product_post_dd_text_description, L0_dd_text_description.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_post_Product_dd_text_description : ∀ (i : L0_dd_text_description.Input) (o : L0_dd_text_description.Output), L0_dd_text_description.Spec.pre i → Product_post_dd_text_description i o → L0_dd_text_description.Spec.post i o := by
  intros
  first
  | (simp_all [Product_pre_dd_text_description, Product_post_dd_text_description, L0_dd_text_description.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_dd_text_description, Product_post_dd_text_description, L0_dd_text_description.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_dd_text_description, Product_post_dd_text_description, L0_dd_text_description.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_dd_text_description, Product_post_dd_text_description, L0_dd_text_description.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_dd_text_description Product_post_dd_text_description at *; simp_all; done)
  | (simp_all [Product_pre_dd_text_description, Product_post_dd_text_description, L0_dd_text_description.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_total, Product_post_dd_total, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_pre_Product_dd_total : ∀ i : L0_dd_total.Input, L0_dd_total.Spec.pre i → Product_pre_dd_total i := by
  intros
  first
  | (simp_all [Product_pre_dd_total, Product_post_dd_total, L0_dd_total.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_dd_total, Product_post_dd_total, L0_dd_total.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_dd_total, Product_post_dd_total, L0_dd_total.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_dd_total, Product_post_dd_total, L0_dd_total.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_dd_total Product_post_dd_total at *; simp_all; done)
  | (simp_all [Product_pre_dd_total, Product_post_dd_total, L0_dd_total.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_post_Product_dd_total : ∀ (i : L0_dd_total.Input) (o : L0_dd_total.Output), L0_dd_total.Spec.pre i → Product_post_dd_total i o → L0_dd_total.Spec.post i o := by
  intros
  first
  | (simp_all [Product_pre_dd_total, Product_post_dd_total, L0_dd_total.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; done)
  | (simp_all [Product_pre_dd_total, Product_post_dd_total, L0_dd_total.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; omega)
  | (simp_all [Product_pre_dd_total, Product_post_dd_total, L0_dd_total.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; decide)
  | (simp_all [Product_pre_dd_total, Product_post_dd_total, L0_dd_total.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart]; grind)
  | (unfold Product_pre_dd_total Product_post_dd_total at *; simp_all; done)
  | (simp_all [Product_pre_dd_total, Product_post_dd_total, L0_dd_total.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart])

theorem trace_pre_Product_uc_customer_add_item_to_cart : ∀ i : L0_uc_customer_add_item_to_cart.Input, L0_uc_customer_add_item_to_cart.Spec.pre i → Product_pre_uc_customer_add_item_to_cart i := by
  intros
  first
  | (simp_all [Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_uc_customer_add_item_to_cart.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total]; done)
  | (simp_all [Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_uc_customer_add_item_to_cart.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total]; omega)
  | (simp_all [Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_uc_customer_add_item_to_cart.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total]; decide)
  | (simp_all [Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_uc_customer_add_item_to_cart.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total]; grind)
  | (unfold Product_pre_uc_customer_add_item_to_cart Product_post_uc_customer_add_item_to_cart at *; simp_all; done)
  | (simp_all [Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_uc_customer_add_item_to_cart.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total])

theorem trace_post_Product_uc_customer_add_item_to_cart : ∀ (i : L0_uc_customer_add_item_to_cart.Input) (o : L0_uc_customer_add_item_to_cart.Output), L0_uc_customer_add_item_to_cart.Spec.pre i → Product_post_uc_customer_add_item_to_cart i o → L0_uc_customer_add_item_to_cart.Spec.post i o := by
  intros
  first
  | (simp_all [Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_uc_customer_add_item_to_cart.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total]; done)
  | (simp_all [Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_uc_customer_add_item_to_cart.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total]; omega)
  | (simp_all [Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_uc_customer_add_item_to_cart.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total]; decide)
  | (simp_all [Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_uc_customer_add_item_to_cart.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total]; grind)
  | (unfold Product_pre_uc_customer_add_item_to_cart Product_post_uc_customer_add_item_to_cart at *; simp_all; done)
  | (simp_all [Product_pre_uc_customer_add_item_to_cart, Product_post_uc_customer_add_item_to_cart, L0_uc_customer_add_item_to_cart.Spec, Product_pre_1_4_s2, Product_post_1_4_s2, Product_pre_1_4_s3, Product_post_1_4_s3, Product_pre_1_4_s4, Product_post_1_4_s4, Product_pre_3_3_3_s1, Product_post_3_3_3_s1, Product_pre_3_3_3_s2, Product_post_3_3_3_s2, Product_pre_5_1_r5, Product_post_5_1_r5, Product_pre_5_5_r1, Product_post_5_5_r1, Product_pre_dd_item_id, Product_post_dd_item_id, Product_pre_dd_item_name, Product_post_dd_item_name, Product_pre_dd_price, Product_post_dd_price, Product_pre_dd_quantity, Product_post_dd_quantity, Product_pre_dd_text_description, Product_post_dd_text_description, Product_pre_dd_total, Product_post_dd_total])

-- ===== component Category =====

def Category_pre_3_2_3_s1 (i : L0_3_2_3_s1.Input) : Prop := i.categories.Nodup
def Category_post_3_2_3_s1 (i : L0_3_2_3_s1.Input) (o : L0_3_2_3_s1.Output) : Prop := o.categories = i.categories ∧ o.categories.Nodup

def Category_pre_3_2_3_s2 (i : L0_3_2_3_s2.Input) : Prop := i.categories.Nodup ∧ i.products.Nodup
def Category_post_3_2_3_s2 (i : L0_3_2_3_s2.Input) (o : L0_3_2_3_s2.Output) : Prop := o.categories = i.categories ∧ o.products = i.products

/-- Component Category: owns 3.2.3/S1, 3.2.3/S2. -/
def CategoryContract : Contract ProductSysMsg ProductSysMsg where
  pre := fun m => match m with
    | .req_1_4_s2 i => L0_1_4_s2.Spec.pre i
    | .req_1_4_s3 i => L0_1_4_s3.Spec.pre i
    | .req_1_4_s4 i => L0_1_4_s4.Spec.pre i
    | .req_3_1_3_s1 i => L0_3_1_3_s1.Spec.pre i
    | .req_3_1_3_s2 i => L0_3_1_3_s2.Spec.pre i
    | .req_3_1_3_s3 i => L0_3_1_3_s3.Spec.pre i
    | .req_3_2_3_s1 i => Category_pre_3_2_3_s1 i
    | .req_3_2_3_s2 i => Category_pre_3_2_3_s2 i
    | .req_3_3_3_s1 i => L0_3_3_3_s1.Spec.pre i
    | .req_3_3_3_s2 i => L0_3_3_3_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_3_s2 i => L0_3_4_3_s2.Spec.pre i
    | .req_3_4_3_s3 i => L0_3_4_3_s3.Spec.pre i
    | .req_5_1_r1 i => L0_5_1_r1.Spec.pre i
    | .req_5_1_r4 i => L0_5_1_r4.Spec.pre i
    | .req_5_1_r5 i => L0_5_1_r5.Spec.pre i
    | .req_5_1_r6 i => L0_5_1_r6.Spec.pre i
    | .req_5_1_r7 i => L0_5_1_r7.Spec.pre i
    | .req_5_1_r8 i => L0_5_1_r8.Spec.pre i
    | .req_5_3_r1 i => L0_5_3_r1.Spec.pre i
    | .req_5_3_r3 i => L0_5_3_r3.Spec.pre i
    | .req_5_3_r4 i => L0_5_3_r4.Spec.pre i
    | .req_5_3_r5 i => L0_5_3_r5.Spec.pre i
    | .req_5_5_r1 i => L0_5_5_r1.Spec.pre i
    | .req_5_5_r2 i => L0_5_5_r2.Spec.pre i
    | .req_5_5_r5 i => L0_5_5_r5.Spec.pre i
    | .req_ci_1 i => L0_ci_1.Spec.pre i
    | .req_ci_2 i => L0_ci_2.Spec.pre i
    | .req_dd_credit_card_no i => L0_dd_credit_card_no.Spec.pre i
    | .req_dd_e_mail_id i => L0_dd_e_mail_id.Spec.pre i
    | .req_dd_item_id i => L0_dd_item_id.Spec.pre i
    | .req_dd_item_name i => L0_dd_item_name.Spec.pre i
    | .req_dd_name i => L0_dd_name.Spec.pre i
    | .req_dd_order_no i => L0_dd_order_no.Spec.pre i
    | .req_dd_password i => L0_dd_password.Spec.pre i
    | .req_dd_price i => L0_dd_price.Spec.pre i
    | .req_dd_quantity i => L0_dd_quantity.Spec.pre i
    | .req_dd_text_description i => L0_dd_text_description.Spec.pre i
    | .req_dd_total i => L0_dd_total.Spec.pre i
    | .req_dd_tracking_no i => L0_dd_tracking_no.Spec.pre i
    | .req_dd_user_id i => L0_dd_user_id.Spec.pre i
    | .req_si_1_2 i => L0_si_1_2.Spec.pre i
    | .req_uc_administrator_add_user i => L0_uc_administrator_add_user.Spec.pre i
    | .req_uc_administrator_change_user_properties i => L0_uc_administrator_change_user_properties.Spec.pre i
    | .req_uc_administrator_install_plug_ins i => L0_uc_administrator_install_plug_ins.Spec.pre i
    | .req_uc_administrator_login_administrator i => L0_uc_administrator_login_administrator.Spec.pre i
    | .req_uc_administrator_logout_administrator i => L0_uc_administrator_logout_administrator.Spec.pre i
    | .req_uc_administrator_manage_plug_in_options i => L0_uc_administrator_manage_plug_in_options.Spec.pre i
    | .req_uc_customer_add_item_to_cart i => L0_uc_customer_add_item_to_cart.Spec.pre i
    | .req_uc_customer_edit_customer_details i => L0_uc_customer_edit_customer_details.Spec.pre i
    | .req_uc_customer_login_customer i => L0_uc_customer_login_customer.Spec.pre i
    | .req_uc_customer_logout_customer i => L0_uc_customer_logout_customer.Spec.pre i
    | .req_uc_customer_register_customer i => L0_uc_customer_register_customer.Spec.pre i
    | .req_uc_sales_person_login_sales_person i => L0_uc_sales_person_login_sales_person.Spec.pre i
    | .req_uc_sales_person_logout_sales_person i => L0_uc_sales_person_logout_sales_person.Spec.pre i
    | .req_uc_sales_person_remove_product i => L0_uc_sales_person_remove_product.Spec.pre i
    | .req_uc_sales_person_update_product_attributes i => L0_uc_sales_person_update_product_attributes.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_3_2_3_s1 i => ∃ o, m' = .res_3_2_3_s1 o ∧ Category_post_3_2_3_s1 i o
    | .req_3_2_3_s2 i => ∃ o, m' = .res_3_2_3_s2 o ∧ Category_post_3_2_3_s2 i o
    | _ => m' = m

theorem trace_pre_Category_3_2_3_s1 : ∀ i : L0_3_2_3_s1.Input, L0_3_2_3_s1.Spec.pre i → Category_pre_3_2_3_s1 i := by
  intros
  first
  | (simp_all [Category_pre_3_2_3_s1, Category_post_3_2_3_s1, L0_3_2_3_s1.Spec, Category_pre_3_2_3_s2, Category_post_3_2_3_s2]; done)
  | (simp_all [Category_pre_3_2_3_s1, Category_post_3_2_3_s1, L0_3_2_3_s1.Spec, Category_pre_3_2_3_s2, Category_post_3_2_3_s2]; omega)
  | (simp_all [Category_pre_3_2_3_s1, Category_post_3_2_3_s1, L0_3_2_3_s1.Spec, Category_pre_3_2_3_s2, Category_post_3_2_3_s2]; decide)
  | (simp_all [Category_pre_3_2_3_s1, Category_post_3_2_3_s1, L0_3_2_3_s1.Spec, Category_pre_3_2_3_s2, Category_post_3_2_3_s2]; grind)
  | (unfold Category_pre_3_2_3_s1 Category_post_3_2_3_s1 at *; simp_all; done)
  | (simp_all [Category_pre_3_2_3_s1, Category_post_3_2_3_s1, L0_3_2_3_s1.Spec, Category_pre_3_2_3_s2, Category_post_3_2_3_s2])

theorem trace_post_Category_3_2_3_s1 : ∀ (i : L0_3_2_3_s1.Input) (o : L0_3_2_3_s1.Output), L0_3_2_3_s1.Spec.pre i → Category_post_3_2_3_s1 i o → L0_3_2_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Category_pre_3_2_3_s1, Category_post_3_2_3_s1, L0_3_2_3_s1.Spec, Category_pre_3_2_3_s2, Category_post_3_2_3_s2]; done)
  | (simp_all [Category_pre_3_2_3_s1, Category_post_3_2_3_s1, L0_3_2_3_s1.Spec, Category_pre_3_2_3_s2, Category_post_3_2_3_s2]; omega)
  | (simp_all [Category_pre_3_2_3_s1, Category_post_3_2_3_s1, L0_3_2_3_s1.Spec, Category_pre_3_2_3_s2, Category_post_3_2_3_s2]; decide)
  | (simp_all [Category_pre_3_2_3_s1, Category_post_3_2_3_s1, L0_3_2_3_s1.Spec, Category_pre_3_2_3_s2, Category_post_3_2_3_s2]; grind)
  | (unfold Category_pre_3_2_3_s1 Category_post_3_2_3_s1 at *; simp_all; done)
  | (simp_all [Category_pre_3_2_3_s1, Category_post_3_2_3_s1, L0_3_2_3_s1.Spec, Category_pre_3_2_3_s2, Category_post_3_2_3_s2])

theorem trace_pre_Category_3_2_3_s2 : ∀ i : L0_3_2_3_s2.Input, L0_3_2_3_s2.Spec.pre i → Category_pre_3_2_3_s2 i := by
  intros
  first
  | (simp_all [Category_pre_3_2_3_s2, Category_post_3_2_3_s2, L0_3_2_3_s2.Spec, Category_pre_3_2_3_s1, Category_post_3_2_3_s1]; done)
  | (simp_all [Category_pre_3_2_3_s2, Category_post_3_2_3_s2, L0_3_2_3_s2.Spec, Category_pre_3_2_3_s1, Category_post_3_2_3_s1]; omega)
  | (simp_all [Category_pre_3_2_3_s2, Category_post_3_2_3_s2, L0_3_2_3_s2.Spec, Category_pre_3_2_3_s1, Category_post_3_2_3_s1]; decide)
  | (simp_all [Category_pre_3_2_3_s2, Category_post_3_2_3_s2, L0_3_2_3_s2.Spec, Category_pre_3_2_3_s1, Category_post_3_2_3_s1]; grind)
  | (unfold Category_pre_3_2_3_s2 Category_post_3_2_3_s2 at *; simp_all; done)
  | (simp_all [Category_pre_3_2_3_s2, Category_post_3_2_3_s2, L0_3_2_3_s2.Spec, Category_pre_3_2_3_s1, Category_post_3_2_3_s1])

theorem trace_post_Category_3_2_3_s2 : ∀ (i : L0_3_2_3_s2.Input) (o : L0_3_2_3_s2.Output), L0_3_2_3_s2.Spec.pre i → Category_post_3_2_3_s2 i o → L0_3_2_3_s2.Spec.post i o := by
  intros
  first
  | (simp_all [Category_pre_3_2_3_s2, Category_post_3_2_3_s2, L0_3_2_3_s2.Spec, Category_pre_3_2_3_s1, Category_post_3_2_3_s1]; done)
  | (simp_all [Category_pre_3_2_3_s2, Category_post_3_2_3_s2, L0_3_2_3_s2.Spec, Category_pre_3_2_3_s1, Category_post_3_2_3_s1]; omega)
  | (simp_all [Category_pre_3_2_3_s2, Category_post_3_2_3_s2, L0_3_2_3_s2.Spec, Category_pre_3_2_3_s1, Category_post_3_2_3_s1]; decide)
  | (simp_all [Category_pre_3_2_3_s2, Category_post_3_2_3_s2, L0_3_2_3_s2.Spec, Category_pre_3_2_3_s1, Category_post_3_2_3_s1]; grind)
  | (unfold Category_pre_3_2_3_s2 Category_post_3_2_3_s2 at *; simp_all; done)
  | (simp_all [Category_pre_3_2_3_s2, Category_post_3_2_3_s2, L0_3_2_3_s2.Spec, Category_pre_3_2_3_s1, Category_post_3_2_3_s1])

-- ===== component CreditCard =====

def CreditCard_pre_5_5_r2 (i : L0_5_5_r2.Input) : Prop := i.creditCard ≠ none
def CreditCard_post_5_5_r2 (i : L0_5_5_r2.Input) (o : L0_5_5_r2.Output) : Prop := 
  (o.accepted = true ↔ i.validationPassed) ∧
  o.creditCard = i.creditCard ∧
  o.failedAttempts = i.failedAttempts + 1

-- harness fallback for 5.3/R1 (trace `post` not proved): its contract is its L0 spec
def CreditCard_pre_5_3_r1 (i : L0_5_3_r1.Input) : Prop := L0_5_3_r1.Spec.pre i
def CreditCard_post_5_3_r1 (i : L0_5_3_r1.Input) (o : L0_5_3_r1.Output) : Prop := L0_5_3_r1.Spec.post i o

/-- Component CreditCard: owns 5.3/R1, 5.5/R2. -/
def CreditCardContract : Contract ProductSysMsg ProductSysMsg where
  pre := fun m => match m with
    | .req_1_4_s2 i => L0_1_4_s2.Spec.pre i
    | .req_1_4_s3 i => L0_1_4_s3.Spec.pre i
    | .req_1_4_s4 i => L0_1_4_s4.Spec.pre i
    | .req_3_1_3_s1 i => L0_3_1_3_s1.Spec.pre i
    | .req_3_1_3_s2 i => L0_3_1_3_s2.Spec.pre i
    | .req_3_1_3_s3 i => L0_3_1_3_s3.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_3_s2 i => L0_3_2_3_s2.Spec.pre i
    | .req_3_3_3_s1 i => L0_3_3_3_s1.Spec.pre i
    | .req_3_3_3_s2 i => L0_3_3_3_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_3_s2 i => L0_3_4_3_s2.Spec.pre i
    | .req_3_4_3_s3 i => L0_3_4_3_s3.Spec.pre i
    | .req_5_1_r1 i => L0_5_1_r1.Spec.pre i
    | .req_5_1_r4 i => L0_5_1_r4.Spec.pre i
    | .req_5_1_r5 i => L0_5_1_r5.Spec.pre i
    | .req_5_1_r6 i => L0_5_1_r6.Spec.pre i
    | .req_5_1_r7 i => L0_5_1_r7.Spec.pre i
    | .req_5_1_r8 i => L0_5_1_r8.Spec.pre i
    | .req_5_3_r1 i => CreditCard_pre_5_3_r1 i
    | .req_5_3_r3 i => L0_5_3_r3.Spec.pre i
    | .req_5_3_r4 i => L0_5_3_r4.Spec.pre i
    | .req_5_3_r5 i => L0_5_3_r5.Spec.pre i
    | .req_5_5_r1 i => L0_5_5_r1.Spec.pre i
    | .req_5_5_r2 i => CreditCard_pre_5_5_r2 i
    | .req_5_5_r5 i => L0_5_5_r5.Spec.pre i
    | .req_ci_1 i => L0_ci_1.Spec.pre i
    | .req_ci_2 i => L0_ci_2.Spec.pre i
    | .req_dd_credit_card_no i => L0_dd_credit_card_no.Spec.pre i
    | .req_dd_e_mail_id i => L0_dd_e_mail_id.Spec.pre i
    | .req_dd_item_id i => L0_dd_item_id.Spec.pre i
    | .req_dd_item_name i => L0_dd_item_name.Spec.pre i
    | .req_dd_name i => L0_dd_name.Spec.pre i
    | .req_dd_order_no i => L0_dd_order_no.Spec.pre i
    | .req_dd_password i => L0_dd_password.Spec.pre i
    | .req_dd_price i => L0_dd_price.Spec.pre i
    | .req_dd_quantity i => L0_dd_quantity.Spec.pre i
    | .req_dd_text_description i => L0_dd_text_description.Spec.pre i
    | .req_dd_total i => L0_dd_total.Spec.pre i
    | .req_dd_tracking_no i => L0_dd_tracking_no.Spec.pre i
    | .req_dd_user_id i => L0_dd_user_id.Spec.pre i
    | .req_si_1_2 i => L0_si_1_2.Spec.pre i
    | .req_uc_administrator_add_user i => L0_uc_administrator_add_user.Spec.pre i
    | .req_uc_administrator_change_user_properties i => L0_uc_administrator_change_user_properties.Spec.pre i
    | .req_uc_administrator_install_plug_ins i => L0_uc_administrator_install_plug_ins.Spec.pre i
    | .req_uc_administrator_login_administrator i => L0_uc_administrator_login_administrator.Spec.pre i
    | .req_uc_administrator_logout_administrator i => L0_uc_administrator_logout_administrator.Spec.pre i
    | .req_uc_administrator_manage_plug_in_options i => L0_uc_administrator_manage_plug_in_options.Spec.pre i
    | .req_uc_customer_add_item_to_cart i => L0_uc_customer_add_item_to_cart.Spec.pre i
    | .req_uc_customer_edit_customer_details i => L0_uc_customer_edit_customer_details.Spec.pre i
    | .req_uc_customer_login_customer i => L0_uc_customer_login_customer.Spec.pre i
    | .req_uc_customer_logout_customer i => L0_uc_customer_logout_customer.Spec.pre i
    | .req_uc_customer_register_customer i => L0_uc_customer_register_customer.Spec.pre i
    | .req_uc_sales_person_login_sales_person i => L0_uc_sales_person_login_sales_person.Spec.pre i
    | .req_uc_sales_person_logout_sales_person i => L0_uc_sales_person_logout_sales_person.Spec.pre i
    | .req_uc_sales_person_remove_product i => L0_uc_sales_person_remove_product.Spec.pre i
    | .req_uc_sales_person_update_product_attributes i => L0_uc_sales_person_update_product_attributes.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_5_3_r1 i => ∃ o, m' = .res_5_3_r1 o ∧ CreditCard_post_5_3_r1 i o
    | .req_5_5_r2 i => ∃ o, m' = .res_5_5_r2 o ∧ CreditCard_post_5_5_r2 i o
    | _ => m' = m

theorem trace_pre_CreditCard_5_3_r1 : ∀ i : L0_5_3_r1.Input, L0_5_3_r1.Spec.pre i → CreditCard_pre_5_3_r1 i := by
  intro i h
  exact h

theorem trace_post_CreditCard_5_3_r1 : ∀ (i : L0_5_3_r1.Input) (o : L0_5_3_r1.Output), L0_5_3_r1.Spec.pre i → CreditCard_post_5_3_r1 i o → L0_5_3_r1.Spec.post i o := by
  intro i o _ h
  exact h

theorem trace_pre_CreditCard_5_5_r2 : ∀ i : L0_5_5_r2.Input, L0_5_5_r2.Spec.pre i → CreditCard_pre_5_5_r2 i := by
  intros
  first
  | (simp_all [CreditCard_pre_5_5_r2, CreditCard_post_5_5_r2, L0_5_5_r2.Spec, CreditCard_pre_5_3_r1, CreditCard_post_5_3_r1]; done)
  | (simp_all [CreditCard_pre_5_5_r2, CreditCard_post_5_5_r2, L0_5_5_r2.Spec, CreditCard_pre_5_3_r1, CreditCard_post_5_3_r1]; omega)
  | (simp_all [CreditCard_pre_5_5_r2, CreditCard_post_5_5_r2, L0_5_5_r2.Spec, CreditCard_pre_5_3_r1, CreditCard_post_5_3_r1]; decide)
  | (simp_all [CreditCard_pre_5_5_r2, CreditCard_post_5_5_r2, L0_5_5_r2.Spec, CreditCard_pre_5_3_r1, CreditCard_post_5_3_r1]; grind)
  | (unfold CreditCard_pre_5_5_r2 CreditCard_post_5_5_r2 at *; simp_all; done)
  | (simp_all [CreditCard_pre_5_5_r2, CreditCard_post_5_5_r2, L0_5_5_r2.Spec, CreditCard_pre_5_3_r1, CreditCard_post_5_3_r1])

theorem trace_post_CreditCard_5_5_r2 : ∀ (i : L0_5_5_r2.Input) (o : L0_5_5_r2.Output), L0_5_5_r2.Spec.pre i → CreditCard_post_5_5_r2 i o → L0_5_5_r2.Spec.post i o := by
  intros
  first
  | (simp_all [CreditCard_pre_5_5_r2, CreditCard_post_5_5_r2, L0_5_5_r2.Spec, CreditCard_pre_5_3_r1, CreditCard_post_5_3_r1]; done)
  | (simp_all [CreditCard_pre_5_5_r2, CreditCard_post_5_5_r2, L0_5_5_r2.Spec, CreditCard_pre_5_3_r1, CreditCard_post_5_3_r1]; omega)
  | (simp_all [CreditCard_pre_5_5_r2, CreditCard_post_5_5_r2, L0_5_5_r2.Spec, CreditCard_pre_5_3_r1, CreditCard_post_5_3_r1]; decide)
  | (simp_all [CreditCard_pre_5_5_r2, CreditCard_post_5_5_r2, L0_5_5_r2.Spec, CreditCard_pre_5_3_r1, CreditCard_post_5_3_r1]; grind)
  | (unfold CreditCard_pre_5_5_r2 CreditCard_post_5_5_r2 at *; simp_all; done)
  | (simp_all [CreditCard_pre_5_5_r2, CreditCard_post_5_5_r2, L0_5_5_r2.Spec, CreditCard_pre_5_3_r1, CreditCard_post_5_3_r1])

-- ===== component Session =====

def Session_pre_uc_administrator_logout_administrator (i : L0_uc_administrator_logout_administrator.Input) : Prop := i.session.logged_in
def Session_post_uc_administrator_logout_administrator (i : L0_uc_administrator_logout_administrator.Input) (o : L0_uc_administrator_logout_administrator.Output) : Prop := o.session.logged_in = false ∧ o.session.user = i.session.user

def Session_pre_uc_sales_person_logout_sales_person (i : L0_uc_sales_person_logout_sales_person.Input) : Prop := i.logged_in = true
def Session_post_uc_sales_person_logout_sales_person (i : L0_uc_sales_person_logout_sales_person.Input) (o : L0_uc_sales_person_logout_sales_person.Output) : Prop := o.username = i.username ∧ o.logged_in = false

/-- Component Session: owns UC-administrator-logout-administrator, UC-sales-person-logout-sales-person. -/
def SessionContract : Contract ProductSysMsg ProductSysMsg where
  pre := fun m => match m with
    | .req_1_4_s2 i => L0_1_4_s2.Spec.pre i
    | .req_1_4_s3 i => L0_1_4_s3.Spec.pre i
    | .req_1_4_s4 i => L0_1_4_s4.Spec.pre i
    | .req_3_1_3_s1 i => L0_3_1_3_s1.Spec.pre i
    | .req_3_1_3_s2 i => L0_3_1_3_s2.Spec.pre i
    | .req_3_1_3_s3 i => L0_3_1_3_s3.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_3_s2 i => L0_3_2_3_s2.Spec.pre i
    | .req_3_3_3_s1 i => L0_3_3_3_s1.Spec.pre i
    | .req_3_3_3_s2 i => L0_3_3_3_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_3_s2 i => L0_3_4_3_s2.Spec.pre i
    | .req_3_4_3_s3 i => L0_3_4_3_s3.Spec.pre i
    | .req_5_1_r1 i => L0_5_1_r1.Spec.pre i
    | .req_5_1_r4 i => L0_5_1_r4.Spec.pre i
    | .req_5_1_r5 i => L0_5_1_r5.Spec.pre i
    | .req_5_1_r6 i => L0_5_1_r6.Spec.pre i
    | .req_5_1_r7 i => L0_5_1_r7.Spec.pre i
    | .req_5_1_r8 i => L0_5_1_r8.Spec.pre i
    | .req_5_3_r1 i => L0_5_3_r1.Spec.pre i
    | .req_5_3_r3 i => L0_5_3_r3.Spec.pre i
    | .req_5_3_r4 i => L0_5_3_r4.Spec.pre i
    | .req_5_3_r5 i => L0_5_3_r5.Spec.pre i
    | .req_5_5_r1 i => L0_5_5_r1.Spec.pre i
    | .req_5_5_r2 i => L0_5_5_r2.Spec.pre i
    | .req_5_5_r5 i => L0_5_5_r5.Spec.pre i
    | .req_ci_1 i => L0_ci_1.Spec.pre i
    | .req_ci_2 i => L0_ci_2.Spec.pre i
    | .req_dd_credit_card_no i => L0_dd_credit_card_no.Spec.pre i
    | .req_dd_e_mail_id i => L0_dd_e_mail_id.Spec.pre i
    | .req_dd_item_id i => L0_dd_item_id.Spec.pre i
    | .req_dd_item_name i => L0_dd_item_name.Spec.pre i
    | .req_dd_name i => L0_dd_name.Spec.pre i
    | .req_dd_order_no i => L0_dd_order_no.Spec.pre i
    | .req_dd_password i => L0_dd_password.Spec.pre i
    | .req_dd_price i => L0_dd_price.Spec.pre i
    | .req_dd_quantity i => L0_dd_quantity.Spec.pre i
    | .req_dd_text_description i => L0_dd_text_description.Spec.pre i
    | .req_dd_total i => L0_dd_total.Spec.pre i
    | .req_dd_tracking_no i => L0_dd_tracking_no.Spec.pre i
    | .req_dd_user_id i => L0_dd_user_id.Spec.pre i
    | .req_si_1_2 i => L0_si_1_2.Spec.pre i
    | .req_uc_administrator_add_user i => L0_uc_administrator_add_user.Spec.pre i
    | .req_uc_administrator_change_user_properties i => L0_uc_administrator_change_user_properties.Spec.pre i
    | .req_uc_administrator_install_plug_ins i => L0_uc_administrator_install_plug_ins.Spec.pre i
    | .req_uc_administrator_login_administrator i => L0_uc_administrator_login_administrator.Spec.pre i
    | .req_uc_administrator_logout_administrator i => Session_pre_uc_administrator_logout_administrator i
    | .req_uc_administrator_manage_plug_in_options i => L0_uc_administrator_manage_plug_in_options.Spec.pre i
    | .req_uc_customer_add_item_to_cart i => L0_uc_customer_add_item_to_cart.Spec.pre i
    | .req_uc_customer_edit_customer_details i => L0_uc_customer_edit_customer_details.Spec.pre i
    | .req_uc_customer_login_customer i => L0_uc_customer_login_customer.Spec.pre i
    | .req_uc_customer_logout_customer i => L0_uc_customer_logout_customer.Spec.pre i
    | .req_uc_customer_register_customer i => L0_uc_customer_register_customer.Spec.pre i
    | .req_uc_sales_person_login_sales_person i => L0_uc_sales_person_login_sales_person.Spec.pre i
    | .req_uc_sales_person_logout_sales_person i => Session_pre_uc_sales_person_logout_sales_person i
    | .req_uc_sales_person_remove_product i => L0_uc_sales_person_remove_product.Spec.pre i
    | .req_uc_sales_person_update_product_attributes i => L0_uc_sales_person_update_product_attributes.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_uc_administrator_logout_administrator i => ∃ o, m' = .res_uc_administrator_logout_administrator o ∧ Session_post_uc_administrator_logout_administrator i o
    | .req_uc_sales_person_logout_sales_person i => ∃ o, m' = .res_uc_sales_person_logout_sales_person o ∧ Session_post_uc_sales_person_logout_sales_person i o
    | _ => m' = m

theorem trace_pre_Session_uc_administrator_logout_administrator : ∀ i : L0_uc_administrator_logout_administrator.Input, L0_uc_administrator_logout_administrator.Spec.pre i → Session_pre_uc_administrator_logout_administrator i := by
  intros
  first
  | (simp_all [Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator, L0_uc_administrator_logout_administrator.Spec, Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person]; done)
  | (simp_all [Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator, L0_uc_administrator_logout_administrator.Spec, Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person]; omega)
  | (simp_all [Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator, L0_uc_administrator_logout_administrator.Spec, Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person]; decide)
  | (simp_all [Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator, L0_uc_administrator_logout_administrator.Spec, Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person]; grind)
  | (unfold Session_pre_uc_administrator_logout_administrator Session_post_uc_administrator_logout_administrator at *; simp_all; done)
  | (simp_all [Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator, L0_uc_administrator_logout_administrator.Spec, Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person])

theorem trace_post_Session_uc_administrator_logout_administrator : ∀ (i : L0_uc_administrator_logout_administrator.Input) (o : L0_uc_administrator_logout_administrator.Output), L0_uc_administrator_logout_administrator.Spec.pre i → Session_post_uc_administrator_logout_administrator i o → L0_uc_administrator_logout_administrator.Spec.post i o := by
  intros
  first
  | (simp_all [Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator, L0_uc_administrator_logout_administrator.Spec, Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person]; done)
  | (simp_all [Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator, L0_uc_administrator_logout_administrator.Spec, Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person]; omega)
  | (simp_all [Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator, L0_uc_administrator_logout_administrator.Spec, Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person]; decide)
  | (simp_all [Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator, L0_uc_administrator_logout_administrator.Spec, Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person]; grind)
  | (unfold Session_pre_uc_administrator_logout_administrator Session_post_uc_administrator_logout_administrator at *; simp_all; done)
  | (simp_all [Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator, L0_uc_administrator_logout_administrator.Spec, Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person])

theorem trace_pre_Session_uc_sales_person_logout_sales_person : ∀ i : L0_uc_sales_person_logout_sales_person.Input, L0_uc_sales_person_logout_sales_person.Spec.pre i → Session_pre_uc_sales_person_logout_sales_person i := by
  intros
  first
  | (simp_all [Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person, L0_uc_sales_person_logout_sales_person.Spec, Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator]; done)
  | (simp_all [Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person, L0_uc_sales_person_logout_sales_person.Spec, Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator]; omega)
  | (simp_all [Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person, L0_uc_sales_person_logout_sales_person.Spec, Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator]; decide)
  | (simp_all [Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person, L0_uc_sales_person_logout_sales_person.Spec, Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator]; grind)
  | (unfold Session_pre_uc_sales_person_logout_sales_person Session_post_uc_sales_person_logout_sales_person at *; simp_all; done)
  | (simp_all [Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person, L0_uc_sales_person_logout_sales_person.Spec, Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator])

theorem trace_post_Session_uc_sales_person_logout_sales_person : ∀ (i : L0_uc_sales_person_logout_sales_person.Input) (o : L0_uc_sales_person_logout_sales_person.Output), L0_uc_sales_person_logout_sales_person.Spec.pre i → Session_post_uc_sales_person_logout_sales_person i o → L0_uc_sales_person_logout_sales_person.Spec.post i o := by
  intros
  first
  | (simp_all [Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person, L0_uc_sales_person_logout_sales_person.Spec, Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator]; done)
  | (simp_all [Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person, L0_uc_sales_person_logout_sales_person.Spec, Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator]; omega)
  | (simp_all [Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person, L0_uc_sales_person_logout_sales_person.Spec, Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator]; decide)
  | (simp_all [Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person, L0_uc_sales_person_logout_sales_person.Spec, Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator]; grind)
  | (unfold Session_pre_uc_sales_person_logout_sales_person Session_post_uc_sales_person_logout_sales_person at *; simp_all; done)
  | (simp_all [Session_pre_uc_sales_person_logout_sales_person, Session_post_uc_sales_person_logout_sales_person, L0_uc_sales_person_logout_sales_person.Spec, Session_pre_uc_administrator_logout_administrator, Session_post_uc_administrator_logout_administrator])

-- ===== component Track =====

def Track_pre_ci_1 (i : L0_ci_1.Input) : Prop := i.customerEmail ≠ "" ∧ i.deliveryAddress ≠ "" ∧ i.items.Nodup ∧ i.trackingNumber ≠ ""
def Track_post_ci_1 (i : L0_ci_1.Input) (o : L0_ci_1.Output) : Prop := o.emailSent = true ∧ o.message = "Your order has been confirmed. Your items will be delivered to " ++ i.deliveryAddress ++ " with tracking number " ++ i.trackingNumber

-- harness fallback for DD-tracking-no (trace `post` not proved): its contract is its L0 spec
def Track_pre_dd_tracking_no (i : L0_dd_tracking_no.Input) : Prop := L0_dd_tracking_no.Spec.pre i
def Track_post_dd_tracking_no (i : L0_dd_tracking_no.Input) (o : L0_dd_tracking_no.Output) : Prop := L0_dd_tracking_no.Spec.post i o

/-- Component Track: owns CI-1, DD-tracking-no. -/
def TrackContract : Contract ProductSysMsg ProductSysMsg where
  pre := fun m => match m with
    | .req_1_4_s2 i => L0_1_4_s2.Spec.pre i
    | .req_1_4_s3 i => L0_1_4_s3.Spec.pre i
    | .req_1_4_s4 i => L0_1_4_s4.Spec.pre i
    | .req_3_1_3_s1 i => L0_3_1_3_s1.Spec.pre i
    | .req_3_1_3_s2 i => L0_3_1_3_s2.Spec.pre i
    | .req_3_1_3_s3 i => L0_3_1_3_s3.Spec.pre i
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_3_s2 i => L0_3_2_3_s2.Spec.pre i
    | .req_3_3_3_s1 i => L0_3_3_3_s1.Spec.pre i
    | .req_3_3_3_s2 i => L0_3_3_3_s2.Spec.pre i
    | .req_3_4_3_s1 i => L0_3_4_3_s1.Spec.pre i
    | .req_3_4_3_s2 i => L0_3_4_3_s2.Spec.pre i
    | .req_3_4_3_s3 i => L0_3_4_3_s3.Spec.pre i
    | .req_5_1_r1 i => L0_5_1_r1.Spec.pre i
    | .req_5_1_r4 i => L0_5_1_r4.Spec.pre i
    | .req_5_1_r5 i => L0_5_1_r5.Spec.pre i
    | .req_5_1_r6 i => L0_5_1_r6.Spec.pre i
    | .req_5_1_r7 i => L0_5_1_r7.Spec.pre i
    | .req_5_1_r8 i => L0_5_1_r8.Spec.pre i
    | .req_5_3_r1 i => L0_5_3_r1.Spec.pre i
    | .req_5_3_r3 i => L0_5_3_r3.Spec.pre i
    | .req_5_3_r4 i => L0_5_3_r4.Spec.pre i
    | .req_5_3_r5 i => L0_5_3_r5.Spec.pre i
    | .req_5_5_r1 i => L0_5_5_r1.Spec.pre i
    | .req_5_5_r2 i => L0_5_5_r2.Spec.pre i
    | .req_5_5_r5 i => L0_5_5_r5.Spec.pre i
    | .req_ci_1 i => Track_pre_ci_1 i
    | .req_ci_2 i => L0_ci_2.Spec.pre i
    | .req_dd_credit_card_no i => L0_dd_credit_card_no.Spec.pre i
    | .req_dd_e_mail_id i => L0_dd_e_mail_id.Spec.pre i
    | .req_dd_item_id i => L0_dd_item_id.Spec.pre i
    | .req_dd_item_name i => L0_dd_item_name.Spec.pre i
    | .req_dd_name i => L0_dd_name.Spec.pre i
    | .req_dd_order_no i => L0_dd_order_no.Spec.pre i
    | .req_dd_password i => L0_dd_password.Spec.pre i
    | .req_dd_price i => L0_dd_price.Spec.pre i
    | .req_dd_quantity i => L0_dd_quantity.Spec.pre i
    | .req_dd_text_description i => L0_dd_text_description.Spec.pre i
    | .req_dd_total i => L0_dd_total.Spec.pre i
    | .req_dd_tracking_no i => Track_pre_dd_tracking_no i
    | .req_dd_user_id i => L0_dd_user_id.Spec.pre i
    | .req_si_1_2 i => L0_si_1_2.Spec.pre i
    | .req_uc_administrator_add_user i => L0_uc_administrator_add_user.Spec.pre i
    | .req_uc_administrator_change_user_properties i => L0_uc_administrator_change_user_properties.Spec.pre i
    | .req_uc_administrator_install_plug_ins i => L0_uc_administrator_install_plug_ins.Spec.pre i
    | .req_uc_administrator_login_administrator i => L0_uc_administrator_login_administrator.Spec.pre i
    | .req_uc_administrator_logout_administrator i => L0_uc_administrator_logout_administrator.Spec.pre i
    | .req_uc_administrator_manage_plug_in_options i => L0_uc_administrator_manage_plug_in_options.Spec.pre i
    | .req_uc_customer_add_item_to_cart i => L0_uc_customer_add_item_to_cart.Spec.pre i
    | .req_uc_customer_edit_customer_details i => L0_uc_customer_edit_customer_details.Spec.pre i
    | .req_uc_customer_login_customer i => L0_uc_customer_login_customer.Spec.pre i
    | .req_uc_customer_logout_customer i => L0_uc_customer_logout_customer.Spec.pre i
    | .req_uc_customer_register_customer i => L0_uc_customer_register_customer.Spec.pre i
    | .req_uc_sales_person_login_sales_person i => L0_uc_sales_person_login_sales_person.Spec.pre i
    | .req_uc_sales_person_logout_sales_person i => L0_uc_sales_person_logout_sales_person.Spec.pre i
    | .req_uc_sales_person_remove_product i => L0_uc_sales_person_remove_product.Spec.pre i
    | .req_uc_sales_person_update_product_attributes i => L0_uc_sales_person_update_product_attributes.Spec.pre i
    | _ => True
  post := fun m m' => match m with
    | .req_ci_1 i => ∃ o, m' = .res_ci_1 o ∧ Track_post_ci_1 i o
    | .req_dd_tracking_no i => ∃ o, m' = .res_dd_tracking_no o ∧ Track_post_dd_tracking_no i o
    | _ => m' = m

theorem trace_pre_Track_ci_1 : ∀ i : L0_ci_1.Input, L0_ci_1.Spec.pre i → Track_pre_ci_1 i := by
  intros
  first
  | (simp_all [Track_pre_ci_1, Track_post_ci_1, L0_ci_1.Spec, Track_pre_dd_tracking_no, Track_post_dd_tracking_no]; done)
  | (simp_all [Track_pre_ci_1, Track_post_ci_1, L0_ci_1.Spec, Track_pre_dd_tracking_no, Track_post_dd_tracking_no]; omega)
  | (simp_all [Track_pre_ci_1, Track_post_ci_1, L0_ci_1.Spec, Track_pre_dd_tracking_no, Track_post_dd_tracking_no]; decide)
  | (simp_all [Track_pre_ci_1, Track_post_ci_1, L0_ci_1.Spec, Track_pre_dd_tracking_no, Track_post_dd_tracking_no]; grind)
  | (unfold Track_pre_ci_1 Track_post_ci_1 at *; simp_all; done)
  | (simp_all [Track_pre_ci_1, Track_post_ci_1, L0_ci_1.Spec, Track_pre_dd_tracking_no, Track_post_dd_tracking_no])

theorem trace_post_Track_ci_1 : ∀ (i : L0_ci_1.Input) (o : L0_ci_1.Output), L0_ci_1.Spec.pre i → Track_post_ci_1 i o → L0_ci_1.Spec.post i o := by
  intros
  first
  | (simp_all [Track_pre_ci_1, Track_post_ci_1, L0_ci_1.Spec, Track_pre_dd_tracking_no, Track_post_dd_tracking_no]; done)
  | (simp_all [Track_pre_ci_1, Track_post_ci_1, L0_ci_1.Spec, Track_pre_dd_tracking_no, Track_post_dd_tracking_no]; omega)
  | (simp_all [Track_pre_ci_1, Track_post_ci_1, L0_ci_1.Spec, Track_pre_dd_tracking_no, Track_post_dd_tracking_no]; decide)
  | (simp_all [Track_pre_ci_1, Track_post_ci_1, L0_ci_1.Spec, Track_pre_dd_tracking_no, Track_post_dd_tracking_no]; grind)
  | (unfold Track_pre_ci_1 Track_post_ci_1 at *; simp_all; done)
  | (simp_all [Track_pre_ci_1, Track_post_ci_1, L0_ci_1.Spec, Track_pre_dd_tracking_no, Track_post_dd_tracking_no])

theorem trace_pre_Track_dd_tracking_no : ∀ i : L0_dd_tracking_no.Input, L0_dd_tracking_no.Spec.pre i → Track_pre_dd_tracking_no i := by
  intro i h
  exact h

theorem trace_post_Track_dd_tracking_no : ∀ (i : L0_dd_tracking_no.Input) (o : L0_dd_tracking_no.Output), L0_dd_tracking_no.Spec.pre i → Track_post_dd_tracking_no i o → L0_dd_tracking_no.Spec.post i o := by
  intro i o _ h
  exact h

theorem po1_ElapseMicro_Name : Contract.Compatible ElapseMicroContract NameContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_4_s2 i => cases hpost; exact hpre
  | res_1_4_s2 o => cases hpost; exact trivial
  | req_1_4_s3 i => cases hpost; exact hpre
  | res_1_4_s3 o => cases hpost; exact trivial
  | req_1_4_s4 i => cases hpost; exact hpre
  | res_1_4_s4 o => cases hpost; exact trivial
  | req_3_1_3_s1 i => cases hpost; exact hpre
  | res_3_1_3_s1 o => cases hpost; exact trivial
  | req_3_1_3_s2 i => cases hpost; exact hpre
  | res_3_1_3_s2 o => cases hpost; exact trivial
  | req_3_1_3_s3 i => cases hpost; exact hpre
  | res_3_1_3_s3 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_s2 i => cases hpost; exact hpre
  | res_3_2_3_s2 o => cases hpost; exact trivial
  | req_3_3_3_s1 i => cases hpost; exact hpre
  | res_3_3_3_s1 o => cases hpost; exact trivial
  | req_3_3_3_s2 i => cases hpost; exact hpre
  | res_3_3_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_3_s2 i => cases hpost; exact hpre
  | res_3_4_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s3 i => cases hpost; exact hpre
  | res_3_4_3_s3 o => cases hpost; exact trivial
  | req_5_1_r1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_1_r1 o => cases hpost; exact trivial
  | req_5_1_r4 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_1_r4 o => cases hpost; exact trivial
  | req_5_1_r5 i => cases hpost; exact hpre
  | res_5_1_r5 o => cases hpost; exact trivial
  | req_5_1_r6 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_1_r6 o => cases hpost; exact trivial
  | req_5_1_r7 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_1_r7 o => cases hpost; exact trivial
  | req_5_1_r8 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_1_r8 o => cases hpost; exact trivial
  | req_5_3_r1 i => cases hpost; exact hpre
  | res_5_3_r1 o => cases hpost; exact trivial
  | req_5_3_r3 i => cases hpost; exact hpre
  | res_5_3_r3 o => cases hpost; exact trivial
  | req_5_3_r4 i => cases hpost; exact hpre
  | res_5_3_r4 o => cases hpost; exact trivial
  | req_5_3_r5 i => cases hpost; exact hpre
  | res_5_3_r5 o => cases hpost; exact trivial
  | req_5_5_r1 i => cases hpost; exact hpre
  | res_5_5_r1 o => cases hpost; exact trivial
  | req_5_5_r2 i => cases hpost; exact hpre
  | res_5_5_r2 o => cases hpost; exact trivial
  | req_5_5_r5 i => cases hpost; exact hpre
  | res_5_5_r5 o => cases hpost; exact trivial
  | req_ci_1 i => cases hpost; exact hpre
  | res_ci_1 o => cases hpost; exact trivial
  | req_ci_2 i => cases hpost; exact hpre
  | res_ci_2 o => cases hpost; exact trivial
  | req_dd_credit_card_no i => cases hpost; exact hpre
  | res_dd_credit_card_no o => cases hpost; exact trivial
  | req_dd_e_mail_id i => cases hpost; exact hpre
  | res_dd_e_mail_id o => cases hpost; exact trivial
  | req_dd_item_id i => cases hpost; exact hpre
  | res_dd_item_id o => cases hpost; exact trivial
  | req_dd_item_name i => cases hpost; exact hpre
  | res_dd_item_name o => cases hpost; exact trivial
  | req_dd_name i => cases hpost; exact hpre
  | res_dd_name o => cases hpost; exact trivial
  | req_dd_order_no i => cases hpost; exact hpre
  | res_dd_order_no o => cases hpost; exact trivial
  | req_dd_password i => cases hpost; exact hpre
  | res_dd_password o => cases hpost; exact trivial
  | req_dd_price i => cases hpost; exact hpre
  | res_dd_price o => cases hpost; exact trivial
  | req_dd_quantity i => cases hpost; exact hpre
  | res_dd_quantity o => cases hpost; exact trivial
  | req_dd_text_description i => cases hpost; exact hpre
  | res_dd_text_description o => cases hpost; exact trivial
  | req_dd_total i => cases hpost; exact hpre
  | res_dd_total o => cases hpost; exact trivial
  | req_dd_tracking_no i => cases hpost; exact hpre
  | res_dd_tracking_no o => cases hpost; exact trivial
  | req_dd_user_id i => cases hpost; exact hpre
  | res_dd_user_id o => cases hpost; exact trivial
  | req_si_1_2 i => cases hpost; exact hpre
  | res_si_1_2 o => cases hpost; exact trivial
  | req_uc_administrator_add_user i => cases hpost; exact hpre
  | res_uc_administrator_add_user o => cases hpost; exact trivial
  | req_uc_administrator_change_user_properties i => cases hpost; exact hpre
  | res_uc_administrator_change_user_properties o => cases hpost; exact trivial
  | req_uc_administrator_install_plug_ins i => cases hpost; exact trace_pre_Name_uc_administrator_install_plug_ins i hpre
  | res_uc_administrator_install_plug_ins o => cases hpost; exact trivial
  | req_uc_administrator_login_administrator i => cases hpost; exact hpre
  | res_uc_administrator_login_administrator o => cases hpost; exact trivial
  | req_uc_administrator_logout_administrator i => cases hpost; exact hpre
  | res_uc_administrator_logout_administrator o => cases hpost; exact trivial
  | req_uc_administrator_manage_plug_in_options i => cases hpost; exact trace_pre_Name_uc_administrator_manage_plug_in_options i hpre
  | res_uc_administrator_manage_plug_in_options o => cases hpost; exact trivial
  | req_uc_customer_add_item_to_cart i => cases hpost; exact hpre
  | res_uc_customer_add_item_to_cart o => cases hpost; exact trivial
  | req_uc_customer_edit_customer_details i => cases hpost; exact hpre
  | res_uc_customer_edit_customer_details o => cases hpost; exact trivial
  | req_uc_customer_login_customer i => cases hpost; exact hpre
  | res_uc_customer_login_customer o => cases hpost; exact trivial
  | req_uc_customer_logout_customer i => cases hpost; exact hpre
  | res_uc_customer_logout_customer o => cases hpost; exact trivial
  | req_uc_customer_register_customer i => cases hpost; exact hpre
  | res_uc_customer_register_customer o => cases hpost; exact trivial
  | req_uc_sales_person_login_sales_person i => cases hpost; exact hpre
  | res_uc_sales_person_login_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_logout_sales_person i => cases hpost; exact hpre
  | res_uc_sales_person_logout_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_remove_product i => cases hpost; exact trace_pre_Name_uc_sales_person_remove_product i hpre
  | res_uc_sales_person_remove_product o => cases hpost; exact trivial
  | req_uc_sales_person_update_product_attributes i => cases hpost; exact trace_pre_Name_uc_sales_person_update_product_attributes i hpre
  | res_uc_sales_person_update_product_attributes o => cases hpost; exact trivial

theorem po1_Name_Order : Contract.Compatible NameContract OrderContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_4_s2 i => cases hpost; exact hpre
  | res_1_4_s2 o => cases hpost; exact trivial
  | req_1_4_s3 i => cases hpost; exact hpre
  | res_1_4_s3 o => cases hpost; exact trivial
  | req_1_4_s4 i => cases hpost; exact hpre
  | res_1_4_s4 o => cases hpost; exact trivial
  | req_3_1_3_s1 i => cases hpost; exact hpre
  | res_3_1_3_s1 o => cases hpost; exact trivial
  | req_3_1_3_s2 i => cases hpost; exact hpre
  | res_3_1_3_s2 o => cases hpost; exact trivial
  | req_3_1_3_s3 i => cases hpost; exact hpre
  | res_3_1_3_s3 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_s2 i => cases hpost; exact hpre
  | res_3_2_3_s2 o => cases hpost; exact trivial
  | req_3_3_3_s1 i => cases hpost; exact hpre
  | res_3_3_3_s1 o => cases hpost; exact trivial
  | req_3_3_3_s2 i => cases hpost; exact hpre
  | res_3_3_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_3_s2 i => cases hpost; exact trace_pre_Order_3_4_3_s2 i hpre
  | res_3_4_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s3 i => cases hpost; exact trace_pre_Order_3_4_3_s3 i hpre
  | res_3_4_3_s3 o => cases hpost; exact trivial
  | req_5_1_r1 i => cases hpost; exact hpre
  | res_5_1_r1 o => cases hpost; exact trivial
  | req_5_1_r4 i => cases hpost; exact hpre
  | res_5_1_r4 o => cases hpost; exact trivial
  | req_5_1_r5 i => cases hpost; exact hpre
  | res_5_1_r5 o => cases hpost; exact trivial
  | req_5_1_r6 i => cases hpost; exact hpre
  | res_5_1_r6 o => cases hpost; exact trivial
  | req_5_1_r7 i => cases hpost; exact hpre
  | res_5_1_r7 o => cases hpost; exact trivial
  | req_5_1_r8 i => cases hpost; exact hpre
  | res_5_1_r8 o => cases hpost; exact trivial
  | req_5_3_r1 i => cases hpost; exact hpre
  | res_5_3_r1 o => cases hpost; exact trivial
  | req_5_3_r3 i => cases hpost; exact hpre
  | res_5_3_r3 o => cases hpost; exact trivial
  | req_5_3_r4 i => cases hpost; exact hpre
  | res_5_3_r4 o => cases hpost; exact trivial
  | req_5_3_r5 i => cases hpost; exact hpre
  | res_5_3_r5 o => cases hpost; exact trivial
  | req_5_5_r1 i => cases hpost; exact hpre
  | res_5_5_r1 o => cases hpost; exact trivial
  | req_5_5_r2 i => cases hpost; exact hpre
  | res_5_5_r2 o => cases hpost; exact trivial
  | req_5_5_r5 i => cases hpost; exact hpre
  | res_5_5_r5 o => cases hpost; exact trivial
  | req_ci_1 i => cases hpost; exact hpre
  | res_ci_1 o => cases hpost; exact trivial
  | req_ci_2 i => cases hpost; exact hpre
  | res_ci_2 o => cases hpost; exact trivial
  | req_dd_credit_card_no i => cases hpost; exact hpre
  | res_dd_credit_card_no o => cases hpost; exact trivial
  | req_dd_e_mail_id i => cases hpost; exact hpre
  | res_dd_e_mail_id o => cases hpost; exact trivial
  | req_dd_item_id i => cases hpost; exact hpre
  | res_dd_item_id o => cases hpost; exact trivial
  | req_dd_item_name i => cases hpost; exact hpre
  | res_dd_item_name o => cases hpost; exact trivial
  | req_dd_name i => cases hpost; exact hpre
  | res_dd_name o => cases hpost; exact trivial
  | req_dd_order_no i => cases hpost; exact trace_pre_Order_dd_order_no i hpre
  | res_dd_order_no o => cases hpost; exact trivial
  | req_dd_password i => cases hpost; exact hpre
  | res_dd_password o => cases hpost; exact trivial
  | req_dd_price i => cases hpost; exact hpre
  | res_dd_price o => cases hpost; exact trivial
  | req_dd_quantity i => cases hpost; exact hpre
  | res_dd_quantity o => cases hpost; exact trivial
  | req_dd_text_description i => cases hpost; exact hpre
  | res_dd_text_description o => cases hpost; exact trivial
  | req_dd_total i => cases hpost; exact hpre
  | res_dd_total o => cases hpost; exact trivial
  | req_dd_tracking_no i => cases hpost; exact hpre
  | res_dd_tracking_no o => cases hpost; exact trivial
  | req_dd_user_id i => cases hpost; exact hpre
  | res_dd_user_id o => cases hpost; exact trivial
  | req_si_1_2 i => cases hpost; exact trace_pre_Order_si_1_2 i hpre
  | res_si_1_2 o => cases hpost; exact trivial
  | req_uc_administrator_add_user i => cases hpost; exact hpre
  | res_uc_administrator_add_user o => cases hpost; exact trivial
  | req_uc_administrator_change_user_properties i => cases hpost; exact hpre
  | res_uc_administrator_change_user_properties o => cases hpost; exact trivial
  | req_uc_administrator_install_plug_ins i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_uc_administrator_install_plug_ins o => cases hpost; exact trivial
  | req_uc_administrator_login_administrator i => cases hpost; exact hpre
  | res_uc_administrator_login_administrator o => cases hpost; exact trivial
  | req_uc_administrator_logout_administrator i => cases hpost; exact hpre
  | res_uc_administrator_logout_administrator o => cases hpost; exact trivial
  | req_uc_administrator_manage_plug_in_options i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_uc_administrator_manage_plug_in_options o => cases hpost; exact trivial
  | req_uc_customer_add_item_to_cart i => cases hpost; exact hpre
  | res_uc_customer_add_item_to_cart o => cases hpost; exact trivial
  | req_uc_customer_edit_customer_details i => cases hpost; exact hpre
  | res_uc_customer_edit_customer_details o => cases hpost; exact trivial
  | req_uc_customer_login_customer i => cases hpost; exact hpre
  | res_uc_customer_login_customer o => cases hpost; exact trivial
  | req_uc_customer_logout_customer i => cases hpost; exact trace_pre_Order_uc_customer_logout_customer i hpre
  | res_uc_customer_logout_customer o => cases hpost; exact trivial
  | req_uc_customer_register_customer i => cases hpost; exact hpre
  | res_uc_customer_register_customer o => cases hpost; exact trivial
  | req_uc_sales_person_login_sales_person i => cases hpost; exact hpre
  | res_uc_sales_person_login_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_logout_sales_person i => cases hpost; exact hpre
  | res_uc_sales_person_logout_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_remove_product i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_uc_sales_person_remove_product o => cases hpost; exact trivial
  | req_uc_sales_person_update_product_attributes i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_uc_sales_person_update_product_attributes o => cases hpost; exact trivial

theorem po1_Order_Account : Contract.Compatible OrderContract AccountContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_4_s2 i => cases hpost; exact hpre
  | res_1_4_s2 o => cases hpost; exact trivial
  | req_1_4_s3 i => cases hpost; exact hpre
  | res_1_4_s3 o => cases hpost; exact trivial
  | req_1_4_s4 i => cases hpost; exact hpre
  | res_1_4_s4 o => cases hpost; exact trivial
  | req_3_1_3_s1 i => cases hpost; exact trace_pre_Account_3_1_3_s1 i hpre
  | res_3_1_3_s1 o => cases hpost; exact trivial
  | req_3_1_3_s2 i => cases hpost; exact hpre
  | res_3_1_3_s2 o => cases hpost; exact trivial
  | req_3_1_3_s3 i => cases hpost; exact trace_pre_Account_3_1_3_s3 i hpre
  | res_3_1_3_s3 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_s2 i => cases hpost; exact hpre
  | res_3_2_3_s2 o => cases hpost; exact trivial
  | req_3_3_3_s1 i => cases hpost; exact hpre
  | res_3_3_3_s1 o => cases hpost; exact trivial
  | req_3_3_3_s2 i => cases hpost; exact hpre
  | res_3_3_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact trace_pre_Account_3_4_3_s1 i hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_3_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_4_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_4_3_s3 o => cases hpost; exact trivial
  | req_5_1_r1 i => cases hpost; exact hpre
  | res_5_1_r1 o => cases hpost; exact trivial
  | req_5_1_r4 i => cases hpost; exact hpre
  | res_5_1_r4 o => cases hpost; exact trivial
  | req_5_1_r5 i => cases hpost; exact hpre
  | res_5_1_r5 o => cases hpost; exact trivial
  | req_5_1_r6 i => cases hpost; exact hpre
  | res_5_1_r6 o => cases hpost; exact trivial
  | req_5_1_r7 i => cases hpost; exact hpre
  | res_5_1_r7 o => cases hpost; exact trivial
  | req_5_1_r8 i => cases hpost; exact hpre
  | res_5_1_r8 o => cases hpost; exact trivial
  | req_5_3_r1 i => cases hpost; exact hpre
  | res_5_3_r1 o => cases hpost; exact trivial
  | req_5_3_r3 i => cases hpost; exact trace_pre_Account_5_3_r3 i hpre
  | res_5_3_r3 o => cases hpost; exact trivial
  | req_5_3_r4 i => cases hpost; exact trace_pre_Account_5_3_r4 i hpre
  | res_5_3_r4 o => cases hpost; exact trivial
  | req_5_3_r5 i => cases hpost; exact hpre
  | res_5_3_r5 o => cases hpost; exact trivial
  | req_5_5_r1 i => cases hpost; exact hpre
  | res_5_5_r1 o => cases hpost; exact trivial
  | req_5_5_r2 i => cases hpost; exact hpre
  | res_5_5_r2 o => cases hpost; exact trivial
  | req_5_5_r5 i => cases hpost; exact hpre
  | res_5_5_r5 o => cases hpost; exact trivial
  | req_ci_1 i => cases hpost; exact hpre
  | res_ci_1 o => cases hpost; exact trivial
  | req_ci_2 i => cases hpost; exact hpre
  | res_ci_2 o => cases hpost; exact trivial
  | req_dd_credit_card_no i => cases hpost; exact trace_pre_Account_dd_credit_card_no i hpre
  | res_dd_credit_card_no o => cases hpost; exact trivial
  | req_dd_e_mail_id i => cases hpost; exact trace_pre_Account_dd_e_mail_id i hpre
  | res_dd_e_mail_id o => cases hpost; exact trivial
  | req_dd_item_id i => cases hpost; exact hpre
  | res_dd_item_id o => cases hpost; exact trivial
  | req_dd_item_name i => cases hpost; exact hpre
  | res_dd_item_name o => cases hpost; exact trivial
  | req_dd_name i => cases hpost; exact trace_pre_Account_dd_name i hpre
  | res_dd_name o => cases hpost; exact trivial
  | req_dd_order_no i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_dd_order_no o => cases hpost; exact trivial
  | req_dd_password i => cases hpost; exact hpre
  | res_dd_password o => cases hpost; exact trivial
  | req_dd_price i => cases hpost; exact hpre
  | res_dd_price o => cases hpost; exact trivial
  | req_dd_quantity i => cases hpost; exact hpre
  | res_dd_quantity o => cases hpost; exact trivial
  | req_dd_text_description i => cases hpost; exact hpre
  | res_dd_text_description o => cases hpost; exact trivial
  | req_dd_total i => cases hpost; exact hpre
  | res_dd_total o => cases hpost; exact trivial
  | req_dd_tracking_no i => cases hpost; exact hpre
  | res_dd_tracking_no o => cases hpost; exact trivial
  | req_dd_user_id i => cases hpost; exact trace_pre_Account_dd_user_id i hpre
  | res_dd_user_id o => cases hpost; exact trivial
  | req_si_1_2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_si_1_2 o => cases hpost; exact trivial
  | req_uc_administrator_add_user i => cases hpost; exact hpre
  | res_uc_administrator_add_user o => cases hpost; exact trivial
  | req_uc_administrator_change_user_properties i => cases hpost; exact hpre
  | res_uc_administrator_change_user_properties o => cases hpost; exact trivial
  | req_uc_administrator_install_plug_ins i => cases hpost; exact hpre
  | res_uc_administrator_install_plug_ins o => cases hpost; exact trivial
  | req_uc_administrator_login_administrator i => cases hpost; exact hpre
  | res_uc_administrator_login_administrator o => cases hpost; exact trivial
  | req_uc_administrator_logout_administrator i => cases hpost; exact hpre
  | res_uc_administrator_logout_administrator o => cases hpost; exact trivial
  | req_uc_administrator_manage_plug_in_options i => cases hpost; exact hpre
  | res_uc_administrator_manage_plug_in_options o => cases hpost; exact trivial
  | req_uc_customer_add_item_to_cart i => cases hpost; exact hpre
  | res_uc_customer_add_item_to_cart o => cases hpost; exact trivial
  | req_uc_customer_edit_customer_details i => cases hpost; exact trace_pre_Account_uc_customer_edit_customer_details i hpre
  | res_uc_customer_edit_customer_details o => cases hpost; exact trivial
  | req_uc_customer_login_customer i => cases hpost; exact hpre
  | res_uc_customer_login_customer o => cases hpost; exact trivial
  | req_uc_customer_logout_customer i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_uc_customer_logout_customer o => cases hpost; exact trivial
  | req_uc_customer_register_customer i => cases hpost; exact trace_pre_Account_uc_customer_register_customer i hpre
  | res_uc_customer_register_customer o => cases hpost; exact trivial
  | req_uc_sales_person_login_sales_person i => cases hpost; exact hpre
  | res_uc_sales_person_login_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_logout_sales_person i => cases hpost; exact hpre
  | res_uc_sales_person_logout_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_remove_product i => cases hpost; exact hpre
  | res_uc_sales_person_remove_product o => cases hpost; exact trivial
  | req_uc_sales_person_update_product_attributes i => cases hpost; exact hpre
  | res_uc_sales_person_update_product_attributes o => cases hpost; exact trivial

theorem po1_Account_Password : Contract.Compatible AccountContract PasswordContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_4_s2 i => cases hpost; exact hpre
  | res_1_4_s2 o => cases hpost; exact trivial
  | req_1_4_s3 i => cases hpost; exact hpre
  | res_1_4_s3 o => cases hpost; exact trivial
  | req_1_4_s4 i => cases hpost; exact hpre
  | res_1_4_s4 o => cases hpost; exact trivial
  | req_3_1_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_3_s1 o => cases hpost; exact trivial
  | req_3_1_3_s2 i => cases hpost; exact trace_pre_Password_3_1_3_s2 i hpre
  | res_3_1_3_s2 o => cases hpost; exact trivial
  | req_3_1_3_s3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_3_s3 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_s2 i => cases hpost; exact hpre
  | res_3_2_3_s2 o => cases hpost; exact trivial
  | req_3_3_3_s1 i => cases hpost; exact hpre
  | res_3_3_3_s1 o => cases hpost; exact trivial
  | req_3_3_3_s2 i => cases hpost; exact hpre
  | res_3_3_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_3_s2 i => cases hpost; exact hpre
  | res_3_4_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s3 i => cases hpost; exact hpre
  | res_3_4_3_s3 o => cases hpost; exact trivial
  | req_5_1_r1 i => cases hpost; exact hpre
  | res_5_1_r1 o => cases hpost; exact trivial
  | req_5_1_r4 i => cases hpost; exact hpre
  | res_5_1_r4 o => cases hpost; exact trivial
  | req_5_1_r5 i => cases hpost; exact hpre
  | res_5_1_r5 o => cases hpost; exact trivial
  | req_5_1_r6 i => cases hpost; exact hpre
  | res_5_1_r6 o => cases hpost; exact trivial
  | req_5_1_r7 i => cases hpost; exact hpre
  | res_5_1_r7 o => cases hpost; exact trivial
  | req_5_1_r8 i => cases hpost; exact hpre
  | res_5_1_r8 o => cases hpost; exact trivial
  | req_5_3_r1 i => cases hpost; exact hpre
  | res_5_3_r1 o => cases hpost; exact trivial
  | req_5_3_r3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_3_r3 o => cases hpost; exact trivial
  | req_5_3_r4 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_3_r4 o => cases hpost; exact trivial
  | req_5_3_r5 i => cases hpost; exact trace_pre_Password_5_3_r5 i hpre
  | res_5_3_r5 o => cases hpost; exact trivial
  | req_5_5_r1 i => cases hpost; exact hpre
  | res_5_5_r1 o => cases hpost; exact trivial
  | req_5_5_r2 i => cases hpost; exact hpre
  | res_5_5_r2 o => cases hpost; exact trivial
  | req_5_5_r5 i => cases hpost; exact hpre
  | res_5_5_r5 o => cases hpost; exact trivial
  | req_ci_1 i => cases hpost; exact hpre
  | res_ci_1 o => cases hpost; exact trivial
  | req_ci_2 i => cases hpost; exact hpre
  | res_ci_2 o => cases hpost; exact trivial
  | req_dd_credit_card_no i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_dd_credit_card_no o => cases hpost; exact trivial
  | req_dd_e_mail_id i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_dd_e_mail_id o => cases hpost; exact trivial
  | req_dd_item_id i => cases hpost; exact hpre
  | res_dd_item_id o => cases hpost; exact trivial
  | req_dd_item_name i => cases hpost; exact hpre
  | res_dd_item_name o => cases hpost; exact trivial
  | req_dd_name i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_dd_name o => cases hpost; exact trivial
  | req_dd_order_no i => cases hpost; exact hpre
  | res_dd_order_no o => cases hpost; exact trivial
  | req_dd_password i => cases hpost; exact trace_pre_Password_dd_password i hpre
  | res_dd_password o => cases hpost; exact trivial
  | req_dd_price i => cases hpost; exact hpre
  | res_dd_price o => cases hpost; exact trivial
  | req_dd_quantity i => cases hpost; exact hpre
  | res_dd_quantity o => cases hpost; exact trivial
  | req_dd_text_description i => cases hpost; exact hpre
  | res_dd_text_description o => cases hpost; exact trivial
  | req_dd_total i => cases hpost; exact hpre
  | res_dd_total o => cases hpost; exact trivial
  | req_dd_tracking_no i => cases hpost; exact hpre
  | res_dd_tracking_no o => cases hpost; exact trivial
  | req_dd_user_id i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_dd_user_id o => cases hpost; exact trivial
  | req_si_1_2 i => cases hpost; exact hpre
  | res_si_1_2 o => cases hpost; exact trivial
  | req_uc_administrator_add_user i => cases hpost; exact trace_pre_Password_uc_administrator_add_user i hpre
  | res_uc_administrator_add_user o => cases hpost; exact trivial
  | req_uc_administrator_change_user_properties i => cases hpost; exact trace_pre_Password_uc_administrator_change_user_properties i hpre
  | res_uc_administrator_change_user_properties o => cases hpost; exact trivial
  | req_uc_administrator_install_plug_ins i => cases hpost; exact hpre
  | res_uc_administrator_install_plug_ins o => cases hpost; exact trivial
  | req_uc_administrator_login_administrator i => cases hpost; exact trace_pre_Password_uc_administrator_login_administrator i hpre
  | res_uc_administrator_login_administrator o => cases hpost; exact trivial
  | req_uc_administrator_logout_administrator i => cases hpost; exact hpre
  | res_uc_administrator_logout_administrator o => cases hpost; exact trivial
  | req_uc_administrator_manage_plug_in_options i => cases hpost; exact hpre
  | res_uc_administrator_manage_plug_in_options o => cases hpost; exact trivial
  | req_uc_customer_add_item_to_cart i => cases hpost; exact hpre
  | res_uc_customer_add_item_to_cart o => cases hpost; exact trivial
  | req_uc_customer_edit_customer_details i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_uc_customer_edit_customer_details o => cases hpost; exact trivial
  | req_uc_customer_login_customer i => cases hpost; exact hpre
  | res_uc_customer_login_customer o => cases hpost; exact trivial
  | req_uc_customer_logout_customer i => cases hpost; exact hpre
  | res_uc_customer_logout_customer o => cases hpost; exact trivial
  | req_uc_customer_register_customer i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_uc_customer_register_customer o => cases hpost; exact trivial
  | req_uc_sales_person_login_sales_person i => cases hpost; exact hpre
  | res_uc_sales_person_login_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_logout_sales_person i => cases hpost; exact hpre
  | res_uc_sales_person_logout_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_remove_product i => cases hpost; exact hpre
  | res_uc_sales_person_remove_product o => cases hpost; exact trivial
  | req_uc_sales_person_update_product_attributes i => cases hpost; exact hpre
  | res_uc_sales_person_update_product_attributes o => cases hpost; exact trivial

theorem po1_Password_Email : Contract.Compatible PasswordContract EmailContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_4_s2 i => cases hpost; exact hpre
  | res_1_4_s2 o => cases hpost; exact trivial
  | req_1_4_s3 i => cases hpost; exact hpre
  | res_1_4_s3 o => cases hpost; exact trivial
  | req_1_4_s4 i => cases hpost; exact hpre
  | res_1_4_s4 o => cases hpost; exact trivial
  | req_3_1_3_s1 i => cases hpost; exact hpre
  | res_3_1_3_s1 o => cases hpost; exact trivial
  | req_3_1_3_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_1_3_s2 o => cases hpost; exact trivial
  | req_3_1_3_s3 i => cases hpost; exact hpre
  | res_3_1_3_s3 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_s2 i => cases hpost; exact hpre
  | res_3_2_3_s2 o => cases hpost; exact trivial
  | req_3_3_3_s1 i => cases hpost; exact hpre
  | res_3_3_3_s1 o => cases hpost; exact trivial
  | req_3_3_3_s2 i => cases hpost; exact hpre
  | res_3_3_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_3_s2 i => cases hpost; exact hpre
  | res_3_4_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s3 i => cases hpost; exact hpre
  | res_3_4_3_s3 o => cases hpost; exact trivial
  | req_5_1_r1 i => cases hpost; exact hpre
  | res_5_1_r1 o => cases hpost; exact trivial
  | req_5_1_r4 i => cases hpost; exact hpre
  | res_5_1_r4 o => cases hpost; exact trivial
  | req_5_1_r5 i => cases hpost; exact hpre
  | res_5_1_r5 o => cases hpost; exact trivial
  | req_5_1_r6 i => cases hpost; exact hpre
  | res_5_1_r6 o => cases hpost; exact trivial
  | req_5_1_r7 i => cases hpost; exact hpre
  | res_5_1_r7 o => cases hpost; exact trivial
  | req_5_1_r8 i => cases hpost; exact hpre
  | res_5_1_r8 o => cases hpost; exact trivial
  | req_5_3_r1 i => cases hpost; exact hpre
  | res_5_3_r1 o => cases hpost; exact trivial
  | req_5_3_r3 i => cases hpost; exact hpre
  | res_5_3_r3 o => cases hpost; exact trivial
  | req_5_3_r4 i => cases hpost; exact hpre
  | res_5_3_r4 o => cases hpost; exact trivial
  | req_5_3_r5 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_3_r5 o => cases hpost; exact trivial
  | req_5_5_r1 i => cases hpost; exact hpre
  | res_5_5_r1 o => cases hpost; exact trivial
  | req_5_5_r2 i => cases hpost; exact hpre
  | res_5_5_r2 o => cases hpost; exact trivial
  | req_5_5_r5 i => cases hpost; exact trace_pre_Email_5_5_r5 i hpre
  | res_5_5_r5 o => cases hpost; exact trivial
  | req_ci_1 i => cases hpost; exact hpre
  | res_ci_1 o => cases hpost; exact trivial
  | req_ci_2 i => cases hpost; exact trace_pre_Email_ci_2 i hpre
  | res_ci_2 o => cases hpost; exact trivial
  | req_dd_credit_card_no i => cases hpost; exact hpre
  | res_dd_credit_card_no o => cases hpost; exact trivial
  | req_dd_e_mail_id i => cases hpost; exact hpre
  | res_dd_e_mail_id o => cases hpost; exact trivial
  | req_dd_item_id i => cases hpost; exact hpre
  | res_dd_item_id o => cases hpost; exact trivial
  | req_dd_item_name i => cases hpost; exact hpre
  | res_dd_item_name o => cases hpost; exact trivial
  | req_dd_name i => cases hpost; exact hpre
  | res_dd_name o => cases hpost; exact trivial
  | req_dd_order_no i => cases hpost; exact hpre
  | res_dd_order_no o => cases hpost; exact trivial
  | req_dd_password i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_dd_password o => cases hpost; exact trivial
  | req_dd_price i => cases hpost; exact hpre
  | res_dd_price o => cases hpost; exact trivial
  | req_dd_quantity i => cases hpost; exact hpre
  | res_dd_quantity o => cases hpost; exact trivial
  | req_dd_text_description i => cases hpost; exact hpre
  | res_dd_text_description o => cases hpost; exact trivial
  | req_dd_total i => cases hpost; exact hpre
  | res_dd_total o => cases hpost; exact trivial
  | req_dd_tracking_no i => cases hpost; exact hpre
  | res_dd_tracking_no o => cases hpost; exact trivial
  | req_dd_user_id i => cases hpost; exact hpre
  | res_dd_user_id o => cases hpost; exact trivial
  | req_si_1_2 i => cases hpost; exact hpre
  | res_si_1_2 o => cases hpost; exact trivial
  | req_uc_administrator_add_user i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_uc_administrator_add_user o => cases hpost; exact trivial
  | req_uc_administrator_change_user_properties i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_uc_administrator_change_user_properties o => cases hpost; exact trivial
  | req_uc_administrator_install_plug_ins i => cases hpost; exact hpre
  | res_uc_administrator_install_plug_ins o => cases hpost; exact trivial
  | req_uc_administrator_login_administrator i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_uc_administrator_login_administrator o => cases hpost; exact trivial
  | req_uc_administrator_logout_administrator i => cases hpost; exact hpre
  | res_uc_administrator_logout_administrator o => cases hpost; exact trivial
  | req_uc_administrator_manage_plug_in_options i => cases hpost; exact hpre
  | res_uc_administrator_manage_plug_in_options o => cases hpost; exact trivial
  | req_uc_customer_add_item_to_cart i => cases hpost; exact hpre
  | res_uc_customer_add_item_to_cart o => cases hpost; exact trivial
  | req_uc_customer_edit_customer_details i => cases hpost; exact hpre
  | res_uc_customer_edit_customer_details o => cases hpost; exact trivial
  | req_uc_customer_login_customer i => cases hpost; exact trace_pre_Email_uc_customer_login_customer i hpre
  | res_uc_customer_login_customer o => cases hpost; exact trivial
  | req_uc_customer_logout_customer i => cases hpost; exact hpre
  | res_uc_customer_logout_customer o => cases hpost; exact trivial
  | req_uc_customer_register_customer i => cases hpost; exact hpre
  | res_uc_customer_register_customer o => cases hpost; exact trivial
  | req_uc_sales_person_login_sales_person i => cases hpost; exact trace_pre_Email_uc_sales_person_login_sales_person i hpre
  | res_uc_sales_person_login_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_logout_sales_person i => cases hpost; exact hpre
  | res_uc_sales_person_logout_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_remove_product i => cases hpost; exact hpre
  | res_uc_sales_person_remove_product o => cases hpost; exact trivial
  | req_uc_sales_person_update_product_attributes i => cases hpost; exact hpre
  | res_uc_sales_person_update_product_attributes o => cases hpost; exact trivial

theorem po1_Email_Product : Contract.Compatible EmailContract ProductContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_4_s2 i => cases hpost; exact trace_pre_Product_1_4_s2 i hpre
  | res_1_4_s2 o => cases hpost; exact trivial
  | req_1_4_s3 i => cases hpost; exact trace_pre_Product_1_4_s3 i hpre
  | res_1_4_s3 o => cases hpost; exact trivial
  | req_1_4_s4 i => cases hpost; exact trace_pre_Product_1_4_s4 i hpre
  | res_1_4_s4 o => cases hpost; exact trivial
  | req_3_1_3_s1 i => cases hpost; exact hpre
  | res_3_1_3_s1 o => cases hpost; exact trivial
  | req_3_1_3_s2 i => cases hpost; exact hpre
  | res_3_1_3_s2 o => cases hpost; exact trivial
  | req_3_1_3_s3 i => cases hpost; exact hpre
  | res_3_1_3_s3 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_s2 i => cases hpost; exact hpre
  | res_3_2_3_s2 o => cases hpost; exact trivial
  | req_3_3_3_s1 i => cases hpost; exact trace_pre_Product_3_3_3_s1 i hpre
  | res_3_3_3_s1 o => cases hpost; exact trivial
  | req_3_3_3_s2 i => cases hpost; exact trace_pre_Product_3_3_3_s2 i hpre
  | res_3_3_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_3_s2 i => cases hpost; exact hpre
  | res_3_4_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s3 i => cases hpost; exact hpre
  | res_3_4_3_s3 o => cases hpost; exact trivial
  | req_5_1_r1 i => cases hpost; exact hpre
  | res_5_1_r1 o => cases hpost; exact trivial
  | req_5_1_r4 i => cases hpost; exact hpre
  | res_5_1_r4 o => cases hpost; exact trivial
  | req_5_1_r5 i => cases hpost; exact trace_pre_Product_5_1_r5 i hpre
  | res_5_1_r5 o => cases hpost; exact trivial
  | req_5_1_r6 i => cases hpost; exact hpre
  | res_5_1_r6 o => cases hpost; exact trivial
  | req_5_1_r7 i => cases hpost; exact hpre
  | res_5_1_r7 o => cases hpost; exact trivial
  | req_5_1_r8 i => cases hpost; exact hpre
  | res_5_1_r8 o => cases hpost; exact trivial
  | req_5_3_r1 i => cases hpost; exact hpre
  | res_5_3_r1 o => cases hpost; exact trivial
  | req_5_3_r3 i => cases hpost; exact hpre
  | res_5_3_r3 o => cases hpost; exact trivial
  | req_5_3_r4 i => cases hpost; exact hpre
  | res_5_3_r4 o => cases hpost; exact trivial
  | req_5_3_r5 i => cases hpost; exact hpre
  | res_5_3_r5 o => cases hpost; exact trivial
  | req_5_5_r1 i => cases hpost; exact trace_pre_Product_5_5_r1 i hpre
  | res_5_5_r1 o => cases hpost; exact trivial
  | req_5_5_r2 i => cases hpost; exact hpre
  | res_5_5_r2 o => cases hpost; exact trivial
  | req_5_5_r5 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_5_r5 o => cases hpost; exact trivial
  | req_ci_1 i => cases hpost; exact hpre
  | res_ci_1 o => cases hpost; exact trivial
  | req_ci_2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_ci_2 o => cases hpost; exact trivial
  | req_dd_credit_card_no i => cases hpost; exact hpre
  | res_dd_credit_card_no o => cases hpost; exact trivial
  | req_dd_e_mail_id i => cases hpost; exact hpre
  | res_dd_e_mail_id o => cases hpost; exact trivial
  | req_dd_item_id i => cases hpost; exact trace_pre_Product_dd_item_id i hpre
  | res_dd_item_id o => cases hpost; exact trivial
  | req_dd_item_name i => cases hpost; exact trace_pre_Product_dd_item_name i hpre
  | res_dd_item_name o => cases hpost; exact trivial
  | req_dd_name i => cases hpost; exact hpre
  | res_dd_name o => cases hpost; exact trivial
  | req_dd_order_no i => cases hpost; exact hpre
  | res_dd_order_no o => cases hpost; exact trivial
  | req_dd_password i => cases hpost; exact hpre
  | res_dd_password o => cases hpost; exact trivial
  | req_dd_price i => cases hpost; exact trace_pre_Product_dd_price i hpre
  | res_dd_price o => cases hpost; exact trivial
  | req_dd_quantity i => cases hpost; exact trace_pre_Product_dd_quantity i hpre
  | res_dd_quantity o => cases hpost; exact trivial
  | req_dd_text_description i => cases hpost; exact trace_pre_Product_dd_text_description i hpre
  | res_dd_text_description o => cases hpost; exact trivial
  | req_dd_total i => cases hpost; exact trace_pre_Product_dd_total i hpre
  | res_dd_total o => cases hpost; exact trivial
  | req_dd_tracking_no i => cases hpost; exact hpre
  | res_dd_tracking_no o => cases hpost; exact trivial
  | req_dd_user_id i => cases hpost; exact hpre
  | res_dd_user_id o => cases hpost; exact trivial
  | req_si_1_2 i => cases hpost; exact hpre
  | res_si_1_2 o => cases hpost; exact trivial
  | req_uc_administrator_add_user i => cases hpost; exact hpre
  | res_uc_administrator_add_user o => cases hpost; exact trivial
  | req_uc_administrator_change_user_properties i => cases hpost; exact hpre
  | res_uc_administrator_change_user_properties o => cases hpost; exact trivial
  | req_uc_administrator_install_plug_ins i => cases hpost; exact hpre
  | res_uc_administrator_install_plug_ins o => cases hpost; exact trivial
  | req_uc_administrator_login_administrator i => cases hpost; exact hpre
  | res_uc_administrator_login_administrator o => cases hpost; exact trivial
  | req_uc_administrator_logout_administrator i => cases hpost; exact hpre
  | res_uc_administrator_logout_administrator o => cases hpost; exact trivial
  | req_uc_administrator_manage_plug_in_options i => cases hpost; exact hpre
  | res_uc_administrator_manage_plug_in_options o => cases hpost; exact trivial
  | req_uc_customer_add_item_to_cart i => cases hpost; exact trace_pre_Product_uc_customer_add_item_to_cart i hpre
  | res_uc_customer_add_item_to_cart o => cases hpost; exact trivial
  | req_uc_customer_edit_customer_details i => cases hpost; exact hpre
  | res_uc_customer_edit_customer_details o => cases hpost; exact trivial
  | req_uc_customer_login_customer i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_uc_customer_login_customer o => cases hpost; exact trivial
  | req_uc_customer_logout_customer i => cases hpost; exact hpre
  | res_uc_customer_logout_customer o => cases hpost; exact trivial
  | req_uc_customer_register_customer i => cases hpost; exact hpre
  | res_uc_customer_register_customer o => cases hpost; exact trivial
  | req_uc_sales_person_login_sales_person i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_uc_sales_person_login_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_logout_sales_person i => cases hpost; exact hpre
  | res_uc_sales_person_logout_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_remove_product i => cases hpost; exact hpre
  | res_uc_sales_person_remove_product o => cases hpost; exact trivial
  | req_uc_sales_person_update_product_attributes i => cases hpost; exact hpre
  | res_uc_sales_person_update_product_attributes o => cases hpost; exact trivial

theorem po1_Product_Category : Contract.Compatible ProductContract CategoryContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_4_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_1_4_s2 o => cases hpost; exact trivial
  | req_1_4_s3 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_1_4_s3 o => cases hpost; exact trivial
  | req_1_4_s4 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_1_4_s4 o => cases hpost; exact trivial
  | req_3_1_3_s1 i => cases hpost; exact hpre
  | res_3_1_3_s1 o => cases hpost; exact trivial
  | req_3_1_3_s2 i => cases hpost; exact hpre
  | res_3_1_3_s2 o => cases hpost; exact trivial
  | req_3_1_3_s3 i => cases hpost; exact hpre
  | res_3_1_3_s3 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact trace_pre_Category_3_2_3_s1 i hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_s2 i => cases hpost; exact trace_pre_Category_3_2_3_s2 i hpre
  | res_3_2_3_s2 o => cases hpost; exact trivial
  | req_3_3_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_3_3_s1 o => cases hpost; exact trivial
  | req_3_3_3_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_3_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_3_s2 i => cases hpost; exact hpre
  | res_3_4_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s3 i => cases hpost; exact hpre
  | res_3_4_3_s3 o => cases hpost; exact trivial
  | req_5_1_r1 i => cases hpost; exact hpre
  | res_5_1_r1 o => cases hpost; exact trivial
  | req_5_1_r4 i => cases hpost; exact hpre
  | res_5_1_r4 o => cases hpost; exact trivial
  | req_5_1_r5 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_1_r5 o => cases hpost; exact trivial
  | req_5_1_r6 i => cases hpost; exact hpre
  | res_5_1_r6 o => cases hpost; exact trivial
  | req_5_1_r7 i => cases hpost; exact hpre
  | res_5_1_r7 o => cases hpost; exact trivial
  | req_5_1_r8 i => cases hpost; exact hpre
  | res_5_1_r8 o => cases hpost; exact trivial
  | req_5_3_r1 i => cases hpost; exact hpre
  | res_5_3_r1 o => cases hpost; exact trivial
  | req_5_3_r3 i => cases hpost; exact hpre
  | res_5_3_r3 o => cases hpost; exact trivial
  | req_5_3_r4 i => cases hpost; exact hpre
  | res_5_3_r4 o => cases hpost; exact trivial
  | req_5_3_r5 i => cases hpost; exact hpre
  | res_5_3_r5 o => cases hpost; exact trivial
  | req_5_5_r1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_5_r1 o => cases hpost; exact trivial
  | req_5_5_r2 i => cases hpost; exact hpre
  | res_5_5_r2 o => cases hpost; exact trivial
  | req_5_5_r5 i => cases hpost; exact hpre
  | res_5_5_r5 o => cases hpost; exact trivial
  | req_ci_1 i => cases hpost; exact hpre
  | res_ci_1 o => cases hpost; exact trivial
  | req_ci_2 i => cases hpost; exact hpre
  | res_ci_2 o => cases hpost; exact trivial
  | req_dd_credit_card_no i => cases hpost; exact hpre
  | res_dd_credit_card_no o => cases hpost; exact trivial
  | req_dd_e_mail_id i => cases hpost; exact hpre
  | res_dd_e_mail_id o => cases hpost; exact trivial
  | req_dd_item_id i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_dd_item_id o => cases hpost; exact trivial
  | req_dd_item_name i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_dd_item_name o => cases hpost; exact trivial
  | req_dd_name i => cases hpost; exact hpre
  | res_dd_name o => cases hpost; exact trivial
  | req_dd_order_no i => cases hpost; exact hpre
  | res_dd_order_no o => cases hpost; exact trivial
  | req_dd_password i => cases hpost; exact hpre
  | res_dd_password o => cases hpost; exact trivial
  | req_dd_price i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_dd_price o => cases hpost; exact trivial
  | req_dd_quantity i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_dd_quantity o => cases hpost; exact trivial
  | req_dd_text_description i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_dd_text_description o => cases hpost; exact trivial
  | req_dd_total i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_dd_total o => cases hpost; exact trivial
  | req_dd_tracking_no i => cases hpost; exact hpre
  | res_dd_tracking_no o => cases hpost; exact trivial
  | req_dd_user_id i => cases hpost; exact hpre
  | res_dd_user_id o => cases hpost; exact trivial
  | req_si_1_2 i => cases hpost; exact hpre
  | res_si_1_2 o => cases hpost; exact trivial
  | req_uc_administrator_add_user i => cases hpost; exact hpre
  | res_uc_administrator_add_user o => cases hpost; exact trivial
  | req_uc_administrator_change_user_properties i => cases hpost; exact hpre
  | res_uc_administrator_change_user_properties o => cases hpost; exact trivial
  | req_uc_administrator_install_plug_ins i => cases hpost; exact hpre
  | res_uc_administrator_install_plug_ins o => cases hpost; exact trivial
  | req_uc_administrator_login_administrator i => cases hpost; exact hpre
  | res_uc_administrator_login_administrator o => cases hpost; exact trivial
  | req_uc_administrator_logout_administrator i => cases hpost; exact hpre
  | res_uc_administrator_logout_administrator o => cases hpost; exact trivial
  | req_uc_administrator_manage_plug_in_options i => cases hpost; exact hpre
  | res_uc_administrator_manage_plug_in_options o => cases hpost; exact trivial
  | req_uc_customer_add_item_to_cart i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_uc_customer_add_item_to_cart o => cases hpost; exact trivial
  | req_uc_customer_edit_customer_details i => cases hpost; exact hpre
  | res_uc_customer_edit_customer_details o => cases hpost; exact trivial
  | req_uc_customer_login_customer i => cases hpost; exact hpre
  | res_uc_customer_login_customer o => cases hpost; exact trivial
  | req_uc_customer_logout_customer i => cases hpost; exact hpre
  | res_uc_customer_logout_customer o => cases hpost; exact trivial
  | req_uc_customer_register_customer i => cases hpost; exact hpre
  | res_uc_customer_register_customer o => cases hpost; exact trivial
  | req_uc_sales_person_login_sales_person i => cases hpost; exact hpre
  | res_uc_sales_person_login_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_logout_sales_person i => cases hpost; exact hpre
  | res_uc_sales_person_logout_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_remove_product i => cases hpost; exact hpre
  | res_uc_sales_person_remove_product o => cases hpost; exact trivial
  | req_uc_sales_person_update_product_attributes i => cases hpost; exact hpre
  | res_uc_sales_person_update_product_attributes o => cases hpost; exact trivial

theorem po1_Category_CreditCard : Contract.Compatible CategoryContract CreditCardContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_4_s2 i => cases hpost; exact hpre
  | res_1_4_s2 o => cases hpost; exact trivial
  | req_1_4_s3 i => cases hpost; exact hpre
  | res_1_4_s3 o => cases hpost; exact trivial
  | req_1_4_s4 i => cases hpost; exact hpre
  | res_1_4_s4 o => cases hpost; exact trivial
  | req_3_1_3_s1 i => cases hpost; exact hpre
  | res_3_1_3_s1 o => cases hpost; exact trivial
  | req_3_1_3_s2 i => cases hpost; exact hpre
  | res_3_1_3_s2 o => cases hpost; exact trivial
  | req_3_1_3_s3 i => cases hpost; exact hpre
  | res_3_1_3_s3 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_s2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_3_2_3_s2 o => cases hpost; exact trivial
  | req_3_3_3_s1 i => cases hpost; exact hpre
  | res_3_3_3_s1 o => cases hpost; exact trivial
  | req_3_3_3_s2 i => cases hpost; exact hpre
  | res_3_3_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_3_s2 i => cases hpost; exact hpre
  | res_3_4_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s3 i => cases hpost; exact hpre
  | res_3_4_3_s3 o => cases hpost; exact trivial
  | req_5_1_r1 i => cases hpost; exact hpre
  | res_5_1_r1 o => cases hpost; exact trivial
  | req_5_1_r4 i => cases hpost; exact hpre
  | res_5_1_r4 o => cases hpost; exact trivial
  | req_5_1_r5 i => cases hpost; exact hpre
  | res_5_1_r5 o => cases hpost; exact trivial
  | req_5_1_r6 i => cases hpost; exact hpre
  | res_5_1_r6 o => cases hpost; exact trivial
  | req_5_1_r7 i => cases hpost; exact hpre
  | res_5_1_r7 o => cases hpost; exact trivial
  | req_5_1_r8 i => cases hpost; exact hpre
  | res_5_1_r8 o => cases hpost; exact trivial
  | req_5_3_r1 i => cases hpost; exact trace_pre_CreditCard_5_3_r1 i hpre
  | res_5_3_r1 o => cases hpost; exact trivial
  | req_5_3_r3 i => cases hpost; exact hpre
  | res_5_3_r3 o => cases hpost; exact trivial
  | req_5_3_r4 i => cases hpost; exact hpre
  | res_5_3_r4 o => cases hpost; exact trivial
  | req_5_3_r5 i => cases hpost; exact hpre
  | res_5_3_r5 o => cases hpost; exact trivial
  | req_5_5_r1 i => cases hpost; exact hpre
  | res_5_5_r1 o => cases hpost; exact trivial
  | req_5_5_r2 i => cases hpost; exact trace_pre_CreditCard_5_5_r2 i hpre
  | res_5_5_r2 o => cases hpost; exact trivial
  | req_5_5_r5 i => cases hpost; exact hpre
  | res_5_5_r5 o => cases hpost; exact trivial
  | req_ci_1 i => cases hpost; exact hpre
  | res_ci_1 o => cases hpost; exact trivial
  | req_ci_2 i => cases hpost; exact hpre
  | res_ci_2 o => cases hpost; exact trivial
  | req_dd_credit_card_no i => cases hpost; exact hpre
  | res_dd_credit_card_no o => cases hpost; exact trivial
  | req_dd_e_mail_id i => cases hpost; exact hpre
  | res_dd_e_mail_id o => cases hpost; exact trivial
  | req_dd_item_id i => cases hpost; exact hpre
  | res_dd_item_id o => cases hpost; exact trivial
  | req_dd_item_name i => cases hpost; exact hpre
  | res_dd_item_name o => cases hpost; exact trivial
  | req_dd_name i => cases hpost; exact hpre
  | res_dd_name o => cases hpost; exact trivial
  | req_dd_order_no i => cases hpost; exact hpre
  | res_dd_order_no o => cases hpost; exact trivial
  | req_dd_password i => cases hpost; exact hpre
  | res_dd_password o => cases hpost; exact trivial
  | req_dd_price i => cases hpost; exact hpre
  | res_dd_price o => cases hpost; exact trivial
  | req_dd_quantity i => cases hpost; exact hpre
  | res_dd_quantity o => cases hpost; exact trivial
  | req_dd_text_description i => cases hpost; exact hpre
  | res_dd_text_description o => cases hpost; exact trivial
  | req_dd_total i => cases hpost; exact hpre
  | res_dd_total o => cases hpost; exact trivial
  | req_dd_tracking_no i => cases hpost; exact hpre
  | res_dd_tracking_no o => cases hpost; exact trivial
  | req_dd_user_id i => cases hpost; exact hpre
  | res_dd_user_id o => cases hpost; exact trivial
  | req_si_1_2 i => cases hpost; exact hpre
  | res_si_1_2 o => cases hpost; exact trivial
  | req_uc_administrator_add_user i => cases hpost; exact hpre
  | res_uc_administrator_add_user o => cases hpost; exact trivial
  | req_uc_administrator_change_user_properties i => cases hpost; exact hpre
  | res_uc_administrator_change_user_properties o => cases hpost; exact trivial
  | req_uc_administrator_install_plug_ins i => cases hpost; exact hpre
  | res_uc_administrator_install_plug_ins o => cases hpost; exact trivial
  | req_uc_administrator_login_administrator i => cases hpost; exact hpre
  | res_uc_administrator_login_administrator o => cases hpost; exact trivial
  | req_uc_administrator_logout_administrator i => cases hpost; exact hpre
  | res_uc_administrator_logout_administrator o => cases hpost; exact trivial
  | req_uc_administrator_manage_plug_in_options i => cases hpost; exact hpre
  | res_uc_administrator_manage_plug_in_options o => cases hpost; exact trivial
  | req_uc_customer_add_item_to_cart i => cases hpost; exact hpre
  | res_uc_customer_add_item_to_cart o => cases hpost; exact trivial
  | req_uc_customer_edit_customer_details i => cases hpost; exact hpre
  | res_uc_customer_edit_customer_details o => cases hpost; exact trivial
  | req_uc_customer_login_customer i => cases hpost; exact hpre
  | res_uc_customer_login_customer o => cases hpost; exact trivial
  | req_uc_customer_logout_customer i => cases hpost; exact hpre
  | res_uc_customer_logout_customer o => cases hpost; exact trivial
  | req_uc_customer_register_customer i => cases hpost; exact hpre
  | res_uc_customer_register_customer o => cases hpost; exact trivial
  | req_uc_sales_person_login_sales_person i => cases hpost; exact hpre
  | res_uc_sales_person_login_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_logout_sales_person i => cases hpost; exact hpre
  | res_uc_sales_person_logout_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_remove_product i => cases hpost; exact hpre
  | res_uc_sales_person_remove_product o => cases hpost; exact trivial
  | req_uc_sales_person_update_product_attributes i => cases hpost; exact hpre
  | res_uc_sales_person_update_product_attributes o => cases hpost; exact trivial

theorem po1_CreditCard_Session : Contract.Compatible CreditCardContract SessionContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_4_s2 i => cases hpost; exact hpre
  | res_1_4_s2 o => cases hpost; exact trivial
  | req_1_4_s3 i => cases hpost; exact hpre
  | res_1_4_s3 o => cases hpost; exact trivial
  | req_1_4_s4 i => cases hpost; exact hpre
  | res_1_4_s4 o => cases hpost; exact trivial
  | req_3_1_3_s1 i => cases hpost; exact hpre
  | res_3_1_3_s1 o => cases hpost; exact trivial
  | req_3_1_3_s2 i => cases hpost; exact hpre
  | res_3_1_3_s2 o => cases hpost; exact trivial
  | req_3_1_3_s3 i => cases hpost; exact hpre
  | res_3_1_3_s3 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_s2 i => cases hpost; exact hpre
  | res_3_2_3_s2 o => cases hpost; exact trivial
  | req_3_3_3_s1 i => cases hpost; exact hpre
  | res_3_3_3_s1 o => cases hpost; exact trivial
  | req_3_3_3_s2 i => cases hpost; exact hpre
  | res_3_3_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_3_s2 i => cases hpost; exact hpre
  | res_3_4_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s3 i => cases hpost; exact hpre
  | res_3_4_3_s3 o => cases hpost; exact trivial
  | req_5_1_r1 i => cases hpost; exact hpre
  | res_5_1_r1 o => cases hpost; exact trivial
  | req_5_1_r4 i => cases hpost; exact hpre
  | res_5_1_r4 o => cases hpost; exact trivial
  | req_5_1_r5 i => cases hpost; exact hpre
  | res_5_1_r5 o => cases hpost; exact trivial
  | req_5_1_r6 i => cases hpost; exact hpre
  | res_5_1_r6 o => cases hpost; exact trivial
  | req_5_1_r7 i => cases hpost; exact hpre
  | res_5_1_r7 o => cases hpost; exact trivial
  | req_5_1_r8 i => cases hpost; exact hpre
  | res_5_1_r8 o => cases hpost; exact trivial
  | req_5_3_r1 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_3_r1 o => cases hpost; exact trivial
  | req_5_3_r3 i => cases hpost; exact hpre
  | res_5_3_r3 o => cases hpost; exact trivial
  | req_5_3_r4 i => cases hpost; exact hpre
  | res_5_3_r4 o => cases hpost; exact trivial
  | req_5_3_r5 i => cases hpost; exact hpre
  | res_5_3_r5 o => cases hpost; exact trivial
  | req_5_5_r1 i => cases hpost; exact hpre
  | res_5_5_r1 o => cases hpost; exact trivial
  | req_5_5_r2 i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_5_5_r2 o => cases hpost; exact trivial
  | req_5_5_r5 i => cases hpost; exact hpre
  | res_5_5_r5 o => cases hpost; exact trivial
  | req_ci_1 i => cases hpost; exact hpre
  | res_ci_1 o => cases hpost; exact trivial
  | req_ci_2 i => cases hpost; exact hpre
  | res_ci_2 o => cases hpost; exact trivial
  | req_dd_credit_card_no i => cases hpost; exact hpre
  | res_dd_credit_card_no o => cases hpost; exact trivial
  | req_dd_e_mail_id i => cases hpost; exact hpre
  | res_dd_e_mail_id o => cases hpost; exact trivial
  | req_dd_item_id i => cases hpost; exact hpre
  | res_dd_item_id o => cases hpost; exact trivial
  | req_dd_item_name i => cases hpost; exact hpre
  | res_dd_item_name o => cases hpost; exact trivial
  | req_dd_name i => cases hpost; exact hpre
  | res_dd_name o => cases hpost; exact trivial
  | req_dd_order_no i => cases hpost; exact hpre
  | res_dd_order_no o => cases hpost; exact trivial
  | req_dd_password i => cases hpost; exact hpre
  | res_dd_password o => cases hpost; exact trivial
  | req_dd_price i => cases hpost; exact hpre
  | res_dd_price o => cases hpost; exact trivial
  | req_dd_quantity i => cases hpost; exact hpre
  | res_dd_quantity o => cases hpost; exact trivial
  | req_dd_text_description i => cases hpost; exact hpre
  | res_dd_text_description o => cases hpost; exact trivial
  | req_dd_total i => cases hpost; exact hpre
  | res_dd_total o => cases hpost; exact trivial
  | req_dd_tracking_no i => cases hpost; exact hpre
  | res_dd_tracking_no o => cases hpost; exact trivial
  | req_dd_user_id i => cases hpost; exact hpre
  | res_dd_user_id o => cases hpost; exact trivial
  | req_si_1_2 i => cases hpost; exact hpre
  | res_si_1_2 o => cases hpost; exact trivial
  | req_uc_administrator_add_user i => cases hpost; exact hpre
  | res_uc_administrator_add_user o => cases hpost; exact trivial
  | req_uc_administrator_change_user_properties i => cases hpost; exact hpre
  | res_uc_administrator_change_user_properties o => cases hpost; exact trivial
  | req_uc_administrator_install_plug_ins i => cases hpost; exact hpre
  | res_uc_administrator_install_plug_ins o => cases hpost; exact trivial
  | req_uc_administrator_login_administrator i => cases hpost; exact hpre
  | res_uc_administrator_login_administrator o => cases hpost; exact trivial
  | req_uc_administrator_logout_administrator i => cases hpost; exact trace_pre_Session_uc_administrator_logout_administrator i hpre
  | res_uc_administrator_logout_administrator o => cases hpost; exact trivial
  | req_uc_administrator_manage_plug_in_options i => cases hpost; exact hpre
  | res_uc_administrator_manage_plug_in_options o => cases hpost; exact trivial
  | req_uc_customer_add_item_to_cart i => cases hpost; exact hpre
  | res_uc_customer_add_item_to_cart o => cases hpost; exact trivial
  | req_uc_customer_edit_customer_details i => cases hpost; exact hpre
  | res_uc_customer_edit_customer_details o => cases hpost; exact trivial
  | req_uc_customer_login_customer i => cases hpost; exact hpre
  | res_uc_customer_login_customer o => cases hpost; exact trivial
  | req_uc_customer_logout_customer i => cases hpost; exact hpre
  | res_uc_customer_logout_customer o => cases hpost; exact trivial
  | req_uc_customer_register_customer i => cases hpost; exact hpre
  | res_uc_customer_register_customer o => cases hpost; exact trivial
  | req_uc_sales_person_login_sales_person i => cases hpost; exact hpre
  | res_uc_sales_person_login_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_logout_sales_person i => cases hpost; exact trace_pre_Session_uc_sales_person_logout_sales_person i hpre
  | res_uc_sales_person_logout_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_remove_product i => cases hpost; exact hpre
  | res_uc_sales_person_remove_product o => cases hpost; exact trivial
  | req_uc_sales_person_update_product_attributes i => cases hpost; exact hpre
  | res_uc_sales_person_update_product_attributes o => cases hpost; exact trivial

theorem po1_Session_Track : Contract.Compatible SessionContract TrackContract := by
  intro m m' hpre hpost
  cases m with
  | req_1_4_s2 i => cases hpost; exact hpre
  | res_1_4_s2 o => cases hpost; exact trivial
  | req_1_4_s3 i => cases hpost; exact hpre
  | res_1_4_s3 o => cases hpost; exact trivial
  | req_1_4_s4 i => cases hpost; exact hpre
  | res_1_4_s4 o => cases hpost; exact trivial
  | req_3_1_3_s1 i => cases hpost; exact hpre
  | res_3_1_3_s1 o => cases hpost; exact trivial
  | req_3_1_3_s2 i => cases hpost; exact hpre
  | res_3_1_3_s2 o => cases hpost; exact trivial
  | req_3_1_3_s3 i => cases hpost; exact hpre
  | res_3_1_3_s3 o => cases hpost; exact trivial
  | req_3_2_3_s1 i => cases hpost; exact hpre
  | res_3_2_3_s1 o => cases hpost; exact trivial
  | req_3_2_3_s2 i => cases hpost; exact hpre
  | res_3_2_3_s2 o => cases hpost; exact trivial
  | req_3_3_3_s1 i => cases hpost; exact hpre
  | res_3_3_3_s1 o => cases hpost; exact trivial
  | req_3_3_3_s2 i => cases hpost; exact hpre
  | res_3_3_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s1 i => cases hpost; exact hpre
  | res_3_4_3_s1 o => cases hpost; exact trivial
  | req_3_4_3_s2 i => cases hpost; exact hpre
  | res_3_4_3_s2 o => cases hpost; exact trivial
  | req_3_4_3_s3 i => cases hpost; exact hpre
  | res_3_4_3_s3 o => cases hpost; exact trivial
  | req_5_1_r1 i => cases hpost; exact hpre
  | res_5_1_r1 o => cases hpost; exact trivial
  | req_5_1_r4 i => cases hpost; exact hpre
  | res_5_1_r4 o => cases hpost; exact trivial
  | req_5_1_r5 i => cases hpost; exact hpre
  | res_5_1_r5 o => cases hpost; exact trivial
  | req_5_1_r6 i => cases hpost; exact hpre
  | res_5_1_r6 o => cases hpost; exact trivial
  | req_5_1_r7 i => cases hpost; exact hpre
  | res_5_1_r7 o => cases hpost; exact trivial
  | req_5_1_r8 i => cases hpost; exact hpre
  | res_5_1_r8 o => cases hpost; exact trivial
  | req_5_3_r1 i => cases hpost; exact hpre
  | res_5_3_r1 o => cases hpost; exact trivial
  | req_5_3_r3 i => cases hpost; exact hpre
  | res_5_3_r3 o => cases hpost; exact trivial
  | req_5_3_r4 i => cases hpost; exact hpre
  | res_5_3_r4 o => cases hpost; exact trivial
  | req_5_3_r5 i => cases hpost; exact hpre
  | res_5_3_r5 o => cases hpost; exact trivial
  | req_5_5_r1 i => cases hpost; exact hpre
  | res_5_5_r1 o => cases hpost; exact trivial
  | req_5_5_r2 i => cases hpost; exact hpre
  | res_5_5_r2 o => cases hpost; exact trivial
  | req_5_5_r5 i => cases hpost; exact hpre
  | res_5_5_r5 o => cases hpost; exact trivial
  | req_ci_1 i => cases hpost; exact trace_pre_Track_ci_1 i hpre
  | res_ci_1 o => cases hpost; exact trivial
  | req_ci_2 i => cases hpost; exact hpre
  | res_ci_2 o => cases hpost; exact trivial
  | req_dd_credit_card_no i => cases hpost; exact hpre
  | res_dd_credit_card_no o => cases hpost; exact trivial
  | req_dd_e_mail_id i => cases hpost; exact hpre
  | res_dd_e_mail_id o => cases hpost; exact trivial
  | req_dd_item_id i => cases hpost; exact hpre
  | res_dd_item_id o => cases hpost; exact trivial
  | req_dd_item_name i => cases hpost; exact hpre
  | res_dd_item_name o => cases hpost; exact trivial
  | req_dd_name i => cases hpost; exact hpre
  | res_dd_name o => cases hpost; exact trivial
  | req_dd_order_no i => cases hpost; exact hpre
  | res_dd_order_no o => cases hpost; exact trivial
  | req_dd_password i => cases hpost; exact hpre
  | res_dd_password o => cases hpost; exact trivial
  | req_dd_price i => cases hpost; exact hpre
  | res_dd_price o => cases hpost; exact trivial
  | req_dd_quantity i => cases hpost; exact hpre
  | res_dd_quantity o => cases hpost; exact trivial
  | req_dd_text_description i => cases hpost; exact hpre
  | res_dd_text_description o => cases hpost; exact trivial
  | req_dd_total i => cases hpost; exact hpre
  | res_dd_total o => cases hpost; exact trivial
  | req_dd_tracking_no i => cases hpost; exact trace_pre_Track_dd_tracking_no i hpre
  | res_dd_tracking_no o => cases hpost; exact trivial
  | req_dd_user_id i => cases hpost; exact hpre
  | res_dd_user_id o => cases hpost; exact trivial
  | req_si_1_2 i => cases hpost; exact hpre
  | res_si_1_2 o => cases hpost; exact trivial
  | req_uc_administrator_add_user i => cases hpost; exact hpre
  | res_uc_administrator_add_user o => cases hpost; exact trivial
  | req_uc_administrator_change_user_properties i => cases hpost; exact hpre
  | res_uc_administrator_change_user_properties o => cases hpost; exact trivial
  | req_uc_administrator_install_plug_ins i => cases hpost; exact hpre
  | res_uc_administrator_install_plug_ins o => cases hpost; exact trivial
  | req_uc_administrator_login_administrator i => cases hpost; exact hpre
  | res_uc_administrator_login_administrator o => cases hpost; exact trivial
  | req_uc_administrator_logout_administrator i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_uc_administrator_logout_administrator o => cases hpost; exact trivial
  | req_uc_administrator_manage_plug_in_options i => cases hpost; exact hpre
  | res_uc_administrator_manage_plug_in_options o => cases hpost; exact trivial
  | req_uc_customer_add_item_to_cart i => cases hpost; exact hpre
  | res_uc_customer_add_item_to_cart o => cases hpost; exact trivial
  | req_uc_customer_edit_customer_details i => cases hpost; exact hpre
  | res_uc_customer_edit_customer_details o => cases hpost; exact trivial
  | req_uc_customer_login_customer i => cases hpost; exact hpre
  | res_uc_customer_login_customer o => cases hpost; exact trivial
  | req_uc_customer_logout_customer i => cases hpost; exact hpre
  | res_uc_customer_logout_customer o => cases hpost; exact trivial
  | req_uc_customer_register_customer i => cases hpost; exact hpre
  | res_uc_customer_register_customer o => cases hpost; exact trivial
  | req_uc_sales_person_login_sales_person i => cases hpost; exact hpre
  | res_uc_sales_person_login_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_logout_sales_person i => obtain ⟨_, rfl, _⟩ := hpost; exact trivial
  | res_uc_sales_person_logout_sales_person o => cases hpost; exact trivial
  | req_uc_sales_person_remove_product i => cases hpost; exact hpre
  | res_uc_sales_person_remove_product o => cases hpost; exact trivial
  | req_uc_sales_person_update_product_attributes i => cases hpost; exact hpre
  | res_uc_sales_person_update_product_attributes o => cases hpost; exact trivial

theorem po2_ProductSys : Contract.Refines (((((((((((ElapseMicroContract).seq NameContract).seq OrderContract).seq AccountContract).seq PasswordContract).seq EmailContract).seq ProductContract).seq CategoryContract).seq CreditCardContract).seq SessionContract).seq TrackContract) ProductSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_1_4_s2 i => exact h
    | res_1_4_s2 o => cases h
    | req_1_4_s3 i => exact h
    | res_1_4_s3 o => cases h
    | req_1_4_s4 i => exact h
    | res_1_4_s4 o => cases h
    | req_3_1_3_s1 i => exact h
    | res_3_1_3_s1 o => cases h
    | req_3_1_3_s2 i => exact h
    | res_3_1_3_s2 o => cases h
    | req_3_1_3_s3 i => exact h
    | res_3_1_3_s3 o => cases h
    | req_3_2_3_s1 i => exact h
    | res_3_2_3_s1 o => cases h
    | req_3_2_3_s2 i => exact h
    | res_3_2_3_s2 o => cases h
    | req_3_3_3_s1 i => exact h
    | res_3_3_3_s1 o => cases h
    | req_3_3_3_s2 i => exact h
    | res_3_3_3_s2 o => cases h
    | req_3_4_3_s1 i => exact h
    | res_3_4_3_s1 o => cases h
    | req_3_4_3_s2 i => exact h
    | res_3_4_3_s2 o => cases h
    | req_3_4_3_s3 i => exact h
    | res_3_4_3_s3 o => cases h
    | req_5_1_r1 i => exact trace_pre_ElapseMicro_5_1_r1 i h
    | res_5_1_r1 o => cases h
    | req_5_1_r4 i => exact trace_pre_ElapseMicro_5_1_r4 i h
    | res_5_1_r4 o => cases h
    | req_5_1_r5 i => exact h
    | res_5_1_r5 o => cases h
    | req_5_1_r6 i => exact trace_pre_ElapseMicro_5_1_r6 i h
    | res_5_1_r6 o => cases h
    | req_5_1_r7 i => exact trace_pre_ElapseMicro_5_1_r7 i h
    | res_5_1_r7 o => cases h
    | req_5_1_r8 i => exact trace_pre_ElapseMicro_5_1_r8 i h
    | res_5_1_r8 o => cases h
    | req_5_3_r1 i => exact h
    | res_5_3_r1 o => cases h
    | req_5_3_r3 i => exact h
    | res_5_3_r3 o => cases h
    | req_5_3_r4 i => exact h
    | res_5_3_r4 o => cases h
    | req_5_3_r5 i => exact h
    | res_5_3_r5 o => cases h
    | req_5_5_r1 i => exact h
    | res_5_5_r1 o => cases h
    | req_5_5_r2 i => exact h
    | res_5_5_r2 o => cases h
    | req_5_5_r5 i => exact h
    | res_5_5_r5 o => cases h
    | req_ci_1 i => exact h
    | res_ci_1 o => cases h
    | req_ci_2 i => exact h
    | res_ci_2 o => cases h
    | req_dd_credit_card_no i => exact h
    | res_dd_credit_card_no o => cases h
    | req_dd_e_mail_id i => exact h
    | res_dd_e_mail_id o => cases h
    | req_dd_item_id i => exact h
    | res_dd_item_id o => cases h
    | req_dd_item_name i => exact h
    | res_dd_item_name o => cases h
    | req_dd_name i => exact h
    | res_dd_name o => cases h
    | req_dd_order_no i => exact h
    | res_dd_order_no o => cases h
    | req_dd_password i => exact h
    | res_dd_password o => cases h
    | req_dd_price i => exact h
    | res_dd_price o => cases h
    | req_dd_quantity i => exact h
    | res_dd_quantity o => cases h
    | req_dd_text_description i => exact h
    | res_dd_text_description o => cases h
    | req_dd_total i => exact h
    | res_dd_total o => cases h
    | req_dd_tracking_no i => exact h
    | res_dd_tracking_no o => cases h
    | req_dd_user_id i => exact h
    | res_dd_user_id o => cases h
    | req_si_1_2 i => exact h
    | res_si_1_2 o => cases h
    | req_uc_administrator_add_user i => exact h
    | res_uc_administrator_add_user o => cases h
    | req_uc_administrator_change_user_properties i => exact h
    | res_uc_administrator_change_user_properties o => cases h
    | req_uc_administrator_install_plug_ins i => exact h
    | res_uc_administrator_install_plug_ins o => cases h
    | req_uc_administrator_login_administrator i => exact h
    | res_uc_administrator_login_administrator o => cases h
    | req_uc_administrator_logout_administrator i => exact h
    | res_uc_administrator_logout_administrator o => cases h
    | req_uc_administrator_manage_plug_in_options i => exact h
    | res_uc_administrator_manage_plug_in_options o => cases h
    | req_uc_customer_add_item_to_cart i => exact h
    | res_uc_customer_add_item_to_cart o => cases h
    | req_uc_customer_edit_customer_details i => exact h
    | res_uc_customer_edit_customer_details o => cases h
    | req_uc_customer_login_customer i => exact h
    | res_uc_customer_login_customer o => cases h
    | req_uc_customer_logout_customer i => exact h
    | res_uc_customer_logout_customer o => cases h
    | req_uc_customer_register_customer i => exact h
    | res_uc_customer_register_customer o => cases h
    | req_uc_sales_person_login_sales_person i => exact h
    | res_uc_sales_person_login_sales_person o => cases h
    | req_uc_sales_person_logout_sales_person i => exact h
    | res_uc_sales_person_logout_sales_person o => cases h
    | req_uc_sales_person_remove_product i => exact h
    | res_uc_sales_person_remove_product o => cases h
    | req_uc_sales_person_update_product_attributes i => exact h
    | res_uc_sales_person_update_product_attributes o => cases h
  · intro m z hpre h
    obtain ⟨y10, ⟨y9, ⟨y8, ⟨y7, ⟨y6, ⟨y5, ⟨y4, ⟨y3, ⟨y2, ⟨y1, h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩, h11⟩ := h
    cases m with
    | req_1_4_s2 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Product_1_4_s2 i o hpre h7⟩
    | res_1_4_s2 o => cases hpre
    | req_1_4_s3 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Product_1_4_s3 i o hpre h7⟩
    | res_1_4_s3 o => cases hpre
    | req_1_4_s4 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Product_1_4_s4 i o hpre h7⟩
    | res_1_4_s4 o => cases hpre
    | req_3_1_3_s1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Account_3_1_3_s1 i o hpre h4⟩
    | res_3_1_3_s1 o => cases hpre
    | req_3_1_3_s2 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Password_3_1_3_s2 i o hpre h5⟩
    | res_3_1_3_s2 o => cases hpre
    | req_3_1_3_s3 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Account_3_1_3_s3 i o hpre h4⟩
    | res_3_1_3_s3 o => cases hpre
    | req_3_2_3_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; obtain ⟨o, rfl, h8⟩ := h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Category_3_2_3_s1 i o hpre h8⟩
    | res_3_2_3_s1 o => cases hpre
    | req_3_2_3_s2 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; obtain ⟨o, rfl, h8⟩ := h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Category_3_2_3_s2 i o hpre h8⟩
    | res_3_2_3_s2 o => cases hpre
    | req_3_3_3_s1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Product_3_3_3_s1 i o hpre h7⟩
    | res_3_3_3_s1 o => cases hpre
    | req_3_3_3_s2 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Product_3_3_3_s2 i o hpre h7⟩
    | res_3_3_3_s2 o => cases hpre
    | req_3_4_3_s1 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Account_3_4_3_s1 i o hpre h4⟩
    | res_3_4_3_s1 o => cases hpre
    | req_3_4_3_s2 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Order_3_4_3_s2 i o hpre h3⟩
    | res_3_4_3_s2 o => cases hpre
    | req_3_4_3_s3 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Order_3_4_3_s3 i o hpre h3⟩
    | res_3_4_3_s3 o => cases hpre
    | req_5_1_r1 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_5_1_r1 i o hpre h1⟩
    | res_5_1_r1 o => cases hpre
    | req_5_1_r4 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_5_1_r4 i o hpre h1⟩
    | res_5_1_r4 o => cases hpre
    | req_5_1_r5 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Product_5_1_r5 i o hpre h7⟩
    | res_5_1_r5 o => cases hpre
    | req_5_1_r6 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_5_1_r6 i o hpre h1⟩
    | res_5_1_r6 o => cases hpre
    | req_5_1_r7 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_5_1_r7 i o hpre h1⟩
    | res_5_1_r7 o => cases hpre
    | req_5_1_r8 i =>
      obtain ⟨o, rfl, h1⟩ := h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_ElapseMicro_5_1_r8 i o hpre h1⟩
    | res_5_1_r8 o => cases hpre
    | req_5_3_r1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; obtain ⟨o, rfl, h9⟩ := h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_CreditCard_5_3_r1 i o hpre h9⟩
    | res_5_3_r1 o => cases hpre
    | req_5_3_r3 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Account_5_3_r3 i o hpre h4⟩
    | res_5_3_r3 o => cases hpre
    | req_5_3_r4 i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Account_5_3_r4 i o hpre h4⟩
    | res_5_3_r4 o => cases hpre
    | req_5_3_r5 i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Password_5_3_r5 i o hpre h5⟩
    | res_5_3_r5 o => cases hpre
    | req_5_5_r1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Product_5_5_r1 i o hpre h7⟩
    | res_5_5_r1 o => cases hpre
    | req_5_5_r2 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; obtain ⟨o, rfl, h9⟩ := h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_CreditCard_5_5_r2 i o hpre h9⟩
    | res_5_5_r2 o => cases hpre
    | req_5_5_r5 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Email_5_5_r5 i o hpre h6⟩
    | res_5_5_r5 o => cases hpre
    | req_ci_1 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; obtain ⟨o, rfl, h11⟩ := h11
      exact Exists.intro _ ⟨rfl, trace_post_Track_ci_1 i o hpre h11⟩
    | res_ci_1 o => cases hpre
    | req_ci_2 i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Email_ci_2 i o hpre h6⟩
    | res_ci_2 o => cases hpre
    | req_dd_credit_card_no i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Account_dd_credit_card_no i o hpre h4⟩
    | res_dd_credit_card_no o => cases hpre
    | req_dd_e_mail_id i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Account_dd_e_mail_id i o hpre h4⟩
    | res_dd_e_mail_id o => cases hpre
    | req_dd_item_id i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Product_dd_item_id i o hpre h7⟩
    | res_dd_item_id o => cases hpre
    | req_dd_item_name i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Product_dd_item_name i o hpre h7⟩
    | res_dd_item_name o => cases hpre
    | req_dd_name i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Account_dd_name i o hpre h4⟩
    | res_dd_name o => cases hpre
    | req_dd_order_no i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Order_dd_order_no i o hpre h3⟩
    | res_dd_order_no o => cases hpre
    | req_dd_password i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Password_dd_password i o hpre h5⟩
    | res_dd_password o => cases hpre
    | req_dd_price i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Product_dd_price i o hpre h7⟩
    | res_dd_price o => cases hpre
    | req_dd_quantity i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Product_dd_quantity i o hpre h7⟩
    | res_dd_quantity o => cases hpre
    | req_dd_text_description i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Product_dd_text_description i o hpre h7⟩
    | res_dd_text_description o => cases hpre
    | req_dd_total i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Product_dd_total i o hpre h7⟩
    | res_dd_total o => cases hpre
    | req_dd_tracking_no i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; obtain ⟨o, rfl, h11⟩ := h11
      exact Exists.intro _ ⟨rfl, trace_post_Track_dd_tracking_no i o hpre h11⟩
    | res_dd_tracking_no o => cases hpre
    | req_dd_user_id i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Account_dd_user_id i o hpre h4⟩
    | res_dd_user_id o => cases hpre
    | req_si_1_2 i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Order_si_1_2 i o hpre h3⟩
    | res_si_1_2 o => cases hpre
    | req_uc_administrator_add_user i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Password_uc_administrator_add_user i o hpre h5⟩
    | res_uc_administrator_add_user o => cases hpre
    | req_uc_administrator_change_user_properties i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Password_uc_administrator_change_user_properties i o hpre h5⟩
    | res_uc_administrator_change_user_properties o => cases hpre
    | req_uc_administrator_install_plug_ins i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Name_uc_administrator_install_plug_ins i o hpre h2⟩
    | res_uc_administrator_install_plug_ins o => cases hpre
    | req_uc_administrator_login_administrator i =>
      cases h1; cases h2; cases h3; cases h4; obtain ⟨o, rfl, h5⟩ := h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Password_uc_administrator_login_administrator i o hpre h5⟩
    | res_uc_administrator_login_administrator o => cases hpre
    | req_uc_administrator_logout_administrator i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; obtain ⟨o, rfl, h10⟩ := h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Session_uc_administrator_logout_administrator i o hpre h10⟩
    | res_uc_administrator_logout_administrator o => cases hpre
    | req_uc_administrator_manage_plug_in_options i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Name_uc_administrator_manage_plug_in_options i o hpre h2⟩
    | res_uc_administrator_manage_plug_in_options o => cases hpre
    | req_uc_customer_add_item_to_cart i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; obtain ⟨o, rfl, h7⟩ := h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Product_uc_customer_add_item_to_cart i o hpre h7⟩
    | res_uc_customer_add_item_to_cart o => cases hpre
    | req_uc_customer_edit_customer_details i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Account_uc_customer_edit_customer_details i o hpre h4⟩
    | res_uc_customer_edit_customer_details o => cases hpre
    | req_uc_customer_login_customer i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Email_uc_customer_login_customer i o hpre h6⟩
    | res_uc_customer_login_customer o => cases hpre
    | req_uc_customer_logout_customer i =>
      cases h1; cases h2; obtain ⟨o, rfl, h3⟩ := h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Order_uc_customer_logout_customer i o hpre h3⟩
    | res_uc_customer_logout_customer o => cases hpre
    | req_uc_customer_register_customer i =>
      cases h1; cases h2; cases h3; obtain ⟨o, rfl, h4⟩ := h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Account_uc_customer_register_customer i o hpre h4⟩
    | res_uc_customer_register_customer o => cases hpre
    | req_uc_sales_person_login_sales_person i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; obtain ⟨o, rfl, h6⟩ := h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Email_uc_sales_person_login_sales_person i o hpre h6⟩
    | res_uc_sales_person_login_sales_person o => cases hpre
    | req_uc_sales_person_logout_sales_person i =>
      cases h1; cases h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; obtain ⟨o, rfl, h10⟩ := h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Session_uc_sales_person_logout_sales_person i o hpre h10⟩
    | res_uc_sales_person_logout_sales_person o => cases hpre
    | req_uc_sales_person_remove_product i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Name_uc_sales_person_remove_product i o hpre h2⟩
    | res_uc_sales_person_remove_product o => cases hpre
    | req_uc_sales_person_update_product_attributes i =>
      cases h1; obtain ⟨o, rfl, h2⟩ := h2; cases h3; cases h4; cases h5; cases h6; cases h7; cases h8; cases h9; cases h10; cases h11
      exact Exists.intro _ ⟨rfl, trace_post_Name_uc_sales_person_update_product_attributes i o hpre h2⟩
    | res_uc_sales_person_update_product_attributes o => cases hpre

theorem system_sound_ProductSys {f1 : ProductSysMsg → ProductSysMsg} {f2 : ProductSysMsg → ProductSysMsg} {f3 : ProductSysMsg → ProductSysMsg} {f4 : ProductSysMsg → ProductSysMsg} {f5 : ProductSysMsg → ProductSysMsg} {f6 : ProductSysMsg → ProductSysMsg} {f7 : ProductSysMsg → ProductSysMsg} {f8 : ProductSysMsg → ProductSysMsg} {f9 : ProductSysMsg → ProductSysMsg} {f10 : ProductSysMsg → ProductSysMsg} {f11 : ProductSysMsg → ProductSysMsg}
    (h1 : ElapseMicroContract.Satisfies f1)
    (h2 : NameContract.Satisfies f2)
    (h3 : OrderContract.Satisfies f3)
    (h4 : AccountContract.Satisfies f4)
    (h5 : PasswordContract.Satisfies f5)
    (h6 : EmailContract.Satisfies f6)
    (h7 : ProductContract.Satisfies f7)
    (h8 : CategoryContract.Satisfies f8)
    (h9 : CreditCardContract.Satisfies f9)
    (h10 : SessionContract.Satisfies f10)
    (h11 : TrackContract.Satisfies f11) :
    ProductSysSystemSpec.Satisfies (f11 ∘ (f10 ∘ (f9 ∘ (f8 ∘ (f7 ∘ (f6 ∘ (f5 ∘ (f4 ∘ (f3 ∘ (f2 ∘ f1)))))))))) :=
  Contract.system_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_Name po1_Name_Order) po1_Order_Account) po1_Account_Password) po1_Password_Email) po1_Email_Product) po1_Product_Category) po1_Category_CreditCard) po1_CreditCard_Session) po1_Session_Track) po2_ProductSys (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_Name po1_Name_Order) po1_Order_Account) po1_Account_Password) po1_Password_Email) po1_Email_Product) po1_Product_Category) po1_Category_CreditCard) po1_CreditCard_Session) (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_Name po1_Name_Order) po1_Order_Account) po1_Account_Password) po1_Password_Email) po1_Email_Product) po1_Product_Category) po1_Category_CreditCard) (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_Name po1_Name_Order) po1_Order_Account) po1_Account_Password) po1_Password_Email) po1_Email_Product) po1_Product_Category) (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_Name po1_Name_Order) po1_Order_Account) po1_Account_Password) po1_Password_Email) po1_Email_Product) (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_Name po1_Name_Order) po1_Order_Account) po1_Account_Password) po1_Password_Email) (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_Name po1_Name_Order) po1_Order_Account) po1_Account_Password) (Contract.seq_sound (Contract.compat_seq (Contract.compat_seq po1_ElapseMicro_Name po1_Name_Order) po1_Order_Account) (Contract.seq_sound (Contract.compat_seq po1_ElapseMicro_Name po1_Name_Order) (Contract.seq_sound po1_ElapseMicro_Name h1 h2) h3) h4) h5) h6) h7) h8) h9) h10) h11
