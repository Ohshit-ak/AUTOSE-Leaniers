import ContractForge
open ContractForge

-- 3.20.1/S4: The generation can be based on character sets, patterns or can be created according by rules.
-- compiles: False · rejects_bad_example: None · checked: False

structure CharacterSet where
  digits   : Bool
  lower    : Bool
  upper    : Bool
  special  : Bool
  deriving DecidableEq, Repr

structure Pattern where
  sequence : List Char
  repeat   : Nat
  deriving DecidableEq, Repr

structure Rule where
  condition : String
  action    : String
  deriving DecidableEq, Repr

structure Input where
  length    : Nat
  characterSets : List CharacterSet
  patterns  : List Pattern
  rules     : List Rule
  deriving DecidableEq, Repr

structure Output where
  password : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.length > 0
  post := fun i o => o.password.length = i.length ∧
                     (o.password.toList.all (fun c => i.characterSets.any (fun cs => cs.digits = true && c.isDigit) ∨
                                               cs.lower = true && c.isLower ∨
                                               cs.upper = true && c.isUpper ∨
                                               cs.special = true && c.isAlphanum) = true) ∧
                     (o.password.toList.all (fun c => i.patterns.any (fun p => p.sequence.all (fun c' => c' == c) ∧
                                                                       p.repeat = 1) = true) = true) ∧
                     (o.password.toList.all (fun c => i.rules.any (fun r => r.condition = "" ∧ r.action = "")) = true)

example : Spec.pre { length := 12, characterSets := [{ digits := true, lower := false, upper := false, special := false },
                                                     { digits := false, lower := true, upper := false, special := false },
                                                     { digits := false, lower := false, upper := true, special := false },
                                                     { digits := false, lower := false, upper := false, special := true }],
                    patterns := [{ sequence := "a", repeat := 1 }],
                    rules := [{ condition := "", action := "" }] } ∧
          Spec.post { length := 12, characterSets := [{ digits := true, lower := false, upper := false, special := false },
                                                       { digits := false, lower := true, upper := false, special := false },
                                                       { digits := false, lower := false, upper := true, special := false },
                                                       { digits := false, lower := false, upper := false, special := true }],
                      patterns := [{ sequence := "a", repeat := 1 }],
                      rules := [{ condition := "", action := "" }] }
                    { password := "a1b2c3d4e5f6" } := by
  unfold Spec; decide
