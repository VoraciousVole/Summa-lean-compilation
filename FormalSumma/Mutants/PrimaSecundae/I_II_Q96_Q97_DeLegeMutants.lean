import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q96_Q97_DeLege

/-!
@provenance st_id="I-II.q96.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "BonumCommune", "Virtus", "Simpliciter", "SecundumQuid", "Ratio", "LexNaturalis", "LexAeterna", "ActusHumanus"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for cluster I_II_Q96_Q97_DeLege (4 OBJ-* objection mutants and 3 MUT-* historical counter-position mutants). Proves both refutation under RespondeoBody and counterfeit satisfiability with ¬ RespondeoBody for every mutant without importing the Model file."
-/

namespace FormalSumma.Mutants.I_II_Q96_Q97_DeLegeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q96_Q97_DeLege
open FormalSumma.Adjudicated.I_II_Q96_Q97_DeLege

/-! ## Standalone Base State for Minimal Counterfeit Witnesses -/

private def baseModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

private def baseLexHumana : Lex Unit where
  estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
  adBonumCommune       := ∃ a ∈ Ω₀.agents, a.statusViae = .inVia
  aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
  promulgatio          := petrusViator ∈ Ω₀.agents
  praecipit            := fun _ => True

private def baseState : I_II_Q96_Q97_DeLegeState where
  ip := defaultIP
  lexHumana := baseLexHumana
  ordoModalis := baseModalis
  disputatioEdge := fun _ _ _ _ => True
  lexHumanaEstVera := estLexVera baseLexHumana
  ponendaSecundumAmbitum :=
    { simpliciter  := fun a => a = .inCommuniProMultitudine
      secundumQuid := fun _ a => a = .proPersonaSingulariTantum }
  cohibetGenusVitiorum := fun g => g = .gravioraVitiaContraSocietatem
  cohibereGravioraEstConveniens := True
  mensuraHomogeneaMultitudiniImperfectae := True
  ordinatioVirtutis :=
    { idemRe := fun _ _ => True
      differensRatione := fun x y => x ≠ y }
  praecipitActusOmniumVirtutum :=
    { simpliciter  := fun a => a = .referibileAdBonumCommune
      secundumQuid := fun _ a => a = .referibileAdBonumCommune }
  obligatInConscientia :=
    { simpliciter  := fun s => s = .iusta
      secundumQuid := fun r s =>
        r = .propterScandalumEtTurbationemVitandam ∧ s = .iniustaContraBonumHumanum }
  lexIniustaEstViolentiaPotiusQuamLex := True
  subditurLegi := fun sub vis =>
    match sub, vis with
    | .subditusImperfectus, .visDirectiva => True
    | .subditusImperfectus, .visCoactiva  => True
    | .subditusVirtuosus,   .visDirectiva => True
    | .princepsLegislator,  .visDirectiva => True
    | _, _                                => False
  princepsSubditurDeoEtVoluntarieDirectivae := True
  licetAgerePraeterVerba := fun c => c = .periculumSubitumEtCommunisSalus
  lexHumanaDeficitInCasuPerAccidens := True
  lexHumanaEstMutabilis := fun _ => True
  lexNaturalisInPrincipiisImmutabilis := True
  mutandaEstLex := fun c => c = .evidensEtMagnaUtilitasCommunis
  mutatioPerSeDetrahitConsuetudini := True
  consuetudoManifestatConsensumPerActumHumanum := True
  consuetudoHabetEffectum := fun e => e ≠ .aboletLegemNaturalemVelDivinam
  rectorPotestDispensarePropterBonumCommune := True
  dispensatioSineAequitateEstInfidelisVelAcceptioPersonarum := True

/-! ## Objection Mutants (`OBJ-*`) -/

/--
`OBJ_LexCohibetOmniaVitia` (`ST I-II, q. 96, a. 2, obj. 1–3`):
Asserts that human law must repress all vices indiscriminately (`omniaVitia`),
ignoring the homogeneity of measure with an imperfect multitude.
-/
def OBJ_LexCohibetOmniaVitia (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  M.cohibetGenusVitiorum .omniaVitia

theorem OBJ_LexCohibetOmniaVitia_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_LexCohibetOmniaVitia M := by
  intro M hB hMut
  exact (thm_I_II_q96_a2 M hB).2.1 hMut

theorem OBJ_LexCohibetOmniaVitia_counterfeit_sat :
    ∃ M_counter, OBJ_LexCohibetOmniaVitia M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q96_Q97_DeLegeState :=
    { baseState with cohibetGenusVitiorum := fun _ => True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact OBJ_LexCohibetOmniaVitia_refuted M_counter hB trivial

/--
`OBJ_LexIniustaObligatSimpliciter` (`ST I-II, q. 96, a. 4, obj. 1–2`):
Asserts that even an unjust law contrary to human good binds in conscience *simpliciter*.
-/
def OBJ_LexIniustaObligatSimpliciter (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  M.obligatInConscientia.simpliciter .iniustaContraBonumHumanum

theorem OBJ_LexIniustaObligatSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_LexIniustaObligatSimpliciter M := by
  intro M hB hMut
  exact (thm_I_II_q96_a4 M hB).2.2.1 hMut

theorem OBJ_LexIniustaObligatSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_LexIniustaObligatSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q96_Q97_DeLegeState :=
    { baseState with
      obligatInConscientia :=
        { baseState.obligatInConscientia with
          simpliciter := fun s => s = .iusta ∨ s = .iniustaContraBonumHumanum } }
  refine ⟨M_counter, Or.inr rfl, ?_⟩
  intro hB
  exact OBJ_LexIniustaObligatSimpliciter_refuted M_counter hB (Or.inr rfl)

/--
`OBJ_PrincepsSubditurCoactivae` (`ST I-II, q. 96, a. 5, obj. 1–3`):
Asserts that the sovereign prince is subjected to the coercive power (*vis coactiva*) of human law.
-/
def OBJ_PrincepsSubditurCoactivae (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  M.subditurLegi .princepsLegislator .visCoactiva

theorem OBJ_PrincepsSubditurCoactivae_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_PrincepsSubditurCoactivae M := by
  intro M hB hMut
  exact (thm_I_II_q96_a5 M hB).2.2.2.2.2.1 hMut

theorem OBJ_PrincepsSubditurCoactivae_counterfeit_sat :
    ∃ M_counter, OBJ_PrincepsSubditurCoactivae M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q96_Q97_DeLegeState :=
    { baseState with subditurLegi := fun _ _ => True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact OBJ_PrincepsSubditurCoactivae_refuted M_counter hB trivial

/--
`OBJ_MutandaLexProLeviMelioratione` (`ST I-II, q. 97, a. 2, obj. 1–3`):
Asserts that human law ought to be changed for any slight improvement despite the loss of custom.
-/
def OBJ_MutandaLexProLeviMelioratione (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  M.mutandaEstLex .levisMelioratioCumDamnoConsuetudinis

theorem OBJ_MutandaLexProLeviMelioratione_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_MutandaLexProLeviMelioratione M := by
  intro M hB hMut
  exact (thm_I_II_q97_a2 M hB).2.2.1 hMut

theorem OBJ_MutandaLexProLeviMelioratione_counterfeit_sat :
    ∃ M_counter, OBJ_MutandaLexProLeviMelioratione M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q96_Q97_DeLegeState :=
    { baseState with mutandaEstLex := fun _ => True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact OBJ_MutandaLexProLeviMelioratione_refuted M_counter hB trivial

/-! ## Historical Counter-Position Mutants (`MUT-*`) -/

/--
`MUT_LegalPositivismConscientia` (Absolutist legal positivism):
Claims that human laws contrary to divine law bind in conscience *simpliciter*
and denies that unjust enactments are violence rather than genuine law.
-/
def MUT_LegalPositivismConscientia (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  M.obligatInConscientia.simpliciter .iniustaContraBonumDivinum ∧
  ¬ M.lexIniustaEstViolentiaPotiusQuamLex

theorem MUT_LegalPositivismConscientia_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_LegalPositivismConscientia M := by
  intro M hB hMut
  exact (thm_I_II_q96_a4 M hB).2.2.2.2.1 hMut.1

theorem MUT_LegalPositivismConscientia_counterfeit_sat :
    ∃ M_counter, MUT_LegalPositivismConscientia M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q96_Q97_DeLegeState :=
    { baseState with
      obligatInConscientia :=
        { baseState.obligatInConscientia with simpliciter := fun _ => True }
      lexIniustaEstViolentiaPotiusQuamLex := False }
  have hMut : MUT_LegalPositivismConscientia M_counter := ⟨trivial, id⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_LegalPositivismConscientia_refuted M_counter hB hMut

/--
`MUT_StaticLegalRigorism` (Static legalism / anti-*epieikeia* rigorism):
Denies that human law is mutable from the progress of human reason and denies
that one may act beside the letter in sudden peril for the common safety.
-/
def MUT_StaticLegalRigorism (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  ¬ M.lexHumanaEstMutabilis .progressusRationisHumanae ∧
  ¬ M.licetAgerePraeterVerba .periculumSubitumEtCommunisSalus

theorem MUT_StaticLegalRigorism_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_StaticLegalRigorism M := by
  intro M hB hMut
  exact hMut.1 (thm_I_II_q97_a1 M hB).1

theorem MUT_StaticLegalRigorism_counterfeit_sat :
    ∃ M_counter, MUT_StaticLegalRigorism M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q96_Q97_DeLegeState :=
    { baseState with
      lexHumanaEstMutabilis := fun _ => False
      licetAgerePraeterVerba := fun _ => False }
  have hMut : MUT_StaticLegalRigorism M_counter := ⟨id, id⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_StaticLegalRigorism_refuted M_counter hB hMut

/--
`MUT_CustomAbolishesNaturalLaw` (Radical conventionalism / historicist voluntarism):
Claims that custom can abolish natural or divine law and denies the immutability
of natural law's first principles.
-/
def MUT_CustomAbolishesNaturalLaw (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  M.consuetudoHabetEffectum .aboletLegemNaturalemVelDivinam ∧
  ¬ M.lexNaturalisInPrincipiisImmutabilis

theorem MUT_CustomAbolishesNaturalLaw_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_CustomAbolishesNaturalLaw M := by
  intro M hB hMut
  exact (thm_I_II_q97_a3 M hB).2.2.2.2.2.2.1 hMut.1

theorem MUT_CustomAbolishesNaturalLaw_counterfeit_sat :
    ∃ M_counter, MUT_CustomAbolishesNaturalLaw M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q96_Q97_DeLegeState :=
    { baseState with
      consuetudoHabetEffectum := fun _ => True
      lexNaturalisInPrincipiisImmutabilis := False }
  have hMut : MUT_CustomAbolishesNaturalLaw M_counter := ⟨trivial, id⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_CustomAbolishesNaturalLaw_refuted M_counter hB hMut

end FormalSumma.Mutants.I_II_Q96_Q97_DeLegeMutants
