-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Divergence.CompleteHockeyStickRefutation

open D5.S3.Quantum.Divergence.CompleteHockeyStickRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  have hChannel := h (Fin 2) (Fin 2) inferInstance inferInstance inferInstance inferInstance
    channel.toCompletelyPositiveMap channel.trace_preserving
  change (∀ gamma : ℝ, 1 ≤ gamma →
      completeCoefficient channel gamma true = completeCoefficient channel gamma false) ∧
    AntitoneOn (fun gamma => completeCoefficient channel gamma false) (Set.Ici 1) at hChannel
  exact (ne_of_lt refutes_monotonicity_and_orthogonal_reduction.2)
    (hChannel.1 2 (by norm_num))
