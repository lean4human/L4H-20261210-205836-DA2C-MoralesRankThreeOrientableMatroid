-- trureturing-ref: d7e5477d10c6685cc0562e5a0c26df47c5dcb9e0
import Target
import D5.S3.Combinatorics.Matroids.Representability.MoralesRankThree

/- The target statement carries its own universe parameters. The upstream theorem is
   used without a universe annotation, so its universes unify with those of the goal
   when the characteristic clause is applied to the given field and vector space. -/

theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨M, hGround, hRank, ⟨s, hChirotope⟩, ⟨w, hw⟩, hOnlyChar⟩ :=
    MoralesRankThree.exists_rank_three_orientable_only_char_103
  refine ⟨19, M, hGround, hRank, ⟨s, ?_⟩, ?_, ?_⟩
  · exact ⟨hChirotope.range_signs, hChirotope.nonzero, hChirotope.swap_first,
      hChirotope.swap_last, hChirotope.support, hChirotope.grassmann_plucker⟩
  · refine ⟨ZMod 103, inferInstance, inferInstance, w, ?_⟩
    exact fun I hI => hw I hI
  · intro K _ V _ _ wK hRep hZero
    have h103 := hOnlyChar K V wK (fun I hI => hRep I hI)
    exact (by decide : (0 : ℕ) ≠ 103) (hZero.symm.trans h103)
