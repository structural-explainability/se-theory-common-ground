/-
Copyright (c) 2026 Denise M. Case. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Denise M. Case
-/
module

public import SE.NeutralSubstrate.Neutrality.ByDesign
public import SE.NeutralSubstrate.Neutrality.PropertyRelation
public import SE.CommonGround.Scope.InScope
public import SE.CommonGround.Result.Independence

/-!
# Neutrality for Frameworks Neutral on a Vocabulary

Admissibility alone does not give common ground for a nontrivial fragment,
as `SE.CommonGround.Result.Independence` shows.
This module gives a condition on the framework class that is sufficient.

If a substrate's commitments lie in a vocabulary and can hold together,
and every admissible framework is neutral on that vocabulary,
then the substrate is neutral for that framework class.

A framework neutral on the vocabulary may still use it.
It may draw conclusions from the substrate's commitments.
It does not settle which of them hold.

The result covers every framework in the class without listing them.
Whether the admissible frameworks of a realization are all neutral on the
vocabulary is a question about the realization.
The result holds for classical propositional logic.
It does not establish neutrality by design.
-/

set_option autoImplicit false

namespace SE.CommonGround.Result

open SE.Framework
open SE.Logic
open SE.NeutralSubstrate.FrameworkRelative
open SE.NeutralSubstrate.Neutrality
open SE.Referent
open SE.Substrate
open SE.CommonGround.Logic
open SE.CommonGround.Scope

universe u v w x

public section

-- RR.DEFINES: SE.CommonGround.Result.neutral_of_neutralOn
/--
A substrate whose commitments are satisfiable and lie in the vocabulary `V`
is neutral when every admissible framework is neutral on `V`.
-/
theorem neutral_of_neutralOn
    {Atom : Type u}
    {R : ReferentCarriers.{v}}
    {S : SubstrateSystem.{u, v, w} (language Atom) R}
    {s : S.Carrier}
    {M : FrameworkSystem.{u, x} (language Atom).carrier}
    {V : Vocabulary Atom}
    (hvocabulary : TheoryIn V (S.commitments s))
    (hsatisfiable : ∃ v : Valuation Atom, Satisfies v (S.commitments s))
    (hneutralOn :
      ∀ framework,
        framework ∈ FrameworkClass (semanticConsequenceSystem Atom) M →
          NeutralOn V (M.commitments framework)) :
    Neutral (semanticConsequenceSystem Atom) S s M := by
  have hstability :
      ExtensionStability (semanticConsequenceSystem Atom) S s M := by
    apply extensionStability_iff.mpr
    intro framework hframework
    rw [substrateFrameworkCommitments_eq]
    obtain ⟨w, hw⟩ :=
      neutralOn_iff_compatible.mp
        (hneutralOn framework hframework) _ hvocabulary hsatisfiable
    exact consistent_iff_satisfiable.mpr
      ⟨w, satisfies_combine_iff.mpr (satisfies_union_iff.mp hw)⟩
  exact neutral_iff.mpr
    ⟨interpretiveNonCommitment_of_extensionStability hstability, hstability⟩

end

end SE.CommonGround.Result
