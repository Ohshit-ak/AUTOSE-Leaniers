import ContractForge
open ContractForge

-- Design Constraints/S15: The allowed users only can able to Add, Modify or delete the VSP master information including payment terms.

-- L0 spec

structure VSP where
  name    : String
  terms   : String
  deriving DecidableEq, Repr

structure Input where
  vsp     : Option VSP
  action  : String
  deriving DecidableEq, Repr

structure Output where
  vsp     : Option VSP
  action  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.action ∈ ["Add", "Modify", "Delete"]
  post := fun i o => (o.action = i.action) ∧
                     (o.vsp = i.vsp ∨
                      (o.action = "Add" → o.vsp.isSome ∧ o.vsp.getD { name := "", terms := "" } ≠ { name := "", terms := "" }) ∧
                      (o.action = "Modify" → o.vsp.isSome ∧ o.vsp.getD { name := "", terms := "" } ≠ { name := "", terms := "" }) ∧
                      (o.action = "Delete" → o.vsp.isNone))

example : Spec.pre { vsp := some { name := "VSP1", terms := "30 days" }, action := "Modify" } ∧
          Spec.post { vsp := some { name := "VSP1", terms := "30 days" }, action := "Modify" }
                    { vsp := some { name := "VSP1", terms := "30 days" }, action := "Modify" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  vsp     : Option VSP
  action  : String
  deriving DecidableEq, Repr

def ComputeVSPContract : Contract Input Mid where
  pre  := fun i => i.action ∈ ["Add", "Modify", "Delete"]
  post := fun i m => (m.vsp = i.vsp ∨
                      (i.action = "Add" → m.vsp.isSome ∧ m.vsp.getD { name := "", terms := "" } ≠ { name := "", terms := "" }) ∧
                      (i.action = "Modify" → m.vsp.isSome ∧ m.vsp.getD { name := "", terms := "" } ≠ { name := "", terms := "" }) ∧
                      (i.action = "Delete" → m.vsp.isNone)) ∧ m.action = i.action

def ApplyActionContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.action = m.action ∧
                     (o.vsp = m.vsp ∨
                      (m.action = "Add" → o.vsp.isSome ∧ o.vsp.getD { name := "", terms := "" } ≠ { name := "", terms := "" }) ∧
                      (m.action = "Modify" → o.vsp.isSome ∧ o.vsp.getD { name := "", terms := "" } ≠ { name := "", terms := "" }) ∧
                      (m.action = "Delete" → o.vsp.isNone))

theorem po1 : Contract.Compatible ComputeVSPContract ApplyActionContract := by
  discharge_po1 [ComputeVSPContract, ApplyActionContract, Spec]

theorem po2 : Contract.Refines (ComputeVSPContract.seq ApplyActionContract) Spec := by
  discharge_po2 [ComputeVSPContract, ApplyActionContract, Spec]

-- L2 ComputeVSPContract (success=False)

def ComputeVSPContractImpl (x : Input) : Mid :=
  { vsp := if x.action = "Add" then
              if x.vsp.isSome then x.vsp else some { name := "", terms := "" }
            else if x.action = "Modify" then
              if x.vsp.isSome then x.vsp else some { name := "", terms := "" }
            else if x.action = "Delete" then
              none
            else x.vsp,
    action := x.action }

-- L2 ApplyActionContract (success=False)

def ApplyActionContractImpl (x : Mid) : Output :=
  { vsp := if x.action = "Add" then
              if x.vsp.isSome then x.vsp
              else some { name := "", terms := "" }
            else if x.action = "Modify" then
              if x.vsp.isSome then x.vsp
              else some { name := "", terms := "" }
            else if x.action = "Delete" then
              none
            else x.vsp,
    action := x.action }
