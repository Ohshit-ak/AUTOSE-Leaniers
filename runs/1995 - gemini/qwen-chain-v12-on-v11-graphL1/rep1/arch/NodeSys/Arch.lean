import ContractForge
open ContractForge

-- L1 architecture of NodeSys (generated; statements by the harness)

-- locked context sha 015199f431a3; chain: Node

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace L0_3_2_3_s1
-- 3.2.3/S1
structure Node where
  workstations : Nat
  deriving DecidableEq, Repr

structure Input where
  nodes : List Node
  deriving DecidableEq, Repr

structure Output where
  capacityNodes : Nat
  capacityUsers : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.nodes.Nodup
  post := fun i o => o.capacityNodes = (i.nodes.map (·.workstations)).sum ∧
                     (o.capacityUsers = (i.nodes.map (·.workstations)).sum ↔
                      i.nodes.length = 1)
end L0_3_2_3_s1

namespace L0_3_2_3_s12
-- 3.2.3/S12
structure Input where
  activeNodes : Nat
  maxCapacity : Nat := 10
  deriving DecidableEq, Repr

structure Output where
  activeNodes : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 ≤ i.activeNodes ∧ i.activeNodes ≤ 3
  post := fun i o => o.activeNodes = i.activeNodes ∧
                     (o.activeNodes ≤ i.maxCapacity ↔ i.activeNodes ≤ 10)
end L0_3_2_3_s12

/-- Messages of NodeSys: a request to and a response from each operation. -/
inductive NodeSysMsg where
  | req_3_2_3_s1 (i : L0_3_2_3_s1.Input)
  | res_3_2_3_s1 (o : L0_3_2_3_s1.Output)
  | req_3_2_3_s12 (i : L0_3_2_3_s12.Input)
  | res_3_2_3_s12 (o : L0_3_2_3_s12.Output)

/-- The system spec of NodeSys: every L0 spec of the group, one case per operation. -/
def NodeSysSystemSpec : Contract NodeSysMsg NodeSysMsg where
  pre := fun m => match m with
    | .req_3_2_3_s1 i => L0_3_2_3_s1.Spec.pre i
    | .req_3_2_3_s12 i => L0_3_2_3_s12.Spec.pre i
    | _ => False
  post := fun m m' => match m with
    | .req_3_2_3_s1 i => ∃ o, m' = .res_3_2_3_s1 o ∧ L0_3_2_3_s1.Spec.post i o
    | .req_3_2_3_s12 i => ∃ o, m' = .res_3_2_3_s12 o ∧ L0_3_2_3_s12.Spec.post i o
    | _ => False

-- ===== component Node =====

def Node_pre_3_2_3_s1 (i : L0_3_2_3_s1.Input) : Prop := i.nodes.Nodup
def Node_post_3_2_3_s1 (i : L0_3_2_3_s1.Input) (o : L0_3_2_3_s1.Output) : Prop := 
  o.capacityNodes = (i.nodes.map (·.workstations)).sum ∧
  (o.capacityUsers = (i.nodes.map (·.workstations)).sum ↔
   i.nodes.length = 1)

def Node_pre_3_2_3_s12 (i : L0_3_2_3_s12.Input) : Prop := 0 ≤ i.activeNodes ∧ i.activeNodes ≤ 3
def Node_post_3_2_3_s12 (i : L0_3_2_3_s12.Input) (o : L0_3_2_3_s12.Output) : Prop := 
  o.activeNodes = i.activeNodes ∧ (o.activeNodes ≤ i.maxCapacity ↔ i.activeNodes ≤ 10)

/-- Component Node: owns 3.2.3/S1, 3.2.3/S12. -/
def NodeContract : Contract NodeSysMsg NodeSysMsg where
  pre := fun m => match m with
    | .req_3_2_3_s1 i => Node_pre_3_2_3_s1 i
    | .req_3_2_3_s12 i => Node_pre_3_2_3_s12 i
    | _ => True
  post := fun m m' => match m with
    | .req_3_2_3_s1 i => ∃ o, m' = .res_3_2_3_s1 o ∧ Node_post_3_2_3_s1 i o
    | .req_3_2_3_s12 i => ∃ o, m' = .res_3_2_3_s12 o ∧ Node_post_3_2_3_s12 i o
    | _ => m' = m

theorem trace_pre_Node_3_2_3_s1 : ∀ i : L0_3_2_3_s1.Input, L0_3_2_3_s1.Spec.pre i → Node_pre_3_2_3_s1 i := by
  intros
  first
  | (simp_all [Node_pre_3_2_3_s1, Node_post_3_2_3_s1, L0_3_2_3_s1.Spec, Node_pre_3_2_3_s12, Node_post_3_2_3_s12]; done)
  | (simp_all [Node_pre_3_2_3_s1, Node_post_3_2_3_s1, L0_3_2_3_s1.Spec, Node_pre_3_2_3_s12, Node_post_3_2_3_s12]; omega)
  | (simp_all [Node_pre_3_2_3_s1, Node_post_3_2_3_s1, L0_3_2_3_s1.Spec, Node_pre_3_2_3_s12, Node_post_3_2_3_s12]; decide)
  | (simp_all [Node_pre_3_2_3_s1, Node_post_3_2_3_s1, L0_3_2_3_s1.Spec, Node_pre_3_2_3_s12, Node_post_3_2_3_s12]; grind)
  | (unfold Node_pre_3_2_3_s1 Node_post_3_2_3_s1 at *; simp_all; done)
  | (simp_all [Node_pre_3_2_3_s1, Node_post_3_2_3_s1, L0_3_2_3_s1.Spec, Node_pre_3_2_3_s12, Node_post_3_2_3_s12])

theorem trace_post_Node_3_2_3_s1 : ∀ (i : L0_3_2_3_s1.Input) (o : L0_3_2_3_s1.Output), L0_3_2_3_s1.Spec.pre i → Node_post_3_2_3_s1 i o → L0_3_2_3_s1.Spec.post i o := by
  intros
  first
  | (simp_all [Node_pre_3_2_3_s1, Node_post_3_2_3_s1, L0_3_2_3_s1.Spec, Node_pre_3_2_3_s12, Node_post_3_2_3_s12]; done)
  | (simp_all [Node_pre_3_2_3_s1, Node_post_3_2_3_s1, L0_3_2_3_s1.Spec, Node_pre_3_2_3_s12, Node_post_3_2_3_s12]; omega)
  | (simp_all [Node_pre_3_2_3_s1, Node_post_3_2_3_s1, L0_3_2_3_s1.Spec, Node_pre_3_2_3_s12, Node_post_3_2_3_s12]; decide)
  | (simp_all [Node_pre_3_2_3_s1, Node_post_3_2_3_s1, L0_3_2_3_s1.Spec, Node_pre_3_2_3_s12, Node_post_3_2_3_s12]; grind)
  | (unfold Node_pre_3_2_3_s1 Node_post_3_2_3_s1 at *; simp_all; done)
  | (simp_all [Node_pre_3_2_3_s1, Node_post_3_2_3_s1, L0_3_2_3_s1.Spec, Node_pre_3_2_3_s12, Node_post_3_2_3_s12])

theorem trace_pre_Node_3_2_3_s12 : ∀ i : L0_3_2_3_s12.Input, L0_3_2_3_s12.Spec.pre i → Node_pre_3_2_3_s12 i := by
  intros
  first
  | (simp_all [Node_pre_3_2_3_s12, Node_post_3_2_3_s12, L0_3_2_3_s12.Spec, Node_pre_3_2_3_s1, Node_post_3_2_3_s1]; done)
  | (simp_all [Node_pre_3_2_3_s12, Node_post_3_2_3_s12, L0_3_2_3_s12.Spec, Node_pre_3_2_3_s1, Node_post_3_2_3_s1]; omega)
  | (simp_all [Node_pre_3_2_3_s12, Node_post_3_2_3_s12, L0_3_2_3_s12.Spec, Node_pre_3_2_3_s1, Node_post_3_2_3_s1]; decide)
  | (simp_all [Node_pre_3_2_3_s12, Node_post_3_2_3_s12, L0_3_2_3_s12.Spec, Node_pre_3_2_3_s1, Node_post_3_2_3_s1]; grind)
  | (unfold Node_pre_3_2_3_s12 Node_post_3_2_3_s12 at *; simp_all; done)
  | (simp_all [Node_pre_3_2_3_s12, Node_post_3_2_3_s12, L0_3_2_3_s12.Spec, Node_pre_3_2_3_s1, Node_post_3_2_3_s1])

theorem trace_post_Node_3_2_3_s12 : ∀ (i : L0_3_2_3_s12.Input) (o : L0_3_2_3_s12.Output), L0_3_2_3_s12.Spec.pre i → Node_post_3_2_3_s12 i o → L0_3_2_3_s12.Spec.post i o := by
  intros
  first
  | (simp_all [Node_pre_3_2_3_s12, Node_post_3_2_3_s12, L0_3_2_3_s12.Spec, Node_pre_3_2_3_s1, Node_post_3_2_3_s1]; done)
  | (simp_all [Node_pre_3_2_3_s12, Node_post_3_2_3_s12, L0_3_2_3_s12.Spec, Node_pre_3_2_3_s1, Node_post_3_2_3_s1]; omega)
  | (simp_all [Node_pre_3_2_3_s12, Node_post_3_2_3_s12, L0_3_2_3_s12.Spec, Node_pre_3_2_3_s1, Node_post_3_2_3_s1]; decide)
  | (simp_all [Node_pre_3_2_3_s12, Node_post_3_2_3_s12, L0_3_2_3_s12.Spec, Node_pre_3_2_3_s1, Node_post_3_2_3_s1]; grind)
  | (unfold Node_pre_3_2_3_s12 Node_post_3_2_3_s12 at *; simp_all; done)
  | (simp_all [Node_pre_3_2_3_s12, Node_post_3_2_3_s12, L0_3_2_3_s12.Spec, Node_pre_3_2_3_s1, Node_post_3_2_3_s1])

theorem po2_NodeSys : Contract.Refines (NodeContract) NodeSysSystemSpec := by
  refine ⟨?_, ?_⟩
  · intro m h
    cases m with
    | req_3_2_3_s1 i => exact trace_pre_Node_3_2_3_s1 i h
    | res_3_2_3_s1 o => cases h
    | req_3_2_3_s12 i => exact trace_pre_Node_3_2_3_s12 i h
    | res_3_2_3_s12 o => cases h
  · intro m z hpre h1
    cases m with
    | req_3_2_3_s1 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Node_3_2_3_s1 i o hpre h1⟩
    | res_3_2_3_s1 o => cases hpre
    | req_3_2_3_s12 i =>
      obtain ⟨o, rfl, h1⟩ := h1
      exact Exists.intro _ ⟨rfl, trace_post_Node_3_2_3_s12 i o hpre h1⟩
    | res_3_2_3_s12 o => cases hpre

theorem system_sound_NodeSys {f : NodeSysMsg → NodeSysMsg}
    (hf : NodeContract.Satisfies f) : NodeSysSystemSpec.Satisfies f :=
  Contract.refines_sound po2_NodeSys hf
