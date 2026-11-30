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
  minDigits   : Nat
  minLower    : Nat
  minUpper    : Nat
  minSymbols  : Nat
  minLength   : Nat
  maxLength   : Nat
  deriving DecidableEq, Repr

structure Input where
  characterSet : Option CharacterSet
  pattern      : Option Pattern
  rule         : Option Rule
  length       : Nat
  deriving DecidableEq, Repr

structure Output where
  password : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.length > 0
  post := fun i o => o.password.length = i.length ∧
                     (i.characterSet.isSome → o.password.toList.all (fun c => c ∈ i.characterSet.getD.digits.toString ++ i.characterSet.getD.lower.toString ++ i.characterSet.getD.upper.toString ++ i.characterSet.getD.symbols.toString)) ∧
                     (i.pattern.isSome → o.password = (i.pattern.getD.sequence.repeat i.pattern.getD.repeat).take i.length) ∧
                     (i.rule.isSome →
                      o.password.toList.all (fun c => c ∈ "0123456789" ∧ c ∈ "abcdefghijklmnopqrstuvwxyz" ∧ c ∈ "ABCDEFGHIJKLMNOPQRSTUVWXYZ" ∧ c ∈ "!@#$%^&*()_+-=[]{}|;':\",.<>?") ∧
                      o.password.count (fun c => c ∈ "0123456789") ≥ i.rule.getD.minDigits ∧
                      o.password.count (fun c => c ∈ "abcdefghijklmnopqrstuvwxyz") ≥ i.rule.getD.minLower ∧
                      o.password.count (fun c => c ∈ "ABCDEFGHIJKLMNOPQRSTUVWXYZ") ≥ i.rule.getD.minUpper ∧
                      o.password.count (fun c => c ∈ "!@#$%^&*()_+-=[]{}|;':\",.<>?") ≥ i.rule.getD.minSymbols ∧
                      i.rule.getD.minLength ≤ o.password.length ∧
                      o.password.length ≤ i.rule.getD.maxLength)

example : Spec.pre { characterSet := some { digits := true, lower := true, upper := false, symbols := false },
                     pattern := none,
                     rule := none,
                     length := 8 } ∧
          Spec.post { characterSet := some { digits := true, lower := true, upper := false, symbols := false },
                      pattern := none,
                      rule := none,
                      length := 8 }
                    { password := "a1b2c3d4" } := by
  unfold Spec; decide
