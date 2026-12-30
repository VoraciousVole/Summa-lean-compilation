import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "Esse", "Ratio", "PotentiaPassiva", "Conveniens", "Natura", "Ens", "Simpliciter", "SecundumQuid", "Iustitia", "SecundumSe", "PerSe", "QuoadNos", "PerSeNotum", "Electio", "Consilium", "Imperium", "Ius", "Intentio"]
@english_summary "BlindB pure specification module for Summa Theologiae I-II qq. 54-58 (De habitibus et virtutibus, 25 articles) covering the distinction of habits, essence and definition of virtue, subjects of virtue, intellectual virtues and prudence, and the distinction and interdependence of moral and intellectual virtues."
-/
namespace FormalSumma.BlindB.I_II_Q54_Q58_DeHabitibusEtVirtutibus

open FormalSumma.Kernel

/-- Taxonomy of powers and interior principles considered as possible subjects of virtue (`ST I-II, q. 56`). -/
inductive GenusPotentiae where
  | essentiaAnimae
  | intellectusSpeculativus
  | intellectusPracticus
  | voluntas
  | irascibilis
  | concupiscibilis
  | apprehensivaSensitivaInterior
  | apprehensivaSensitivaExterior
  deriving DecidableEq, Repr

/-- Mode in which a single virtue may relate to one or more powers (`ST I-II, q. 56, a. 2`). -/
inductive ModusInhaerentiaeVirtutis where
  | exAequo
  | secundumOrdinemPrincipalis
  | secundumOrdinemParticipata
  deriving DecidableEq, Repr

/-- Entitative habit (ordered to *esse*) vs. operative habit (ordered to operation, `ST I-II, q. 55, a. 2`). -/
inductive GenusHabitus where
  | entitativus
  | operativus
  deriving DecidableEq, Repr

/-- Specific division of habits by conformity or repugnance to nature (`ST I-II, q. 54, a. 3`). -/
inductive QualitasMoralisHabitus where
  | bonusConveniensNaturae
  | malusInconveniensNaturae
  deriving DecidableEq, Repr

/-- Origin of virtue distinguishing infused from acquired virtue (`ST I-II, q. 55, a. 4`). -/
inductive OrigoVirtutis where
  | infusaADeo
  | acquisitaPerActus
  deriving DecidableEq, Repr

/-- The five intellectual habits/virtues treated in `ST I-II, q. 57`: three speculative and two practical. -/
inductive SpeciesVirtutisIntellect where
  | intellectus
  | scientia
  | sapientia
  | ars
  | prudentia
  deriving DecidableEq, Repr

/-- Subordinate/annexed virtues of prudence (`ST I-II, q. 57, a. 6`). -/
inductive VirtusAdiunctaPrudentiae where
  | eubulia
  | synesis
  | gnome
  deriving DecidableEq, Repr

/-- Division of virtues into intellectual, moral, and (beyond human nature) theological (`ST I-II, q. 58, a. 3`). -/
inductive GenusVirtutisHumanae where
  | virtusIntellectualis
  | virtusMoralis
  | virtusTheologicaSupraHumanam
  deriving DecidableEq, Repr

/-- Ordered acts of practical reason governed by prudence and its annexed virtues (`ST I-II, q. 57, a. 6`). -/
inductive ActusPrudentiae where
  | consilium
  | iudiciumSecundumRegulasCommunes
  | iudiciumPraeterRegulasCommunes
  | imperium
  deriving DecidableEq, Repr

/-- Way a power participates in reason (`ST I-II, q. 58, a. 2`). -/
inductive ModusParticipandiRationem where
  | essentialiter
  | perParticipationem
  | nonParticipans
  deriving DecidableEq, Repr

/-- Dialectical mode by which a Scholastic reply or *respondeo* answers an objection. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directResp
  deriving DecidableEq, Repr

/-- Source of a response in the *disputatio* graph: directly in *respondeo* or in a numbered `ad n` reply. -/
inductive OrigoResponsionis where
  | exRespondeo
  | adObiectionem (resIdx : Nat)
  deriving DecidableEq, Repr

/-- Directed edge in the many-to-many *disputatio* graph between responses and objections. -/
structure DisputatioArcus where
  origo  : OrigoResponsionis
  objIdx : Nat
  modus  : ModusResponsionis
  deriving DecidableEq, Repr

/-- Canonical `Ratio` token for habit-multiplicity/composition considered *quoad obiecta*. -/
def ratioSecundumQuidObiecti : Ratio := ⟨"secundum_quid_obiecti"⟩

/-- Canonical `Ratio` token for virtue considered *secundum quid* as conferring mere faculty (*facultas*). -/
def ratioSecundumQuidFacultatis : Ratio := ⟨"secundum_quid_facultatis"⟩

/-- Canonical `Ratio` token for derivative/dispositive habits in interior sensitive apprehensions. -/
def ratioSecundumQuidDispositiva : Ratio := ⟨"secundum_quid_dispositiva"⟩

/-- Canonical `Ratio` token for the soul's essence serving as radical principle via powers. -/
def ratioSecundumQuidRadicalis : Ratio := ⟨"secundum_quid_radicalis"⟩

/-- Canonical `Ratio` token for acquired virtue omitting *sine nobis* in Augustine's definition. -/
def ratioSecundumQuidVirtutisAcquisitae : Ratio := ⟨"secundum_quid_virtutis_acquisitae"⟩

/-- Canonical `Ratio` token for *virtus* understood analogically as entitative disposition. -/
def ratioSecundumQuidEntitatis : Ratio := ⟨"secundum_quid_entitatis"⟩

/-- Specification interface over a domain `U` formalizing *ST* I-II qq. 54-58 (*De habitibus et virtutibus*). -/
structure SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus (U : Type) where
  modalitas                    : OrdoModalis
  estHabitus                   : U → Prop
  estPotentia                  : U → Prop
  estPotentiaPassiva           : U → Prop
  estActus                     : U → Prop
  estVirtus                    : U → Prop
  estVitium                    : U → Prop
  estObiectum                  : U → Prop
  estPrincipiumActivum         : U → Prop
  estSubiectum                 : U → Prop
  estAgens                     : U → Prop
  estEns                       : U → Prop
  naturaAgens                  : U → Natura U
  esseSubiecti                 : U → Esse U
  essentiaAnimae               : U → Essentia U
  genusPotentiae               : U → GenusPotentiae
  genusHabitus                 : U → GenusHabitus
  inestIn                      : U → U → Prop
  subiectumInhaerentiae        : U → U → ModusInhaerentiaeVirtutis → Prop
  habetObiectumMateriale       : U → U → Prop
  habetRatioFormalis           : U → Ratio → Prop
  ordinaturAd                  : U → U → Prop
  ordinaturAdActum             : U → U → Prop
  ordinaturAdEsse              : U → U → Prop
  principiumActivumHabitus     : U → U → Prop
  conveniensNaturae            : U → Prop
  repugnansNaturae             : U → Prop
  qualitasHabitus              : U → QualitasMoralisHabitus
  eiusdemSpeciei               : U → U → Prop
  distinctioHabituum           : DistinctioReEtRatione U
  qualitasSimplex              : U → Prop
  compositusExHabitibus        : QualifiedPred U Ratio
  extenditurAdPluraObiecta     : U → Prop
  subUnaRatioFormali           : U → Ratio → Prop
  determinataAdUnum            : U → Prop
  apertaAdPlura                : U → Prop
  perfectioPotentiae           : U → U → Prop
  habetRationemBoni            : U → Prop
  estOrdinataAdBonum           : U → Prop
  estOrdinataAdMalum           : U → Prop
  estBonaQualitas              : U → Prop
  estInMente                   : U → Prop
  quaRecteVivitur              : U → Prop
  quaNullusMaleUtitur          : U → Prop
  aDeoSineNobisOperata         : U → Prop
  acquisitaPerActusHumanos     : U → Prop
  origoVirtutis                : U → OrigoVirtutis
  definitioVirtutisPred        : QualifiedPred U Ratio
  causalitasSubiecti           : U → U → CausalitasModus → Prop
  estVirtusPred                : QualifiedPred U Ratio
  confertFacultatemBoniOperis  : U → Prop
  confertRectumUsum            : U → Prop
  estPerSeNotum                : U → PerSeNotumStatus
  estCognitaPerAliud           : U → Prop
  estVeritasUltimaOmnium       : U → Prop
  estVeritasUltimaInGenere     : U → Prop
  estVirtusIntellectSpecies    : U → SpeciesVirtutisIntellect → Prop
  estVirtusAdiuncta            : U → VirtusAdiunctaPrudentiae → Prop
  ordinaturAdActumPrudentiae   : U → ActusPrudentiae → Prop
  estRectaRatioFactibilium     : U → Prop
  estRectaRatioAgibilium       : U → Prop
  perficitOpusExternum         : U → Prop
  perficitAgentemIpsum         : U → Prop
  requiritRectitudinemAppetitus : U → Prop
  estBeneVivere                : U → Prop
  estElectioRecta              : U → Prop
  habetIntentioFinisRecta      : U → Prop
  habetRectaRatioMediorum      : U → Prop
  exceditProportionemAgentis   : U → U → Prop
  estBonumAlteriusVelCommune   : U → Prop
  estBonumDivinum              : U → Prop
  estIustitia                  : U → Prop
  estCaritas                   : U → Prop
  estFortitudo                 : U → Prop
  estTemperantia               : U → Prop
  estIus                       : U → Prop
  mediumVirtutis               : U → MediumVirtutis
  genusActus                   : U → GenusActus
  modusParticipandi            : U → ModusParticipandiRationem
  estVirtusMoralis             : U → Prop
  estVirtusIntellectualis      : U → Prop
  estVirtusTheologica          : U → Prop
  estVirtusHumana              : U → Prop
  genusVirtutis                : U → GenusVirtutisHumanae
  estPrincipiumActusHumani     : U → Prop
  habetVirtutem                : U → U → Prop
  imperaturARatione            : U → Prop
  secundumSe                   : U → Prop
  perParticipationemRationis   : U → Prop
  estHabitusDispositivus       : U → Prop
  exInclinationeMoris          : U → Prop
  errorSocraticus              : U → Prop
  habetAppetitumRectificatum   : U → Prop
  corruptioAestimationisFinis  : U → Prop
  disputatioArcus              : String → List DisputatioArcus
  obiectionesNum               : String → Nat
  responsionesNum              : String → Nat

/--
@provenance st_id="I-II.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "PotentiaPassiva", "Ratio", "SecundumSe", "PerSe"]
@english_summary "Many habits can reside in a single power when they are ordered to distinct formal rationes of objects within the power's scope; this multiplicity thesis holds independently of 13th-century physical cosmology."
-/
def thesis_I_II_q54_a1 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∃ h₁ h₂ p : U, ∃ r₁ r₂ : Ratio,
      h₁ ≠ h₂ ∧ r₁ ≠ r₂ ∧
      S.estHabitus h₁ ∧ S.estHabitus h₂ ∧ S.estPotentia p ∧
      S.estPotentiaPassiva p ∧
      S.inestIn h₁ p ∧ S.inestIn h₂ p ∧
      S.habetRatioFormalis h₁ r₁ ∧ S.habetRatioFormalis h₂ r₂ ∧
      ¬ S.eiusdemSpeciei h₁ h₂) ∧
  (∀ h₁ h₂ p : U, ∀ r₁ r₂ : Ratio,
      S.estHabitus h₁ → S.estHabitus h₂ → S.estPotentia p →
      S.genusHabitus h₁ = GenusHabitus.operativus →
      S.genusHabitus h₂ = GenusHabitus.operativus →
      S.inestIn h₁ p → S.inestIn h₂ p →
      S.habetRatioFormalis h₁ r₁ → S.habetRatioFormalis h₂ r₂ →
      r₁ ≠ r₂ → ¬ S.eiusdemSpeciei h₁ h₂) ∧
  (∀ c : PhysicalCosmology,
      (c.corpusCaelesteIncorruptibile ∨ ¬ c.corpusCaelesteIncorruptibile) →
      (c.elementaQuattuorLocusNat ∨ ¬ c.elementaQuattuorLocusNat) →
      ∃ h₁ h₂ p : U,
        h₁ ≠ h₂ ∧ S.estHabitus h₁ ∧ S.estHabitus h₂ ∧
        S.estPotentia p ∧ S.inestIn h₁ p ∧ S.inestIn h₂ p)

/--
@provenance st_id="I-II.q54.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Ratio", "Natura", "Conveniens", "PerSe"]
@english_summary "Habits are specifically distinguished by their active principles, their conformity to nature, and—for operative habits—by the formal ratio of their objects, not merely by material objects."
-/
def thesis_I_II_q54_a2 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ h₁ h₂ : U, ∀ r₁ r₂ : Ratio,
      S.estHabitus h₁ → S.estHabitus h₂ →
      S.genusHabitus h₁ = GenusHabitus.operativus →
      S.genusHabitus h₂ = GenusHabitus.operativus →
      S.habetRatioFormalis h₁ r₁ → S.habetRatioFormalis h₂ r₂ →
      (r₁ ≠ r₂ ∨
        (∃ a₁ a₂ : U, S.estPrincipiumActivum a₁ ∧ S.estPrincipiumActivum a₂ ∧
          S.principiumActivumHabitus h₁ a₁ ∧ S.principiumActivumHabitus h₂ a₂ ∧ a₁ ≠ a₂) ∨
        S.qualitasHabitus h₁ ≠ S.qualitasHabitus h₂) →
      ¬ S.eiusdemSpeciei h₁ h₂) ∧
  (∃ h₁ h₂ m : U, ∃ r₁ r₂ : Ratio,
      S.estHabitus h₁ ∧ S.estHabitus h₂ ∧ S.estObiectum m ∧
      S.habetObiectumMateriale h₁ m ∧ S.habetObiectumMateriale h₂ m ∧
      S.habetRatioFormalis h₁ r₁ ∧ S.habetRatioFormalis h₂ r₂ ∧
      r₁ ≠ r₂ ∧ ¬ S.eiusdemSpeciei h₁ h₂)

/--
@provenance st_id="I-II.q54.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Natura", "Conveniens", "Virtus", "Ratio"]
@english_summary "Habits are specifically divided into good and bad according to whether they dispose to acts fitting (conveniens) or repugnant to the agent's nature."
-/
def thesis_I_II_q54_a3 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ h : U, S.estHabitus h →
      (S.qualitasHabitus h = QualitasMoralisHabitus.bonusConveniensNaturae ↔
        S.conveniensNaturae h ∧ ¬ S.repugnansNaturae h) ∧
      (S.qualitasHabitus h = QualitasMoralisHabitus.malusInconveniensNaturae ↔
        S.repugnansNaturae h ∧ ¬ S.conveniensNaturae h)) ∧
  (∀ h₁ h₂ : U,
      S.estHabitus h₁ → S.estHabitus h₂ →
      S.qualitasHabitus h₁ = QualitasMoralisHabitus.bonusConveniensNaturae →
      S.qualitasHabitus h₂ = QualitasMoralisHabitus.malusInconveniensNaturae →
      ¬ S.eiusdemSpeciei h₁ h₂ ∧ S.conveniensNaturae h₁ ∧ S.repugnansNaturae h₂) ∧
  (∃ hGood hBad : U,
      S.estHabitus hGood ∧ S.estHabitus hBad ∧
      S.qualitasHabitus hGood = QualitasMoralisHabitus.bonusConveniensNaturae ∧
      S.qualitasHabitus hBad = QualitasMoralisHabitus.malusInconveniensNaturae ∧
      ¬ S.eiusdemSpeciei hGood hBad)

/--
@provenance st_id="I-II.q54.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Simpliciter", "SecundumQuid", "Ratio", "SecundumSe"]
@english_summary "An operative habit is not composed of many habits simpliciter, being a simple quality in the soul, though secundum quid it may extend to many objects ordered under one formal ratio."
-/
def thesis_I_II_q54_a4 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ h : U, S.estHabitus h → S.genusHabitus h = GenusHabitus.operativus →
      S.qualitasSimplex h ∧ ¬ S.compositusExHabitibus.simpliciter h) ∧
  (∃ h : U, ∃ r : Ratio,
      S.estHabitus h ∧ S.genusHabitus h = GenusHabitus.operativus ∧
      S.extenditurAdPluraObiecta h ∧ S.subUnaRatioFormali h r ∧
      ¬ S.compositusExHabitibus.simpliciter h ∧
      S.compositusExHabitibus.secundumQuid ratioSecundumQuidObiecti h)

/--
@provenance st_id="I-II.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "PotentiaPassiva", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Human virtue is a habit because rational powers are open to opposites rather than determined to one act by nature, and thus require a habit as the perfection disposing them to their proper operation."
-/
def thesis_I_II_q55_a1 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ v : U, S.estVirtus v → S.estVirtusHumana v →
      S.estHabitus v ∧
      ∃ p : U, S.estPotentia p ∧ S.inestIn v p ∧
        S.apertaAdPlura p ∧ ¬ S.determinataAdUnum p ∧
        S.perfectioPotentiae v p) ∧
  (∀ p : U, S.estPotentia p → S.determinataAdUnum p →
      ¬ ∃ v : U, S.estVirtus v ∧ S.estVirtusHumana v ∧ S.inestIn v p ∧ S.apertaAdPlura p)

/--
@provenance st_id="I-II.q55.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Esse", "Ens", "SecundumQuid", "Simpliciter"]
@english_summary "Human virtue is properly an operative habit ordered to act (operatio), whereas an entitative habit ordered merely to esse is called virtue only secundum quid."
-/
def thesis_I_II_q55_a2 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ v : U, S.estVirtus v → S.estVirtusHumana v →
      S.genusHabitus v = GenusHabitus.operativus ∧
      (∃ a : U, S.estActus a ∧ S.ordinaturAdActum v a ∧ S.genusActus a = GenusActus.actusHumanus) ∧
      ¬ (∀ e : U, S.ordinaturAdEsse v e → S.genusHabitus v = GenusHabitus.entitativus)) ∧
  (∀ h : U, S.estHabitus h → S.genusHabitus h = GenusHabitus.entitativus →
      ¬ S.estVirtusPred.simpliciter h ∧
      (∃ e : U, S.ordinaturAdEsse h e ∧ (S.esseSubiecti h).actus = e) ∧
      (S.conveniensNaturae h → S.estVirtusPred.secundumQuid ratioSecundumQuidEntitatis h))

/--
@provenance st_id="I-II.q55.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Natura", "Conveniens", "PerSe", "Ratio"]
@english_summary "Human virtue is essentially a good habit ordered exclusively to good operation, because virtue denotes the perfection of a power and perfection has the ratio of the good; a habit ordered to evil is a vice."
-/
def thesis_I_II_q55_a3 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ v : U, S.estVirtus v → S.estVirtusHumana v →
      S.estHabitus v ∧
      S.qualitasHabitus v = QualitasMoralisHabitus.bonusConveniensNaturae ∧
      S.habetRationemBoni v ∧
      S.estOrdinataAdBonum v ∧
      ¬ S.estOrdinataAdMalum v ∧
      ¬ S.estVitium v) ∧
  (∀ h : U, S.estHabitus h → S.estOrdinataAdMalum h →
      S.estVitium h ∧ ¬ S.estVirtus h)

/--
@provenance st_id="I-II.q55.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "Augustine's definition of virtue captures all four causes: formal (bona qualitas), material/subject (mentis), final (qua recte vivitur, qua nullus male utitur), and efficient (quam Deus in nobis sine nobis operatur, proper to infused virtue while omitted in acquired virtue)."
-/
def thesis_I_II_q55_a4 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ v : U, S.estVirtus v → S.origoVirtutis v = OrigoVirtutis.infusaADeo →
      S.definitioVirtutisPred.simpliciter v ∧
      S.estBonaQualitas v ∧ S.estInMente v ∧
      S.quaRecteVivitur v ∧ S.quaNullusMaleUtitur v ∧
      S.aDeoSineNobisOperata v) ∧
  (∀ v : U, S.estVirtus v → S.origoVirtutis v = OrigoVirtutis.acquisitaPerActus →
      S.estBonaQualitas v ∧ S.estInMente v ∧
      S.quaRecteVivitur v ∧ S.quaNullusMaleUtitur v ∧
      S.acquisitaPerActusHumanos v ∧ ¬ S.aDeoSineNobisOperata v ∧
      S.definitioVirtutisPred.secundumQuid ratioSecundumQuidVirtutisAcquisitae v)

/--
@provenance st_id="I-II.q56.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "PotentiaPassiva", "Simpliciter", "SecundumQuid", "PerSe"]
@english_summary "A power of the soul is the proper subject of human virtue—proved from perfection of a power, operative habit, and ordering to best operation—while the soul's essence is only its radical subject secundum quid via powers."
-/
def thesis_I_II_q56_a1 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ v : U, S.estVirtus v → S.estVirtusHumana v →
      (∃ p : U, S.estPotentia p ∧ S.estSubiectum p ∧
        S.genusPotentiae p ≠ GenusPotentiae.essentiaAnimae ∧
        S.inestIn v p ∧ S.perfectioPotentiae v p ∧
        S.causalitasSubiecti v p CausalitasModus.perSe) ∧
      (∀ e : U, S.genusPotentiae e = GenusPotentiae.essentiaAnimae →
        ¬ S.causalitasSubiecti v e CausalitasModus.perSe ∧
        ((S.essentiaAnimae e).forma = e →
          S.estVirtusPred.secundumQuid ratioSecundumQuidRadicalis v)))

/--
@provenance st_id="I-II.q56.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PotentiaPassiva", "Ratio", "SecundumSe"]
@english_summary "One virtue cannot reside in several powers equally (ex aequo), because distinct powers correspond to distinct formal rationes; it can belong to several powers only by order (secundum ordinem), principally in one and derivatively in another."
-/
def thesis_I_II_q56_a2 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ v p₁ p₂ : U,
      S.estVirtus v → S.estPotentia p₁ → S.estPotentia p₂ → p₁ ≠ p₂ →
      ¬ (S.subiectumInhaerentiae v p₁ ModusInhaerentiaeVirtutis.exAequo ∧
         S.subiectumInhaerentiae v p₂ ModusInhaerentiaeVirtutis.exAequo)) ∧
  (∃ v p₁ p₂ : U,
      S.estVirtus v ∧ S.estPotentia p₁ ∧ S.estPotentia p₂ ∧ p₁ ≠ p₂ ∧
      S.subiectumInhaerentiae v p₁ ModusInhaerentiaeVirtutis.secundumOrdinemPrincipalis ∧
      S.subiectumInhaerentiae v p₂ ModusInhaerentiaeVirtutis.secundumOrdinemParticipata)

/--
@provenance st_id="I-II.q56.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "The intellect can be the subject of virtue: habits of the speculative intellect are virtues secundum quid (conferring faculty without guaranteeing right use), whereas prudence in the practical intellect is a virtue simpliciter because it requires a rectified appetite."
-/
def thesis_I_II_q56_a3 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∃ p v : U, S.estPotentia p ∧ S.genusPotentiae p = GenusPotentiae.intellectusSpeculativus ∧
      S.estVirtus v ∧ S.inestIn v p ∧
      S.confertFacultatemBoniOperis v ∧ ¬ S.confertRectumUsum v ∧
      S.estVirtusPred.secundumQuid ratioSecundumQuidFacultatis v ∧
      ¬ S.estVirtusPred.simpliciter v) ∧
  (∃ p v : U, S.estPotentia p ∧ S.genusPotentiae p = GenusPotentiae.intellectusPracticus ∧
      S.estVirtus v ∧ S.inestIn v p ∧
      S.estVirtusIntellectSpecies v SpeciesVirtutisIntellect.prudentia ∧
      S.confertFacultatemBoniOperis v ∧ S.confertRectumUsum v ∧
      S.estVirtusPred.simpliciter v)

/--
@provenance st_id="I-II.q56.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Imperium", "Ratio", "SecundumSe", "Conveniens"]
@english_summary "The irascible and concupiscible powers are subjects of human virtue (fortitude and temperance) not considered in themselves as merely animal, but insofar as they participate in reason by obeying its imperium."
-/
def thesis_I_II_q56_a4 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ p : U, S.estPotentia p →
      (S.genusPotentiae p = GenusPotentiae.irascibilis ∨
       S.genusPotentiae p = GenusPotentiae.concupiscibilis) →
      (S.secundumSe p ∧ ¬ S.perParticipationemRationis p →
        ¬ ∃ v : U, S.estVirtus v ∧ S.estVirtusHumana v ∧ S.inestIn v p) ∧
      (S.perParticipationemRationis p ∧ S.imperaturARatione p →
        ∃ v : U, S.estVirtus v ∧ S.estVirtusHumana v ∧ S.inestIn v p ∧
          S.mediumVirtutis v = MediumVirtutis.mediumRationis)) ∧
  (∃ pI vF pC vT : U,
      S.genusPotentiae pI = GenusPotentiae.irascibilis ∧ S.estFortitudo vF ∧ S.inestIn vF pI ∧
      S.genusPotentiae pC = GenusPotentiae.concupiscibilis ∧ S.estTemperantia vT ∧ S.inestIn vT pC)

/--
@provenance st_id="I-II.q56.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Ratio", "Simpliciter", "SecundumQuid", "Imperium"]
@english_summary "Sensitive apprehensive powers are not the subject of human virtue simpliciter, though interior sensitive powers (imagination, cogitative, memory) can hold derivative habitual dispositions secundum quid through reason's command. Non-bijective disputatio: 3 OBJ, 2 RES (RES_1->OBJ_1 refutedPremise, RES_2->OBJ_3 distinguishedSecundumQuid, DirectResp->OBJ_2)."
-/
def thesis_I_II_q56_a5 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ p v : U, S.estPotentia p →
      (S.genusPotentiae p = GenusPotentiae.apprehensivaSensitivaInterior ∨
       S.genusPotentiae p = GenusPotentiae.apprehensivaSensitivaExterior) →
      S.inestIn v p → ¬ S.estVirtusPred.simpliciter v) ∧
  (∃ p h : U, S.estPotentia p ∧
      S.genusPotentiae p = GenusPotentiae.apprehensivaSensitivaInterior ∧
      S.estHabitus h ∧ S.estHabitusDispositivus h ∧
      S.imperaturARatione p ∧ S.inestIn h p ∧
      S.estVirtusPred.secundumQuid ratioSecundumQuidDispositiva h) ∧
  (S.obiectionesNum "I-II.q56.a5" = 3 ∧
   S.responsionesNum "I-II.q56.a5" = 2 ∧
   S.disputatioArcus "I-II.q56.a5" = [
     ⟨OrigoResponsionis.adObiectionem 1, 1, ModusResponsionis.refutedPremise⟩,
     ⟨OrigoResponsionis.exRespondeo,     2, ModusResponsionis.directResp⟩,
     ⟨OrigoResponsionis.adObiectionem 2, 3, ModusResponsionis.distinguishedSecundumQuid⟩
   ])

/--
@provenance st_id="I-II.q56.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Iustitia", "Ius", "Intentio", "Conveniens", "Ratio"]
@english_summary "The will can be the subject of virtue whenever it must be inclined to a good exceeding the natural proportion of the individual agent—namely the good of another or the common good (justice, observing medium rei) and the divine good (charity)."
-/
def thesis_I_II_q56_a6 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∃ w vJ bAlt : U,
      S.estPotentia w ∧ S.genusPotentiae w = GenusPotentiae.voluntas ∧
      S.estVirtus vJ ∧ S.estIustitia vJ ∧ S.inestIn vJ w ∧
      S.estBonumAlteriusVelCommune bAlt ∧ S.exceditProportionemAgentis bAlt w ∧
      S.ordinaturAd vJ bAlt ∧
      S.mediumVirtutis vJ = MediumVirtutis.mediumRei ∧
      S.estIus bAlt) ∧
  (∃ w vC bDiv : U,
      S.estPotentia w ∧ S.genusPotentiae w = GenusPotentiae.voluntas ∧
      S.estVirtus vC ∧ S.estCaritas vC ∧ S.inestIn vC w ∧
      S.estBonumDivinum bDiv ∧ S.exceditProportionemAgentis bDiv w ∧
      S.ordinaturAd vC bDiv)

/--
@provenance st_id="I-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "Habits of the speculative intellect are virtues secundum quid because they confer the aptitude for the good work of considering truth, but not virtues simpliciter because they do not ensure right use through a rectified appetite."
-/
def thesis_I_II_q57_a1 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  ∀ v : U, S.estHabitus v →
    (S.estVirtusIntellectSpecies v SpeciesVirtutisIntellect.intellectus ∨
     S.estVirtusIntellectSpecies v SpeciesVirtutisIntellect.scientia ∨
     S.estVirtusIntellectSpecies v SpeciesVirtutisIntellect.sapientia) →
    S.estVirtusPred.secundumQuid ratioSecundumQuidFacultatis v ∧
    ¬ S.estVirtusPred.simpliciter v ∧
    S.confertFacultatemBoniOperis v ∧ ¬ S.confertRectumUsum v

/--
@provenance st_id="I-II.q57.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PerSeNotum", "QuoadNos", "Ratio", "Habitus"]
@english_summary "There are precisely three speculative intellectual virtues—intellectus (truth per se notum), scientia (truth known per aliud, ultimate in a given genus), and sapientia (truth known per aliud, ultimate cause of all). Non-bijective disputatio: 3 OBJ, 3 RES (RES_1->OBJ_1,OBJ_2,OBJ_3 refutedPremise; RES_2->OBJ_2 distinguishedSecundumQuid; RES_3->OBJ_3 refutedPremise)."
-/
def thesis_I_II_q57_a2 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ v : U, S.estHabitus v → S.estVirtusIntellectualis v →
      ¬ S.estRectaRatioFactibilium v → ¬ S.estRectaRatioAgibilium v →
      (S.estVirtusIntellectSpecies v SpeciesVirtutisIntellect.intellectus ↔
        (S.estPerSeNotum v).quoadSe ∧ (S.estPerSeNotum v).quoadNos) ∧
      (S.estVirtusIntellectSpecies v SpeciesVirtutisIntellect.scientia ↔
        S.estCognitaPerAliud v ∧ S.estVeritasUltimaInGenere v ∧ ¬ S.estVeritasUltimaOmnium v) ∧
      (S.estVirtusIntellectSpecies v SpeciesVirtutisIntellect.sapientia ↔
        S.estCognitaPerAliud v ∧ S.estVeritasUltimaOmnium v)) ∧
  (∃ vI vSc vSa : U,
      vI ≠ vSc ∧ vSc ≠ vSa ∧ vI ≠ vSa ∧
      S.estVirtusIntellectSpecies vI SpeciesVirtutisIntellect.intellectus ∧
      S.estVirtusIntellectSpecies vSc SpeciesVirtutisIntellect.scientia ∧
      S.estVirtusIntellectSpecies vSa SpeciesVirtutisIntellect.sapientia) ∧
  (S.obiectionesNum "I-II.q57.a2" = 3 ∧
   S.responsionesNum "I-II.q57.a2" = 3 ∧
   S.disputatioArcus "I-II.q57.a2" = [
     ⟨OrigoResponsionis.adObiectionem 1, 1, ModusResponsionis.refutedPremise⟩,
     ⟨OrigoResponsionis.adObiectionem 1, 2, ModusResponsionis.refutedPremise⟩,
     ⟨OrigoResponsionis.adObiectionem 1, 3, ModusResponsionis.refutedPremise⟩,
     ⟨OrigoResponsionis.adObiectionem 2, 2, ModusResponsionis.distinguishedSecundumQuid⟩,
     ⟨OrigoResponsionis.adObiectionem 3, 3, ModusResponsionis.refutedPremise⟩
   ])

/--
@provenance st_id="I-II.q57.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Art (ars) is right reason concerning things to be made (recta ratio factibilium); like speculative habits, it is a virtue secundum quid conferring capacity for good workmanship, not simpliciter because it does not guarantee right will in its use."
-/
def thesis_I_II_q57_a3 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  ∀ v : U, S.estHabitus v →
    S.estVirtusIntellectSpecies v SpeciesVirtutisIntellect.ars →
    S.estRectaRatioFactibilium v ∧
    S.perficitOpusExternum v ∧
    S.confertFacultatemBoniOperis v ∧
    ¬ S.confertRectumUsum v ∧
    ¬ S.requiritRectitudinemAppetitus v ∧
    S.estVirtusPred.secundumQuid ratioSecundumQuidFacultatis v ∧
    ¬ S.estVirtusPred.simpliciter v

/--
@provenance st_id="I-II.q57.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Simpliciter", "SecundumQuid", "Intentio"]
@english_summary "Prudence is a virtue specifically distinct from art: art is right reason about external making (factibilia) without requiring rectitude of appetite, whereas prudence is right reason about immanent action (agibilia), perfecting the agent himself and requiring rectitude of appetite."
-/
def thesis_I_II_q57_a4 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  ∀ vP vA : U,
    S.estVirtusIntellectSpecies vP SpeciesVirtutisIntellect.prudentia →
    S.estVirtusIntellectSpecies vA SpeciesVirtutisIntellect.ars →
    S.estRectaRatioAgibilium vP ∧ S.perficitAgentemIpsum vP ∧
    S.requiritRectitudinemAppetitus vP ∧ S.estVirtusPred.simpliciter vP ∧
    S.estRectaRatioFactibilium vA ∧ S.perficitOpusExternum vA ∧
    ¬ S.requiritRectitudinemAppetitus vA ∧ ¬ S.estVirtusPred.simpliciter vA ∧
    ¬ S.eiusdemSpeciei vP vA

/--
@provenance st_id="I-II.q57.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Electio", "Intentio", "Ratio", "Conveniens"]
@english_summary "Prudence is necessary ex suppositione for living well (bene vivere), because good human life requires right choice (electio), which demands both right intention of the end (via moral virtue) and right reason concerning means to the end (via prudence)."
-/
def thesis_I_II_q57_a5 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ a : U, S.estAgens a →
      S.modalitas.necessariumExSuppositione (
        S.estBeneVivere a →
        S.estElectioRecta a ∧
        S.habetIntentioFinisRecta a ∧
        S.habetRectaRatioMediorum a ∧
        (∃ vP : U, S.estVirtusIntellectSpecies vP SpeciesVirtutisIntellect.prudentia ∧
          S.habetVirtutem a vP))) ∧
  (∃ a : U, S.estAgens a ∧ ¬ S.modalitas.necessariumAbsolute (S.estBeneVivere a))

/--
@provenance st_id="I-II.q57.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Consilium", "Imperium", "Ratio"]
@english_summary "Eubulia (good counsel), synesis (good judgment by common rules), and gnome (higher judgment beyond common rules) are three distinct virtues annexed to prudence, subordinate to prudence's principal act of command (imperium)."
-/
def thesis_I_II_q57_a6 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  ∃ vP vEu vSy vGn : U,
    vEu ≠ vSy ∧ vSy ≠ vGn ∧ vEu ≠ vGn ∧
    vP ≠ vEu ∧ vP ≠ vSy ∧ vP ≠ vGn ∧
    S.estVirtusIntellectSpecies vP SpeciesVirtutisIntellect.prudentia ∧
    S.ordinaturAdActumPrudentiae vP ActusPrudentiae.imperium ∧
    S.estVirtusAdiuncta vEu VirtusAdiunctaPrudentiae.eubulia ∧
    S.ordinaturAdActumPrudentiae vEu ActusPrudentiae.consilium ∧
    S.estVirtusAdiuncta vSy VirtusAdiunctaPrudentiae.synesis ∧
    S.ordinaturAdActumPrudentiae vSy ActusPrudentiae.iudiciumSecundumRegulasCommunes ∧
    S.estVirtusAdiuncta vGn VirtusAdiunctaPrudentiae.gnome ∧
    S.ordinaturAdActumPrudentiae vGn ActusPrudentiae.iudiciumPraeterRegulasCommunes

/--
@provenance st_id="I-II.q58.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Natura", "Ratio"]
@english_summary "Not every virtue is moral virtue: moral virtue takes its name from mos signifying inclination to act, which properly belongs to the appetitive power rather than to the intellective power."
-/
def thesis_I_II_q58_a1 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ v : U, S.estVirtusMoralis v →
      S.exInclinationeMoris v ∧
      ∃ p : U, S.estPotentia p ∧ S.inestIn v p ∧
        (S.genusPotentiae p = GenusPotentiae.voluntas ∨
         S.genusPotentiae p = GenusPotentiae.irascibilis ∨
         S.genusPotentiae p = GenusPotentiae.concupiscibilis)) ∧
  (∃ v : U, S.estVirtus v ∧ S.estVirtusHumana v ∧ ¬ S.estVirtusMoralis v)

/--
@provenance st_id="I-II.q58.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Simpliciter", "SecundumSe"]
@english_summary "Moral virtue differs specifically from intellectual virtue because powers participate in reason either essentially (intellect) or by participation (appetite obeying reason), refuting the Socratic collapse of virtue into knowledge. Non-bijective disputatio: 4 OBJ, 3 RES (RES_1->OBJ_1, RES_2->OBJ_2, RES_3->OBJ_4 refutedPremise; DirectResp->OBJ_3)."
-/
def thesis_I_II_q58_a2 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ vM vI pM pI : U,
      S.estVirtusMoralis vM → S.estVirtusIntellectualis vI →
      S.inestIn vM pM → S.inestIn vI pI →
      S.estPrincipiumActusHumani pI ∧
      S.modusParticipandi pI = ModusParticipandiRationem.essentialiter ∧
      S.modusParticipandi pM = ModusParticipandiRationem.perParticipationem ∧
      ¬ S.eiusdemSpeciei vM vI ∧
      ¬ S.distinctioHabituum.idemRe vM vI ∧
      ¬ S.errorSocraticus vM) ∧
  (S.obiectionesNum "I-II.q58.a2" = 4 ∧
   S.responsionesNum "I-II.q58.a2" = 3 ∧
   S.disputatioArcus "I-II.q58.a2" = [
     ⟨OrigoResponsionis.adObiectionem 1, 1, ModusResponsionis.refutedPremise⟩,
     ⟨OrigoResponsionis.adObiectionem 2, 2, ModusResponsionis.refutedPremise⟩,
     ⟨OrigoResponsionis.exRespondeo,     3, ModusResponsionis.directResp⟩,
     ⟨OrigoResponsionis.adObiectionem 3, 4, ModusResponsionis.refutedPremise⟩
   ])

/--
@provenance st_id="I-II.q58.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Natura", "Simpliciter"]
@english_summary "Human virtue is adequately and exhaustively divided into intellectual and moral virtue because the two intrinsic principles of human action in the rational soul are intellect (or reason) and appetite, leaving theological virtues beyond the human-natural division."
-/
def thesis_I_II_q58_a3 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ v : U, S.estVirtus v → S.estVirtusHumana v →
      ((S.genusVirtutis v = GenusVirtutisHumanae.virtusIntellectualis ∧
        S.estVirtusIntellectualis v ∧ ¬ S.estVirtusMoralis v) ∨
       (S.genusVirtutis v = GenusVirtutisHumanae.virtusMoralis ∧
        S.estVirtusMoralis v ∧ ¬ S.estVirtusIntellectualis v))) ∧
  (∀ v : U, S.estVirtusTheologica v →
      S.genusVirtutis v = GenusVirtutisHumanae.virtusTheologicaSupraHumanam ∧
      ¬ S.estVirtusHumana v)

/--
@provenance st_id="I-II.q58.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Electio", "Intentio", "Consilium", "Imperium", "Ratio"]
@english_summary "Moral virtue can exist without wisdom, science, or art, but cannot exist without understanding (intellectus) and prudence, since right choice (electio) requires both right intention of the end and right practical reason concerning the means. Non-bijective disputatio: 3 OBJ, 3 RES (RES_1->OBJ_1 refutedPremise; RES_2->OBJ_1,OBJ_2,OBJ_3 refutedPremise; RES_3->OBJ_3 refutedPremise)."
-/
def thesis_I_II_q58_a4 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ a vM : U, S.estAgens a → S.estVirtusMoralis vM → S.habetVirtutem a vM →
      S.estElectioRecta a ∧ S.habetIntentioFinisRecta a ∧ S.habetRectaRatioMediorum a ∧
      (∃ vIn vPr : U,
        S.estVirtusIntellectSpecies vIn SpeciesVirtutisIntellect.intellectus ∧
        S.estVirtusIntellectSpecies vPr SpeciesVirtutisIntellect.prudentia ∧
        S.habetVirtutem a vIn ∧ S.habetVirtutem a vPr)) ∧
  (∃ a vM vSa vSc vAr : U,
      S.estAgens a ∧ S.estVirtusMoralis vM ∧ S.habetVirtutem a vM ∧
      S.estVirtusIntellectSpecies vSa SpeciesVirtutisIntellect.sapientia ∧
      S.estVirtusIntellectSpecies vSc SpeciesVirtutisIntellect.scientia ∧
      S.estVirtusIntellectSpecies vAr SpeciesVirtutisIntellect.ars ∧
      ¬ S.habetVirtutem a vSa ∧ ¬ S.habetVirtutem a vSc ∧ ¬ S.habetVirtutem a vAr) ∧
  (S.obiectionesNum "I-II.q58.a4" = 3 ∧
   S.responsionesNum "I-II.q58.a4" = 3 ∧
   S.disputatioArcus "I-II.q58.a4" = [
     ⟨OrigoResponsionis.adObiectionem 1, 1, ModusResponsionis.refutedPremise⟩,
     ⟨OrigoResponsionis.adObiectionem 2, 1, ModusResponsionis.refutedPremise⟩,
     ⟨OrigoResponsionis.adObiectionem 2, 2, ModusResponsionis.refutedPremise⟩,
     ⟨OrigoResponsionis.adObiectionem 2, 3, ModusResponsionis.refutedPremise⟩,
     ⟨OrigoResponsionis.adObiectionem 3, 3, ModusResponsionis.refutedPremise⟩
   ])

/--
@provenance st_id="I-II.q58.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Intentio", "Electio", "Ratio"]
@english_summary "Conversely, intellectual virtues other than prudence (wisdom, science, understanding, art) can exist without moral virtue, whereas prudence cannot exist without moral virtue because right estimate of the ends of human action requires rectitude of appetite."
-/
def thesis_I_II_q58_a5 {U : Type} (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ a vP : U, S.estAgens a →
      S.estVirtusIntellectSpecies vP SpeciesVirtutisIntellect.prudentia →
      S.habetVirtutem a vP →
      S.habetAppetitumRectificatum a ∧
      ¬ S.corruptioAestimationisFinis a ∧
      ∃ vM : U, S.estVirtusMoralis vM ∧ S.habetVirtutem a vM) ∧
  (∃ a vI : U,
      S.estAgens a ∧
      (S.estVirtusIntellectSpecies vI SpeciesVirtutisIntellect.sapientia ∨
       S.estVirtusIntellectSpecies vI SpeciesVirtutisIntellect.scientia ∨
       S.estVirtusIntellectSpecies vI SpeciesVirtutisIntellect.intellectus ∨
       S.estVirtusIntellectSpecies vI SpeciesVirtutisIntellect.ars) ∧
      S.habetVirtutem a vI ∧
      ∀ vM : U, S.estVirtusMoralis vM → ¬ S.habetVirtutem a vM)

end FormalSumma.BlindB.I_II_Q54_Q58_DeHabitibusEtVirtutibus
