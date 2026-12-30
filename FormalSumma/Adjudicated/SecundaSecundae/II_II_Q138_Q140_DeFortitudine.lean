import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q138_Q140_DeFortitudine

/-!
@provenance st_id="II-II.q138.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Perseverantia", "Mollities", "Pertinacia", "Donum", "Beatitudo", "Praeceptum", "Virtus", "Lex", "LexDivina", "BonumCommune", "MediumRationis", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "Conveniens", "Possibile", "PerSe", "PerAccidens"]
@english_summary "Adjudicated Lean 4 formalization for ST II-II qq. 138-140 (De vitiis oppositis perseverantiae, de dono fortitudinis, et de praeceptis fortitudinis, 6 articles), integrating explicit ImplicitPremises (IP-1381..IP-1384) with PhysicalCosmology invariance and 6 bijective Disputatio structures."
-/
namespace FormalSumma.Adjudicated.II_II_Q138_Q140_DeFortitudine

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q138_Q140_DeFortitudine

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to an objection. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Twofold opposition to the rational mean of perseverance (`ST II-II, q. 138, aa. 1-2`). -/
inductive ModusOppositionisPerseverantiae where
  | perDefectumMollities
  | mediumRationisPerseverantia
  | perExcessumPertinacia
  deriving DecidableEq, Repr

/-- Formal principle of motion distinguishing moral virtue from the Gift of fortitude (`ST II-II, q. 139, a. 1`). -/
inductive PrincipiumMotionisFortitudinis where
  | ratioHumanaVirtus
  | instinctusSpiritusSanctiDonum
  deriving DecidableEq, Repr

/-- Precept modality in `LexDivina` (`ST II-II, q. 140, aa. 1-2`). -/
inductive SpeciesPraeceptiFortitudinis where
  | praeceptumAffirmativum
  | praeceptumNegativum
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q138_a1 : ArticulusId := ⟨"II-II.q138.a1"⟩
def id_II_II_q138_a2 : ArticulusId := ⟨"II-II.q138.a2"⟩
def id_II_II_q139_a1 : ArticulusId := ⟨"II-II.q139.a1"⟩
def id_II_II_q139_a2 : ArticulusId := ⟨"II-II.q139.a2"⟩
def id_II_II_q140_a1 : ArticulusId := ⟨"II-II.q140.a1"⟩
def id_II_II_q140_a2 : ArticulusId := ⟨"II-II.q140.a2"⟩

def ratio_Mollities           : Ratio := ⟨"mollitiesCedereTristitiae"⟩
def ratio_FortitudoFirmitas   : Ratio := ⟨"firmitasAnimi"⟩
def ratio_FortitudoVirtus     : Ratio := ⟨"fortitudoVirtusHumana"⟩
def ratio_FortitudoDonum      : Ratio := ⟨"fortitudoDonumSpiritusSancti"⟩
def ratio_TolerantiaArduorum  : Ratio := ⟨"tolerantiaArduorum"⟩
def ratio_LexDivinaFortitudo  : Ratio := ⟨"praeceptaLexDivinaDeFortitudine"⟩

/-! ### Canonical Domain State (`II_II_Q138_Q140_DeFortitudineState`) -/

/--
@provenance st_id="II-II.q138.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Perseverantia", "Mollities", "Pertinacia", "Donum", "Beatitudo", "Praeceptum", "Virtus", "Lex", "LexDivina", "MediumRationis", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Open, clean record state for ST II-II qq. 138-140 unifying explicit ImplicitPremises (IP-1381..IP-1384), Kernel contracts, atomic doctrinal Prop fields for all 6 articles (instantiable over Omega_0 and individually flippable for counterfeit-satisfiable mutants), and the Disputatio resolution graph."
-/
structure II_II_Q138_Q140_DeFortitudineState where
  -- Explicit unstated bridge premises (IP-1381..IP-1384; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q138_Q140_DeFortitudine.ImplicitPremisesII_II_Q138_Q140_DeFortitudine

  -- Kernel structural interfaces
  ordoModalis               : OrdoModalis
  lexDivina                 : Lex Ratio
  mediumPerseverantiae      : MediumVirtutis
  qualMollities             : QualifiedPred Ratio CausalitasModus
  qualTolerantia            : QualifiedPred Ratio StatusViae
  distFortitudoDonum        : DistinctioReEtRatione Ratio
  genusActusHumani          : GenusActus

  -- Quaestio 138: De vitiis oppositis perseverantiae (2 articles)
  q138_a1_perseverantiaNonReceditABonoPropterTolerantiam   : Prop
  q138_a1_mollitiesOpponiturPerseverantiaePerDefectum      : Prop
  q138_a1_mollitiesFacileCeditTristitiaeEtLaboribus        : Prop
  q138_a1_mollitiesDistinguiturAbIntemperantia             : Prop
  q138_a1_modusOppositionisMollitiei                       : ModusOppositionisPerseverantiae
  q138_a1_mollitiesNonOpponiturPerseverantiae              : Prop

  q138_a2_pertinaciaOpponiturPerseverantiaePerExcessum     : Prop
  q138_a2_pertinaxImpudenterTenetPropositumPraeterRationem : Prop
  q138_a2_pertinaciaExInaniGloriaEtObstinatione            : Prop
  q138_a2_perseverantiaTenetBonumSecundumRegulamRationis   : Prop
  q138_a2_modusOppositionisPertinaciae                     : ModusOppositionisPerseverantiae
  q138_a2_pertinaciaEstIdenticaPerseverantiae              : Prop

  -- Quaestio 139: De dono fortitudinis (2 articles)
  q139_a1_fortitudoImportatFirmitatemAnimi                 : Prop
  q139_a1_fortitudoEstDonumSpiritusSancti                  : Prop
  q139_a1_virtusHumanaNonSufficitAdOmniaPericulaSuperanda  : Prop
  q139_a1_donumMovetPerInstinctumSpiritusSanctiAdVitam     : Prop
  q139_a1_principiumVirtutis                               : PrincipiumMotionisFortitudinis
  q139_a1_principiumDoni                                   : PrincipiumMotionisFortitudinis
  q139_a1_fortitudoVirtusSufficitSineDonoSpiritusSancti    : Prop

  q139_a2_quartaBeatitudoEsuriesIustitiaeRespondetDono     : Prop
  q139_a2_beatitudinesAdaptanturOrdineEtConvenientia       : Prop
  q139_a2_esuriesIustitiaeImplicatDesideriumArduumBoni     : Prop
  q139_a2_fructusPatientiaEtLonganimitasRespondent         : Prop
  q139_a2_fructusNonRespondentDonoFortitudinis             : Prop

  -- Quaestio 140: De praeceptis fortitudinis (2 articles)
  q140_a1_praeceptaFortitudinisConvenienterTraduntur       : Prop
  q140_a1_praeceptaLegisOrdinanturAdFinemLegislatoris      : Prop
  q140_a1_lexDivinaOrdinatAdBeatitudinemRemovendoTimorem   : Prop
  q140_a1_continetPraeceptaAffirmativaEtNegativa           : Prop
  q140_a1_speciesPraeceptiDeTimoreDei                      : SpeciesPraeceptiFortitudinis
  q140_a1_speciesPraeceptiDeNonTimendoHomines              : SpeciesPraeceptiFortitudinis
  q140_a1_lexDivinaOmittitPraeceptaFortitudinis            : Prop

  q140_a2_praeceptaPartiumFortitudinisConvenienter         : Prop
  q140_a2_lexDivinaPerfecteInformatAdRecteVivendum         : Prop
  q140_a2_necessariaeVirtutesSecundariaeEtAnnexae          : Prop
  q140_a2_praeceptaDePatientiaEtPerseverantiaTraduntur     : Prop
  q140_a2_lexDivinaTraditTantumPrincipaliaSinePartibus     : Prop

  -- Disputatio resolution topology (all 6 articles bijective; 0 non-bijective)
  numObiectiones              : ArticulusId → Nat
  numSedContra                : ArticulusId → Nat
  numResponsiones             : ArticulusId → Nat
  resolvit                    : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  estArticulusNonBijectivus   : ArticulusId → Prop

/-! ### Per-Article Disputatio Soundness Predicates (6 Bijective Articles) -/

/-- Disputatio predicate for `II-II.q138.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q138_a1 (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q138_a1 ∧
  M.numObiectiones id_II_II_q138_a1 = 3 ∧
  M.numSedContra id_II_II_q138_a1 = 1 ∧
  M.numResponsiones id_II_II_q138_a1 = 3 ∧
  M.resolvit id_II_II_q138_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q138_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q138_a1 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q138.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q138_a2 (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q138_a2 ∧
  M.numObiectiones id_II_II_q138_a2 = 3 ∧
  M.numSedContra id_II_II_q138_a2 = 1 ∧
  M.numResponsiones id_II_II_q138_a2 = 3 ∧
  M.resolvit id_II_II_q138_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q138_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q138_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q139.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q139_a1 (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q139_a1 ∧
  M.numObiectiones id_II_II_q139_a1 = 3 ∧
  M.numSedContra id_II_II_q139_a1 = 1 ∧
  M.numResponsiones id_II_II_q139_a1 = 3 ∧
  M.resolvit id_II_II_q139_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q139_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q139_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q139.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q139_a2 (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q139_a2 ∧
  M.numObiectiones id_II_II_q139_a2 = 3 ∧
  M.numSedContra id_II_II_q139_a2 = 1 ∧
  M.numResponsiones id_II_II_q139_a2 = 3 ∧
  M.resolvit id_II_II_q139_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q139_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q139_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q140.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q140_a1 (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q140_a1 ∧
  M.numObiectiones id_II_II_q140_a1 = 3 ∧
  M.numSedContra id_II_II_q140_a1 = 1 ∧
  M.numResponsiones id_II_II_q140_a1 = 3 ∧
  M.resolvit id_II_II_q140_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q140_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q140_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q140.a2` (3 OBJ, 0 SC, 3 RES; bijective). -/
def disputatio_q140_a2 (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q140_a2 ∧
  M.numObiectiones id_II_II_q140_a2 = 3 ∧
  M.numSedContra id_II_II_q140_a2 = 0 ∧
  M.numResponsiones id_II_II_q140_a2 = 3 ∧
  M.resolvit id_II_II_q140_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q140_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q140_a2 3 3 .refutedPremise

/-! ### Restrictive Article Clauses & Master `RespondeoBody` -/

/-- Explicit bundle of all four unstated bridge premises (`IP-1381..IP-1384`). -/
def implicitPremisesBundle (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  M.ip.ip_1381_medium_perseverantiae_mollities_et_pertinacia ∧
  M.ip.ip_1382_distinctio_virtutis_et_doni_fortitudinis ∧
  M.ip.ip_1383_convenientia_quartae_beatitudinis_et_fructuum ∧
  M.ip.ip_1384_ordinatio_legis_divinae_et_partium_fortitudinis

/-- `II-II.q138.a1` clause: effeminacy (*mollities*) is directly opposed *per defectum* to perseverance by easily yielding to sorrow from lack of pleasures or toil. -/
def clause_q138_a1 (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  M.mediumPerseverantiae = .mediumRationis ∧
  M.q138_a1_perseverantiaNonReceditABonoPropterTolerantiam ∧
  M.q138_a1_mollitiesOpponiturPerseverantiaePerDefectum ∧
  M.q138_a1_mollitiesFacileCeditTristitiaeEtLaboribus ∧
  M.q138_a1_mollitiesDistinguiturAbIntemperantia ∧
  M.q138_a1_modusOppositionisMollitiei = .perDefectumMollities ∧
  ¬ M.q138_a1_mollitiesNonOpponiturPerseverantiae ∧
  M.qualMollities.simpliciter ratio_Mollities ∧
  M.qualMollities.secundumQuid .perSe ratio_Mollities ∧
  disputatio_q138_a1 M

/-- `II-II.q138.a2` clause: pertinacity (*pertinacia* / *pervicacia*) is opposed *per excessum* to perseverance by persisting impudently beyond the rule of reason. -/
def clause_q138_a2 (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  M.q138_a2_pertinaciaOpponiturPerseverantiaePerExcessum ∧
  M.q138_a2_pertinaxImpudenterTenetPropositumPraeterRationem ∧
  M.q138_a2_pertinaciaExInaniGloriaEtObstinatione ∧
  M.q138_a2_perseverantiaTenetBonumSecundumRegulamRationis ∧
  M.q138_a2_modusOppositionisPertinaciae = .perExcessumPertinacia ∧
  ¬ M.q138_a2_pertinaciaEstIdenticaPerseverantiae ∧
  disputatio_q138_a2 M

/-- `II-II.q139.a1` clause: fortitude is a Gift of the Holy Spirit distinct in principle of motion from the moral virtue, moving the soul *per instinctum divinum* to overcome every peril unto eternal life. -/
def clause_q139_a1 (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  M.genusActusHumani = .actusHumanus ∧
  M.q139_a1_fortitudoImportatFirmitatemAnimi ∧
  M.q139_a1_fortitudoEstDonumSpiritusSancti ∧
  M.q139_a1_virtusHumanaNonSufficitAdOmniaPericulaSuperanda ∧
  M.q139_a1_donumMovetPerInstinctumSpiritusSanctiAdVitam ∧
  M.q139_a1_principiumVirtutis = .ratioHumanaVirtus ∧
  M.q139_a1_principiumDoni = .instinctusSpiritusSanctiDonum ∧
  M.distFortitudoDonum.idemRe ratio_FortitudoFirmitas ratio_FortitudoFirmitas ∧
  M.distFortitudoDonum.differensRatione ratio_FortitudoVirtus ratio_FortitudoDonum ∧
  ¬ M.q139_a1_fortitudoVirtusSufficitSineDonoSpiritusSancti ∧
  disputatio_q139_a1 M

/-- `II-II.q139.a2` clause: the fourth beatitude ("Blessed are they that hunger and thirst after justice") and the fruits of patience and longanimity correspond fittingly to the Gift of fortitude. -/
def clause_q139_a2 (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  M.q139_a2_quartaBeatitudoEsuriesIustitiaeRespondetDono ∧
  M.q139_a2_beatitudinesAdaptanturOrdineEtConvenientia ∧
  M.q139_a2_esuriesIustitiaeImplicatDesideriumArduumBoni ∧
  M.q139_a2_fructusPatientiaEtLonganimitasRespondent ∧
  ¬ M.q139_a2_fructusNonRespondentDonoFortitudinis ∧
  M.ordoModalis.conveniens M.q139_a2_quartaBeatitudoEsuriesIustitiaeRespondetDono ∧
  ¬ M.ordoModalis.necessariumAbsolute M.q139_a2_quartaBeatitudoEsuriesIustitiaeRespondetDono ∧
  ¬ M.qualTolerantia.simpliciter ratio_TolerantiaArduorum ∧
  M.qualTolerantia.secundumQuid .inVia ratio_TolerantiaArduorum ∧
  disputatio_q139_a2 M

/-- `II-II.q140.a1` clause: Divine Law suitably gives both affirmative and negative precepts of fortitude ordered to eternal beatitude by removing fear of death and temporal perils. -/
def clause_q140_a1 (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  estLexVera M.lexDivina ∧
  M.lexDivina.praecipit ratio_LexDivinaFortitudo ∧
  M.q140_a1_praeceptaFortitudinisConvenienterTraduntur ∧
  M.q140_a1_praeceptaLegisOrdinanturAdFinemLegislatoris ∧
  M.q140_a1_lexDivinaOrdinatAdBeatitudinemRemovendoTimorem ∧
  M.q140_a1_continetPraeceptaAffirmativaEtNegativa ∧
  M.q140_a1_speciesPraeceptiDeTimoreDei = .praeceptumAffirmativum ∧
  M.q140_a1_speciesPraeceptiDeNonTimendoHomines = .praeceptumNegativum ∧
  M.ordoModalis.necessariumExSuppositione M.q140_a1_praeceptaFortitudinisConvenienterTraduntur ∧
  ¬ M.q140_a1_lexDivinaOmittitPraeceptaFortitudinis ∧
  disputatio_q140_a1 M

/-- `II-II.q140.a2` clause: Divine Law instructs man completely for right living by giving precepts not only for principal fortitude but also for its annexed parts, especially patience and perseverance. -/
def clause_q140_a2 (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  M.q140_a2_praeceptaPartiumFortitudinisConvenienter ∧
  M.q140_a2_lexDivinaPerfecteInformatAdRecteVivendum ∧
  M.q140_a2_necessariaeVirtutesSecundariaeEtAnnexae ∧
  M.q140_a2_praeceptaDePatientiaEtPerseverantiaTraduntur ∧
  ¬ M.q140_a2_lexDivinaTraditTantumPrincipaliaSinePartibus ∧
  disputatio_q140_a2 M

/-- Conjunction of all 6 Disputatio resolution predicates (all 6 bijective; 0 non-bijective). -/
def DisputatioSoundness (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  disputatio_q138_a1 M ∧ disputatio_q138_a2 M ∧
  disputatio_q139_a1 M ∧ disputatio_q139_a2 M ∧
  disputatio_q140_a1 M ∧ disputatio_q140_a2 M

/-- Restrictive adjudicated body for `II_II_Q138_Q140_DeFortitudine`, conjoining all 6 article
    doctrines, explicit `ImplicitPremises` (`IP-1381..IP-1384`), and full `DisputatioSoundness`. -/
def RespondeoBody (M : II_II_Q138_Q140_DeFortitudineState) : Prop :=
  implicitPremisesBundle M ∧
  clause_q138_a1 M ∧
  clause_q138_a2 M ∧
  clause_q139_a1 M ∧
  clause_q139_a2 M ∧
  clause_q140_a1 M ∧
  clause_q140_a2 M

/-! ### Quaestio 138: De Vitiis Oppositis Perseverantiae (2 Articles) -/

/--
@provenance st_id="II-II.q138.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Perseverantia", "Mollities", "Virtus", "MediumRationis", "PerSe"]
@english_summary "Effeminacy (mollities) is directly opposed per se and by defect to perseverance: because perseverance refuses to abandon a good under prolonged toil and difficulty, yielding easily to sorrow from lacking pleasures directly opposes it, while remaining distinct from intemperance (IP-1381)."
-/
theorem thm_II_II_q138_a1 (M : II_II_Q138_Q140_DeFortitudineState) (hB : RespondeoBody M) :
    M.mediumPerseverantiae = .mediumRationis ∧
    M.q138_a1_perseverantiaNonReceditABonoPropterTolerantiam ∧
    M.q138_a1_mollitiesOpponiturPerseverantiaePerDefectum ∧
    M.q138_a1_mollitiesFacileCeditTristitiaeEtLaboribus ∧
    M.q138_a1_mollitiesDistinguiturAbIntemperantia ∧
    M.q138_a1_modusOppositionisMollitiei = .perDefectumMollities ∧
    ¬ M.q138_a1_mollitiesNonOpponiturPerseverantiae ∧
    M.qualMollities.simpliciter ratio_Mollities ∧
    M.qualMollities.secundumQuid .perSe ratio_Mollities ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    disputatio_q138_a1 M := by
  rcases hB with ⟨hIP, hQ138_1, _⟩
  rcases hQ138_1 with ⟨hMed, h1, h2, h3, h4, hMode, hNot, hSimp, hSec, hDisp⟩
  have hBridge := M.ip.bridge_ip_1381_medium_et_oppositio hIP.1
  exact ⟨hMed, h1, h2, h3, h4, hMode, hNot, hSimp, hSec, hBridge.1, hBridge.2, hDisp⟩

/--
@provenance st_id="II-II.q138.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pertinacia", "Perseverantia", "MediumRationis", "Virtus"]
@english_summary "Pertinacity (pertinacia / pervicacia) is opposed to perseverance by excess: whereas perseverance holds fast to the good according to the rule of right reason, the pertinacious person impudently clings to his purpose beyond right reason out of vainglory and obstinacy (IP-1381)."
-/
theorem thm_II_II_q138_a2 (M : II_II_Q138_Q140_DeFortitudineState) (hB : RespondeoBody M) :
    M.q138_a2_pertinaciaOpponiturPerseverantiaePerExcessum ∧
    M.q138_a2_pertinaxImpudenterTenetPropositumPraeterRationem ∧
    M.q138_a2_pertinaciaExInaniGloriaEtObstinatione ∧
    M.q138_a2_perseverantiaTenetBonumSecundumRegulamRationis ∧
    M.q138_a2_modusOppositionisPertinaciae = .perExcessumPertinacia ∧
    M.q138_a1_modusOppositionisMollitiei ≠ M.q138_a2_modusOppositionisPertinaciae ∧
    ¬ M.q138_a2_pertinaciaEstIdenticaPerseverantiae ∧
    disputatio_q138_a2 M := by
  rcases hB with ⟨_, hQ138_1, hQ138_2, _⟩
  rcases hQ138_1 with ⟨_, _, _, _, _, hModMol, _⟩
  rcases hQ138_2 with ⟨h1, h2, h3, h4, hModPert, hNot, hDisp⟩
  have hNe : M.q138_a1_modusOppositionisMollitiei ≠ M.q138_a2_modusOppositionisPertinaciae := by
    rw [hModMol, hModPert]
    intro h
    cases h
  exact ⟨h1, h2, h3, h4, hModPert, hNe, hNot, hDisp⟩

/-! ### Quaestio 139: De Dono Fortitudinis (2 Articles) -/

/--
@provenance st_id="II-II.q139.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Donum", "Virtus", "IdemRe", "DifferensRatione"]
@english_summary "Fortitude is a Gift of the Holy Spirit: while human virtue gives firmness of mind against dangers proportionate to natural power, man needs the divine instinct of the Gift of fortitude to overcome every peril infallibly unto eternal life (IP-1382)."
-/
theorem thm_II_II_q139_a1 (M : II_II_Q138_Q140_DeFortitudineState) (hB : RespondeoBody M) :
    M.genusActusHumani = .actusHumanus ∧
    M.q139_a1_fortitudoImportatFirmitatemAnimi ∧
    M.q139_a1_fortitudoEstDonumSpiritusSancti ∧
    M.q139_a1_virtusHumanaNonSufficitAdOmniaPericulaSuperanda ∧
    M.q139_a1_donumMovetPerInstinctumSpiritusSanctiAdVitam ∧
    M.q139_a1_principiumVirtutis ≠ M.q139_a1_principiumDoni ∧
    M.distFortitudoDonum.idemRe ratio_FortitudoFirmitas ratio_FortitudoFirmitas ∧
    M.distFortitudoDonum.differensRatione ratio_FortitudoVirtus ratio_FortitudoDonum ∧
    ¬ M.q139_a1_fortitudoVirtusSufficitSineDonoSpiritusSancti ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    disputatio_q139_a1 M := by
  rcases hB with ⟨hIP, _, _, hQ139_1, _⟩
  rcases hQ139_1 with ⟨hGen, h1, h2, h3, h4, hPV, hPD, hIdem, hDiff, hNot, hDisp⟩
  have hBridge := M.ip.bridge_ip_1382_virtus_et_donum hIP.2.1
  have hNe : M.q139_a1_principiumVirtutis ≠ M.q139_a1_principiumDoni := by
    rw [hPV, hPD]
    intro h
    cases h
  exact ⟨hGen, h1, h2, h3, h4, hNe, hIdem, hDiff, hNot, hBridge.2, hDisp⟩

/--
@provenance st_id="II-II.q139.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Fortitudo", "Donum", "Conveniens", "Possibile", "Simpliciter", "SecundumQuid"]
@english_summary "The fourth beatitude ('Blessed are they that hunger and thirst after justice') corresponds fittingly to the Gift of fortitude by order and arduous desire for justice despite difficulty, together with the fruits of patience and longanimity (IP-1383)."
-/
theorem thm_II_II_q139_a2 (M : II_II_Q138_Q140_DeFortitudineState) (hB : RespondeoBody M) :
    M.q139_a2_quartaBeatitudoEsuriesIustitiaeRespondetDono ∧
    M.q139_a2_beatitudinesAdaptanturOrdineEtConvenientia ∧
    M.q139_a2_esuriesIustitiaeImplicatDesideriumArduumBoni ∧
    M.q139_a2_fructusPatientiaEtLonganimitasRespondent ∧
    ¬ M.q139_a2_fructusNonRespondentDonoFortitudinis ∧
    M.ordoModalis.conveniens M.q139_a2_quartaBeatitudoEsuriesIustitiaeRespondetDono ∧
    M.ordoModalis.possibile M.q139_a2_quartaBeatitudoEsuriesIustitiaeRespondetDono ∧
    ¬ M.ordoModalis.necessariumAbsolute M.q139_a2_quartaBeatitudoEsuriesIustitiaeRespondetDono ∧
    ¬ M.qualTolerantia.simpliciter ratio_TolerantiaArduorum ∧
    M.qualTolerantia.secundumQuid .inVia ratio_TolerantiaArduorum ∧
    disputatio_q139_a2 M := by
  rcases hB with ⟨hIP, _, _, _, hQ139_2, _⟩
  rcases hQ139_2 with ⟨h1, h2, h3, h4, hNot, hConv, hNAbs, hNS, hSec, hDisp⟩
  have hBridge := M.ip.bridge_ip_1383_beatitudo_et_convenientia hIP.2.2.1
  have hPoss : M.ordoModalis.possibile M.q139_a2_quartaBeatitudoEsuriesIustitiaeRespondetDono :=
    hBridge.1 M.ordoModalis M.q139_a2_quartaBeatitudoEsuriesIustitiaeRespondetDono hConv
  have hDist := hBridge.2 M.qualTolerantia ratio_TolerantiaArduorum .inVia hNS hSec
  exact ⟨h1, h2, h3, h4, hNot, hConv, hPoss, hNAbs, hDist.1, hDist.2, hDisp⟩

/-! ### Quaestio 140: De Praeceptis Fortitudinis (2 Articles) -/

/--
@provenance st_id="II-II.q140.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexDivina", "Praeceptum", "Fortitudo", "Lex", "BonumCommune", "Possibile"]
@english_summary "The precepts of fortitude are suitably given in the Divine Law: because law is ordered to the legislator's end, Divine Law directs man to eternal beatitude by both affirmative and negative precepts removing fear of death and temporal perils (IP-1384)."
-/
theorem thm_II_II_q140_a1 (M : II_II_Q138_Q140_DeFortitudineState) (hB : RespondeoBody M) :
    estLexVera M.lexDivina ∧
    M.lexDivina.estOrdinatioRationis ∧
    M.lexDivina.adBonumCommune ∧
    M.lexDivina.praecipit ratio_LexDivinaFortitudo ∧
    M.q140_a1_praeceptaFortitudinisConvenienterTraduntur ∧
    M.q140_a1_praeceptaLegisOrdinanturAdFinemLegislatoris ∧
    M.q140_a1_lexDivinaOrdinatAdBeatitudinemRemovendoTimorem ∧
    M.q140_a1_continetPraeceptaAffirmativaEtNegativa ∧
    M.q140_a1_speciesPraeceptiDeTimoreDei ≠ M.q140_a1_speciesPraeceptiDeNonTimendoHomines ∧
    M.ordoModalis.possibile M.q140_a1_praeceptaFortitudinisConvenienterTraduntur ∧
    ¬ M.q140_a1_lexDivinaOmittitPraeceptaFortitudinis ∧
    disputatio_q140_a1 M := by
  rcases hB with ⟨hIP, _, _, _, _, hQ140_1, _⟩
  rcases hQ140_1 with ⟨hLex, hPraec, h1, h2, h3, h4, hSA, hSN, hSupp, hNot, hDisp⟩
  have hBridge := M.ip.bridge_ip_1384_praecepta_legis_divinae hIP.2.2.2
  have hOrd := hBridge.1 M.lexDivina hLex
  have hPoss := hBridge.2 M.ordoModalis M.q140_a1_praeceptaFortitudinisConvenienterTraduntur hSupp
  have hNe : M.q140_a1_speciesPraeceptiDeTimoreDei ≠ M.q140_a1_speciesPraeceptiDeNonTimendoHomines := by
    rw [hSA, hSN]
    intro h
    cases h
  exact ⟨hLex, hOrd.1, hOrd.2, hPraec, h1, h2, h3, h4, hNe, hPoss, hNot, hDisp⟩

/--
@provenance st_id="II-II.q140.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexDivina", "Praeceptum", "Fortitudo", "Perseverantia", "Virtus"]
@english_summary "The precepts of the parts of fortitude are suitably given in the Divine Law: because Divine Law instructs man completely for right living, it provides precepts not only for principal fortitude but also for its annexed parts, especially patience and perseverance (IP-1384)."
-/
theorem thm_II_II_q140_a2 (M : II_II_Q138_Q140_DeFortitudineState) (hB : RespondeoBody M) :
    M.q140_a2_praeceptaPartiumFortitudinisConvenienter ∧
    M.q140_a2_lexDivinaPerfecteInformatAdRecteVivendum ∧
    M.q140_a2_necessariaeVirtutesSecundariaeEtAnnexae ∧
    M.q140_a2_praeceptaDePatientiaEtPerseverantiaTraduntur ∧
    ¬ M.q140_a2_lexDivinaTraditTantumPrincipaliaSinePartibus ∧
    disputatio_q140_a2 M := by
  rcases hB with ⟨_, _, _, _, _, _, hQ140_2⟩
  rcases hQ140_2 with ⟨h1, h2, h3, h4, hNot, hDisp⟩
  exact ⟨h1, h2, h3, h4, hNot, hDisp⟩

/-! ### Disputatio Bijectivity Summary, Mutant Refutations & Physics Invariance -/

/--
@provenance st_id="II-II.q138.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Perseverantia", "Praeceptum"]
@english_summary "Certifies all 6 articles in ST II-II qq. 138-140 have bijective Disputatio structures (0 non-bijective articles), including q140.a2 with 3 objections, 0 sed contra, and 3 responses."
-/
theorem disputatio_all_bijective_summary
    (M : II_II_Q138_Q140_DeFortitudineState) (hB : RespondeoBody M) :
    DisputatioSoundness M ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q138_a1 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q138_a2 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q139_a1 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q139_a2 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q140_a1 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q140_a2 ∧
    M.numSedContra id_II_II_q140_a2 = 0 := by
  have d1 := (thm_II_II_q138_a1 M hB).2.2.2.2.2.2.2.2.2.2.2
  have d2 := (thm_II_II_q138_a2 M hB).2.2.2.2.2.2.2
  have d3 := (thm_II_II_q139_a1 M hB).2.2.2.2.2.2.2.2.2.2
  have d4 := (thm_II_II_q139_a2 M hB).2.2.2.2.2.2.2.2.2.2
  have d5 := (thm_II_II_q140_a1 M hB).2.2.2.2.2.2.2.2.2.2.2
  have d6 := (thm_II_II_q140_a2 M hB).2.2.2.2.2
  exact ⟨⟨d1, d2, d3, d4, d5, d6⟩,
    d1.1, d2.1, d3.1, d4.1, d5.1, d6.1, d6.2.2.1⟩

/--
@provenance st_id="II-II.q139.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mollities", "Pertinacia", "Donum", "Beatitudo", "LexDivina"]
@english_summary "Demonstrates that key doctrinal mutations across ST II-II qq. 138-140 (denying mollities opposes perseverance, equating pertinacity with perseverance, claiming natural fortitude suffices without the Gift, denying the fruits correspond, or omitting precepts of fortitude and its parts) are refuted by RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants (M : II_II_Q138_Q140_DeFortitudineState) :
    (M.q138_a1_mollitiesNonOpponiturPerseverantiae → ¬ RespondeoBody M) ∧
    (M.q138_a2_pertinaciaEstIdenticaPerseverantiae → ¬ RespondeoBody M) ∧
    (M.q139_a1_fortitudoVirtusSufficitSineDonoSpiritusSancti → ¬ RespondeoBody M) ∧
    (M.q139_a2_fructusNonRespondentDonoFortitudinis → ¬ RespondeoBody M) ∧
    (M.q140_a1_lexDivinaOmittitPraeceptaFortitudinis → ¬ RespondeoBody M) ∧
    (M.q140_a2_lexDivinaTraditTantumPrincipaliaSinePartibus → ¬ RespondeoBody M) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h hB; exact (thm_II_II_q138_a1 M hB).2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q138_a2 M hB).2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q139_a1 M hB).2.2.2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q139_a2 M hB).2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q140_a1 M hB).2.2.2.2.2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q140_a2 M hB).2.2.2.2.1 h

/--
@provenance st_id="II-II.q140.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fortitudo", "Perseverantia", "LexDivina", "Donum"]
@english_summary "Physics-invariance witness (IP-PHYS-1381) showing that core moral and theological theorems on perseverance, the Gift of fortitude, and the precepts of fortitude hold identically under both AristotelianPtolemaicCosmology and ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant [C : PhysicalCosmology]
    (M : II_II_Q138_Q140_DeFortitudineState) (hB : RespondeoBody M) :
    (C.corpusCaelesteIncorruptibile →
      M.q138_a1_mollitiesOpponiturPerseverantiaePerDefectum ∧ M.q139_a1_fortitudoEstDonumSpiritusSancti) ∧
    (¬ C.corpusCaelesteIncorruptibile →
      M.q138_a1_mollitiesOpponiturPerseverantiaePerDefectum ∧ M.q139_a1_fortitudoEstDonumSpiritusSancti) ∧
    (C.elementaQuattuorLocusNat →
      M.q138_a2_pertinaciaOpponiturPerseverantiaePerExcessum ∧ M.q140_a1_praeceptaFortitudinisConvenienterTraduntur) ∧
    (¬ C.elementaQuattuorLocusNat →
      M.q138_a2_pertinaciaOpponiturPerseverantiaePerExcessum ∧ M.q140_a1_praeceptaFortitudinisConvenienterTraduntur) := by
  have h138_1 := (thm_II_II_q138_a1 M hB).2.2.1
  have h138_2 := (thm_II_II_q138_a2 M hB).1
  have h139_1 := (thm_II_II_q139_a1 M hB).2.2.1
  have h140_1 := (thm_II_II_q140_a1 M hB).2.2.2.2.1
  exact ⟨fun _ => ⟨h138_1, h139_1⟩, fun _ => ⟨h138_1, h139_1⟩,
    fun _ => ⟨h138_2, h140_1⟩, fun _ => ⟨h138_2, h140_1⟩⟩

end FormalSumma.Adjudicated.II_II_Q138_Q140_DeFortitudine
