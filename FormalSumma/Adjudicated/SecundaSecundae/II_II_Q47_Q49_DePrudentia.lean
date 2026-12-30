import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.II_II_Q47_Q49_DePrudentia

/-!
@provenance st_id="II-II.q47.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Ratio", "Consilium", "Habitus", "Virtus", "Esse", "MediumRationis", "BonumCommune", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Conveniens", "Synderesis", "Providentia", "Sollicitudo"]
@english_summary "Adjudicated formalization of ST II-II, qq. 47-49 (De Prudentia, 25 articles, S3_ACTION_LAW_VIRTUE), reconciling BlindA and BlindB specifications over an open mutable state record coupled to ImplicitPremises (IP-0471..IP-0475) with explicit non-bijective Disputatio representations for II-II.q47.a6 and II-II.q47.a7."
-/
namespace FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q47_Q49_DePrudentia

/-! ### Canonical Lexicon Tokens & Taxonomies -/

/-- Register classification marker for ST II-II, qq. 47-49. -/
def regestumPrudentiae : RegestumLogicum := RegestumLogicum.S3_ACTION_LAW_VIRTUE

/-- Canonical formal notion (`ratio`) of prudence as right reason applied to action. -/
def ratioPrudentiae : Ratio := Ratio.mk "recta ratio agibilium"

/-- Canonical formal notion (`ratio`) of speculative truth (distinct from prudence). -/
def ratioSpeculabilis : Ratio := Ratio.mk "ratio veri speculabilis"

/-- Canonical formal notion (`ratio`) of art/production (`factibilia`, distinct from `agibilia`). -/
def ratioFactibilis : Ratio := Ratio.mk "recta ratio factibilium"

/-- Canonical formal notion (`ratio`) of moral appetitive virtue (distinct from intellectual prudence). -/
def ratioVirtutisMoralis : Ratio := Ratio.mk "rectitudo appetitus moralis"

/-- Potencies of the soul relevant to locating the subject of prudence (`q. 47, aa. 1-2`). -/
inductive PotentiaAnimae where
  | intellectusSpeculativus
  | ratioPractica
  | voluntas
  | appetitusSensitivus
  | visCogitativa
  deriving DecidableEq, Repr

/-- Cognitive principles governing the end versus the means of moral virtue (`q. 47, a. 6`). -/
inductive PrincipiumRegiminis where
  | prudentia
  | synderesis
  deriving DecidableEq, Repr

/-- The three acts of practical reason ordered by prudence (`q. 47, a. 8`). -/
inductive ActusPrudentiae where
  | consilium
  | iudicium
  | praeceptum
  deriving DecidableEq, Repr

/-- Modes of solicitude distinguishing rightful vigilance from disordered anxiety (`q. 47, a. 9`). -/
inductive ModusSollicitudinis where
  | rectaVigilantia
  | inordinataAnxietas
  deriving DecidableEq, Repr

/-- Subjective species of prudence ordered to formally distinct ends (`q. 47, aa. 10-12`; `q. 48, a. 1`). -/
inductive SpeciesPrudentiae where
  | monastica
  | oeconomica
  | regnativa
  | politica
  | militaris
  deriving DecidableEq, Repr

/-- Threefold division of prudence as true (perfect or imperfect) versus false (`q. 47, a. 13`). -/
inductive GradusVeritatisPrudentiae where
  | prudentiaFalsa
  | prudentiaVeraImperfecta
  | prudentiaVeraPerfecta
  deriving DecidableEq, Repr

/-- Moral/cognitive states distinguished via `simpliciter` vs. `secundum quid` (`q. 47, aa. 13-15`). -/
inductive StatusMoralisPrudentiae where
  | peccator
  | habensGratiam
  | homoSecundumNaturam
  deriving DecidableEq, Repr

/-- Threefold taxonomy of parts of a cardinal virtue (`q. 48, a. 1`). -/
inductive GenusPartisVirtutis where
  | integralis
  | subiectiva
  | potentialis
  deriving DecidableEq, Repr

/-- Eight quasi-integral parts of prudence (`q. 48, a. 1`; `q. 49, aa. 1-8`). -/
inductive ParsIntegralisPrudentiae where
  | memoria
  | intellectus
  | docilitas
  | solertia
  | ratio
  | providentia
  | circumspectio
  | cautio
  deriving DecidableEq, Repr

/-- Three potential (annexed) parts of prudence (`q. 48, a. 1`). -/
inductive ParsPotentialisPrudentiae where
  | eubulia
  | synesis
  | gnome
  deriving DecidableEq, Repr

/-- Scholastic respect-qualifiers distinguishing `simpliciter` from `secundum quid` predications. -/
inductive RespectusPrudentiae where
  | quoadMotumVoluntatis
  | quoadPrincipiaUniversalia
  | quoadEaQuaeSuntAdFinem
  | quoadImperiumVirtutis
  | quoadSollicitudinemRectam
  | quoadSollicitudinemInordinatam
  | quoadRegimenMultitudinis
  | quoadSubditos
  | quoadFinemParticularem
  | quoadStatumGratiae
  | quoadExpeditamNegotiationem
  | quoadAptitudinemNaturalem
  | quoadIntellectumFinium
  | quoadProvidentiamContingens
  | quoadCircumstantias
  deriving DecidableEq, Repr

/-! ### Many-to-Many Disputatio Structures (Explicitly Non-Bijective for `a6` & `a7`) -/

/-- Resolution mode for an objection in a Scholastic Disputatio. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Edge of a many-to-many Disputatio map linking objections to numbered replies or direct corpus response. -/
structure DisputatioLink where
  articulus : ArticulusId
  obiectio  : Nat
  responsio : Option Nat
  modus     : ModusResolutionis
  deriving DecidableEq, Repr

/-- Counts how many explicit numbered `ad` replies appear in a Disputatio link list. -/
def numResponsiones (links : List DisputatioLink) : Nat :=
  (links.filterMap DisputatioLink.responsio).length

/-- Witness that at least one objection is answered directly in the *respondeo* without a numbered reply. -/
def nonBijectivaDirecta (links : List DisputatioLink) : Prop :=
  ∃ l : DisputatioLink, l ∈ links ∧ l.responsio = none ∧ l.modus = ModusResolutionis.directRespondeo

/-- Witness that a specific objection is resolved solely in the *respondeo* (no numbered `ad` reply). -/
def objectioDirecteResponsa (links : List DisputatioLink) (obj : Nat) : Prop :=
  (∃ l ∈ links, l.obiectio = obj ∧ l.responsio = none ∧ l.modus = ModusResolutionis.directRespondeo) ∧
  (∀ l ∈ links, l.obiectio = obj → l.responsio = none)

/-- Canonical non-bijective Disputatio map for `II-II.q47.a6`:
3 OBJ, 1 SC, 2 RES (`RES_1->OBJ_1:REFUTED_PREMISE`, `RES_2->OBJ_3:REFUTED_PREMISE`), `DirectResp:OBJ_2`. -/
def disputatio_II_II_q47_a6 : List DisputatioLink :=
  [ { articulus := ArticulusId.mk "II-II.q47.a6"
      obiectio  := 1
      responsio := some 1
      modus     := ModusResolutionis.refutedPremise }
  , { articulus := ArticulusId.mk "II-II.q47.a6"
      obiectio  := 2
      responsio := none
      modus     := ModusResolutionis.directRespondeo }
  , { articulus := ArticulusId.mk "II-II.q47.a6"
      obiectio  := 3
      responsio := some 2
      modus     := ModusResolutionis.refutedPremise }
  ]

/-- Canonical non-bijective Disputatio map for `II-II.q47.a7`:
3 OBJ, 1 SC, 2 RES (`RES_1->OBJ_2:DISTINGUISHED_SECUNDUM_QUID`, `RES_2->OBJ_3:REFUTED_PREMISE`), `DirectResp:OBJ_1`. -/
def disputatio_II_II_q47_a7 : List DisputatioLink :=
  [ { articulus := ArticulusId.mk "II-II.q47.a7"
      obiectio  := 1
      responsio := none
      modus     := ModusResolutionis.directRespondeo }
  , { articulus := ArticulusId.mk "II-II.q47.a7"
      obiectio  := 2
      responsio := some 1
      modus     := ModusResolutionis.distinguishedSecundumQuid }
  , { articulus := ArticulusId.mk "II-II.q47.a7"
      obiectio  := 3
      responsio := some 2
      modus     := ModusResolutionis.refutedPremise }
  ]

/-- Canonical Disputatio map for `II-II.q48.a1`: 5 OBJ, 0 SC, 5 RES (`RES_4->OBJ_4:DISTINGUISHED_SECUNDUM_QUID`). -/
def disputatio_II_II_q48_a1 : List DisputatioLink :=
  [ { articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 1, responsio := some 1, modus := ModusResolutionis.refutedPremise }
  , { articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 2, responsio := some 2, modus := ModusResolutionis.refutedPremise }
  , { articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 3, responsio := some 3, modus := ModusResolutionis.refutedPremise }
  , { articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 4, responsio := some 4, modus := ModusResolutionis.distinguishedSecundumQuid }
  , { articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 5, responsio := some 5, modus := ModusResolutionis.refutedPremise }
  ]

/-- Exact structural invariant for the non-bijective Disputatio of `II-II.q47.a6`. -/
def disputatioA6Spec (links : List DisputatioLink) : Prop :=
  links.length = 3
  ∧ numResponsiones links = 2
  ∧ numResponsiones links < links.length
  ∧ ({ articulus := ArticulusId.mk "II-II.q47.a6", obiectio := 1, responsio := some 1, modus := ModusResolutionis.refutedPremise } ∈ links)
  ∧ ({ articulus := ArticulusId.mk "II-II.q47.a6", obiectio := 2, responsio := none,   modus := ModusResolutionis.directRespondeo } ∈ links)
  ∧ ({ articulus := ArticulusId.mk "II-II.q47.a6", obiectio := 3, responsio := some 2, modus := ModusResolutionis.refutedPremise } ∈ links)
  ∧ (∀ l ∈ links, l.responsio = some 1 → l.obiectio = 1)
  ∧ (∀ l ∈ links, l.responsio = some 2 → l.obiectio = 3)
  ∧ objectioDirecteResponsa links 2
  ∧ nonBijectivaDirecta links

/-- Exact structural invariant for the non-bijective Disputatio of `II-II.q47.a7`. -/
def disputatioA7Spec (links : List DisputatioLink) : Prop :=
  links.length = 3
  ∧ numResponsiones links = 2
  ∧ numResponsiones links < links.length
  ∧ ({ articulus := ArticulusId.mk "II-II.q47.a7", obiectio := 1, responsio := none,   modus := ModusResolutionis.directRespondeo } ∈ links)
  ∧ ({ articulus := ArticulusId.mk "II-II.q47.a7", obiectio := 2, responsio := some 1, modus := ModusResolutionis.distinguishedSecundumQuid } ∈ links)
  ∧ ({ articulus := ArticulusId.mk "II-II.q47.a7", obiectio := 3, responsio := some 2, modus := ModusResolutionis.refutedPremise } ∈ links)
  ∧ (∀ l ∈ links, l.responsio = some 1 → l.obiectio = 2)
  ∧ (∀ l ∈ links, l.responsio = some 2 → l.obiectio = 3)
  ∧ objectioDirecteResponsa links 1
  ∧ nonBijectivaDirecta links

/-- Exact structural invariant for the 5-objection Disputatio of `II-II.q48.a1` (`0 SC`, `OBJ_4` distinguished *secundum quid*). -/
def disputatioQ48A1Spec (links : List DisputatioLink) : Prop :=
  links.length = 5
  ∧ numResponsiones links = 5
  ∧ ({ articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 1, responsio := some 1, modus := ModusResolutionis.refutedPremise } ∈ links)
  ∧ ({ articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 2, responsio := some 2, modus := ModusResolutionis.refutedPremise } ∈ links)
  ∧ ({ articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 3, responsio := some 3, modus := ModusResolutionis.refutedPremise } ∈ links)
  ∧ ({ articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 4, responsio := some 4, modus := ModusResolutionis.distinguishedSecundumQuid } ∈ links)
  ∧ ({ articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 5, responsio := some 5, modus := ModusResolutionis.refutedPremise } ∈ links)

/-- Verification lemma that the canonical `disputatio_II_II_q47_a6` satisfies `disputatioA6Spec`. -/
theorem disputatio_II_II_q47_a6_satisfies_spec :
    disputatioA6Spec disputatio_II_II_q47_a6 := by
  refine ⟨rfl, rfl, by decide, by decide, by decide, by decide, by decide, by decide, ?_, ?_⟩
  · exact ⟨⟨{ articulus := ArticulusId.mk "II-II.q47.a6", obiectio := 2, responsio := none, modus := ModusResolutionis.directRespondeo }, by decide, rfl, rfl, rfl⟩, by decide⟩
  · exact ⟨{ articulus := ArticulusId.mk "II-II.q47.a6", obiectio := 2, responsio := none, modus := ModusResolutionis.directRespondeo }, by decide, rfl, rfl⟩

/-- Verification lemma that the canonical `disputatio_II_II_q47_a7` satisfies `disputatioA7Spec`. -/
theorem disputatio_II_II_q47_a7_satisfies_spec :
    disputatioA7Spec disputatio_II_II_q47_a7 := by
  refine ⟨rfl, rfl, by decide, by decide, by decide, by decide, by decide, by decide, ?_, ?_⟩
  · exact ⟨⟨{ articulus := ArticulusId.mk "II-II.q47.a7", obiectio := 1, responsio := none, modus := ModusResolutionis.directRespondeo }, by decide, rfl, rfl, rfl⟩, by decide⟩
  · exact ⟨{ articulus := ArticulusId.mk "II-II.q47.a7", obiectio := 1, responsio := none, modus := ModusResolutionis.directRespondeo }, by decide, rfl, rfl⟩

/-- Verification lemma that the canonical `disputatio_II_II_q48_a1` satisfies `disputatioQ48A1Spec`. -/
theorem disputatio_II_II_q48_a1_satisfies_spec :
    disputatioQ48A1Spec disputatio_II_II_q48_a1 := by
  refine ⟨rfl, rfl, by decide, by decide, by decide, by decide, by decide⟩

/-! ### Open Mutable State Record (`II_II_Q47_Q49_DePrudentiaState`) -/

/--
Open, clean state record for `ST II-II, qq. 47-49` (*De Prudentia*).
Every doctrinal thesis is exposed as an independent `Prop` field (alongside Kernel distinction
operators, explicit Disputatio maps, and the `ImplicitPremises` container `ip`), allowing a
separate Verifier to instantiate the canonical model `Ω₀` and flip individual fields to construct
counterfeit-satisfiable mutants without modifying this Adjudicated module.
-/
structure II_II_Q47_Q49_DePrudentiaState where
  -- Kernel framing & implicit premise bridge
  ordoModalis                         : OrdoModalis
  ip                                  : ImplicitPremisesII_II_Q47_Q49_DePrudentia
  principiaPrimaPractica              : PerSeNotumStatus
  distinctioSpeciei                   : DistinctioReEtRatione SpeciesPrudentiae
  inFacultate                         : QualifiedPred PotentiaAnimae RespectusPrudentiae
  praestituitFinem                    : QualifiedPred PrincipiumRegiminis RespectusPrudentiae
  sollicitudoPertinet                 : QualifiedPred ModusSollicitudinis RespectusPrudentiae
  statusMoralis                       : QualifiedPred StatusMoralisPrudentiae RespectusPrudentiae

  -- Explicit Disputatio maps (non-bijective for a6 & a7; 5 OBJ/0 SC/5 RES for q48.a1)
  disputatioA6                        : List DisputatioLink
  disputatioA7                        : List DisputatioLink
  disputatioQ48A1                     : List DisputatioLink

  -- q47.a1-a3: Subject faculty, practical reason, and singulars
  praesupponitRectitudinemAppetitus   : Prop
  ordinatActumHumanum                 : Prop
  formalObjectIsRectaRatioAgibilium   : Prop
  cognoscitUniversalia                : Prop
  cognoscitSingularia                 : Prop
  dirigitContingentiaAgibilia         : Prop
  utiturVisCogitativa                 : Prop

  -- q47.a4-a5: Virtue status and special virtue specification
  estHabitusOperativus                : Prop
  estVirtus                            : Prop
  facitBonumHabentemEtOpus            : Prop
  confertRectumUsum                   : Prop
  arsConfertSolamFacultatem           : Prop
  arsNonConfertRectumUsum             : Prop
  estVirtusSpecialis                  : Prop
  estVirtusIntellectualis             : Prop
  nonEstArsNecScientia                : Prop
  distinctaAVirtutibusMoralibus       : Prop

  -- q47.a6-a7: End vs. means and rational mean
  prudentiaDisponitEaQuaeSuntAdFinem  : Prop
  constituitMediumRationis            : Prop
  moralisVirtusConformaturRationi     : Prop
  mediumRationisQualificatumImperio   : Prop

  -- q47.a8-a9: Acts of prudence and solicitude
  habetConsilium                      : Prop
  habetIudicium                       : Prop
  habetPraeceptum                     : Prop
  praeceptumEstActusPrincipalis       : Prop
  consiliumNonEstPrincipalis          : Prop
  iudiciumNonEstPrincipalis           : Prop
  vigilantiaAdExecutionem             : Prop

  -- q47.a10-a12: Governance of multitude, specific distinction, rulers & subjects
  extenditurAdRegimenMultitudinis     : Prop
  qualificataQuoadRegimenMultitudinis : Prop
  bonumPropriumOrdinaturAdCommune     : Prop
  monasticaAdBonumProprium            : Prop
  oeconomicaAdBonumDomesticum         : Prop
  regnativaAdBonumCommune             : Prop
  eademSpecie                         : SpeciesPrudentiae → SpeciesPrudentiae → Prop
  eademSpecieImplIdemBonumFormale     : Prop
  prudentiaRegnativaInPrincipibus     : Prop
  prudentiaPoliticaInSubditis         : Prop
  subditiParticipativeObediuntRatione : Prop

  -- q47.a13-a16: Sinners, grace, nature, and forgetfulness
  peccatorNonHabetVeramPerfectam      : Prop
  peccatorPotestHabereFalsam          : Prop
  peccatorPotestHabereImperfectam     : Prop
  perfectaExcluditVitiumContraFinem   : Prop
  gratiamHabensHabetCaritatem         : Prop
  gratiamHabensHabetInfusam           : Prop
  gratiamHabensPotestCarereExpedita   : Prop
  acquisitaExDoctrinaEtExperientia    : Prop
  nonPerditurPerSePerOblivionem       : Prop
  conservaturPerRectitudinemAppetitus : Prop
  impediturPerAccidensPerOblivionem   : Prop
  corrumpiturPerSePerPassiones        : Prop

  -- q48.a1: Threefold taxonomy of parts of prudence
  assignatioTripartitaConvenit        : Prop
  habetGenusIntegralis                : Prop
  habetGenusSubiectiva                : Prop
  habetGenusPotentialis               : Prop
  parsSubiectivaMonastica             : Prop
  parsSubiectivaOeconomica            : Prop
  parsSubiectivaRegnativa             : Prop
  parsSubiectivaPolitica              : Prop
  parsSubiectivaMilitaris             : Prop
  parsPotentialisEubulia              : Prop
  parsPotentialisSynesis              : Prop
  parsPotentialisGnome                : Prop

  -- q49.a1-a8: Eight quasi-integral parts of prudence
  parsIntegralisMemoria               : Prop
  memoriaExPraeteritisContingentia    : Prop
  parsIntegralisIntellectus           : Prop
  intellectusNonEstPotentiaNuda       : Prop
  intellectusRectaAestimatioFinis     : Prop
  intellectusSecundumQuidFinium       : Prop
  parsIntegralisDocilitas             : Prop
  docilitasDiscitAbExpertis           : Prop
  parsIntegralisSolertia              : Prop
  solertiaInventioPrompta             : Prop
  parsIntegralisRatio                 : Prop
  ratioNonEstPotentiaNuda             : Prop
  ratioBonusUsusInConsilio            : Prop
  parsIntegralisProvidentia           : Prop
  providentiaOrdinatAdFuturumFinem    : Prop
  providentiaEstParsPrincipalis       : Prop
  providentiaNonEstDivina             : Prop
  providentiaSecundumQuidContingens   : Prop
  parsIntegralisCircumspectio         : Prop
  circumspectioAttenditCircumstantias : Prop
  circumspectioBonumConvenitFini      : Prop
  circumspectioSecundumQuid           : Prop
  parsIntegralisCautio                : Prop
  cautioDiscernitMalumLatens          : Prop
  cautioEvitatImpedimenta             : Prop

/-! ### Restrictive Doctrinal Body (`RespondeoBody`) -/

/-- Doctrinal conjunction covering `ST II-II, q. 47, aa. 1-7` (essence, subject, object, end/means, mean). -/
def CoreDoctrinaQ47A1A7 (M : II_II_Q47_Q49_DePrudentiaState) : Prop :=
  M.inFacultate.simpliciter PotentiaAnimae.ratioPractica
  ∧ ¬ M.inFacultate.simpliciter PotentiaAnimae.voluntas
  ∧ ¬ M.inFacultate.simpliciter PotentiaAnimae.appetitusSensitivus
  ∧ ¬ M.inFacultate.simpliciter PotentiaAnimae.intellectusSpeculativus
  ∧ M.inFacultate.secundumQuid RespectusPrudentiae.quoadMotumVoluntatis PotentiaAnimae.voluntas
  ∧ M.inFacultate.secundumQuid RespectusPrudentiae.quoadPrincipiaUniversalia PotentiaAnimae.intellectusSpeculativus
  ∧ M.praesupponitRectitudinemAppetitus
  ∧ M.ordinatActumHumanum
  ∧ M.formalObjectIsRectaRatioAgibilium
  ∧ M.cognoscitUniversalia
  ∧ M.cognoscitSingularia
  ∧ M.dirigitContingentiaAgibilia
  ∧ M.utiturVisCogitativa
  ∧ M.estHabitusOperativus
  ∧ M.estVirtus
  ∧ M.facitBonumHabentemEtOpus
  ∧ M.confertRectumUsum
  ∧ M.arsConfertSolamFacultatem
  ∧ M.arsNonConfertRectumUsum
  ∧ M.estVirtusSpecialis
  ∧ M.estVirtusIntellectualis
  ∧ M.nonEstArsNecScientia
  ∧ M.distinctaAVirtutibusMoralibus
  ∧ ¬ M.praestituitFinem.simpliciter PrincipiumRegiminis.prudentia
  ∧ M.praestituitFinem.secundumQuid RespectusPrudentiae.quoadEaQuaeSuntAdFinem PrincipiumRegiminis.prudentia
  ∧ M.praestituitFinem.simpliciter PrincipiumRegiminis.synderesis
  ∧ M.principiaPrimaPractica.quoadSe
  ∧ M.prudentiaDisponitEaQuaeSuntAdFinem
  ∧ M.constituitMediumRationis
  ∧ M.moralisVirtusConformaturRationi
  ∧ M.mediumRationisQualificatumImperio

/-- Doctrinal conjunction covering `ST II-II, q. 47, aa. 8-16` (acts, scope, species, subjects, grace, nature, loss). -/
def CoreDoctrinaQ47A8A16 (M : II_II_Q47_Q49_DePrudentiaState) : Prop :=
  M.habetConsilium
  ∧ M.habetIudicium
  ∧ M.habetPraeceptum
  ∧ M.praeceptumEstActusPrincipalis
  ∧ M.consiliumNonEstPrincipalis
  ∧ M.iudiciumNonEstPrincipalis
  ∧ M.sollicitudoPertinet.simpliciter ModusSollicitudinis.rectaVigilantia
  ∧ M.sollicitudoPertinet.secundumQuid RespectusPrudentiae.quoadSollicitudinemRectam ModusSollicitudinis.rectaVigilantia
  ∧ ¬ M.sollicitudoPertinet.simpliciter ModusSollicitudinis.inordinataAnxietas
  ∧ ¬ M.sollicitudoPertinet.secundumQuid RespectusPrudentiae.quoadSollicitudinemInordinatam ModusSollicitudinis.inordinataAnxietas
  ∧ M.vigilantiaAdExecutionem
  ∧ M.extenditurAdRegimenMultitudinis
  ∧ M.qualificataQuoadRegimenMultitudinis
  ∧ M.bonumPropriumOrdinaturAdCommune
  ∧ M.monasticaAdBonumProprium
  ∧ M.oeconomicaAdBonumDomesticum
  ∧ M.regnativaAdBonumCommune
  ∧ ¬ M.eademSpecie SpeciesPrudentiae.monastica SpeciesPrudentiae.oeconomica
  ∧ ¬ M.eademSpecie SpeciesPrudentiae.monastica SpeciesPrudentiae.regnativa
  ∧ ¬ M.eademSpecie SpeciesPrudentiae.oeconomica SpeciesPrudentiae.regnativa
  ∧ M.distinctioSpeciei.differensRatione SpeciesPrudentiae.monastica SpeciesPrudentiae.regnativa
  ∧ M.eademSpecieImplIdemBonumFormale
  ∧ M.prudentiaRegnativaInPrincipibus
  ∧ M.prudentiaPoliticaInSubditis
  ∧ M.subditiParticipativeObediuntRatione
  ∧ M.peccatorNonHabetVeramPerfectam
  ∧ ¬ M.statusMoralis.simpliciter StatusMoralisPrudentiae.peccator
  ∧ M.statusMoralis.secundumQuid RespectusPrudentiae.quoadFinemParticularem StatusMoralisPrudentiae.peccator
  ∧ M.ordoModalis.possibile M.peccatorPotestHabereFalsam
  ∧ M.ordoModalis.possibile M.peccatorPotestHabereImperfectam
  ∧ M.perfectaExcluditVitiumContraFinem
  ∧ M.gratiamHabensHabetCaritatem
  ∧ M.gratiamHabensHabetInfusam
  ∧ M.statusMoralis.simpliciter StatusMoralisPrudentiae.habensGratiam
  ∧ M.statusMoralis.secundumQuid RespectusPrudentiae.quoadStatumGratiae StatusMoralisPrudentiae.habensGratiam
  ∧ M.ordoModalis.possibile M.gratiamHabensPotestCarereExpedita
  ∧ ¬ M.statusMoralis.simpliciter StatusMoralisPrudentiae.homoSecundumNaturam
  ∧ M.statusMoralis.secundumQuid RespectusPrudentiae.quoadAptitudinemNaturalem StatusMoralisPrudentiae.homoSecundumNaturam
  ∧ M.principiaPrimaPractica.quoadNos
  ∧ M.acquisitaExDoctrinaEtExperientia
  ∧ M.nonPerditurPerSePerOblivionem
  ∧ M.conservaturPerRectitudinemAppetitus
  ∧ M.ordoModalis.possibile M.impediturPerAccidensPerOblivionem
  ∧ M.corrumpiturPerSePerPassiones

/-- Doctrinal conjunction covering `ST II-II, q. 48, a. 1` and `q. 49, aa. 1-8` (tripartite and eight integral parts). -/
def CoreDoctrinaQ48Q49 (M : II_II_Q47_Q49_DePrudentiaState) : Prop :=
  M.ordoModalis.conveniens M.assignatioTripartitaConvenit
  ∧ ¬ M.ordoModalis.necessariumAbsolute M.assignatioTripartitaConvenit
  ∧ M.habetGenusIntegralis
  ∧ M.habetGenusSubiectiva
  ∧ M.habetGenusPotentialis
  ∧ M.parsSubiectivaMonastica
  ∧ M.parsSubiectivaOeconomica
  ∧ M.parsSubiectivaRegnativa
  ∧ M.parsSubiectivaPolitica
  ∧ M.parsSubiectivaMilitaris
  ∧ M.parsPotentialisEubulia
  ∧ M.parsPotentialisSynesis
  ∧ M.parsPotentialisGnome
  ∧ M.parsIntegralisMemoria
  ∧ M.memoriaExPraeteritisContingentia
  ∧ M.parsIntegralisIntellectus
  ∧ M.intellectusNonEstPotentiaNuda
  ∧ M.intellectusRectaAestimatioFinis
  ∧ M.intellectusSecundumQuidFinium
  ∧ M.parsIntegralisDocilitas
  ∧ M.docilitasDiscitAbExpertis
  ∧ M.parsIntegralisSolertia
  ∧ M.solertiaInventioPrompta
  ∧ M.parsIntegralisRatio
  ∧ M.ratioNonEstPotentiaNuda
  ∧ M.ratioBonusUsusInConsilio
  ∧ M.parsIntegralisProvidentia
  ∧ M.providentiaOrdinatAdFuturumFinem
  ∧ M.providentiaEstParsPrincipalis
  ∧ M.providentiaNonEstDivina
  ∧ M.providentiaSecundumQuidContingens
  ∧ M.parsIntegralisCircumspectio
  ∧ M.circumspectioAttenditCircumstantias
  ∧ M.ordoModalis.conveniens M.circumspectioBonumConvenitFini
  ∧ M.circumspectioSecundumQuid
  ∧ M.parsIntegralisCautio
  ∧ M.cautioDiscernitMalumLatens
  ∧ M.cautioEvitatImpedimenta

/-- Explicit Disputatio soundness for non-bijective articles (`II-II.q47.a6`, `II-II.q47.a7`) and `II-II.q48.a1`. -/
def DisputatioSoundness (M : II_II_Q47_Q49_DePrudentiaState) : Prop :=
  disputatioA6Spec M.disputatioA6
  ∧ disputatioA7Spec M.disputatioA7
  ∧ disputatioQ48A1Spec M.disputatioQ48A1

/-- Explicit conjunction of the five isolated Scholastic bridge assumptions (`IP-0471..IP-0475`). -/
def ImplicitPremisesHold (M : II_II_Q47_Q49_DePrudentiaState) : Prop :=
  M.ip.ip_0471_practical_syllogism_singular_bridge
  ∧ M.ip.ip_0472_rectified_appetite_and_end_means_division
  ∧ M.ip.ip_0473_formal_object_and_polis_end_hierarchy
  ∧ M.ip.ip_0474_connexio_virtutum_and_infused_prudence
  ∧ M.ip.ip_0475_tripartite_parts_and_contingency_experience

/-- Restrictive adjudicated *respondeo* body for `ST II-II, qq. 47-49` (*De Prudentia*). -/
def RespondeoBody (M : II_II_Q47_Q49_DePrudentiaState) : Prop :=
  CoreDoctrinaQ47A1A7 M
  ∧ CoreDoctrinaQ47A8A16 M
  ∧ CoreDoctrinaQ48Q49 M
  ∧ DisputatioSoundness M
  ∧ ImplicitPremisesHold M

/-! ### Adjudicated Article Theorems (`25 / 25`, `S3_ACTION_LAW_VIRTUE`) -/

/--
@provenance st_id="II-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Ratio", "Voluntas", "AppetitusSensitivus", "Simpliciter", "SecundumQuid"]
@english_summary "Prudence resides simpliciter in the cognitive faculty (practical reason), not in the will or sensitive appetite; it depends on the will secundum quid as to motion to act and presupposes rectitude of appetite."
-/
theorem thm_II_II_q47_a1 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.inFacultate.simpliciter PotentiaAnimae.ratioPractica
    ∧ ¬ M.inFacultate.simpliciter PotentiaAnimae.voluntas
    ∧ ¬ M.inFacultate.simpliciter PotentiaAnimae.appetitusSensitivus
    ∧ M.inFacultate.secundumQuid RespectusPrudentiae.quoadMotumVoluntatis PotentiaAnimae.voluntas
    ∧ M.praesupponitRectitudinemAppetitus
    ∧ M.ip.ip_0471_practical_syllogism_singular_bridge := by
  rcases hB with ⟨h1, _, _, _, hIP⟩
  rcases h1 with ⟨hRat, hNotVol, hNotApp, _, hSecVol, _, hRect, _⟩
  have hDist := distinguo_simpliciter_secundumQuid M.inFacultate PotentiaAnimae.voluntas
    RespectusPrudentiae.quoadMotumVoluntatis hNotVol hSecVol
  exact ⟨hRat, hDist.1, hNotApp, hDist.2, hRect, hIP.1⟩

/--
@provenance st_id="II-II.q47.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["RatioPractica", "IntellectusSpeculativus", "Agibilia", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Prudence belongs simpliciter to practical reason as right reason applied to deliberate human action (agibilia), not to speculative reason except secundum quid as drawing on universal principles (OBJ_1 distinguished secundum quid)."
-/
theorem thm_II_II_q47_a2 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.inFacultate.simpliciter PotentiaAnimae.ratioPractica
    ∧ ¬ M.inFacultate.simpliciter PotentiaAnimae.intellectusSpeculativus
    ∧ M.inFacultate.secundumQuid RespectusPrudentiae.quoadPrincipiaUniversalia PotentiaAnimae.intellectusSpeculativus
    ∧ M.formalObjectIsRectaRatioAgibilium
    ∧ M.ordinatActumHumanum
    ∧ GenusActus.actusHumanus ≠ GenusActus.actusHominis := by
  rcases hB with ⟨h1, _, _, _, _⟩
  rcases h1 with ⟨hRat, _, _, hNotSpec, _, hSecSpec, _, hAct, hObj, _⟩
  have hDist := distinguo_simpliciter_secundumQuid M.inFacultate PotentiaAnimae.intellectusSpeculativus
    RespectusPrudentiae.quoadPrincipiaUniversalia hNotSpec hSecSpec
  exact ⟨hRat, hDist.1, hDist.2, hObj, hAct, by decide⟩

/--
@provenance st_id="II-II.q47.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Singularia", "Universalia", "Contingentia", "VisCogitativa", "ActusHumanus"]
@english_summary "Prudence knows both universal practical principles and contingent singulars, applying the former to the latter through the interior cogitative sense (vis cogitativa) to direct deliberate human actions."
-/
theorem thm_II_II_q47_a3 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.cognoscitUniversalia
    ∧ M.cognoscitSingularia
    ∧ M.dirigitContingentiaAgibilia
    ∧ M.utiturVisCogitativa
    ∧ M.ordinatActumHumanum
    ∧ M.ip.ip_0471_practical_syllogism_singular_bridge := by
  rcases hB with ⟨h1, _, _, _, hIP⟩
  rcases h1 with ⟨_, _, _, _, _, _, _, hAct, _, hUniv, hSing, hCont, hCog, _⟩
  exact ⟨hUniv, hSing, hCont, hCog, hAct, hIP.1⟩

/--
@provenance st_id="II-II.q47.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Ars", "UsusRectus", "RectitudoAppetitus"]
@english_summary "Prudence is truly a virtue because it is an operative habit making both the possessor and the work good and guaranteeing right use through rectified appetite, unlike art which confers mere aptitude without right use."
-/
theorem thm_II_II_q47_a4 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.estHabitusOperativus
    ∧ M.estVirtus
    ∧ M.facitBonumHabentemEtOpus
    ∧ M.confertRectumUsum
    ∧ M.praesupponitRectitudinemAppetitus
    ∧ (M.arsConfertSolamFacultatem ∧ M.arsNonConfertRectumUsum)
    ∧ M.ip.ip_0472_rectified_appetite_and_end_means_division := by
  rcases hB with ⟨h1, _, _, _, hIP⟩
  rcases h1 with ⟨_, _, _, _, _, _, hRect, _, _, _, _, _, _, hHab, hVirt, hBon, hUsus, hArsF, hArsNU, _⟩
  exact ⟨hHab, hVirt, hBon, hUsus, hRect, ⟨hArsF, hArsNU⟩, hIP.2.1⟩

/--
@provenance st_id="II-II.q47.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusSpecialis", "Ratio", "Agibilia", "Factibilia", "Speculabilia"]
@english_summary "Prudence is a special intellectual virtue distinguished by its formal object (recta ratio agibilium), formally distinct from speculative science, art (factibilia), and appetitive moral virtues."
-/
theorem thm_II_II_q47_a5 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.estVirtusSpecialis
    ∧ M.estVirtusIntellectualis
    ∧ M.nonEstArsNecScientia
    ∧ M.distinctaAVirtutibusMoralibus
    ∧ (ratioPrudentiae ≠ ratioSpeculabilis ∧ ratioPrudentiae ≠ ratioFactibilis ∧ ratioPrudentiae ≠ ratioVirtutisMoralis)
    ∧ M.ip.ip_0473_formal_object_and_polis_end_hierarchy := by
  rcases hB with ⟨h1, _, _, _, hIP⟩
  rcases h1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSpec, hInt, hNotAS, hDistM, _⟩
  exact ⟨hSpec, hInt, hNotAS, hDistM, ⟨by decide, by decide, by decide⟩, hIP.2.2.1⟩

/--
@provenance st_id="II-II.q47.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Finis", "VirtusMoralis", "Synderesis", "PerSeNotum", "EaQuaeSuntAdFinem", "Simpliciter", "SecundumQuid"]
@english_summary "Natural reason (synderesis), not prudence, appoints the end to moral virtues; prudence disposes the means (ea quae sunt ad finem). Explicit non-bijective Disputatio: 3 OBJ, 1 SC, 2 RES (res1->obj1 REFUTED_PREMISE, res2->obj3 REFUTED_PREMISE), DirectResp:OBJ_2."
-/
theorem thm_II_II_q47_a6 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    ¬ M.praestituitFinem.simpliciter PrincipiumRegiminis.prudentia
    ∧ M.praestituitFinem.secundumQuid RespectusPrudentiae.quoadEaQuaeSuntAdFinem PrincipiumRegiminis.prudentia
    ∧ M.praestituitFinem.simpliciter PrincipiumRegiminis.synderesis
    ∧ M.principiaPrimaPractica.quoadSe
    ∧ M.prudentiaDisponitEaQuaeSuntAdFinem
    ∧ M.disputatioA6.length = 3
    ∧ numResponsiones M.disputatioA6 = 2
    ∧ numResponsiones M.disputatioA6 < M.disputatioA6.length
    ∧ objectioDirecteResponsa M.disputatioA6 2
    ∧ nonBijectivaDirecta M.disputatioA6 := by
  rcases hB with ⟨h1, _, _, hD, _⟩
  rcases h1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    hPrudNonS, hPrudSec, hSynd, hPSN, hDisp, _⟩
  have hDist := distinguo_simpliciter_secundumQuid M.praestituitFinem PrincipiumRegiminis.prudentia
    RespectusPrudentiae.quoadEaQuaeSuntAdFinem hPrudNonS hPrudSec
  rcases hD.1 with ⟨hLen, hNum, hLt, _, _, _, _, _, hDir2, hNonBij⟩
  exact ⟨hDist.1, hDist.2, hSynd, hPSN, hDisp, hLen, hNum, hLt, hDir2, hNonBij⟩

/--
@provenance st_id="II-II.q47.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRationis", "MediumRei", "VirtusMoralis", "RatioRecta", "SecundumQuid"]
@english_summary "Prudence determines the rational mean (medium rationis, distinct from medium rei) in moral virtues so that action conforms to right reason. Explicit non-bijective Disputatio: 3 OBJ, 1 SC, 2 RES (res1->obj2 DISTINGUISHED_SECUNDUM_QUID, res2->obj3 REFUTED_PREMISE), DirectResp:OBJ_1."
-/
theorem thm_II_II_q47_a7 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.constituitMediumRationis
    ∧ MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei
    ∧ M.moralisVirtusConformaturRationi
    ∧ M.mediumRationisQualificatumImperio
    ∧ M.disputatioA7.length = 3
    ∧ numResponsiones M.disputatioA7 = 2
    ∧ numResponsiones M.disputatioA7 < M.disputatioA7.length
    ∧ objectioDirecteResponsa M.disputatioA7 1
    ∧ nonBijectivaDirecta M.disputatioA7
    ∧ ({ articulus := ArticulusId.mk "II-II.q47.a7", obiectio := 2, responsio := some 1, modus := ModusResolutionis.distinguishedSecundumQuid } ∈ M.disputatioA7) := by
  rcases hB with ⟨h1, _, _, hD, _⟩
  rcases h1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hMed, hConf, hQual⟩
  rcases hD.2.1 with ⟨hLen, hNum, hLt, _, hObj2, _, _, _, hDir1, hNonBij⟩
  exact ⟨hMed, by decide, hConf, hQual, hLen, hNum, hLt, hDir1, hNonBij, hObj2⟩

/--
@provenance st_id="II-II.q47.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praeceptum", "Consilium", "Iudicium", "ApplicatioAdOpus"]
@english_summary "Among the three acts of practical reason (counsel, judgment, and command), command (praeceptum), which applies counsel and judgment directly to action, is the chief and proper act of prudence."
-/
theorem thm_II_II_q47_a8 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.habetConsilium
    ∧ M.habetIudicium
    ∧ M.habetPraeceptum
    ∧ M.praeceptumEstActusPrincipalis
    ∧ M.consiliumNonEstPrincipalis
    ∧ M.iudiciumNonEstPrincipalis
    ∧ (ActusPrudentiae.praeceptum ≠ ActusPrudentiae.consilium ∧ ActusPrudentiae.praeceptum ≠ ActusPrudentiae.iudicium) := by
  rcases hB with ⟨_, h2, _, _, _⟩
  rcases h2 with ⟨hC, hI, hP, hPPrinc, hCNon, hINon, _⟩
  exact ⟨hC, hI, hP, hPPrinc, hCNon, hINon, ⟨by decide, by decide⟩⟩

/--
@provenance st_id="II-II.q47.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sollicitudo", "Vigilantia", "Praeceptum", "Simpliciter", "SecundumQuid"]
@english_summary "Right solicitude and vigilance belong simpliciter to prudence to ensure swift execution of command, while disordered temporal anxiety is excluded both simpliciter and secundum quid."
-/
theorem thm_II_II_q47_a9 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.sollicitudoPertinet.simpliciter ModusSollicitudinis.rectaVigilantia
    ∧ M.sollicitudoPertinet.secundumQuid RespectusPrudentiae.quoadSollicitudinemRectam ModusSollicitudinis.rectaVigilantia
    ∧ ¬ M.sollicitudoPertinet.simpliciter ModusSollicitudinis.inordinataAnxietas
    ∧ ¬ M.sollicitudoPertinet.secundumQuid RespectusPrudentiae.quoadSollicitudinemInordinatam ModusSollicitudinis.inordinataAnxietas
    ∧ M.vigilantiaAdExecutionem := by
  rcases hB with ⟨_, h2, _, _, _⟩
  rcases h2 with ⟨_, _, _, _, _, _, hSR, hSRS, hSINot, hSINotS, hVig, _⟩
  exact ⟨hSR, hSRS, hSINot, hSINotS, hVig⟩

/--
@provenance st_id="II-II.q47.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["RegimenMultitudinis", "BonumCommune", "BonumProprium", "SecundumQuid"]
@english_summary "Following the Latin query (utrum prudentia se extendat ad regimen multitudinis), prudence extends beyond private good to governance of a multitude ordered to the common good, with private good subordinated to the common good (OBJ_1 distinguished secundum quid)."
-/
theorem thm_II_II_q47_a10 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.extenditurAdRegimenMultitudinis
    ∧ M.qualificataQuoadRegimenMultitudinis
    ∧ M.bonumPropriumOrdinaturAdCommune
    ∧ M.regnativaAdBonumCommune
    ∧ M.ip.ip_0473_formal_object_and_polis_end_hierarchy := by
  rcases hB with ⟨_, h2, _, _, hIP⟩
  rcases h2 with ⟨_, _, _, _, _, _, _, _, _, _, _, hReg, hQualR, hOrdBC, _, _, hRegBC, _⟩
  exact ⟨hReg, hQualR, hOrdBC, hRegBC, hIP.2.2.1⟩

/--
@provenance st_id="II-II.q47.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumProprium", "BonumDomesticum", "BonumCommune", "SpeciesPrudentiae", "DifferensRatione"]
@english_summary "Prudence about one's own good (monastica), domestic good (oeconomica), and civic common good (regnativa/politica) are specifically distinct because operative habits take their species from formally distinct ends."
-/
theorem thm_II_II_q47_a11 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.monasticaAdBonumProprium
    ∧ M.oeconomicaAdBonumDomesticum
    ∧ M.regnativaAdBonumCommune
    ∧ ¬ M.eademSpecie SpeciesPrudentiae.monastica SpeciesPrudentiae.oeconomica
    ∧ ¬ M.eademSpecie SpeciesPrudentiae.monastica SpeciesPrudentiae.regnativa
    ∧ ¬ M.eademSpecie SpeciesPrudentiae.oeconomica SpeciesPrudentiae.regnativa
    ∧ M.distinctioSpeciei.differensRatione SpeciesPrudentiae.monastica SpeciesPrudentiae.regnativa
    ∧ M.eademSpecieImplIdemBonumFormale := by
  rcases hB with ⟨_, h2, _, _, _⟩
  rcases h2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hM, hO, hR, hMO, hMR, hOR, hDiff, hImpl, _⟩
  exact ⟨hM, hO, hR, hMO, hMR, hOR, hDiff, hImpl⟩

/--
@provenance st_id="II-II.q47.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PrudentiaRegnativa", "PrudentiaPolitica", "Principes", "Subditi", "SecundumQuid"]
@english_summary "Prudence is not in rulers alone: it resides principally in rulers as regnative prudence, and participatively (secundum quid) in subjects as political prudence enabling rational self-direction in obeying."
-/
theorem thm_II_II_q47_a12 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.prudentiaRegnativaInPrincipibus
    ∧ M.prudentiaPoliticaInSubditis
    ∧ M.subditiParticipativeObediuntRatione
    ∧ SpeciesPrudentiae.regnativa ≠ SpeciesPrudentiae.politica := by
  rcases hB with ⟨_, h2, _, _, _⟩
  rcases h2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hPrin, hSub, hObed, _⟩
  exact ⟨hPrin, hSub, hObed, by decide⟩

/--
@provenance st_id="II-II.q47.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PrudentiaFalsa", "PrudentiaVeraImperfecta", "PrudentiaVeraPerfecta", "Simpliciter", "SecundumQuid"]
@english_summary "Sinners cannot possess true and perfect prudence simpliciter governing the whole human life (since it excludes vice against the ultimate end), though it is possible for sinners to have false prudence or imperfect true prudence secundum quid in a particular domain."
-/
theorem thm_II_II_q47_a13 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.peccatorNonHabetVeramPerfectam
    ∧ ¬ M.statusMoralis.simpliciter StatusMoralisPrudentiae.peccator
    ∧ M.statusMoralis.secundumQuid RespectusPrudentiae.quoadFinemParticularem StatusMoralisPrudentiae.peccator
    ∧ M.ordoModalis.possibile M.peccatorPotestHabereFalsam
    ∧ M.ordoModalis.possibile M.peccatorPotestHabereImperfectam
    ∧ M.perfectaExcluditVitiumContraFinem := by
  rcases hB with ⟨_, h2, _, _, _⟩
  rcases h2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    hNoPerf, hNonS, hSec, hFalsa, hImp, hExcl, _⟩
  have hDist := distinguo_simpliciter_secundumQuid M.statusMoralis StatusMoralisPrudentiae.peccator
    RespectusPrudentiae.quoadFinemParticularem hNonS hSec
  exact ⟨hNoPerf, hDist.1, hDist.2, hFalsa, hImp, hExcl⟩

/--
@provenance st_id="II-II.q47.a14" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Caritas", "ConnexioVirtutum", "PrudentiaInfusa", "Simpliciter", "SecundumQuid"]
@english_summary "Because the virtues are connected through charity, infused prudence is present simpliciter in all who have sanctifying grace for matters necessary to salvation, though it remains possible to lack acquired quickness in complex worldly affairs secundum quid."
-/
theorem thm_II_II_q47_a14 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.gratiamHabensHabetCaritatem
    ∧ M.gratiamHabensHabetInfusam
    ∧ M.statusMoralis.simpliciter StatusMoralisPrudentiae.habensGratiam
    ∧ M.statusMoralis.secundumQuid RespectusPrudentiae.quoadStatumGratiae StatusMoralisPrudentiae.habensGratiam
    ∧ M.ordoModalis.possibile M.gratiamHabensPotestCarereExpedita
    ∧ M.ip.ip_0474_connexio_virtutum_and_infused_prudence := by
  rcases hB with ⟨_, h2, _, _, hIP⟩
  rcases h2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, hCar, hInf, hSimp, hSec, hNoExp, _⟩
  exact ⟨hCar, hInf, hSimp, hSec, hNoExp, hIP.2.2.2.1⟩

/--
@provenance st_id="II-II.q47.a15" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Experientia", "Doctrina", "PerSeNotum", "Simpliciter", "SecundumQuid"]
@english_summary "Complete prudence is not in us simpliciter by nature; only natural aptitude and first self-evident practical principles (quoad nos) are innate secundum quid, while acquired prudence develops through teaching and experience."
-/
theorem thm_II_II_q47_a15 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    ¬ M.statusMoralis.simpliciter StatusMoralisPrudentiae.homoSecundumNaturam
    ∧ M.statusMoralis.secundumQuid RespectusPrudentiae.quoadAptitudinemNaturalem StatusMoralisPrudentiae.homoSecundumNaturam
    ∧ M.principiaPrimaPractica.quoadSe
    ∧ M.principiaPrimaPractica.quoadNos
    ∧ M.acquisitaExDoctrinaEtExperientia := by
  rcases hB with ⟨h1, h2, _, _, _⟩
  rcases h1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQuoadSe, _⟩
  rcases h2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, hNonS, hSec, hQuoadNos, hAcq, _⟩
  have hDist := distinguo_simpliciter_secundumQuid M.statusMoralis StatusMoralisPrudentiae.homoSecundumNaturam
    RespectusPrudentiae.quoadAptitudinemNaturalem hNonS hSec
  exact ⟨hDist.1, hDist.2, hQuoadSe, hQuoadNos, hAcq⟩

/--
@provenance st_id="II-II.q47.a16" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oblivio", "Passio", "PerSe", "PerAccidens", "RectitudoAppetitus"]
@english_summary "Prudence is not lost per se by forgetfulness alone because right appetite preserves it; forgetfulness may impede it per accidens, whereas corrupting passions destroy prudence per se."
-/
theorem thm_II_II_q47_a16 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.nonPerditurPerSePerOblivionem
    ∧ M.conservaturPerRectitudinemAppetitus
    ∧ M.ordoModalis.possibile M.impediturPerAccidensPerOblivionem
    ∧ M.corrumpiturPerSePerPassiones
    ∧ CausalitasModus.perSe ≠ CausalitasModus.perAccidens
    ∧ M.ip.ip_0472_rectified_appetite_and_end_means_division := by
  rcases hB with ⟨_, h2, _, _, hIP⟩
  rcases h2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
    _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNoObl, hCons, hImpObl, hPass⟩
  exact ⟨hNoObl, hCons, hImpObl, hPass, by decide, hIP.2.1⟩

/--
@provenance st_id="II-II.q48.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PartesIntegrales", "PartesSubiectivae", "PartesPotentiales", "Eubulia", "Synesis", "Gnome", "Conveniens", "NecessariumAbsolute"]
@english_summary "Three kinds of parts are fittingly (conveniens, not by absolute necessity) assigned to prudence: eight integral, five subjective (monastica, oeconomica, regnativa, politica, militaris), and three potential (eubulia, synesis, gnome); Disputatio has 5 OBJ, 0 SC, 5 RES with OBJ_4 distinguished secundum quid."
-/
theorem thm_II_II_q48_a1 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    (M.ordoModalis.conveniens M.assignatioTripartitaConvenit
      ∧ ¬ M.ordoModalis.necessariumAbsolute M.assignatioTripartitaConvenit
      ∧ M.ordoModalis.possibile M.assignatioTripartitaConvenit)
    ∧ (M.habetGenusIntegralis ∧ M.habetGenusSubiectiva ∧ M.habetGenusPotentialis)
    ∧ (M.parsSubiectivaMonastica ∧ M.parsSubiectivaOeconomica ∧ M.parsSubiectivaRegnativa ∧ M.parsSubiectivaPolitica ∧ M.parsSubiectivaMilitaris)
    ∧ (M.parsPotentialisEubulia ∧ M.parsPotentialisSynesis ∧ M.parsPotentialisGnome)
    ∧ M.disputatioQ48A1.length = 5
    ∧ ({ articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 4, responsio := some 4, modus := ModusResolutionis.distinguishedSecundumQuid } ∈ M.disputatioQ48A1)
    ∧ M.ip.ip_0475_tripartite_parts_and_contingency_experience := by
  rcases hB with ⟨_, _, h3, hD, hIP⟩
  rcases h3 with ⟨hConv, hNonAbs, hGI, hGS, hGP, hSM, hSO, hSR, hSP, hSMil, hPE, hPSyn, hPG, _⟩
  rcases hD.2.2 with ⟨hLen5, _, _, _, _, hObj4, _⟩
  have hPoss := M.ordoModalis.conv_impl_poss M.assignatioTripartitaConvenit hConv
  exact ⟨⟨hConv, hNonAbs, hPoss⟩, ⟨hGI, hGS, hGP⟩, ⟨hSM, hSO, hSR, hSP, hSMil⟩, ⟨hPE, hPSyn, hPG⟩, hLen5, hObj4, hIP.2.2.2.2⟩

/--
@provenance st_id="II-II.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Memoria", "ParsIntegralis", "Contingentia", "Experientia"]
@english_summary "Memory is a quasi-integral part of prudence because contingent matters of action lack demonstrative necessity and depend on retained experience of what happens in the past."
-/
theorem thm_II_II_q49_a1 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.parsIntegralisMemoria
    ∧ M.memoriaExPraeteritisContingentia
    ∧ M.ip.ip_0475_tripartite_parts_and_contingency_experience := by
  rcases hB with ⟨_, _, h3, _, hIP⟩
  rcases h3 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hMem, hMemExp, _⟩
  exact ⟨hMem, hMemExp, hIP.2.2.2.2⟩

/--
@provenance st_id="II-II.q49.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intellectus", "Intelligentia", "RectaAestimatio", "PerSeNotum", "SecundumQuid"]
@english_summary "Understanding (intellectus/nous), taken not as the bare intellectual power but as right estimate of a singular practical principle or end, is an integral part of prudence (OBJ_1 and OBJ_3 distinguished secundum quid)."
-/
theorem thm_II_II_q49_a2 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.parsIntegralisIntellectus
    ∧ M.intellectusNonEstPotentiaNuda
    ∧ M.intellectusRectaAestimatioFinis
    ∧ M.intellectusSecundumQuidFinium
    ∧ M.principiaPrimaPractica.quoadSe := by
  rcases hB with ⟨h1, _, h3, _, _⟩
  rcases h1 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hQuoadSe, _⟩
  rcases h3 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hInt, hNotNuda, hAest, hSec, _⟩
  exact ⟨hInt, hNotNuda, hAest, hSec, hQuoadSe⟩

/--
@provenance st_id="II-II.q49.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Docilitas", "ParsIntegralis", "Singularia", "Experientia", "Disciplina"]
@english_summary "Docility is an integral part of prudence because the infinite variety of contingent singular actions requires readiness to learn from the wise and experienced."
-/
theorem thm_II_II_q49_a3 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.parsIntegralisDocilitas
    ∧ M.docilitasDiscitAbExpertis
    ∧ M.cognoscitSingularia := by
  rcases hB with ⟨h1, _, h3, _, _⟩
  rcases h1 with ⟨_, _, _, _, _, _, _, _, _, _, hSing, _⟩
  rcases h3 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hDoc, hDisc, _⟩
  exact ⟨hDoc, hDisc, hSing⟩

/--
@provenance st_id="II-II.q49.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Solertia", "Eustochia", "ParsIntegralis", "Contingentia"]
@english_summary "Shrewdness (solertia, complementary to docility) is an integral part of prudence enabling prompt, apt self-directed discovery of the right course in sudden contingent situations."
-/
theorem thm_II_II_q49_a4 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.parsIntegralisSolertia
    ∧ M.solertiaInventioPrompta
    ∧ ParsIntegralisPrudentiae.solertia ≠ ParsIntegralisPrudentiae.docilitas := by
  rcases hB with ⟨_, _, h3, _, _⟩
  rcases h3 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hSol, hInv, _⟩
  exact ⟨hSol, hInv, by decide⟩

/--
@provenance st_id="II-II.q49.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Consilium", "ParsIntegralis", "DiscursusRationis"]
@english_summary "Reason (not as the bare faculty of the soul, but as the good discursive use of reason in taking counsel) is an integral part of prudence."
-/
theorem thm_II_II_q49_a5 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.parsIntegralisRatio
    ∧ M.ratioNonEstPotentiaNuda
    ∧ M.ratioBonusUsusInConsilio
    ∧ M.habetConsilium := by
  rcases hB with ⟨_, h2, h3, _, _⟩
  rcases h2 with ⟨hCons, _⟩
  rcases h3 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hRat, hNotNuda, hUsus, _⟩
  exact ⟨hRat, hNotNuda, hUsus, hCons⟩

/--
@provenance st_id="II-II.q49.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Providentia", "ParsIntegralis", "FuturumContingens", "SecundumQuid"]
@english_summary "Foresight (providentia) is the principal integral part of prudence, ordering present contingent actions to a future end and distinguished secundum quid from divine providence (OBJ_2)."
-/
theorem thm_II_II_q49_a6 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.parsIntegralisProvidentia
    ∧ M.providentiaOrdinatAdFuturumFinem
    ∧ M.providentiaEstParsPrincipalis
    ∧ M.providentiaNonEstDivina
    ∧ M.providentiaSecundumQuidContingens := by
  rcases hB with ⟨_, _, h3, _, _⟩
  rcases h3 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hProv, hOrd, hPrinc, hNonDiv, hSec, _⟩
  exact ⟨hProv, hOrd, hPrinc, hNonDiv, hSec⟩

/--
@provenance st_id="II-II.q49.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumspectio", "Circumstantiae", "SecundumSe", "Conveniens", "SecundumQuid"]
@english_summary "Circumspection is an integral part of prudence ensuring that what is good secundum se is also fitting (conveniens, hence possible) to the end given concrete circumstances (OBJ_1 and OBJ_3 distinguished secundum quid)."
-/
theorem thm_II_II_q49_a7 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.parsIntegralisCircumspectio
    ∧ M.circumspectioAttenditCircumstantias
    ∧ M.ordoModalis.conveniens M.circumspectioBonumConvenitFini
    ∧ M.ordoModalis.possibile M.circumspectioBonumConvenitFini
    ∧ M.circumspectioSecundumQuid := by
  rcases hB with ⟨_, _, h3, _, _⟩
  rcases h3 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hCirc, hAtt, hConv, hSec, _⟩
  have hPoss := M.ordoModalis.conv_impl_poss M.circumspectioBonumConvenitFini hConv
  exact ⟨hCirc, hAtt, hConv, hPoss, hSec⟩

/--
@provenance st_id="II-II.q49.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Cautio", "ParsIntegralis", "Impedimenta", "MalumApparens", "Contingentia"]
@english_summary "Caution is an integral part of prudence enabling the agent to discern latent evil disguised under the appearance of good and to avoid contingent impediments to action."
-/
theorem thm_II_II_q49_a8 (M : II_II_Q47_Q49_DePrudentiaState) (hB : RespondeoBody M) :
    M.parsIntegralisCautio
    ∧ M.cautioDiscernitMalumLatens
    ∧ M.cautioEvitatImpedimenta
    ∧ M.dirigitContingentiaAgibilia := by
  rcases hB with ⟨h1, _, h3, _, _⟩
  rcases h1 with ⟨_, _, _, _, _, _, _, _, _, _, _, hCont, _⟩
  rcases h3 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hCaut, hDisc, hEvit⟩
  exact ⟨hCaut, hDisc, hEvit, hCont⟩

end FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia
