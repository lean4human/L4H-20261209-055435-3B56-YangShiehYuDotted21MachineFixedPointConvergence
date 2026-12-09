-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S1.Words.Patterns.ShiehYangYuMachineConvergence

theorem wishpool_solution : wishpool_target_prop := by
  have sameMachine : dotted21Machine = D5.S1.Words.Patterns.ShiehYangYuMachineConvergence.M := by
    with_unfolding_all rfl
  simpa only [wishpool_target_prop, sameMachine] using
    D5.S1.Words.Patterns.ShiehYangYuMachineConvergence.result
