import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.II_II_Q17_Q20_DeSpe

/-!
@provenance st_id="II-II.q17.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusTheologica", "Beatitudo", "CausaEfficiens", "PerSe", "PerAccidens", "SecundumSe", "Simpliciter", "SecundumQuid", "QuoadNos", "StatusViae", "InVia", "ComprehensorBeatus", "Damnatus", "Habitus", "Motus", "Possibile", "Ratio", "Essentia", "IdemRe", "DifferensRatione", "AnalogiaEntis", "ActusHumanus", "ActusHominis", "ActusPurus", "Conveniens"]
@english_summary "Adjudicated Stage 2 formalization for ST II-II qq. 17-20 (II_II_Q17_Q20_DeSpe, 28 articles): Hope in itself (q. 17), Subject of hope (q. 18), Gift of fear (q. 19), and Despair (q. 20). Integrates ImplicitPremises (IP-0171..IP-0175) without PhysicalCosmology leakage, encodes all 28 Disputatio resolution graphs (including the 7 non-bijective articles q17.a3, q17.a4, q19.a6, q19.a9, q20.a2, q20.a3, q20.a4), and exposes open Prop fields for Ω₀ instantiation and mutant refutation."
-/

namespace FormalSumma.Adjudicated.II_II_Q17_Q20_DeSpe

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q17_Q20_DeSpe

/-! ## Adjudicated Cluster Vocabulary -/

/-- The three theological virtues (`ST II-II, q. 17, aa. 5-8`). -/
inductive GenusVirtutisTheol where
  | fides
  | spes
  | caritas
  deriving DecidableEq, Repr

/-- Order of priority among theological virtues (`ST II-II, q. 17, a. 8`). -/
inductive OrdoVirtutum where
  | ordoGenerationisEtMateriae
  | ordoPerfectionisEtFormae
  deriving DecidableEq, Repr

/-- Candidate appetitive subjects for the virtue of hope (`ST II-II, q. 18, a. 1`). -/
inductive SubiectumAppetitivum where
  | voluntas
  | appetitusIrascibilis
  | appetitusConcupiscibilis
  deriving DecidableEq, Repr

/-- Modes of certainty in cognitive and appetitive powers (`ST II-II, q. 18, a. 4`). -/
inductive ModusCertitudinis where
  | essentialiterInCognoscitiva
  | participativeInAppetitu
  deriving DecidableEq, Repr

/-- Fourfold division of fear in relation to God (`ST II-II, q. 19, aa. 2-8`). -/
inductive SpeciesTimoris where
  | timorMundanus
  | timorServilis
  | timorInitialis
  | timorFilialis
  deriving DecidableEq, Repr

/-- Modes in which fear is the beginning of wisdom (`ST II-II, q. 19, a. 7`). -/
inductive ModusInitiiSapientiae where
  | secundumEssentiamFidei
  | secundumEffectumDispositiveServilis
  | secundumEffectumPrincipiumFilialis
  deriving DecidableEq, Repr

/-- Respectus qualifying lawful hope in man (`ST II-II, q. 17, a. 4`). -/
inductive RespectusSpeiInHomine where
  | utCausaPrimaEfficiens
  | utAgensSecundariumInstrumentale
  deriving DecidableEq, Repr

/-- Respectus qualifying servile fear and charity (`ST II-II, q. 19, aa. 4, 6`). -/
inductive RespectusTimoris where
  | secundumServilitatem
  | secundumSubstantiamPoenae
  deriving DecidableEq, Repr

/-- Respectus comparing gravity of sins against theological virtues (`ST II-II, q. 20, a. 3`). -/
inductive RespectusGravitatis where
  | simpliciterExSpecieObiecti
  | secundumQuidQuoadNosPericulum
  deriving DecidableEq, Repr

/-- Structural loci within an article's Scholastic *Disputatio*. -/
inductive LocusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  | sc1
  | respondeo
  | res1
  | res2
  | res3
  | res4
  | res5
  deriving DecidableEq, Repr

/-- Dialectical relation tagging each many-to-many *Disputatio* edge. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-! ## Canonical Adjudicated State -/

/--
@provenance st_id="II-II.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusTheologica", "Beatitudo", "StatusViae", "SpeciesTimoris", "Habitus"]
@english_summary "Open, universe-free carrier state for cluster II_II_Q17_Q20_DeSpe exposing explicit ImplicitPremises (IP-0171..IP-0175), Kernel interfaces, doctrinal Prop fields for all 28 articles, and the many-to-many Disputatio edge graph."
-/
structure II_II_Q17_Q20_DeSpeState where
  /-- Explicit Scholastic, Aristotelian, and Patristic bridge premises (`IP-0171`..`IP-0175`). -/
  ip : ImplicitPremisesII_II_Q17_Q20_DeSpe

  /-- Kernel structural interfaces. -/
  ontologia                   : OntologiaPrima Unit
  deusUnit                    : Unit
  deusEstActusPurus           : ontologia.gradus deusUnit = .actusPurusDeus
  ordoModalis                 : OrdoModalis
  distInitialisFilialis       : DistinctioReEtRatione SpeciesTimoris
  qualSpesInHomine            : QualifiedPred Unit RespectusSpeiInHomine
  qualTimorServilisBonum      : QualifiedPred Unit RespectusTimoris
  qualTimorServilisCumCaritate : QualifiedPred Unit RespectusTimoris
  qualDesperatioMaxima        : QualifiedPred Unit RespectusGravitatis

  /-- Many-to-many *Disputatio* graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop

  -- Q17 aa. 1-8: Hope considered in itself
  spesEstVirtus                       : Prop
  spesAttingitDeumUtRegulam           : Prop
  habitusSpeiPureExGratia             : Prop
  beatitudoAeternaObiectumProprium    : Prop
  aliaBonaSperanturSecundario         : Prop
  spesAlteriusBeatitudinisAbsolute    : Prop
  spesAlteriusExUnioneAmoris          : Prop
  spesInHomineUtCausaPrimaLicita      : Prop
  spesInHomineUtInstrumentoLicita     : Prop
  causaAuxiliiModusSpei               : CausalitasModus
  spesEstVirtusTheologica             : Prop
  spesEstVirtusMoralis                : Prop
  spesHabetMediumPerSe                : Prop
  spesDistinctaAFideEtCaritate        : Prop
  ratioObiectiVirtutis                : GenusVirtutisTheol → Ratio
  fidesPraeceditSpemSimpliciter       : Prop
  spesPraeceditFidemSimpliciter       : Prop
  spesPraeceditCaritatem              : OrdoVirtutum → Prop
  caritasPraeceditSpem                : OrdoVirtutum → Prop

  -- Q18 aa. 1-4: Subject of hope
  subiectumSpei                       : SubiectumAppetitivum
  spesEstPassioSensibilis             : Prop
  spesInStatusViae                    : StatusViae → Prop
  inBeatisFruitioNonSpes              : Prop
  damnatiScientesImpossibilitatem     : Prop
  certitudoSpeiInViatoribus           : ModusCertitudinis → Prop
  defectusContingitExParteSubiecti    : Prop

  -- Q19 aa. 1-12: Gift of fear
  deusTimeturUtObiectumMalum          : Prop
  deusTimeturUtPrincipiumPoenaeVelSeparationis : Prop
  divisioTimorisConveniens            : Prop
  timorMundanusSemperMalus            : Prop
  timorServilisSubstantialiterBonus   : Prop
  servilitasTimorisEstMala            : Prop
  timorServilisIdemSubstantiaFiliali  : Prop
  timorServilisDistinctusSpecieAFiliali : Prop
  timorServilisRemanetCumCaritate     : QualifiedPred Unit RespectusTimoris → Prop
  timorInitiumSapientiae              : ModusInitiiSapientiae → Prop
  timorInitialisIdemReFiliali         : Prop
  timorInitialisDiffertPerfectione    : Prop
  timorEstDonumSpiritusSancti         : SpeciesTimoris → Prop
  timorFilialisCrescitCumCaritate     : Prop
  timorServilisMinuiturCumCaritate    : Prop
  timorManetInPatria                  : SpeciesTimoris → StatusViae → Prop
  reverentiaInPatriaSineSolicitudine  : Prop
  paupertasSpiritusRespondetTimori    : Prop
  fructusModestiaeEtContinentiae      : Prop

  -- Q20 aa. 1-4: Despair
  desperatioEstPeccatum               : StatusViae → Prop
  desperatioConformisOpinioniFalsae   : Prop
  desperatioSineInfidelitatePossibilis : Prop
  infidelitasIntellectusDesperatioAppetitus : Prop
  infidelitasEtOdiumDeiGravioraSimpliciter : Prop
  desperatioPericulosiorQuoadNos      : Prop
  desperatioOriturExAcedia            : Prop
  desperatioOriturEtiamExLuxuria      : Prop

/-! ## Shared Disputatio Pattern Helpers -/

/-- Standard 3-objection refutation pattern (`RES_1->OBJ_1`, `RES_2->OBJ_2`, `RES_3->OBJ_3`). -/
def disputatio_3obj_refuted (M : II_II_Q17_Q20_DeSpeState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-! ## Article-Level Clauses Composing `RespondeoBody` -/

/-- `II-II.q17.a1`: Hope is a virtue attaining God as supreme rule (`IP-0171`). -/
def clause_q17_a1 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0171_regula_spei_duplex_obiectum_et_ordo_virtutum →
    M.spesEstVirtus ∧ M.spesAttingitDeumUtRegulam ∧ M.habitusSpeiPureExGratia) ∧
  disputatio_3obj_refuted M "II-II.q17.a1"

/-- `II-II.q17.a2`: Eternal happiness is the proper principal object of hope (`IP-0171`). -/
def clause_q17_a2 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0171_regula_spei_duplex_obiectum_et_ordo_virtutum →
    M.beatitudoAeternaObiectumProprium ∧ M.aliaBonaSperanturSecundario) ∧
  disputatio_3obj_refuted M "II-II.q17.a2"

/-- `II-II.q17.a3` [NON-BIJ]: Hoping for another's beatitude presupposes the union of love (`IP-0171`). -/
def clause_q17_a3 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0171_regula_spei_duplex_obiectum_et_ordo_virtutum →
    ¬ M.spesAlteriusBeatitudinisAbsolute ∧ M.spesAlteriusExUnioneAmoris) ∧
  M.disputatioEdge ⟨"II-II.q17.a3"⟩ .respondeo .obj1 .directRespondeo ∧
  M.disputatioEdge ⟨"II-II.q17.a3"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"II-II.q17.a3"⟩ .respondeo .obj3 .directRespondeo

/-- `II-II.q17.a4` [NON-BIJ]: Lawful to hope in man only *secundum quid* as ministerial instrument (`IP-0171`). -/
def clause_q17_a4 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0171_regula_spei_duplex_obiectum_et_ordo_virtutum →
    ¬ M.spesInHomineUtCausaPrimaLicita ∧
    M.spesInHomineUtInstrumentoLicita ∧
    M.causaAuxiliiModusSpei = .perSe ∧
    ¬ M.qualSpesInHomine.simpliciter () ∧
    ¬ M.qualSpesInHomine.secundumQuid .utCausaPrimaEfficiens () ∧
    M.qualSpesInHomine.secundumQuid .utAgensSecundariumInstrumentale ()) ∧
  M.disputatioEdge ⟨"II-II.q17.a4"⟩ .respondeo .obj1 .directRespondeo ∧
  M.disputatioEdge ⟨"II-II.q17.a4"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"II-II.q17.a4"⟩ .respondeo .obj3 .directRespondeo

/-- `II-II.q17.a5`: Hope is a theological virtue (`IP-0171`). -/
def clause_q17_a5 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0171_regula_spei_duplex_obiectum_et_ordo_virtutum →
    M.spesEstVirtusTheologica ∧ ¬ M.spesEstVirtusMoralis ∧ ¬ M.spesHabetMediumPerSe) ∧
  M.disputatioEdge ⟨"II-II.q17.a5"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q17.a5"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"II-II.q17.a5"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q17.a5"⟩ .res4 .obj4 .refutedPremise

/-- `II-II.q17.a6`: Hope is specifically distinct from faith and charity (`IP-0171`). -/
def clause_q17_a6 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0171_regula_spei_duplex_obiectum_et_ordo_virtutum →
    M.spesDistinctaAFideEtCaritate ∧
    M.ratioObiectiVirtutis .spes ≠ M.ratioObiectiVirtutis .fides ∧
    M.ratioObiectiVirtutis .spes ≠ M.ratioObiectiVirtutis .caritas ∧
    M.ratioObiectiVirtutis .fides ≠ M.ratioObiectiVirtutis .caritas) ∧
  disputatio_3obj_refuted M "II-II.q17.a6"

/-- `II-II.q17.a7`: Faith precedes hope *simpliciter* (`IP-0171`). -/
def clause_q17_a7 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0171_regula_spei_duplex_obiectum_et_ordo_virtutum →
    M.fidesPraeceditSpemSimpliciter ∧ ¬ M.spesPraeceditFidemSimpliciter) ∧
  disputatio_3obj_refuted M "II-II.q17.a7"

/-- `II-II.q17.a8`: Hope precedes charity in generation; charity precedes hope in perfection (`IP-0171`). -/
def clause_q17_a8 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0171_regula_spei_duplex_obiectum_et_ordo_virtutum →
    M.spesPraeceditCaritatem .ordoGenerationisEtMateriae ∧
    ¬ M.spesPraeceditCaritatem .ordoPerfectionisEtFormae ∧
    M.caritasPraeceditSpem .ordoPerfectionisEtFormae ∧
    ¬ M.caritasPraeceditSpem .ordoGenerationisEtMateriae) ∧
  disputatio_3obj_refuted M "II-II.q17.a8"

/-- `II-II.q18.a1`: Hope resides in the will (*voluntas*), not the sensitive irascible power (`IP-0172`). -/
def clause_q18_a1 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0172_subiectum_voluntatis_status_viae_et_certitudo_participata →
    M.subiectumSpei = .voluntas ∧ ¬ M.spesEstPassioSensibilis) ∧
  disputatio_3obj_refuted M "II-II.q18.a1"

/-- `II-II.q18.a2`: Hope is voided in the blessed (*comprehensorBeatus*) (`IP-0172`). -/
def clause_q18_a2 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0172_subiectum_voluntatis_status_viae_et_certitudo_participata →
    ¬ M.spesInStatusViae .comprehensorBeatus ∧ M.inBeatisFruitioNonSpes) ∧
  M.disputatioEdge ⟨"II-II.q18.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q18.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"II-II.q18.a2"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q18.a2"⟩ .res4 .obj4 .refutedPremise

/-- `II-II.q18.a3`: Hope is not in the damned, but belongs to wayfarers (`IP-0172`). -/
def clause_q18_a3 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0172_subiectum_voluntatis_status_viae_et_certitudo_participata →
    ¬ M.spesInStatusViae .damnatus ∧
    M.spesInStatusViae .inVia ∧
    M.damnatiScientesImpossibilitatem) ∧
  disputatio_3obj_refuted M "II-II.q18.a3"

/-- `II-II.q18.a4`: Wayfarer hope has certainty *participative* from faith (`IP-0172`). -/
def clause_q18_a4 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0172_subiectum_voluntatis_status_viae_et_certitudo_participata →
    M.certitudoSpeiInViatoribus .participativeInAppetitu ∧
    ¬ M.certitudoSpeiInViatoribus .essentialiterInCognoscitiva ∧
    M.defectusContingitExParteSubiecti) ∧
  disputatio_3obj_refuted M "II-II.q18.a4"

/-- `II-II.q19.a1`: God can be feared as source of just punishment or term of separation (`IP-0173`). -/
def clause_q19_a1 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0173_diversificatio_timoris_servilitas_et_identitas_filialis →
    ¬ M.deusTimeturUtObiectumMalum ∧ M.deusTimeturUtPrincipiumPoenaeVelSeparationis) ∧
  disputatio_3obj_refuted M "II-II.q19.a1"

/-- `II-II.q19.a2`: Fear is fittingly divided into filial, initial, servile, and worldly (`IP-0173`). -/
def clause_q19_a2 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0173_diversificatio_timoris_servilitas_et_identitas_filialis →
    M.ordoModalis.conveniens M.divisioTimorisConveniens ∧ M.divisioTimorisConveniens) ∧
  M.disputatioEdge ⟨"II-II.q19.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q19.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q19.a2"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q19.a2"⟩ .res4 .obj4 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q19.a2"⟩ .res5 .obj5 .refutedPremise

/-- `II-II.q19.a3`: Worldly fear is always evil (`IP-0173`). -/
def clause_q19_a3 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0173_diversificatio_timoris_servilitas_et_identitas_filialis →
    M.timorMundanusSemperMalus) ∧
  disputatio_3obj_refuted M "II-II.q19.a3"

/-- `II-II.q19.a4`: Servile fear is substantially good while its servility is evil (`IP-0173`). -/
def clause_q19_a4 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0173_diversificatio_timoris_servilitas_et_identitas_filialis →
    M.timorServilisSubstantialiterBonus ∧
    M.servilitasTimorisEstMala ∧
    ¬ M.qualTimorServilisBonum.simpliciter () ∧
    M.qualTimorServilisBonum.secundumQuid .secundumSubstantiamPoenae () ∧
    ¬ M.qualTimorServilisBonum.secundumQuid .secundumServilitatem ()) ∧
  disputatio_3obj_refuted M "II-II.q19.a4"

/-- `II-II.q19.a5`: Servile fear differs specifically and substantially from filial fear (`IP-0173`). -/
def clause_q19_a5 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0173_diversificatio_timoris_servilitas_et_identitas_filialis →
    ¬ M.timorServilisIdemSubstantiaFiliali ∧ M.timorServilisDistinctusSpecieAFiliali) ∧
  disputatio_3obj_refuted M "II-II.q19.a5"

/-- `II-II.q19.a6` [NON-BIJ]: Servile fear departs as servile yet remains in substance with charity (`IP-0173`). -/
def clause_q19_a6 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0173_diversificatio_timoris_servilitas_et_identitas_filialis →
    ¬ M.qualTimorServilisCumCaritate.simpliciter () ∧
    ¬ M.qualTimorServilisCumCaritate.secundumQuid .secundumServilitatem () ∧
    M.qualTimorServilisCumCaritate.secundumQuid .secundumSubstantiamPoenae () ∧
    M.timorServilisRemanetCumCaritate M.qualTimorServilisCumCaritate) ∧
  M.disputatioEdge ⟨"II-II.q19.a6"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q19.a6"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"II-II.q19.a6"⟩ .respondeo .obj3 .directRespondeo

/-- `II-II.q19.a7`: Fear is the beginning of wisdom in effect (dispositively and principially) (`IP-0174`). -/
def clause_q19_a7 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0174_donum_timoris_initium_sapientiae_et_reverentia_patriae →
    ¬ M.timorInitiumSapientiae .secundumEssentiamFidei ∧
    M.timorInitiumSapientiae .secundumEffectumDispositiveServilis ∧
    M.timorInitiumSapientiae .secundumEffectumPrincipiumFilialis) ∧
  M.disputatioEdge ⟨"II-II.q19.a7"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q19.a7"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q19.a7"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `II-II.q19.a8`: Initial fear is substantially identical (*IdemRe*) to filial fear (`IP-0173`). -/
def clause_q19_a8 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0173_diversificatio_timoris_servilitas_et_identitas_filialis →
    M.timorInitialisIdemReFiliali ∧
    M.timorInitialisDiffertPerfectione ∧
    M.distInitialisFilialis.idemRe .timorFilialis .timorInitialis ∧
    M.distInitialisFilialis.differensRatione .timorFilialis .timorInitialis) ∧
  M.disputatioEdge ⟨"II-II.q19.a8"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"II-II.q19.a8"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q19.a8"⟩ .res3 .obj3 .refutedPremise

/-- `II-II.q19.a9` [NON-BIJ]: Filial fear is a Gift of the Holy Spirit (`IP-0174`). -/
def clause_q19_a9 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0174_donum_timoris_initium_sapientiae_et_reverentia_patriae →
    M.timorEstDonumSpiritusSancti .timorFilialis ∧
    ¬ M.timorEstDonumSpiritusSancti .timorServilis ∧
    ¬ M.timorEstDonumSpiritusSancti .timorMundanus) ∧
  M.disputatioEdge ⟨"II-II.q19.a9"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q19.a9"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q19.a9"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q19.a9"⟩ .res4 .obj4 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q19.a9"⟩ .respondeo .obj5 .directRespondeo

/-- `II-II.q19.a10`: Filial fear increases while servile fear decreases as charity grows (`IP-0173`). -/
def clause_q19_a10 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0173_diversificatio_timoris_servilitas_et_identitas_filialis →
    M.timorFilialisCrescitCumCaritate ∧ M.timorServilisMinuiturCumCaritate) ∧
  disputatio_3obj_refuted M "II-II.q19.a10"

/-- `II-II.q19.a11`: Filial reverence remains in heaven; servile fear ceases (`IP-0174`). -/
def clause_q19_a11 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0174_donum_timoris_initium_sapientiae_et_reverentia_patriae →
    M.timorManetInPatria .timorFilialis .comprehensorBeatus ∧
    ¬ M.timorManetInPatria .timorServilis .comprehensorBeatus ∧
    M.reverentiaInPatriaSineSolicitudine) ∧
  disputatio_3obj_refuted M "II-II.q19.a11"

/-- `II-II.q19.a12`: Poverty of spirit is the beatitude corresponding to the gift of fear (`IP-0174`). -/
def clause_q19_a12 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0174_donum_timoris_initium_sapientiae_et_reverentia_patriae →
    M.paupertasSpiritusRespondetTimori ∧ M.fructusModestiaeEtContinentiae) ∧
  M.disputatioEdge ⟨"II-II.q19.a12"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q19.a12"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q19.a12"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q19.a12"⟩ .res4 .obj4 .refutedPremise

/-- `II-II.q20.a1`: Despair in wayfarers is a sin conforming to false opinion about God (`IP-0175`). -/
def clause_q20_a1 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0175_desperatio_analogia_appetitui_separabilitas_et_gravitas →
    M.desperatioEstPeccatum .inVia ∧
    ¬ M.desperatioEstPeccatum .damnatus ∧
    M.desperatioConformisOpinioniFalsae) ∧
  disputatio_3obj_refuted M "II-II.q20.a1"

/-- `II-II.q20.a2` [NON-BIJ]: Despair can exist without unbelief (*infidelitas*) (`IP-0175`). -/
def clause_q20_a2 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0175_desperatio_analogia_appetitui_separabilitas_et_gravitas →
    M.desperatioSineInfidelitatePossibilis ∧ M.infidelitasIntellectusDesperatioAppetitus) ∧
  M.disputatioEdge ⟨"II-II.q20.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q20.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q20.a2"⟩ .respondeo .obj3 .directRespondeo

/-- `II-II.q20.a3` [NON-BIJ]: Unbelief and hatred of God are graver *simpliciter*; despair is more dangerous *quoad nos* (`IP-0175`). -/
def clause_q20_a3 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0175_desperatio_analogia_appetitui_separabilitas_et_gravitas →
    M.infidelitasEtOdiumDeiGravioraSimpliciter ∧
    M.desperatioPericulosiorQuoadNos ∧
    ¬ M.qualDesperatioMaxima.simpliciter () ∧
    ¬ M.qualDesperatioMaxima.secundumQuid .simpliciterExSpecieObiecti () ∧
    M.qualDesperatioMaxima.secundumQuid .secundumQuidQuoadNosPericulum ()) ∧
  M.disputatioEdge ⟨"II-II.q20.a3"⟩ .respondeo .obj1 .directRespondeo ∧
  M.disputatioEdge ⟨"II-II.q20.a3"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"II-II.q20.a3"⟩ .respondeo .obj3 .directRespondeo

/-- `II-II.q20.a4` [NON-BIJ]: Despair arises specially from sloth (*acedia*) and also from lust (`IP-0175`). -/
def clause_q20_a4 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  (M.ip.ip_0175_desperatio_analogia_appetitui_separabilitas_et_gravitas →
    M.desperatioOriturExAcedia ∧ M.desperatioOriturEtiamExLuxuria) ∧
  M.disputatioEdge ⟨"II-II.q20.a4"⟩ .respondeo .obj1 .directRespondeo ∧
  M.disputatioEdge ⟨"II-II.q20.a4"⟩ .res1 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q20.a4"⟩ .res2 .obj3 .refutedPremise

/-! ## Master Cluster Body (`RespondeoBody`) -/

/-- Question 17 sub-conjunction (`II-II.q17.a1` – `II-II.q17.a8`). -/
def RespondeoBodyQ17 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  clause_q17_a1 M ∧ clause_q17_a2 M ∧ clause_q17_a3 M ∧ clause_q17_a4 M ∧
  clause_q17_a5 M ∧ clause_q17_a6 M ∧ clause_q17_a7 M ∧ clause_q17_a8 M

/-- Question 18 sub-conjunction (`II-II.q18.a1` – `II-II.q18.a4`). -/
def RespondeoBodyQ18 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  clause_q18_a1 M ∧ clause_q18_a2 M ∧ clause_q18_a3 M ∧ clause_q18_a4 M

/-- Question 19 sub-conjunction (`II-II.q19.a1` – `II-II.q19.a12`). -/
def RespondeoBodyQ19 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  clause_q19_a1 M ∧ clause_q19_a2 M ∧ clause_q19_a3 M ∧ clause_q19_a4 M ∧
  clause_q19_a5 M ∧ clause_q19_a6 M ∧ clause_q19_a7 M ∧ clause_q19_a8 M ∧
  clause_q19_a9 M ∧ clause_q19_a10 M ∧ clause_q19_a11 M ∧ clause_q19_a12 M

/-- Question 20 sub-conjunction (`II-II.q20.a1` – `II-II.q20.a4`). -/
def RespondeoBodyQ20 (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  clause_q20_a1 M ∧ clause_q20_a2 M ∧ clause_q20_a3 M ∧ clause_q20_a4 M

/--
@provenance st_id="II-II.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusTheologica", "Beatitudo", "StatusViae", "Habitus", "Ratio"]
@english_summary "Restrictive conjunction encoding all core Aquinas doctrines across all 28 articles of ST II-II qq. 17-20, explicitly integrating IP-0171..IP-0175 and all bijective and non-bijective Disputatio graphs so flipping any doctrinal thesis yields a counterfeit-satisfiable mutant."
-/
def RespondeoBody (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  allNonPhysicalIP M.ip ∧
  RespondeoBodyQ17 M ∧
  RespondeoBodyQ18 M ∧
  RespondeoBodyQ19 M ∧
  RespondeoBodyQ20 M

/-! ## Question 17: De spe (`II-II.q17.a1` – `II-II.q17.a8`) -/

/--
@provenance st_id="II-II.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Habitus", "Motus"]
@english_summary "Hope is a true virtue because by leaning on divine assistance it attains God as the supreme rule and measure of human acts, and its habit is infused by grace alone. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q17_a1 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.spesEstVirtus ∧
    M.spesAttingitDeumUtRegulam ∧
    M.habitusSpeiPureExGratia ∧
    disputatio_3obj_refuted M "II-II.q17.a1" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.1
  have ⟨hVirt, hReg, hGrat⟩ := hCore hIP
  exact ⟨hVirt, hReg, hGrat, hDisp⟩

/--
@provenance st_id="II-II.q17.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "CausaEfficiens", "Essentia"]
@english_summary "Eternal happiness (Beatitudo aeterna) is the proper and principal object of hope proportionate to the infinite power of God, while other goods are hoped for only secondarily in reference to beatitude. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q17_a2 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.beatitudoAeternaObiectumProprium ∧
    M.aliaBonaSperanturSecundario ∧
    disputatio_3obj_refuted M "II-II.q17.a2" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.1
  have ⟨hBeat, hSec⟩ := hCore hIP
  exact ⟨hBeat, hSec, hDisp⟩

/--
@provenance st_id="II-II.q17.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Motus", "Virtus"]
@english_summary "Absolutely speaking, hope regards one's own arduous good; yet presupposing the union of love (charity), one may hope for another's eternal happiness by the same virtue of hope. Non-bijective Disputatio: 0 RES, all 3 OBJ resolved directly in the Respondeo. [DirectResp:OBJ_1,OBJ_2,OBJ_3]"
-/
theorem thm_II_II_q17_a3 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    ¬ M.spesAlteriusBeatitudinisAbsolute ∧
    M.spesAlteriusExUnioneAmoris ∧
    M.disputatioEdge ⟨"II-II.q17.a3"⟩ .respondeo .obj1 .directRespondeo ∧
    M.disputatioEdge ⟨"II-II.q17.a3"⟩ .respondeo .obj2 .directRespondeo ∧
    M.disputatioEdge ⟨"II-II.q17.a3"⟩ .respondeo .obj3 .directRespondeo := by
  have hIP := hB.1.1
  have ⟨hCore, hD1, hD2, hD3⟩ := hB.2.1.2.2.1
  have ⟨hNAbs, hUnion⟩ := hCore hIP
  exact ⟨hNAbs, hUnion, hD1, hD2, hD3⟩

/--
@provenance st_id="II-II.q17.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CausaEfficiens", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "ActusPurus"]
@english_summary "It is unlawful to hope in man as first efficient cause leading to beatitude, yet lawful secundum quid to hope in man or the saints as secondary instrumental causes under God (ActusPurus). Non-bijective Disputatio: 0 RES, all 3 OBJ resolved directly in the Respondeo. [DirectResp:OBJ_1,OBJ_2,OBJ_3]"
-/
theorem thm_II_II_q17_a4 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (M.ontologia.esseIdemCumEssentia M.deusUnit ∧
      ¬ M.ontologia.habetPotentiamPass M.deusUnit ∧
      ¬ M.ontologia.materiaPrima M.deusUnit) ∧
    ¬ M.spesInHomineUtCausaPrimaLicita ∧
    M.spesInHomineUtInstrumentoLicita ∧
    M.causaAuxiliiModusSpei = .perSe ∧
    ¬ M.qualSpesInHomine.simpliciter () ∧
    ¬ M.qualSpesInHomine.secundumQuid .utCausaPrimaEfficiens () ∧
    M.qualSpesInHomine.secundumQuid .utAgensSecundariumInstrumentale () ∧
    M.disputatioEdge ⟨"II-II.q17.a4"⟩ .respondeo .obj1 .directRespondeo ∧
    M.disputatioEdge ⟨"II-II.q17.a4"⟩ .respondeo .obj2 .directRespondeo ∧
    M.disputatioEdge ⟨"II-II.q17.a4"⟩ .respondeo .obj3 .directRespondeo := by
  have hIP := hB.1.1
  have ⟨hSep, hGod⟩ := M.ip.bridge_ip_0171_regula_et_causa_auxilii hIP
  have hActus := hGod M.ontologia M.deusUnit M.deusEstActusPurus
  have ⟨hCore, hD1, hD2, hD3⟩ := hB.2.1.2.2.2.1
  have ⟨hNP, hInst, hMod, hNSimp, hNPrima, hSecInst⟩ := hCore hIP
  exact ⟨hSep, hActus, hNP, hInst, hMod, hNSimp, hNPrima, hSecInst, hD1, hD2, hD3⟩

/--
@provenance st_id="II-II.q17.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusTheologica", "Virtus", "CausaEfficiens", "PerSe"]
@english_summary "Because hope attains God as its first efficient cause and last final cause, hope is a theological virtue rather than a moral virtue, and has no mean per se on the part of God. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_II_II_q17_a5 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.spesEstVirtusTheologica ∧
    ¬ M.spesEstVirtusMoralis ∧
    ¬ M.spesHabetMediumPerSe ∧
    M.disputatioEdge ⟨"II-II.q17.a5"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q17.a5"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"II-II.q17.a5"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q17.a5"⟩ .res4 .obj4 .refutedPremise := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.1.2.2.2.2.1
  have ⟨hTheol, hNMor, hNMed⟩ := hCore hIP
  exact ⟨hTheol, hNMor, hNMed, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="II-II.q17.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusTheologica", "Ratio", "Habitus"]
@english_summary "Hope is distinct from faith and charity by the formal ratio of its object: charity adheres to God for His own sake, faith as source of truth, and hope as source of perfect goodness and beatitude. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q17_a6 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.spesDistinctaAFideEtCaritate ∧
    M.ratioObiectiVirtutis .spes ≠ M.ratioObiectiVirtutis .fides ∧
    M.ratioObiectiVirtutis .spes ≠ M.ratioObiectiVirtutis .caritas ∧
    M.ratioObiectiVirtutis .fides ≠ M.ratioObiectiVirtutis .caritas ∧
    disputatio_3obj_refuted M "II-II.q17.a6" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.2.2.1
  have ⟨hDist, hSF, hSC, hFC⟩ := hCore hIP
  exact ⟨hDist, hSF, hSC, hFC, hDisp⟩

/--
@provenance st_id="II-II.q17.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "Possibile", "Beatitudo"]
@english_summary "Absolutely speaking, faith precedes hope because faith proposes both eternal happiness and divine assistance as possible objects of hope. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q17_a7 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.fidesPraeceditSpemSimpliciter ∧
    ¬ M.spesPraeceditFidemSimpliciter ∧
    disputatio_3obj_refuted M "II-II.q17.a7" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.2.2.2.1
  have ⟨hFid, hNSpes⟩ := hCore hIP
  exact ⟨hFid, hNSpes, hDisp⟩

/--
@provenance st_id="II-II.q17.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusTheologica", "Motus", "Natura"]
@english_summary "In the order of generation and matter, hope precedes charity as disposing imperfect love; in the order of perfection and form, charity naturally precedes and perfects hope. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q17_a8 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.spesPraeceditCaritatem .ordoGenerationisEtMateriae ∧
    ¬ M.spesPraeceditCaritatem .ordoPerfectionisEtFormae ∧
    M.caritasPraeceditSpem .ordoPerfectionisEtFormae ∧
    ¬ M.caritasPraeceditSpem .ordoGenerationisEtMateriae ∧
    disputatio_3obj_refuted M "II-II.q17.a8" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.2.2.2.2
  have ⟨hSG, hNSP, hCP, hNCG⟩ := hCore hIP
  exact ⟨hSG, hNSP, hCP, hNCG, hDisp⟩

/-! ## Question 18: De subiecto spei (`II-II.q18.a1` – `II-II.q18.a4`) -/

/--
@provenance st_id="II-II.q18.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Motus", "VirtusTheologica"]
@english_summary "The virtue of hope resides in the rational appetite (voluntas) as its subject, not in the lower sensitive irascible appetite, because its object is a superintelligible divine good. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q18_a1 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.subiectumSpei = .voluntas ∧
    M.subiectumSpei ≠ .appetitusIrascibilis ∧
    ¬ M.spesEstPassioSensibilis ∧
    disputatio_3obj_refuted M "II-II.q18.a1" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.1
  have ⟨hSub, hNPass⟩ := hCore hIP
  refine ⟨hSub, ?_, hNPass, hDisp⟩
  rw [hSub]
  decide

/--
@provenance st_id="II-II.q18.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["StatusViae", "InVia", "ComprehensorBeatus", "Beatitudo", "Possibile"]
@english_summary "Because hope essentially targets an unpossessed future good, hope is voided in the blessed (comprehensorBeatus) where eternal beatitude is present in enjoyment (fruitio). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_II_II_q18_a2 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    ¬ M.spesInStatusViae .comprehensorBeatus ∧
    M.inBeatisFruitioNonSpes ∧
    M.disputatioEdge ⟨"II-II.q18.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q18.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"II-II.q18.a2"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q18.a2"⟩ .res4 .obj4 .refutedPremise := by
  have hIP := hB.1.2.1
  have hSep := (M.ip.bridge_ip_0172_status_viae_et_possibile hIP).1.1
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.2.1.2.1
  have ⟨hNBeati, hFruitio⟩ := hCore hIP
  exact ⟨hSep, hNBeati, hFruitio, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="II-II.q18.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["StatusViae", "InVia", "Damnatus", "Possibile", "Beatitudo"]
@english_summary "Hope cannot exist in the damned (damnatus) because they know the impossibility of escaping damnation and cannot apprehend beatitude as a possible good, whereas hope belongs to wayfarers (inVia). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q18_a3 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.damnatus) ∧
    ¬ M.spesInStatusViae .damnatus ∧
    M.spesInStatusViae .inVia ∧
    M.damnatiScientesImpossibilitatem ∧
    disputatio_3obj_refuted M "II-II.q18.a3" := by
  have hIP := hB.1.2.1
  have hSep := (M.ip.bridge_ip_0172_status_viae_et_possibile hIP).1.2
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.1
  have ⟨hNDam, hInVia, hSc⟩ := hCore hIP
  exact ⟨hSep, hNDam, hInVia, hSc, hDisp⟩

/--
@provenance st_id="II-II.q18.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Motus", "Natura"]
@english_summary "Wayfarer hope possesses certainty by participation (participative) from the certainty of faith leaning on divine omnipotence and mercy, though failure can occur ex parte subiecti through sin. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q18_a4 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.certitudoSpeiInViatoribus .participativeInAppetitu ∧
    ¬ M.certitudoSpeiInViatoribus .essentialiterInCognoscitiva ∧
    M.defectusContingitExParteSubiecti ∧
    disputatio_3obj_refuted M "II-II.q18.a4" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2
  have ⟨hPart, hNEss, hDef⟩ := hCore hIP
  exact ⟨hPart, hNEss, hDef, hDisp⟩

/-! ## Question 19: De dono timoris (`II-II.q19.a1` – `II-II.q19.a12`) -/

/--
@provenance st_id="II-II.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "SecundumQuid", "Simpliciter"]
@english_summary "God cannot be feared as the evil shunned itself, since He is goodness itself, yet God can and ought to be feared as that from which just punishment may come or from whom separation by fault is feared. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q19_a1 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    ¬ M.deusTimeturUtObiectumMalum ∧
    M.deusTimeturUtPrincipiumPoenaeVelSeparationis ∧
    disputatio_3obj_refuted M "II-II.q19.a1" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.1
  have ⟨hNMal, hPrin⟩ := hCore hIP
  exact ⟨hNMal, hPrin, hDisp⟩

/--
@provenance st_id="II-II.q19.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Possibile", "Ratio"]
@english_summary "Fear considered in relation to turning toward or away from God is fittingly (conveniens) divided into worldly, servile, initial, and filial fear. [RES_1..RES_5->OBJ_1..OBJ_5:REFUTED_PREMISE]"
-/
theorem thm_II_II_q19_a2 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.divisioTimorisConveniens ∧
    M.ordoModalis.possibile M.divisioTimorisConveniens ∧
    M.divisioTimorisConveniens ∧
    M.disputatioEdge ⟨"II-II.q19.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q19.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q19.a2"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q19.a2"⟩ .res4 .obj4 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q19.a2"⟩ .res5 .obj5 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4, hR5⟩ := hB.2.2.2.1.2.1
  have ⟨hConv, hDiv⟩ := hCore hIP
  have hPoss := M.ordoModalis.conv_impl_poss M.divisioTimorisConveniens hConv
  exact ⟨hConv, hPoss, hDiv, hR1, hR2, hR3, hR4, hR5⟩

/--
@provenance st_id="II-II.q19.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Habitus", "Ratio"]
@english_summary "Because moral movements are specified by their end, worldly fear—arising from worldly love that treats the world as final end—is always evil. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q19_a3 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.timorMundanusSemperMalus ∧
    disputatio_3obj_refuted M "II-II.q19.a3" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.2.2.1
  exact ⟨hCore hIP, hDisp⟩

/--
@provenance st_id="II-II.q19.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Habitus"]
@english_summary "Servile fear is substantially good (secundum quid insofar as its object is punishment ordered against sin), whereas its servility—fearing punishment as primary evil contrary to charity—is evil. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q19_a4 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.timorServilisSubstantialiterBonus ∧
    M.servilitasTimorisEstMala ∧
    ¬ M.qualTimorServilisBonum.simpliciter () ∧
    M.qualTimorServilisBonum.secundumQuid .secundumSubstantiamPoenae () ∧
    ¬ M.qualTimorServilisBonum.secundumQuid .secundumServilitatem () ∧
    disputatio_3obj_refuted M "II-II.q19.a4" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.2.2.2.1
  have ⟨hSub, hServ, hNS, hSec, hNServ⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0173_timor_distinctio_et_secundum_quid hIP).2
    M.qualTimorServilisBonum () .secundumSubstantiamPoenae hNS hSec
  exact ⟨hSub, hServ, hDist.1, hDist.2, hNServ, hDisp⟩

/--
@provenance st_id="II-II.q19.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Motus", "Ratio"]
@english_summary "Because acts and habits are diversified by their objects, servile fear (which flees punishment) and filial fear (which flees fault and separation from God) differ specifically and are not substantially the same. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q19_a5 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    ¬ M.timorServilisIdemSubstantiaFiliali ∧
    M.timorServilisDistinctusSpecieAFiliali ∧
    disputatio_3obj_refuted M "II-II.q19.a5" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.2.2.2.2.1
  have ⟨hNId, hSpec⟩ := hCore hIP
  exact ⟨hNId, hSpec, hDisp⟩

/--
@provenance st_id="II-II.q19.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid"]
@english_summary "Fear considered as servile does not remain with charity, whereas the substance of servile fear (fear of punishment compatible with loving God as end) can remain with charity. Non-bijective Disputatio: 1 RES (RES_1->OBJ_1), while OBJ_2 and OBJ_3 are answered directly in the Respondeo. [RES_1->OBJ_1:REFUTED_PREMISE; DirectResp:OBJ_2,OBJ_3]"
-/
theorem thm_II_II_q19_a6 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    ¬ M.qualTimorServilisCumCaritate.simpliciter () ∧
    ¬ M.qualTimorServilisCumCaritate.secundumQuid .secundumServilitatem () ∧
    M.qualTimorServilisCumCaritate.secundumQuid .secundumSubstantiamPoenae () ∧
    M.timorServilisRemanetCumCaritate M.qualTimorServilisCumCaritate ∧
    M.disputatioEdge ⟨"II-II.q19.a6"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q19.a6"⟩ .respondeo .obj2 .directRespondeo ∧
    M.disputatioEdge ⟨"II-II.q19.a6"⟩ .respondeo .obj3 .directRespondeo := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hD2, hD3⟩ := hB.2.2.2.1.2.2.2.2.2.1
  have ⟨hNS, hNServ, hSec, hRem⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0173_timor_distinctio_et_secundum_quid hIP).2
    M.qualTimorServilisCumCaritate () .secundumSubstantiamPoenae hNS hSec
  exact ⟨hDist.1, hNServ, hDist.2, hRem, hR1, hD2, hD3⟩

/--
@provenance st_id="II-II.q19.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Essentia", "SecundumQuid", "Ratio"]
@english_summary "Faith is the beginning of wisdom as to essence, whereas fear is the beginning of wisdom as to its effect—servile fear dispositively from without and filial fear as first effect submitting man to God. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_II_II_q19_a7 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    ¬ M.timorInitiumSapientiae .secundumEssentiamFidei ∧
    M.timorInitiumSapientiae .secundumEffectumDispositiveServilis ∧
    M.timorInitiumSapientiae .secundumEffectumPrincipiumFilialis ∧
    M.disputatioEdge ⟨"II-II.q19.a7"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q19.a7"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q19.a7"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.1.2.2.2.2.2.2.1
  have ⟨hNEss, hDisp, hPrin⟩ := hCore hIP
  exact ⟨hNEss, hDisp, hPrin, hR1, hR2, hR3⟩

/--
@provenance st_id="II-II.q19.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IdemRe", "DifferensRatione", "Essentia"]
@english_summary "Initial fear does not differ essentially or substantially from filial fear (idemRe), differing only as imperfect from perfect charity (differensRatione). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q19_a8 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.timorInitialisIdemReFiliali ∧
    M.timorInitialisDiffertPerfectione ∧
    M.distInitialisFilialis.idemRe .timorFilialis .timorInitialis ∧
    M.distInitialisFilialis.differensRatione .timorFilialis .timorInitialis ∧
    M.disputatioEdge ⟨"II-II.q19.a8"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"II-II.q19.a8"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q19.a8"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.1.2.2.2.2.2.2.2.1
  have ⟨hId, hPerf, hDId, hDDiff⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0173_timor_distinctio_et_secundum_quid hIP).1
    M.distInitialisFilialis .timorFilialis .timorInitialis hDId hDDiff
  exact ⟨hId, hPerf, hDist.1, hDist.2, hR1, hR2, hR3⟩

/--
@provenance st_id="II-II.q19.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Motus", "ActusHumanus", "ActusHominis"]
@english_summary "Filial or chaste fear is a Gift of the Holy Spirit rendering the soul non-resistant and amenable to divine motion, whereas worldly and servile fear are not among the seven Gifts. Non-bijective Disputatio: 4 RES (RES_1..RES_4->OBJ_1..OBJ_4), while OBJ_5 is resolved directly in the Respondeo. [RES_1..RES_4->OBJ_1..OBJ_4:REFUTED_PREMISE; DirectResp:OBJ_5]"
-/
theorem thm_II_II_q19_a9 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    M.timorEstDonumSpiritusSancti .timorFilialis ∧
    ¬ M.timorEstDonumSpiritusSancti .timorServilis ∧
    ¬ M.timorEstDonumSpiritusSancti .timorMundanus ∧
    M.disputatioEdge ⟨"II-II.q19.a9"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q19.a9"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q19.a9"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q19.a9"⟩ .res4 .obj4 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q19.a9"⟩ .respondeo .obj5 .directRespondeo := by
  have hIP := hB.1.2.2.2.1
  have hAct := (M.ip.bridge_ip_0174_instinctus_et_patria hIP).1
  have ⟨hCore, hR1, hR2, hR3, hR4, hD5⟩ := hB.2.2.2.1.2.2.2.2.2.2.2.2.1
  have ⟨hFil, hNServ, hNMund⟩ := hCore hIP
  exact ⟨hAct, hFil, hNServ, hNMund, hR1, hR2, hR3, hR4, hD5⟩

/--
@provenance st_id="II-II.q19.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusTheologica", "Habitus"]
@english_summary "As charity increases, filial fear increases (since greater love brings greater fear of offending God), whereas servile fear decreases as self-regard diminishes. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q19_a10 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.timorFilialisCrescitCumCaritate ∧
    M.timorServilisMinuiturCumCaritate ∧
    disputatio_3obj_refuted M "II-II.q19.a10" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.2.2.2.2.2.2.2.2.2.1
  have ⟨hFil, hServ⟩ := hCore hIP
  exact ⟨hFil, hServ, hDisp⟩

/--
@provenance st_id="II-II.q19.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["StatusViae", "ComprehensorBeatus", "Damnatus", "Beatitudo"]
@english_summary "Servile fear of punishment is wholly excluded from heaven, whereas filial fear remains in the blessed (comprehensorBeatus) perfected as reverential awe and wonder without anxiety. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q19_a11 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    (StatusViae.comprehensorBeatus ≠ StatusViae.damnatus) ∧
    M.timorManetInPatria .timorFilialis .comprehensorBeatus ∧
    ¬ M.timorManetInPatria .timorServilis .comprehensorBeatus ∧
    M.reverentiaInPatriaSineSolicitudine ∧
    disputatio_3obj_refuted M "II-II.q19.a11" := by
  have hIP := hB.1.2.2.2.1
  have hSep := (M.ip.bridge_ip_0174_instinctus_et_patria hIP).2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hFil, hNServ, hRev⟩ := hCore hIP
  exact ⟨hSep, hFil, hNServ, hRev, hDisp⟩

/--
@provenance st_id="II-II.q19.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Virtus", "Motus"]
@english_summary "Poverty of spirit is the beatitude directly corresponding to the gift of fear by detaching the soul from pride and earthly greatness, with modesty, continency, and chastity as corresponding fruits. [RES_1..RES_4->OBJ_1..OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_II_II_q19_a12 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.paupertasSpiritusRespondetTimori ∧
    M.fructusModestiaeEtContinentiae ∧
    M.disputatioEdge ⟨"II-II.q19.a12"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q19.a12"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q19.a12"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q19.a12"⟩ .res4 .obj4 .refutedPremise := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.2.2.1.2.2.2.2.2.2.2.2.2.2.2
  have ⟨hPau, hFru⟩ := hCore hIP
  exact ⟨hPau, hFru, hR1, hR2, hR3, hR4⟩

/-! ## Question 20: De desperatione (`II-II.q20.a1` – `II-II.q20.a4`) -/

/--
@provenance st_id="II-II.q20.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["AnalogiaEntis", "StatusViae", "InVia", "Damnatus", "Motus"]
@english_summary "By analogical correspondence between intellect and appetite, despair in wayfarers (inVia) is per se a sin because it conforms to a false judgment about divine mercy, whereas in the damned it is part of damnation. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q20_a1 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    M.desperatioEstPeccatum .inVia ∧
    ¬ M.desperatioEstPeccatum .damnatus ∧
    M.desperatioConformisOpinioniFalsae ∧
    disputatio_3obj_refuted M "II-II.q20.a1" := by
  have hIP := hB.1.2.2.2.2
  have hAna := (M.ip.bridge_ip_0175_desperatio_analogia_et_gravitas hIP).1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1
  have ⟨hSin, hNSinDam, hFals⟩ := hCore hIP
  exact ⟨hAna, hSin, hNSinDam, hFals, hDisp⟩

/--
@provenance st_id="II-II.q20.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Motus", "VirtusTheologica"]
@english_summary "Despair can exist without unbelief (infidelitas) because universal faith in the intellect can remain intact while a particular practical estimation in the appetite is corrupted. Non-bijective Disputatio: 2 RES (RES_1->OBJ_1, RES_2->OBJ_2), while OBJ_3 is resolved directly in the Respondeo. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; DirectResp:OBJ_3]"
-/
theorem thm_II_II_q20_a2 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.desperatioSineInfidelitatePossibilis ∧
    M.infidelitasIntellectusDesperatioAppetitus ∧
    M.disputatioEdge ⟨"II-II.q20.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q20.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q20.a2"⟩ .respondeo .obj3 .directRespondeo := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hD3⟩ := hB.2.2.2.2.2.1
  have ⟨hPoss, hSep⟩ := hCore hIP
  exact ⟨hPoss, hSep, hR1, hR2, hD3⟩

/--
@provenance st_id="II-II.q20.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "QuoadNos", "VirtusTheologica"]
@english_summary "Simpliciter and by species, unbelief and hatred of God are graver sins than despair; yet secundum quid and quoad nos despair is more dangerous because it removes restraint and precipitates into sin. Non-bijective Disputatio: 0 RES, all 3 OBJ resolved directly in the Respondeo. [DirectResp:OBJ_1,OBJ_2,OBJ_3]"
-/
theorem thm_II_II_q20_a3 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.infidelitasEtOdiumDeiGravioraSimpliciter ∧
    M.desperatioPericulosiorQuoadNos ∧
    ¬ M.qualDesperatioMaxima.simpliciter () ∧
    ¬ M.qualDesperatioMaxima.secundumQuid .simpliciterExSpecieObiecti () ∧
    M.qualDesperatioMaxima.secundumQuid .secundumQuidQuoadNosPericulum () ∧
    M.disputatioEdge ⟨"II-II.q20.a3"⟩ .respondeo .obj1 .directRespondeo ∧
    M.disputatioEdge ⟨"II-II.q20.a3"⟩ .respondeo .obj2 .directRespondeo ∧
    M.disputatioEdge ⟨"II-II.q20.a3"⟩ .respondeo .obj3 .directRespondeo := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hD1, hD2, hD3⟩ := hB.2.2.2.2.2.2.1
  have ⟨hGrav, hPer, hNS, hNSpec, hQuoad⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0175_desperatio_analogia_et_gravitas hIP).2
    M.qualDesperatioMaxima () .secundumQuidQuoadNosPericulum hNS hQuoad
  exact ⟨hGrav, hPer, hDist.1, hNSpec, hDist.2, hD1, hD2, hD3⟩

/--
@provenance st_id="II-II.q20.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Possibile", "Motus", "VirtusTheologica"]
@english_summary "Despair arises specially from sloth (acedia), which casts down the spirit so the arduous good seems impossible, and can also arise from lust (luxuria) dulling spiritual appetite. Non-bijective Disputatio: OBJ_1 resolved directly in Respondeo while RES_1->OBJ_2 and RES_2->OBJ_3. [RES_1->OBJ_2:REFUTED_PREMISE; RES_2->OBJ_3:REFUTED_PREMISE; DirectResp:OBJ_1]"
-/
theorem thm_II_II_q20_a4 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.desperatioOriturExAcedia ∧
    M.desperatioOriturEtiamExLuxuria ∧
    M.disputatioEdge ⟨"II-II.q20.a4"⟩ .respondeo .obj1 .directRespondeo ∧
    M.disputatioEdge ⟨"II-II.q20.a4"⟩ .res1 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q20.a4"⟩ .res2 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hD1, hR12, hR23⟩ := hB.2.2.2.2.2.2.2
  have ⟨hAc, hLux⟩ := hCore hIP
  exact ⟨hAc, hLux, hD1, hR12, hR23⟩

/-! ## Explicit Non-Bijective Disputatio Soundness & Cluster Summary -/

/--
@provenance st_id="II-II.q20.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusTheologica", "Simpliciter", "SecundumQuid"]
@english_summary "Explicit certification of all 7 non-bijective Disputatio signatures in II_II_Q17_Q20_DeSpe (q17.a3, q17.a4, q19.a6, q19.a9, q20.a2, q20.a3, q20.a4)."
-/
theorem thm_non_bijective_disputatio_soundness (M : II_II_Q17_Q20_DeSpeState)
    (hB : RespondeoBody M) :
    (M.disputatioEdge ⟨"II-II.q17.a3"⟩ .respondeo .obj1 .directRespondeo ∧
     M.disputatioEdge ⟨"II-II.q17.a3"⟩ .respondeo .obj2 .directRespondeo ∧
     M.disputatioEdge ⟨"II-II.q17.a3"⟩ .respondeo .obj3 .directRespondeo) ∧
    (M.disputatioEdge ⟨"II-II.q17.a4"⟩ .respondeo .obj1 .directRespondeo ∧
     M.disputatioEdge ⟨"II-II.q17.a4"⟩ .respondeo .obj2 .directRespondeo ∧
     M.disputatioEdge ⟨"II-II.q17.a4"⟩ .respondeo .obj3 .directRespondeo) ∧
    (M.disputatioEdge ⟨"II-II.q19.a6"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"II-II.q19.a6"⟩ .respondeo .obj2 .directRespondeo ∧
     M.disputatioEdge ⟨"II-II.q19.a6"⟩ .respondeo .obj3 .directRespondeo) ∧
    (M.disputatioEdge ⟨"II-II.q19.a9"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"II-II.q19.a9"⟩ .res2 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"II-II.q19.a9"⟩ .res3 .obj3 .refutedPremise ∧
     M.disputatioEdge ⟨"II-II.q19.a9"⟩ .res4 .obj4 .refutedPremise ∧
     M.disputatioEdge ⟨"II-II.q19.a9"⟩ .respondeo .obj5 .directRespondeo) ∧
    (M.disputatioEdge ⟨"II-II.q20.a2"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"II-II.q20.a2"⟩ .res2 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"II-II.q20.a2"⟩ .respondeo .obj3 .directRespondeo) ∧
    (M.disputatioEdge ⟨"II-II.q20.a3"⟩ .respondeo .obj1 .directRespondeo ∧
     M.disputatioEdge ⟨"II-II.q20.a3"⟩ .respondeo .obj2 .directRespondeo ∧
     M.disputatioEdge ⟨"II-II.q20.a3"⟩ .respondeo .obj3 .directRespondeo) ∧
    (M.disputatioEdge ⟨"II-II.q20.a4"⟩ .respondeo .obj1 .directRespondeo ∧
     M.disputatioEdge ⟨"II-II.q20.a4"⟩ .res1 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"II-II.q20.a4"⟩ .res2 .obj3 .refutedPremise) := by
  have h17_3 := thm_II_II_q17_a3 M hB
  have h17_4 := thm_II_II_q17_a4 M hB
  have h19_6 := thm_II_II_q19_a6 M hB
  have h19_9 := thm_II_II_q19_a9 M hB
  have h20_2 := thm_II_II_q20_a2 M hB
  have h20_3 := thm_II_II_q20_a3 M hB
  have h20_4 := thm_II_II_q20_a4 M hB
  exact ⟨⟨h17_3.2.2.1, h17_3.2.2.2.1, h17_3.2.2.2.2⟩,
         ⟨h17_4.2.2.2.2.2.2.2.2.1, h17_4.2.2.2.2.2.2.2.2.2.1, h17_4.2.2.2.2.2.2.2.2.2.2⟩,
         ⟨h19_6.2.2.2.2.1, h19_6.2.2.2.2.2.1, h19_6.2.2.2.2.2.2⟩,
         ⟨h19_9.2.2.2.2.1, h19_9.2.2.2.2.2.1, h19_9.2.2.2.2.2.2.1, h19_9.2.2.2.2.2.2.2.1, h19_9.2.2.2.2.2.2.2.2⟩,
         ⟨h20_2.2.2.1, h20_2.2.2.2.1, h20_2.2.2.2.2⟩,
         ⟨h20_3.2.2.2.2.2.1, h20_3.2.2.2.2.2.2.1, h20_3.2.2.2.2.2.2.2⟩,
         ⟨h20_4.2.2.1, h20_4.2.2.2.1, h20_4.2.2.2.2⟩⟩

/-- Aggregate doctrinal certificate tying key conclusions across all 28 articles of `II_II_Q17_Q20_DeSpe`. -/
theorem thm_cluster_all_28 (M : II_II_Q17_Q20_DeSpeState) (hB : RespondeoBody M) :
    M.spesEstVirtus ∧
    M.beatitudoAeternaObiectumProprium ∧
    M.spesAlteriusExUnioneAmoris ∧
    M.spesInHomineUtInstrumentoLicita ∧
    M.spesEstVirtusTheologica ∧
    M.spesDistinctaAFideEtCaritate ∧
    M.fidesPraeceditSpemSimpliciter ∧
    M.spesPraeceditCaritatem .ordoGenerationisEtMateriae ∧
    M.subiectumSpei = .voluntas ∧
    ¬ M.spesInStatusViae .comprehensorBeatus ∧
    ¬ M.spesInStatusViae .damnatus ∧
    M.certitudoSpeiInViatoribus .participativeInAppetitu ∧
    M.deusTimeturUtPrincipiumPoenaeVelSeparationis ∧
    M.divisioTimorisConveniens ∧
    M.timorMundanusSemperMalus ∧
    M.timorServilisSubstantialiterBonus ∧
    M.timorServilisDistinctusSpecieAFiliali ∧
    M.qualTimorServilisCumCaritate.secundumQuid .secundumSubstantiamPoenae () ∧
    M.timorInitiumSapientiae .secundumEffectumPrincipiumFilialis ∧
    M.distInitialisFilialis.idemRe .timorFilialis .timorInitialis ∧
    M.timorEstDonumSpiritusSancti .timorFilialis ∧
    M.timorFilialisCrescitCumCaritate ∧
    M.timorManetInPatria .timorFilialis .comprehensorBeatus ∧
    M.paupertasSpiritusRespondetTimori ∧
    M.desperatioEstPeccatum .inVia ∧
    M.desperatioSineInfidelitatePossibilis ∧
    M.desperatioPericulosiorQuoadNos ∧
    M.desperatioOriturExAcedia :=
  ⟨(thm_II_II_q17_a1 M hB).1,
   (thm_II_II_q17_a2 M hB).1,
   (thm_II_II_q17_a3 M hB).2.1,
   (thm_II_II_q17_a4 M hB).2.2.2.1,
   (thm_II_II_q17_a5 M hB).1,
   (thm_II_II_q17_a6 M hB).1,
   (thm_II_II_q17_a7 M hB).1,
   (thm_II_II_q17_a8 M hB).1,
   (thm_II_II_q18_a1 M hB).1,
   (thm_II_II_q18_a2 M hB).2.1,
   (thm_II_II_q18_a3 M hB).2.1,
   (thm_II_II_q18_a4 M hB).1,
   (thm_II_II_q19_a1 M hB).2.1,
   (thm_II_II_q19_a2 M hB).2.2.1,
   (thm_II_II_q19_a3 M hB).1,
   (thm_II_II_q19_a4 M hB).1,
   (thm_II_II_q19_a5 M hB).2.1,
   (thm_II_II_q19_a6 M hB).2.2.1,
   (thm_II_II_q19_a7 M hB).2.2.1,
   (thm_II_II_q19_a8 M hB).2.2.1,
   (thm_II_II_q19_a9 M hB).2.1,
   (thm_II_II_q19_a10 M hB).1,
   (thm_II_II_q19_a11 M hB).2.1,
   (thm_II_II_q19_a12 M hB).1,
   (thm_II_II_q20_a1 M hB).2.1,
   (thm_II_II_q20_a2 M hB).1,
   (thm_II_II_q20_a3 M hB).2.1,
   (thm_II_II_q20_a4 M hB).1⟩

/-! ## Constructive Consistency & Mutant Refutation Witnesses -/

private def canonicalWitness : II_II_Q17_Q20_DeSpeState where
  ip := defaultIP
  ontologia := {
    gradus := fun _ => .actusPurusDeus
    esseIdemCumEssentia := fun _ => True
    habetPotentiamPass := fun _ => False
    materiaPrima := fun _ => False
    formaSubstantialis := fun _ => False
    aptitudoAdSubiectum := fun _ => False
    inhaerentiaActualis := fun _ => False
    actusPurus_simplicitas := fun _ _ => ⟨trivial, id, id⟩
    accidens_aptitudo := fun _ h => by cases h <;> simp_all
    inhaerens_actualis := fun _ h => by simp_all
    species_sine_subiecto := fun _ h => by simp_all
  }
  deusUnit := ()
  deusEstActusPurus := rfl
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun _ => False
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h
    supp_impl_poss := fun _ h => False.elim h
    conv_impl_poss := fun _ h => h
  }
  distInitialisFilialis := {
    idemRe := fun a b =>
      (a = .timorFilialis ∧ b = .timorInitialis) ∨
      (a = .timorInitialis ∧ b = .timorFilialis) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  qualSpesInHomine := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .utAgensSecundariumInstrumentale
  }
  qualTimorServilisBonum := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .secundumSubstantiamPoenae
  }
  qualTimorServilisCumCaritate := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .secundumSubstantiamPoenae
  }
  qualDesperatioMaxima := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .secundumQuidQuoadNosPericulum
  }
  disputatioEdge := fun aid src dst rel =>
    (aid = ⟨"II-II.q17.a3"⟩ ∧ rel = .directRespondeo ∧ src = .respondeo ∧
      (dst = .obj1 ∨ dst = .obj2 ∨ dst = .obj3)) ∨
    (aid = ⟨"II-II.q17.a4"⟩ ∧ rel = .directRespondeo ∧ src = .respondeo ∧
      (dst = .obj1 ∨ dst = .obj2 ∨ dst = .obj3)) ∨
    (aid = ⟨"II-II.q17.a5"⟩ ∧
      ((src = .res1 ∧ dst = .obj1 ∧ rel = .refutedPremise) ∨
       (src = .res2 ∧ dst = .obj2 ∧ rel = .distinguishedSecundumQuid) ∨
       (src = .res3 ∧ dst = .obj3 ∧ rel = .refutedPremise) ∨
       (src = .res4 ∧ dst = .obj4 ∧ rel = .refutedPremise))) ∨
    (aid = ⟨"II-II.q18.a2"⟩ ∧
      ((src = .res1 ∧ dst = .obj1 ∧ rel = .refutedPremise) ∨
       (src = .res2 ∧ dst = .obj2 ∧ rel = .distinguishedSecundumQuid) ∨
       (src = .res3 ∧ dst = .obj3 ∧ rel = .refutedPremise) ∨
       (src = .res4 ∧ dst = .obj4 ∧ rel = .refutedPremise))) ∨
    (aid = ⟨"II-II.q19.a2"⟩ ∧ rel = .refutedPremise ∧
      ((src = .res1 ∧ dst = .obj1) ∨ (src = .res2 ∧ dst = .obj2) ∨
       (src = .res3 ∧ dst = .obj3) ∨ (src = .res4 ∧ dst = .obj4) ∨
       (src = .res5 ∧ dst = .obj5))) ∨
    (aid = ⟨"II-II.q19.a6"⟩ ∧
      ((src = .res1 ∧ dst = .obj1 ∧ rel = .refutedPremise) ∨
       (src = .respondeo ∧ dst = .obj2 ∧ rel = .directRespondeo) ∨
       (src = .respondeo ∧ dst = .obj3 ∧ rel = .directRespondeo))) ∨
    (aid = ⟨"II-II.q19.a7"⟩ ∧
      ((src = .res1 ∧ dst = .obj1 ∧ rel = .refutedPremise) ∨
       (src = .res2 ∧ dst = .obj2 ∧ rel = .refutedPremise) ∨
       (src = .res3 ∧ dst = .obj3 ∧ rel = .distinguishedSecundumQuid))) ∨
    (aid = ⟨"II-II.q19.a8"⟩ ∧
      ((src = .res1 ∧ dst = .obj1 ∧ rel = .distinguishedSecundumQuid) ∨
       (src = .res2 ∧ dst = .obj2 ∧ rel = .refutedPremise) ∨
       (src = .res3 ∧ dst = .obj3 ∧ rel = .refutedPremise))) ∨
    (aid = ⟨"II-II.q19.a9"⟩ ∧
      ((src = .res1 ∧ dst = .obj1 ∧ rel = .refutedPremise) ∨
       (src = .res2 ∧ dst = .obj2 ∧ rel = .refutedPremise) ∨
       (src = .res3 ∧ dst = .obj3 ∧ rel = .refutedPremise) ∨
       (src = .res4 ∧ dst = .obj4 ∧ rel = .refutedPremise) ∨
       (src = .respondeo ∧ dst = .obj5 ∧ rel = .directRespondeo))) ∨
    (aid = ⟨"II-II.q19.a12"⟩ ∧ rel = .refutedPremise ∧
      ((src = .res1 ∧ dst = .obj1) ∨ (src = .res2 ∧ dst = .obj2) ∨
       (src = .res3 ∧ dst = .obj3) ∨ (src = .res4 ∧ dst = .obj4))) ∨
    (aid = ⟨"II-II.q20.a2"⟩ ∧
      ((src = .res1 ∧ dst = .obj1 ∧ rel = .refutedPremise) ∨
       (src = .res2 ∧ dst = .obj2 ∧ rel = .refutedPremise) ∨
       (src = .respondeo ∧ dst = .obj3 ∧ rel = .directRespondeo))) ∨
    (aid = ⟨"II-II.q20.a3"⟩ ∧ rel = .directRespondeo ∧ src = .respondeo ∧
      (dst = .obj1 ∨ dst = .obj2 ∨ dst = .obj3)) ∨
    (aid = ⟨"II-II.q20.a4"⟩ ∧
      ((src = .respondeo ∧ dst = .obj1 ∧ rel = .directRespondeo) ∨
       (src = .res1 ∧ dst = .obj2 ∧ rel = .refutedPremise) ∨
       (src = .res2 ∧ dst = .obj3 ∧ rel = .refutedPremise))) ∨
    (rel = .refutedPremise ∧
      ((src = .res1 ∧ dst = .obj1) ∨ (src = .res2 ∧ dst = .obj2) ∨ (src = .res3 ∧ dst = .obj3)))
  spesEstVirtus := True
  spesAttingitDeumUtRegulam := True
  habitusSpeiPureExGratia := True
  beatitudoAeternaObiectumProprium := True
  aliaBonaSperanturSecundario := True
  spesAlteriusBeatitudinisAbsolute := False
  spesAlteriusExUnioneAmoris := True
  spesInHomineUtCausaPrimaLicita := False
  spesInHomineUtInstrumentoLicita := True
  causaAuxiliiModusSpei := .perSe
  spesEstVirtusTheologica := True
  spesEstVirtusMoralis := False
  spesHabetMediumPerSe := False
  spesDistinctaAFideEtCaritate := True
  ratioObiectiVirtutis := fun v =>
    match v with
    | .fides   => ⟨"principium cognoscendi veritatem"⟩
    | .spes    => ⟨"principium perfectionis bonitatis et auxilii"⟩
    | .caritas => ⟨"Deus propter seipsum"⟩
  fidesPraeceditSpemSimpliciter := True
  spesPraeceditFidemSimpliciter := False
  spesPraeceditCaritatem := fun o => o = .ordoGenerationisEtMateriae
  caritasPraeceditSpem := fun o => o = .ordoPerfectionisEtFormae
  subiectumSpei := .voluntas
  spesEstPassioSensibilis := False
  spesInStatusViae := fun s => s = .inVia
  inBeatisFruitioNonSpes := True
  damnatiScientesImpossibilitatem := True
  certitudoSpeiInViatoribus := fun m => m = .participativeInAppetitu
  defectusContingitExParteSubiecti := True
  deusTimeturUtObiectumMalum := False
  deusTimeturUtPrincipiumPoenaeVelSeparationis := True
  divisioTimorisConveniens := True
  timorMundanusSemperMalus := True
  timorServilisSubstantialiterBonus := True
  servilitasTimorisEstMala := True
  timorServilisIdemSubstantiaFiliali := False
  timorServilisDistinctusSpecieAFiliali := True
  timorServilisRemanetCumCaritate := fun Q =>
    ¬ Q.simpliciter () ∧ Q.secundumQuid .secundumSubstantiamPoenae ()
  timorInitiumSapientiae := fun m => m ≠ .secundumEssentiamFidei
  timorInitialisIdemReFiliali := True
  timorInitialisDiffertPerfectione := True
  timorEstDonumSpiritusSancti := fun s => s = .timorFilialis
  timorFilialisCrescitCumCaritate := True
  timorServilisMinuiturCumCaritate := True
  timorManetInPatria := fun s st => s = .timorFilialis ∧ st = .comprehensorBeatus
  reverentiaInPatriaSineSolicitudine := True
  paupertasSpiritusRespondetTimori := True
  fructusModestiaeEtContinentiae := True
  desperatioEstPeccatum := fun st => st = .inVia
  desperatioConformisOpinioniFalsae := True
  desperatioSineInfidelitatePossibilis := True
  infidelitasIntellectusDesperatioAppetitus := True
  infidelitasEtOdiumDeiGravioraSimpliciter := True
  desperatioPericulosiorQuoadNos := True
  desperatioOriturExAcedia := True
  desperatioOriturEtiamExLuxuria := True

/-- Constructive consistency witness certifying `RespondeoBody` is non-vacuously satisfiable. -/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q17_Q20_DeSpeState, RespondeoBody M := by
  refine ⟨canonicalWitness, defaultIP_all_hold, ?_⟩
  simp [RespondeoBodyQ17, RespondeoBodyQ18, RespondeoBodyQ19, RespondeoBodyQ20,
        clause_q17_a1, clause_q17_a2, clause_q17_a3, clause_q17_a4,
        clause_q17_a5, clause_q17_a6, clause_q17_a7, clause_q17_a8,
        clause_q18_a1, clause_q18_a2, clause_q18_a3, clause_q18_a4,
        clause_q19_a1, clause_q19_a2, clause_q19_a3, clause_q19_a4,
        clause_q19_a5, clause_q19_a6, clause_q19_a7, clause_q19_a8,
        clause_q19_a9, clause_q19_a10, clause_q19_a11, clause_q19_a12,
        clause_q20_a1, clause_q20_a2, clause_q20_a3, clause_q20_a4,
        disputatio_3obj_refuted, canonicalWitness]

/-- Non-vacuity witness showing counterfactual mutants cleanly violate `RespondeoBody`. -/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q17_Q20_DeSpeState, ¬ M.spesEstVirtusTheologica ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q17_Q20_DeSpeState, M.spesInStatusViae .comprehensorBeatus ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q17_Q20_DeSpeState, M.timorServilisIdemSubstantiaFiliali ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q17_Q20_DeSpeState, ¬ M.desperatioSineInfidelitatePossibilis ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with spesEstVirtusTheologica := False }, id, ?_⟩,
          ⟨{ canonicalWitness with spesInStatusViae := fun _ => True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with timorServilisIdemSubstantiaFiliali := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with desperatioSineInfidelitatePossibilis := False }, id, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q17_a5 _ hB).1
  · intro hB
    exact (thm_II_II_q18_a2 _ hB).2.1 trivial
  · intro hB
    exact (thm_II_II_q19_a5 _ hB).1 trivial
  · intro hB
    exact (thm_II_II_q20_a2 _ hB).1

end FormalSumma.Adjudicated.II_II_Q17_Q20_DeSpe
