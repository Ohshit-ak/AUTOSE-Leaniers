import ContractForge
open ContractForge

-- 9.5.4/I2: 2) User Number (UN) The UN is variable in length and depends on the information on which it is based. The following formats are defined: Train Function Numbers (TFN) shall take one of the forms as defined in table 9-2. Leading zeros shall be used in those situations where the train number is less than five digits. Engine Function Numbers (EFN) shall take the format as defined in table 9-3. Coach Function Numbers (CFN) shall take the format as defined in table 9-4. Maintenance and Shunting Team Members. The UIN field format for calls to shunting teams and maintenance teams shall consist of a Location Number (LN), which identifies the location where the called party is registered, followed by a Function Code (FC). The Location Number shall consist of 5 digits and shall be assigned on a national basis. The Function Code shall consist of 4 digits. The first digit of the FC is related to the Team Type (TT) and is specified by table 9-5. The composition of the Function Code field for calls to shunting teams and maintenance teams shall be as defined in table 9-6. Train Controllers. The UIN field for calls to train controllers shall be a Location Number (LN) which identifies the location where the called party is registered. The Location Number shall consist of 5 digits and shall be assigned on a national basis. The FC field for calls to train controllers shall consist of two digits and be as defined in table 9-7. Mobile Subscriber Number (MSN). The UN of the MSN shall consist of the Subscriber Number. Group and broadcast calls. The UIN field format for group calls shall be a Service Area (SA) indicator, which identifies the area in which the group call is to be active. Each Service Area shall be allocated on a national basis. In network boundary areas, the Service Area shall be allocated on a bilateral basis. (See also subsection 9.9.) The FC field format for group calls shall consist of three digits and be as defined in table 9-8.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  un : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

-- Helper definitions for the formats
def isTFN (s : String) : Bool :=
  s.length = 5 ∧ s.toList.all Char.isDigit = true

def isEFN (s : String) : Bool :=
  s.length = 5 ∧ s.toList.all Char.isDigit = true

def isCFN (s : String) : Bool :=
  s.length = 5 ∧ s.toList.all Char.isDigit = true

def isLN (s : String) : Bool :=
  s.length = 5 ∧ s.toList.all Char.isDigit = true

def isFC (s : String) : Bool :=
  s.length = 4 ∧ s.toList.all Char.isDigit = true

def isTT (s : String) : Bool :=
  s.length = 1 ∧ s.toList.all Char.isDigit = true

def isSA (s : String) : Bool :=
  s.length = 3 ∧ s.toList.all Char.isDigit = true

def isFCGroup (s : String) : Bool :=
  s.length = 3 ∧ s.toList.all Char.isDigit = true

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => (i.un = "" ↔ o.valid = false) ∧
                     (i.un = "" → o.valid = true) ∧
                     (i.un ≠ "" →
                       (i.un.isTFN ↔
                         (i.un.length = 5 ∧
                          (i.un.toList.drop 0).take 1 = "1" ∧
                          i.un.toList.drop 1).take 4 = "0000")) ∧
                     (i.un ≠ "" →
                       (i.un.isEFN ↔
                         (i.un.length = 5 ∧
                          (i.un.toList.drop 0).take 1 = "2" ∧
                          i.un.toList.drop 1).take 4 = "0000")) ∧
                     (i.un ≠ "" →
                       (i.un.isCFN ↔
                         (i.un.length = 5 ∧
                          (i.un.toList.drop 0).take 1 = "3" ∧
                          (i.un.toList.drop 1).take 4 = "0000")) ∧
                         (i.un = "3000" → o.valid = false)) ∧
                     (i.un ≠ "" →
                       (i.un.isLN ∧ i.un.isFC ↔
                         (i.un.length = 9 ∧
                          i.un.toList.drop 0).take 5 = "40000" ∧
                          (i.un.toList.drop 5).take 4 = "0000")) ∧
                     (i.un ≠ "" →
                       (i.un.isTT ∧ i.un.isFC ↔
                         (i.un.length = 5 ∧
                          i.un.toList.drop 0).take 1 = "5" ∧
                          (i.un.toList.drop 1).take 4 = "0000")) ∧
                     (i.un ≠ "" →
                       (i.un.isSA ↔
                         (i.un.length = 3 ∧
                          i.un.toList.all Char.isDigit = true)) ∧
                         (i.un = "600" → o.valid = false)) ∧
                     (i.un ≠ "" →
                       (i.un.isFCGroup ↔
                         (i.un.length = 3 ∧
                          i.un.toList.all Char.isDigit = true)))

example : Spec.pre { un := "" } ∧
          Spec.post { un := "" } { valid := true } := by
  unfold Spec; decide

example : Spec.pre { un := "100000000" } ∧
          Spec.post { un := "100000000" } { valid := false } := by
  unfold Spec; decide

example : Spec.pre { un := "200000000" } ∧
          Spec.post { un := "200000000" } { valid := false } := by
  unfold Spec; decide

example : Spec.pre { un := "300000000" } ∧
          Spec.post { un := "300000000" } { valid := false } := by
  unfold Spec; decide

example : Spec.pre { un := "400000000" } ∧
          Spec.post { un := "400000000" } { valid := true } := by
  unfold Spec; decide

example : Spec.pre { un := "500000000" } ∧
          Spec.post { un := "500000000" } { valid := true } := by
  unfold Spec; decide

example : Spec.pre { un := "600" } ∧
          Spec.post { un := "600" } { valid := false } := by
  unfold Spec; decide

example : Spec.pre { un := "700" } ∧
          Spec.post { un := "700" } { valid := true } := by
  unfold Spec; decide
