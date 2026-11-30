import ContractForge
open ContractForge

-- 9.5.3/I2: 2) User Identifier Number: The User Identifier Number (UIN) shall be one of the following numbers (as identified by the CT): (M) Train Number (TN): a number given to a train by operational staff for a particular journey. This number shall be unique for the duration of the journey. Note. For certain Train Numbers (e.g. 1234 and 123), a risk exists when dialling a number by keying in individual digits e.g. by the dispatcher. In this circumstance the risk of connecting to an un-intended train exists if there is a delay between keyed-in digits. There is no risk of ambiguity if block dialling is employed. Engine Number (EN): a unique number given to a tractive unit to identify it permanently. The UIC has introduced a uniform identification marking system for tractive stock crossing frontiers [UIC 438-3]. In order to call a particular locomotive, it shall be possible to call a number associated with the tractive unit's stock number. The actual number of the unit, which shall be used as the EN, is based on the complete identification number. Coach Number (CN): a unique number given to a coach (which is not a tractive unit) to identify it permanently. The UIC has introduced a uniform identification marking for passenger rolling stock [UIC 438-1]. In order to call a particular coach it shall be possible to call a number associated with the vehicle marking. The total vehicle marking consists of 12 digits. The actual number of the coach is denoted by seven digits (positions 5 to 11 of the complete vehicle marking), which shall be used as the CN7. Shunting Team Location Number (STLN) Maintenance Team Location Number (MTLN) Train Controller Location Number (TCLN) Group Location Number (GLN) Mobile Subscriber Number (MSN)

-- L0 spec

structure Input where
  tn : Option String
  en : Option String
  cn : Option String
  stln : Option String
  mtln : Option String
  tcln : Option String
  gln : Option String
  msn : Option String
  deriving DecidableEq, Repr

structure Output where
  uin : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.tn.isSome ∨ i.en.isSome ∨ i.cn.isSome ∨ i.stln.isSome ∨ i.mtln.isSome ∨ i.tcln.isSome ∨ i.gln.isSome ∨ i.msn.isSome
  post := fun i o => (o.uin = i.tn.getD "TN" ↔ i.tn.isSome) ∧
                     (o.uin = i.en.getD "EN" ↔ i.en.isSome) ∧
                     (o.uin = i.cn.getD "CN7" ↔ i.cn.isSome) ∧
                     (o.uin = i.stln.getD "STLN" ↔ i.stln.isSome) ∧
                     (o.uin = i.mtln.getD "MTLN" ↔ i.mtln.isSome) ∧
                     (o.uin = i.tcln.getD "TCLN" ↔ i.tcln.isSome) ∧
                     (o.uin = i.gln.getD "GLN" ↔ i.gln.isSome) ∧
                     (o.uin = i.msn.getD "MSN" ↔ i.msn.isSome)

example : Spec.pre { tn := some "1234", en := none, cn := none, stln := none, mtln := none, tcln := none, gln := none, msn := none } ∧
          Spec.post { tn := some "1234", en := none, cn := none, stln := none, mtln := none, tcln := none, gln := none, msn := none }
                    { uin := some "1234" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { uin := if x.tn.isSome then x.tn.getD "TN" else if x.en.isSome then x.en.getD "EN" else if x.cn.isSome then x.cn.getD "CN7" else if x.stln.isSome then x.stln.getD "STLN" else if x.mtln.isSome then x.mtln.getD "MTLN" else if x.tcln.isSome then x.tcln.getD "TCLN" else if x.gln.isSome then x.gln.getD "GLN" else if x.msn.isSome then x.msn.getD "MSN" else "TN" }
