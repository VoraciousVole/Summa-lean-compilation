import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality

/-!
@provenance st_id="II-II.q47.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Ratio", "Consilium", "Habitus", "Virtus", "MediumRationis", "BonumCommune", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Conveniens", "Providentia", "Sollicitudo"]
@english_summary "Pure specification-only BlindB module formalizing Summa Theologiae II-II qq. 47-49 (De Prudentia: nature, acts, subjects, species, connection with grace, acquisition, loss, threefold parts, and eight integral parts)."
-/
namespace FormalSumma.BlindB.II_II_Q47_Q49_DePrudentia

open FormalSumma.Kernel

/-- Cognitive and appetitive faculties relevant to locating prudence (`ST II-II, q. 47, a. 1-3`). -/
inductive FacultasAnimae where
  | ratioSpeculativa
  | ratioPractica
  | voluntas
  | visCogitativa
  | sensusCommunis
  deriving DecidableEq, Repr

/-- Principal acts of prudence and its allied virtues (`ST II-II, q. 47, a. 8`; `q. 48, a. 1`). -/
inductive ActusPrudentiae where
  | consiliari
  | iudicare
  | praecipere
  deriving DecidableEq, Repr

/-- Subjective species of prudence ordered to formally distinct ends (`ST II-II, q. 47, a. 10-12`; `q. 48, a. 1`). -/
inductive SpeciesPrudentiae where
  | prudentiaMonastica
  | prudentiaOeconomica
  | prudentiaRegnativa
  | prudentiaPolitica
  | prudentiaMilitaris
  deriving DecidableEq, Repr

/-- Threefold division of prudence regarding moral rectitude (`ST II-II, q. 47, a. 13`). -/
inductive GradusPrudentiae where
  | prudentiaFalsa
  | prudentiaImperfecta
  | prudentiaVeraSimpliciter
  deriving DecidableEq, Repr

/-- Threefold taxonomy of parts of a cardinal virtue (`ST II-II, q. 48, a. 1`). -/
inductive GenusPartis where
  | parsIntegralis
  | parsSubiectiva
  | parsPotentialis
  deriving DecidableEq, Repr

/-- Eight integral parts of prudence treated across `ST II-II, q. 49, a. 1-8`. -/
inductive ParsIntegralisPrudentiae where
  | memoria
  | intellectusPrudentiae
  | docilitas
  | solertia
  | ratioPrudentiae
  | providentia
  | circumspectio
  | cautio
  deriving DecidableEq, Repr

/-- Three potential (allied) parts annexed to prudence (`ST II-II, q. 48, a. 1`). -/
inductive ParsPotentialisPrudentiae where
  | eubulia
  | synesis
  | gnome
  deriving DecidableEq, Repr

/-- Scholastic respect-qualifiers distinguishing `simpliciter` from `secundum quid` predications. -/
inductive RespectusPrudentiae where
  | quoadSubiectumFormale
  | quoadMotumVoluntatis
  | quoadPrincipiaUniversalia
  | quoadSingularumApplicationem
  | quoadFinemMoralem
  | quoadEaQuaeSuntAdFinem
  | quoadBonumProprium
  | quoadBonumCommune
  | quoadPrincipem
  | quoadSubditum
  | quoadParticulareNegotium
  | quoadTotamVitam
  | quoadHabitumInfusum
  | quoadExpeditamNegotiationem
  | quoadAptitudinemNaturalem
  | quoadOblivionem
  | quoadCorruptionemPassionis
  | quoadSollicitudinemRectam
  | quoadSollicitudinemInordinatam
  deriving DecidableEq, Repr

/-- Disputatio relation tags capturing many-to-many objection-reply mappings. -/
inductive ModusResponsionis where
  | refutataPraemissa
  | distinguoSecundumQuid
  | directePerRespondeo
  deriving DecidableEq, Repr

/-- Objections of `II-II.q47.a6` (non-bijective: 3 OBJ, 1 SC, 2 RES, `OBJ_2` answered directly in respondeo). -/
inductive ObiectioA6 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Explicit replies (*ad*) of `II-II.q47.a6`. -/
inductive ResponsioA6 where
  | res1
  | res2
  deriving DecidableEq, Repr

/-- Objections of `II-II.q47.a7` (non-bijective: 3 OBJ, 1 SC, 2 RES, `OBJ_1` answered directly in respondeo). -/
inductive ObiectioA7 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Explicit replies (*ad*) of `II-II.q47.a7`. -/
inductive ResponsioA7 where
  | res1
  | res2
  deriving DecidableEq, Repr

/--
Unified specification signature for `ST II-II, qq. 47-49` (*De Prudentia*).
All propositions are pure uninterpreted predicates over an agent/object universe `U : Type`.
-/
structure SpecII_II_Q47_Q49_DePrudentia (U : Type) where
  -- Core modal and ontological framing
  ordoModalis : OrdoModalis
  -- Entities and domains
  estHabitus : U → Prop
  estVirtus : U → Prop
  estVirtusSpecialis : U → Prop
  estVirtusMoralis : U → Prop
  estVirtusIntellectualis : U → Prop
  estArs : U → Prop
  estScientia : U → Prop
  estPrudentia : U → Prop
  estSynderesis : U → Prop
  estBonumHumanum : U → Prop
  estBonumCommune : U → Prop
  estBonumProprium : U → Prop
  estFinisUltimusVitae : U → Prop
  estFinisMoralis : U → Prop
  estMediumAdFinem : U → Prop
  estAgibile : U → Prop
  estFactibile : U → Prop
  estSpeculabile : U → Prop
  estSingulareContingens : U → Prop
  estPrincipiumUniversale : U → Prop
  estPrincipiumExtremum : U → Prop
  estPraeteritum : U → Prop
  estFuturumContingens : U → Prop
  estCircumstantia : U → Prop
  estImpedimentumMali : U → Prop
  estActus : U → GenusActus
  -- Agents and moral states
  estAgensRationale : U → Prop
  estPrinceps : U → Prop
  estSubditus : U → Prop
  estPeccator : U → Prop
  habetGratiam : U → Prop
  habetCaritatem : U → Prop
  habetAppetitumRectum : U → Prop
  habetOblivionem : U → Prop
  habetPassionemCorruptricem : U → Prop
  -- Formal ratios (`Lexicon.Ratio`)
  ratioObiecti : U → Ratio
  ratioRectaeRationisAgibilium : Ratio
  ratioSpeculabilis : Ratio
  ratioFactibilis : Ratio
  -- Faculty location and cognitive reach (q47.a1-a3)
  inFacultate : QualifiedPred FacultasAnimae RespectusPrudentiae
  praesupponitRectitudinemAppetitus : U → Prop
  cognoscit : U → U → Prop
  utiturVisCogitativa : U → Prop
  -- Virtue status and formal specification (q47.a4-a5)
  facitBonumHabentem : U → Prop
  facitBonumOpus : U → Prop
  confertRectumUsum : U → Prop
  confertSolamFacultatem : U → Prop
  speciesHabitusExObiecto : U → U → Prop
  -- End vs. means and rational mean (q47.a6-a7)
  praestituitFinem : QualifiedPred U RespectusPrudentiae
  disponitEaQuaeSuntAdFinem : U → U → Prop
  constituitMedium : U → U → MediumVirtutis → Prop
  ordinatAdConformitatemRationis : U → U → Prop
  -- Non-bijective Disputatio relations for q47.a6 and q47.a7
  mappatioA6 : ResponsioA6 → ObiectioA6 → ModusResponsionis → Prop
  directeA6 : ObiectioA6 → ModusResponsionis → Prop
  mappatioA7 : ResponsioA7 → ObiectioA7 → ModusResponsionis → Prop
  directeA7 : ObiectioA7 → ModusResponsionis → Prop
  -- Acts and solicitude (q47.a8-a9)
  exercetActum : ActusPrudentiae → Prop
  estActusPraecipuus : ActusPrudentiae → Prop
  estSollicitudo : QualifiedPred U RespectusPrudentiae
  pertinetAdPrudentiam : U → Prop
  -- Political scope, species, and subjects (q47.a10-a12)
  regitMultitudinem : U → Prop
  extenditurAd : SpeciesPrudentiae → U → Prop
  speciesIdem : SpeciesPrudentiae → SpeciesPrudentiae → Prop
  prudentiaInSubiecto : U → SpeciesPrudentiae → Prop
  obeditRationabiliter : U → Prop
  -- Sinners, grace, nature, and forgetfulness (q47.a13-a16)
  habetGradumPrudentiae : U → GradusPrudentiae → Prop
  habetPrudentiamInfusam : QualifiedPred U RespectusPrudentiae
  habetPrudentiamNaturalem : QualifiedPred U RespectusPrudentiae
  habetPrincipiaNaturalia : U → Prop
  acquiriturPerExperientiam : U → Prop
  perditurPer : CausalitasModus → U → U → Prop
  -- Parts of prudence (q48.a1, q49.a1-a8)
  estPars : GenusPartis → U → Prop
  assignatioTripartitaConvenit : Prop
  assignatioIntegralis : ParsIntegralisPrudentiae → Prop
  assignatioSubiectiva : SpeciesPrudentiae → Prop
  assignatioPotentialis : ParsPotentialisPrudentiae → Prop
  estPotentiaAnimae : ParsIntegralisPrudentiae → Prop
  estRectaAestimatioPrincipii : ParsIntegralisPrudentiae → Prop
  estBonusUsusRationisDiscursivae : ParsIntegralisPrudentiae → Prop
  dependetAbExperientiaPraeterita : ParsIntegralisPrudentiae → Prop
  requiritDisciplinamAbAliis : ParsIntegralisPrudentiae → Prop
  inventioPromptaExSeipso : ParsIntegralisPrudentiae → Prop
  ordinatPraesentiaAdFutura : ParsIntegralisPrudentiae → Prop
  consideratCircumstantias : ParsIntegralisPrudentiae → Prop
  evitatImpedimentaMali : ParsIntegralisPrudentiae → Prop
  estParsIntegralisPrincipalis : ParsIntegralisPrudentiae → Prop
  -- General ordering helper
  ordinatAd : U → U → Prop

/--
@provenance st_id="II-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Ratio", "Voluntas", "Providentia", "Simpliciter", "SecundumQuid", "PerSe"]
@english_summary "Prudence resides simpliciter in the cognitive faculty (practical reason), not in the will; it presupposes rectitude of appetite and depends on the will only secundum quid as to application to act."
-/
def thesis_II_II_q47_a1 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  S.inFacultate.simpliciter FacultasAnimae.ratioPractica
    ∧ ¬ S.inFacultate.simpliciter FacultasAnimae.voluntas
    ∧ S.inFacultate.secundumQuid RespectusPrudentiae.quoadMotumVoluntatis FacultasAnimae.voluntas
    ∧ (∀ p, S.estPrudentia p → S.praesupponitRectitudinemAppetitus p)

/--
@provenance st_id="II-II.q47.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "RatioPractica", "RatioSpeculativa", "Agibilia", "RectaRatioAgibilium", "Simpliciter", "SecundumQuid"]
@english_summary "Prudence belongs simpliciter to practical reason as right reason applied to human action (agibilia), not to speculative reason except secundum quid as drawing on universal principles."
-/
def thesis_II_II_q47_a2 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  S.inFacultate.simpliciter FacultasAnimae.ratioPractica
    ∧ ¬ S.inFacultate.simpliciter FacultasAnimae.ratioSpeculativa
    ∧ S.inFacultate.secundumQuid RespectusPrudentiae.quoadPrincipiaUniversalia FacultasAnimae.ratioSpeculativa
    ∧ (∀ p, S.estPrudentia p → S.ratioObiecti p = S.ratioRectaeRationisAgibilium)

/--
@provenance st_id="II-II.q47.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Singularia", "Contingentia", "PrincipiaUniversalia", "VisCogitativa", "Ratio"]
@english_summary "Prudence must know both universal principles of action and contingent singulars, applying the former to the latter through the interior sense (vis cogitativa)."
-/
def thesis_II_II_q47_a3 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ p, S.estPrudentia p →
    (∃ u, S.estPrincipiumUniversale u ∧ S.cognoscit p u)
      ∧ (∃ s, S.estSingulareContingens s ∧ S.cognoscit p s)
      ∧ S.utiturVisCogitativa p

/--
@provenance st_id="II-II.q47.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Virtus", "Habitus", "Ars", "Bonum", "AppetitusRectus"]
@english_summary "Prudence is a true virtue because, unlike art which gives only the faculty to act well, prudence makes both the possessor and the work good and guarantees right use via right appetite."
-/
def thesis_II_II_q47_a4 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  (∀ p, S.estPrudentia p →
    S.estHabitus p
      ∧ S.estVirtus p
      ∧ S.facitBonumHabentem p
      ∧ S.facitBonumOpus p
      ∧ S.confertRectumUsum p
      ∧ S.praesupponitRectitudinemAppetitus p)
  ∧ (∀ a, S.estArs a → S.confertSolamFacultatem a ∧ ¬ S.confertRectumUsum a)

/--
@provenance st_id="II-II.q47.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "VirtusSpecialis", "Ratio", "Agibilia", "Factibilia", "Speculabilia"]
@english_summary "Prudence is a special virtue because habits take species from their formal object, and right reason about agibilia differs formally from speculative truth, art (factibilia), and appetitive moral virtues."
-/
def thesis_II_II_q47_a5 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  (S.ratioRectaeRationisAgibilium ≠ S.ratioSpeculabilis
    ∧ S.ratioRectaeRationisAgibilium ≠ S.ratioFactibilis)
  ∧ (∀ p, S.estPrudentia p →
      S.estVirtusSpecialis p
        ∧ S.estVirtusIntellectualis p
        ∧ ¬ S.estArs p
        ∧ ¬ S.estScientia p
        ∧ (∀ m, S.estVirtusMoralis m → S.ratioObiecti p ≠ S.ratioObiecti m ∧ ¬ S.speciesHabitusExObiecto p m))

/--
@provenance st_id="II-II.q47.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Synderesis", "VirtusMoralis", "Finis", "EaQuaeSuntAdFinem", "Simpliciter", "SecundumQuid"]
@english_summary "Natural reason (synderesis), not prudence, appoints the end to moral virtues; prudence disposes the means toward that end. Non-bijective Disputatio: 3 OBJ, 1 SC, 2 RES (res1->obj1 REFUTED_PREMISE, res2->obj3 REFUTED_PREMISE), obj2 answered directly in respondeo."
-/
def thesis_II_II_q47_a6 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  (∀ p, S.estPrudentia p →
    ¬ S.praestituitFinem.simpliciter p
      ∧ S.praestituitFinem.secundumQuid RespectusPrudentiae.quoadEaQuaeSuntAdFinem p
      ∧ (∃ m, S.estMediumAdFinem m ∧ S.disponitEaQuaeSuntAdFinem p m))
  ∧ (∀ syn, S.estSynderesis syn → S.praestituitFinem.simpliciter syn)
  ∧ (S.mappatioA6 ResponsioA6.res1 ObiectioA6.obj1 ModusResponsionis.refutataPraemissa
      ∧ S.mappatioA6 ResponsioA6.res2 ObiectioA6.obj3 ModusResponsionis.refutataPraemissa
      ∧ S.directeA6 ObiectioA6.obj2 ModusResponsionis.directePerRespondeo
      ∧ (∀ r tag, ¬ S.mappatioA6 r ObiectioA6.obj2 tag)
      ∧ (∀ o tag, S.mappatioA6 ResponsioA6.res1 o tag → o = ObiectioA6.obj1)
      ∧ (∀ o tag, S.mappatioA6 ResponsioA6.res2 o tag → o = ObiectioA6.obj3))

/--
@provenance st_id="II-II.q47.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "MediumRationis", "MediumRei", "VirtusMoralis", "Ratio"]
@english_summary "Prudence determines and finds the rational mean (medium rationis) in moral virtues so that actions conform to right reason. Non-bijective Disputatio: 3 OBJ, 1 SC, 2 RES (res1->obj2 DISTINGUISHED_SECUNDUM_QUID, res2->obj3 REFUTED_PREMISE), obj1 answered directly in respondeo."
-/
def thesis_II_II_q47_a7 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  (∀ p v, S.estPrudentia p → S.estVirtusMoralis v →
    S.constituitMedium p v MediumVirtutis.mediumRationis
      ∧ S.ordinatAdConformitatemRationis p v)
  ∧ (S.mappatioA7 ResponsioA7.res1 ObiectioA7.obj2 ModusResponsionis.distinguoSecundumQuid
      ∧ S.mappatioA7 ResponsioA7.res2 ObiectioA7.obj3 ModusResponsionis.refutataPraemissa
      ∧ S.directeA7 ObiectioA7.obj1 ModusResponsionis.directePerRespondeo
      ∧ (∀ r tag, ¬ S.mappatioA7 r ObiectioA7.obj1 tag)
      ∧ (∀ o tag, S.mappatioA7 ResponsioA7.res1 o tag → o = ObiectioA7.obj2)
      ∧ (∀ o tag, S.mappatioA7 ResponsioA7.res2 o tag → o = ObiectioA7.obj3))

/--
@provenance st_id="II-II.q47.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Praecipere", "Consiliari", "Iudicare", "ActusPraecipuus"]
@english_summary "Among counsel, judgment, and command, command (praecipere) is the chief and proper act of prudence because it directly applies counsel and judgment to action."
-/
def thesis_II_II_q47_a8 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  S.exercetActum ActusPrudentiae.consiliari
    ∧ S.exercetActum ActusPrudentiae.iudicare
    ∧ S.exercetActum ActusPrudentiae.praecipere
    ∧ S.estActusPraecipuus ActusPrudentiae.praecipere
    ∧ ¬ S.estActusPraecipuus ActusPrudentiae.consiliari
    ∧ ¬ S.estActusPraecipuus ActusPrudentiae.iudicare

/--
@provenance st_id="II-II.q47.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Sollicitudo", "Vigilantia", "Simpliciter", "SecundumQuid"]
@english_summary "Right solicitude or vigilance belongs to prudence to ensure swift and attentive execution of command, while disordered anxiety about temporal matters is excluded secundum quid."
-/
def thesis_II_II_q47_a9 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∃ s, S.estSollicitudo.simpliciter s
    ∧ S.estSollicitudo.secundumQuid RespectusPrudentiae.quoadSollicitudinemRectam s
    ∧ S.pertinetAdPrudentiam s
    ∧ (∀ x, S.estSollicitudo.secundumQuid RespectusPrudentiae.quoadSollicitudinemInordinatam x →
        ¬ S.pertinetAdPrudentiam x)

/--
@provenance st_id="II-II.q47.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "RegimenMultitudinis", "BonumCommune", "BonumProprium", "PrudentiaRegnativa"]
@english_summary "Prudence extends beyond an individual's own good to the governance of a multitude (bonum commune), which is a higher end than private good."
-/
def thesis_II_II_q47_a10 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  (∃ bc, S.estBonumCommune bc
    ∧ S.extenditurAd SpeciesPrudentiae.prudentiaRegnativa bc
    ∧ S.regitMultitudinem bc)
  ∧ (∀ bp bc, S.estBonumProprium bp → S.estBonumCommune bc → S.ordinatAd bp bc)

/--
@provenance st_id="II-II.q47.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "BonumProprium", "BonumCommune", "Species", "PrudentiaMonastica", "PrudentiaOeconomica", "PrudentiaPolitica"]
@english_summary "Prudence concerning one's own good, domestic good, and the common good of a community are specifically distinct because habits take their species from formally distinct ends."
-/
def thesis_II_II_q47_a11 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ¬ S.speciesIdem SpeciesPrudentiae.prudentiaMonastica SpeciesPrudentiae.prudentiaRegnativa
    ∧ ¬ S.speciesIdem SpeciesPrudentiae.prudentiaMonastica SpeciesPrudentiae.prudentiaOeconomica
    ∧ ¬ S.speciesIdem SpeciesPrudentiae.prudentiaOeconomica SpeciesPrudentiae.prudentiaRegnativa

/--
@provenance st_id="II-II.q47.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Subditi", "Principes", "PrudentiaRegnativa", "PrudentiaPolitica", "Ratio"]
@english_summary "Prudence is not in rulers alone: it resides in rulers as regnative prudence, and also in subjects as political prudence enabling them to direct themselves rationally in obeying."
-/
def thesis_II_II_q47_a12 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  (∀ r, S.estPrinceps r → S.prudentiaInSubiecto r SpeciesPrudentiae.prudentiaRegnativa)
    ∧ (∀ s, S.estSubditus s →
        S.prudentiaInSubiecto s SpeciesPrudentiae.prudentiaPolitica ∧ S.obeditRationabiliter s)

/--
@provenance st_id="II-II.q47.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Peccatores", "PrudentiaFalsa", "PrudentiaImperfecta", "PrudentiaVera", "Simpliciter"]
@english_summary "False prudence (ordered to evil ends) and imperfect prudence (in a particular matter) can be in sinners, but true and complete prudence regarding the whole good life cannot be in sinners."
-/
def thesis_II_II_q47_a13 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  (∀ x, S.estPeccator x →
    ¬ S.habetGradumPrudentiae x GradusPrudentiae.prudentiaVeraSimpliciter)
  ∧ S.ordoModalis.possibile
      (∃ x, S.estPeccator x ∧ S.habetGradumPrudentiae x GradusPrudentiae.prudentiaFalsa)
  ∧ S.ordoModalis.possibile
      (∃ x, S.estPeccator x ∧ S.habetGradumPrudentiae x GradusPrudentiae.prudentiaImperfecta)

/--
@provenance st_id="II-II.q47.a14" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Gratia", "Caritas", "ConnexioVirtutum", "Simpliciter", "SecundumQuid"]
@english_summary "Because the virtues are connected through charity, infused prudence is present simpliciter in all who have grace as regards matters necessary for salvation, even if they lack quickness in complex worldly affairs secundum quid."
-/
def thesis_II_II_q47_a14 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  (∀ x, S.habetGratiam x →
    S.habetCaritatem x
      ∧ S.habetPrudentiamInfusam.simpliciter x
      ∧ S.habetPrudentiamInfusam.secundumQuid RespectusPrudentiae.quoadHabitumInfusum x)
  ∧ S.ordoModalis.possibile
      (∃ x, S.habetGratiam x
        ∧ ¬ S.habetPrudentiamInfusam.secundumQuid RespectusPrudentiae.quoadExpeditamNegotiationem x)

/--
@provenance st_id="II-II.q47.a15" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Natura", "PrincipiaUniversalia", "Singularia", "Experientia", "Simpliciter", "SecundumQuid"]
@english_summary "Complete prudence is not in us by nature (since particular contingent actions are variable and infinite), though universal practical principles and natural aptitude are innate; complete prudence is acquired through experience and teaching."
-/
def thesis_II_II_q47_a15 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ x, S.estAgensRationale x →
    ¬ S.habetPrudentiamNaturalem.simpliciter x
      ∧ S.habetPrudentiamNaturalem.secundumQuid RespectusPrudentiae.quoadAptitudinemNaturalem x
      ∧ S.habetPrincipiaNaturalia x
      ∧ (∀ p, S.estPrudentia p → S.acquiriturPerExperientiam p)

/--
@provenance st_id="II-II.q47.a16" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Oblivio", "Passio", "PerSe", "PerAccidens", "AppetitusRectus"]
@english_summary "Prudence is not lost per se by forgetfulness alone (since it depends on rightly disposed appetite, not merely theoretical memory), though forgetfulness can impede it per accidens, whereas corrupting passions destroy it per se."
-/
def thesis_II_II_q47_a16 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  ∀ p cause, S.estPrudentia p →
    (S.habetOblivionem cause →
      ¬ S.perditurPer CausalitasModus.perSe p cause
        ∧ S.ordoModalis.possibile (S.perditurPer CausalitasModus.perAccidens p cause))
    ∧ (S.habetPassionemCorruptricem cause → S.perditurPer CausalitasModus.perSe p cause)

/--
@provenance st_id="II-II.q48.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "PartesIntegrales", "PartesSubiectivae", "PartesPotentiales", "Eubulia", "Synesis", "Gnome", "Conveniens"]
@english_summary "The parts of prudence are fittingly (conveniens, not by absolute necessity) distinguished into three kinds: integral (eight prerequisites), subjective (species), and potential (eubulia, synesis, gnome)."
-/
def thesis_II_II_q48_a1 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  S.ordoModalis.conveniens S.assignatioTripartitaConvenit
    ∧ (S.assignatioIntegralis ParsIntegralisPrudentiae.memoria
        ∧ S.assignatioIntegralis ParsIntegralisPrudentiae.intellectusPrudentiae
        ∧ S.assignatioIntegralis ParsIntegralisPrudentiae.docilitas
        ∧ S.assignatioIntegralis ParsIntegralisPrudentiae.solertia
        ∧ S.assignatioIntegralis ParsIntegralisPrudentiae.ratioPrudentiae
        ∧ S.assignatioIntegralis ParsIntegralisPrudentiae.providentia
        ∧ S.assignatioIntegralis ParsIntegralisPrudentiae.circumspectio
        ∧ S.assignatioIntegralis ParsIntegralisPrudentiae.cautio)
    ∧ (S.assignatioSubiectiva SpeciesPrudentiae.prudentiaMonastica
        ∧ S.assignatioSubiectiva SpeciesPrudentiae.prudentiaOeconomica
        ∧ S.assignatioSubiectiva SpeciesPrudentiae.prudentiaRegnativa
        ∧ S.assignatioSubiectiva SpeciesPrudentiae.prudentiaPolitica
        ∧ S.assignatioSubiectiva SpeciesPrudentiae.prudentiaMilitaris)
    ∧ (S.assignatioPotentialis ParsPotentialisPrudentiae.eubulia
        ∧ S.assignatioPotentialis ParsPotentialisPrudentiae.synesis
        ∧ S.assignatioPotentialis ParsPotentialisPrudentiae.gnome)

/--
@provenance st_id="II-II.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Memoria", "ParsIntegralis", "Contingentia", "Experientia"]
@english_summary "Memory of past experience is an integral part of prudence because contingent matters of action lack demonstrative necessity and must be guided by what happens for the most part."
-/
def thesis_II_II_q49_a1 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  S.assignatioIntegralis ParsIntegralisPrudentiae.memoria
    ∧ S.dependetAbExperientiaPraeterita ParsIntegralisPrudentiae.memoria

/--
@provenance st_id="II-II.q49.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Intellectus", "Intelligentia", "ParsIntegralis", "PrincipiaExtrema"]
@english_summary "Understanding (intellectus, not the cognitive power itself, but a right estimate of an extreme principle in practical reasoning) is an integral part of prudence."
-/
def thesis_II_II_q49_a2 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  S.assignatioIntegralis ParsIntegralisPrudentiae.intellectusPrudentiae
    ∧ ¬ S.estPotentiaAnimae ParsIntegralisPrudentiae.intellectusPrudentiae
    ∧ S.estRectaAestimatioPrincipii ParsIntegralisPrudentiae.intellectusPrudentiae

/--
@provenance st_id="II-II.q49.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Docilitas", "Disciplina", "ParsIntegralis", "Singularia"]
@english_summary "Docility (readiness to be taught by wise and experienced persons) is an integral part of prudence because no one individual suffices alone to master the infinite variety of contingent particulars."
-/
def thesis_II_II_q49_a3 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  S.assignatioIntegralis ParsIntegralisPrudentiae.docilitas
    ∧ S.requiritDisciplinamAbAliis ParsIntegralisPrudentiae.docilitas

/--
@provenance st_id="II-II.q49.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Solertia", "ParsIntegralis", "Coniectatio"]
@english_summary "Shrewdness (solertia, the prompt self-directed discovery of a right estimate in contingent action) is an integral part of prudence complementary to docility."
-/
def thesis_II_II_q49_a4 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  S.assignatioIntegralis ParsIntegralisPrudentiae.solertia
    ∧ S.inventioPromptaExSeipso ParsIntegralisPrudentiae.solertia

/--
@provenance st_id="II-II.q49.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Ratio", "Consilium", "ParsIntegralis"]
@english_summary "Reason (understood not as the soul's faculty, but as the good discursive use of reason in taking counsel and applying universals to particulars) is an integral part of prudence."
-/
def thesis_II_II_q49_a5 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  S.assignatioIntegralis ParsIntegralisPrudentiae.ratioPrudentiae
    ∧ ¬ S.estPotentiaAnimae ParsIntegralisPrudentiae.ratioPrudentiae
    ∧ S.estBonusUsusRationisDiscursivae ParsIntegralisPrudentiae.ratioPrudentiae

/--
@provenance st_id="II-II.q49.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Providentia", "FuturaContingentia", "ParsIntegralis"]
@english_summary "Foresight (providentia, directing present means rightly to future contingent ends) is the principal integral part of prudence from which prudence derives its name."
-/
def thesis_II_II_q49_a6 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  S.assignatioIntegralis ParsIntegralisPrudentiae.providentia
    ∧ S.ordinatPraesentiaAdFutura ParsIntegralisPrudentiae.providentia
    ∧ S.estParsIntegralisPrincipalis ParsIntegralisPrudentiae.providentia

/--
@provenance st_id="II-II.q49.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Circumspectio", "Circumstantiae", "ParsIntegralis"]
@english_summary "Circumspection (attending to the concrete circumstances of an act to verify its suitability to the end here and now) is an integral part of prudence."
-/
def thesis_II_II_q49_a7 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  S.assignatioIntegralis ParsIntegralisPrudentiae.circumspectio
    ∧ S.consideratCircumstantias ParsIntegralisPrudentiae.circumspectio

/--
@provenance st_id="II-II.q49.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Cautio", "Malum", "Impedimenta", "ParsIntegralis"]
@english_summary "Caution (guarding against evils and obstacles mingled with contingent goods in action) is an integral part of prudence."
-/
def thesis_II_II_q49_a8 (U : Type) (S : SpecII_II_Q47_Q49_DePrudentia U) : Prop :=
  S.assignatioIntegralis ParsIntegralisPrudentiae.cautio
    ∧ S.evitatImpedimentaMali ParsIntegralisPrudentiae.cautio

end FormalSumma.BlindB.II_II_Q47_Q49_DePrudentia
