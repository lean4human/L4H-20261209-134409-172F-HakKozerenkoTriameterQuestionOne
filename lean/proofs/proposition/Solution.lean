-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Graph.Triameter.CliqueChains

theorem wishpool_solution : wishpool_target_prop := by
  intro V inst G hconn _
  have hclassify := D5.S3.Combinatorics.Graph.Triameter.question1 hconn
  constructor
  · intro heq
    obtain ⟨q, f, h⟩ := hclassify.mp heq
    exact ⟨q, f, ⟨h.layers_nonempty, h.within_cliques, h.allowed_edges, h.interfaces_nonempty⟩⟩
  · rintro ⟨q, f, h⟩
    exact hclassify.mpr
      ⟨q, f, ⟨h.layers_nonempty, h.within_cliques, h.allowed_edges, h.interfaces_nonempty⟩⟩
