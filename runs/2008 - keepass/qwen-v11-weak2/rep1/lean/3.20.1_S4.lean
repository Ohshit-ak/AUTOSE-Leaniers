import ContractForge
open ContractForge

-- 3.20.1/S4: The generation can be based on character sets, patterns or can be created according by rules.
-- compiles: False · rejects_bad_example: None · checked: False

structure CharacterSet where
  digits   : Bool
  lower    : Bool
  upper    : Bool
  symbols  : Bool
  deriving DecidableEq, Repr

structure Pattern where
  sequence : String
  repeat   : Nat
  deriving DecidableEq, Repr

structure Rule where
  condition : String
  replacement : String
  deriving DecidableEq, Repr

structure Input where
  length    : Nat
  characterSet : Option CharacterSet
  pattern   : Option Pattern
  rules     : List Rule
  deriving DecidableEq, Repr

structure Output where
  password : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.length
  post := fun i o => o.password.length = i.length ∧
                     (i.characterSet.isNone →
                      (i.pattern.isNone →
                       (i.rules.isEmpty →
                        o.password.toList.all (fun c => c.isDigit ∨ c.isLower ∨ c.isUpper ∨ c.isSymbol = true)
                       )
                      )
                     )

example : Spec.pre { length := 12, characterSet := some { digits := true, lower := true, upper := false, symbols := false },
                     pattern := none, rules := [] } ∧
          Spec.post { length := 12, characterSet := some { digits := true, lower := true, upper := false, symbols := false },
                      pattern := none, rules := [] }
                    { password := "a1b2c3d4e5f6" } := by
  unfold Spec; decide
