import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q120_Q122_DeIustitia

/-!
@provenance st_id="II-II.q120.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Epieikeia", "Aequitas", "Iustitia", "Ius", "Lex", "Determinatio", "BonumCommune", "Pietas", "DonumSpiritusSancti", "Beatitudo", "Decalogus", "PerSeNotum", "AnalogiaEntis", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "Possibile", "Conveniens", "UltimusFinis", "Esse", "Ratio", "Virtus", "Vitium"]
@english_summary "Adjudicated Lean 4 formalization for ST II-II qq. 120-122 (De epikeia, de dono pietatis, et de praeceptis iustitiae / Decalogo, 10 articles), integrating explicit ImplicitPremises (IP-1201..IP-1205) with PhysicalCosmology invariance and explicitly representing the 2 non-bijective Disputatio articles (II-II.q121.a1, II-II.q121.a2)."
-/
namespace FormalSumma.Adjudicated.II_II_Q120_Q122_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q120_Q122_DeIustitia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to one or more objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Tripartite division of the parts of a moral virtue (`ST II-II, q. 48`; `q. 120, a. 2`). -/
inductive ParsVirtutis where
  | parsSubiectiva
  | parsIntegralis
  | parsPotentialis
  deriving DecidableEq, Repr

/-- Twofold congruity in adapting Beatitudes and Fruits to the Gifts (`ST II-II, q. 121, a. 2`). -/
inductive ModusCongruitatis where
  | secundumRationemOrdinis
  | secundumPropriamRationem
  deriving DecidableEq, Repr

/-- Moral vs. ceremonial/judicial classification of precepts (`ST II-II, q. 122, aa. 1, 4`). -/
inductive SpeciesPraeceptiLegis where
  | praeceptumMoraleDecalogi
  | praeceptumCaeremoniale
  | praeceptumIudiciale
  deriving DecidableEq, Repr

/-- Formal ratio of prohibited concupiscence vs. horror (`ST II-II, q. 122, a. 6`). -/
inductive GenusBoniConcupiscibilis where
  | bonumDelectabile
  | bonumUtile
  | malumHorribile
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q120_a1 : ArticulusId := ⟨"II-II.q120.a1"⟩
def id_II_II_q120_a2 : ArticulusId := ⟨"II-II.q120.a2"⟩
def id_II_II_q121_a1 : ArticulusId := ⟨"II-II.q121.a1"⟩
def id_II_II_q121_a2 : ArticulusId := ⟨"II-II.q121.a2"⟩
def id_II_II_q122_a1 : ArticulusId := ⟨"II-II.q122.a1"⟩
def id_II_II_q122_a2 : ArticulusId := ⟨"II-II.q122.a2"⟩
def id_II_II_q122_a3 : ArticulusId := ⟨"II-II.q122.a3"⟩
def id_II_II_q122_a4 : ArticulusId := ⟨"II-II.q122.a4"⟩
def id_II_II_q122_a5 : ArticulusId := ⟨"II-II.q122.a5"⟩
def id_II_II_q122_a6 : ArticulusId := ⟨"II-II.q122.a6"⟩

def ratio_PraetermissioVerborumLegis : Ratio := ⟨"praetermissioVerborumLegisInCasuManifesto"⟩
def ratio_Iustum                     : Ratio := ⟨"iustum"⟩
def ratio_Epieikeia                  : Ratio := ⟨"epieikeia"⟩
def ratio_IustitiaLegalisLitteralis  : Ratio := ⟨"iustitiaLegalisLitteralis"⟩
def ratio_Pietas                     : Ratio := ⟨"pietas"⟩
def ratio_PietasVirtus               : Ratio := ⟨"pietasVirtusAdPatremCarnalem"⟩
def ratio_PietasDonum                : Ratio := ⟨"pietasDonumAdDeumPatrem"⟩
def ratio_SustentatioParentum        : Ratio := ⟨"sustentatioParentum"⟩
def ratio_CultusSabbatum             : Ratio := ⟨"observantiaSabbati"⟩

/-! ### Canonical Domain State (`II_II_Q120_Q122_DeIustitiaState`) -/

/--
@provenance st_id="II-II.q120.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Epieikeia", "Iustitia", "Lex", "BonumCommune", "Pietas", "DonumSpiritusSancti", "Beatitudo", "Decalogus", "PerSeNotum", "AnalogiaEntis", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "UltimusFinis"]
@english_summary "Open, clean record state for ST II-II qq. 120-122 unifying explicit ImplicitPremises (IP-1201..IP-1205), Kernel contracts, atomic doctrinal Prop fields for all 10 articles (instantiable over Omega_0 and individually flippable for counterfeit-satisfiable mutants), and the many-to-many Disputatio resolution graph."
-/
structure II_II_Q120_Q122_DeIustitiaState where
  -- Explicit unstated bridge premises (IP-1201..IP-1205; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q120_Q122_DeIustitia.ImplicitPremisesII_II_Q120_Q122_DeIustitia

  -- Kernel structural interfaces
  ordoModalis                : OrdoModalis
  lexHumana                  : Lex Ratio
  qualEpieikeia              : QualifiedPred Ratio SpeciesIuris
  distEpieikeiaLegalis       : DistinctioReEtRatione Ratio
  distPietasDonum            : DistinctioReEtRatione Ratio
  perSeNotumDecalogi         : PerSeNotumStatus
  qualSustentatioParentum    : QualifiedPred Ratio CausalitasModus
  analogiaIustitiae          : AnalogiaEntis
  genusActusHumani           : GenusActus
  statusComprehensoris       : StatusViae
  derivatioCaeremonialium    : DerivatioLegis

  -- Quaestio 120: De epikeia (2 articles)
  q120_a1_epieikeiaEstVirtus                             : Prop
  q120_a1_legesDeficiuntInCasibusContingentibus          : Prop
  q120_a1_praetermittereLitteramInNecessitateManifesta   : Prop
  q120_a1_nonDeseritIustumSimpliciter                    : Prop
  q120_a1_nonIudicatDeLegeSedDeCasu                      : Prop
  q120_a1_inDubiisRequiritInterpretatioPrincipis         : Prop
  q120_a1_semperServandaLitteraContraBonumCommune        : Prop

  q120_a2_epieikeiaEstParsIustitiae                      : Prop
  q120_a2_parsSubiectivaPerAnalogiamPriusEtPosterius     : Prop
  q120_a2_epieikeiaEstParsNobiliorIustitiaeLegalis       : Prop
  q120_a2_epieikeiaDirectivaIustitiaeLegalisLitteralis   : Prop
  q120_a2_distinguiturAModestiaTemperantiae              : Prop
  q120_a2_parsEpieikeiae                                 : ParsVirtutis
  q120_a2_epieikeiaEstParsTemperantiae                   : Prop

  -- Quaestio 121: De dono pietatis (2 articles)
  q121_a1_pietasEstDonumSpiritusSancti                   : Prop
  q121_a1_donaSuntDispositionesPromptaeMobilitatis       : Prop
  q121_a1_donumPietatisHonoratDeumUtPatrem               : Prop
  q121_a1_donumPietatisPraecellitReligionem              : Prop
  q121_a1_manetInPatriaSecundumPrincipalemActum          : Prop
  q121_a1_extenditurExConsequentiAdOmnesHominesInVia     : Prop
  q121_a1_pietasDonumNonDiffertAVirtute                  : Prop
  q121_a1_pietasNonManetInPatria                         : Prop

  q121_a2_secundaBeatitudoMitesRespondetPietati          : Prop
  q121_a2_duplexCongruitasOrdinisEtPropriaeRationis      : Prop
  q121_a2_secundumOrdinemMitesRemovendoImpedimenta       : Prop
  q121_a2_secundumPropriamRationemIustitiaEtMisericordia : Prop
  q121_a2_fructusBonitasEtBenignitasRespondent           : Prop
  q121_a2_congruitasOrdinis                              : ModusCongruitatis
  q121_a2_congruitasPropria                              : ModusCongruitatis
  q121_a2_solaUnaRatioAdaptationis                       : Prop

  -- Quaestio 122: De praeceptis iustitiae / Decalogo (6 articles)
  q122_a1_praeceptaDecalogiSuntPraeceptaIustitiae        : Prop
  q122_a1_primaPrincipiaLegisQuibusRatioStatimAssentit   : Prop
  q122_a1_ratioDebitiManifestissimaInIustitiaAdAlterum   : Prop
  q122_a1_caeremonialiaEtIudicialiaExtraDecalogum        : Prop
  q122_a1_caeremonialiaEtIudicialiaInDecalogo            : Prop

  q122_a2_primumPraeceptumConvenienterTraditur           : Prop
  q122_a2_lexOrdinaturSecundumOrdoGenerationisAdFinem    : Prop
  q122_a2_impedimentaVeraeReligionisPrimoExcludenda      : Prop
  q122_a2_excluditIdolatriamEtPactaCumDaemonibus         : Prop
  q122_a2_primumPraeceptumNonExcluditSuperstitionem      : Prop

  q122_a3_secundumPraeceptumConvenienterTraditur         : Prop
  q122_a3_prohibetIrreverentiamNominisDiviniEtPeriurium : Prop
  q122_a3_protegitSingularemRemSignificatamNominisDei    : Prop
  q122_a3_secundumPraeceptumPermittitPeriurium           : Prop

  q122_a4_tertiumPraeceptumSabbatiConvenienterTraditur   : Prop
  q122_a4_ordinatCultumExternumSubSignoCreationis        : Prop
  q122_a4_moraleQuoadTempusCultusDeputandum              : Prop
  q122_a4_caeremonialeQuoadDeterminationemSeptimiDiei    : Prop
  q122_a4_succeditDiesDominicusInNovaLege                : Prop
  q122_a4_speciesAspectusMoralis                         : SpeciesPraeceptiLegis
  q122_a4_speciesAspectusCaeremonialis                   : SpeciesPraeceptiLegis
  q122_a4_tertiumPraeceptumTotumCaeremonialeSineMorali   : Prop

  q122_a5_quartumPraeceptumParentumConvenienterTraditur  : Prop
  q122_a5_postDeumParentibusMaximeObligamurUtPrincipio   : Prop
  q122_a5_honorReverentialisDebeturPerSe                 : Prop
  q122_a5_sustentatioCorporalisDebeturPerAccidens        : Prop
  q122_a5_promissioLongaevitatisMereturSecundumCongruentiam : Prop
  q122_a5_sustentatioPerSePriorHonore                    : Prop

  q122_a6_aliaSexPraeceptaIustitiaeCommunisConvenienter  : Prop
  q122_a6_prohibitionesNegativaePraeceduntAffirmativas   : Prop
  q122_a6_damnaInProximumReducunturAdQuattuorGenera      : Prop
  q122_a6_concupiscentiaProhibitaDeAdulterioEtFurto      : Prop
  q122_a6_homicidiumSecundumSeHabetHorrorem              : Prop
  q122_a6_genusConcupiscentiaeAdulterii                  : GenusBoniConcupiscibilis
  q122_a6_genusConcupiscentiaeFurti                      : GenusBoniConcupiscibilis
  q122_a6_genusHomicidii                                 : GenusBoniConcupiscibilis
  q122_a6_concupiscentiaDeHomicidioSimiliterInDecalogo   : Prop

  -- Many-to-many Disputatio resolution topology (2 non-bijective articles: q121.a1, q121.a2)
  numObiectiones              : ArticulusId → Nat
  numSedContra                : ArticulusId → Nat
  numResponsiones             : ArticulusId → Nat
  resolvit                    : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus            : ArticulusId → Nat → Prop
  estArticulusNonBijectivus   : ArticulusId → Prop

/-! ### Per-Article Disputatio Soundness Predicates (8 Bijective, 2 Non-Bijective) -/

/-- Disputatio predicate for `II-II.q120.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q120_a1 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q120_a1 ∧
  M.numObiectiones id_II_II_q120_a1 = 3 ∧
  M.numSedContra id_II_II_q120_a1 = 1 ∧
  M.numResponsiones id_II_II_q120_a1 = 3 ∧
  M.resolvit id_II_II_q120_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q120_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q120_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q120.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q120_a2 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q120_a2 ∧
  M.numObiectiones id_II_II_q120_a2 = 3 ∧
  M.numSedContra id_II_II_q120_a2 = 1 ∧
  M.numResponsiones id_II_II_q120_a2 = 3 ∧
  M.resolvit id_II_II_q120_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q120_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q120_a2 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q121.a1` (3 OBJ, 1 SC, 3 RES; `RES_3` resolves `OBJ_1`, `OBJ_2`, `OBJ_3`). -/
def disputatio_q121_a1 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q121_a1 ∧
  M.numObiectiones id_II_II_q121_a1 = 3 ∧
  M.numSedContra id_II_II_q121_a1 = 1 ∧
  M.numResponsiones id_II_II_q121_a1 = 3 ∧
  M.resolvit id_II_II_q121_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q121_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q121_a1 3 1 .refutedPremise ∧
  M.resolvit id_II_II_q121_a1 3 2 .refutedPremise ∧
  M.resolvit id_II_II_q121_a1 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q121.a2` (3 OBJ, 1 SC, 2 RES; `RES_1→OBJ_2`, `RES_2→OBJ_3`, `DirectResp:OBJ_1`). -/
def disputatio_q121_a2 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q121_a2 ∧
  M.numObiectiones id_II_II_q121_a2 = 3 ∧
  M.numSedContra id_II_II_q121_a2 = 1 ∧
  M.numResponsiones id_II_II_q121_a2 = 2 ∧
  M.directeResponsus id_II_II_q121_a2 1 ∧
  M.resolvit id_II_II_q121_a2 1 2 .refutedPremise ∧
  M.resolvit id_II_II_q121_a2 2 3 .refutedPremise

/-- Disputatio predicate for `II-II.q122.a1` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q122_a1 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q122_a1 ∧
  M.numObiectiones id_II_II_q122_a1 = 4 ∧
  M.numSedContra id_II_II_q122_a1 = 1 ∧
  M.numResponsiones id_II_II_q122_a1 = 4 ∧
  M.resolvit id_II_II_q122_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q122_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q122_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q122_a1 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q122.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q122_a2 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q122_a2 ∧
  M.numObiectiones id_II_II_q122_a2 = 3 ∧
  M.numSedContra id_II_II_q122_a2 = 1 ∧
  M.numResponsiones id_II_II_q122_a2 = 3 ∧
  M.resolvit id_II_II_q122_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q122_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q122_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q122.a3` (5 OBJ, 1 SC, 5 RES; bijective). -/
def disputatio_q122_a3 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q122_a3 ∧
  M.numObiectiones id_II_II_q122_a3 = 5 ∧
  M.numSedContra id_II_II_q122_a3 = 1 ∧
  M.numResponsiones id_II_II_q122_a3 = 5 ∧
  M.resolvit id_II_II_q122_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q122_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q122_a3 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q122_a3 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q122_a3 5 5 .refutedPremise

/-- Disputatio predicate for `II-II.q122.a4` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q122_a4 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q122_a4 ∧
  M.numObiectiones id_II_II_q122_a4 = 4 ∧
  M.numSedContra id_II_II_q122_a4 = 1 ∧
  M.numResponsiones id_II_II_q122_a4 = 4 ∧
  M.resolvit id_II_II_q122_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q122_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q122_a4 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q122_a4 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q122.a5` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q122_a5 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q122_a5 ∧
  M.numObiectiones id_II_II_q122_a5 = 4 ∧
  M.numSedContra id_II_II_q122_a5 = 1 ∧
  M.numResponsiones id_II_II_q122_a5 = 4 ∧
  M.resolvit id_II_II_q122_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q122_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q122_a5 3 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q122_a5 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q122.a6` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q122_a6 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q122_a6 ∧
  M.numObiectiones id_II_II_q122_a6 = 4 ∧
  M.numSedContra id_II_II_q122_a6 = 1 ∧
  M.numResponsiones id_II_II_q122_a6 = 4 ∧
  M.resolvit id_II_II_q122_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q122_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q122_a6 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q122_a6 4 4 .refutedPremise

/-! ### Restrictive Article Clauses & Master `RespondeoBody` -/

/-- Explicit bundle of all five unstated bridge premises (`IP-1201..IP-1205`). -/
def implicitPremisesBundle (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.ip.ip_1201_indeterminatio_contingentium_et_epikeia ∧
  M.ip.ip_1202_partes_virtutis_et_analogia_iustitiae ∧
  M.ip.ip_1203_instinctus_filialis_pietatis_et_adaptatio_beatitudinum ∧
  M.ip.ip_1204_evidentia_debiti_ordo_generationis_et_prima_tabula ∧
  M.ip.ip_1205_principium_esse_debitum_commune_et_concupiscentia

/-- `II-II.q120.a1` clause: *epikeia* is a moral virtue setting aside *verba legis* in manifest necessity without deserting *iustum simpliciter*. -/
def clause_q120_a1 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.genusActusHumani = .actusHumanus ∧
  estLexVera M.lexHumana ∧
  M.q120_a1_epieikeiaEstVirtus ∧
  M.q120_a1_legesDeficiuntInCasibusContingentibus ∧
  M.q120_a1_praetermittereLitteramInNecessitateManifesta ∧
  M.q120_a1_nonDeseritIustumSimpliciter ∧
  M.q120_a1_nonIudicatDeLegeSedDeCasu ∧
  M.q120_a1_inDubiisRequiritInterpretatioPrincipis ∧
  ¬ M.q120_a1_semperServandaLitteraContraBonumCommune ∧
  ¬ M.qualEpieikeia.simpliciter ratio_PraetermissioVerborumLegis ∧
  M.qualEpieikeia.secundumQuid .iusPositivum ratio_PraetermissioVerborumLegis ∧
  M.ordoModalis.conveniens M.q120_a1_epieikeiaEstVirtus ∧
  ¬ M.ordoModalis.necessariumAbsolute M.q120_a1_epieikeiaEstVirtus ∧
  disputatio_q120_a1 M

/-- `II-II.q120.a2` clause: *epikeia* is a subjective part of justice *per analogiam prius et posterius*, distinct from temperance's *modestia*. -/
def clause_q120_a2 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.q120_a2_epieikeiaEstParsIustitiae ∧
  M.q120_a2_parsSubiectivaPerAnalogiamPriusEtPosterius ∧
  M.q120_a2_epieikeiaEstParsNobiliorIustitiaeLegalis ∧
  M.q120_a2_epieikeiaDirectivaIustitiaeLegalisLitteralis ∧
  M.q120_a2_distinguiturAModestiaTemperantiae ∧
  M.q120_a2_parsEpieikeiae = .parsSubiectiva ∧
  M.analogiaIustitiae = .analogiaAttributionis ∧
  M.distEpieikeiaLegalis.idemRe ratio_Iustum ratio_Iustum ∧
  M.distEpieikeiaLegalis.differensRatione ratio_Epieikeia ratio_IustitiaLegalisLitteralis ∧
  ¬ M.q120_a2_epieikeiaEstParsTemperantiae ∧
  disputatio_q120_a2 M

/-- `II-II.q121.a1` clause: piety is a Gift of the Holy Spirit honoring God as Father by adoptive filiation, enduring in *patria*. -/
def clause_q121_a1 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.q121_a1_pietasEstDonumSpiritusSancti ∧
  M.q121_a1_donaSuntDispositionesPromptaeMobilitatis ∧
  M.q121_a1_donumPietatisHonoratDeumUtPatrem ∧
  M.q121_a1_donumPietatisPraecellitReligionem ∧
  M.q121_a1_manetInPatriaSecundumPrincipalemActum ∧
  M.q121_a1_extenditurExConsequentiAdOmnesHominesInVia ∧
  M.statusComprehensoris = .comprehensorBeatus ∧
  M.distPietasDonum.idemRe ratio_Pietas ratio_Pietas ∧
  M.distPietasDonum.differensRatione ratio_PietasVirtus ratio_PietasDonum ∧
  ¬ M.q121_a1_pietasDonumNonDiffertAVirtute ∧
  ¬ M.q121_a1_pietasNonManetInPatria ∧
  disputatio_q121_a1 M

/-- `II-II.q121.a2` clause: the second Beatitude ("Blessed are the meek") corresponds to piety *secundum rationem ordinis*, and justice/mercy + goodness/benignity *secundum propriam rationem*. -/
def clause_q121_a2 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.q121_a2_secundaBeatitudoMitesRespondetPietati ∧
  M.q121_a2_duplexCongruitasOrdinisEtPropriaeRationis ∧
  M.q121_a2_secundumOrdinemMitesRemovendoImpedimenta ∧
  M.q121_a2_secundumPropriamRationemIustitiaEtMisericordia ∧
  M.q121_a2_fructusBonitasEtBenignitasRespondent ∧
  M.q121_a2_congruitasOrdinis = .secundumRationemOrdinis ∧
  M.q121_a2_congruitasPropria = .secundumPropriamRationem ∧
  ¬ M.q121_a2_solaUnaRatioAdaptationis ∧
  disputatio_q121_a2 M

/-- `II-II.q122.a1` clause: the Decalogue precepts are precepts of justice as first evident principles of law (*ratio debiti ad alterum*). -/
def clause_q122_a1 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.q122_a1_praeceptaDecalogiSuntPraeceptaIustitiae ∧
  M.q122_a1_primaPrincipiaLegisQuibusRatioStatimAssentit ∧
  M.q122_a1_ratioDebitiManifestissimaInIustitiaAdAlterum ∧
  M.q122_a1_caeremonialiaEtIudicialiaExtraDecalogum ∧
  ¬ M.q122_a1_caeremonialiaEtIudicialiaInDecalogo ∧
  M.perSeNotumDecalogi.quoadSe ∧
  M.derivatioCaeremonialium = .determinatio ∧
  disputatio_q122_a1 M

/-- `II-II.q122.a2` clause: the First Precept excludes false gods and superstition before positively grounding religion according to *ordo generationis*. -/
def clause_q122_a2 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.q122_a2_primumPraeceptumConvenienterTraditur ∧
  M.q122_a2_lexOrdinaturSecundumOrdoGenerationisAdFinem ∧
  M.q122_a2_impedimentaVeraeReligionisPrimoExcludenda ∧
  M.q122_a2_excluditIdolatriamEtPactaCumDaemonibus ∧
  ¬ M.q122_a2_primumPraeceptumNonExcluditSuperstitionem ∧
  disputatio_q122_a2 M

/-- `II-II.q122.a3` clause: the Second Precept removes irreverence toward God's name and perjury, protecting the singular *res significata*. -/
def clause_q122_a3 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.q122_a3_secundumPraeceptumConvenienterTraditur ∧
  M.q122_a3_prohibetIrreverentiamNominisDiviniEtPeriurium ∧
  M.q122_a3_protegitSingularemRemSignificatamNominisDei ∧
  ¬ M.q122_a3_secundumPraeceptumPermittitPeriurium ∧
  disputatio_q122_a3 M

/-- `II-II.q122.a4` clause: the Third Precept (Sabbath) is moral as to dedicating time to worship and ceremonial as to the seventh-day sign, succeeded by the Lord's Day. -/
def clause_q122_a4 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.q122_a4_tertiumPraeceptumSabbatiConvenienterTraditur ∧
  M.q122_a4_ordinatCultumExternumSubSignoCreationis ∧
  M.q122_a4_moraleQuoadTempusCultusDeputandum ∧
  M.q122_a4_caeremonialeQuoadDeterminationemSeptimiDiei ∧
  M.q122_a4_succeditDiesDominicusInNovaLege ∧
  M.q122_a4_speciesAspectusMoralis = .praeceptumMoraleDecalogi ∧
  M.q122_a4_speciesAspectusCaeremonialis = .praeceptumCaeremoniale ∧
  ¬ M.q122_a4_tertiumPraeceptumTotumCaeremonialeSineMorali ∧
  disputatio_q122_a4 M

/-- `II-II.q122.a5` clause: the Fourth Precept honors parents immediately after God as particular principle of *esse* (*per se* honor, *per accidens* support). -/
def clause_q122_a5 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.q122_a5_quartumPraeceptumParentumConvenienterTraditur ∧
  M.q122_a5_postDeumParentibusMaximeObligamurUtPrincipio ∧
  M.q122_a5_honorReverentialisDebeturPerSe ∧
  M.q122_a5_sustentatioCorporalisDebeturPerAccidens ∧
  M.q122_a5_promissioLongaevitatisMereturSecundumCongruentiam ∧
  ¬ M.q122_a5_sustentatioPerSePriorHonore ∧
  ¬ M.qualSustentatioParentum.simpliciter ratio_SustentatioParentum ∧
  M.qualSustentatioParentum.secundumQuid .perAccidens ratio_SustentatioParentum ∧
  disputatio_q122_a5 M

/-- `II-II.q122.a6` clause: the other six precepts govern common justice (*nemini nocere*), forbidding concupiscence of *bonum delectabile* (adultery) and *bonum utile* (theft), not murder. -/
def clause_q122_a6 (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  M.q122_a6_aliaSexPraeceptaIustitiaeCommunisConvenienter ∧
  M.q122_a6_prohibitionesNegativaePraeceduntAffirmativas ∧
  M.q122_a6_damnaInProximumReducunturAdQuattuorGenera ∧
  M.q122_a6_concupiscentiaProhibitaDeAdulterioEtFurto ∧
  M.q122_a6_homicidiumSecundumSeHabetHorrorem ∧
  M.q122_a6_genusConcupiscentiaeAdulterii = .bonumDelectabile ∧
  M.q122_a6_genusConcupiscentiaeFurti = .bonumUtile ∧
  M.q122_a6_genusHomicidii = .malumHorribile ∧
  ¬ M.q122_a6_concupiscentiaDeHomicidioSimiliterInDecalogo ∧
  disputatio_q122_a6 M

/-- Conjunction of all 10 Disputatio resolution predicates (8 bijective, 2 non-bijective). -/
def DisputatioSoundness (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  disputatio_q120_a1 M ∧ disputatio_q120_a2 M ∧
  disputatio_q121_a1 M ∧ disputatio_q121_a2 M ∧
  disputatio_q122_a1 M ∧ disputatio_q122_a2 M ∧ disputatio_q122_a3 M ∧
  disputatio_q122_a4 M ∧ disputatio_q122_a5 M ∧ disputatio_q122_a6 M

/-- Restrictive adjudicated body for `II_II_Q120_Q122_DeIustitia`, conjoining all 10 article
    doctrines, explicit `ImplicitPremises` (`IP-1201..IP-1205`), and full `DisputatioSoundness`. -/
def RespondeoBody (M : II_II_Q120_Q122_DeIustitiaState) : Prop :=
  implicitPremisesBundle M ∧
  clause_q120_a1 M ∧
  clause_q120_a2 M ∧
  clause_q121_a1 M ∧
  clause_q121_a2 M ∧
  clause_q122_a1 M ∧
  clause_q122_a2 M ∧
  clause_q122_a3 M ∧
  clause_q122_a4 M ∧
  clause_q122_a5 M ∧
  clause_q122_a6 M

/-! ### Quaestio 120: De Epikeia (2 Articles) -/

/--
@provenance st_id="II-II.q120.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Epieikeia", "Virtus", "Iustitia", "Lex", "BonumCommune", "Simpliciter", "SecundumQuid", "Conveniens"]
@english_summary "Epikeia is a moral virtue: because human actions consist in contingent singulars where general positive laws can fail against justice and the common good, setting aside the letter of the law in manifest necessity does not desert the just simpliciter, only what is legally determined secundum quid (IP-1201)."
-/
theorem thm_II_II_q120_a1 (M : II_II_Q120_Q122_DeIustitiaState) (hB : RespondeoBody M) :
    M.q120_a1_epieikeiaEstVirtus ∧
    M.q120_a1_legesDeficiuntInCasibusContingentibus ∧
    M.q120_a1_praetermittereLitteramInNecessitateManifesta ∧
    M.q120_a1_nonDeseritIustumSimpliciter ∧
    M.q120_a1_nonIudicatDeLegeSedDeCasu ∧
    M.q120_a1_inDubiisRequiritInterpretatioPrincipis ∧
    ¬ M.q120_a1_semperServandaLitteraContraBonumCommune ∧
    ¬ M.qualEpieikeia.simpliciter ratio_PraetermissioVerborumLegis ∧
    M.qualEpieikeia.secundumQuid .iusPositivum ratio_PraetermissioVerborumLegis ∧
    M.ordoModalis.conveniens M.q120_a1_epieikeiaEstVirtus ∧
    ¬ M.ordoModalis.necessariumAbsolute M.q120_a1_epieikeiaEstVirtus ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    disputatio_q120_a1 M := by
  rcases hB with ⟨hIP, hQ120_1, _⟩
  rcases hQ120_1 with ⟨_, _, h1, h2, h3, h4, h5, h6, hNot, hNS, hSec, hConv, hNAbs, hDisp⟩
  have hBridge := M.ip.bridge_ip_1201_epikeia_et_contingentia hIP.1
  exact ⟨h1, h2, h3, h4, h5, h6, hNot, hNS, hSec, hConv, hNAbs, hBridge.1, hDisp⟩

/--
@provenance st_id="II-II.q120.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Epieikeia", "Iustitia", "AnalogiaEntis", "Virtus", "IdemRe", "DifferensRatione"]
@english_summary "Epikeia is a subjective part of justice (communiter dicta) predicated analogically secundum prius et posterius, serving as the nobler directive rule of literal legal justice while remaining distinct from temperance's modestia (IP-1202)."
-/
theorem thm_II_II_q120_a2 (M : II_II_Q120_Q122_DeIustitiaState) (hB : RespondeoBody M) :
    M.q120_a2_epieikeiaEstParsIustitiae ∧
    M.q120_a2_parsSubiectivaPerAnalogiamPriusEtPosterius ∧
    M.q120_a2_epieikeiaEstParsNobiliorIustitiaeLegalis ∧
    M.q120_a2_epieikeiaDirectivaIustitiaeLegalisLitteralis ∧
    M.q120_a2_distinguiturAModestiaTemperantiae ∧
    M.q120_a2_parsEpieikeiae = .parsSubiectiva ∧
    M.q120_a2_parsEpieikeiae ≠ .parsPotentialis ∧
    M.analogiaIustitiae = .analogiaAttributionis ∧
    M.distEpieikeiaLegalis.idemRe ratio_Iustum ratio_Iustum ∧
    M.distEpieikeiaLegalis.differensRatione ratio_Epieikeia ratio_IustitiaLegalisLitteralis ∧
    ¬ M.q120_a2_epieikeiaEstParsTemperantiae ∧
    AnalogiaEntis.univocum ≠ AnalogiaEntis.analogiaAttributionis ∧
    disputatio_q120_a2 M := by
  rcases hB with ⟨hIP, _, hQ120_2, _⟩
  rcases hQ120_2 with ⟨h1, h2, h3, h4, h5, hPart, hAna, hIdem, hDiff, hNot, hDisp⟩
  have hBridge := M.ip.bridge_ip_1202_analogia_et_partes hIP.2.1
  have hNe : M.q120_a2_parsEpieikeiae ≠ .parsPotentialis := by
    rw [hPart]; intro h; cases h
  exact ⟨h1, h2, h3, h4, h5, hPart, hNe, hAna, hIdem, hDiff, hNot, hBridge.1.1, hDisp⟩

/-! ### Quaestio 121: De Dono Pietatis (2 Non-Bijective Articles) -/

/--
@provenance st_id="II-II.q121.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pietas", "DonumSpiritusSancti", "Virtus", "Ius", "IdemRe", "DifferensRatione"]
@english_summary "Piety is a Gift of the Holy Spirit disposing the soul to prompt divine motion by honoring God as Father through adoptive filiation, excelling religion and enduring in patria (IP-1203). Explicitly encodes the non-bijective Disputatio (3 OBJ, 1 SC, 3 RES; RES_3 resolves OBJ_1, OBJ_2, and OBJ_3)."
-/
theorem thm_II_II_q121_a1 (M : II_II_Q120_Q122_DeIustitiaState) (hB : RespondeoBody M) :
    M.q121_a1_pietasEstDonumSpiritusSancti ∧
    M.q121_a1_donaSuntDispositionesPromptaeMobilitatis ∧
    M.q121_a1_donumPietatisHonoratDeumUtPatrem ∧
    M.q121_a1_donumPietatisPraecellitReligionem ∧
    M.q121_a1_manetInPatriaSecundumPrincipalemActum ∧
    M.q121_a1_extenditurExConsequentiAdOmnesHominesInVia ∧
    M.statusComprehensoris = .comprehensorBeatus ∧
    M.distPietasDonum.idemRe ratio_Pietas ratio_Pietas ∧
    M.distPietasDonum.differensRatione ratio_PietasVirtus ratio_PietasDonum ∧
    ¬ M.q121_a1_pietasDonumNonDiffertAVirtute ∧
    ¬ M.q121_a1_pietasNonManetInPatria ∧
    SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusDominativum ∧
    disputatio_q121_a1 M := by
  rcases hB with ⟨hIP, _, _, hQ121_1, _⟩
  rcases hQ121_1 with ⟨h1, h2, h3, h4, h5, h6, hSt, hIdem, hDiff, hNot1, hNot2, hDisp⟩
  have hBridge := M.ip.bridge_ip_1203_pietas_donum_et_status hIP.2.2.1
  exact ⟨h1, h2, h3, h4, h5, h6, hSt, hIdem, hDiff, hNot1, hNot2, hBridge.1, hDisp⟩

/--
@provenance st_id="II-II.q121.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Pietas", "DonumSpiritusSancti", "Iustitia", "Ratio"]
@english_summary "In adapting Beatitudes and Fruits to the Gift of piety, twofold congruity holds: the second Beatitude ('Blessed are the meek') corresponds by order (removing obstacles of anger) along with goodness and benignity among Fruits, while justice-hunger and mercy correspond by proper ratio (IP-1203). Explicitly encodes the non-bijective Disputatio (3 OBJ, 1 SC, 2 RES; RES_1->OBJ_2, RES_2->OBJ_3, DirectResp OBJ_1)."
-/
theorem thm_II_II_q121_a2 (M : II_II_Q120_Q122_DeIustitiaState) (hB : RespondeoBody M) :
    M.q121_a2_secundaBeatitudoMitesRespondetPietati ∧
    M.q121_a2_duplexCongruitasOrdinisEtPropriaeRationis ∧
    M.q121_a2_secundumOrdinemMitesRemovendoImpedimenta ∧
    M.q121_a2_secundumPropriamRationemIustitiaEtMisericordia ∧
    M.q121_a2_fructusBonitasEtBenignitasRespondent ∧
    M.q121_a2_congruitasOrdinis ≠ M.q121_a2_congruitasPropria ∧
    ¬ M.q121_a2_solaUnaRatioAdaptationis ∧
    M.numResponsiones id_II_II_q121_a2 < M.numObiectiones id_II_II_q121_a2 ∧
    disputatio_q121_a2 M := by
  rcases hB with ⟨_, _, _, _, hQ121_2, _⟩
  rcases hQ121_2 with ⟨h1, h2, h3, h4, h5, hCO, hCP, hNot, hDisp⟩
  have hNe : M.q121_a2_congruitasOrdinis ≠ M.q121_a2_congruitasPropria := by
    rw [hCO, hCP]; intro h; cases h
  have hLt : M.numResponsiones id_II_II_q121_a2 < M.numObiectiones id_II_II_q121_a2 := by
    have hO := hDisp.2.1
    have hR := hDisp.2.2.2.1
    omega
  exact ⟨h1, h2, h3, h4, h5, hNe, hNot, hLt, hDisp⟩

/-! ### Quaestio 122: De Praeceptis Iustitiae / Decalogo (6 Articles) -/

/--
@provenance st_id="II-II.q122.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Decalogus", "Iustitia", "Lex", "PerSeNotum", "Determinatio", "Ratio"]
@english_summary "The precepts of the Decalogue are precepts of justice: as first principles of law to which natural reason immediately assents, the ratio debiti is most manifest in justice ad alterum, while ceremonial and judicial determinations lie outside the Decalogue (IP-1204)."
-/
theorem thm_II_II_q122_a1 (M : II_II_Q120_Q122_DeIustitiaState) (hB : RespondeoBody M) :
    M.q122_a1_praeceptaDecalogiSuntPraeceptaIustitiae ∧
    M.q122_a1_primaPrincipiaLegisQuibusRatioStatimAssentit ∧
    M.q122_a1_ratioDebitiManifestissimaInIustitiaAdAlterum ∧
    M.q122_a1_caeremonialiaEtIudicialiaExtraDecalogum ∧
    ¬ M.q122_a1_caeremonialiaEtIudicialiaInDecalogo ∧
    M.perSeNotumDecalogi.quoadSe ∧
    M.derivatioCaeremonialium = .determinatio ∧
    DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio ∧
    disputatio_q122_a1 M := by
  rcases hB with ⟨hIP, _, _, _, _, hQ122_1, _⟩
  rcases hQ122_1 with ⟨h1, h2, h3, h4, hNot, hPSN, hDet, hDisp⟩
  have hBridge := M.ip.bridge_ip_1204_decalogus_et_lex hIP.2.2.2.1
  exact ⟨h1, h2, h3, h4, hNot, hPSN, hDet, hBridge.2.1, hDisp⟩

/--
@provenance st_id="II-II.q122.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Decalogus", "Lex", "UltimusFinis", "Virtus", "Ratio"]
@english_summary "The First Precept of the Decalogue is fittingly given according to the order of generation toward the ultimate end, first excluding obstacles to true religion—idolatry, superstition, and pacts with demons (IP-1204)."
-/
theorem thm_II_II_q122_a2 (M : II_II_Q120_Q122_DeIustitiaState) (hB : RespondeoBody M) :
    M.q122_a2_primumPraeceptumConvenienterTraditur ∧
    M.q122_a2_lexOrdinaturSecundumOrdoGenerationisAdFinem ∧
    M.q122_a2_impedimentaVeraeReligionisPrimoExcludenda ∧
    M.q122_a2_excluditIdolatriamEtPactaCumDaemonibus ∧
    ¬ M.q122_a2_primumPraeceptumNonExcluditSuperstitionem ∧
    disputatio_q122_a2 M := by
  rcases hB with ⟨_, _, _, _, _, _, hQ122_2, _⟩
  rcases hQ122_2 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/--
@provenance st_id="II-II.q122.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Decalogus", "Iustitia", "Ratio", "Virtus"]
@english_summary "The Second Precept of the Decalogue is fittingly given to remove the obstacle of irreverence toward God's name and perjury, safeguarding the singular res significata of the divine name (IP-1204)."
-/
theorem thm_II_II_q122_a3 (M : II_II_Q120_Q122_DeIustitiaState) (hB : RespondeoBody M) :
    M.q122_a3_secundumPraeceptumConvenienterTraditur ∧
    M.q122_a3_prohibetIrreverentiamNominisDiviniEtPeriurium ∧
    M.q122_a3_protegitSingularemRemSignificatamNominisDei ∧
    ¬ M.q122_a3_secundumPraeceptumPermittitPeriurium ∧
    disputatio_q122_a3 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, hQ122_3, _⟩
  rcases hQ122_3 with ⟨h1, h2, h3, hNot, hDisp⟩
  exact ⟨h1, h2, h3, hNot, hDisp⟩

/--
@provenance st_id="II-II.q122.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Decalogus", "Determinatio", "Lex", "Ratio", "Virtus"]
@english_summary "After removing obstacles to religion, the Third Precept commands external worship under the sensible sign of Creation: moral insofar as time is dedicated to God, ceremonial as to the seventh-day determination, succeeded in the New Law by the Lord's Day (IP-1204)."
-/
theorem thm_II_II_q122_a4 (M : II_II_Q120_Q122_DeIustitiaState) (hB : RespondeoBody M) :
    M.q122_a4_tertiumPraeceptumSabbatiConvenienterTraditur ∧
    M.q122_a4_ordinatCultumExternumSubSignoCreationis ∧
    M.q122_a4_moraleQuoadTempusCultusDeputandum ∧
    M.q122_a4_caeremonialeQuoadDeterminationemSeptimiDiei ∧
    M.q122_a4_succeditDiesDominicusInNovaLege ∧
    M.q122_a4_speciesAspectusMoralis ≠ M.q122_a4_speciesAspectusCaeremonialis ∧
    ¬ M.q122_a4_tertiumPraeceptumTotumCaeremonialeSineMorali ∧
    disputatio_q122_a4 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, hQ122_4, _⟩
  rcases hQ122_4 with ⟨h1, h2, h3, h4, h5, hSM, hSC, hNot, hDisp⟩
  have hNe : M.q122_a4_speciesAspectusMoralis ≠ M.q122_a4_speciesAspectusCaeremonialis := by
    rw [hSM, hSC]; intro h; cases h
  exact ⟨h1, h2, h3, h4, h5, hNe, hNot, hDisp⟩

/--
@provenance st_id="II-II.q122.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pietas", "Esse", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "UltimusFinis"]
@english_summary "The Fourth Precept fittingly commands honoring parents: immediately after God (universal principle of esse), we owe the greatest debt to parents as particular principles of our being, owing honor per se and bodily support per accidens in need, with promised longevity merited congruously toward final beatitude (IP-1205)."
-/
theorem thm_II_II_q122_a5 (M : II_II_Q120_Q122_DeIustitiaState) (hB : RespondeoBody M) :
    M.q122_a5_quartumPraeceptumParentumConvenienterTraditur ∧
    M.q122_a5_postDeumParentibusMaximeObligamurUtPrincipio ∧
    M.q122_a5_honorReverentialisDebeturPerSe ∧
    M.q122_a5_sustentatioCorporalisDebeturPerAccidens ∧
    M.q122_a5_promissioLongaevitatisMereturSecundumCongruentiam ∧
    ¬ M.q122_a5_sustentatioPerSePriorHonore ∧
    ¬ M.qualSustentatioParentum.simpliciter ratio_SustentatioParentum ∧
    M.qualSustentatioParentum.secundumQuid .perAccidens ratio_SustentatioParentum ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis ∧
    disputatio_q122_a5 M := by
  rcases hB with ⟨hIP, _, _, _, _, _, _, _, _, hQ122_5, _⟩
  rcases hQ122_5 with ⟨h1, h2, h3, h4, h5, hNot, hNS, hSec, hDisp⟩
  have hBridge := M.ip.bridge_ip_1205_principium_et_debitum hIP.2.2.2.2
  exact ⟨h1, h2, h3, h4, h5, hNot, hNS, hSec, hBridge.1, hBridge.2.1, hDisp⟩

/--
@provenance st_id="II-II.q122.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Decalogus", "Iustitia", "Ratio", "Vitium", "BonumCommune"]
@english_summary "The remaining six precepts of the Decalogue fittingly express common justice toward all neighbors (nemini nocere): universal negative prohibitions precede affirmative duties, reducing harms to murder, adultery, theft, and false witness, and forbidding internal concupiscence for pleasurable (adultery) and useful (theft) goods rather than murder (IP-1205)."
-/
theorem thm_II_II_q122_a6 (M : II_II_Q120_Q122_DeIustitiaState) (hB : RespondeoBody M) :
    M.q122_a6_aliaSexPraeceptaIustitiaeCommunisConvenienter ∧
    M.q122_a6_prohibitionesNegativaePraeceduntAffirmativas ∧
    M.q122_a6_damnaInProximumReducunturAdQuattuorGenera ∧
    M.q122_a6_concupiscentiaProhibitaDeAdulterioEtFurto ∧
    M.q122_a6_homicidiumSecundumSeHabetHorrorem ∧
    M.q122_a6_genusConcupiscentiaeAdulterii ≠ M.q122_a6_genusHomicidii ∧
    M.q122_a6_genusConcupiscentiaeFurti ≠ M.q122_a6_genusHomicidii ∧
    ¬ M.q122_a6_concupiscentiaDeHomicidioSimiliterInDecalogo ∧
    disputatio_q122_a6 M := by
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, hQ122_6⟩
  rcases hQ122_6 with ⟨h1, h2, h3, h4, h5, hGA, hGF, hGH, hNot, hDisp⟩
  have hNe1 : M.q122_a6_genusConcupiscentiaeAdulterii ≠ M.q122_a6_genusHomicidii := by
    rw [hGA, hGH]; intro h; cases h
  have hNe2 : M.q122_a6_genusConcupiscentiaeFurti ≠ M.q122_a6_genusHomicidii := by
    rw [hGF, hGH]; intro h; cases h
  exact ⟨h1, h2, h3, h4, h5, hNe1, hNe2, hNot, hDisp⟩

/-! ### Non-Bijective Disputatio Landmarks, Mutant Refutations & Physics Invariance -/

/--
@provenance st_id="II-II.q121.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pietas", "DonumSpiritusSancti", "Beatitudo"]
@english_summary "Certifies both non-bijective Disputatio structures in qq. 120-122: II-II.q121.a1 (RES_3 jointly refuting OBJ_1, OBJ_2, and OBJ_3) and II-II.q121.a2 (2 RES < 3 OBJ with DirectResp OBJ_1)."
-/
theorem disputatio_all_non_bijective_landmarks
    (M : II_II_Q120_Q122_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q121_a1 ∧
    M.estArticulusNonBijectivus id_II_II_q121_a2 ∧
    M.resolvit id_II_II_q121_a1 3 1 .refutedPremise ∧
    M.resolvit id_II_II_q121_a1 3 2 .refutedPremise ∧
    M.resolvit id_II_II_q121_a1 3 3 .refutedPremise ∧
    M.directeResponsus id_II_II_q121_a2 1 ∧
    M.numResponsiones id_II_II_q121_a2 < M.numObiectiones id_II_II_q121_a2 := by
  rcases thm_II_II_q121_a1 M hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hDisp1⟩
  rcases hDisp1 with ⟨hNB1, _, _, _, _, _, h31, h32, h33⟩
  rcases thm_II_II_q121_a2 M hB with ⟨_, _, _, _, _, _, _, hLt, hDisp2⟩
  rcases hDisp2 with ⟨hNB2, _, _, _, hDir1, _⟩
  exact ⟨hNB1, hNB2, h31, h32, h33, hDir1, hLt⟩

/--
@provenance st_id="II-II.q120.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Epieikeia", "Pietas", "Decalogus", "PerSe", "PerAccidens"]
@english_summary "Demonstrates that key doctrinal mutations (rigid literalism against the common good, collapsing the Gift of piety into moral virtue, stripping the Third Precept of its moral aspect, reversing per se honor and per accidens support, or including murder concupiscence) are refuted by RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants (M : II_II_Q120_Q122_DeIustitiaState) :
    (M.q120_a1_semperServandaLitteraContraBonumCommune → ¬ RespondeoBody M) ∧
    (M.q120_a2_epieikeiaEstParsTemperantiae → ¬ RespondeoBody M) ∧
    (M.q121_a1_pietasDonumNonDiffertAVirtute → ¬ RespondeoBody M) ∧
    (M.q122_a4_tertiumPraeceptumTotumCaeremonialeSineMorali → ¬ RespondeoBody M) ∧
    (M.q122_a5_sustentatioPerSePriorHonore → ¬ RespondeoBody M) ∧
    (M.q122_a6_concupiscentiaDeHomicidioSimiliterInDecalogo → ¬ RespondeoBody M) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h hB; exact (thm_II_II_q120_a1 M hB).2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q120_a2 M hB).2.2.2.2.2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q121_a1 M hB).2.2.2.2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q122_a4 M hB).2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q122_a5 M hB).2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q122_a6 M hB).2.2.2.2.2.2.2.1 h

/--
@provenance st_id="II-II.q122.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Epieikeia", "Pietas", "Decalogus", "Natura"]
@english_summary "Physics-invariance witness (IP-PHYS-1201) showing that all core moral, legal, and Decalogue theorems derived from RespondeoBody hold identically under both AristotelianPtolemaicCosmology and ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant [C : PhysicalCosmology]
    (M : II_II_Q120_Q122_DeIustitiaState) (hB : RespondeoBody M) :
    (C.corpusCaelesteIncorruptibile → M.q120_a1_epieikeiaEstVirtus ∧ M.q122_a1_praeceptaDecalogiSuntPraeceptaIustitiae) ∧
    (¬ C.corpusCaelesteIncorruptibile → M.q120_a1_epieikeiaEstVirtus ∧ M.q122_a1_praeceptaDecalogiSuntPraeceptaIustitiae) ∧
    (C.animatioSuccessivaEmbryonis → M.q121_a1_pietasEstDonumSpiritusSancti ∧ M.q122_a2_primumPraeceptumConvenienterTraditur) ∧
    (¬ C.animatioSuccessivaEmbryonis → M.q121_a1_pietasEstDonumSpiritusSancti ∧ M.q122_a2_primumPraeceptumConvenienterTraditur) := by
  have h120 := (thm_II_II_q120_a1 M hB).1
  have h121 := (thm_II_II_q121_a1 M hB).1
  have h122_1 := (thm_II_II_q122_a1 M hB).1
  have h122_2 := (thm_II_II_q122_a2 M hB).1
  exact ⟨fun _ => ⟨h120, h122_1⟩, fun _ => ⟨h120, h122_1⟩,
    fun _ => ⟨h121, h122_2⟩, fun _ => ⟨h121, h122_2⟩⟩

end FormalSumma.Adjudicated.II_II_Q120_Q122_DeIustitia
