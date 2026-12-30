import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q170_DeTemperantia

/-!
@provenance st_id="II-II.q170.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Praeceptum", "Decalogus", "Caritas", "Adulterium", "Gula", "Luxuria", "VirtusAnnexa", "SecundumSe", "SecundumEffectum", "Superbia", "Humilitas", "Mansuetudo", "Modestia", "LexDivina", "LexHumana", "Consuetudo", "PerSeNotum", "QuoadSe", "QuoadNos", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "ActusHumanus"]
@english_summary "Adjudicated Lean 4 formalization for ST II-II q. 170 (De praeceptis temperantiae et virtutum ei annexarum, 2 articles), integrating explicit ImplicitPremises (IP-1701..IP-1705) with PhysicalCosmology invariance and bijective Disputatio soundness across II-II.q170.a1 and II-II.q170.a2."
-/
namespace FormalSumma.Adjudicated.II_II_Q170_DeTemperantia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q170_DeTemperantia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to an objection. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Twofold consideration of virtues annexed to temperance (`ST II-II, q. 170, a. 2, c.`). -/
inductive ModusConsiderationisAnnexarum where
  | secundumSe
  | secundumEffectus
  deriving DecidableEq, Repr

/-- Species of precepts in the Divine law relative to temperance (`ST II-II, q. 170, a. 1, c., ad 3`). -/
inductive LocusPraeceptiTemperantiae where
  | praeceptumNegativumDecalogi
  | praeceptumAffirmativumVariabile
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers (2 Articles) and `Ratio` Tokens -/

def id_II_II_q170_a1 : ArticulusId := ⟨"II-II.q170.a1"⟩
def id_II_II_q170_a2 : ArticulusId := ⟨"II-II.q170.a2"⟩

def ratio_LexDivina                 : Ratio := ⟨"lexDivinaEtDecalogus"⟩
def ratio_Adulterium                : Ratio := ⟨"adulteriumContraCaritatemProximi"⟩
def ratio_GulaEtStuprum             : Ratio := ⟨"gulaEtLuxuriaSineAlteritateConiugali"⟩
def ratio_PotestasCorporisConiugis  : Ratio := ⟨"potestasCorporisConiugalis"⟩
def ratio_VirtutesAnnexae           : Ratio := ⟨"virtutesTemperantiaeAnnexae"⟩
def ratio_AnnexaeSecundumSe         : Ratio := ⟨"annexaeSecundumSe"⟩
def ratio_AnnexaeSecundumEffectus   : Ratio := ⟨"annexaeSecundumEffectus"⟩
def ratio_SuperbiaLatens            : Ratio := ⟨"superbiaLatensInCorde"⟩
def ratio_ImmodestiaExterna         : Ratio := ⟨"inordinatioExteriorImmodestiae"⟩

/-! ### Canonical Domain State (`II_II_Q170_DeTemperantiaState`) -/

/--
@provenance st_id="II-II.q170.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Praeceptum", "Decalogus", "Caritas", "Adulterium", "Gula", "VirtusAnnexa", "SecundumSe", "SecundumEffectum", "Superbia", "Modestia", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Open, clean record state for ST II-II q. 170 unifying explicit ImplicitPremises (IP-1701..IP-1705), Kernel structural interfaces, atomic doctrinal Prop fields for both articles (instantiable over Omega_0 and individually flippable for counterfeit-satisfiable mutants), and the bijective Disputatio resolution graph."
-/
structure II_II_Q170_DeTemperantiaState where
  -- Explicit unstated bridge premises (IP-1701..IP-1705; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q170_DeTemperantia.ImplicitPremisesII_II_Q170_DeTemperantia

  -- Kernel structural interfaces
  lexDivina                        : Lex Ratio
  ordoModalis                      : OrdoModalis
  relIusConiugale                  : RelatioIurisEtLegis Ratio Ratio
  qualGulaIniuria                  : QualifiedPred Ratio CausalitasModus
  distAnnexaeConsiderationes       : DistinctioReEtRatione Ratio
  perSeNotumSuperbiae              : PerSeNotumStatus
  causalitasAdulteriiAdProximos    : CausalitasModus
  causalitasAudaciaeAdHomicidium   : CausalitasModus
  derivatioDecalogi                : DerivatioLegis
  derivatioUsusTemperantiae        : DerivatioLegis
  mediumTemperantiae               : MediumVirtutis
  genusActusTemperantiae           : GenusActus

  -- Quaestio 170, Articulus 1: De praeceptis ipsius temperantiae
  q170_a1_finisPraeceptiCaritasDeiEtProximi           : Prop
  q170_a1_decalogusContinetDirectiusOrdinataAdCaritatem : Prop
  q170_a1_adulteriumDirecteLaeditDilectionemProximi   : Prop
  q170_a1_adulteriumProhibeturOpereEtConcupiscentia   : Prop
  q170_a1_fortitudinisVitiaNonDirecteContraProximos   : Prop
  q170_a1_gulaNonInfertEandemIniuriamProximo          : Prop
  q170_a1_virHabetPotestatemCorporisUxoris            : Prop
  q170_a1_ususTemperantiaeVariaturSecundumTempora     : Prop
  q170_a1_locusProhibendiAdulterium                   : LocusPraeceptiTemperantiae
  q170_a1_locusUsusAffirmativi                        : LocusPraeceptiTemperantiae
  q170_a1_nullumPraeceptumTemperantiaeInDecalogo      : Prop
  q170_a1_gulaEtOmnisLuxuriaAequeInDecalogo           : Prop
  q170_a1_affirmativaTemperantiaeFixaInDecalogo       : Prop

  -- Quaestio 170, Articulus 2: De praeceptis virtutum temperantiae annexarum
  q170_a2_annexaeDupliciterConsiderantur              : Prop
  q170_a2_secundumSeNonDirectaHabitudoAdDeumVelProx   : Prop
  q170_a2_secundumEffectusVitiaCausantActusProhibitos : Prop
  q170_a2_iraCausaHomicidiiEtSuperbiaContraParentes   : Prop
  q170_a2_superbiaLatensInCordeNonPerSeNotaQuoadNos   : Prop
  q170_a2_humilitasEtMansuetudoPraesupponuntLegem     : Prop
  q170_a2_immodestiaNonLaeditSecundumSpeciemActus     : Prop
  q170_a2_modusSecundumSe                             : ModusConsiderationisAnnexarum
  q170_a2_modusSecundumEffectus                       : ModusConsiderationisAnnexarum
  q170_a2_annexaeSecundumSeHabentDirectamHabitudinem  : Prop
  q170_a2_superbiaManifestePerSeNotaQuoadNos          : Prop
  q170_a2_immodestiaLaeditProximumSecundumSpeciem     : Prop

  -- Many-to-many Disputatio resolution topology (both articles bijective; 0 non-bijective)
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Per-Article Disputatio Soundness Predicates (Both Bijective) -/

/-- Disputatio predicate for `II-II.q170.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q170_a1 (M : II_II_Q170_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q170_a1 ∧
  M.numObiectiones id_II_II_q170_a1 = 3 ∧
  M.numSedContra id_II_II_q170_a1 = 1 ∧
  M.numResponsiones id_II_II_q170_a1 = 3 ∧
  M.resolvit id_II_II_q170_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q170_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q170_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q170.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q170_a2 (M : II_II_Q170_DeTemperantiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q170_a2 ∧
  M.numObiectiones id_II_II_q170_a2 = 3 ∧
  M.numSedContra id_II_II_q170_a2 = 1 ∧
  M.numResponsiones id_II_II_q170_a2 = 3 ∧
  M.resolvit id_II_II_q170_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q170_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q170_a2 3 3 .refutedPremise

/-! ### Restrictive Article Clauses & Master `RespondeoBody` -/

/-- Explicit bundle of all five unstated bridge premises (`IP-1701..IP-1705`). -/
def implicitPremisesBundle (M : II_II_Q170_DeTemperantiaState) : Prop :=
  M.ip.ip_1701_finis_praecepti_caritas_et_adulterium ∧
  M.ip.ip_1702_alteritas_iuris_coniugalis_vs_gula ∧
  M.ip.ip_1703_variabilitas_usus_temperantiae_et_lex ∧
  M.ip.ip_1704_annexae_secundum_se_vs_effectus ∧
  M.ip.ip_1705_principia_per_se_nota_et_praesuppositio_legis

/-- `II-II.q170.a1` clause: Decalogue precepts of temperance directly guard neighbor-love
    against adultery, while gluttony lacks conjugal right-alterity and positive usage varies. -/
def clause_q170_a1 (M : II_II_Q170_DeTemperantiaState) : Prop :=
  estLexVera M.lexDivina ∧
  M.causalitasAdulteriiAdProximos = .perSe ∧
  M.causalitasAudaciaeAdHomicidium = .perAccidens ∧
  M.derivatioDecalogi = .conclusioExPrincipiis ∧
  M.derivatioUsusTemperantiae = .determinatio ∧
  M.relIusConiugale.ipsaResIusta ratio_PotestasCorporisConiugis ∧
  M.relIusConiugale.estAlteritas ratio_PotestasCorporisConiugis ∧
  M.relIusConiugale.species ratio_PotestasCorporisConiugis = .iusNaturale ∧
  ¬ M.qualGulaIniuria.simpliciter ratio_GulaEtStuprum ∧
  M.qualGulaIniuria.secundumQuid .perAccidens ratio_GulaEtStuprum ∧
  M.ordoModalis.necessariumExSuppositione M.q170_a1_decalogusContinetDirectiusOrdinataAdCaritatem ∧
  M.q170_a1_finisPraeceptiCaritasDeiEtProximi ∧
  M.q170_a1_decalogusContinetDirectiusOrdinataAdCaritatem ∧
  M.q170_a1_adulteriumDirecteLaeditDilectionemProximi ∧
  M.q170_a1_adulteriumProhibeturOpereEtConcupiscentia ∧
  M.q170_a1_fortitudinisVitiaNonDirecteContraProximos ∧
  M.q170_a1_gulaNonInfertEandemIniuriamProximo ∧
  M.q170_a1_virHabetPotestatemCorporisUxoris ∧
  M.q170_a1_ususTemperantiaeVariaturSecundumTempora ∧
  M.q170_a1_locusProhibendiAdulterium = .praeceptumNegativumDecalogi ∧
  M.q170_a1_locusUsusAffirmativi = .praeceptumAffirmativumVariabile ∧
  ¬ M.q170_a1_nullumPraeceptumTemperantiaeInDecalogo ∧
  ¬ M.q170_a1_gulaEtOmnisLuxuriaAequeInDecalogo ∧
  ¬ M.q170_a1_affirmativaTemperantiaeFixaInDecalogo ∧
  disputatio_q170_a1 M

/-- `II-II.q170.a2` clause: virtues annexed to temperance lack direct relation to God or neighbor
    *secundum se*, yet their opposing vices breach Decalogue precepts *secundum suos effectus*. -/
def clause_q170_a2 (M : II_II_Q170_DeTemperantiaState) : Prop :=
  M.mediumTemperantiae = .mediumRationis ∧
  M.genusActusTemperantiae = .actusHumanus ∧
  M.distAnnexaeConsiderationes.idemRe ratio_VirtutesAnnexae ratio_VirtutesAnnexae ∧
  M.distAnnexaeConsiderationes.differensRatione ratio_AnnexaeSecundumSe ratio_AnnexaeSecundumEffectus ∧
  M.perSeNotumSuperbiae.quoadSe ∧
  ¬ M.perSeNotumSuperbiae.quoadNos ∧
  M.q170_a2_annexaeDupliciterConsiderantur ∧
  M.q170_a2_secundumSeNonDirectaHabitudoAdDeumVelProx ∧
  M.q170_a2_secundumEffectusVitiaCausantActusProhibitos ∧
  M.q170_a2_iraCausaHomicidiiEtSuperbiaContraParentes ∧
  M.q170_a2_superbiaLatensInCordeNonPerSeNotaQuoadNos ∧
  M.q170_a2_humilitasEtMansuetudoPraesupponuntLegem ∧
  M.q170_a2_immodestiaNonLaeditSecundumSpeciemActus ∧
  M.q170_a2_modusSecundumSe = .secundumSe ∧
  M.q170_a2_modusSecundumEffectus = .secundumEffectus ∧
  ¬ M.q170_a2_annexaeSecundumSeHabentDirectamHabitudinem ∧
  ¬ M.q170_a2_superbiaManifestePerSeNotaQuoadNos ∧
  ¬ M.q170_a2_immodestiaLaeditProximumSecundumSpeciem ∧
  disputatio_q170_a2 M

/-- Conjunction of all Disputatio resolution predicates across `II-II.q170` (both bijective; 0 non-bijective). -/
def DisputatioSoundness (M : II_II_Q170_DeTemperantiaState) : Prop :=
  disputatio_q170_a1 M ∧ disputatio_q170_a2 M

/-- Restrictive adjudicated body for `II_II_Q170_DeTemperantia`, conjoining both article
    doctrines, explicit `ImplicitPremises` (`IP-1701..IP-1705`), and full bijective `DisputatioSoundness`. -/
def RespondeoBody (M : II_II_Q170_DeTemperantiaState) : Prop :=
  implicitPremisesBundle M ∧
  clause_q170_a1 M ∧
  clause_q170_a2 M

/-! ### Quaestio 170: De Praeceptis Temperantiae (2 Articles) -/

/--
@provenance st_id="II-II.q170.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Praeceptum", "Decalogus", "Caritas", "Adulterium", "Gula", "Luxuria", "LexDivina", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Because the end of the commandment is charity toward God and neighbor, the Decalogue prohibits adultery both in deed and in desire as directly violating conjugal alterity, whereas gluttony lacks such injury to a neighbor and affirmative temperance usage varies across times and human laws (IP-1701..IP-1703)."
-/
theorem thm_II_II_q170_a1 (M : II_II_Q170_DeTemperantiaState) (hB : RespondeoBody M) :
    M.lexDivina.estOrdinatioRationis ∧
    M.lexDivina.adBonumCommune ∧
    M.causalitasAdulteriiAdProximos ≠ M.causalitasAudaciaeAdHomicidium ∧
    M.derivatioDecalogi ≠ M.derivatioUsusTemperantiae ∧
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    M.relIusConiugale.ipsaResIusta ratio_PotestasCorporisConiugis ∧
    M.relIusConiugale.estAlteritas ratio_PotestasCorporisConiugis ∧
    ¬ M.qualGulaIniuria.simpliciter ratio_GulaEtStuprum ∧
    M.qualGulaIniuria.secundumQuid .perAccidens ratio_GulaEtStuprum ∧
    M.ordoModalis.possibile M.q170_a1_decalogusContinetDirectiusOrdinataAdCaritatem ∧
    M.q170_a1_finisPraeceptiCaritasDeiEtProximi ∧
    M.q170_a1_adulteriumDirecteLaeditDilectionemProximi ∧
    M.q170_a1_adulteriumProhibeturOpereEtConcupiscentia ∧
    M.q170_a1_fortitudinisVitiaNonDirecteContraProximos ∧
    M.q170_a1_gulaNonInfertEandemIniuriamProximo ∧
    M.q170_a1_virHabetPotestatemCorporisUxoris ∧
    M.q170_a1_ususTemperantiaeVariaturSecundumTempora ∧
    M.q170_a1_locusProhibendiAdulterium ≠ M.q170_a1_locusUsusAffirmativi ∧
    ¬ M.q170_a1_nullumPraeceptumTemperantiaeInDecalogo ∧
    ¬ M.q170_a1_gulaEtOmnisLuxuriaAequeInDecalogo ∧
    ¬ M.q170_a1_affirmativaTemperantiaeFixaInDecalogo ∧
    disputatio_q170_a1 M := by
  rcases hB with ⟨hIP, hA1, _⟩
  rcases hA1 with ⟨hLex, hCA, hCH, hDD, hDU, hIus, hAlt, _, hNS, hSec, hSupp,
    h1, h2, h3, h4, h5, h6, h7, h8, hLP, hLU, hNot1, hNot2, hNot3, hDisp⟩
  have hB1 := M.ip.bridge_ip_1701_caritas_et_causalitas hIP.1
  have hB2 := M.ip.bridge_ip_1702_alteritas_et_qualificatio hIP.2.1
  have hB3 := M.ip.bridge_ip_1703_derivatio_et_modalitas hIP.2.2.1
  have hOrd := hB1.1 M.lexDivina hLex
  have hQual := hB2.1 M.qualGulaIniuria ratio_GulaEtStuprum .perAccidens hNS hSec
  have hPoss := hB3.2 M.ordoModalis M.q170_a1_decalogusContinetDirectiusOrdinataAdCaritatem hSupp
  have hNeCaus : M.causalitasAdulteriiAdProximos ≠ M.causalitasAudaciaeAdHomicidium := by
    rw [hCA, hCH]; exact hB1.2
  have hNeDeriv : M.derivatioDecalogi ≠ M.derivatioUsusTemperantiae := by
    rw [hDD, hDU]; exact hB3.1
  have hNeLoc : M.q170_a1_locusProhibendiAdulterium ≠ M.q170_a1_locusUsusAffirmativi := by
    rw [hLP, hLU]; intro h; cases h
  exact ⟨hOrd.1, hOrd.2, hNeCaus, hNeDeriv, hB2.2, hIus, hAlt, hQual.1, hQual.2,
    hPoss, h1, h3, h4, h5, h6, h7, h8, hNeLoc, hNot1, hNot2, hNot3, hDisp⟩

/--
@provenance st_id="II-II.q170.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusAnnexa", "Temperantia", "SecundumSe", "SecundumEffectum", "Superbia", "Humilitas", "Mansuetudo", "Modestia", "PerSeNotum", "QuoadSe", "QuoadNos", "IdemRe", "DifferensRatione", "ActusHumanus"]
@english_summary "Virtues annexed to temperance have no direct connection with the love of God or neighbor secundum se, though their opposing vices breach the Decalogue secundum suos effectus (anger causing murder, pride dishonoring parents); pride's disorder is hidden quoad nos, humility and meekness presuppose an already promulgated law, and immodesty does not injure a neighbor by act-species (IP-1704..IP-1705)."
-/
theorem thm_II_II_q170_a2 (M : II_II_Q170_DeTemperantiaState) (hB : RespondeoBody M) :
    M.mediumTemperantiae = .mediumRationis ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    M.genusActusTemperantiae = .actusHumanus ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    M.distAnnexaeConsiderationes.idemRe ratio_VirtutesAnnexae ratio_VirtutesAnnexae ∧
    M.distAnnexaeConsiderationes.differensRatione ratio_AnnexaeSecundumSe ratio_AnnexaeSecundumEffectus ∧
    M.perSeNotumSuperbiae.quoadSe ∧
    ¬ M.perSeNotumSuperbiae.quoadNos ∧
    M.q170_a2_annexaeDupliciterConsiderantur ∧
    M.q170_a2_secundumSeNonDirectaHabitudoAdDeumVelProx ∧
    M.q170_a2_secundumEffectusVitiaCausantActusProhibitos ∧
    M.q170_a2_iraCausaHomicidiiEtSuperbiaContraParentes ∧
    M.q170_a2_superbiaLatensInCordeNonPerSeNotaQuoadNos ∧
    M.q170_a2_humilitasEtMansuetudoPraesupponuntLegem ∧
    M.q170_a2_immodestiaNonLaeditSecundumSpeciemActus ∧
    M.q170_a2_modusSecundumSe ≠ M.q170_a2_modusSecundumEffectus ∧
    ¬ M.q170_a2_annexaeSecundumSeHabentDirectamHabitudinem ∧
    ¬ M.q170_a2_superbiaManifestePerSeNotaQuoadNos ∧
    ¬ M.q170_a2_immodestiaLaeditProximumSecundumSpeciem ∧
    disputatio_q170_a2 M := by
  rcases hB with ⟨hIP, _, hA2⟩
  rcases hA2 with ⟨hMed, hGen, hIdem, hDiff, hQS, hNQN,
    h1, h2, h3, h4, h5, h6, h7, hMS, hME, hNot1, hNot2, hNot3, hDisp⟩
  have hB4 := M.ip.bridge_ip_1704_secundum_se_et_medium hIP.2.2.2.1
  have hB5 := M.ip.bridge_ip_1705_per_se_notum_et_actus hIP.2.2.2.2
  have hNeMod : M.q170_a2_modusSecundumSe ≠ M.q170_a2_modusSecundumEffectus := by
    rw [hMS, hME]; intro h; cases h
  exact ⟨hMed, hB4.2, hGen, hB5.2, hIdem, hDiff, hQS, hNQN,
    h1, h2, h3, h4, h5, h6, h7, hNeMod, hNot1, hNot2, hNot3, hDisp⟩

/-! ### Bijective Disputatio Verification, Mutant Refutations & Physics Invariance -/

/--
@provenance st_id="II-II.q170.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Praeceptum", "Decalogus", "VirtusAnnexa", "SecundumSe"]
@english_summary "Certifies full DisputatioSoundness across both bijective articles in ST II-II q. 170 (non-bijective Disputatio articles: none)."
-/
theorem disputatio_all_bijective
    (M : II_II_Q170_DeTemperantiaState) (hB : RespondeoBody M) :
    DisputatioSoundness M ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q170_a1 ∧
    ¬ M.estArticulusNonBijectivus id_II_II_q170_a2 := by
  have d1 := (thm_II_II_q170_a1 M hB).2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
  have d2 := (thm_II_II_q170_a2 M hB).2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
  exact ⟨⟨d1, d2⟩, d1.1, d2.1⟩

/--
@provenance st_id="II-II.q170.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Adulterium", "Gula", "Superbia", "Modestia", "SecundumSe"]
@english_summary "Demonstrates that key doctrinal mutations across ST II-II q. 170 (excluding all temperance precepts from the Decalogue, equating gluttony/all lust with adultery in Decalogue inclusion, fixing variable affirmative temperance usage in the Decalogue, claiming annexed virtues secundum se bear directly on neighbor-love, treating pride as per se nota quoad nos, or treating immodesty as injuring neighbor by act-species) are refuted by RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants (M : II_II_Q170_DeTemperantiaState) :
    (M.q170_a1_nullumPraeceptumTemperantiaeInDecalogo → ¬ RespondeoBody M) ∧
    (M.q170_a1_gulaEtOmnisLuxuriaAequeInDecalogo → ¬ RespondeoBody M) ∧
    (M.q170_a1_affirmativaTemperantiaeFixaInDecalogo → ¬ RespondeoBody M) ∧
    (M.q170_a2_annexaeSecundumSeHabentDirectamHabitudinem → ¬ RespondeoBody M) ∧
    (M.q170_a2_superbiaManifestePerSeNotaQuoadNos → ¬ RespondeoBody M) ∧
    (M.q170_a2_immodestiaLaeditProximumSecundumSpeciem → ¬ RespondeoBody M) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h hB; exact (thm_II_II_q170_a1 M hB).2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q170_a1 M hB).2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q170_a1 M hB).2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q170_a2 M hB).2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q170_a2 M hB).2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 h
  · intro h hB; exact (thm_II_II_q170_a2 M hB).2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 h

/--
@provenance st_id="II-II.q170.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Decalogus", "Caritas", "Adulterium", "SecundumSe"]
@english_summary "Physics-invariance witness (IP-PHYS-1701) confirming that core moral-legal doctrines on the precepts of temperance and its annexed virtues hold identically under both AristotelianPtolemaicCosmology and ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant [C : PhysicalCosmology]
    (M : II_II_Q170_DeTemperantiaState) (hB : RespondeoBody M) :
    (C.elementaQuattuorLocusNat →
      M.q170_a1_adulteriumDirecteLaeditDilectionemProximi ∧
      M.q170_a1_ususTemperantiaeVariaturSecundumTempora ∧
      M.q170_a2_secundumSeNonDirectaHabitudoAdDeumVelProx ∧
      M.q170_a2_secundumEffectusVitiaCausantActusProhibitos) ∧
    (¬ C.elementaQuattuorLocusNat →
      M.q170_a1_adulteriumDirecteLaeditDilectionemProximi ∧
      M.q170_a1_ususTemperantiaeVariaturSecundumTempora ∧
      M.q170_a2_secundumSeNonDirectaHabitudoAdDeumVelProx ∧
      M.q170_a2_secundumEffectusVitiaCausantActusProhibitos) := by
  have h1 := (thm_II_II_q170_a1 M hB).2.2.2.2.2.2.2.2.2.2.2.1
  have h2 := (thm_II_II_q170_a1 M hB).2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have h3 := (thm_II_II_q170_a2 M hB).2.2.2.2.2.2.2.2.2.1
  have h4 := (thm_II_II_q170_a2 M hB).2.2.2.2.2.2.2.2.2.2.1
  exact ⟨fun _ => ⟨h1, h2, h3, h4⟩, fun _ => ⟨h1, h2, h3, h4⟩⟩

end FormalSumma.Adjudicated.II_II_Q170_DeTemperantia
