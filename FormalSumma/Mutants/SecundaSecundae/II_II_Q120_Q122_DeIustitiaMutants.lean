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

/-- Baseline counterfeit state scaffold used exclusively to construct concrete countermodels `M_counter`
    satisfying each mutant without importing the positive Model witness. -/
private def counterfeitScaffold : II_II_Q120_Q122_DeIustitiaState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun _ => False
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h
    supp_impl_poss := fun _ h => False.elim h
    conv_impl_poss := fun _ h => h
  }
  lexHumana := {
    estOrdinatioRationis := True
    adBonumCommune       := True
    aCuraCommunitatis    := True
    promulgatio          := True
    praecipit            := fun _ => True
  }
  qualEpieikeia := {
    simpliciter := fun _ => False
    secundumQuid := fun _ _ => True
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
    quoadSe := True
    quoadNos := False
  }
  qualSustentatioParentum := {
    simpliciter := fun _ => False
    secundumQuid := fun _ _ => True
  }
  analogiaIustitiae := .analogiaAttributionis
  genusActusHumani := .actusHumanus
  statusComprehensoris := .comprehensorBeatus
  derivatioCaeremonialium := .determinatio

  q120_a1_epieikeiaEstVirtus := True
  q120_a1_legesDeficiuntInCasibusContingentibus := True
  q120_a1_praetermittereLitteramInNecessitateManifesta := True
  q120_a1_nonDeseritIustumSimpliciter := True
  q120_a1_nonIudicatDeLegeSedDeCasu := True
  q120_a1_inDubiisRequiritInterpretatioPrincipis := True
  q120_a1_semperServandaLitteraContraBonumCommune := False

  q120_a2_epieikeiaEstParsIustitiae := True
  q120_a2_parsSubiectivaPerAnalogiamPriusEtPosterius := True
  q120_a2_epieikeiaEstParsNobiliorIustitiaeLegalis := True
  q120_a2_epieikeiaDirectivaIustitiaeLegalisLitteralis := True
  q120_a2_distinguiturAModestiaTemperantiae := True
  q120_a2_parsEpieikeiae := .parsSubiectiva
  q120_a2_epieikeiaEstParsTemperantiae := False

  q121_a1_pietasEstDonumSpiritusSancti := True
  q121_a1_donaSuntDispositionesPromptaeMobilitatis := True
  q121_a1_donumPietatisHonoratDeumUtPatrem := True
  q121_a1_donumPietatisPraecellitReligionem := True
  q121_a1_manetInPatriaSecundumPrincipalemActum := True
  q121_a1_extenditurExConsequentiAdOmnesHominesInVia := True
  q121_a1_pietasDonumNonDiffertAVirtute := False
  q121_a1_pietasNonManetInPatria := False

  q121_a2_secundaBeatitudoMitesRespondetPietati := True
  q121_a2_duplexCongruitasOrdinisEtPropriaeRationis := True
  q121_a2_secundumOrdinemMitesRemovendoImpedimenta := True
  q121_a2_secundumPropriamRationemIustitiaEtMisericordia := True
  q121_a2_fructusBonitasEtBenignitasRespondent := True
  q121_a2_congruitasOrdinis := .secundumRationemOrdinis
  q121_a2_congruitasPropria := .secundumPropriamRationem
  q121_a2_solaUnaRatioAdaptationis := False

  q122_a1_praeceptaDecalogiSuntPraeceptaIustitiae := True
  q122_a1_primaPrincipiaLegisQuibusRatioStatimAssentit := True
  q122_a1_ratioDebitiManifestissimaInIustitiaAdAlterum := True
  q122_a1_caeremonialiaEtIudicialiaExtraDecalogum := True
  q122_a1_caeremonialiaEtIudicialiaInDecalogo := False

  q122_a2_primumPraeceptumConvenienterTraditur := True
  q122_a2_lexOrdinaturSecundumOrdoGenerationisAdFinem := True
  q122_a2_impedimentaVeraeReligionisPrimoExcludenda := True
  q122_a2_excluditIdolatriamEtPactaCumDaemonibus := True
  q122_a2_primumPraeceptumNonExcluditSuperstitionem := False

  q122_a3_secundumPraeceptumConvenienterTraditur := True
  q122_a3_prohibetIrreverentiamNominisDiviniEtPeriurium := True
  q122_a3_protegitSingularemRemSignificatamNominisDei := True
  q122_a3_secundumPraeceptumPermittitPeriurium := False

  q122_a4_tertiumPraeceptumSabbatiConvenienterTraditur := True
  q122_a4_ordinatCultumExternumSubSignoCreationis := True
  q122_a4_moraleQuoadTempusCultusDeputandum := True
  q122_a4_caeremonialeQuoadDeterminationemSeptimiDiei := True
  q122_a4_succeditDiesDominicusInNovaLege := True
  q122_a4_speciesAspectusMoralis := .praeceptumMoraleDecalogi
  q122_a4_speciesAspectusCaeremonialis := .praeceptumCaeremoniale
  q122_a4_tertiumPraeceptumTotumCaeremonialeSineMorali := False

  q122_a5_quartumPraeceptumParentumConvenienterTraditur := True
  q122_a5_postDeumParentibusMaximeObligamurUtPrincipio := True
  q122_a5_honorReverentialisDebeturPerSe := True
  q122_a5_sustentatioCorporalisDebeturPerAccidens := True
  q122_a5_promissioLongaevitatisMereturSecundumCongruentiam := True
  q122_a5_sustentatioPerSePriorHonore := False

  q122_a6_aliaSexPraeceptaIustitiaeCommunisConvenienter := True
  q122_a6_prohibitionesNegativaePraeceduntAffirmativas := True
  q122_a6_damnaInProximumReducunturAdQuattuorGenera := True
  q122_a6_concupiscentiaProhibitaDeAdulterioEtFurto := True
  q122_a6_homicidiumSecundumSeHabetHorrorem := True
  q122_a6_genusConcupiscentiaeAdulterii := .bonumDelectabile
  q122_a6_genusConcupiscentiaeFurti := .bonumUtile
  q122_a6_genusHomicidii := .malumHorribile
  q122_a6_concupiscentiaDeHomicidioSimiliterInDecalogo := False

  numObiectiones := fun _ => 0
  numSedContra := fun _ => 0
  numResponsiones := fun _ => 0
  resolvit := fun _ _ _ _ => False
  directeResponsus := fun _ _ => False
  estArticulusNonBijectivus := fun _ => False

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
              q120_a1_semperServandaLitteraContraBonumCommune := True
              qualEpieikeia := {
                simpliciter := fun _ => True
                secundumQuid := fun _ _ => True
              } }, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_II_II_q120_a1 _ hB).2.2.2.2.2.2.1 trivial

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
              q120_a2_epieikeiaEstParsTemperantiae := True
              q120_a2_parsEpieikeiae := .parsPotentialis }, ⟨trivial, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q120_a2 _ hB).2.2.2.2.2.2.2.2.2.2.1 trivial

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
              q121_a1_pietasDonumNonDiffertAVirtute := True
              q121_a1_pietasNonManetInPatria := True }, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_II_II_q121_a1 _ hB).2.2.2.2.2.2.2.2.2.1 trivial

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
              q122_a4_tertiumPraeceptumTotumCaeremonialeSineMorali := True
              q122_a4_speciesAspectusMoralis := .praeceptumCaeremoniale }, ⟨trivial, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q122_a4 _ hB).2.2.2.2.2.2.1 trivial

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
              q122_a5_sustentatioPerSePriorHonore := True
              qualSustentatioParentum := {
                simpliciter := fun _ => True
                secundumQuid := fun _ _ => True
              } }, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_II_II_q122_a5 _ hB).2.2.2.2.2.1 trivial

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
              q122_a6_concupiscentiaDeHomicidioSimiliterInDecalogo := True
              q122_a6_genusHomicidii := .bonumDelectabile }, ⟨trivial, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q122_a6 _ hB).2.2.2.2.2.2.2.1 trivial

end FormalSumma.Mutants.II_II_Q120_Q122_DeIustitiaMutants
