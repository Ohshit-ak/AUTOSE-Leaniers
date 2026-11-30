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
  length   : Nat
  characterSets : List CharacterSet
  patterns : List Pattern
  rules : List Rule
  deriving DecidableEq, Repr

structure Output where
  password : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.length > 0
  post := fun i o => o.password.length = i.length ∧
                     (o.password.toList.all (fun c => i.characterSets.any (fun cs => cs.digits = true → c.isDigit) ∧
                                               cs.lower = true → c.isLower) = true) ∧
                     (o.password.toList.all (fun c => i.characterSets.any (fun cs => cs.upper = true → c.isUpper) = true) = true) ∧
                     (o.password.toList.all (fun c => i.characterSets.any (fun cs => cs.symbols = true → c.isPunct) = true) = true) ∧
                     (o.password.toList.all (fun c => i.patterns.any (fun p => p.sequence = "" ∧ p.repeat = 1 → c.isDigit) = true) = true) ∧
                     (o.password.toList.all (fun c => i.patterns.any (fun p => p.sequence = "" ∧ p.repeat = 1 → c.isLower) = true) = true) ∧
                     (o.password.toList.all (fun c => i.patterns.any (fun p => p.sequence = "" ∧ p.repeat = 1 → c.isUpper) = true) = true) ∧
                     (o.password.toList.all (fun c => i.patterns.any (fun p => p.sequence = "" ∧ p.repeat = 1 → c.isPunct) = true) = true) ∧
                     (o.password.toList.all (fun c => i.rules.any (fun r => r.condition = "" ∧ r.replacement = "" → c.isDigit) = true) = true) ∧
                     (o.password.toList.all (fun c => i.rules.any (fun r => r.condition = "" ∧ r.replacement = "" → c.isLower) = true) = true) ∧
                     (o.password.toList.all (fun c => i.rules.any (fun r => r.condition = "" ∧ r.replacement = "" → c.isUpper) = true) = true) ∧
                     (o.password.toList.all (fun c => i.rules.any (fun r => r.condition = "" ∧ r.replacement = "" → c.isPunct) = true) = true)

example : Spec.pre { length := 12, characterSets := [{ digits := true, lower := true, upper := false, symbols := false },
                                                      { digits := false, lower := true, upper := true, symbols := false }],
                     patterns := [{ sequence := "abc", repeat := 1 }],
                     rules := [{ condition := "", replacement := "" }] } ∧
          Spec.post { length := 12, characterSets := [{ digits := true, lower := true, upper := false, symbols := false },
                                                       { digits := false, lower := true, upper := true, symbols := false }],
                      patterns := [{ sequence := "abc", repeat := 1 }],
                      rules := [{ condition := "", replacement := "" }] }
                    { password := "a1b2c3d4e5f6" } := by
  unfold Spec; decide
