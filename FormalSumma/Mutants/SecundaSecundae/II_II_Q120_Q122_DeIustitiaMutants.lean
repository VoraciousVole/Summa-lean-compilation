import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q120_Q122_DeIustitia

/-!
@provenance st_id="II-II.q120.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Epieikeia", "Iustitia", "Pietas", "DonumSpiritusSancti", "Decalogus", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Virtus"]
@english_summary "Adversarial mutant suite for ST II-II qq. 120-122 (De epikeia, de dono pietatis, et de praeceptis iustitiae / Decalogo), proving both refutation under RespondeoBody and counterfeit satisfiability for six objection and historical counter-position mutants without importing the Model witness module."
-/
namespace FormalSumma.Mutants.II_II_Q120_Q122_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q120_Q122_DeIustitia
open FormalSumma.Adjudicated.II_II_Q120_Q122_DeIustitia

/-- Self-contained `Disputatio` resolution relation matching the 8 bijective and 2 non-bijective articles of qq. 120-122 (no Model import). -/
private def counterfeitResolvit (aid : ArticulusId) (res obj : Nat) (m : ModusResolutionis) : Prop :=
  match aid.stId, res, obj, m with
  | "II-II.q120.a1", 1, 1, .distinguishedSecundumQuid => petrusViator.statusViae = .inVia
  | "II-II.q120.a1", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q120.a1", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q120.a2", 1, 1, .distinguishedSecundumQuid => petrusViator.statusViae = .inVia
  | "II-II.q120.a2", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q120.a2", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q121.a1", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q121.a1", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q121.a1", 3, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q121.a1", 3, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q121.a1", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q121.a2", 1, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q121.a2", 2, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a1", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a1", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a1", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a1", 4, 4, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a2", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a2", 2, 2, .distinguishedSecundumQuid => petrusViator.statusViae = .inVia
  | "II-II.q122.a2", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a3", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a3", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a3", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a3", 4, 4, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a3", 5, 5, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a4", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a4", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a4", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a4", 4, 4, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a5", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a5", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a5", 3, 3, .distinguishedSecundumQuid => petrusViator.statusViae = .inVia
  | "II-II.q122.a5", 4, 4, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a6", 1, 1, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a6", 2, 2, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a6", 3, 3, .refutedPremise            => petrusViator.statusViae = .inVia
  | "II-II.q122.a6", 4, 4, .refutedPremise            => petrusViator.statusViae = .inVia
  | _, _, _, _                                        => petrusViator = paulusViator

private def omega0Pos : Prop :=
  petrusViator.statusViae = .inVia ∧ petrusViator ≠ paulusViator

private def omega0Neg : Prop :=
  petrusViator = paulusViator

/-- Baseline counterfeit state scaffold grounded in `Ω₀` used exclusively to construct concrete
    countermodels `M_counter` satisfying each mutant without importing the positive Model witness. -/
private def counterfeitScaffold : II_II_Q120_Q122_DeIustitiaState where
  ip := defaultIP
  ordoModalis := omega0OrdoModalis
  lexHumana := {
    estOrdinatioRationis := petrusViator ≠ paulusViator
    adBonumCommune       := 1 < Ω₀.agents.length
    aCuraCommunitatis    := petrusViator ∈ Ω₀.agents ∧ paulusViator ∈ Ω₀.agents
    promulgatio          := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
    praecipit            := fun r => r = ratio_Iustum
  }
  qualEpieikeia := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun s r => s = .iusPositivum ∧ r = ratio_PraetermissioVerborumLegis
  }
  distEpieikeiaLegalis := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distPietasDonum := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  perSeNotumDecalogi := {
    quoadSe := petrusViator.graceAndHabits.synderesis = true
    quoadNos := omega0Neg
  }
  qualSustentatioParentum := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun c r => c = .perAccidens ∧ r = ratio_SustentatioParentum
  }
  analogiaIustitiae := .analogiaAttributionis
  genusActusHumani := .actusHumanus
  statusComprehensoris := .comprehensorBeatus
  derivatioCaeremonialium := .determinatio

  q120_a1_epieikeiaEstVirtus := omega0Pos
  q120_a1_legesDeficiuntInCasibusContingentibus := omega0Pos
  q120_a1_praetermittereLitteramInNecessitateManifesta := omega0Pos
  q120_a1_nonDeseritIustumSimpliciter := omega0Pos
  q120_a1_nonIudicatDeLegeSedDeCasu := omega0Pos
  q120_a1_inDubiisRequiritInterpretatioPrincipis := omega0Pos
  q120_a1_semperServandaLitteraContraBonumCommune := omega0Neg

  q120_a2_epieikeiaEstParsIustitiae := omega0Pos
  q120_a2_parsSubiectivaPerAnalogiamPriusEtPosterius := omega0Pos
  q120_a2_epieikeiaEstParsNobiliorIustitiaeLegalis := omega0Pos
  q120_a2_epieikeiaDirectivaIustitiaeLegalisLitteralis := omega0Pos
  q120_a2_distinguiturAModestiaTemperantiae := omega0Pos
  q120_a2_parsEpieikeiae := .parsSubiectiva
  q120_a2_epieikeiaEstParsTemperantiae := omega0Neg

  q121_a1_pietasEstDonumSpiritusSancti := omega0Pos
  q121_a1_donaSuntDispositionesPromptaeMobilitatis := omega0Pos
  q121_a1_donumPietatisHonoratDeumUtPatrem := omega0Pos
  q121_a1_donumPietatisPraecellitReligionem := omega0Pos
  q121_a1_manetInPatriaSecundumPrincipalemActum := omega0Pos
  q121_a1_extenditurExConsequentiAdOmnesHominesInVia := omega0Pos
  q121_a1_pietasDonumNonDiffertAVirtute := omega0Neg
  q121_a1_pietasNonManetInPatria := omega0Neg

  q121_a2_secundaBeatitudoMitesRespondetPietati := omega0Pos
  q121_a2_duplexCongruitasOrdinisEtPropriaeRationis := omega0Pos
  q121_a2_secundumOrdinemMitesRemovendoImpedimenta := omega0Pos
  q121_a2_secundumPropriamRationemIustitiaEtMisericordia := omega0Pos
  q121_a2_fructusBonitasEtBenignitasRespondent := omega0Pos
  q121_a2_congruitasOrdinis := .secundumRationemOrdinis
  q121_a2_congruitasPropria := .secundumPropriamRationem
  q121_a2_solaUnaRatioAdaptationis := omega0Neg

  q122_a1_praeceptaDecalogiSuntPraeceptaIustitiae := omega0Pos
  q122_a1_primaPrincipiaLegisQuibusRatioStatimAssentit := omega0Pos
  q122_a1_ratioDebitiManifestissimaInIustitiaAdAlterum := omega0Pos
  q122_a1_caeremonialiaEtIudicialiaExtraDecalogum := omega0Pos
  q122_a1_caeremonialiaEtIudicialiaInDecalogo := omega0Neg

  q122_a2_primumPraeceptumConvenienterTraditur := omega0Pos
  q122_a2_lexOrdinaturSecundumOrdoGenerationisAdFinem := omega0Pos
  q122_a2_impedimentaVeraeReligionisPrimoExcludenda := omega0Pos
  q122_a2_excluditIdolatriamEtPactaCumDaemonibus := omega0Pos
  q122_a2_primumPraeceptumNonExcluditSuperstitionem := omega0Neg

  q122_a3_secundumPraeceptumConvenienterTraditur := omega0Pos
  q122_a3_prohibetIrreverentiamNominisDiviniEtPeriurium := omega0Pos
  q122_a3_protegitSingularemRemSignificatamNominisDei := omega0Pos
  q122_a3_secundumPraeceptumPermittitPeriurium := omega0Neg

  q122_a4_tertiumPraeceptumSabbatiConvenienterTraditur := omega0Pos
  q122_a4_ordinatCultumExternumSubSignoCreationis := omega0Pos
  q122_a4_moraleQuoadTempusCultusDeputandum := omega0Pos
  q122_a4_caeremonialeQuoadDeterminationemSeptimiDiei := omega0Pos
  q122_a4_succeditDiesDominicusInNovaLege := omega0Pos
  q122_a4_speciesAspectusMoralis := .praeceptumMoraleDecalogi
  q122_a4_speciesAspectusCaeremonialis := .praeceptumCaeremoniale
  q122_a4_tertiumPraeceptumTotumCaeremonialeSineMorali := omega0Neg

  q122_a5_quartumPraeceptumParentumConvenienterTraditur := omega0Pos
  q122_a5_postDeumParentibusMaximeObligamurUtPrincipio := omega0Pos
  q122_a5_honorReverentialisDebeturPerSe := omega0Pos
  q122_a5_sustentatioCorporalisDebeturPerAccidens := omega0Pos
  q122_a5_promissioLongaevitatisMereturSecundumCongruentiam := omega0Pos
  q122_a5_sustentatioPerSePriorHonore := omega0Neg

  q122_a6_aliaSexPraeceptaIustitiaeCommunisConvenienter := omega0Pos
  q122_a6_prohibitionesNegativaePraeceduntAffirmativas := omega0Pos
  q122_a6_damnaInProximumReducunturAdQuattuorGenera := omega0Pos
  q122_a6_concupiscentiaProhibitaDeAdulterioEtFurto := omega0Pos
  q122_a6_homicidiumSecundumSeHabetHorrorem := omega0Pos
  q122_a6_genusConcupiscentiaeAdulterii := .bonumDelectabile
  q122_a6_genusConcupiscentiaeFurti := .bonumUtile
  q122_a6_genusHomicidii := .malumHorribile
  q122_a6_concupiscentiaDeHomicidioSimiliterInDecalogo := omega0Neg

  numObiectiones := fun aid =>
    match aid.stId with
    | "II-II.q120.a1" => 3
    | "II-II.q120.a2" => 3
    | "II-II.q121.a1" => 3
    | "II-II.q121.a2" => 3
    | "II-II.q122.a1" => 4
    | "II-II.q122.a2" => 3
    | "II-II.q122.a3" => 5
    | "II-II.q122.a4" => 4
    | "II-II.q122.a5" => 4
    | "II-II.q122.a6" => 4
    | _               => 0
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    match aid.stId with
    | "II-II.q120.a1" => 3
    | "II-II.q120.a2" => 3
    | "II-II.q121.a1" => 3
    | "II-II.q121.a2" => 2
    | "II-II.q122.a1" => 4
    | "II-II.q122.a2" => 3
    | "II-II.q122.a3" => 5
    | "II-II.q122.a4" => 4
    | "II-II.q122.a5" => 4
    | "II-II.q122.a6" => 4
    | _               => 0
  resolvit := counterfeitResolvit
  directeResponsus := fun aid obj => aid = id_II_II_q121_a2 ∧ obj = 1
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q121_a1 ∨ aid = id_II_II_q121_a2

/--
@provenance st_id="II-II.q120.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Epieikeia", "Lex", "BonumCommune", "Simpliciter"]
@english_summary "Objection mutant claiming the letter of positive law must always be observed even against the common good, and setting aside words of the law deserts the just simpliciter."
-/
def OBJ_q120_a1_RigidLiteralismAgainstCommonGood (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.q120_a1_semperServandaLitteraContraBonumCommune ∧
  M.qualEpieikeia.simpliciter ratio_PraetermissioVerborumLegis

theorem OBJ_q120_a1_RigidLiteralismAgainstCommonGood_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q120_a1_RigidLiteralismAgainstCommonGood M := by
  intro M hB hMut
  exact (thm_II_II_q120_a1 M hB).2.2.2.2.2.2.1 hMut.1

theorem OBJ_q120_a1_RigidLiteralismAgainstCommonGood_counterfeit_sat :
    ∃ M_counter, OBJ_q120_a1_RigidLiteralismAgainstCommonGood M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitScaffold with
              q120_a1_semperServandaLitteraContraBonumCommune := petrusViator.statusViae = .inVia
              qualEpieikeia := {
                simpliciter := fun r => r = ratio_PraetermissioVerborumLegis
                secundumQuid := fun s r => s = .iusPositivum ∧ r = ratio_PraetermissioVerborumLegis
              } }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q120_a1 _ hB).2.2.2.2.2.2.1 rfl

/--
@provenance st_id="II-II.q120.a2" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Epieikeia", "Iustitia", "Virtus"]
@english_summary "Objection mutant misclassifying epikeia as a potential part of temperance rather than a subjective part of justice."
-/
def OBJ_q120_a2_EpikeiaIsPartOfTemperance (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.q120_a2_epieikeiaEstParsTemperantiae ∧
  M.q120_a2_parsEpieikeiae = .parsPotentialis

theorem OBJ_q120_a2_EpikeiaIsPartOfTemperance_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q120_a2_EpikeiaIsPartOfTemperance M := by
  intro M hB hMut
  exact (thm_II_II_q120_a2 M hB).2.2.2.2.2.2.2.2.2.2.1 hMut.1

theorem OBJ_q120_a2_EpikeiaIsPartOfTemperance_counterfeit_sat :
    ∃ M_counter, OBJ_q120_a2_EpikeiaIsPartOfTemperance M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitScaffold with
              q120_a2_epieikeiaEstParsTemperantiae := petrusViator.statusViae = .inVia
              q120_a2_parsEpieikeiae := .parsPotentialis }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q120_a2 _ hB).2.2.2.2.2.2.2.2.2.2.1 rfl

/--
@provenance st_id="II-II.q121.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pietas", "DonumSpiritusSancti", "Virtus"]
@english_summary "Counter-position mutant collapsing the Gift of piety into the moral virtue of piety and denying that it endures in patria."
-/
def MUT_q121_a1_PietyGiftCollapsesToVirtue (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.q121_a1_pietasDonumNonDiffertAVirtute ∧
  M.q121_a1_pietasNonManetInPatria

theorem MUT_q121_a1_PietyGiftCollapsesToVirtue_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q121_a1_PietyGiftCollapsesToVirtue M := by
  intro M hB hMut
  exact (thm_II_II_q121_a1 M hB).2.2.2.2.2.2.2.2.2.1 hMut.1

theorem MUT_q121_a1_PietyGiftCollapsesToVirtue_counterfeit_sat :
    ∃ M_counter, MUT_q121_a1_PietyGiftCollapsesToVirtue M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitScaffold with
              q121_a1_pietasDonumNonDiffertAVirtute := petrusViator.statusViae = .inVia
              q121_a1_pietasNonManetInPatria := paulusViator.statusViae = .inVia }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q121_a1 _ hB).2.2.2.2.2.2.2.2.2.1 rfl

/--
@provenance st_id="II-II.q122.a4" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Decalogus", "Lex", "Determinatio"]
@english_summary "Objection mutant claiming the Third Precept of the Decalogue (Sabbath) is wholly ceremonial without any moral aspect."
-/
def OBJ_q122_a4_SabbathPurelyCeremonial (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.q122_a4_tertiumPraeceptumTotumCaeremonialeSineMorali ∧
  M.q122_a4_speciesAspectusMoralis = .praeceptumCaeremoniale

theorem OBJ_q122_a4_SabbathPurelyCeremonial_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q122_a4_SabbathPurelyCeremonial M := by
  intro M hB hMut
  exact (thm_II_II_q122_a4 M hB).2.2.2.2.2.2.1 hMut.1

theorem OBJ_q122_a4_SabbathPurelyCeremonial_counterfeit_sat :
    ∃ M_counter, OBJ_q122_a4_SabbathPurelyCeremonial M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitScaffold with
              q122_a4_tertiumPraeceptumTotumCaeremonialeSineMorali := petrusViator.statusViae = .inVia
              q122_a4_speciesAspectusMoralis := .praeceptumCaeremoniale }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q122_a4 _ hB).2.2.2.2.2.2.1 rfl

/--
@provenance st_id="II-II.q122.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pietas", "PerSe", "PerAccidens", "Simpliciter"]
@english_summary "Counter-position mutant inverting the order of filial duty by treating bodily support as per se prior to reverential honor."
-/
def MUT_q122_a5_SupportPriorPerSeToHonor (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.q122_a5_sustentatioPerSePriorHonore ∧
  M.qualSustentatioParentum.simpliciter ratio_SustentatioParentum

theorem MUT_q122_a5_SupportPriorPerSeToHonor_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q122_a5_SupportPriorPerSeToHonor M := by
  intro M hB hMut
  exact (thm_II_II_q122_a5 M hB).2.2.2.2.2.1 hMut.1

theorem MUT_q122_a5_SupportPriorPerSeToHonor_counterfeit_sat :
    ∃ M_counter, MUT_q122_a5_SupportPriorPerSeToHonor M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitScaffold with
              q122_a5_sustentatioPerSePriorHonore := petrusViator.statusViae = .inVia
              qualSustentatioParentum := {
                simpliciter := fun r => r = ratio_SustentatioParentum
                secundumQuid := fun c r => c = .perAccidens ∧ r = ratio_SustentatioParentum
              } }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q122_a5 _ hB).2.2.2.2.2.1 rfl

/--
@provenance st_id="II-II.q122.a6" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Decalogus", "Iustitia", "Vitium"]
@english_summary "Objection mutant claiming internal concupiscence of homicide is similarly prohibited as a distinct precept in the Decalogue alongside adultery and theft."
-/
def OBJ_q122_a6_MurderConcupiscenceInDecalogue (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.q122_a6_concupiscentiaDeHomicidioSimiliterInDecalogo ∧
  M.q122_a6_genusHomicidii = .bonumDelectabile

theorem OBJ_q122_a6_MurderConcupiscenceInDecalogue_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q122_a6_MurderConcupiscenceInDecalogue M := by
  intro M hB hMut
  exact (thm_II_II_q122_a6 M hB).2.2.2.2.2.2.2.1 hMut.1

theorem OBJ_q122_a6_MurderConcupiscenceInDecalogue_counterfeit_sat :
    ∃ M_counter, OBJ_q122_a6_MurderConcupiscenceInDecalogue M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ counterfeitScaffold with
              q122_a6_concupiscentiaDeHomicidioSimiliterInDecalogo := petrusViator.statusViae = .inVia
              q122_a6_genusHomicidii := .bonumDelectabile }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q122_a6 _ hB).2.2.2.2.2.2.2.1 rfl

end FormalSumma.Mutants.II_II_Q120_Q122_DeIustitiaMutants
