import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q79.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "PotentiaActiva", "PotentiaPassiva", "Ratio", "Synderesis", "Conscientia", "Appetitus", "Sensualitas", "Voluntas", "LiberumArbitrium", "Electio", "Simpliciter", "SecundumQuid"]
@english_summary "Specification-only formalization of Summa Theologiae I, qq. 79-83 (De Homine: intellectual powers, appetite, sensuality, will, and free-will) with non-bijective disputatio encoding for I.q82.a5 and PhysicalCosmology isolation for I.q81.a3."
-/

namespace FormalSumma.BlindA.I_Q79_Q83_DeHomine

open FormalSumma.Kernel

/-- Ontological status of a mental item within the psychology of `ST I, qq. 79-83`. -/
inductive StatusPsychologicus where
  | essentiaAnimae
  | potentiaAnimae
  | habitusNaturalis
  | actusAnimae
  deriving DecidableEq, Repr

/-- Mode of passivity distinguished in `ST I, q. 79, a. 2`. -/
inductive ModusPassionis where
  | cumCorruptioContrarii
  | receptioCumPrivatio
  | receptioPerfectiva
  deriving DecidableEq, Repr

/-- Mode of subordination between reason and sensitive appetite (`ST I, q. 81, a. 3`). -/
inductive ModusImperii where
  | despoticus
  | politicusEtRegalis
  deriving DecidableEq, Repr

/-- Kind of necessity considered for the will (`ST I, q. 82, a. 1-2`). -/
inductive GenusNecessitatisVoluntatis where
  | coactionis
  | naturalisFinis
  | exSuppositioneFinis
  deriving DecidableEq, Repr

/-- Causal priority mode between intellect and will (`ST I, q. 82, a. 4`). -/
inductive ModusMotionisVoluntatisEtIntellectus where
  | quoadSpecificationemObiecti
  | quoadExercitiumActus
  deriving DecidableEq, Repr

/-- Classification of a Scholastic disputatio reply (`I.q82.a5` non-bijective map). -/
inductive GenusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Formalization of the non-bijective disputatio structure of `ST I, q. 82, a. 5`
    (`3 OBJ, 1 SC, 2 RES | DirectResp:OBJ_3`). -/
structure DisputatioQ82A5 where
  obj1 : Prop
  obj2 : Prop
  obj3 : Prop
  sc1  : Prop
  res1 : Prop
  res2 : Prop
  res1_modus : GenusResponsionis
  res2_modus : GenusResponsionis
  obj3_modus : GenusResponsionis
  res1_ad_obj1 : res1 → obj1 → Prop
  res2_ad_obj2 : res2 → obj2 → Prop
  directRespondeo_ad_obj3 : sc1 → ¬ obj3

/-- Respects used in `QualifiedPred` comparisons across `ST I, qq. 79-83`. -/
inductive RespectusPsychologicus where
  | receptioPerfectiva
  | subRationePraeteriti
  | comparatioAdObiectumSuperius
  | comparatioAdObiectumInferius
  | resistentiaPropria
  | metaphoriceDictum
  deriving DecidableEq, Repr

/-- Semantic interface specifying the ontology and operations of `ST I, qq. 79-83` (*De Homine*). -/
structure SpecI_Q79_Q83_DeHomine (U : Type) where
  ontologia                  : OntologiaPrima U
  modalitas                  : OrdoModalis
  distinctio                 : DistinctioReEtRatione U

  -- Sorts / predicates identifying souls, powers, objects, phantasms, acts, habits
  estAnimaRationalis         : U → Prop
  estHomo                    : U → Prop
  estAnimalBrutum            : U → Prop
  estPotentia                : U → Prop
  estPotentiaCognitiva       : U → Prop
  estPotentiaAppetitiva      : U → Prop
  estHabitus                 : U → Prop
  estActus                   : U → Prop
  estFormaMaterialis         : U → Prop
  estPhantasma               : U → Prop
  estSpeciesIntelligibilis   : U → Prop
  estSpeciesSensibilis       : U → Prop
  estBonumUniversale         : U → Prop
  estBonumParticulare        : U → Prop
  estBonumSensibile          : U → Prop
  estBonumArduum             : U → Prop
  estFinisUltimus            : U → Prop
  estMediumAdFinem           : U → Prop
  estActusHumanusPartic      : U → Prop

  -- Designated faculties and psychological items
  statusPsych                : U → StatusPsychologicus
  intellectus                : U → U
  intellectusPossibilis      : U → U
  intellectusAgens           : U → U
  memoriaIntellectiva        : U → U
  memoriaSensitiva           : U → U
  ratio                      : U → U
  ratioSuperior              : U → U
  ratioInferior              : U → U
  intelligentia              : U → U
  intellectusSpeculativus    : U → U
  intellectusPracticus       : U → U
  synderesis                 : U → U
  conscientia                : U → U
  appetitusNaturalis         : U → U
  appetitusAnimalis          : U → U
  appetitusSensitivus        : U → U
  appetitusIntellectivus     : U → U
  sensualitas                : U → U
  concupiscibilis            : U → U
  irascibilis                : U → U
  voluntas                   : U → U
  liberumArbitrium           : U → U

  -- Relations among entities, faculties, objects, and acts
  inAnima                    : U → U → Prop
  idemEssentiae              : U → U → Prop
  potentiaPassiva            : QualifiedPred U RespectusPsychologicus
  estPotentiaActiva          : U → Prop
  abstrahitSpecies           : U → U → U → Prop
  inPotentiaAdIntelligibile  : U → Prop
  actuIntelligibilis         : U → Prop
  participatLumenSupernum    : U → Prop
  conservatSpecies           : U → U → Prop
  apprehenditPraeteritum     : QualifiedPred U RespectusPsychologicus
  ordinaturAdVerum           : U → Prop
  ordinaturAdOpus            : U → Prop
  principiaPracticaNaturalia : U → Prop
  applicatScientiamAdActum   : U → U → Prop
  inclinatAd                 : U → U → Prop
  sequiturApprehensionem     : U → Prop
  tenditInRemInSe            : U → Prop
  obiectumPropr              : U → U → Prop
  obeditRationi              : QualifiedPred U RespectusPsychologicus
  imperiumRationis           : U → U → ModusImperii
  appetiturNecessario        : U → U → GenusNecessitatisVoluntatis → Prop
  necessitasExcluditCoact    : U → Prop
  eminentior                 : QualifiedPred (U × U) RespectusPsychologicus
  movet                      : U → U → ModusMotionisVoluntatisEtIntellectus → Prop
  habetDivisionemIrascConc   : QualifiedPred U RespectusPsychologicus
  habetLiberumArbitrium      : U → Prop
  iudiciumCollativum         : U → Prop
  electioActus               : U → U → Prop
  supponitCognitionem        : U → Prop
  estEssentialiterAppetitiva : U → Prop
  disputatioQ82A5            : DisputatioQ82A5

  -- Explicit reference to Aristotle's / Aquinas's distinction regarding natural embodiment
  obedientiaCorporalisExigeOrganum : PhysicalCosmology → Prop

/-! ## Question 79: The Intellectual Powers (`I.q79.a1`–`I.q79.a13`) -/

/--
@provenance st_id="I.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "PotentiaAnimae", "EssentiaAnimae", "ActusPurus", "Esse"]
@english_summary "In God alone is intellect identical with essence; in every created rational soul, the intellect is a power distinct from the soul's essence."
-/
def thesis_I_q79_a1 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  (∀ d, S.ontologia.gradus d = GradusEntis.actusPurusDeus →
      S.idemEssentiae (S.intellectus d) d) ∧
  (∀ a, S.estAnimaRationalis a →
      S.ontologia.gradus a ≠ GradusEntis.actusPurusDeus →
      S.statusPsych (S.intellectus a) = StatusPsychologicus.potentiaAnimae ∧
      S.estPotentia (S.intellectus a) ∧
      ¬ S.idemEssentiae (S.intellectus a) a)

/--
@provenance st_id="I.q79.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "PotentiaPassiva", "Simpliciter", "SecundumQuid"]
@english_summary "The human intellect is a passive power secundum quid (by way of perfective reception from potency to act), not simpliciter by way of material corruption."
-/
def thesis_I_q79_a2 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.ontologia.gradus a ≠ GradusEntis.actusPurusDeus →
    S.inPotentiaAdIntelligibile (S.intellectusPossibilis a) ∧
    ¬ S.potentiaPassiva.simpliciter (S.intellectusPossibilis a) ∧
    S.potentiaPassiva.secundumQuid RespectusPsychologicus.receptioPerfectiva
      (S.intellectusPossibilis a)

/--
@provenance st_id="I.q79.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IntellectusAgens", "PotentiaActiva", "Phantasma", "SpeciesIntelligibilis"]
@english_summary "Because material forms are only potentially intelligible, there must be an active intellect that renders them actually intelligible by abstraction from phantasms."
-/
def thesis_I_q79_a3 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.estPotentiaActiva (S.intellectusAgens a) ∧
    ∀ p s, S.estPhantasma p → S.estSpeciesIntelligibilis s →
      ¬ S.actuIntelligibilis p →
      S.abstrahitSpecies (S.intellectusAgens a) p s ∧ S.actuIntelligibilis s

/--
@provenance st_id="I.q79.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IntellectusAgens", "Anima", "Participatio", "LumenSupernum"]
@english_summary "The active intellect is something within the human soul itself as a power participated from the superior uncreated intellect."
-/
def thesis_I_q79_a4 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.inAnima (S.intellectusAgens a) a ∧
    S.estPotentia (S.intellectusAgens a) ∧
    S.participatLumenSupernum (S.intellectusAgens a)

/--
@provenance st_id="I.q79.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IntellectusAgens", "MultiplicitasAnimarum", "UnusOmnium"]
@english_summary "The active intellect is not numerically one in all men, but is multiplied according to the multiplication of human souls."
-/
def thesis_I_q79_a5 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a b, S.estAnimaRationalis a → S.estAnimaRationalis b →
    a ≠ b → S.intellectusAgens a ≠ S.intellectusAgens b

/--
@provenance st_id="I.q79.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Memoria", "Intellectus", "SpeciesIntelligibilis", "SecundumQuid"]
@english_summary "Memory as the conservation of intelligible species belongs to the intellectual part; apprehending the past as past belongs properly to sense and only secundum quid to intellect."
-/
def thesis_I_q79_a6 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.inAnima (S.memoriaIntellectiva a) a ∧
    (∃ s, S.estSpeciesIntelligibilis s ∧ S.conservatSpecies (S.memoriaIntellectiva a) s) ∧
    ¬ S.apprehenditPraeteritum.simpliciter (S.memoriaIntellectiva a) ∧
    S.apprehenditPraeteritum.secundumQuid RespectusPsychologicus.subRationePraeteriti
      (S.memoriaIntellectiva a)

/--
@provenance st_id="I.q79.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["MemoriaIntellectiva", "IntellectusPossibilis", "IdemRe"]
@english_summary "Intellectual memory is not a power distinct from the passive intellect, because receiving and retaining intelligible species belong to the same power."
-/
def thesis_I_q79_a7 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.distinctio.idemRe (S.memoriaIntellectiva a) (S.intellectusPossibilis a)

/--
@provenance st_id="I.q79.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Intellectus", "IdemRe", "DifferensRatione"]
@english_summary "Reason and intellect are the same power in reality, differing conceptually as discursive movement differs from simple intellectual rest."
-/
def thesis_I_q79_a8 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.distinctio.idemRe (S.ratio a) (S.intellectus a) ∧
    S.distinctio.differensRatione (S.ratio a) (S.intellectus a)

/--
@provenance st_id="I.q79.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["RatioSuperior", "RatioInferior", "IdemRe", "DifferensRatione"]
@english_summary "Higher and lower reason are not distinct powers, but one and the same power distinguished conceptually by diverse offices and habits."
-/
def thesis_I_q79_a9 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.distinctio.idemRe (S.ratioSuperior a) (S.ratioInferior a) ∧
    S.distinctio.differensRatione (S.ratioSuperior a) (S.ratioInferior a)

/--
@provenance st_id="I.q79.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intelligentia", "Intellectus", "IdemRe"]
@english_summary "Intelligence is not a power distinct from the intellect, since it properly signifies the act of the intellect itself."
-/
def thesis_I_q79_a10 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.distinctio.idemRe (S.intelligentia a) (S.intellectus a) ∨
    S.statusPsych (S.intelligentia a) = StatusPsychologicus.actusAnimae

/--
@provenance st_id="I.q79.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IntellectusSpeculativus", "IntellectusPracticus", "IdemRe", "DifferensRatione"]
@english_summary "The speculative and practical intellects are not distinct powers, because ordering apprehension to truth alone or to action is accidental to the intellect's formal object."
-/
def thesis_I_q79_a11 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.ordinaturAdVerum (S.intellectusSpeculativus a) ∧
    S.ordinaturAdOpus (S.intellectusPracticus a) ∧
    S.distinctio.idemRe (S.intellectusSpeculativus a) (S.intellectusPracticus a) ∧
    S.distinctio.differensRatione (S.intellectusSpeculativus a) (S.intellectusPracticus a)

/--
@provenance st_id="I.q79.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Synderesis", "Habitus", "Potentia", "PrincipiaPractica"]
@english_summary "Synderesis is not a special power of the soul, but a natural habit of first practical principles."
-/
def thesis_I_q79_a12 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.statusPsych (S.synderesis a) = StatusPsychologicus.habitusNaturalis ∧
    S.estHabitus (S.synderesis a) ∧
    ¬ S.estPotentia (S.synderesis a) ∧
    S.principiaPracticaNaturalia (S.synderesis a)

/--
@provenance st_id="I.q79.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conscientia", "Actus", "Potentia", "ApplicatioScientiae"]
@english_summary "Conscience is not a power of the soul, but an act applying knowledge to a particular human deed."
-/
def thesis_I_q79_a13 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.statusPsych (S.conscientia a) = StatusPsychologicus.actusAnimae ∧
    S.estActus (S.conscientia a) ∧
    ¬ S.estPotentia (S.conscientia a) ∧
    ∀ act, S.estActusHumanusPartic act → S.applicatScientiamAdActum (S.conscientia a) act

/-! ## Question 80: The Appetitive Powers in General (`I.q80.a1`–`I.q80.a2`) -/

/--
@provenance st_id="I.q80.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Appetitus", "AppetitusAnimalis", "PotentiaAnimae", "PotentiaCognitiva"]
@english_summary "The elicited appetite is a special power of the soul distinct from cognitive powers, tending outward to the apprehended object in itself."
-/
def thesis_I_q80_a1 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.estPotentia (S.appetitusAnimalis a) ∧
    S.estPotentiaAppetitiva (S.appetitusAnimalis a) ∧
    ¬ S.estPotentiaCognitiva (S.appetitusAnimalis a) ∧
    S.sequiturApprehensionem (S.appetitusAnimalis a) ∧
    S.tenditInRemInSe (S.appetitusAnimalis a)

/--
@provenance st_id="I.q80.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AppetitusSensitivus", "AppetitusIntellectivus", "Voluntas", "BonumUniversale", "BonumParticulare"]
@english_summary "The sensitive and intellectual appetites are distinct powers because their formal objects differ: particular sensible good versus universal intelligible good."
-/
def thesis_I_q80_a2 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    ¬ S.distinctio.idemRe (S.appetitusSensitivus a) (S.appetitusIntellectivus a) ∧
    (∃ bs, S.estBonumSensibile bs ∧ S.obiectumPropr (S.appetitusSensitivus a) bs) ∧
    (∃ bu, S.estBonumUniversale bu ∧ S.obiectumPropr (S.appetitusIntellectivus a) bu)

/-! ## Question 81: The Power of Sensuality (`I.q81.a1`–`I.q81.a3`) -/

/--
@provenance st_id="I.q81.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Sensualitas", "PotentiaAppetitiva", "AppetitusSensitivus"]
@english_summary "Sensuality denotes solely the sensitive appetitive power, not sensitive cognition."
-/
def thesis_I_q81_a1 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.estPotentiaAppetitiva (S.sensualitas a) ∧
    ¬ S.estPotentiaCognitiva (S.sensualitas a) ∧
    S.distinctio.idemRe (S.sensualitas a) (S.appetitusSensitivus a)

/--
@provenance st_id="I.q81.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Irascibilis", "Concupiscibilis", "AppetitusSensitivus", "BonumArduum"]
@english_summary "The sensitive appetite is divided into two distinct powers: the concupiscible regarding simple sensible good and the irascible regarding the arduous good."
-/
def thesis_I_q81_a2 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.estPotentiaAppetitiva (S.concupiscibilis a) ∧
    S.estPotentiaAppetitiva (S.irascibilis a) ∧
    ¬ S.distinctio.idemRe (S.concupiscibilis a) (S.irascibilis a) ∧
    (∃ bs, S.estBonumSensibile bs ∧ S.obiectumPropr (S.concupiscibilis a) bs) ∧
    (∃ ba, S.estBonumArduum ba ∧ S.obiectumPropr (S.irascibilis a) ba)

/--
@provenance st_id="I.q81.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Irascibilis", "Concupiscibilis", "Ratio", "ImperiumPoliticum", "Simpliciter", "SecundumQuid"]
@english_summary "The irascible and concupiscible powers obey reason by a politic and royal (not despotic) rule, remaining physics-invariant under PhysicalCosmology substitution."
-/
def thesis_I_q81_a3 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) [C : PhysicalCosmology] : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.obeditRationi.simpliciter (S.concupiscibilis a) ∧
    S.obeditRationi.simpliciter (S.irascibilis a) ∧
    S.obeditRationi.secundumQuid RespectusPsychologicus.resistentiaPropria (S.concupiscibilis a) ∧
    S.obeditRationi.secundumQuid RespectusPsychologicus.resistentiaPropria (S.irascibilis a) ∧
    S.imperiumRationis (S.ratio a) (S.concupiscibilis a) = ModusImperii.politicusEtRegalis ∧
    S.imperiumRationis (S.ratio a) (S.irascibilis a) = ModusImperii.politicusEtRegalis ∧
    S.imperiumRationis (S.ratio a) (S.concupiscibilis a) ≠ ModusImperii.despoticus ∧
    (S.obedientiaCorporalisExigeOrganum C →
      S.imperiumRationis (S.ratio a) (S.irascibilis a) = ModusImperii.politicusEtRegalis)

/-! ## Question 82: The Will (`I.q82.a1`–`I.q82.a5`) -/

/--
@provenance st_id="I.q82.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "NecessitasNaturalis", "NecessitasCoactionis", "FinisUltimus"]
@english_summary "The will never suffers necessity of coercion, yet it adheres necessarily by natural necessity to the ultimate end."
-/
def thesis_I_q82_a1 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a f, S.estAnimaRationalis a → S.estFinisUltimus f →
    S.necessitasExcluditCoact (S.voluntas a) ∧
    ¬ S.appetiturNecessario (S.voluntas a) f GenusNecessitatisVoluntatis.coactionis ∧
    S.appetiturNecessario (S.voluntas a) f GenusNecessitatisVoluntatis.naturalisFinis

/--
@provenance st_id="I.q82.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Necessitas", "BonumParticulare", "FinisUltimus"]
@english_summary "The will does not desire of necessity whatever it desires; particular goods lacking a necessary connection to beatitude do not necessitate the will."
-/
def thesis_I_q82_a2 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    ∃ b, S.estBonumParticulare b ∧
      ¬ S.appetiturNecessario (S.voluntas a) b GenusNecessitatisVoluntatis.naturalisFinis ∧
      ¬ S.appetiturNecessario (S.voluntas a) b GenusNecessitatisVoluntatis.exSuppositioneFinis

/--
@provenance st_id="I.q82.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Intellectus", "Simpliciter", "SecundumQuid", "Eminentia"]
@english_summary "Simpliciter the intellect is higher than the will; secundum quid the will is higher when directed to an object nobler than the soul."
-/
def thesis_I_q82_a3 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.eminentior.simpliciter (S.intellectus a, S.voluntas a) ∧
    ¬ S.eminentior.simpliciter (S.voluntas a, S.intellectus a) ∧
    S.eminentior.secundumQuid RespectusPsychologicus.comparatioAdObiectumSuperius
      (S.voluntas a, S.intellectus a) ∧
    S.eminentior.secundumQuid RespectusPsychologicus.comparatioAdObiectumInferius
      (S.intellectus a, S.voluntas a)

/--
@provenance st_id="I.q82.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Intellectus", "Motus", "QuoadSpecificationem", "QuoadExercitium"]
@english_summary "The intellect moves the will by way of final specification (presenting its object), while the will moves the intellect by way of efficient exercise of its act."
-/
def thesis_I_q82_a4 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.movet (S.intellectus a) (S.voluntas a)
      ModusMotionisVoluntatisEtIntellectus.quoadSpecificationemObiecti ∧
    S.movet (S.voluntas a) (S.intellectus a)
      ModusMotionisVoluntatisEtIntellectus.quoadExercitiumActus

/--
@provenance st_id="I.q82.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Irascibilis", "Concupiscibilis", "BonumUniversale", "DisputatioNonBijectiva"]
@english_summary "Irascible and concupiscible parts are not distinguished in the will (simpliciter), because the will tends to the universal good; encodes the non-bijective 3 OBJ / 1 SC / 2 RES + DirectResp:OBJ_3 disputatio."
-/
def thesis_I_q82_a5 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  (∀ a, S.estAnimaRationalis a →
    ¬ S.habetDivisionemIrascConc.simpliciter (S.voluntas a) ∧
    S.habetDivisionemIrascConc.secundumQuid RespectusPsychologicus.metaphoriceDictum
      (S.voluntas a)) ∧
  S.disputatioQ82A5.res1_modus = GenusResponsionis.distinguishedSecundumQuid ∧
  S.disputatioQ82A5.res2_modus = GenusResponsionis.refutedPremise ∧
  S.disputatioQ82A5.obj3_modus = GenusResponsionis.directRespondeo ∧
  S.disputatioQ82A5.sc1 ∧
  (S.disputatioQ82A5.sc1 → ¬ S.disputatioQ82A5.obj3)

/-! ## Question 83: Free-Will (`I.q83.a1`–`I.q83.a4`) -/

/--
@provenance st_id="I.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "Homo", "IudiciumCollativum", "Voluntarium"]
@english_summary "Man has free-will because he acts from collative rational judgment over contingent goods, unlike brute animals driven by natural instinct."
-/
def thesis_I_q83_a1 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  (∀ h, S.estHomo h → S.iudiciumCollativum h ∧ S.habetLiberumArbitrium h) ∧
  (∀ b, S.estAnimalBrutum b → ¬ S.iudiciumCollativum b ∧ ¬ S.habetLiberumArbitrium b)

/--
@provenance st_id="I.q83.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "Potentia", "Habitus", "Actus"]
@english_summary "Free-will is a power of the soul, not an act nor a habit."
-/
def thesis_I_q83_a2 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.statusPsych (S.liberumArbitrium a) = StatusPsychologicus.potentiaAnimae ∧
    S.estPotentia (S.liberumArbitrium a) ∧
    ¬ S.estHabitus (S.liberumArbitrium a) ∧
    ¬ S.estActus (S.liberumArbitrium a)

/--
@provenance st_id="I.q83.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "PotentiaAppetitiva", "Electio", "Consilium"]
@english_summary "Free-will is essentially an appetitive power because its proper act is choice (electio), although it presupposes rational cognition."
-/
def thesis_I_q83_a3 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.estPotentiaAppetitiva (S.liberumArbitrium a) ∧
    S.estEssentialiterAppetitiva (S.liberumArbitrium a) ∧
    S.supponitCognitionem (S.liberumArbitrium a) ∧
    ∃ m, S.estMediumAdFinem m ∧ S.electioActus (S.liberumArbitrium a) m

/--
@provenance st_id="I.q83.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "Voluntas", "IdemRe", "DifferensRatione", "Electio"]
@english_summary "Free-will is not a power distinct from the will; they are really identical and differ conceptually as choosing means differs from willing the end."
-/
def thesis_I_q83_a4 (U : Type) (S : SpecI_Q79_Q83_DeHomine U) : Prop :=
  ∀ a, S.estAnimaRationalis a →
    S.distinctio.idemRe (S.liberumArbitrium a) (S.voluntas a) ∧
    S.distinctio.differensRatione (S.liberumArbitrium a) (S.voluntas a)

end FormalSumma.BlindA.I_Q79_Q83_DeHomine
