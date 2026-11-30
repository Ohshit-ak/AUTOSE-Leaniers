import ContractForge
open ContractForge

-- 3.21.1/S2: They can be added to user's database by using TAN wizard and can contain all letters and numbers.
-- compiles: True · rejects_bad_example: None · checked: False

structure TAN where
  value : String
  deriving DecidableEq, Repr

structure Input where
  db : List TAN
  newTAN : TAN
  deriving DecidableEq, Repr

structure Output where
  db : List TAN
  newTAN : TAN
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.db.Nodup
  post := fun i o => o.newTAN.value.toList.all (fun c => c.isDigit ∨ c.isAlphanum) ∧
                     (∃ t ∈ o.db, t = o.newTAN) ∨
                     (o.newTAN ∉ i.db)

example : Spec.pre { db := [], newTAN := { value := "AB12" } } ∧
          Spec.post { db := [], newTAN := { value := "AB12" } }
                    { db := [{ value := "AB12" }], newTAN := { value := "AB12" } } := by
  unfold Spec; decide
