import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality

/-!
BlindA pure specification-only module for ST II-II, qq. 47-49 (`De Prudentia`),
covering 25 articles in register `S3_ACTION_LAW_VIRTUE` (`AUTHENTIC_ST`).
Formalizes the essence, subject, acts, species, and quasi-integral/subjective/potential
parts of prudence, including explicit non-bijective Disputatio structures for
`II-II.q47.a6` (`DirectResp:OBJ_2`) and `II-II.q47.a7` (`DirectResp:OBJ_1`).
-/
namespace FormalSumma.BlindA.II_II_Q47_Q49_DePrudentia

open FormalSumma.Kernel

/-- Register marker for this treatise slice. -/
def regestumPrudentiae : RegestumLogicum := RegestumLogicum.S3_ACTION_LAW_VIRTUE

/-- Canonical formal notion (`ratio`) of prudence as right reason applied to action. -/
def ratioPrudentiae : Ratio := Ratio.mk "recta ratio agibilium"

/-- Potencies of the rational soul relevant to locating the subject of prudence. -/
inductive PotentiaAnimae where
  | intellectusSpeculativus
  | ratioPractica
  | voluntas
  | appetitusSensitivus
  deriving DecidableEq, Repr

/-- The three acts of practical reason ordered by prudence (`consilium`, `iudicium`, `praeceptum`). -/
inductive ActusPrudentiae where
  | consilium
  | iudicium
  | praeceptum
  deriving DecidableEq, Repr

/-- Species / subjective parts of prudence ordered to personal, domestic, or common good. -/
inductive SpeciesPrudentiae where
  | monastica
  | oeconomica
  | regnativa
  | politica
  | militaris
  deriving DecidableEq, Repr

/-- Threefold division of prudence as true (perfect or imperfect) versus false (`ST II-II, q. 47, a. 13`). -/
inductive GradusVeritatisPrudentiae where
  | prudentiaFalsa
  | prudentiaVeraImperfecta
  | prudentiaVeraPerfecta
  deriving DecidableEq, Repr

/-- Threefold taxonomy of parts of a virtue (`ST II-II, q. 48, a. 1`). -/
inductive GenusPartisVirtutis where
  | integralis
  | subiectiva
  | potentialis
  deriving DecidableEq, Repr

/-- Eight quasi-integral parts of prudence (`ST II-II, q. 49, aa. 1-8`). -/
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

/-- Qualification respects (`secundum quid`) used across the *distinguo* replies of qq. 47-49. -/
inductive RespectusPrudentiae where
  | quoadSpeculativaPrincipia
  | quoadImperiumVirtutis
  | quoadRegimenMultitudinis
  | quoadSubditos
  | quoadFinemParticularem
  | quoadStatumGratiae
  | quoadPartesVirtutis
  | quoadIntellectumFinium
  | quoadProvidentiamContingens
  | quoadCircumstantias
  deriving DecidableEq, Repr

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

/-- Predicate witnessing that a Disputatio resolves at least one objection directly in the *respondeo*. -/
def nonBijectivaDirecta (links : List DisputatioLink) : Prop :=
  ∃ l : DisputatioLink, l ∈ links ∧ l.responsio = none ∧ l.modus = ModusResolutionis.directRespondeo

/-- Explicit non-bijective Disputatio map for `II-II.q47.a6`: 3 OBJ, 1 SC, 2 RES, `DirectResp:OBJ_2`. -/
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

/-- Explicit non-bijective Disputatio map for `II-II.q47.a7`: 3 OBJ, 1 SC, 2 RES, `DirectResp:OBJ_1`. -/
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

/-- Explicit Disputatio map for `II-II.q48.a1`: 5 OBJ, 0 SC, 5 RES (`RES_4` distinguished *secundum quid*). -/
def disputatio_II_II_q48_a1 : List DisputatioLink :=
  [ { articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 1, responsio := some 1, modus := ModusResolutionis.refutedPremise }
  , { articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 2, responsio := some 2, modus := ModusResolutionis.refutedPremise }
  , { articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 3, responsio := some 3, modus := ModusResolutionis.refutedPremise }
  , { articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 4, responsio := some 4, modus := ModusResolutionis.distinguishedSecundumQuid }
  , { articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 5, responsio := some 5, modus := ModusResolutionis.refutedPremise }
  ]

/--
Core domain specification for ST II-II, qq. 47-49 (`De Prudentia`).
Exposes pure predicates and Kernel structures without embedding doctrinal theorems as fields,
so downstream models and countermodels can instantiate and test each article thesis independently.
-/
structure SpecII_II_Q47_Q49_DePrudentia (U : Type) where
  ordoModalis                         : OrdoModalis
  qualificata                         : QualifiedPred U RespectusPrudentiae
  principiaPrimaPractica              : PerSeNotumStatus
  distinctioSpeciei                   : DistinctioReEtRatione SpeciesPrudentiae
  estPrudentia                        : U → Prop
  estPrudentiaInfusa                  : U → Prop
  estPrudentiaAcquisita               : U → Prop
  estHabitus                          : U → Prop
  estVirtus                           : U → Prop
  estVirtusSpecialis                  : U → Prop
  estVirtusMoralis                    : U → Prop
  estPeccator                         : U → Prop
  habetGratiam                        : U → Prop
  estPrinceps                         : U → Prop
  estSubditus                         : U → Prop
  esseOperativumBonum                 : Esse U → Prop
  inPotentia                          : U → PotentiaAnimae → Prop
  ratioObiecti                        : U → Ratio → Prop
  ordinatGenusActus                   : U → GenusActus → Prop
  habetRectumUsum                     : U → Prop
  praesupponitRectitudinemAppetitus   : U → Prop
  cognoscitUniversalia                : U → Prop
  cognoscitSingularia                 : U → Prop
  dirigitContingentiaAgibilia         : U → Prop
  praestituitFinemMoralibus           : U → U → Prop
  disponitEaQuaeSuntAdFinem           : U → U → Prop
  synderesisPraestituitFinem          : U → Prop
  constituitMedium                    : U → U → MediumVirtutis → Prop
  conformitasRationiRectae            : U → Prop
  habetActum                          : U → ActusPrudentiae → Prop
  estActusPrincipalis                 : U → ActusPrudentiae → Prop
  includitSollicitudinem              : U → Prop
  vigilantiaAdExecutionem             : U → Prop
  extenditurAdRegimenMultitudinis     : U → Prop
  ordinaturAdBonumCommune             : SpeciesPrudentiae → Prop
  ordinaturAdBonumProprium            : SpeciesPrudentiae → Prop
  ordinaturAdBonumDomesticum          : SpeciesPrudentiae → Prop
  eademSpeciePrudentiae               : SpeciesPrudentiae → SpeciesPrudentiae → Prop
  idemBonumFormale                    : SpeciesPrudentiae → SpeciesPrudentiae → Prop
  possidetSpeciesPrudentiae           : U → SpeciesPrudentiae → Prop
  participatRegimenRationis           : U → Prop
  habetGradumVeritatis                : U → GradusVeritatisPrudentiae → Prop
  excluditVitiumContraFinemUltimum    : U → Prop
  connexaCumCaritate                  : U → Prop
  exNaturaInest                       : U → Prop
  exDoctrinaEtExperientia             : U → Prop
  aptitudoNaturalisAdPrincipia        : U → Prop
  perditurPerOblivionem               : U → CausalitasModus → Prop
  impediturPerOblivionem              : U → CausalitasModus → Prop
  conservaturPerRectitudinemAppetitus : U → Prop
  corrumpiturPerPassiones             : U → CausalitasModus → Prop
  habetGenusPartis                    : GenusPartisVirtutis → Prop
  parsPotentialisAdest                : U → Prop
  parsIntegralisNecessaria            : U → ParsIntegralisPrudentiae → Prop
  rectaAestimatioFinisParticularis    : U → Prop
  inquiretPerRationemDiscursivam      : U → Prop
  exPraeteritisColligitContingentia   : U → Prop
  discitAbExpertis                    : U → Prop
  coniectatMedieSubito                : U → Prop
  ordinatPraesentiaAdFuturumFinem     : U → Prop
  estProvidentiaDivina                : U → Prop
  attenditCircumstantias              : U → Prop
  bonumSecundumSe                     : U → Prop
  convenitFiniCumCircumstantiis       : U → Prop
  discernitMalumLatensSubSpecieBoni   : U → Prop
  evitatImpedimentaContingentia       : U → Prop

/--
@provenance st_id="II-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Ratio", "Voluntas", "RectaRatioAgibilium", "PotentiaCognitiva"]
@english_summary "Prudence resides primarily in the cognitive faculty (reason), not in the appetitive will, while presupposing rectitude of appetite toward the end."
-/
def thesis_II_II_q47_a1 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ p : U, S.estPrudentia p →
    S.inPotentia p PotentiaAnimae.ratioPractica
    ∧ ¬ S.inPotentia p PotentiaAnimae.voluntas
    ∧ ¬ S.inPotentia p PotentiaAnimae.appetitusSensitivus
    ∧ S.praesupponitRectitudinemAppetitus p

/--
@provenance st_id="II-II.q47.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["RatioPractica", "IntellectusSpeculativus", "Agibilia", "ActusHumanus", "SecundumQuid"]
@english_summary "Prudence belongs properly to practical reason rather than speculative reason, applying right reason to human action (with OBJ_1 distinguished secundum quid)."
-/
def thesis_II_II_q47_a2 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ p : U, S.estPrudentia p →
    S.inPotentia p PotentiaAnimae.ratioPractica
    ∧ ¬ S.inPotentia p PotentiaAnimae.intellectusSpeculativus
    ∧ S.ordinatGenusActus p GenusActus.actusHumanus
    ∧ S.qualificata.secundumQuid RespectusPrudentiae.quoadSpeculativaPrincipia p

/--
@provenance st_id="II-II.q47.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Singularia", "Universalia", "Contingentia", "ActusHumanus", "Prudentia"]
@english_summary "Prudence must know both universal principles and singulars, because human actions occur in singular contingent matters."
-/
def thesis_II_II_q47_a3 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ p : U, S.estPrudentia p →
    S.cognoscitUniversalia p
    ∧ S.cognoscitSingularia p
    ∧ S.dirigitContingentiaAgibilia p
    ∧ S.ordinatGenusActus p GenusActus.actusHumanus

/--
@provenance st_id="II-II.q47.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Esse", "UsusRectus", "Ratio"]
@english_summary "Prudence is truly a virtue because it is an operative habit giving not merely aptness for good work but also right use grounded in rectified appetite."
-/
def thesis_II_II_q47_a4 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ p : U, S.estPrudentia p →
    S.estHabitus p
    ∧ S.estVirtus p
    ∧ S.esseOperativumBonum (Esse.mk p)
    ∧ S.habetRectumUsum p
    ∧ S.praesupponitRectitudinemAppetitus p

/--
@provenance st_id="II-II.q47.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusSpecialis", "Ratio", "ObiectumFormale", "Habitus", "RectaRatioAgibilium"]
@english_summary "Prudence is a special virtue distinguished by its own formal object, namely right reason applied to matters of action."
-/
def thesis_II_II_q47_a5 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ p : U, S.estPrudentia p →
    S.estVirtusSpecialis p
    ∧ S.ratioObiecti p ratioPrudentiae

/--
@provenance st_id="II-II.q47.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Finis", "VirtusMoralis", "Synderesis", "PerSeNotum", "EaQuaeSuntAdFinem"]
@english_summary "Prudence does not appoint the end to moral virtues (natural reason/synderesis does), but disposes the means toward that end; non-bijective Disputatio answers OBJ_2 directly in respondeo."
-/
def thesis_II_II_q47_a6 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  (∀ p v : U, S.estPrudentia p → S.estVirtusMoralis v →
      ¬ S.praestituitFinemMoralibus p v
      ∧ S.disponitEaQuaeSuntAdFinem p v)
  ∧ (∀ v : U, S.estVirtusMoralis v → S.synderesisPraestituitFinem v)
  ∧ S.principiaPrimaPractica.quoadSe
  ∧ nonBijectivaDirecta disputatio_II_II_q47_a6
  ∧ ({ articulus := ArticulusId.mk "II-II.q47.a6", obiectio := 1, responsio := some 1, modus := ModusResolutionis.refutedPremise } ∈ disputatio_II_II_q47_a6)
  ∧ ({ articulus := ArticulusId.mk "II-II.q47.a6", obiectio := 2, responsio := none,   modus := ModusResolutionis.directRespondeo } ∈ disputatio_II_II_q47_a6)
  ∧ ({ articulus := ArticulusId.mk "II-II.q47.a6", obiectio := 3, responsio := some 2, modus := ModusResolutionis.refutedPremise } ∈ disputatio_II_II_q47_a6)

/--
@provenance st_id="II-II.q47.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRationis", "VirtusMoralis", "RatioRecta", "SecundumQuid"]
@english_summary "Prudence determines the rational mean (medium rationis) of moral virtues; non-bijective Disputatio answers OBJ_1 directly in respondeo and distinguishes OBJ_2 secundum quid."
-/
def thesis_II_II_q47_a7 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  (∀ p v : U, S.estPrudentia p → S.estVirtusMoralis v →
      S.constituitMedium p v MediumVirtutis.mediumRationis
      ∧ S.conformitasRationiRectae v)
  ∧ (∀ p : U, S.estPrudentia p →
      S.qualificata.secundumQuid RespectusPrudentiae.quoadImperiumVirtutis p)
  ∧ nonBijectivaDirecta disputatio_II_II_q47_a7
  ∧ ({ articulus := ArticulusId.mk "II-II.q47.a7", obiectio := 1, responsio := none,   modus := ModusResolutionis.directRespondeo } ∈ disputatio_II_II_q47_a7)
  ∧ ({ articulus := ArticulusId.mk "II-II.q47.a7", obiectio := 2, responsio := some 1, modus := ModusResolutionis.distinguishedSecundumQuid } ∈ disputatio_II_II_q47_a7)
  ∧ ({ articulus := ArticulusId.mk "II-II.q47.a7", obiectio := 3, responsio := some 2, modus := ModusResolutionis.refutedPremise } ∈ disputatio_II_II_q47_a7)

/--
@provenance st_id="II-II.q47.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praeceptum", "Consilium", "Iudicium", "ApplicatioAdOpus", "ActusHumanus"]
@english_summary "Command (praeceptum), applying counsel and judgment to action, is the chief and proper act of prudence."
-/
def thesis_II_II_q47_a8 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ p : U, S.estPrudentia p →
    S.habetActum p ActusPrudentiae.consilium
    ∧ S.habetActum p ActusPrudentiae.iudicium
    ∧ S.habetActum p ActusPrudentiae.praeceptum
    ∧ S.estActusPrincipalis p ActusPrudentiae.praeceptum
    ∧ ¬ S.estActusPrincipalis p ActusPrudentiae.consilium
    ∧ ¬ S.estActusPrincipalis p ActusPrudentiae.iudicium

/--
@provenance st_id="II-II.q47.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sollicitudo", "Vigilantia", "Praeceptum", "Prudentia"]
@english_summary "Solicitude and vigilance belong to prudence so that its commands are executed promptly and carefully without negligence."
-/
def thesis_II_II_q47_a9 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ p : U, S.estPrudentia p →
    S.includitSollicitudinem p
    ∧ S.vigilantiaAdExecutionem p

/--
@provenance st_id="II-II.q47.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["RegimenMultitudinis", "BonumCommune", "BonumProprium", "SecundumQuid"]
@english_summary "Following the Latin query (utrum prudentia se extendat ad regimen multitudinis), prudence extends beyond private good to governance of a multitude ordered to the common good (OBJ_1 distinguished secundum quid)."
-/
def thesis_II_II_q47_a10 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  (∀ p : U, S.estPrudentia p →
      S.extenditurAdRegimenMultitudinis p
      ∧ S.qualificata.secundumQuid RespectusPrudentiae.quoadRegimenMultitudinis p)
  ∧ S.ordinaturAdBonumCommune SpeciesPrudentiae.regnativa

/--
@provenance st_id="II-II.q47.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumProprium", "BonumDomesticum", "BonumCommune", "SpeciesPrudentiae", "Ratio"]
@english_summary "Prudence concerning one's own good (monastica) is specifically distinct from domestic prudence (oeconomica) and political/regnative prudence ordered to the common good."
-/
def thesis_II_II_q47_a11 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  S.ordinaturAdBonumProprium SpeciesPrudentiae.monastica
  ∧ S.ordinaturAdBonumDomesticum SpeciesPrudentiae.oeconomica
  ∧ S.ordinaturAdBonumCommune SpeciesPrudentiae.regnativa
  ∧ ¬ S.eademSpeciePrudentiae SpeciesPrudentiae.monastica SpeciesPrudentiae.oeconomica
  ∧ ¬ S.eademSpeciePrudentiae SpeciesPrudentiae.monastica SpeciesPrudentiae.regnativa
  ∧ ¬ S.eademSpeciePrudentiae SpeciesPrudentiae.oeconomica SpeciesPrudentiae.regnativa
  ∧ S.distinctioSpeciei.differensRatione SpeciesPrudentiae.monastica SpeciesPrudentiae.regnativa
  ∧ (∀ sp1 sp2 : SpeciesPrudentiae, S.eademSpeciePrudentiae sp1 sp2 → S.idemBonumFormale sp1 sp2)

/--
@provenance st_id="II-II.q47.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PrudentiaRegnativa", "PrudentiaPolitica", "Principes", "Subditi", "SecundumQuid"]
@english_summary "Prudence resides principally in rulers as regnative prudence, yet also resides participatively (secundum quid) in subjects directing themselves in obedience."
-/
def thesis_II_II_q47_a12 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  (∀ r : U, S.estPrinceps r → S.possidetSpeciesPrudentiae r SpeciesPrudentiae.regnativa)
  ∧ (∀ s : U, S.estSubditus s →
      S.possidetSpeciesPrudentiae s SpeciesPrudentiae.politica
      ∧ S.participatRegimenRationis s
      ∧ S.qualificata.secundumQuid RespectusPrudentiae.quoadSubditos s)

/--
@provenance st_id="II-II.q47.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PrudentiaFalsa", "PrudentiaVeraImperfecta", "PrudentiaVeraPerfecta", "Simpliciter", "SecundumQuid"]
@english_summary "Sinners may have false prudence or imperfect true prudence regarding a particular good, but never perfect true prudence directed to the due end of the whole human life."
-/
def thesis_II_II_q47_a13 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  (∀ s : U, S.estPeccator s →
      ¬ S.habetGradumVeritatis s GradusVeritatisPrudentiae.prudentiaVeraPerfecta
      ∧ ¬ S.qualificata.simpliciter s
      ∧ S.qualificata.secundumQuid RespectusPrudentiae.quoadFinemParticularem s)
  ∧ S.ordoModalis.possibile (∃ s : U, S.estPeccator s ∧ S.habetGradumVeritatis s GradusVeritatisPrudentiae.prudentiaFalsa)
  ∧ S.ordoModalis.possibile (∃ s : U, S.estPeccator s ∧ S.habetGradumVeritatis s GradusVeritatisPrudentiae.prudentiaVeraImperfecta)
  ∧ (∀ p : U, S.habetGradumVeritatis p GradusVeritatisPrudentiae.prudentiaVeraPerfecta → S.excluditVitiumContraFinemUltimum p)

/--
@provenance st_id="II-II.q47.a14" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Caritas", "ConnexioVirtutum", "PrudentiaInfusa", "SecundumQuid"]
@english_summary "Because the virtues are connected with charity, infused prudence is present in all who have grace (distinguished secundum quid from acquired worldly shrewdness)."
-/
def thesis_II_II_q47_a14 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ x : U, S.habetGratiam x →
    S.estPrudentiaInfusa x
    ∧ S.connexaCumCaritate x
    ∧ S.qualificata.secundumQuid RespectusPrudentiae.quoadStatumGratiae x

/--
@provenance st_id="II-II.q47.a15" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Experientia", "Doctrina", "PerSeNotum", "Simpliciter"]
@english_summary "Prudence is not in us simpliciter by nature; only natural aptitude and first self-evident principles are innate, while full prudence arises from teaching and experience."
-/
def thesis_II_II_q47_a15 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  (∀ p : U, S.estPrudentiaAcquisita p →
      ¬ S.exNaturaInest p
      ∧ ¬ S.qualificata.simpliciter p
      ∧ S.aptitudoNaturalisAdPrincipia p
      ∧ S.exDoctrinaEtExperientia p)
  ∧ S.principiaPrimaPractica.quoadSe
  ∧ S.principiaPrimaPractica.quoadNos

/--
@provenance st_id="II-II.q47.a16" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oblivio", "PerSe", "PerAccidens", "RectitudoAppetitus", "Passio"]
@english_summary "Prudence is not directly (per se) lost by forgetfulness because right appetite preserves it, though forgetfulness can hinder it accidentally (per accidens) and passions can corrupt it directly."
-/
def thesis_II_II_q47_a16 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  (∀ p : U, S.estPrudentia p →
      ¬ S.perditurPerOblivionem p CausalitasModus.perSe
      ∧ S.conservaturPerRectitudinemAppetitus p
      ∧ S.corrumpiturPerPassiones p CausalitasModus.perSe)
  ∧ S.ordoModalis.possibile (∃ p : U, S.estPrudentia p ∧ S.impediturPerOblivionem p CausalitasModus.perAccidens)

/--
@provenance st_id="II-II.q48.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PartesIntegrales", "PartesSubiectivae", "PartesPotentiales", "Conveniens", "SecundumQuid"]
@english_summary "Three kinds of parts are fittingly assigned to prudence: integral, subjective, and potential (5 OBJ, 0 SC, 5 RES, with OBJ_4 distinguished secundum quid)."
-/
def thesis_II_II_q48_a1 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  S.habetGenusPartis GenusPartisVirtutis.integralis
  ∧ S.habetGenusPartis GenusPartisVirtutis.subiectiva
  ∧ S.habetGenusPartis GenusPartisVirtutis.potentialis
  ∧ S.ordoModalis.conveniens (∀ p : U, S.estPrudentia p → S.parsPotentialisAdest p)
  ∧ ({ articulus := ArticulusId.mk "II-II.q48.a1", obiectio := 4, responsio := some 4, modus := ModusResolutionis.distinguishedSecundumQuid } ∈ disputatio_II_II_q48_a1)
  ∧ disputatio_II_II_q48_a1.length = 5

/--
@provenance st_id="II-II.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Memoria", "ParsIntegralis", "Contingentia", "Experientia"]
@english_summary "Memory is a quasi-integral part of prudence because knowing what happens in most contingent cases depends on retained experience of the past."
-/
def thesis_II_II_q49_a1 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ p : U, S.estPrudentia p →
    S.parsIntegralisNecessaria p ParsIntegralisPrudentiae.memoria
    ∧ S.exPraeteritisColligitContingentia p

/--
@provenance st_id="II-II.q49.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intellectus", "Intelligentia", "RectaAestimatio", "PerSeNotum", "SecundumQuid"]
@english_summary "Understanding (intuition/nous), understood as right estimate of a singular end or practical principle rather than the bare faculty, is an integral part of prudence (OBJ_1 and OBJ_3 distinguished secundum quid)."
-/
def thesis_II_II_q49_a2 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  (∀ p : U, S.estPrudentia p →
      S.parsIntegralisNecessaria p ParsIntegralisPrudentiae.intellectus
      ∧ S.rectaAestimatioFinisParticularis p
      ∧ S.qualificata.secundumQuid RespectusPrudentiae.quoadIntellectumFinium p)
  ∧ S.principiaPrimaPractica.quoadSe

/--
@provenance st_id="II-II.q49.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Docilitas", "ParsIntegralis", "Singularia", "Experientia"]
@english_summary "Docility is an integral part of prudence because the infinite variety of singular actions requires readiness to learn from the experienced and wise."
-/
def thesis_II_II_q49_a3 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ p : U, S.estPrudentia p →
    S.parsIntegralisNecessaria p ParsIntegralisPrudentiae.docilitas
    ∧ S.discitAbExpertis p

/--
@provenance st_id="II-II.q49.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Solertia", "Eustochia", "ParsIntegralis", "Contingentia"]
@english_summary "Shrewdness (solertia) is an integral part of prudence enabling quick, apt discovery of the right course in sudden contingent situations."
-/
def thesis_II_II_q49_a4 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ p : U, S.estPrudentia p →
    S.parsIntegralisNecessaria p ParsIntegralisPrudentiae.solertia
    ∧ S.coniectatMedieSubito p

/--
@provenance st_id="II-II.q49.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Consilium", "ParsIntegralis", "DiscursusRationis"]
@english_summary "Discursive reason is an integral part of prudence because good counsel requires moving rationally from known principles and particulars to what is to be done."
-/
def thesis_II_II_q49_a5 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ p : U, S.estPrudentia p →
    S.parsIntegralisNecessaria p ParsIntegralisPrudentiae.ratio
    ∧ S.habetActum p ActusPrudentiae.consilium
    ∧ S.inquiretPerRationemDiscursivam p

/--
@provenance st_id="II-II.q49.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Providentia", "ParsIntegralis", "FuturumContingens", "SecundumQuid"]
@english_summary "Foresight (providentia) is the principal integral part of prudence, ordering present contingent actions to a future end (distinguished secundum quid from divine providence)."
-/
def thesis_II_II_q49_a6 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ p : U, S.estPrudentia p →
    S.parsIntegralisNecessaria p ParsIntegralisPrudentiae.providentia
    ∧ S.ordinatPraesentiaAdFuturumFinem p
    ∧ ¬ S.estProvidentiaDivina p
    ∧ S.qualificata.secundumQuid RespectusPrudentiae.quoadProvidentiamContingens p

/--
@provenance st_id="II-II.q49.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumspectio", "Circumstantiae", "SecundumSe", "Conveniens", "SecundumQuid"]
@english_summary "Circumspection is an integral part of prudence ensuring that what is good secundum se is also fitting (conveniens) to the end given the concrete circumstances (OBJ_1 and OBJ_3 distinguished secundum quid)."
-/
def thesis_II_II_q49_a7 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ p : U, S.estPrudentia p →
    S.parsIntegralisNecessaria p ParsIntegralisPrudentiae.circumspectio
    ∧ S.attenditCircumstantias p
    ∧ S.ordoModalis.conveniens (S.bonumSecundumSe p → S.convenitFiniCumCircumstantiis p)
    ∧ S.qualificata.secundumQuid RespectusPrudentiae.quoadCircumstantias p

/--
@provenance st_id="II-II.q49.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Cautio", "ParsIntegralis", "Impedimenta", "MalumApparens"]
@english_summary "Caution is an integral part of prudence enabling the agent to distinguish true good from evil disguised as good and to avoid impediments in contingent action."
-/
def thesis_II_II_q49_a8 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ p : U, S.estPrudentia p →
    S.parsIntegralisNecessaria p ParsIntegralisPrudentiae.cautio
    ∧ S.discernitMalumLatensSubSpecieBoni p
    ∧ S.evitatImpedimentaContingentia p

end FormalSumma.BlindA.II_II_Q47_Q49_DePrudentia
