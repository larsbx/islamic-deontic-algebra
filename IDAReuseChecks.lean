import IslamicDeonticAlgebra

/-! These synthetic controls check the imported API, not any religious ruling. -/

namespace IDAReuseChecks

open Usul Usul.IDA

theorem meet_reused (a b : Hukm) : meet a b = meet b a :=
  meet_comm a b

theorem omission_reused (a : Hukm) : sigma (sigma a) = a :=
  sigma_involutive a

theorem conflict_not_default :
    intersectKnown (Constraint.singleton .wajib) (Constraint.singleton .haram) = .conflict := by
  decide

theorem missing_not_permitted :
    combineSame .noRuling (.known (Constraint.singleton .mubah)) = .noRuling := rfl

theorem suspension_not_permitted :
    combineSame .suspended (.known (Constraint.singleton .mubah)) = .suspended := rfl

theorem missing_distinct_from_explicit_permission :
    (Judgment.Payload.noRuling : Judgment.Payload (Judgment.Answer .taklifi))
      ≠ .known (Constraint.singleton .mubah) :=
  Judgment.missing_ne_known .taklifi (Constraint.singleton .mubah)

def syntheticRef : Judgment.SourceRef :=
  ⟨1, List.replicate 32 0, 8, 2, 4, List.replicate 32 1⟩

theorem valid_ref_shape_only : syntheticRef.WellFormed := by decide

theorem malformed_digest_rejected :
    ¬ ({syntheticRef with passageHash := []}).WellFormed := by decide

theorem out_of_range_passage_rejected :
    ¬ ({syntheticRef with passageEnd := 9}).WellFormed := by decide

-- Interface checks for the actual upstream authority gates and context proof.
#check Judgment.validate
#check Judgment.accepted_unique_admitted
#check Judgment.revalidate_revoked_not_accepted
#check Derivation.verifyReceipt_sound
#check Admission.Plan.conditional_sound

#print axioms meet_reused
#print axioms omission_reused
#print axioms conflict_not_default
#print axioms missing_not_permitted
#print axioms suspension_not_permitted
#print axioms missing_distinct_from_explicit_permission
#print axioms valid_ref_shape_only
#print axioms malformed_digest_rejected
#print axioms out_of_range_passage_rejected

end IDAReuseChecks
