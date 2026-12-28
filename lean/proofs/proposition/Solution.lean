import Target
import ProofData

theorem wishpool_solution : wishpool_target_prop := by
  have h : Quet.run [1] (quetData.drop 1) Quet.evidence = true := by decide +kernel
  refine ⟨rfl,?_⟩
  rintro (_|i) k hk
  · change some 1 = some k at hk
    exact Option.some.inj hk
  · have e := Quet.correct _ 0 [1] _ rfl h i k
    rw [List.getElem?_drop,show 1+i = i+1 by omega] at e
    simpa [Nat.add_comm 1 i] using e hk
