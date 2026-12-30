import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.II_II_Q83_Q86_DeIustitia

/-!
@provenance st_id="II-II.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Religio", "Latria", "Ratio", "Intentio", "Attentio", "Beatitudo", "Adoratio", "Sacrificium", "Sacramentum", "Oblatio", "Primitiae", "IusNaturale", "Determinatio", "Iustitia", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "StatusViae"]
@english_summary "Adjudicated formalization for ST II-II qq. 83-86 (De actibus religionis: oratio, adoratio, sacrificium, oblationes et primitiae; 28 articles), integrating explicit ImplicitPremises (IP-0831..IP-0861) without PhysicalCosmology leakage and modeling the non-bijective Disputatio of II-II.q83.a14 (RES_4 -> SC_1)."
-/

namespace FormalSumma.Adjudicated.II_II_Q83_Q86_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q83_Q86_DeIustitia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to an objection or `Sed contra`. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Respectus distinguishing objects and modes of petition in prayer (`II-II.q83.a4-a6, a12, a14`). -/
inductive RespectusOrationis where
  | utAuctorPrincipalisGratiae
  | utIntercessorSecundarius
  | utFinisUltimusBeatitudo
  | utInstrumentumAdSalute
  | propterDevotionemExcitatam
  | propterTaediumEtImpedimentum
  deriving DecidableEq, Repr

/-- The seven petitions of the Lord's Prayer (`II-II.q83.a9`). -/
inductive PetitioDominica where
  | sanctificatioNominis
  | adventusRegni
  | impletioVoluntatis
  | panisQuotidianus
  | dimissioDebitorum
  | praeservatioATentatione
  | liberatioAMalo
  deriving DecidableEq, Repr

/-- The four Pauline parts/species of prayer in `1 Tim. 2:1` (`II-II.q83.a17`). -/
inductive SpeciesOrationis where
  | obsecratio
  | oratio
  | postulatio
  | gratiarumActio
  deriving DecidableEq, Repr

/-- Modes of adoration uniting principal interior reverence and exterior bodily sign (`II-II.q84.a2`). -/
inductive ModusAdorationis where
  | adoratioInteriorPrincipalis
  | adoratioExteriorCorporalis
  deriving DecidableEq, Repr

/-- Modes of sacrifice: exterior sensible act of religion vs. interior spiritual sacrifice (`II-II.q85.a3-a4`). -/
inductive ModusSacrificii where
  | sacrificiumExteriusSensibile
  | sacrificiumInteriusSpirituale
  deriving DecidableEq, Repr

/-- Kinds of oblations and first-fruits (`II-II.q86.a1-a4`). -/
inductive GenusOblationis where
  | oblatioExNecessitatePraecepti
  | oblatioVoluntaria
  | primitiaeCeremoniales
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q83_a1  : ArticulusId := ⟨"II-II.q83.a1"⟩
def id_II_II_q83_a2  : ArticulusId := ⟨"II-II.q83.a2"⟩
def id_II_II_q83_a3  : ArticulusId := ⟨"II-II.q83.a3"⟩
def id_II_II_q83_a4  : ArticulusId := ⟨"II-II.q83.a4"⟩
def id_II_II_q83_a5  : ArticulusId := ⟨"II-II.q83.a5"⟩
def id_II_II_q83_a6  : ArticulusId := ⟨"II-II.q83.a6"⟩
def id_II_II_q83_a7  : ArticulusId := ⟨"II-II.q83.a7"⟩
def id_II_II_q83_a8  : ArticulusId := ⟨"II-II.q83.a8"⟩
def id_II_II_q83_a9  : ArticulusId := ⟨"II-II.q83.a9"⟩
def id_II_II_q83_a10 : ArticulusId := ⟨"II-II.q83.a10"⟩
def id_II_II_q83_a11 : ArticulusId := ⟨"II-II.q83.a11"⟩
def id_II_II_q83_a12 : ArticulusId := ⟨"II-II.q83.a12"⟩
def id_II_II_q83_a13 : ArticulusId := ⟨"II-II.q83.a13"⟩
def id_II_II_q83_a14 : ArticulusId := ⟨"II-II.q83.a14"⟩
def id_II_II_q83_a15 : ArticulusId := ⟨"II-II.q83.a15"⟩
def id_II_II_q83_a16 : ArticulusId := ⟨"II-II.q83.a16"⟩
def id_II_II_q83_a17 : ArticulusId := ⟨"II-II.q83.a17"⟩
def id_II_II_q84_a1  : ArticulusId := ⟨"II-II.q84.a1"⟩
def id_II_II_q84_a2  : ArticulusId := ⟨"II-II.q84.a2"⟩
def id_II_II_q84_a3  : ArticulusId := ⟨"II-II.q84.a3"⟩
def id_II_II_q85_a1  : ArticulusId := ⟨"II-II.q85.a1"⟩
def id_II_II_q85_a2  : ArticulusId := ⟨"II-II.q85.a2"⟩
def id_II_II_q85_a3  : ArticulusId := ⟨"II-II.q85.a3"⟩
def id_II_II_q85_a4  : ArticulusId := ⟨"II-II.q85.a4"⟩
def id_II_II_q86_a1  : ArticulusId := ⟨"II-II.q86.a1"⟩
def id_II_II_q86_a2  : ArticulusId := ⟨"II-II.q86.a2"⟩
def id_II_II_q86_a3  : ArticulusId := ⟨"II-II.q86.a3"⟩
def id_II_II_q86_a4  : ArticulusId := ⟨"II-II.q86.a4"⟩

def ratio_DeusPrincipalis     : Ratio := ⟨"Deus principalis auctor bonorum"⟩
def ratio_OratioAppetitus     : Ratio := ⟨"oratio ut actus appetitus"⟩
def ratio_SanctusIntercessor  : Ratio := ⟨"sanctus intercessor secundarius"⟩
def ratio_BonaTemporalia      : Ratio := ⟨"bona temporalia"⟩
def ratio_OratioDiuturna      : Ratio := ⟨"oratio diuturna"⟩
def ratio_Adoratio            : Ratio := ⟨"adoratio"⟩
def ratio_AdoratioInterior    : Ratio := ⟨"adoratio_interior"⟩
def ratio_AdoratioExterior    : Ratio := ⟨"adoratio_exterior"⟩
def ratio_LocusConsecratus    : Ratio := ⟨"locus consecratus"⟩
def ratio_Inimicus            : Ratio := ⟨"inimicus"⟩

/-! ### Canonical Domain State (`II_II_Q83_Q86_DeIustitiaState`) -/

/--
@provenance st_id="II-II.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Religio", "Latria", "Adoratio", "Sacrificium", "Oblatio", "Primitiae", "IusNaturale", "Determinatio", "Iustitia"]
@english_summary "Open, universe-free canonical record state for ST II-II qq. 83-86 (28 articles) unifying explicit ImplicitPremises (IP-0831..IP-0861), Kernel interfaces, doctrinal propositions, and the many-to-many Disputatio graph including non-bijective II-II.q83.a14. Intentionally free of PhysicalCosmology; individual Prop fields can be flipped for mutant verification."
-/
structure II_II_Q83_Q86_DeIustitiaState where
  -- Explicit unstated bridge premises (IP-0831..IP-0861; zero hidden axioms)
  ip : ImplicitPremisesII_II_Q83_Q86_DeIustitia

  -- Kernel structural interfaces
  ordoModalis                : OrdoModalis
  lexNaturalisCultus         : Lex GenusOblationis
  qualOratioAppetitus        : QualifiedPred Ratio RespectusOrationis
  qualPetitioTemporalia      : QualifiedPred Ratio RespectusOrationis
  qualOratioProInimicis      : QualifiedPred Ratio RespectusOrationis
  qualOratioDiuturna         : QualifiedPred Ratio RespectusOrationis
  qualLocusAdorationis       : QualifiedPred Ratio RespectusOrationis
  distAdoratio               : DistinctioReEtRatione ModusAdorationis
  locusAdorationisQuoadSe    : PerSeNotumStatus

  -- Quaestio 83 (aa. 1-17): De oratione
  oratioEstActusRationisPracticae          : Prop
  oratioEstActusAppetitivaeSimpliciter     : Prop
  oratioInterpretaDesideriumVoluntatis     : Prop
  orareEstConveniens                       : Prop
  oratioMutatDivinamProvidentiam           : Prop
  oratioEstCausaSecundaDispositiva         : Prop
  modusCausalitatisOrationis               : CausalitasModus
  oratioEstActusReligionis                 : Prop
  oratioProfiteturDeumAuctoremBonorum      : Prop
  solusDeusOrandusUtPrincipalis            : Prop
  sanctiOrandiUtIntercessores              : Prop
  aliquidDeterminatePetendumInOratione     : Prop
  oratioDeterminataSequensDesiderium       : Prop
  temporaliaPetendaUtInstrumentaAdBeatitudinem : Prop
  temporaliaPetendaUtFinisUltimus          : Prop
  proAliisOrandumExCaritate                : Prop
  proInimicisOrandumInCommuni              : Prop
  proSingulisInimicisSemperSpecialiter     : Prop
  septemPetitionesConvenientes             : PetitioDominica → Prop
  orarePropriumRationalisCreaturae         : GradusEntis → Prop
  sanctiInPatriaOrentProNobis              : StatusViae → Prop
  oratioCommunisDebetEsseVocalis           : Prop
  oratioPrivataVocalisPropterDevotionem    : Prop
  oratioSemperExNecessitateVocalis         : Prop
  attentioRequiriturPerSeAdOrationem       : Prop
  intentioVirtualisSufficitInVia           : Prop
  genusActusOrationisAttentae              : GenusActus
  oratioDiuturnaSimpliciterCumTaedio       : Prop
  oratioDiuturnaSecundumDevotionemLicita   : Prop
  oratioExCaritateEstMeritoria             : Prop
  oratioEstEfficaxAdImpetrandum            : Prop
  peccatoresMerenturDeCondigno             : Prop
  peccatoresImpetrantExMisericordiaEtFide  : Prop
  quattuorSpeciesOrationisConvenientes     : SpeciesOrationis → Prop

  -- Quaestio 84 (aa. 1-3): De adoratione
  adoratioEstActusLatriae                  : Prop
  adoratioExprimitReverentiamDeo           : Prop
  adoratioEstActusInteriorPrincipaliter    : Prop
  adoratioImportatSignumCorporaleExterius  : Prop
  adoratioRequiritLocusDeterminatumQuoadDeum : Prop
  locusSacrusEstConveniensQuoadNos         : Prop

  -- Quaestio 85 (aa. 1-4): De sacrificio
  sacrificiumEstDeIureNaturaliInCommuni    : Prop
  speciesIurisSacrificiiCommunis           : SpeciesIuris
  determinatioRitusExLegePositivaVelDivina : DerivatioLegis
  sacrificiumSoliDeoOfferendum             : Prop
  sacrificiumExteriusEstActusSpecialisReligionis : Prop
  sacrificiumInteriusAdOmnemVirtutemPertinet : Prop
  omnesTenenturAdSacrificiumInterius       : Prop
  omnesTenenturAdIdemSacrificiumExterius   : Prop

  -- Quaestio 86 (aa. 1-4): De oblationibus et primitiis
  oblationesInCommuniDeNecessitatePraecepti : Prop
  oblationesVoluntariaeSinePraeceptoSpeciali : Prop
  oblationesDebenturSacerdotibusUtMinistris : Prop
  oblationesPossuntDispensariPauperibusSecundumQuid : Prop
  oblatioExigitDominiumIustumMediumRei     : Prop
  licetOfferreDeRebusIniusteAcquisitis     : Prop
  mediumIustitiaeInOblatione               : MediumVirtutis
  primitiaeExLegeVeteriPerDeterminationem  : Prop
  primitiaeInSpecieDeIureNaturaliImmutabili : Prop
  sustentatioMinistrorumRemanetDeIureNaturali : Prop

  -- Many-to-many Disputatio topology (1 non-bijective article: II-II.q83.a14)
  numObiectiones              : ArticulusId → Nat
  numSedContra                : ArticulusId → Nat
  numResponsiones             : ArticulusId → Nat
  resolvit                    : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  resolvitSedContra           : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  estArticulusNonBijectivus   : ArticulusId → Prop

/-! ### Shared Disputatio Soundness Predicates (27 Bijective + 1 Non-Bijective) -/

/-- Shared 3-objection, 1-SC, 3-reply bijective Disputatio pattern parameterized by resolution modes. -/
def disputatio_3obj_1sc (M : II_II_Q83_Q86_DeIustitiaState) (aid : ArticulusId)
    (m1 m2 m3 : ModusResolutionis) : Prop :=
  ¬ M.estArticulusNonBijectivus aid ∧
  M.numObiectiones aid = 3 ∧
  M.numSedContra aid = 1 ∧
  M.numResponsiones aid = 3 ∧
  M.resolvit aid 1 1 m1 ∧
  M.resolvit aid 2 2 m2 ∧
  M.resolvit aid 3 3 m3

/-- Shared 4-objection, 1-SC, 4-reply bijective Disputatio pattern (`II-II.q83.a6`). -/
def disputatio_4obj_1sc_refuted (M : II_II_Q83_Q86_DeIustitiaState) (aid : ArticulusId) : Prop :=
  ¬ M.estArticulusNonBijectivus aid ∧
  M.numObiectiones aid = 4 ∧
  M.numSedContra aid = 1 ∧
  M.numResponsiones aid = 4 ∧
  M.resolvit aid 1 1 .refutedPremise ∧
  M.resolvit aid 2 2 .refutedPremise ∧
  M.resolvit aid 3 3 .refutedPremise ∧
  M.resolvit aid 4 4 .refutedPremise

/-- Shared 5-objection, 1-SC, 5-reply bijective Disputatio pattern (`II-II.q83.a9`, `II-II.q83.a11`). -/
def disputatio_5obj_1sc_refuted (M : II_II_Q83_Q86_DeIustitiaState) (aid : ArticulusId) : Prop :=
  ¬ M.estArticulusNonBijectivus aid ∧
  M.numObiectiones aid = 5 ∧
  M.numSedContra aid = 1 ∧
  M.numResponsiones aid = 5 ∧
  M.resolvit aid 1 1 .refutedPremise ∧
  M.resolvit aid 2 2 .refutedPremise ∧
  M.resolvit aid 3 3 .refutedPremise ∧
  M.resolvit aid 4 4 .refutedPremise ∧
  M.resolvit aid 5 5 .refutedPremise

/-- Explicit non-bijective Disputatio predicate for `II-II.q83.a14` (3 OBJ, 1 SC, 4 RES; `RES_4 -> SC_1 : QUALIFIED_SED_CONTRA`). -/
def disputatio_q83_a14 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q83_a14 ∧
  M.numObiectiones id_II_II_q83_a14 = 3 ∧
  M.numSedContra id_II_II_q83_a14 = 1 ∧
  M.numResponsiones id_II_II_q83_a14 = 4 ∧
  M.resolvit id_II_II_q83_a14 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q83_a14 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q83_a14 3 3 .refutedPremise ∧
  M.resolvitSedContra id_II_II_q83_a14 4 1 .qualifiedSedContra

/-! ### Implicit Premises Bundle & Per-Article Restrictive Clauses -/

/-- Explicit bundle of all five unstated bridge premises (`IP-0831..IP-0861`). -/
def implicitPremisesBundle (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.ip.ip_0831_oratio_rationalis_et_causa_secunda ∧
  M.ip.ip_0832_ordo_petitionum_intentio_et_attentio ∧
  M.ip.ip_0841_adoratio_interior_exterior_et_locus ∧
  M.ip.ip_0851_sacrificium_ius_naturale_et_interioritas ∧
  M.ip.ip_0861_oblationes_determinatio_et_dominium_iustum

def clause_q83_a1 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.oratioEstActusRationisPracticae ∧
  ¬ M.oratioEstActusAppetitivaeSimpliciter ∧
  M.oratioInterpretaDesideriumVoluntatis ∧
  ¬ M.qualOratioAppetitus.simpliciter ratio_OratioAppetitus ∧
  M.qualOratioAppetitus.secundumQuid .propterDevotionemExcitatam ratio_OratioAppetitus ∧
  disputatio_3obj_1sc M id_II_II_q83_a1 .refutedPremise .distinguishedSecundumQuid .refutedPremise

def clause_q83_a2 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.orareEstConveniens ∧
  M.ordoModalis.conveniens M.orareEstConveniens ∧
  ¬ M.oratioMutatDivinamProvidentiam ∧
  M.oratioEstCausaSecundaDispositiva ∧
  M.modusCausalitatisOrationis = .perSe ∧
  M.ordoModalis.necessariumExSuppositione M.oratioEstCausaSecundaDispositiva ∧
  disputatio_3obj_1sc M id_II_II_q83_a2 .refutedPremise .refutedPremise .refutedPremise

def clause_q83_a3 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.oratioEstActusReligionis ∧
  M.oratioProfiteturDeumAuctoremBonorum ∧
  disputatio_3obj_1sc M id_II_II_q83_a3 .refutedPremise .refutedPremise .refutedPremise

def clause_q83_a4 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.solusDeusOrandusUtPrincipalis ∧
  M.sanctiOrandiUtIntercessores ∧
  M.qualOratioAppetitus.simpliciter ratio_DeusPrincipalis ∧
  ¬ M.qualOratioAppetitus.simpliciter ratio_SanctusIntercessor ∧
  M.qualOratioAppetitus.secundumQuid .utIntercessorSecundarius ratio_SanctusIntercessor ∧
  disputatio_3obj_1sc M id_II_II_q83_a4 .refutedPremise .refutedPremise .refutedPremise

def clause_q83_a5 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.aliquidDeterminatePetendumInOratione ∧
  M.oratioDeterminataSequensDesiderium ∧
  disputatio_3obj_1sc M id_II_II_q83_a5 .refutedPremise .refutedPremise .refutedPremise

def clause_q83_a6 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.temporaliaPetendaUtInstrumentaAdBeatitudinem ∧
  ¬ M.temporaliaPetendaUtFinisUltimus ∧
  ¬ M.qualPetitioTemporalia.simpliciter ratio_BonaTemporalia ∧
  M.qualPetitioTemporalia.secundumQuid .utInstrumentumAdSalute ratio_BonaTemporalia ∧
  disputatio_4obj_1sc_refuted M id_II_II_q83_a6

def clause_q83_a7 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.proAliisOrandumExCaritate ∧
  disputatio_3obj_1sc M id_II_II_q83_a7 .refutedPremise .refutedPremise .refutedPremise

def clause_q83_a8 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.proInimicisOrandumInCommuni ∧
  ¬ M.proSingulisInimicisSemperSpecialiter ∧
  ¬ M.qualOratioProInimicis.simpliciter ratio_Inimicus ∧
  M.qualOratioProInimicis.secundumQuid .utInstrumentumAdSalute ratio_Inimicus ∧
  disputatio_3obj_1sc M id_II_II_q83_a8 .distinguishedSecundumQuid .refutedPremise .refutedPremise

def clause_q83_a9 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  (∀ p : PetitioDominica, M.septemPetitionesConvenientes p) ∧
  M.ordoModalis.conveniens (∀ p : PetitioDominica, M.septemPetitionesConvenientes p) ∧
  disputatio_5obj_1sc_refuted M id_II_II_q83_a9

def clause_q83_a10 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.orarePropriumRationalisCreaturae .substantiaCompositaRationalis ∧
  M.orarePropriumRationalisCreaturae .substantiaSeparataAngelus ∧
  ¬ M.orarePropriumRationalisCreaturae .actusPurusDeus ∧
  ¬ M.orarePropriumRationalisCreaturae .substantiaCorporeaBruta ∧
  disputatio_3obj_1sc M id_II_II_q83_a10 .refutedPremise .refutedPremise .refutedPremise

def clause_q83_a11 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.sanctiInPatriaOrentProNobis .comprehensorBeatus ∧
  M.sanctiInPatriaOrentProNobis .animaSeparataBeata ∧
  ¬ M.sanctiInPatriaOrentProNobis .damnatus ∧
  disputatio_5obj_1sc_refuted M id_II_II_q83_a11

def clause_q83_a12 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.oratioCommunisDebetEsseVocalis ∧
  M.oratioPrivataVocalisPropterDevotionem ∧
  ¬ M.oratioSemperExNecessitateVocalis ∧
  disputatio_3obj_1sc M id_II_II_q83_a12 .refutedPremise .refutedPremise .refutedPremise

def clause_q83_a13 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.attentioRequiriturPerSeAdOrationem ∧
  M.intentioVirtualisSufficitInVia ∧
  M.genusActusOrationisAttentae = .actusHumanus ∧
  disputatio_3obj_1sc M id_II_II_q83_a13 .refutedPremise .refutedPremise .refutedPremise

def clause_q83_a14 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  ¬ M.oratioDiuturnaSimpliciterCumTaedio ∧
  M.oratioDiuturnaSecundumDevotionemLicita ∧
  ¬ M.qualOratioDiuturna.simpliciter ratio_OratioDiuturna ∧
  M.qualOratioDiuturna.secundumQuid .propterDevotionemExcitatam ratio_OratioDiuturna ∧
  disputatio_q83_a14 M

def clause_q83_a15 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.oratioExCaritateEstMeritoria ∧
  M.oratioEstEfficaxAdImpetrandum ∧
  disputatio_3obj_1sc M id_II_II_q83_a15 .refutedPremise .refutedPremise .refutedPremise

def clause_q83_a16 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  ¬ M.peccatoresMerenturDeCondigno ∧
  M.peccatoresImpetrantExMisericordiaEtFide ∧
  disputatio_3obj_1sc M id_II_II_q83_a16 .refutedPremise .refutedPremise .refutedPremise

def clause_q83_a17 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  (∀ s : SpeciesOrationis, M.quattuorSpeciesOrationisConvenientes s) ∧
  M.ordoModalis.conveniens (∀ s : SpeciesOrationis, M.quattuorSpeciesOrationisConvenientes s) ∧
  disputatio_3obj_1sc M id_II_II_q83_a17 .refutedPremise .refutedPremise .refutedPremise

def clause_q84_a1 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.adoratioEstActusLatriae ∧
  M.adoratioExprimitReverentiamDeo ∧
  disputatio_3obj_1sc M id_II_II_q84_a1 .refutedPremise .refutedPremise .refutedPremise

def clause_q84_a2 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.adoratioEstActusInteriorPrincipaliter ∧
  M.adoratioImportatSignumCorporaleExterius ∧
  M.distAdoratio.idemRe .adoratioInteriorPrincipalis .adoratioExteriorCorporalis ∧
  M.distAdoratio.differensRatione .adoratioInteriorPrincipalis .adoratioExteriorCorporalis ∧
  disputatio_3obj_1sc M id_II_II_q84_a2 .refutedPremise .refutedPremise .distinguishedSecundumQuid

def clause_q84_a3 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  ¬ M.adoratioRequiritLocusDeterminatumQuoadDeum ∧
  M.locusSacrusEstConveniensQuoadNos ∧
  ¬ M.qualLocusAdorationis.simpliciter ratio_LocusConsecratus ∧
  M.qualLocusAdorationis.secundumQuid .propterDevotionemExcitatam ratio_LocusConsecratus ∧
  M.locusAdorationisQuoadSe.quoadSe ∧
  ¬ M.locusAdorationisQuoadSe.quoadNos ∧
  disputatio_3obj_1sc M id_II_II_q84_a3 .refutedPremise .refutedPremise .refutedPremise

def clause_q85_a1 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.sacrificiumEstDeIureNaturaliInCommuni ∧
  M.speciesIurisSacrificiiCommunis = .iusNaturale ∧
  M.determinatioRitusExLegePositivaVelDivina = .determinatio ∧
  disputatio_3obj_1sc M id_II_II_q85_a1 .refutedPremise .refutedPremise .refutedPremise

def clause_q85_a2 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.sacrificiumSoliDeoOfferendum ∧
  disputatio_3obj_1sc M id_II_II_q85_a2 .refutedPremise .refutedPremise .refutedPremise

def clause_q85_a3 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.sacrificiumExteriusEstActusSpecialisReligionis ∧
  M.sacrificiumInteriusAdOmnemVirtutemPertinet ∧
  disputatio_3obj_1sc M id_II_II_q85_a3 .refutedPremise .refutedPremise .refutedPremise

def clause_q85_a4 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.omnesTenenturAdSacrificiumInterius ∧
  ¬ M.omnesTenenturAdIdemSacrificiumExterius ∧
  disputatio_3obj_1sc M id_II_II_q85_a4 .refutedPremise .refutedPremise .refutedPremise

def clause_q86_a1 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  estLexVera M.lexNaturalisCultus ∧
  M.oblationesInCommuniDeNecessitatePraecepti ∧
  M.oblationesVoluntariaeSinePraeceptoSpeciali ∧
  disputatio_3obj_1sc M id_II_II_q86_a1 .refutedPremise .refutedPremise .refutedPremise

def clause_q86_a2 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.oblationesDebenturSacerdotibusUtMinistris ∧
  M.oblationesPossuntDispensariPauperibusSecundumQuid ∧
  disputatio_3obj_1sc M id_II_II_q86_a2 .refutedPremise .distinguishedSecundumQuid .refutedPremise

def clause_q86_a3 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.oblatioExigitDominiumIustumMediumRei ∧
  ¬ M.licetOfferreDeRebusIniusteAcquisitis ∧
  M.mediumIustitiaeInOblatione = .mediumRei ∧
  disputatio_3obj_1sc M id_II_II_q86_a3 .refutedPremise .refutedPremise .distinguishedSecundumQuid

def clause_q86_a4 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.primitiaeExLegeVeteriPerDeterminationem ∧
  ¬ M.primitiaeInSpecieDeIureNaturaliImmutabili ∧
  M.sustentatioMinistrorumRemanetDeIureNaturali ∧
  disputatio_3obj_1sc M id_II_II_q86_a4 .refutedPremise .refutedPremise .refutedPremise

/-- Question 83 sub-conjunction (`II-II.q83.a1` – `II-II.q83.a17`). -/
def RespondeoBodyQ83 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  clause_q83_a1 M ∧ clause_q83_a2 M ∧ clause_q83_a3 M ∧ clause_q83_a4 M ∧
  clause_q83_a5 M ∧ clause_q83_a6 M ∧ clause_q83_a7 M ∧ clause_q83_a8 M ∧
  clause_q83_a9 M ∧ clause_q83_a10 M ∧ clause_q83_a11 M ∧ clause_q83_a12 M ∧
  clause_q83_a13 M ∧ clause_q83_a14 M ∧ clause_q83_a15 M ∧ clause_q83_a16 M ∧
  clause_q83_a17 M

/-- Question 84 sub-conjunction (`II-II.q84.a1` – `II-II.q84.a3`). -/
def RespondeoBodyQ84 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  clause_q84_a1 M ∧ clause_q84_a2 M ∧ clause_q84_a3 M

/-- Question 85 sub-conjunction (`II-II.q85.a1` – `II-II.q85.a4`). -/
def RespondeoBodyQ85 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  clause_q85_a1 M ∧ clause_q85_a2 M ∧ clause_q85_a3 M ∧ clause_q85_a4 M

/-- Question 86 sub-conjunction (`II-II.q86.a1` – `II-II.q86.a4`). -/
def RespondeoBodyQ86 (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  clause_q86_a1 M ∧ clause_q86_a2 M ∧ clause_q86_a3 M ∧ clause_q86_a4 M

/--
@provenance st_id="II-II.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Adoratio", "Sacrificium", "Oblatio", "Primitiae", "Religio", "Iustitia"]
@english_summary "Restrictive conjunction encoding Aquinas's core doctrinal theses across all 28 articles of ST II-II qq. 83-86 together with explicit ImplicitPremises (IP-0831..IP-0861) and full Disputatio soundness (27 bijective + non-bijective II-II.q83.a14). Negating any single conjunct yields a counterfeit-satisfiable mutant."
-/
def RespondeoBody (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  implicitPremisesBundle M ∧
  RespondeoBodyQ83 M ∧
  RespondeoBodyQ84 M ∧
  RespondeoBodyQ85 M ∧
  RespondeoBodyQ86 M

/-! ### Per-Article Adjudicated Theorems (All 28 Articles) -/

/--
@provenance st_id="II-II.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Ratio", "Intentio", "Simpliciter", "SecundumQuid"]
@english_summary "Prayer (oratio) is formally an act of practical reason—interpreting the will's desire to a superior (IP-0831)—not an act of the appetitive power simpliciter, though it proceeds from and moves with appetite secundum quid. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q83_a1 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0831_oratio_rationalis_et_causa_secunda ∧
    M.oratioEstActusRationisPracticae ∧
    ¬ M.oratioEstActusAppetitivaeSimpliciter ∧
    M.oratioInterpretaDesideriumVoluntatis ∧
    ¬ M.qualOratioAppetitus.simpliciter ratio_OratioAppetitus ∧
    M.qualOratioAppetitus.secundumQuid .propterDevotionemExcitatam ratio_OratioAppetitus ∧
    disputatio_3obj_1sc M id_II_II_q83_a1 .refutedPremise .distinguishedSecundumQuid .refutedPremise := by
  rcases hB with ⟨⟨hIP831, _⟩, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hRat, hNonApp, hInt, hNS, hSec, hDisp⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualOratioAppetitus ratio_OratioAppetitus .propterDevotionemExcitatam hNS hSec
  exact ⟨hIP831, hRat, hNonApp, hInt, hDist.1, hDist.2, hDisp⟩

/--
@provenance st_id="II-II.q83.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Conveniens", "Providentia", "PerSe", "NecessariumExSuppositione"]
@english_summary "It is becoming (conveniens) to pray: prayer does not alter immutable divine Providence, but acts per se as a secondary dispositive cause under NecessariumExSuppositione (IP-0831) through which rational creatures receive what God ordained to grant via prayer. [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q83_a2 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0831_oratio_rationalis_et_causa_secunda ∧
    M.orareEstConveniens ∧
    M.ordoModalis.conveniens M.orareEstConveniens ∧
    M.ordoModalis.possibile M.orareEstConveniens ∧
    ¬ M.oratioMutatDivinamProvidentiam ∧
    M.oratioEstCausaSecundaDispositiva ∧
    M.modusCausalitatisOrationis = .perSe ∧
    M.modusCausalitatisOrationis ≠ .perAccidens ∧
    M.ordoModalis.necessariumExSuppositione M.oratioEstCausaSecundaDispositiva ∧
    M.ordoModalis.possibile M.oratioEstCausaSecundaDispositiva ∧
    disputatio_3obj_1sc M id_II_II_q83_a2 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨hIP831, _⟩, ⟨_, hA2, _⟩, _⟩
  rcases hA2 with ⟨hConv, hModConv, hNonMut, hCausa, hModCaus, hSupp, hDisp⟩
  have hBridge := M.ip.bridge_ip_0831_causalitas_et_modalitas hIP831
  refine ⟨hIP831, hConv, hModConv, M.ordoModalis.conv_impl_poss _ hModConv,
    hNonMut, hCausa, hModCaus, ?_, hSupp,
    hBridge.2 M.ordoModalis M.oratioEstCausaSecundaDispositiva hSupp, hDisp⟩
  rw [hModCaus]
  exact hBridge.1

/--
@provenance st_id="II-II.q83.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Religio", "Latria"]
@english_summary "Prayer is properly an act of the virtue of religion (religio / latria), because by praying man subjects his mind to God and acknowledges Him as the principal author of all good things (IP-0831). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q83_a3 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0831_oratio_rationalis_et_causa_secunda ∧
    M.oratioEstActusReligionis ∧
    M.oratioProfiteturDeumAuctoremBonorum ∧
    disputatio_3obj_1sc M id_II_II_q83_a3 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨hIP831, _⟩, ⟨_, _, hA3, _⟩, _⟩
  exact ⟨hIP831, hA3.1, hA3.2.1, hA3.2.2⟩

/--
@provenance st_id="II-II.q83.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Latria", "Simpliciter", "SecundumQuid"]
@english_summary "We ought to pray to God alone simpliciter as the principal author of grace and beatitude, while praying to saints and angels secundum quid as secondary intercessors who obtain favors from God (IP-0831). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q83_a4 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0831_oratio_rationalis_et_causa_secunda ∧
    M.solusDeusOrandusUtPrincipalis ∧
    M.sanctiOrandiUtIntercessores ∧
    M.qualOratioAppetitus.simpliciter ratio_DeusPrincipalis ∧
    ¬ M.qualOratioAppetitus.simpliciter ratio_SanctusIntercessor ∧
    M.qualOratioAppetitus.secundumQuid .utIntercessorSecundarius ratio_SanctusIntercessor ∧
    disputatio_3obj_1sc M id_II_II_q83_a4 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨hIP831, _⟩, ⟨_, _, _, hA4, _⟩, _⟩
  rcases hA4 with ⟨hDeus, hSancti, hQS, hNS, hSec, hDisp⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualOratioAppetitus ratio_SanctusIntercessor .utIntercessorSecundarius hNS hSec
  exact ⟨hIP831, hDeus, hSancti, hQS, hDist.1, hDist.2, hDisp⟩

/--
@provenance st_id="II-II.q83.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Desiderium", "Ratio"]
@english_summary "In prayer we ought to ask for definite things (determinate petendum), because prayer interprets lawful rational desire, which properly aims at definite goods ordered to salvation (IP-0832). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q83_a5 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0832_ordo_petitionum_intentio_et_attentio ∧
    M.aliquidDeterminatePetendumInOratione ∧
    M.oratioDeterminataSequensDesiderium ∧
    disputatio_3obj_1sc M id_II_II_q83_a5 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨_, hIP832, _⟩, ⟨_, _, _, _, hA5, _⟩, _⟩
  exact ⟨hIP832, hA5.1, hA5.2.1, hA5.2.2⟩

/--
@provenance st_id="II-II.q83.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Beatitudo", "Simpliciter", "SecundumQuid"]
@english_summary "Man may lawfully ask God for temporal goods secundum quid—instrumentally insofar as they support life and aid attainment of beatitude—but not simpliciter as an ultimate end (IP-0832). [RES_1..4->OBJ_1..4:REFUTED_PREMISE]"
-/
theorem thm_II_II_q83_a6 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0832_ordo_petitionum_intentio_et_attentio ∧
    M.temporaliaPetendaUtInstrumentaAdBeatitudinem ∧
    ¬ M.temporaliaPetendaUtFinisUltimus ∧
    ¬ M.qualPetitioTemporalia.simpliciter ratio_BonaTemporalia ∧
    M.qualPetitioTemporalia.secundumQuid .utInstrumentumAdSalute ratio_BonaTemporalia ∧
    disputatio_4obj_1sc_refuted M id_II_II_q83_a6 := by
  rcases hB with ⟨⟨_, hIP832, _⟩, ⟨_, _, _, _, _, hA6, _⟩, _⟩
  rcases hA6 with ⟨hInst, hNonUlt, hNS, hSec, hDisp⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualPetitioTemporalia ratio_BonaTemporalia .utInstrumentumAdSalute hNS hSec
  exact ⟨hIP832, hInst, hNonUlt, hDist.1, hDist.2, hDisp⟩

/--
@provenance st_id="II-II.q83.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Virtus", "Beatitudo"]
@english_summary "We ought to pray for others because charity moves us to desire for our neighbors the same eternal and spiritual goods we ask for ourselves (IP-0832). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q83_a7 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0832_ordo_petitionum_intentio_et_attentio ∧
    M.proAliisOrandumExCaritate ∧
    disputatio_3obj_1sc M id_II_II_q83_a7 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨_, hIP832, _⟩, ⟨_, _, _, _, _, _, hA7, _⟩, _⟩
  exact ⟨hIP832, hA7.1, hA7.2⟩

/--
@provenance st_id="II-II.q83.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Charity obliges us to pray for our enemies in common prayers without excluding them from salvation, though we are not bound simpliciter to pray for each enemy individually except in special necessity (IP-0832). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2..3->OBJ_2..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q83_a8 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0832_ordo_petitionum_intentio_et_attentio ∧
    M.proInimicisOrandumInCommuni ∧
    ¬ M.proSingulisInimicisSemperSpecialiter ∧
    ¬ M.qualOratioProInimicis.simpliciter ratio_Inimicus ∧
    M.qualOratioProInimicis.secundumQuid .utInstrumentumAdSalute ratio_Inimicus ∧
    disputatio_3obj_1sc M id_II_II_q83_a8 .distinguishedSecundumQuid .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨_, hIP832, _⟩, ⟨_, _, _, _, _, _, _, hA8, _⟩, _⟩
  rcases hA8 with ⟨hCom, hNonSpec, hNS, hSec, hDisp⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualOratioProInimicis ratio_Inimicus .utInstrumentumAdSalute hNS hSec
  exact ⟨hIP832, hCom, hNonSpec, hDist.1, hDist.2, hDisp⟩

/--
@provenance st_id="II-II.q83.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Beatitudo", "Conveniens"]
@english_summary "The seven petitions of the Lord's Prayer are fittingly (conveniens) assigned, ordering our desires first to God's glory and our final end (beatitudo), then to the spiritual and temporal means thereto (IP-0832). [RES_1..5->OBJ_1..5:REFUTED_PREMISE]"
-/
theorem thm_II_II_q83_a9 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0832_ordo_petitionum_intentio_et_attentio ∧
    (∀ p : PetitioDominica, M.septemPetitionesConvenientes p) ∧
    M.ordoModalis.conveniens (∀ p : PetitioDominica, M.septemPetitionesConvenientes p) ∧
    M.ordoModalis.possibile (∀ p : PetitioDominica, M.septemPetitionesConvenientes p) ∧
    disputatio_5obj_1sc_refuted M id_II_II_q83_a9 := by
  rcases hB with ⟨⟨_, hIP832, _⟩, ⟨_, _, _, _, _, _, _, _, hA9, _⟩, _⟩
  rcases hA9 with ⟨hPet, hModConv, hDisp⟩
  exact ⟨hIP832, hPet, hModConv, M.ordoModalis.conv_impl_poss _ hModConv, hDisp⟩

/--
@provenance st_id="II-II.q83.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Ratio", "Natura", "ActusPurus"]
@english_summary "Prayer is proper to the rational creature—both composite humans and separated angels—since it presupposes reason and a superior, excluding both God (ActusPurus) and irrational animals (IP-0831). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q83_a10 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0831_oratio_rationalis_et_causa_secunda ∧
    M.orarePropriumRationalisCreaturae .substantiaCompositaRationalis ∧
    M.orarePropriumRationalisCreaturae .substantiaSeparataAngelus ∧
    ¬ M.orarePropriumRationalisCreaturae .actusPurusDeus ∧
    ¬ M.orarePropriumRationalisCreaturae .substantiaCorporeaBruta ∧
    disputatio_3obj_1sc M id_II_II_q83_a10 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨hIP831, _⟩, ⟨_, _, _, _, _, _, _, _, _, hA10, _⟩, _⟩
  rcases hA10 with ⟨hHum, hAng, hNonDeus, hNonBrut, hDisp⟩
  exact ⟨hIP831, hHum, hAng, hNonDeus, hNonBrut, hDisp⟩

/--
@provenance st_id="II-II.q83.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Beatitudo", "StatusViae"]
@english_summary "The saints in heaven (comprehensores and separated blessed souls) pray for wayfarers out of charity, cooperating with God's providence so that what He ordained to grant through their prayers is fulfilled (IP-0831). [RES_1..5->OBJ_1..5:REFUTED_PREMISE]"
-/
theorem thm_II_II_q83_a11 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0831_oratio_rationalis_et_causa_secunda ∧
    M.sanctiInPatriaOrentProNobis .comprehensorBeatus ∧
    M.sanctiInPatriaOrentProNobis .animaSeparataBeata ∧
    ¬ M.sanctiInPatriaOrentProNobis .damnatus ∧
    disputatio_5obj_1sc_refuted M id_II_II_q83_a11 := by
  rcases hB with ⟨⟨hIP831, _⟩, ⟨_, _, _, _, _, _, _, _, _, _, hA11, _⟩, _⟩
  rcases hA11 with ⟨hComp, hSep, hNonDam, hDisp⟩
  exact ⟨hIP831, hComp, hSep, hNonDam, hDisp⟩

/--
@provenance st_id="II-II.q83.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Intentio", "SecundumQuid"]
@english_summary "Common public prayer must be vocal to express communal worship, whereas private prayer is not strictly required to be vocal, using speech secundum quid to excite interior devotion and pay bodily homage (IP-0832). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q83_a12 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0832_ordo_petitionum_intentio_et_attentio ∧
    M.oratioCommunisDebetEsseVocalis ∧
    M.oratioPrivataVocalisPropterDevotionem ∧
    ¬ M.oratioSemperExNecessitateVocalis ∧
    disputatio_3obj_1sc M id_II_II_q83_a12 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨_, hIP832, _⟩, ⟨_, _, _, _, _, _, _, _, _, _, _, hA12, _⟩, _⟩
  rcases hA12 with ⟨hCom, hPriv, hNonSemp, hDisp⟩
  exact ⟨hIP832, hCom, hPriv, hNonSemp, hDisp⟩

/--
@provenance st_id="II-II.q83.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Attentio", "Intentio", "ActusHumanus", "StatusViae"]
@english_summary "Attention—at least by initial virtual intention in StatusViae.inVia—is required per se for attentive human prayer (actusHumanus vs. actusHominis, IP-0832), securing its meritorious and impetratory efficacy. [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q83_a13 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0832_ordo_petitionum_intentio_et_attentio ∧
    M.attentioRequiriturPerSeAdOrationem ∧
    M.intentioVirtualisSufficitInVia ∧
    M.genusActusOrationisAttentae = .actusHumanus ∧
    M.genusActusOrationisAttentae ≠ .actusHominis ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    disputatio_3obj_1sc M id_II_II_q83_a13 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨_, hIP832, _⟩, ⟨_, _, _, _, _, _, _, _, _, _, _, _, hA13, _⟩, _⟩
  rcases hA13 with ⟨hAtt, hVirt, hAct, hDisp⟩
  have hBridge := M.ip.bridge_ip_0832_actus_et_attentio hIP832
  refine ⟨hIP832, hAtt, hVirt, hAct, ?_, hBridge.2.1, hDisp⟩
  rw [hAct]
  exact hBridge.1

/--
@provenance st_id="II-II.q83.a14" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Intentio", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective Disputatio: prayer should NOT be prolonged simpliciter to the point of weariness, yet secundum quid it ought to be prolonged or frequent to sustain devotion (IP-0832); RES_4 explicitly qualifies SC_1. [RES_1..3->OBJ_1..3:REFUTED_PREMISE; RES_4->SC_1:QUALIFIED_SED_CONTRA]"
-/
theorem thm_II_II_q83_a14 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0832_ordo_petitionum_intentio_et_attentio ∧
    ¬ M.oratioDiuturnaSimpliciterCumTaedio ∧
    M.oratioDiuturnaSecundumDevotionemLicita ∧
    ¬ M.qualOratioDiuturna.simpliciter ratio_OratioDiuturna ∧
    M.qualOratioDiuturna.secundumQuid .propterDevotionemExcitatam ratio_OratioDiuturna ∧
    M.estArticulusNonBijectivus id_II_II_q83_a14 ∧
    M.numResponsiones id_II_II_q83_a14 = 4 ∧
    M.resolvitSedContra id_II_II_q83_a14 4 1 .qualifiedSedContra ∧
    disputatio_q83_a14 M := by
  rcases hB with ⟨⟨_, hIP832, _⟩, ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hA14, _⟩, _⟩
  rcases hA14 with ⟨hNonTaed, hSecDev, hNS, hSec, hDisp⟩
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualOratioDiuturna ratio_OratioDiuturna .propterDevotionemExcitatam hNS hSec
  exact ⟨hIP832, hNonTaed, hSecDev, hDist.1, hDist.2,
         hDisp.1, hDisp.2.2.2.1, hDisp.2.2.2.2.2.2.2, hDisp⟩

/--
@provenance st_id="II-II.q83.a15" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Gratia", "Beatitudo", "Virtus"]
@english_summary "Prayer proceeding from charity and grace is meritorious of eternal life (meritoria) and efficacious for impetrating what is rightly requested in conformity with God's will (IP-0832). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q83_a15 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0832_ordo_petitionum_intentio_et_attentio ∧
    M.oratioExCaritateEstMeritoria ∧
    M.oratioEstEfficaxAdImpetrandum ∧
    disputatio_3obj_1sc M id_II_II_q83_a15 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨_, hIP832, _⟩, ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hA15, _⟩, _⟩
  exact ⟨hIP832, hA15.1, hA15.2.1, hA15.2.2⟩

/--
@provenance st_id="II-II.q83.a16" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Gratia", "Virtus"]
@english_summary "Sinners lacking charity cannot merit condignly by prayer, yet they impetrate things conducive to salvation from God's mercy when their prayer rests on faith and humility (IP-0832). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q83_a16 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0832_ordo_petitionum_intentio_et_attentio ∧
    ¬ M.peccatoresMerenturDeCondigno ∧
    M.peccatoresImpetrantExMisericordiaEtFide ∧
    disputatio_3obj_1sc M id_II_II_q83_a16 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨_, hIP832, _⟩, ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hA16, _⟩, _⟩
  exact ⟨hIP832, hA16.1, hA16.2.1, hA16.2.2⟩

/--
@provenance st_id="II-II.q83.a17" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Conveniens", "Religio"]
@english_summary "The four Pauline species of prayer (obsecrationes, orationes, postulationes, gratiarum actiones; 1 Tim. 2:1) are fittingly (conveniens) distinguished according to the ordered acts of petition and thanksgiving (IP-0832). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q83_a17 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0832_ordo_petitionum_intentio_et_attentio ∧
    (∀ s : SpeciesOrationis, M.quattuorSpeciesOrationisConvenientes s) ∧
    M.ordoModalis.conveniens (∀ s : SpeciesOrationis, M.quattuorSpeciesOrationisConvenientes s) ∧
    M.ordoModalis.possibile (∀ s : SpeciesOrationis, M.quattuorSpeciesOrationisConvenientes s) ∧
    disputatio_3obj_1sc M id_II_II_q83_a17 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨_, hIP832, _⟩, ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hA17⟩, _⟩
  rcases hA17 with ⟨hSp, hModConv, hDisp⟩
  exact ⟨hIP832, hSp, hModConv, M.ordoModalis.conv_impl_poss _ hModConv, hDisp⟩

/--
@provenance st_id="II-II.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adoratio", "Latria", "Religio"]
@english_summary "Adoration (adoratio) is an act of latria or religion, because it exhibits reverence specifically to God's uncreated excellence (IP-0841). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q84_a1 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0841_adoratio_interior_exterior_et_locus ∧
    M.adoratioEstActusLatriae ∧
    M.adoratioExprimitReverentiamDeo ∧
    disputatio_3obj_1sc M id_II_II_q84_a1 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨_, _, hIP841, _⟩, _, ⟨hA1, _⟩, _⟩
  exact ⟨hIP841, hA1.1, hA1.2.1, hA1.2.2⟩

/--
@provenance st_id="II-II.q84.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adoratio", "IdemRe", "DifferensRatione", "SecundumQuid"]
@english_summary "Adoration consists principally in interior humiliation of mind toward God and secondarily in an exterior bodily sign, forming one unified act of worship (idemRe) conceptually distinct (differensRatione) in interior and exterior moments (IP-0841). [RES_1..2->OBJ_1..2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_II_II_q84_a2 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0841_adoratio_interior_exterior_et_locus ∧
    M.adoratioEstActusInteriorPrincipaliter ∧
    M.adoratioImportatSignumCorporaleExterius ∧
    M.distAdoratio.idemRe .adoratioInteriorPrincipalis .adoratioExteriorCorporalis ∧
    M.distAdoratio.differensRatione .adoratioInteriorPrincipalis .adoratioExteriorCorporalis ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe ratio_Adoratio ratio_Adoratio ∧
      D.differensRatione ratio_AdoratioInterior ratio_AdoratioExterior) ∧
    disputatio_3obj_1sc M id_II_II_q84_a2 .refutedPremise .refutedPremise .distinguishedSecundumQuid := by
  rcases hB with ⟨⟨_, _, hIP841, _⟩, _, ⟨_, hA2, _⟩, _⟩
  rcases hA2 with ⟨hInt, hExt, hIdem, hDiff, hDisp⟩
  have hBridge := M.ip.bridge_ip_0841_adoratio_distinctio_et_quoad_nos hIP841
  exact ⟨hIP841, hInt, hExt, hIdem, hDiff, hBridge.1, hDisp⟩

/--
@provenance st_id="II-II.q84.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adoratio", "QuoadSe", "QuoadNos", "Conveniens", "Simpliciter", "SecundumQuid"]
@english_summary "On God's part (quoad se), adoration requires no definite spatial place simpliciter because God is incorporeal and omnipresent; yet consecrated places are conveniens secundum quid quoad nos to dispose the human mind to devotion (IP-0841). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q84_a3 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0841_adoratio_interior_exterior_et_locus ∧
    ¬ M.adoratioRequiritLocusDeterminatumQuoadDeum ∧
    M.locusSacrusEstConveniensQuoadNos ∧
    ¬ M.qualLocusAdorationis.simpliciter ratio_LocusConsecratus ∧
    M.qualLocusAdorationis.secundumQuid .propterDevotionemExcitatam ratio_LocusConsecratus ∧
    M.locusAdorationisQuoadSe.quoadSe ∧
    ¬ M.locusAdorationisQuoadSe.quoadNos ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    disputatio_3obj_1sc M id_II_II_q84_a3 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨_, _, hIP841, _⟩, _, ⟨_, _, hA3⟩, _⟩
  rcases hA3 with ⟨hNonLoc, hConvNos, hNS, hSec, hQS, hNQN, hDisp⟩
  have hBridge := M.ip.bridge_ip_0841_adoratio_distinctio_et_quoad_nos hIP841
  have hDist := distinguo_simpliciter_secundumQuid
    M.qualLocusAdorationis ratio_LocusConsecratus .propterDevotionemExcitatam hNS hSec
  exact ⟨hIP841, hNonLoc, hConvNos, hDist.1, hDist.2, hQS, hNQN, hBridge.2, hDisp⟩

/--
@provenance st_id="II-II.q85.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sacrificium", "IusNaturale", "Sacramentum", "Determinatio", "ActusPurus"]
@english_summary "Offering sacrifice to God in general belongs to the natural law (IusNaturale), as natural reason prompts composite human beings to signify interior subjection to God (ActusPurus) by sensible signs, while specific ritual forms arise by positive or divine Determinatio (IP-0851). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q85_a1 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0851_sacrificium_ius_naturale_et_interioritas ∧
    M.sacrificiumEstDeIureNaturaliInCommuni ∧
    M.speciesIurisSacrificiiCommunis = .iusNaturale ∧
    M.speciesIurisSacrificiiCommunis ≠ .iusPositivum ∧
    M.determinatioRitusExLegePositivaVelDivina = .determinatio ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.actusPurusDeus ∧
    disputatio_3obj_1sc M id_II_II_q85_a1 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨_, _, _, hIP851, _⟩, _, _, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨hNat, hSp, hDet, hDisp⟩
  have hBridge := M.ip.bridge_ip_0851_sacrificium_ius_et_gradus hIP851
  refine ⟨hIP851, hNat, hSp, ?_, hDet, hBridge.2, hDisp⟩
  rw [hSp]
  exact hBridge.1

/--
@provenance st_id="II-II.q85.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sacrificium", "Latria", "Religio"]
@english_summary "Sacrifice must be offered to God alone (latria), because it is the supreme sensible sign professing total subjection to the First Principle and Last End (IP-0851). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q85_a2 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0851_sacrificium_ius_naturale_et_interioritas ∧
    M.sacrificiumSoliDeoOfferendum ∧
    disputatio_3obj_1sc M id_II_II_q85_a2 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨_, _, _, hIP851, _⟩, _, _, ⟨_, hA2, _⟩, _⟩
  exact ⟨hIP851, hA2.1, hA2.2⟩

/--
@provenance st_id="II-II.q85.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sacrificium", "Religio", "Virtus"]
@english_summary "Offering exterior sensible sacrifice is a special act of the virtue of religion, whereas interior spiritual sacrifice belongs generally to every virtuous act directed to God (IP-0851). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q85_a3 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0851_sacrificium_ius_naturale_et_interioritas ∧
    M.sacrificiumExteriusEstActusSpecialisReligionis ∧
    M.sacrificiumInteriusAdOmnemVirtutemPertinet ∧
    disputatio_3obj_1sc M id_II_II_q85_a3 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨_, _, _, hIP851, _⟩, _, _, ⟨_, _, hA3, _⟩, _⟩
  exact ⟨hIP851, hA3.1, hA3.2.1, hA3.2.2⟩

/--
@provenance st_id="II-II.q85.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sacrificium", "IusNaturale", "Determinatio"]
@english_summary "All human beings are bound to offer the interior sacrifice of a devoted mind, whereas not all are bound to offer the same exterior sacrifices, which depend on state, office, and positive Determinatio (IP-0851). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q85_a4 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0851_sacrificium_ius_naturale_et_interioritas ∧
    M.omnesTenenturAdSacrificiumInterius ∧
    ¬ M.omnesTenenturAdIdemSacrificiumExterius ∧
    disputatio_3obj_1sc M id_II_II_q85_a4 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨_, _, _, hIP851, _⟩, _, _, ⟨_, _, _, hA4⟩, _⟩
  exact ⟨hIP851, hA4.1, hA4.2.1, hA4.2.2⟩

/--
@provenance st_id="II-II.q86.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oblatio", "IusNaturale", "Determinatio", "Lex"]
@english_summary "Some oblations—those necessary for sustaining divine ministers and worship—fall under necessity of precept by natural and divine law (estLexVera), while others remain voluntary unless fixed by positive Determinatio (IP-0861). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q86_a1 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0861_oblationes_determinatio_et_dominium_iustum ∧
    estLexVera M.lexNaturalisCultus ∧
    M.lexNaturalisCultus.estOrdinatioRationis ∧
    M.lexNaturalisCultus.adBonumCommune ∧
    M.oblationesInCommuniDeNecessitatePraecepti ∧
    M.oblationesVoluntariaeSinePraeceptoSpeciali ∧
    disputatio_3obj_1sc M id_II_II_q86_a1 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨_, _, _, _, hIP861⟩, _, _, _, ⟨hA1, _⟩⟩
  rcases hA1 with ⟨hLex, hNec, hVol, hDisp⟩
  have hBridge := M.ip.bridge_ip_0861_determinatio_et_iustitia hIP861
  have hLexParts := hBridge.2.2 M.lexNaturalisCultus hLex
  exact ⟨hIP861, hLex, hLexParts.1, hLexParts.2, hNec, hVol, hDisp⟩

/--
@provenance st_id="II-II.q86.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oblatio", "Religio", "SecundumQuid"]
@english_summary "Oblations offered directly for divine worship are due to priests as mediators between God and the people, though secundum quid portions may be dispensed to the poor or other pious uses (IP-0861). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q86_a2 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0861_oblationes_determinatio_et_dominium_iustum ∧
    M.oblationesDebenturSacerdotibusUtMinistris ∧
    M.oblationesPossuntDispensariPauperibusSecundumQuid ∧
    disputatio_3obj_1sc M id_II_II_q86_a2 .refutedPremise .distinguishedSecundumQuid .refutedPremise := by
  rcases hB with ⟨⟨_, _, _, _, hIP861⟩, _, _, _, ⟨_, hA2, _⟩⟩
  exact ⟨hIP861, hA2.1, hA2.2.1, hA2.2.2⟩

/--
@provenance st_id="II-II.q86.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oblatio", "Iustitia", "MediumRei"]
@english_summary "Valid oblations presuppose rightful ownership under justice (MediumRei, IP-0861): a man may offer whatever he lawfully possesses unless barred by special prohibition or scandal, never goods unjustly acquired. [RES_1..2->OBJ_1..2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_II_II_q86_a3 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0861_oblationes_determinatio_et_dominium_iustum ∧
    M.oblatioExigitDominiumIustumMediumRei ∧
    ¬ M.licetOfferreDeRebusIniusteAcquisitis ∧
    M.mediumIustitiaeInOblatione = .mediumRei ∧
    M.mediumIustitiaeInOblatione ≠ .mediumRationis ∧
    disputatio_3obj_1sc M id_II_II_q86_a3 .refutedPremise .refutedPremise .distinguishedSecundumQuid := by
  rcases hB with ⟨⟨_, _, _, _, hIP861⟩, _, _, _, ⟨_, _, hA3, _⟩⟩
  rcases hA3 with ⟨hDom, hNonIniust, hMed, hDisp⟩
  have hBridge := M.ip.bridge_ip_0861_determinatio_et_iustitia hIP861
  refine ⟨hIP861, hDom, hNonIniust, hMed, ?_, hDisp⟩
  rw [hMed]
  exact hBridge.2.1

/--
@provenance st_id="II-II.q86.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Primitiae", "IusNaturale", "Determinatio"]
@english_summary "Mosaic first-fruits (primitiae) in their specific ceremonial quota rested on positive Determinatio rather than immutable IusNaturale, though the general natural-law duty to honor God and sustain ministers remains (IP-0861). [RES_1..3->OBJ_1..3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q86_a4 (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_0861_oblationes_determinatio_et_dominium_iustum ∧
    M.primitiaeExLegeVeteriPerDeterminationem ∧
    ¬ M.primitiaeInSpecieDeIureNaturaliImmutabili ∧
    M.sustentatioMinistrorumRemanetDeIureNaturali ∧
    DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio ∧
    disputatio_3obj_1sc M id_II_II_q86_a4 .refutedPremise .refutedPremise .refutedPremise := by
  rcases hB with ⟨⟨_, _, _, _, hIP861⟩, _, _, _, ⟨_, _, _, hA4⟩⟩
  rcases hA4 with ⟨hDet, hNonImm, hSust, hDisp⟩
  have hBridge := M.ip.bridge_ip_0861_determinatio_et_iustitia hIP861
  exact ⟨hIP861, hDet, hNonImm, hSust, hBridge.1, hDisp⟩

/-! ### Landmark Non-Bijective Disputatio & Cluster Synthesis Theorems -/

/--
Explicit certificate for the sole non-bijective Disputatio article (`II-II.q83.a14`):
3 objections, 1 `Sed contra`, 4 replies, with `RES_4 -> SC_1 : QUALIFIED_SED_CONTRA`.
-/
theorem disputatio_II_II_q83_a14_non_bijective
    (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q83_a14 ∧
    M.numObiectiones id_II_II_q83_a14 = 3 ∧
    M.numSedContra id_II_II_q83_a14 = 1 ∧
    M.numResponsiones id_II_II_q83_a14 = 4 ∧
    M.resolvit id_II_II_q83_a14 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q83_a14 2 2 .refutedPremise ∧
    M.resolvit id_II_II_q83_a14 3 3 .refutedPremise ∧
    M.resolvitSedContra id_II_II_q83_a14 4 1 .qualifiedSedContra :=
  (thm_II_II_q83_a14 M hB).2.2.2.2.2.2.2.2

/--
Aggregate certificate linking the four treatises of `II_II_Q83_Q86_DeIustitia`
(prayer, adoration, sacrifice, oblations/first-fruits) as acts of religion (`latria`)
grounded in `IusNaturale` and `Iustitia`.
-/
theorem thm_cluster_all_28
    (M : II_II_Q83_Q86_DeIustitiaState) (hB : RespondeoBody M) :
    M.oratioEstActusReligionis ∧
    M.solusDeusOrandusUtPrincipalis ∧
    M.adoratioEstActusLatriae ∧
    M.adoratioEstActusInteriorPrincipaliter ∧
    M.sacrificiumEstDeIureNaturaliInCommuni ∧
    M.sacrificiumSoliDeoOfferendum ∧
    M.oblationesInCommuniDeNecessitatePraecepti ∧
    M.oblatioExigitDominiumIustumMediumRei ∧
    M.estArticulusNonBijectivus id_II_II_q83_a14 :=
  ⟨(thm_II_II_q83_a3 M hB).2.1,
   (thm_II_II_q83_a4 M hB).2.1,
   (thm_II_II_q84_a1 M hB).2.1,
   (thm_II_II_q84_a2 M hB).2.1,
   (thm_II_II_q85_a1 M hB).2.1,
   (thm_II_II_q85_a2 M hB).2.1,
   (thm_II_II_q86_a1 M hB).2.2.2.2.1,
   (thm_II_II_q86_a3 M hB).2.1,
   (thm_II_II_q83_a14 M hB).2.2.2.2.2.1⟩

end FormalSumma.Adjudicated.II_II_Q83_Q86_DeIustitia
