import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.III_Q71_Q72_DeBaptismoEtConfirmatione

/-!
@cluster "III_Q71_Q72_DeBaptismoEtConfirmatione"
@part "III"
@articles 16
@authorship AUTHENTIC_ST
@register S4_SACRAMENTAL
@provenance st_id="III.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Esse", "Virtus", "Gratia", "Motus", "Conveniens", "Ratio", "Natura", "CharacterSacramentalis", "CausaPrincipalis", "CausaInstrumentalis", "OrdoSacramentalis", "NecessariumExSuppositione", "Simpliciter", "SecundumQuid"]
@english_summary "Adjudicated formalization of Summa Theologiae III, qq. 71-72 (16 articles): the preparatory rites for Baptism (q. 71: catechism, exorcism, real dispositional efficacy of sacramentals, ministerial instrumentality) and the Sacrament of Confirmation (q. 72: sacramental status, chrism as compound matter, prior episcopal consecration, Trinitarian-cruciform form, indelible character, presupposition of Baptism, sanctifying grace, universal recipients, forehead unction, confirmed sponsor, ordinary episcopal ministry, and liturgical rite). Integrates ImplicitPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione (IP-0711..IP-0715), certifies zero non-bijective Disputatio articles while explicitly modeling all three resolution modes (including DISTINGUISHED_SECUNDUM_QUID on III.q72.a2, a3, a9), and exposes an open carrier state for Verifier instantiation and mutant falsification."
-/

namespace FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q71_Q72_DeBaptismoEtConfirmatione

/-! ### Support Types & Canonical Article Identifiers -/

/-- Dialectical resolution mode linking `Respondeo` or `Ad n` replies to `Videtur quod` objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | absorbedInRespondeo
  deriving DecidableEq, Repr

/-- Directed edge in an article's many-to-many *Disputatio* resolution graph. -/
structure NexusDisputationis where
  articulus : ArticulusId
  objIndex  : Nat
  resIndex  : Option Nat
  modus     : ModusResolutionis
  deriving DecidableEq, Repr

/-- Static census entry summarizing an article's *Disputatio* shape. -/
structure CensusDisputationis where
  articulus       : ArticulusId
  numObiectiones  : Nat
  numSedContra    : Nat
  numResponsiones : Nat
  estBiectiva     : Bool
  deriving DecidableEq, Repr

/-- Distinction between adults using reason and infants lacking the use of reason (`III.q71.a1`). -/
inductive CatechizandusGenus where
  | adultusRationeUtens
  | infansSineUsuRationis
  deriving DecidableEq, Repr

/-- Twofold impediment removed prior to Baptism (`III.q71.a2`–`a3`). -/
inductive ImpedimentumBaptismi where
  | extrinsicumDaemonicum
  | intrinsicumSensuumExPeccato
  deriving DecidableEq, Repr

/-- Causal rank separating principal sacraments from preparatory sacramentals (`III.q71.a3`). -/
inductive GenusSacramentalisActus where
  | sacramentumPrincipale
  | sacramentalePraeparatorium
  | signumNudumTantum
  deriving DecidableEq, Repr

/-- Compound material components of sacred chrism (`III.q72.a2`). -/
inductive ComponentumChrismatis where
  | oleumOlivae
  | balsamum
  deriving DecidableEq, Repr

/-- Essential structural elements of Confirmation's sacramental form (`III.q72.a4`). -/
inductive ElementumFormaeConfirmationis where
  | signumCrucis
  | confirmatioChrismateSalutis
  | invocatioTrinitatis
  deriving DecidableEq, Repr

/-- Recipient conditions regarding baptismal character and age/status (`III.q72.a6`, `a8`). -/
inductive StatusConfirmandi where
  | infansBaptizatus
  | adultusBaptizatus
  | moribundusBaptizatus
  | nonBaptizatus
  deriving DecidableEq, Repr

/-- Distinct subject carrier for qualified (`simpliciter` vs. `secundum quid`) predications across `ST III, q. 72`. -/
inductive SubiectumConfirmationis where
  | ritusConfirmationis
  | chrismaOlivaeEtBalsami
  | consecratioEpiscopalis
  | unctioInFronte
  | ministeriumConfirmationis
  deriving DecidableEq, Repr

/-- Ecclesial liturgical components of the Confirmation rite (`III.q72.a12`). -/
inductive ElementumRitusConfirmationis where
  | ieiuniumCumDispensatione
  | tempusSolemnisPentecostes
  | consecratioInCoenaDomini
  | impositioManuumEtUnctio
  | osculumPacis
  deriving DecidableEq, Repr

/-- Qualified (`secundum quid`) respects used in Scholastic `distinguo` resolutions across `qq. 71–72`. -/
inductive RespectusSacramentalis where
  | necessitasConfirmationis
  | necessitasAdPerfectionemSalutis
  | chrismaUtMateria
  | materiaCompositaChrismatis
  | consecratioChrismatis
  | consecratioPraeambulaUtInstrumentum
  | unctioConfirmationis
  | locusFrontisPropterPudoremEtTimorem
  | potestasOrdinariaEpiscopi
  | plenitudoPotestatisPapalis
  | exDispensatioPapaliPlenitudinis
  deriving DecidableEq, Repr

/-- Canonical register tag shared across the cluster (`S4_SACRAMENTAL`). -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S4_SACRAMENTAL

/-- Canonical `ArticulusId` constants for `ST III, qq. 71–72` (16 articles). -/
abbrev id_III_q71_a1  : ArticulusId := ⟨"III.q71.a1"⟩
abbrev id_III_q71_a2  : ArticulusId := ⟨"III.q71.a2"⟩
abbrev id_III_q71_a3  : ArticulusId := ⟨"III.q71.a3"⟩
abbrev id_III_q71_a4  : ArticulusId := ⟨"III.q71.a4"⟩
abbrev id_III_q72_a1  : ArticulusId := ⟨"III.q72.a1"⟩
abbrev id_III_q72_a2  : ArticulusId := ⟨"III.q72.a2"⟩
abbrev id_III_q72_a3  : ArticulusId := ⟨"III.q72.a3"⟩
abbrev id_III_q72_a4  : ArticulusId := ⟨"III.q72.a4"⟩
abbrev id_III_q72_a5  : ArticulusId := ⟨"III.q72.a5"⟩
abbrev id_III_q72_a6  : ArticulusId := ⟨"III.q72.a6"⟩
abbrev id_III_q72_a7  : ArticulusId := ⟨"III.q72.a7"⟩
abbrev id_III_q72_a8  : ArticulusId := ⟨"III.q72.a8"⟩
abbrev id_III_q72_a9  : ArticulusId := ⟨"III.q72.a9"⟩
abbrev id_III_q72_a10 : ArticulusId := ⟨"III.q72.a10"⟩
abbrev id_III_q72_a11 : ArticulusId := ⟨"III.q72.a11"⟩
abbrev id_III_q72_a12 : ArticulusId := ⟨"III.q72.a12"⟩

/-- Static *Disputatio* census matching the packet metadata: 16 bijective articles, 0 non-bijective. -/
def censusCluster : List CensusDisputationis := [
  ⟨id_III_q71_a1,  3, 1, 3, true⟩,
  ⟨id_III_q71_a2,  3, 1, 3, true⟩,
  ⟨id_III_q71_a3,  4, 1, 4, true⟩,
  ⟨id_III_q71_a4,  3, 1, 3, true⟩,
  ⟨id_III_q72_a1,  4, 1, 4, true⟩,
  ⟨id_III_q72_a2,  4, 1, 4, true⟩,
  ⟨id_III_q72_a3,  3, 1, 3, true⟩,
  ⟨id_III_q72_a4,  3, 1, 3, true⟩,
  ⟨id_III_q72_a5,  3, 1, 3, true⟩,
  ⟨id_III_q72_a6,  3, 1, 3, true⟩,
  ⟨id_III_q72_a7,  3, 1, 3, true⟩,
  ⟨id_III_q72_a8,  4, 1, 4, true⟩,
  ⟨id_III_q72_a9,  3, 1, 3, true⟩,
  ⟨id_III_q72_a10, 3, 1, 3, true⟩,
  ⟨id_III_q72_a11, 3, 1, 3, true⟩,
  ⟨id_III_q72_a12, 3, 1, 3, true⟩
]

/-- Every article in `III_Q71_Q72_DeBaptismoEtConfirmatione` has a bijective *Disputatio* map
(non-bijective Disputatio articles: none). -/
theorem censusCluster_all_bijective :
    ∀ c ∈ censusCluster, c.estBiectiva = true ∧ c.numObiectiones = c.numResponsiones := by
  decide

/-! ### Open Canonical Carrier State (`III_Q71_Q72_DeBaptismoEtConfirmationeState`) -/

/--
@provenance st_id="III.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Virtus", "CharacterSacramentalis", "CausaPrincipalis", "CausaInstrumentalis", "OrdoSacramentalis", "Simpliciter", "SecundumQuid"]
@english_summary "Open canonical carrier state for ST III, qq. 71-72 (16 articles). All doctrinal assertions, ImplicitPremises (IP-0711..IP-0715), and Disputatio soundness laws reside in RespondeoBody so an external Verifier can instantiate Ω₀ and flip individual fields for counterfeit-satisfiable mutants."
-/
structure III_Q71_Q72_DeBaptismoEtConfirmationeState where
  -- Explicit isolated Scholastic/Aristotelian/Patristic bridge premises (`IP-0711`..`IP-0715`)
  ip : ImplicitPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione
  -- Kernel modal, analogical, causal, and conceptual-distinction anchors
  ordoModalis             : OrdoModalis
  distinctioGratiae       : DistinctioReEtRatione Ratio
  modusExorcismiCausalis  : CausalitasModus
  analogiaSacramentalium  : AnalogiaEntis

  -- Question 71: Preparatory Rites for Baptism (aa. 1-4)
  -- Article 1: Catechism preceding Baptism
  baptismusEstSacramentumFidei    : Prop
  catechismusPraecedereDebet      : Prop
  fidesExAudituAdultorum          : Prop
  ecclesiaSuppletVicariamFidem    : CatechizandusGenus → Prop
  -- Article 2: Exorcism preceding Baptism
  exorcismusPraecedereDebet       : Prop
  opusSapiensPriusRemovetObex     : Prop
  exorcismusComprimitDaemonem     : Prop
  exorcismusDispensabilisInCasu   : Prop
  -- Article 3: Efficacy of catechism and exorcism (sacramentals vs. mere signs)
  exorcismusNonEstSignumTantum    : Prop
  exorcismusEfficitRemotionem     : ImpedimentumBaptismi → Prop
  genusExorcismi                  : GenusSacramentalisActus
  exorcismusConfertGratiamPrincip : Prop
  -- Article 4: Ministerial order in catechizing and exorcizing
  catechizareEtExorcizareSacerdotis : Prop
  ministerUtInstrumentumSecundarium : ModusCausalitatisSacramentalis → Prop
  ministriInferioresSubSacerdote    : Prop

  -- Question 72: The Sacrament of Confirmation (aa. 1-12)
  -- Article 1: Confirmation as a true sacrament
  confirmatioEstVerumSacramentum  : Prop
  distinctaAGenerationePerAugment : Prop
  confirmatioConfertRoburSpiritus : Prop
  necessitasConfirmationisQual    : QualifiedPred SubiectumConfirmationis RespectusSacramentalis
  -- Article 2: Chrism as fitting matter (`RES_2->OBJ_2` distinguished)
  chrismaEstConveniensMateria     : Prop
  chrismaComponiturEx             : ComponentumChrismatis → Prop
  materiaConfirmationisQual       : QualifiedPred SubiectumConfirmationis RespectusSacramentalis
  -- Article 3: Prior episcopal consecration of chrism (`RES_2->OBJ_2` distinguished)
  consecratioChrismatisNecessaria : Prop
  christusNonUsusUnctioneVisibili : Prop
  chrismaRequiritFormamInstrumenti : Prop
  consecratioChrismatisQual       : QualifiedPred SubiectumConfirmationis RespectusSacramentalis
  -- Article 4: Proper form of Confirmation
  formaConfirmationisConveniens   : Prop
  formaExprimit                   : ElementumFormaeConfirmationis → Prop
  verbaFormaeSpecificant          : Prop
  -- Article 5: Imprinting of the Confirmation character
  confirmatioImprimitCharacterem  : Prop
  characterPotentiaAdPugnam       : Prop
  characterConfirmationisIndeleb  : Prop
  -- Article 6: Presupposition of the baptismal character
  characterPraesupponitBaptismum  : Prop
  augmentumPraesupponitGen        : Prop
  potestasDeiNonAlligaturSacr     : Prop
  validitasConfirmationisSubiecti : StatusConfirmandi → Prop
  -- Article 7: Bestowal of sanctifying grace
  confirmatioConfertGratiam       : Prop
  missioSpiritusSemperCumGratia   : Prop
  additSpecialemGratiamRoboris    : Prop
  -- Article 8: Universal recipients among the baptized
  confirmatioDandaOmnibusBapt     : Prop
  competitSubiecto                : StatusConfirmandi → Prop
  animaIndifferensAetatiEtSexui   : Prop
  -- Article 9: Unction on the forehead (`RES_3->OBJ_3` distinguished)
  confirmatioDandaInFronte        : Prop
  fronsSedesPudorisEtTimoris      : Prop
  locusUnctionisQual              : QualifiedPred SubiectumConfirmationis RespectusSacramentalis
  -- Article 10: Need for a confirmed sponsor
  confirmandusIndigetPatrino      : Prop
  patrinusIpseConfirmatusDebet    : Prop
  sustentatioUtTironisInMilitia   : Prop
  -- Article 11: Ordinary episcopal ministry
  confirmatioPerSolosEpiscoposOrd : Prop
  ultimaConsummatioSupremaeArti   : Prop
  ministerConfirmationisOrdo      : OrdoSacramentalis → Prop
  dispensatioPapalisQual          : QualifiedPred SubiectumConfirmationis RespectusSacramentalis
  -- Article 12: Fittingness of the ecclesial rite
  ritusConfirmationisConveniens   : Prop
  praesentiaChristiPromissa       : Prop
  elementumRitusServatur          : ElementumRitusConfirmationis → Prop

  -- Open Dialectical Disputatio state
  respondeoHold  : ArticulusId → Prop
  sedContraHold  : ArticulusId → Nat → Prop
  responsioHold  : ArticulusId → Nat → Prop
  obiectioHold   : ArticulusId → Nat → Prop
  nexusResolvit  : NexusDisputationis → Prop

/-! ### Dialectical Soundness & Implicit-Premise Predicates -/

/-- Disputatio soundness across all three resolution modes (`refutedPremise`,
`distinguishedSecundumQuid`, `absorbedInRespondeo`), even though this cluster has zero
non-bijective articles. -/
def DisputatioSoundness (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.refutedPremise⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.distinguishedSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i, M.nexusResolvit ⟨a, i, none, ModusResolutionis.absorbedInRespondeo⟩ →
    M.respondeoHold a ∧ ¬ M.obiectioHold a i)

/-- Explicit conjunction of the five Scholastic/Aristotelian/Patristic bridge premises (`IP-0711`..`IP-0715`). -/
def ImplicitPremisesActive (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.ip.ip_0711_gratia_praesupponit_naturam_et_vicaria_fides ∧
  M.ip.ip_0712_remotio_prohibentis_et_sacramentalia ∧
  M.ip.ip_0713_analogia_generationis_augmenti_et_prioritas ∧
  M.ip.ip_0714_hylomorphismus_chrismatis_et_missio_spiritus ∧
  M.ip.ip_0715_hierarchia_consummativa_et_signum_frontis

/-! ### Per-Article Doctrinal & Dialectical Bodies (16 Articles) -/

/-- `III.q71.a1`: Catechism fittingly precedes Baptism as the sacrament of faith; infants receive vicarious faith via Mother Church. -/
def Body_III_q71_a1 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.baptismusEstSacramentumFidei ∧
  M.catechismusPraecedereDebet ∧
  M.fidesExAudituAdultorum ∧
  M.ecclesiaSuppletVicariamFidem CatechizandusGenus.infansSineUsuRationis ∧
  M.respondeoHold id_III_q71_a1 ∧
  M.sedContraHold id_III_q71_a1 1 ∧
  M.nexusResolvit ⟨id_III_q71_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q71_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q71_a1, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q71.a2`: Exorcism precedes Baptism to repel demonic hindrance before conferring grace, though dispensable in necessity. -/
def Body_III_q71_a2 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.exorcismusPraecedereDebet ∧
  M.opusSapiensPriusRemovetObex ∧
  M.exorcismusComprimitDaemonem ∧
  M.exorcismusDispensabilisInCasu ∧
  M.respondeoHold id_III_q71_a2 ∧
  M.sedContraHold id_III_q71_a2 1 ∧
  M.nexusResolvit ⟨id_III_q71_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q71_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q71_a2, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q71.a3`: Baptismal exorcism and catechism are sacramentals removing twofold impediments, neither mere signs nor grace-conferring sacraments (4 OBJ / 4 RES). -/
def Body_III_q71_a3 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.exorcismusNonEstSignumTantum ∧
  M.exorcismusEfficitRemotionem ImpedimentumBaptismi.extrinsicumDaemonicum ∧
  M.exorcismusEfficitRemotionem ImpedimentumBaptismi.intrinsicumSensuumExPeccato ∧
  M.genusExorcismi = GenusSacramentalisActus.sacramentalePraeparatorium ∧
  ¬ M.exorcismusConfertGratiamPrincip ∧
  M.modusExorcismiCausalis = CausalitasModus.perSe ∧
  M.analogiaSacramentalium = AnalogiaEntis.analogiaAttributionis ∧
  M.respondeoHold id_III_q71_a3 ∧
  M.sedContraHold id_III_q71_a3 1 ∧
  M.nexusResolvit ⟨id_III_q71_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q71_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q71_a3, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q71_a3, 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q71.a4`: Catechizing and exorcizing belong principally to the priest, with inferior ministers acting as secondary instrumental agents. -/
def Body_III_q71_a4 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.catechizareEtExorcizareSacerdotis ∧
  M.ministerUtInstrumentumSecundarium ModusCausalitatisSacramentalis.causaInstrumentalis ∧
  ¬ M.ministerUtInstrumentumSecundarium ModusCausalitatisSacramentalis.causaPrincipalis ∧
  M.ministriInferioresSubSacerdote ∧
  M.respondeoHold id_III_q71_a4 ∧
  M.sedContraHold id_III_q71_a4 1 ∧
  M.nexusResolvit ⟨id_III_q71_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q71_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q71_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q72.a1`: Confirmation is a true sacrament distinct from Baptism, conferring spiritual growth/strength necessary for perfection of salvation (4 OBJ / 4 RES). -/
def Body_III_q72_a1 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.confirmatioEstVerumSacramentum ∧
  M.distinctaAGenerationePerAugment ∧
  M.confirmatioConfertRoburSpiritus ∧
  ¬ M.necessitasConfirmationisQual.simpliciter SubiectumConfirmationis.ritusConfirmationis ∧
  M.necessitasConfirmationisQual.secundumQuid
    RespectusSacramentalis.necessitasAdPerfectionemSalutis
    SubiectumConfirmationis.ritusConfirmationis ∧
  M.ordoModalis.conveniens M.confirmatioEstVerumSacramentum ∧
  ¬ M.ordoModalis.necessariumAbsolute M.confirmatioEstVerumSacramentum ∧
  M.respondeoHold id_III_q72_a1 ∧
  M.sedContraHold id_III_q72_a1 1 ∧
  M.nexusResolvit ⟨id_III_q72_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a1, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a1, 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q72.a2`: Chrism (olive oil and balm) is the fitting compound matter of Confirmation (`RES_2->OBJ_2` distinguished; 4 OBJ / 4 RES). -/
def Body_III_q72_a2 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.chrismaEstConveniensMateria ∧
  M.chrismaComponiturEx ComponentumChrismatis.oleumOlivae ∧
  M.chrismaComponiturEx ComponentumChrismatis.balsamum ∧
  ¬ M.materiaConfirmationisQual.simpliciter SubiectumConfirmationis.chrismaOlivaeEtBalsami ∧
  M.materiaConfirmationisQual.secundumQuid
    RespectusSacramentalis.materiaCompositaChrismatis
    SubiectumConfirmationis.chrismaOlivaeEtBalsami ∧
  M.respondeoHold id_III_q72_a2 ∧
  M.sedContraHold id_III_q72_a2 1 ∧
  M.nexusResolvit ⟨id_III_q72_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a2, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a2, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a2, 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q72.a3`: Prior episcopal consecration of chrism is essential to Confirmation (`RES_2->OBJ_2` distinguished). -/
def Body_III_q72_a3 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.consecratioChrismatisNecessaria ∧
  M.christusNonUsusUnctioneVisibili ∧
  M.chrismaRequiritFormamInstrumenti ∧
  ¬ M.consecratioChrismatisQual.simpliciter SubiectumConfirmationis.consecratioEpiscopalis ∧
  M.consecratioChrismatisQual.secundumQuid
    RespectusSacramentalis.consecratioPraeambulaUtInstrumentum
    SubiectumConfirmationis.consecratioEpiscopalis ∧
  M.respondeoHold id_III_q72_a3 ∧
  M.sedContraHold id_III_q72_a3 1 ∧
  M.nexusResolvit ⟨id_III_q72_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a3, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q72.a4`: The proper form of Confirmation expresses the sign of the cross, chrism of salvation, and Trinity. -/
def Body_III_q72_a4 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.formaConfirmationisConveniens ∧
  M.formaExprimit ElementumFormaeConfirmationis.signumCrucis ∧
  M.formaExprimit ElementumFormaeConfirmationis.confirmatioChrismateSalutis ∧
  M.formaExprimit ElementumFormaeConfirmationis.invocatioTrinitatis ∧
  M.verbaFormaeSpecificant ∧
  M.respondeoHold id_III_q72_a4 ∧
  M.sedContraHold id_III_q72_a4 1 ∧
  M.nexusResolvit ⟨id_III_q72_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q72.a5`: Confirmation imprints an indelible spiritual character deputing the faithful to public spiritual combat. -/
def Body_III_q72_a5 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.confirmatioImprimitCharacterem ∧
  M.characterPotentiaAdPugnam ∧
  M.characterConfirmationisIndeleb ∧
  M.respondeoHold id_III_q72_a5 ∧
  M.sedContraHold id_III_q72_a5 1 ∧
  M.nexusResolvit ⟨id_III_q72_a5, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a5, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a5, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q72.a6`: The character of Confirmation necessarily presupposes the baptismal character, saving God's unbound power. -/
def Body_III_q72_a6 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.characterPraesupponitBaptismum ∧
  M.augmentumPraesupponitGen ∧
  M.potestasDeiNonAlligaturSacr ∧
  M.validitasConfirmationisSubiecti StatusConfirmandi.infansBaptizatus ∧
  M.validitasConfirmationisSubiecti StatusConfirmandi.adultusBaptizatus ∧
  ¬ M.validitasConfirmationisSubiecti StatusConfirmandi.nonBaptizatus ∧
  M.respondeoHold id_III_q72_a6 ∧
  M.sedContraHold id_III_q72_a6 1 ∧
  M.nexusResolvit ⟨id_III_q72_a6, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a6, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a6, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q72.a7`: Confirmation bestows sanctifying grace, augmenting common grace with special strength for confession. -/
def Body_III_q72_a7 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.confirmatioConfertGratiam ∧
  M.missioSpiritusSemperCumGratia ∧
  M.additSpecialemGratiamRoboris ∧
  M.distinctioGratiae.idemRe ⟨"gratia_communis"⟩ ⟨"gratia_baptismi_et_confirmationis"⟩ ∧
  M.distinctioGratiae.differensRatione ⟨"gratia_baptismi"⟩ ⟨"gratia_confirmationis"⟩ ∧
  M.respondeoHold id_III_q72_a7 ∧
  M.sedContraHold id_III_q72_a7 1 ∧
  M.nexusResolvit ⟨id_III_q72_a7, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a7, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a7, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q72.a8`: Confirmation should be given to all baptized persons regardless of age, sex, or proximity to death (4 OBJ / 4 RES). -/
def Body_III_q72_a8 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.confirmatioDandaOmnibusBapt ∧
  M.competitSubiecto StatusConfirmandi.infansBaptizatus ∧
  M.competitSubiecto StatusConfirmandi.adultusBaptizatus ∧
  M.competitSubiecto StatusConfirmandi.moribundusBaptizatus ∧
  ¬ M.competitSubiecto StatusConfirmandi.nonBaptizatus ∧
  M.animaIndifferensAetatiEtSexui ∧
  M.respondeoHold id_III_q72_a8 ∧
  M.sedContraHold id_III_q72_a8 1 ∧
  M.nexusResolvit ⟨id_III_q72_a8, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a8, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a8, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a8, 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q72.a9`: Confirmation is given on the forehead where fear and shame appear (`RES_3->OBJ_3` distinguished). -/
def Body_III_q72_a9 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.confirmatioDandaInFronte ∧
  M.fronsSedesPudorisEtTimoris ∧
  ¬ M.locusUnctionisQual.simpliciter SubiectumConfirmationis.unctioInFronte ∧
  M.locusUnctionisQual.secundumQuid
    RespectusSacramentalis.locusFrontisPropterPudoremEtTimorem
    SubiectumConfirmationis.unctioInFronte ∧
  M.respondeoHold id_III_q72_a9 ∧
  M.sedContraHold id_III_q72_a9 1 ∧
  M.nexusResolvit ⟨id_III_q72_a9, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a9, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a9, 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q72.a10`: He who is confirmed needs a confirmed sponsor to hold and support him as a recruit in spiritual combat. -/
def Body_III_q72_a10 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.confirmandusIndigetPatrino ∧
  M.patrinusIpseConfirmatusDebet ∧
  M.sustentatioUtTironisInMilitia ∧
  M.respondeoHold id_III_q72_a10 ∧
  M.sedContraHold id_III_q72_a10 1 ∧
  M.nexusResolvit ⟨id_III_q72_a10, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a10, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a10, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q72.a11`: Only a bishop ordinarily confers Confirmation as final completion belongs to the supreme hierarchical power. -/
def Body_III_q72_a11 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.confirmatioPerSolosEpiscoposOrd ∧
  M.ultimaConsummatioSupremaeArti ∧
  M.ministerConfirmationisOrdo OrdoSacramentalis.episcopus ∧
  ¬ M.ministerConfirmationisOrdo OrdoSacramentalis.presbyter ∧
  ¬ M.ministerConfirmationisOrdo OrdoSacramentalis.diaconus ∧
  ¬ M.dispensatioPapalisQual.simpliciter SubiectumConfirmationis.ministeriumConfirmationis ∧
  M.dispensatioPapalisQual.secundumQuid
    RespectusSacramentalis.exDispensatioPapaliPlenitudinis
    SubiectumConfirmationis.ministeriumConfirmationis ∧
  M.respondeoHold id_III_q72_a11 ∧
  M.sedContraHold id_III_q72_a11 1 ∧
  M.nexusResolvit ⟨id_III_q72_a11, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a11, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a11, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q72.a12`: The liturgical rite of Confirmation is fittingly ordered by the Church under Christ's promised presence. -/
def Body_III_q72_a12 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.ritusConfirmationisConveniens ∧
  M.praesentiaChristiPromissa ∧
  M.elementumRitusServatur ElementumRitusConfirmationis.ieiuniumCumDispensatione ∧
  M.elementumRitusServatur ElementumRitusConfirmationis.tempusSolemnisPentecostes ∧
  M.elementumRitusServatur ElementumRitusConfirmationis.consecratioInCoenaDomini ∧
  M.elementumRitusServatur ElementumRitusConfirmationis.impositioManuumEtUnctio ∧
  M.elementumRitusServatur ElementumRitusConfirmationis.osculumPacis ∧
  M.respondeoHold id_III_q72_a12 ∧
  M.sedContraHold id_III_q72_a12 1 ∧
  M.nexusResolvit ⟨id_III_q72_a12, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a12, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q72_a12, 3, some 3, ModusResolutionis.refutedPremise⟩

/-! ### Restrictive Conjunction `RespondeoBody` -/

/-- Restrictive cluster-wide `RespondeoBody` conjoining all 16 article bodies, *Disputatio*
soundness across all resolution modes, and all five explicit implicit premises (`IP-0711`..`IP-0715`).
Never `True`. -/
def RespondeoBody (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  DisputatioSoundness M ∧
  ImplicitPremisesActive M ∧
  Body_III_q71_a1 M ∧ Body_III_q71_a2 M ∧ Body_III_q71_a3 M ∧ Body_III_q71_a4 M ∧
  Body_III_q72_a1 M ∧ Body_III_q72_a2 M ∧ Body_III_q72_a3 M ∧ Body_III_q72_a4 M ∧
  Body_III_q72_a5 M ∧ Body_III_q72_a6 M ∧ Body_III_q72_a7 M ∧ Body_III_q72_a8 M ∧
  Body_III_q72_a9 M ∧ Body_III_q72_a10 M ∧ Body_III_q72_a11 M ∧ Body_III_q72_a12 M

/-! ### Formalized Article Theorems (16 / 16) -/

/--
@provenance st_id="III.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Fides", "Catechismus", "Baptismus", "Natura"]
@english_summary "Catechism fittingly precedes Baptism because Baptism is the sacrament of faith and faith comes by hearing; for infants lacking reason, Mother Church supplies vicarious faith in persona pueri, with IP-0711 active and all three objections refuted."
-/
theorem thm_III_q71_a1 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.baptismusEstSacramentumFidei ∧
    M.catechismusPraecedereDebet ∧
    M.fidesExAudituAdultorum ∧
    M.ecclesiaSuppletVicariamFidem CatechizandusGenus.infansSineUsuRationis ∧
    M.ip.ip_0711_gratia_praesupponit_naturam_et_vicaria_fides ∧
    ¬ M.obiectioHold id_III_q71_a1 1 ∧
    ¬ M.obiectioHold id_III_q71_a1 2 ∧
    ¬ M.obiectioHold id_III_q71_a1 3 := by
  rcases hB with ⟨hDisp, hIP, h71_1, _⟩
  rcases h71_1 with ⟨hSacF, hCat, hAud, hVic, _, _, hN1, hN2, hN3⟩
  exact ⟨hSacF, hCat, hAud, hVic, hIP.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q71.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Exorcismus", "Baptismus", "RemotioProhibentis", "Impedimentum", "Necessitas"]
@english_summary "Exorcism fittingly precedes Baptism because a wise agent removes obstacles before introducing the principal form, compressing demonic hindrance (though dispensable in necessity), with IP-0712 active and all three objections refuted."
-/
theorem thm_III_q71_a2 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.exorcismusPraecedereDebet ∧
    M.opusSapiensPriusRemovetObex ∧
    M.exorcismusComprimitDaemonem ∧
    M.exorcismusDispensabilisInCasu ∧
    M.ip.ip_0712_remotio_prohibentis_et_sacramentalia ∧
    ¬ M.obiectioHold id_III_q71_a2 1 ∧
    ¬ M.obiectioHold id_III_q71_a2 2 ∧
    ¬ M.obiectioHold id_III_q71_a2 3 := by
  rcases hB with ⟨hDisp, hIP, _, h71_2, _⟩
  rcases h71_2 with ⟨hExo, hSap, hComp, hDispCas, _, _, hN1, hN2, hN3⟩
  exact ⟨hExo, hSap, hComp, hDispCas, hIP.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q71.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Exorcismus", "Sacramentale", "Sacramentum", "PerSe", "AnalogiaAttributionis"]
@english_summary "What is done in catechism and exorcism is not a mere sign nor a grace-conferring sacrament, but a sacramental per se removing both extrinsic demonic and intrinsic sensory impediments, with all four objections refuted."
-/
theorem thm_III_q71_a3 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.exorcismusNonEstSignumTantum ∧
    M.exorcismusEfficitRemotionem ImpedimentumBaptismi.extrinsicumDaemonicum ∧
    M.exorcismusEfficitRemotionem ImpedimentumBaptismi.intrinsicumSensuumExPeccato ∧
    M.genusExorcismi = GenusSacramentalisActus.sacramentalePraeparatorium ∧
    M.genusExorcismi ≠ GenusSacramentalisActus.signumNudumTantum ∧
    M.genusExorcismi ≠ GenusSacramentalisActus.sacramentumPrincipale ∧
    ¬ M.exorcismusConfertGratiamPrincip ∧
    M.modusExorcismiCausalis = CausalitasModus.perSe ∧
    M.analogiaSacramentalium = AnalogiaEntis.analogiaAttributionis ∧
    M.ip.ip_0712_remotio_prohibentis_et_sacramentalia ∧
    ¬ M.obiectioHold id_III_q71_a3 1 ∧
    ¬ M.obiectioHold id_III_q71_a3 2 ∧
    ¬ M.obiectioHold id_III_q71_a3 3 ∧
    ¬ M.obiectioHold id_III_q71_a3 4 := by
  rcases hB with ⟨hDisp, hIP, _, _, h71_3, _⟩
  rcases h71_3 with ⟨hNonSig, hExt, hInt, hGen, hNoGrat, hMod, hAna, _, _, hN1, hN2, hN3, hN4⟩
  refine ⟨hNonSig, hExt, hInt, hGen, ?_, ?_, hNoGrat, hMod, hAna, hIP.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2, (hDisp.1 _ 4 4 hN4).2⟩
  · rw [hGen]; decide
  · rw [hGen]; decide

/--
@provenance st_id="III.q71.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CausaPrincipalis", "CausaInstrumentalis", "Sacerdos", "Minister", "Baptismus"]
@english_summary "Catechizing and exorcizing belong principally to the priest as completing minister of Baptism, while inferior ministers (readers, exorcists, deacons) act strictly as secondary instrumental agents, with all three objections refuted."
-/
theorem thm_III_q71_a4 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.catechizareEtExorcizareSacerdotis ∧
    M.ministerUtInstrumentumSecundarium ModusCausalitatisSacramentalis.causaInstrumentalis ∧
    ¬ M.ministerUtInstrumentumSecundarium ModusCausalitatisSacramentalis.causaPrincipalis ∧
    M.ministriInferioresSubSacerdote ∧
    M.ip.ip_0711_gratia_praesupponit_naturam_et_vicaria_fides ∧
    ¬ M.obiectioHold id_III_q71_a4 1 ∧
    ¬ M.obiectioHold id_III_q71_a4 2 ∧
    ¬ M.obiectioHold id_III_q71_a4 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, h71_4, _⟩
  rcases h71_4 with ⟨hSac, hInst, hNoPrinc, hInf, _, _, hN1, hN2, hN3⟩
  exact ⟨hSac, hInst, hNoPrinc, hInf, hIP.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q72.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Confirmatio", "Gratia", "Motus", "Conveniens", "Simpliciter", "SecundumQuid"]
@english_summary "Confirmation is a true sacrament of the New Law distinct from Baptism as spiritual growth and strength (augmentum) is distinct from spiritual birth, necessary for the perfection of salvation rather than simpliciter, with all four objections refuted."
-/
theorem thm_III_q72_a1 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.confirmatioEstVerumSacramentum ∧
    M.distinctaAGenerationePerAugment ∧
    M.confirmatioConfertRoburSpiritus ∧
    (¬ M.necessitasConfirmationisQual.simpliciter SubiectumConfirmationis.ritusConfirmationis ∧
      M.necessitasConfirmationisQual.secundumQuid
        RespectusSacramentalis.necessitasAdPerfectionemSalutis
        SubiectumConfirmationis.ritusConfirmationis) ∧
    M.ordoModalis.conveniens M.confirmatioEstVerumSacramentum ∧
    ¬ M.ordoModalis.necessariumAbsolute M.confirmatioEstVerumSacramentum ∧
    M.ip.ip_0713_analogia_generationis_augmenti_et_prioritas ∧
    ¬ M.obiectioHold id_III_q72_a1 1 ∧
    ¬ M.obiectioHold id_III_q72_a1 2 ∧
    ¬ M.obiectioHold id_III_q72_a1 3 ∧
    ¬ M.obiectioHold id_III_q72_a1 4 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, h72_1, _⟩
  rcases h72_1 with ⟨hVer, hDist, hRob, hNoSimp, hSec, hConv, hNoAbs, _, _, hN1, hN2, hN3, hN4⟩
  exact ⟨hVer, hDist, hRob,
    distinguo_simpliciter_secundumQuid M.necessitasConfirmationisQual _ _ hNoSimp hSec,
    hConv, hNoAbs, hIP.2.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2, (hDisp.1 _ 4 4 hN4).2⟩

/--
@provenance st_id="III.q72.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Chrisma", "Materia", "Conveniens", "Virtus", "SecundumQuid"]
@english_summary "Chrism composed of olive oil and balm is the fitting matter of Confirmation, signifying the richness of grace and outward fragrance of confession; RES_2->OBJ_2 is distinguished secundum quid regarding compound vs. simple elemental matter, with all four objections refuted."
-/
theorem thm_III_q72_a2 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.chrismaEstConveniensMateria ∧
    M.chrismaComponiturEx ComponentumChrismatis.oleumOlivae ∧
    M.chrismaComponiturEx ComponentumChrismatis.balsamum ∧
    (¬ M.materiaConfirmationisQual.simpliciter SubiectumConfirmationis.chrismaOlivaeEtBalsami ∧
      M.materiaConfirmationisQual.secundumQuid
        RespectusSacramentalis.materiaCompositaChrismatis
        SubiectumConfirmationis.chrismaOlivaeEtBalsami) ∧
    M.ip.ip_0714_hylomorphismus_chrismatis_et_missio_spiritus ∧
    ¬ M.obiectioHold id_III_q72_a2 1 ∧
    ¬ M.obiectioHold id_III_q72_a2 2 ∧
    ¬ M.obiectioHold id_III_q72_a2 3 ∧
    ¬ M.obiectioHold id_III_q72_a2 4 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, h72_2, _⟩
  rcases h72_2 with ⟨hChr, hOl, hBal, hNoSimp, hSec, _, _, hN1, hN2, hN3, hN4⟩
  exact ⟨hChr, hOl, hBal,
    distinguo_simpliciter_secundumQuid M.materiaConfirmationisQual _ _ hNoSimp hSec,
    hIP.2.2.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.2.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2, (hDisp.1 _ 4 4 hN4).2⟩

/--
@provenance st_id="III.q72.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Chrisma", "Episcopus", "CausaInstrumentalis", "Sacramentum", "SecundumQuid"]
@english_summary "Prior episcopal consecration of chrism is essential to Confirmation because Christ did not use visible unction, requiring chrism to receive instrumental form beforehand (RES_2->OBJ_2 distinguished secundum quid), with all three objections refuted."
-/
theorem thm_III_q72_a3 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.consecratioChrismatisNecessaria ∧
    M.christusNonUsusUnctioneVisibili ∧
    M.chrismaRequiritFormamInstrumenti ∧
    (¬ M.consecratioChrismatisQual.simpliciter SubiectumConfirmationis.consecratioEpiscopalis ∧
      M.consecratioChrismatisQual.secundumQuid
        RespectusSacramentalis.consecratioPraeambulaUtInstrumentum
        SubiectumConfirmationis.consecratioEpiscopalis) ∧
    M.ip.ip_0714_hylomorphismus_chrismatis_et_missio_spiritus ∧
    ¬ M.obiectioHold id_III_q72_a3 1 ∧
    ¬ M.obiectioHold id_III_q72_a3 2 ∧
    ¬ M.obiectioHold id_III_q72_a3 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, h72_3, _⟩
  rcases h72_3 with ⟨hNec, hNoVis, hFormInst, hNoSimp, hSec, _, _, hN1, hN2, hN3⟩
  exact ⟨hNec, hNoVis, hFormInst,
    distinguo_simpliciter_secundumQuid M.consecratioChrismatisQual _ _ hNoSimp hSec,
    hIP.2.2.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.2.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q72.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Forma", "Sacramentum", "SignumCrucis", "Chrisma", "Conveniens"]
@english_summary "The sacramental form of Confirmation is fitting because, like a natural specifying form, it expresses the sign of the cross, confirmation with chrism of salvation, and invocation of the Holy Trinity, with all three objections refuted."
-/
theorem thm_III_q72_a4 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.formaConfirmationisConveniens ∧
    M.formaExprimit ElementumFormaeConfirmationis.signumCrucis ∧
    M.formaExprimit ElementumFormaeConfirmationis.confirmatioChrismateSalutis ∧
    M.formaExprimit ElementumFormaeConfirmationis.invocatioTrinitatis ∧
    M.verbaFormaeSpecificant ∧
    M.ip.ip_0714_hylomorphismus_chrismatis_et_missio_spiritus ∧
    ¬ M.obiectioHold id_III_q72_a4 1 ∧
    ¬ M.obiectioHold id_III_q72_a4 2 ∧
    ¬ M.obiectioHold id_III_q72_a4 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, h72_4, _⟩
  rcases h72_4 with ⟨hConv, hCrux, hChr, hTrin, hSpec, _, _, hN1, hN2, hN3⟩
  exact ⟨hConv, hCrux, hChr, hTrin, hSpec, hIP.2.2.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q72.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Confirmatio", "Virtus", "PotentiaActiva"]
@english_summary "Confirmation imprints an indelible sacramental character—a spiritual power deputing the believer to public spiritual combat and open confession of Christ—with IP-0713 active and all three objections refuted."
-/
theorem thm_III_q72_a5 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.confirmatioImprimitCharacterem ∧
    M.characterPotentiaAdPugnam ∧
    M.characterConfirmationisIndeleb ∧
    M.ip.ip_0713_analogia_generationis_augmenti_et_prioritas ∧
    ¬ M.obiectioHold id_III_q72_a5 1 ∧
    ¬ M.obiectioHold id_III_q72_a5 2 ∧
    ¬ M.obiectioHold id_III_q72_a5 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, h72_5, _⟩
  rcases h72_5 with ⟨hImp, hPug, hInd, _, _, hN1, hN2, hN3⟩
  exact ⟨hImp, hPug, hInd, hIP.2.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q72.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Baptismus", "Confirmatio", "Motus", "NecessariumExSuppositione"]
@english_summary "The character of Confirmation necessarily presupposes the baptismal character because spiritual growth presupposes spiritual birth—rendering Confirmation invalid in the unbaptized while God's power remains unbound to sacraments—with all three objections refuted."
-/
theorem thm_III_q72_a6 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.characterPraesupponitBaptismum ∧
    M.augmentumPraesupponitGen ∧
    M.potestasDeiNonAlligaturSacr ∧
    M.validitasConfirmationisSubiecti StatusConfirmandi.infansBaptizatus ∧
    M.validitasConfirmationisSubiecti StatusConfirmandi.adultusBaptizatus ∧
    ¬ M.validitasConfirmationisSubiecti StatusConfirmandi.nonBaptizatus ∧
    M.ip.ip_0713_analogia_generationis_augmenti_et_prioritas ∧
    ¬ M.obiectioHold id_III_q72_a6 1 ∧
    ¬ M.obiectioHold id_III_q72_a6 2 ∧
    ¬ M.obiectioHold id_III_q72_a6 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, h72_6, _⟩
  rcases h72_6 with ⟨hPraes, hAug, hPot, hInf, hAd, hNonBap, _, _, hN1, hN2, hN3⟩
  exact ⟨hPraes, hAug, hPot, hInf, hAd, hNonBap, hIP.2.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q72.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Gratia", "SpiritusSanctus", "Confirmatio", "IdemRe", "DifferensRatione"]
@english_summary "Sanctifying grace is bestowed in Confirmation because the Holy Spirit is given therein, augmenting common sanctifying grace with a special sacramental grace for steadfast confession, with all three objections refuted."
-/
theorem thm_III_q72_a7 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.confirmatioConfertGratiam ∧
    M.missioSpiritusSemperCumGratia ∧
    M.additSpecialemGratiamRoboris ∧
    M.distinctioGratiae.idemRe ⟨"gratia_communis"⟩ ⟨"gratia_baptismi_et_confirmationis"⟩ ∧
    M.distinctioGratiae.differensRatione ⟨"gratia_baptismi"⟩ ⟨"gratia_confirmationis"⟩ ∧
    M.ip.ip_0714_hylomorphismus_chrismatis_et_missio_spiritus ∧
    ¬ M.obiectioHold id_III_q72_a7 1 ∧
    ¬ M.obiectioHold id_III_q72_a7 2 ∧
    ¬ M.obiectioHold id_III_q72_a7 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, h72_7, _⟩
  rcases h72_7 with ⟨hGrat, hMiss, hAdd, hIdem, hDiff, _, _, hN1, hN2, hN3⟩
  exact ⟨hGrat, hMiss, hAdd, hIdem, hDiff, hIP.2.2.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q72.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Confirmatio", "Baptismus", "Anima", "Aetas", "Sexus"]
@english_summary "Confirmation should be given to all baptized persons—infants, adults, and the dying alike—because spiritual perfection belongs to the immortal soul independently of bodily age or sex, with all four objections refuted."
-/
theorem thm_III_q72_a8 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.confirmatioDandaOmnibusBapt ∧
    M.competitSubiecto StatusConfirmandi.infansBaptizatus ∧
    M.competitSubiecto StatusConfirmandi.adultusBaptizatus ∧
    M.competitSubiecto StatusConfirmandi.moribundusBaptizatus ∧
    ¬ M.competitSubiecto StatusConfirmandi.nonBaptizatus ∧
    M.animaIndifferensAetatiEtSexui ∧
    M.ip.ip_0713_analogia_generationis_augmenti_et_prioritas ∧
    ¬ M.obiectioHold id_III_q72_a8 1 ∧
    ¬ M.obiectioHold id_III_q72_a8 2 ∧
    ¬ M.obiectioHold id_III_q72_a8 3 ∧
    ¬ M.obiectioHold id_III_q72_a8 4 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, h72_8, _⟩
  rcases h72_8 with ⟨hOmn, hInf, hAd, hMor, hNonB, hAnima, _, _, hN1, hN2, hN3, hN4⟩
  exact ⟨hOmn, hInf, hAd, hMor, hNonB, hAnima, hIP.2.2.1,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2, (hDisp.1 _ 4 4 hN4).2⟩

/--
@provenance st_id="III.q72.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Confirmatio", "Frons", "SignumCrucis", "Conveniens", "SecundumQuid"]
@english_summary "Confirmation is fittingly conferred on the forehead—where shame and fear appear—to strengthen public confession of Christ (RES_3->OBJ_3 distinguished secundum quid against the heart as interior seat), with all three objections refuted."
-/
theorem thm_III_q72_a9 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.confirmatioDandaInFronte ∧
    M.fronsSedesPudorisEtTimoris ∧
    (¬ M.locusUnctionisQual.simpliciter SubiectumConfirmationis.unctioInFronte ∧
      M.locusUnctionisQual.secundumQuid
        RespectusSacramentalis.locusFrontisPropterPudoremEtTimorem
        SubiectumConfirmationis.unctioInFronte) ∧
    M.ip.ip_0715_hierarchia_consummativa_et_signum_frontis ∧
    ¬ M.obiectioHold id_III_q72_a9 1 ∧
    ¬ M.obiectioHold id_III_q72_a9 2 ∧
    ¬ M.obiectioHold id_III_q72_a9 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, _, h72_9, _⟩
  rcases h72_9 with ⟨hFront, hPud, hNoSimp, hSec, _, _, hN1, hN2, hN3⟩
  exact ⟨hFront, hPud,
    distinguo_simpliciter_secundumQuid M.locusUnctionisQual _ _ hNoSimp hSec,
    hIP.2.2.2.2,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.2.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q72.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Confirmatio", "Patrinus", "Virtus", "Conveniens"]
@english_summary "He who is confirmed requires a sponsor—himself already confirmed—to hold and guide him like a novice in spiritual combat, with IP-0715 active and all three objections refuted."
-/
theorem thm_III_q72_a10 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.confirmandusIndigetPatrino ∧
    M.patrinusIpseConfirmatusDebet ∧
    M.sustentatioUtTironisInMilitia ∧
    M.ip.ip_0715_hierarchia_consummativa_et_signum_frontis ∧
    ¬ M.obiectioHold id_III_q72_a10 1 ∧
    ¬ M.obiectioHold id_III_q72_a10 2 ∧
    ¬ M.obiectioHold id_III_q72_a10 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, h72_10, _⟩
  rcases h72_10 with ⟨hInd, hPat, hSust, _, _, hN1, hN2, hN3⟩
  exact ⟨hInd, hPat, hSust, hIP.2.2.2.2,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q72.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Episcopus", "Presbyter", "Diaconus", "OrdoSacramentalis", "CausaPrincipalis"]
@english_summary "Confirmation belongs ordinarily to bishops alone—neither priests nor deacons—because final completion belongs to the supreme hierarchical power (saving extraordinary papal plenitudo potestatis), with all three objections refuted."
-/
theorem thm_III_q72_a11 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.confirmatioPerSolosEpiscoposOrd ∧
    M.ultimaConsummatioSupremaeArti ∧
    M.ministerConfirmationisOrdo OrdoSacramentalis.episcopus ∧
    ¬ M.ministerConfirmationisOrdo OrdoSacramentalis.presbyter ∧
    ¬ M.ministerConfirmationisOrdo OrdoSacramentalis.diaconus ∧
    (¬ M.dispensatioPapalisQual.simpliciter SubiectumConfirmationis.ministeriumConfirmationis ∧
      M.dispensatioPapalisQual.secundumQuid
        RespectusSacramentalis.exDispensatioPapaliPlenitudinis
        SubiectumConfirmationis.ministeriumConfirmationis) ∧
    M.ip.ip_0715_hierarchia_consummativa_et_signum_frontis ∧
    ¬ M.obiectioHold id_III_q72_a11 1 ∧
    ¬ M.obiectioHold id_III_q72_a11 2 ∧
    ¬ M.obiectioHold id_III_q72_a11 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h72_11, _⟩
  rcases h72_11 with ⟨hEp, hUlt, hOrdEp, hNoPr, hNoDi, hNoSimp, hSec, _, _, hN1, hN2, hN3⟩
  exact ⟨hEp, hUlt, hOrdEp, hNoPr, hNoDi,
    distinguo_simpliciter_secundumQuid M.dispensatioPapalisQual _ _ hNoSimp hSec,
    hIP.2.2.2.2,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

/--
@provenance st_id="III.q72.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Ritus", "Confirmatio", "Conveniens", "Sacramentum", "Eucharistia"]
@english_summary "The Church's rite of Confirmation—fasting with charitable dispensation, Pentecostal season, Maundy Thursday chrism blessing, imposition of hands, unction, and kiss of peace—is fitting under Christ's promised presence, with all three objections refuted."
-/
theorem thm_III_q72_a12 (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ritusConfirmationisConveniens ∧
    M.praesentiaChristiPromissa ∧
    M.elementumRitusServatur ElementumRitusConfirmationis.ieiuniumCumDispensatione ∧
    M.elementumRitusServatur ElementumRitusConfirmationis.tempusSolemnisPentecostes ∧
    M.elementumRitusServatur ElementumRitusConfirmationis.consecratioInCoenaDomini ∧
    M.elementumRitusServatur ElementumRitusConfirmationis.impositioManuumEtUnctio ∧
    M.elementumRitusServatur ElementumRitusConfirmationis.osculumPacis ∧
    M.ip.ip_0715_hierarchia_consummativa_et_signum_frontis ∧
    ¬ M.obiectioHold id_III_q72_a12 1 ∧
    ¬ M.obiectioHold id_III_q72_a12 2 ∧
    ¬ M.obiectioHold id_III_q72_a12 3 := by
  rcases hB with ⟨hDisp, hIP, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h72_12⟩
  rcases h72_12 with ⟨hRit, hPres, hIei, hPent, hCoen, hImp, hOsc, _, _, hN1, hN2, hN3⟩
  exact ⟨hRit, hPres, hIei, hPent, hCoen, hImp, hOsc, hIP.2.2.2.2,
    (hDisp.1 _ 1 1 hN1).2, (hDisp.1 _ 2 2 hN2).2, (hDisp.1 _ 3 3 hN3).2⟩

end FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione
