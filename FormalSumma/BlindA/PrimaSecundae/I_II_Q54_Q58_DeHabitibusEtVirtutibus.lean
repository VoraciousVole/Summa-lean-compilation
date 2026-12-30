import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "PotentiaAnimae", "Bonum", "Malum", "Prudentia", "Ars", "Sapientia", "Scientia", "Intellectus", "Eubulia", "Synesis", "Gnome", "VirtusMoralis", "VirtusIntellectualis", "Iustitia", "Fortitudo", "Temperantia", "Ratio", "Natura", "Simpliciter", "SecundumQuid", "Conveniens"]
@english_summary "BlindA pure specification-only formalization of ST I-II qq. 54-58 (25 articles): distinction of habits, essence and definition of virtue, subjects of virtue in powers of the soul, distinction of intellectual virtues (speculative, art, prudence and its annexed parts), and distinction and mutual dependence of moral and intellectual virtues."
-/
namespace FormalSumma.BlindA.I_II_Q54_Q58_DeHabitibusEtVirtutibus

open FormalSumma.Kernel

/-- Canonical register tag for this module (`S3_ACTION_LAW_VIRTUE`). -/
def regestumModuli : RegestumLogicum := RegestumLogicum.S3_ACTION_LAW_VIRTUE

/-- Classification of how a `respondeo` reply addresses an objection in a Disputatio. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Indexed node (`OBJ_k` or `RES_k`) inside a Scholastic Disputatio. -/
structure NodusDisputationis where
  index : Nat
  deriving DecidableEq, Repr

/-- Explicit many-to-many edge from a reply (`some res`) or `respondeo` body (`none`) to an objection (`obj`). -/
structure NexusDisputationis where
  res   : Option NodusDisputationis
  obj   : NodusDisputationis
  modus : ModusResponsionis
  deriving DecidableEq, Repr

/-- Explicit Disputatio topology capturing non-bijective reply-to-objection structures. -/
structure StructuraDisputationis where
  numObj   : Nat
  numSc    : Nat
  numRes   : Nat
  nexus    : List NexusDisputationis
  directos : List NodusDisputationis
  deriving DecidableEq, Repr

/-- Non-bijective Disputatio map for `I-II.q56.a5`: 3 OBJ, 1 SC, 2 RES; `OBJ_2` answered directly in `respondeo`. -/
def disputatio_I_II_q56_a5 : StructuraDisputationis :=
  { numObj   := 3
    numSc    := 1
    numRes   := 2
    nexus    :=
      [ { res := some { index := 1 }, obj := { index := 1 }, modus := ModusResponsionis.refutedPremise }
      , { res := none,                obj := { index := 2 }, modus := ModusResponsionis.directRespondeo }
      , { res := some { index := 2 }, obj := { index := 3 }, modus := ModusResponsionis.distinguishedSecundumQuid }
      ]
    directos := [ { index := 2 } ] }

/-- Non-bijective Disputatio map for `I-II.q57.a2`: 3 OBJ, 1 SC, 3 RES; `RES_1` jointly answers `OBJ_1`, `OBJ_2`, `OBJ_3`. -/
def disputatio_I_II_q57_a2 : StructuraDisputationis :=
  { numObj   := 3
    numSc    := 1
    numRes   := 3
    nexus    :=
      [ { res := some { index := 1 }, obj := { index := 1 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 1 }, obj := { index := 2 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 1 }, obj := { index := 3 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 2 }, obj := { index := 2 }, modus := ModusResponsionis.distinguishedSecundumQuid }
      , { res := some { index := 3 }, obj := { index := 3 }, modus := ModusResponsionis.refutedPremise }
      ]
    directos := [] }

/-- Non-bijective Disputatio map for `I-II.q58.a2`: 4 OBJ, 1 SC, 3 RES; `OBJ_3` answered directly in `respondeo`. -/
def disputatio_I_II_q58_a2 : StructuraDisputationis :=
  { numObj   := 4
    numSc    := 1
    numRes   := 3
    nexus    :=
      [ { res := some { index := 1 }, obj := { index := 1 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 2 }, obj := { index := 2 }, modus := ModusResponsionis.refutedPremise }
      , { res := none,                obj := { index := 3 }, modus := ModusResponsionis.directRespondeo }
      , { res := some { index := 3 }, obj := { index := 4 }, modus := ModusResponsionis.refutedPremise }
      ]
    directos := [ { index := 3 } ] }

/-- Non-bijective Disputatio map for `I-II.q58.a4`: 3 OBJ, 1 SC, 3 RES; `RES_2` jointly answers `OBJ_1`, `OBJ_2`, `OBJ_3`. -/
def disputatio_I_II_q58_a4 : StructuraDisputationis :=
  { numObj   := 3
    numSc    := 1
    numRes   := 3
    nexus    :=
      [ { res := some { index := 1 }, obj := { index := 1 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 2 }, obj := { index := 1 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 2 }, obj := { index := 2 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 2 }, obj := { index := 3 }, modus := ModusResponsionis.refutedPremise }
      , { res := some { index := 3 }, obj := { index := 3 }, modus := ModusResponsionis.refutedPremise }
      ]
    directos := [] }

/-- Operative versus entitative mode of habit (`ST I-II, q. 55, a. 2`). -/
inductive ModusHabitus where
  | entitativus
  | operativus
  deriving DecidableEq, Repr

/-- Moral qualification of habits into good and bad (`ST I-II, q. 54, a. 3`). -/
inductive QualitasMoralisHabitus where
  | bonus
  | malus
  deriving DecidableEq, Repr

/-- Threefold basis for distinguishing habits (`ST I-II, q. 54, a. 2`). -/
inductive RatioSpecieiHabitus where
  | principiumActivum
  | naturaConveniensVelNon
  | ratioFormalisObiecti
  deriving DecidableEq, Repr

/-- Four-cause clauses of the Augustinian definition of virtue (`ST I-II, q. 55, a. 4`). -/
inductive CausaVirtutis where
  | formalisBonaQualitas
  | materialisMens
  | finalisRecteVivere
  | efficiensDeusSineNobis
  deriving DecidableEq, Repr

/-- Powers of the soul treated as candidate subjects of virtue (`ST I-II, q. 56`). -/
inductive SpeciesPotentiaeAnimae where
  | intellectusSpeculativus
  | intellectusPracticus
  | voluntas
  | irascibilis
  | concupiscibilis
  | apprehensivaSensitivaInterior
  | potentiaVegetativa
  deriving DecidableEq, Repr

/-- Intellectual habits analyzed in `ST I-II, q. 57`. -/
inductive SpeciesHabitusIntellectualis where
  | intellectusPrincipiorum
  | scientia
  | sapientia
  | ars
  | prudentia
  deriving DecidableEq, Repr

/-- Threefold mode of knowing speculative truth (`ST I-II, q. 57, a. 2`). -/
inductive ModusCognoscendiVerum where
  | perSeNotum
  | perAliudUltimaInGenere
  | perAliudUltimaSimpliciter
  deriving DecidableEq, Repr

/-- Immanent moral doing (*agibile*) versus transitive making (*factibile*) (`ST I-II, q. 57, a. 3-4`). -/
inductive OrdoOperationis where
  | agibileImmanens
  | factibileTransiens
  deriving DecidableEq, Repr

/-- Subordinate annexed virtues (potential parts) of prudence (`ST I-II, q. 57, a. 6`). -/
inductive PartesPotentialesPrudentiae where
  | eubulia
  | synesis
  | gnome
  deriving DecidableEq, Repr

/-- Acts ordered under prudence: counsel, ordinary judgment, higher judgment, command (`ST I-II, q. 57, a. 6`). -/
inductive ActusPrudentiae where
  | consilium
  | iudiciumSecundumLegesCommunes
  | iudiciumSecundumAltioraPrincipia
  | imperium
  deriving DecidableEq, Repr

/-- Broad division of virtues (`ST I-II, q. 58, a. 1-3`). -/
inductive GenusVirtutis where
  | intellectualis
  | moralis
  | theologica
  deriving DecidableEq, Repr

/-- Cardinal moral virtues situated in appetitive powers (`ST I-II, q. 56, a. 4, 6`). -/
inductive GenusVirtutisMoralis where
  | iustitia
  | fortitudo
  | temperantia
  deriving DecidableEq, Repr

/-- Mode by which reason governs appetitive powers (`ST I-II, q. 58, a. 2`). -/
inductive OrdoImperiiRationis where
  | despoticus
  | politicusEtRegalis
  deriving DecidableEq, Repr

/-- Scholastic *secundum quid* qualification tags recurring across `ST I-II, qq. 54-58`. -/
inductive RespectusHabitus where
  | ordinatioAdPluraObiecta
  | denominatioPotentiaeVelActus
  | mediantePotentia
  | secundumOrdinemAdPrincipalem
  | ministerRationis
  | facultasBonaeOperationis
  deriving DecidableEq, Repr

/-- Domain signature structuring habits, powers, objects, virtues, and Disputatio topologies for `ST I-II, qq. 54-58`. -/
structure SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus (U : Type) where
  ontologia                    : OntologiaPrima U
  modalis                      : OrdoModalis
  distinctioVirtutum           : DistinctioReEtRatione U
  causaSpeciei                 : RatioSpecieiHabitus → CausalitasModus
  disputatio                   : ArticulusId → StructuraDisputationis
  statusViae                   : U → StatusViae
  estAgens                     : U → Prop
  estPotentia                  : U → Prop
  speciesPotentiae             : U → SpeciesPotentiaeAnimae
  estHabitus                   : U → Prop
  modusHabitus                 : U → ModusHabitus
  qualitasHabitus              : U → QualitasMoralisHabitus
  estVirtus                    : QualifiedPred U RespectusHabitus
  estVitium                    : U → Prop
  estVirtusInfusa              : U → Prop
  estVirtusHumanaNaturalis     : U → Prop
  genusVirtutis                : U → GenusVirtutis
  genusMoralis                 : U → Option GenusVirtutisMoralis
  speciesIntellectualis        : U → Option SpeciesHabitusIntellectualis
  parsPrudentiae               : U → Option PartesPotentialesPrudentiae
  inhaeretIn                   : U → U → Prop
  inEssentiaAnimae             : U → U → Prop
  estPrincipalisSubiectum      : U → U → Prop
  participatIn                 : U → U → Prop
  extenditurExAequo            : U → U → U → Prop
  extenditurAdObiectum         : U → U → Prop
  ratioFormalisObiecti         : U → Ratio
  ratioFormalisHabitus         : U → Ratio
  naturaAgentis                : U → Natura U
  conveniensNaturae            : U → U → Prop
  dispositioAdActum            : U → U → Prop
  estEssentiaSimplex           : U → Prop
  estCompositusExMultis        : QualifiedPred U RespectusHabitus
  potentiaIndeterminata        : U → Prop
  estPerfectioPotentiae        : U → U → Prop
  bonusUsus                    : U → Prop
  facultasBonaeOp              : U → Prop
  operatioEst                  : U → GenusActus
  ordoOperationis              : U → OrdoOperationis
  mediumVirtutis               : U → MediumVirtutis
  adAlteritatemVelBonumDivinum : U → Prop
  participatRationem           : U → Prop
  estMinisterRationis          : U → Prop
  ordoImperii                  : U → OrdoImperiiRationis
  habetRectitudinemAppetitus   : U → Prop
  habetVirtutemIntellectualem  : U → SpeciesHabitusIntellectualis → Prop
  habetPartemPrudentiae        : U → PartesPotentialesPrudentiae → Prop
  habetVirtutemMoralem         : U → Prop
  habetVirtutemMoralemSpec     : U → GenusVirtutisMoralis → Prop
  habetElectioRecta            : U → Prop
  beneVivere                   : U → Prop
  perficitActumPrudentiae      : PartesPotentialesPrudentiae → ActusPrudentiae → Prop
  modusSpeculativus            : SpeciesHabitusIntellectualis → Option ModusCognoscendiVerum
  satisfacitCausam             : U → CausaVirtutis → Prop
  estDefinitioVirtutisApta     : U → Prop
  ordinataAdVerum              : U → Prop
  ordinataAdFinemBonum         : U → Prop
  dispositioCorporealisPerElementa : Prop

/--
@provenance st_id="I-II.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Potentia", "Accidens", "AptitudoAdSubiectum", "ElementaQuattuor"]
@english_summary "Many distinct habits can exist in one power insofar as that power is indeterminate and extends to diverse objects; the Aristotelian elemental-temperament analogy is isolated behind PhysicalCosmology so the core claim remains physics-invariant."
-/
def thesis_I_II_q54_a1 {U : Type} [C : PhysicalCosmology]
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∃ p h₁ h₂, S.estPotentia p ∧ S.estHabitus h₁ ∧ S.estHabitus h₂ ∧ h₁ ≠ h₂ ∧
    S.inhaeretIn h₁ p ∧ S.inhaeretIn h₂ p ∧
    S.ontologia.gradus h₁ = GradusEntis.accidensInhaerens ∧
    S.ontologia.gradus h₂ = GradusEntis.accidensInhaerens ∧
    S.ontologia.aptitudoAdSubiectum h₁ ∧ S.ontologia.aptitudoAdSubiectum h₂) ∧
  (∀ p, (∃ h₁ h₂, S.estHabitus h₁ ∧ S.estHabitus h₂ ∧ h₁ ≠ h₂ ∧
      S.inhaeretIn h₁ p ∧ S.inhaeretIn h₂ p) → S.potentiaIndeterminata p) ∧
  (C.elementaQuattuorLocusNat → S.dispositioCorporealisPerElementa)

/--
@provenance st_id="I-II.q54.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Obiectum", "Ratio", "Natura", "PerSe", "Conveniens"]
@english_summary "Habits are specifically distinguished per se by their active principles, by suitability to the agent's nature, and chiefly by the formal ratio of their objects; distinct formal object ratios entail distinct habit species."
-/
def thesis_I_II_q54_a2 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (S.causaSpeciei RatioSpecieiHabitus.principiumActivum = CausalitasModus.perSe) ∧
  (S.causaSpeciei RatioSpecieiHabitus.naturaConveniensVelNon = CausalitasModus.perSe) ∧
  (S.causaSpeciei RatioSpecieiHabitus.ratioFormalisObiecti = CausalitasModus.perSe) ∧
  (∀ h₁ h₂ o₁ o₂, S.estHabitus h₁ → S.estHabitus h₂ →
    S.extenditurAdObiectum h₁ o₁ → S.extenditurAdObiectum h₂ o₂ →
    S.ratioFormalisHabitus h₁ = S.ratioFormalisObiecti o₁ →
    S.ratioFormalisHabitus h₂ = S.ratioFormalisObiecti o₂ →
    S.ratioFormalisObiecti o₁ ≠ S.ratioFormalisObiecti o₂ →
    h₁ ≠ h₂)

/--
@provenance st_id="I-II.q54.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Bonum", "Malum", "Conveniens", "Natura", "Virtus", "Vitium"]
@english_summary "Habits are specifically divided into good and bad according to whether they dispose to acts suitable (conveniens) or unsuitable to the agent's nature."
-/
def thesis_I_II_q54_a3 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ a h, S.estAgens a → S.estHabitus h →
    ((S.qualitasHabitus h = QualitasMoralisHabitus.bonus ↔
        S.conveniensNaturae h (S.naturaAgentis a).principium) ∧
     (S.qualitasHabitus h = QualitasMoralisHabitus.malus ↔
        ¬ S.conveniensNaturae h (S.naturaAgentis a).principium))) ∧
  (∀ h₁ h₂, S.estHabitus h₁ → S.estHabitus h₂ →
    S.qualitasHabitus h₁ = QualitasMoralisHabitus.bonus →
    S.qualitasHabitus h₂ = QualitasMoralisHabitus.malus →
    h₁ ≠ h₂)

/--
@provenance st_id="I-II.q54.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Simpliciter", "SecundumQuid", "QualitasSimplex", "Obiectum"]
@english_summary "An operative habit is a simple quality and is not composed of many habits simpliciter, though secundum quid it exhibits an ordered multiplicity insofar as it extends to many objects or conclusions under one formal principle."
-/
def thesis_I_II_q54_a4 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  ∀ h, S.estHabitus h → S.modusHabitus h = ModusHabitus.operativus →
    (S.estEssentiaSimplex h ∧
     ¬ S.estCompositusExMultis.simpliciter h ∧
     ((∃ o₁ o₂, o₁ ≠ o₂ ∧ S.extenditurAdObiectum h o₁ ∧ S.extenditurAdObiectum h o₂) →
        S.estCompositusExMultis.secundumQuid RespectusHabitus.ordinatioAdPluraObiecta h))

/--
@provenance st_id="I-II.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Potentia", "Simpliciter", "SecundumQuid", "Perfectio"]
@english_summary "Human virtue is a habit: because rational powers are indeterminate to many acts, their perfection requires habitual determination; virtue is predicated of power or act only secundum quid."
-/
def thesis_I_II_q55_a1 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ v, S.estVirtus.simpliciter v →
    (S.estHabitus v ∧ ∃ p, S.estPotentia p ∧ S.potentiaIndeterminata p ∧ S.estPerfectioPotentiae v p)) ∧
  (∀ x, S.estVirtus.secundumQuid RespectusHabitus.denominatioPotentiaeVelActus x →
    ¬ S.estVirtus.simpliciter x)

/--
@provenance st_id="I-II.q55.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Operativus", "Entitativus", "ActusHumanus"]
@english_summary "Human virtue is specifically an operative habit ordered to act (actusHumanus), distinguished from merely entitative habits."
-/
def thesis_I_II_q55_a2 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  ∀ v, S.estVirtus.simpliciter v →
    (S.estHabitus v ∧
     S.modusHabitus v = ModusHabitus.operativus ∧
     S.modusHabitus v ≠ ModusHabitus.entitativus ∧
     ∃ act, S.dispositioAdActum v act ∧ S.operatioEst act = GenusActus.actusHumanus)

/--
@provenance st_id="I-II.q55.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Bonus", "Malus", "Vitium"]
@english_summary "Human virtue is essentially a good operative habit ordered solely to good operation, excluding evil habits (vices)."
-/
def thesis_I_II_q55_a3 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  ∀ v, S.estVirtus.simpliciter v →
    (S.estHabitus v ∧
     S.modusHabitus v = ModusHabitus.operativus ∧
     S.qualitasHabitus v = QualitasMoralisHabitus.bonus ∧
     S.ordinataAdFinemBonum v ∧
     S.bonusUsus v ∧
     ¬ S.estVitium v)

/--
@provenance st_id="I-II.q55.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "BonaQualitas", "Mens", "RecteVivere", "VirtusInfusa", "CausaFormalis", "CausaMaterialis", "CausaFinalis", "CausaEfficiens"]
@english_summary "The Augustinian definition captures all four causes of virtue: bona qualitas (formal), mentis (material subject), qua recte vivitur et nullus male utitur (final/good use), and quam Deus in nobis sine nobis operatur (efficient cause proper to infused virtue)."
-/
def thesis_I_II_q55_a4 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ v, S.estVirtusInfusa v →
    (S.estDefinitioVirtutisApta v ∧
     S.satisfacitCausam v CausaVirtutis.formalisBonaQualitas ∧
     S.satisfacitCausam v CausaVirtutis.materialisMens ∧
     S.satisfacitCausam v CausaVirtutis.finalisRecteVivere ∧
     S.satisfacitCausam v CausaVirtutis.efficiensDeusSineNobis)) ∧
  (∀ v, S.estVirtusHumanaNaturalis v →
    (S.satisfacitCausam v CausaVirtutis.formalisBonaQualitas ∧
     S.satisfacitCausam v CausaVirtutis.materialisMens ∧
     S.satisfacitCausam v CausaVirtutis.finalisRecteVivere ∧
     ¬ S.satisfacitCausam v CausaVirtutis.efficiensDeusSineNobis))

/--
@provenance st_id="I-II.q56.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PotentiaAnimae", "Subiectum", "EssentiaAnimae", "Simpliciter", "SecundumQuid"]
@english_summary "The immediate subject of virtue is a power of the soul simpliciter; virtue belongs to the essence of the soul only secundum quid, namely through the mediation of its powers."
-/
def thesis_I_II_q56_a1 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  ∀ v, S.estVirtus.simpliciter v →
    (∃ p, S.estPotentia p ∧ S.inhaeretIn v p ∧ S.estPerfectioPotentiae v p) ∧
    (∀ s, S.inEssentiaAnimae v s →
      S.estVirtus.secundumQuid RespectusHabitus.mediantePotentia v ∧
      ∃ p, S.estPotentia p ∧ S.inhaeretIn v p)

/--
@provenance st_id="I-II.q56.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Potentia", "ExAequo", "SecundumOrdinem", "Simpliciter", "SecundumQuid"]
@english_summary "One virtue cannot belong equally (ex aequo) to several powers simpliciter, but can belong principally to one power and extend secundum quid by order or participation to subordinate powers."
-/
def thesis_I_II_q56_a2 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  ∀ v p₁ p₂, S.estVirtus.simpliciter v → S.estPotentia p₁ → S.estPotentia p₂ → p₁ ≠ p₂ →
    (¬ S.extenditurExAequo v p₁ p₂) ∧
    ((S.estPrincipalisSubiectum p₁ v ∧ S.participatIn p₂ v) →
      S.estVirtus.secundumQuid RespectusHabitus.secundumOrdinemAdPrincipalem v)

/--
@provenance st_id="I-II.q56.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intellectus", "Virtus", "Subiectum", "Facultas", "Usus", "Simpliciter", "SecundumQuid"]
@english_summary "The intellect can be the subject of virtue: secundum quid when a habit confers only aptness for good operation (speculative habits, art), and simpliciter when ordered to good use through the will (as in prudence)."
-/
def thesis_I_II_q56_a3 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∃ p v, S.estPotentia p ∧
    (S.speciesPotentiae p = SpeciesPotentiaeAnimae.intellectusSpeculativus ∨
     S.speciesPotentiae p = SpeciesPotentiaeAnimae.intellectusPracticus) ∧
    S.estHabitus v ∧ S.inhaeretIn v p ∧
    (S.estVirtus.secundumQuid RespectusHabitus.facultasBonaeOperationis v ∨
     S.estVirtus.simpliciter v)) ∧
  (∀ p v, S.estPotentia p →
    (S.speciesPotentiae p = SpeciesPotentiaeAnimae.intellectusSpeculativus ∨
     S.speciesPotentiae p = SpeciesPotentiaeAnimae.intellectusPracticus) →
    S.inhaeretIn v p → S.facultasBonaeOp v →
    (S.bonusUsus v → S.estVirtus.simpliciter v) ∧
    (¬ S.bonusUsus v →
      ¬ S.estVirtus.simpliciter v ∧
      S.estVirtus.secundumQuid RespectusHabitus.facultasBonaeOperationis v))

/--
@provenance st_id="I-II.q56.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Irascibilis", "Concupiscibilis", "Fortitudo", "Temperantia", "MediumRationis", "ParticipatRationem"]
@english_summary "The irascible and concupiscible powers are subjects of human moral virtue insofar as they participate in reason (obeying its command), housing fortitude and temperance respectively under a rational mean."
-/
def thesis_I_II_q56_a4 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ p v, S.estPotentia p →
    (S.speciesPotentiae p = SpeciesPotentiaeAnimae.irascibilis ∨
     S.speciesPotentiae p = SpeciesPotentiaeAnimae.concupiscibilis) →
    S.estVirtus.simpliciter v → S.inhaeretIn v p → S.participatRationem p) ∧
  (∃ p v, S.estPotentia p ∧ S.speciesPotentiae p = SpeciesPotentiaeAnimae.irascibilis ∧
    S.participatRationem p ∧ S.estVirtus.simpliciter v ∧ S.inhaeretIn v p ∧
    S.genusMoralis v = some GenusVirtutisMoralis.fortitudo ∧
    S.mediumVirtutis v = MediumVirtutis.mediumRationis) ∧
  (∃ p v, S.estPotentia p ∧ S.speciesPotentiae p = SpeciesPotentiaeAnimae.concupiscibilis ∧
    S.participatRationem p ∧ S.estVirtus.simpliciter v ∧ S.inhaeretIn v p ∧
    S.genusMoralis v = some GenusVirtutisMoralis.temperantia ∧
    S.mediumVirtutis v = MediumVirtutis.mediumRationis)

/--
@provenance st_id="I-II.q56.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ViresApprehensivaeSensitivae", "Virtus", "MinisterRationis", "Simpliciter", "SecundumQuid"]
@english_summary "Interior sensitive powers of apprehension are not subjects of virtue simpliciter, but only secundum quid insofar as they minister instrumentally to reason. Non-bijective Disputatio: 3 OBJ, 2 RES, OBJ_2 resolved directly in respondeo."
-/
def thesis_I_II_q56_a5 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ p v, S.estPotentia p →
    S.speciesPotentiae p = SpeciesPotentiaeAnimae.apprehensivaSensitivaInterior →
    S.inhaeretIn v p →
    (¬ S.estVirtus.simpliciter v ∧
     (S.estVirtus.secundumQuid RespectusHabitus.ministerRationis v →
        S.estMinisterRationis p))) ∧
  (S.disputatio (ArticulusId.mk "I-II.q56.a5") = disputatio_I_II_q56_a5) ∧
  ({ res := none, obj := { index := 2 }, modus := ModusResponsionis.directRespondeo } ∈
    (S.disputatio (ArticulusId.mk "I-II.q56.a5")).nexus)

/--
@provenance st_id="I-II.q56.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntas", "Virtus", "Iustitia", "MediumRei", "Alteritas", "BonumDivinum"]
@english_summary "The will is a proper subject of virtue when ordered to a good exceeding the natural proportion of self-love, namely another's good (alteritas, e.g. justice with mediumRei) or the divine good."
-/
def thesis_I_II_q56_a6 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ p v, S.estPotentia p → S.speciesPotentiae p = SpeciesPotentiaeAnimae.voluntas →
    S.estVirtus.simpliciter v → S.inhaeretIn v p → S.adAlteritatemVelBonumDivinum v) ∧
  (∃ p v, S.estPotentia p ∧ S.speciesPotentiae p = SpeciesPotentiaeAnimae.voluntas ∧
    S.estVirtus.simpliciter v ∧ S.inhaeretIn v p ∧
    S.adAlteritatemVelBonumDivinum v ∧
    S.genusMoralis v = some GenusVirtutisMoralis.iustitia ∧
    S.mediumVirtutis v = MediumVirtutis.mediumRei)

/--
@provenance st_id="I-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["HabitusIntellectualesSpeculativi", "Virtus", "Verum", "Facultas", "Usus", "Simpliciter", "SecundumQuid"]
@english_summary "Speculative intellectual habits are virtues secundum quid because they confer aptness (facultas) for the consideration of truth, not simpliciter because they do not guarantee right use through the will."
-/
def thesis_I_II_q57_a1 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  ∀ v sp, S.estHabitus v →
    S.speciesIntellectualis v = some sp →
    (sp = SpeciesHabitusIntellectualis.intellectusPrincipiorum ∨
     sp = SpeciesHabitusIntellectualis.scientia ∨
     sp = SpeciesHabitusIntellectualis.sapientia) →
    (S.ordinataAdVerum v ∧
     S.facultasBonaeOp v ∧
     S.estVirtus.secundumQuid RespectusHabitus.facultasBonaeOperationis v ∧
     ¬ S.estVirtus.simpliciter v)

/--
@provenance st_id="I-II.q57.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sapientia", "Scientia", "Intellectus", "PerSeNotum", "Verum", "HabitusSpeculativi"]
@english_summary "There are precisely three speculative intellectual virtues mapped to the three ways of knowing truth: intellectus (per se notum), scientia (ultimate in a particular genus), and sapientia (highest causes simply). Non-bijective Disputatio: RES_1 jointly answers OBJ_1, OBJ_2, and OBJ_3."
-/
def thesis_I_II_q57_a2 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (S.modusSpeculativus SpeciesHabitusIntellectualis.intellectusPrincipiorum =
    some ModusCognoscendiVerum.perSeNotum) ∧
  (S.modusSpeculativus SpeciesHabitusIntellectualis.scientia =
    some ModusCognoscendiVerum.perAliudUltimaInGenere) ∧
  (S.modusSpeculativus SpeciesHabitusIntellectualis.sapientia =
    some ModusCognoscendiVerum.perAliudUltimaSimpliciter) ∧
  (S.modusSpeculativus SpeciesHabitusIntellectualis.ars = none) ∧
  (S.modusSpeculativus SpeciesHabitusIntellectualis.prudentia = none) ∧
  (S.disputatio (ArticulusId.mk "I-II.q57.a2") = disputatio_I_II_q57_a2) ∧
  (∃ r o₁ o₂ o₃, o₁ ≠ o₂ ∧ o₂ ≠ o₃ ∧ o₁ ≠ o₃ ∧
    { res := some r, obj := o₁, modus := ModusResponsionis.refutedPremise } ∈
      (S.disputatio (ArticulusId.mk "I-II.q57.a2")).nexus ∧
    { res := some r, obj := o₂, modus := ModusResponsionis.refutedPremise } ∈
      (S.disputatio (ArticulusId.mk "I-II.q57.a2")).nexus ∧
    { res := some r, obj := o₃, modus := ModusResponsionis.refutedPremise } ∈
      (S.disputatio (ArticulusId.mk "I-II.q57.a2")).nexus)

/--
@provenance st_id="I-II.q57.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ars", "RectaRatioFactibilium", "Facultas", "Usus", "Simpliciter", "SecundumQuid"]
@english_summary "Art (recta ratio factibilium) is a virtue secundum quid governing transitive production (facere): it confers skill to make a good work, not simpliciter because it does not ensure good moral use."
-/
def thesis_I_II_q57_a3 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  ∀ v, S.estHabitus v → S.speciesIntellectualis v = some SpeciesHabitusIntellectualis.ars →
    (S.ordoOperationis v = OrdoOperationis.factibileTransiens ∧
     S.facultasBonaeOp v ∧
     ¬ S.bonusUsus v ∧
     S.estVirtus.secundumQuid RespectusHabitus.facultasBonaeOperationis v ∧
     ¬ S.estVirtus.simpliciter v)

/--
@provenance st_id="I-II.q57.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Ars", "RectaRatioAgibilium", "RectaRatioFactibilium", "Agibile", "Factibile", "Usus"]
@english_summary "Prudence (recta ratio agibilium, immanent moral doing) is specifically distinct from art (recta ratio factibilium, transitive making) and is a virtue simpliciter ensuring right use through rectified appetite."
-/
def thesis_I_II_q57_a4 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ vp, S.estHabitus vp → S.speciesIntellectualis vp = some SpeciesHabitusIntellectualis.prudentia →
    (S.ordoOperationis vp = OrdoOperationis.agibileImmanens ∧
     S.bonusUsus vp ∧
     S.estVirtus.simpliciter vp)) ∧
  (∀ vp va, S.estHabitus vp → S.estHabitus va →
    S.speciesIntellectualis vp = some SpeciesHabitusIntellectualis.prudentia →
    S.speciesIntellectualis va = some SpeciesHabitusIntellectualis.ars →
    (vp ≠ va ∧
     S.ordoOperationis vp ≠ S.ordoOperationis va ∧
     S.distinctioVirtutum.differensRatione vp va))

/--
@provenance st_id="I-II.q57.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "NecessariumExSuppositione", "Electio", "BeneVivere", "StatusViae"]
@english_summary "Prudence is suppositionally necessary (necessariumExSuppositione, not absolute necessity) for living well in via, because right action demands right choice (electio) of means ordered to the right end."
-/
def thesis_I_II_q57_a5 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  ∀ a, S.estAgens a → S.statusViae a = StatusViae.inVia →
    (S.modalis.necessariumExSuppositione (S.beneVivere a → S.habetVirtutemIntellectualem a SpeciesHabitusIntellectualis.prudentia) ∧
     ¬ S.modalis.necessariumAbsolute (S.habetVirtutemIntellectualem a SpeciesHabitusIntellectualis.prudentia) ∧
     (S.beneVivere a →
       S.habetVirtutemIntellectualem a SpeciesHabitusIntellectualis.prudentia ∧
       S.habetElectioRecta a))

/--
@provenance st_id="I-II.q57.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Eubulia", "Synesis", "Gnome", "Prudentia", "Consilium", "Iudicium", "Imperium"]
@english_summary "Eubulia (εὐβουλία, good counsel), synesis (σύνεσις, judgment by common rules), and gnome (γνώμη, judgment by higher principles in exceptional cases) are distinct virtues annexed to prudence, subordinate to its principal act of command (imperium)."
-/
def thesis_I_II_q57_a6 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (S.perficitActumPrudentiae PartesPotentialesPrudentiae.eubulia ActusPrudentiae.consilium) ∧
  (S.perficitActumPrudentiae PartesPotentialesPrudentiae.synesis ActusPrudentiae.iudiciumSecundumLegesCommunes) ∧
  (S.perficitActumPrudentiae PartesPotentialesPrudentiae.gnome ActusPrudentiae.iudiciumSecundumAltioraPrincipia) ∧
  (∀ p, ¬ S.perficitActumPrudentiae p ActusPrudentiae.imperium) ∧
  (∃ ve vs vg,
    S.estVirtus.simpliciter ve ∧ S.estVirtus.simpliciter vs ∧ S.estVirtus.simpliciter vg ∧
    S.parsPrudentiae ve = some PartesPotentialesPrudentiae.eubulia ∧
    S.parsPrudentiae vs = some PartesPotentialesPrudentiae.synesis ∧
    S.parsPrudentiae vg = some PartesPotentialesPrudentiae.gnome ∧
    ve ≠ vs ∧ vs ≠ vg ∧ ve ≠ vg)

/--
@provenance st_id="I-II.q58.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusMoralis", "VirtusIntellectualis", "Mos", "Appetitus"]
@english_summary "Not every virtue is a moral virtue: moral virtue implies an inclination belonging properly to the appetitive power, whereas intellectual virtues reside in intellect and perfect knowing."
-/
def thesis_I_II_q58_a1 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  ∃ v, S.estHabitus v ∧
    S.genusVirtutis v = GenusVirtutis.intellectualis ∧
    S.genusVirtutis v ≠ GenusVirtutis.moralis ∧
    (∃ p, S.estPotentia p ∧ S.inhaeretIn v p ∧
      (S.speciesPotentiae p = SpeciesPotentiaeAnimae.intellectusSpeculativus ∨
       S.speciesPotentiae p = SpeciesPotentiaeAnimae.intellectusPracticus))

/--
@provenance st_id="I-II.q58.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusMoralis", "VirtusIntellectualis", "PrincipatusPoliticusEtRegalis", "Appetitus", "Ratio"]
@english_summary "Moral virtue differs from intellectual virtue because reason governs the sensitive appetite by politic and royal rule (not despotic rule), requiring distinct habitual perfection of the appetite itself. Non-bijective Disputatio: 4 OBJ, 3 RES, OBJ_3 resolved directly in respondeo."
-/
def thesis_I_II_q58_a2 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ p, S.estPotentia p →
    (S.speciesPotentiae p = SpeciesPotentiaeAnimae.irascibilis ∨
     S.speciesPotentiae p = SpeciesPotentiaeAnimae.concupiscibilis) →
    (S.ordoImperii p = OrdoImperiiRationis.politicusEtRegalis ∧
     S.ordoImperii p ≠ OrdoImperiiRationis.despoticus)) ∧
  (∀ vm vi, S.estHabitus vm → S.estHabitus vi →
    S.genusVirtutis vm = GenusVirtutis.moralis →
    S.genusVirtutis vi = GenusVirtutis.intellectualis →
    (vm ≠ vi ∧ S.distinctioVirtutum.differensRatione vm vi)) ∧
  (S.disputatio (ArticulusId.mk "I-II.q58.a2") = disputatio_I_II_q58_a2) ∧
  ({ res := none, obj := { index := 3 }, modus := ModusResponsionis.directRespondeo } ∈
    (S.disputatio (ArticulusId.mk "I-II.q58.a2")).nexus)

/--
@provenance st_id="I-II.q58.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusHumana", "VirtusIntellectualis", "VirtusMoralis", "VirtusTheologica", "Intellectus", "Appetitus"]
@english_summary "Natural human virtue is adequately divided into intellectual (perfecting intellect) and moral (perfecting appetite), distinct from supernatural theological virtues."
-/
def thesis_I_II_q58_a3 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∀ v, S.estVirtusHumanaNaturalis v →
    (S.genusVirtutis v = GenusVirtutis.intellectualis ∨
     S.genusVirtutis v = GenusVirtutis.moralis)) ∧
  (∀ v, S.estVirtusHumanaNaturalis v → S.genusVirtutis v = GenusVirtutis.intellectualis →
    ∃ p, S.estPotentia p ∧ S.inhaeretIn v p ∧
      (S.speciesPotentiae p = SpeciesPotentiaeAnimae.intellectusSpeculativus ∨
       S.speciesPotentiae p = SpeciesPotentiaeAnimae.intellectusPracticus)) ∧
  (∀ v, S.estVirtusHumanaNaturalis v → S.genusVirtutis v = GenusVirtutis.moralis →
    ∃ p, S.estPotentia p ∧ S.inhaeretIn v p ∧
      (S.speciesPotentiae p = SpeciesPotentiaeAnimae.voluntas ∨
       S.speciesPotentiae p = SpeciesPotentiaeAnimae.irascibilis ∨
       S.speciesPotentiae p = SpeciesPotentiaeAnimae.concupiscibilis)) ∧
  (∀ v, S.genusVirtutis v = GenusVirtutis.theologica → ¬ S.estVirtusHumanaNaturalis v)

/--
@provenance st_id="I-II.q58.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusMoralis", "VirtusIntellectualis", "Prudentia", "IntellectusPrincipiorum", "Electio", "Sapientia", "Scientia", "Ars"]
@english_summary "Moral virtue can exist without wisdom, science, and art, but cannot exist without prudence and understanding of first practical principles (intellectus), because right choice (electio) requires both. Non-bijective Disputatio: RES_2 jointly answers OBJ_1, OBJ_2, and OBJ_3."
-/
def thesis_I_II_q58_a4 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∃ a, S.estAgens a ∧ S.habetVirtutemMoralem a ∧
    ¬ S.habetVirtutemIntellectualem a SpeciesHabitusIntellectualis.sapientia ∧
    ¬ S.habetVirtutemIntellectualem a SpeciesHabitusIntellectualis.scientia ∧
    ¬ S.habetVirtutemIntellectualem a SpeciesHabitusIntellectualis.ars) ∧
  (∀ a, S.estAgens a → S.habetVirtutemMoralem a →
    (S.habetVirtutemIntellectualem a SpeciesHabitusIntellectualis.prudentia ∧
     S.habetVirtutemIntellectualem a SpeciesHabitusIntellectualis.intellectusPrincipiorum ∧
     S.habetElectioRecta a)) ∧
  (S.disputatio (ArticulusId.mk "I-II.q58.a4") = disputatio_I_II_q58_a4) ∧
  (∃ r o₁ o₂ o₃, o₁ ≠ o₂ ∧ o₂ ≠ o₃ ∧ o₁ ≠ o₃ ∧
    { res := some r, obj := o₁, modus := ModusResponsionis.refutedPremise } ∈
      (S.disputatio (ArticulusId.mk "I-II.q58.a4")).nexus ∧
    { res := some r, obj := o₂, modus := ModusResponsionis.refutedPremise } ∈
      (S.disputatio (ArticulusId.mk "I-II.q58.a4")).nexus ∧
    { res := some r, obj := o₃, modus := ModusResponsionis.refutedPremise } ∈
      (S.disputatio (ArticulusId.mk "I-II.q58.a4")).nexus)

/--
@provenance st_id="I-II.q58.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusIntellectualis", "VirtusMoralis", "Prudentia", "RectitudoAppetitus", "Sapientia", "Scientia", "Intellectus", "Ars"]
@english_summary "Wisdom, science, understanding, and art can each exist without moral virtue, whereas prudence cannot exist without moral virtue because right practical reasoning depends on rectified appetite toward the ends."
-/
def thesis_I_II_q58_a5 {U : Type}
    (S : SpecI_II_Q54_Q58_DeHabitibusEtVirtutibus U) : Prop :=
  (∃ a, S.estAgens a ∧ ¬ S.habetVirtutemMoralem a ∧
    S.habetVirtutemIntellectualem a SpeciesHabitusIntellectualis.sapientia) ∧
  (∃ a, S.estAgens a ∧ ¬ S.habetVirtutemMoralem a ∧
    S.habetVirtutemIntellectualem a SpeciesHabitusIntellectualis.scientia) ∧
  (∃ a, S.estAgens a ∧ ¬ S.habetVirtutemMoralem a ∧
    S.habetVirtutemIntellectualem a SpeciesHabitusIntellectualis.intellectusPrincipiorum) ∧
  (∃ a, S.estAgens a ∧ ¬ S.habetVirtutemMoralem a ∧
    S.habetVirtutemIntellectualem a SpeciesHabitusIntellectualis.ars) ∧
  (∀ a, S.estAgens a →
    S.habetVirtutemIntellectualem a SpeciesHabitusIntellectualis.prudentia →
    (S.habetRectitudinemAppetitus a ∧ S.habetVirtutemMoralem a))

end FormalSumma.BlindA.I_II_Q54_Q58_DeHabitibusEtVirtutibus
