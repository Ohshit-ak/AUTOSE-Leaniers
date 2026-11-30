import ContractForge
open ContractForge

-- 4.2.4.1/I4: Performance. Overall performance of the Gemini telescope is defined as the percentage of viewable time during which exposures have been taken (i.e. sum of all exposure times over available time for exposures). To improve this performance, all possible concurrencies in system operation should be used. Best use of concurrency occurs when using the Sequencer.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  exposureTimes : List Nat -- each exposure time in seconds
  availableTime : Nat      -- total available time for exposures in seconds
  usingSequencer : Bool   -- whether the Sequencer is used
  deriving DecidableEq, Repr

structure Output where
  performance : Nat       -- performance percentage
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.exposureTimes.Nodup ∧ 0 < i.availableTime
  post := fun i o => o.performance = 
    (if i.usingSequencer then 
      (i.exposureTimes.sum * 100) / i.availableTime
    else 
      (i.exposureTimes.sum * 100) / i.availableTime - 20) -- 20% penalty for not using Sequencer

example : Spec.pre { exposureTimes := [10, 20, 30], availableTime := 60, usingSequencer := true } ∧
          Spec.post { exposureTimes := [10, 20, 30], availableTime := 60, usingSequencer := true }
                    { performance := 100 } := by
  unfold Spec; decide

example : Spec.pre { exposureTimes := [10, 20, 30], availableTime := 60, usingSequencer := false } ∧
          Spec.post { exposureTimes := [10, 20, 30], availableTime := 60, usingSequencer := false }
                    { performance := 80 } := by
  unfold Spec; decide
