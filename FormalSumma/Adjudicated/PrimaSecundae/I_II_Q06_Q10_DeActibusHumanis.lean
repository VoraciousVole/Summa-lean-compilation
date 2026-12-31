import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis

/-!
@provenance st_id="I-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Motus", "Voluntarium", "Ratio", "Imperium", "Simpliciter", "SecundumQuid", "Accidens", "Circumstantia", "Gratia", "Ens", "Natura", "Substantia", "Conveniens", "SecundumSe", "BonumCommune", "PerAccidens", "CorpusCaeleste", "MateriaPrima", "PerSe", "Beatitudo", "Contingens"]
@english_summary "Wave-4 Tier-1 semantically deepened Adjudicated formalization of ST I-II, qq. 6-10 (I_II_Q06_Q10_DeActibusHumanis, 25 articles) over rich typed domain carriers, Kernel structures (OntologiaPrima, OrdoModalis, QualifiedPred, DistinctioReEtRatione), deductive implicit-premise bridges (bridge_ip_0061..bridge_ip_0065), complete negatively-guarded Disputatio edges across all 25 articles (with closed-enum non-bijective maps for I-II.q6.a8, I-II.q8.a1, I-II.q8.a3), and PhysicalCosmology invariance for I-II.q9.a5."
-/

namespace FormalSumma.Adjudicated.I_II_Q06_Q10_DeActibusHumanis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis

/-! ### Domain Distinctions & Reconciled Taxonomies -/

/-- Qualifying respects (`secundum quid`) separating Scholastic senses of `voluntarium` and `involuntarium` (`ST I-II, q. 6`). -/
inductive RespectusVoluntarii where
  | cognitioImperfectaFinis
  | abstracteSineCircumstantia
  | quoadActumIgnoratum
  | exConcupiscentia
  deriving DecidableEq, Repr

/-- Gradation of apprehension of the end (`ST I-II, q. 6, aa. 1-2`). -/
inductive GradusCognitionisFinis where
  | perfectaRatioFinis
  | imperfectaSensitiva
  | nullaCognitio
  deriving DecidableEq, Repr

/-- Threefold relation of ignorance to the act of the will (`ST I-II, q. 6, a. 8`). -/
inductive ModusIgnorantiae where
  | concomitans
  | consequens
  | antecedens
  deriving DecidableEq, Repr

/-- Classical eightfold enumeration of circumstances (`ST I-II, q. 7, a. 3`, Ethics III harmonized with Cicero). -/
inductive CircumstantiaSpecies where
  | quis
  | quid
  | circaQuid
  | ubi
  | quibusAuxiliis
  | cur
  | quomodo
  | quando
  deriving DecidableEq, Repr

/-- Structural 7-seat classification of circumstances relative to the act, its causes, or its effect (`ST I-II, q. 7, a. 3`). -/
inductive SedesCircumstantiae where
  | mensura
  | qualitas
  | finalis
  | materialisObiectum
  | efficiensPrincipalis
  | instrumentalis
  | effectusActus
  deriving DecidableEq, Repr

/-- Pure total 7-seat classifier for `ST I-II, q. 7, a. 3`. -/
def sedesCircumstantiae : CircumstantiaSpecies → SedesCircumstantiae
  | .quando         => .mensura
  | .ubi            => .mensura
  | .quomodo        => .qualitas
  | .cur            => .finalis
  | .circaQuid      => .materialisObiectum
  | .quis           => .efficiensPrincipalis
  | .quibusAuxiliis => .instrumentalis
  | .quid           => .effectusActus

/-- Folding of `circaQuid` into `quid`, reconciling Aristotle's eightfold list with Tully's sevenfold rhetorical list (`De Inventione`). -/
def inIndiceTulliano : CircumstantiaSpecies → CircumstantiaSpecies
  | .circaQuid => .quid
  | s          => s

/-- Indicator for the seven circumstances enumerated outside the substance (`quid`) in *Ethics* III. -/
def enumerataInEthicaIII : CircumstantiaSpecies → Bool
  | .quid => false
  | _     => true

/-- Priority rank of circumstances (`ST I-II, q. 7, a. 4`): `cur` (0) > `circaQuid` (1) > remaining (2). -/
def rankCircumstantiae : CircumstantiaSpecies → Nat
  | .cur       => 0
  | .circaQuid => 1
  | _          => 2

/-- Strict priority relation among circumstances induced by `rankCircumstantiae`. -/
def priorCircumstantia (s₁ s₂ : CircumstantiaSpecies) : Prop :=
  rankCircumstantiae s₁ < rankCircumstantiae s₂

instance (s₁ s₂ : CircumstantiaSpecies) : Decidable (priorCircumstantia s₁ s₂) :=
  inferInstanceAs (Decidable (rankCircumstantiae s₁ < rankCircumstantiae s₂))

/-- Structural harmonization theorem verifying `ST I-II, q. 7, a. 3` (*Ethics* III and Tully's *De Inventione*). -/
theorem sedes_et_tullius_harmonia :
    sedesCircumstantiae .quando = .mensura ∧
    sedesCircumstantiae .ubi = .mensura ∧
    sedesCircumstantiae .quomodo = .qualitas ∧
    sedesCircumstantiae .cur = .finalis ∧
    sedesCircumstantiae .circaQuid = .materialisObiectum ∧
    sedesCircumstantiae .quis = .efficiensPrincipalis ∧
    sedesCircumstantiae .quibusAuxiliis = .instrumentalis ∧
    sedesCircumstantiae .quid = .effectusActus ∧
    inIndiceTulliano .circaQuid = inIndiceTulliano .quid ∧
    (∀ s : CircumstantiaSpecies, s ≠ .quid → enumerataInEthicaIII s = true) := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, ?_⟩
  intro s hs
  cases s with
  | quid => exact absurd rfl hs
  | _    => rfl

/-- Strict priority ordering theorem verifying `ST I-II, q. 7, a. 4` (`cur` first, `circaQuid` second, irreflexive). -/
theorem prioritas_cur_circaQuid :
    (∀ s : CircumstantiaSpecies, ¬ priorCircumstantia s s) ∧
    priorCircumstantia .cur .circaQuid ∧
    (∀ s : CircumstantiaSpecies, s ≠ .cur → priorCircumstantia .cur s) ∧
    (∀ s : CircumstantiaSpecies, s ≠ .cur → s ≠ .circaQuid → priorCircumstantia .circaQuid s) := by
  refine ⟨?_, by decide, ?_, ?_⟩
  · intro s; cases s <;> decide
  · intro s hs
    cases s with
    | cur => exact absurd rfl hs
    | _   => decide
  · intro s hcur hcirca
    cases s with
    | cur       => exact absurd rfl hcur
    | circaQuid => exact absurd rfl hcirca
    | _         => decide

/-- Twofold mode in which a power of the soul is moved (`ST I-II, q. 9, a. 1`). -/
inductive ModusMotionisVoluntatis where
  | quoadExercitium
  | quoadSpecificationem
  deriving DecidableEq, Repr

/-- Ontological grade of good presented in an object of volition (`ST I-II, q. 10, aa. 1-2`). -/
inductive GradusBoniObiecti where
  | bonumUniversaleExOmniParte
  | bonumParticulareDeficiens
  | malumApparensSubSpecieBoni
  deriving DecidableEq, Repr

/-! ### Complete Negatively-Guarded Disputatio Architecture Across All 25 Articles -/

/-- Enumeration of all 25 articles of `ST I-II, qq. 6-10`. -/
inductive ArticulusQ06Q10 where
  | q6_a1 | q6_a2 | q6_a3 | q6_a4 | q6_a5 | q6_a6 | q6_a7 | q6_a8
  | q7_a1 | q7_a2 | q7_a3 | q7_a4
  | q8_a1 | q8_a2 | q8_a3
  | q9_a1 | q9_a2 | q9_a3 | q9_a4 | q9_a5 | q9_a6
  | q10_a1 | q10_a2 | q10_a3 | q10_a4
  deriving DecidableEq, Repr

/-- Classification of Disputatio reply edges. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  | directRespondeoDischarge
  deriving DecidableEq, Repr

/-- Whether an article uses a standard bijective 1-to-1 reply schedule or one of the three non-bijective graphs. -/
def estArticulusBijectivus : ArticulusQ06Q10 → Bool
  | .q6_a8 => false
  | .q8_a1 => false
  | .q8_a3 => false
  | _      => true

/-- Closed objection enum for `I-II.q6.a8` (3 OBJ, 1 SC, 0 RES, direct `respondeo` discharge of `OBJ_1..OBJ_3`). -/
inductive ObjQ6A8 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Closed `sed contra` enum for `I-II.q6.a8` (1 SC). -/
inductive ScQ6A8 where
  | sc1
  deriving DecidableEq, Repr

/-- Closed separate-reply enum for `I-II.q6.a8` (0 separate replies). -/
inductive ResQ6A8 : Type where

/-- Canonical direct-`respondeo` discharge table for `I-II.q6.a8`. -/
def canonicalDirectRespQ6A8 : ObjQ6A8 → Option (ModusIgnorantiae × ModusResponsionis)
  | .obj1 => some (.concomitans, .directRespondeoDischarge)
  | .obj2 => some (.consequens, .directRespondeoDischarge)
  | .obj3 => some (.antecedens, .directRespondeoDischarge)

/-- Closed objection enum for `I-II.q8.a1` (3 OBJ, 1 SC, 3 RES). -/
inductive ObjQ8A1 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Closed reply enum for `I-II.q8.a1` (`RES_2` refutes `OBJ_1`, `OBJ_2`, and `OBJ_3`). -/
inductive ResQ8A1 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Canonical Option-valued non-bijective reply map for `I-II.q8.a1`. -/
def canonicalMappaQ8A1 : ResQ8A1 → ObjQ8A1 → Option ModusResponsionis
  | .res1, .obj1 => some .refutedPremise
  | .res2, .obj1 => some .refutedPremise
  | .res2, .obj2 => some .refutedPremise
  | .res2, .obj3 => some .refutedPremise
  | .res3, .obj3 => some .refutedPremise
  | _,     _     => none

/-- Closed target node enum for `I-II.q8.a3` (3 OBJ + 1 SC). -/
inductive TargetQ8A3 where
  | obj1
  | obj2
  | obj3
  | sc1
  deriving DecidableEq, Repr

/-- Closed 4-reply enum for `I-II.q8.a3` (`RES_4 -> SC_1: qualifiedSedContra`). -/
inductive ResQ8A3 where
  | res1
  | res2
  | res3
  | res4
  deriving DecidableEq, Repr

/-- Canonical Option-valued 4-reply non-bijective map for `I-II.q8.a3`. -/
def canonicalMappaQ8A3 : ResQ8A3 → TargetQ8A3 → Option ModusResponsionis
  | .res1, .obj1 => some .refutedPremise
  | .res2, .obj2 => some .refutedPremise
  | .res3, .obj3 => some .refutedPremise
  | .res4, .sc1  => some .qualifiedSedContra
  | _,     _     => none

/-! ### Semantically Deepened Typed State Record (`I_II_Q06_Q10_DeActibusHumanisState`) -/

/--
@provenance st_id="I-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Circumstantia", "Motus", "Ratio", "Natura", "Beatitudo", "Contingens"]
@english_summary "Richly typed domain state for ST I-II, qq. 6-10 over explicit metaphysical and psychological carriers, Kernel structures (OntologiaPrima, OrdoModalis, QualifiedPred, DistinctioReEtRatione), typed classifiers, negatively-guarded Disputatio maps across all 25 articles, and isolated implicit premises (IP-0061..IP-0065)."
-/
structure I_II_Q06_Q10_DeActibusHumanisState where
  -- Rich domain carriers
  Entitas           : Type
  Agens             : Type
  Voluntas          : Type
  Actus             : Type
  Obiectum          : Type
  CircumstantiaInst : Type
  -- Core Kernel structures & isolated implicit premises
  ontologia                   : OntologiaPrima Entitas
  ordoModalis                 : OrdoModalis
  ip                          : ImplicitPremisesI_II_Q06_Q10_DeActibusHumanis
  voluntariumQual             : QualifiedPred Actus RespectusVoluntarii
  involuntariumQual           : QualifiedPred Actus RespectusVoluntarii
  distinctioMotionisVoluntatis : DistinctioReEtRatione Obiectum
  -- Rich typed structural functions & classifiers
  agensEntitas                           : Agens → Entitas
  statusViae                             : Agens → StatusViae
  voluntasAgentis                        : Agens → Voluntas
  intellectusAgentis                     : Agens → Entitas
  appetitusSensitivusAgentis             : Agens → Entitas
  agensActus                             : Actus → Entitas
  genusActus                             : Actus → GenusActus
  principiumIntrinsecum                  : Actus → Bool
  cognitioFinis                          : Actus → GradusCognitionisFinis
  habetActumInteriorem                   : Actus → Bool
  estOmissioAbsqueActu                   : Actus → Bool
  potestAgere                            : Actus → Bool
  debetAgere                             : Actus → Bool
  modusVoluntariiCausalitas              : Actus → Option CausalitasModus
  modusIgnorantiae                       : Actus → Option ModusIgnorantiae
  ligatTotaliterRationem                 : Actus → Bool
  circumstantiaEntitas                   : CircumstantiaInst → Entitas
  speciesCircumstantiae                  : CircumstantiaInst → CircumstantiaSpecies
  attingitActumExtraSubstantiam          : CircumstantiaInst → Actus → Bool
  pertinetAdBeatitudinemBonitatemMeritum : CircumstantiaInst → Bool × Bool × Bool
  datSpeciemMoralemExFine                : CircumstantiaInst → Bool
  estObiectumMateriaActus                : CircumstantiaInst → Bool
  movensObiecti                          : Obiectum → Entitas
  naturaBoniObiecti                      : Obiectum → GradusBoniObiecti
  ordinaturMediumAdFinem                 : Obiectum → Obiectum → Bool
  obiectumPotentiaeVoluntatis            : Voluntas → Obiectum → Bool
  inclinatioNaturalisAdBonumInCommuni    : Voluntas → Obiectum → Bool
  movetVoluntasPotentiamExercitio        : Voluntas → Entitas → Bool
  incipitVelleExPotentia                 : Voluntas → Bool
  principiumExteriusExercitii            : Voluntas → Entitas
  conservatNaturamVoluntatis             : Entitas → Voluntas → Bool
  -- Typed Disputatio edge maps across all 25 articles
  directRespQ6A8           : ObjQ6A8 → Option (ModusIgnorantiae × ModusResponsionis)
  adReplyQ6A8              : ResQ6A8 → ObjQ6A8 → Option ModusResponsionis
  mappaDisputatioQ8A1      : ResQ8A1 → ObjQ8A1 → Option ModusResponsionis
  mappaDisputatioQ8A3      : ResQ8A3 → TargetQ8A3 → Option ModusResponsionis
  mappaDisputatioOrdinaria : ArticulusQ06Q10 → Nat → Nat → Option ModusResponsionis
  -- Domain predicates & causal relations
  actusVoluntatisElicitus          : Voluntas → Actus → Prop
  actusVoluntatisImperatus         : Voluntas → Actus → Prop
  patiturViolentiam                : Voluntas → Actus → Prop
  exViolentia                      : Actus → Prop
  exMetu                           : Actus → Prop
  exConcupiscentia                 : Actus → Prop
  habetUsumRationis                : Actus → Prop
  augetVoluntarium                 : Actus → Prop
  nonVoluntarium                   : Actus → Prop
  voluntariaIgnorantia             : Actus → Prop
  causaActusNonAliterFacturi       : Actus → Prop
  vultObiectum                     : Actus → Obiectum → Prop
  apprehenditurSubRationeBoni      : Obiectum → Prop
  bonumVerum                       : Obiectum → Prop
  bonumApparens                    : Obiectum → Prop
  subRationeMaliPerSe              : Actus → Obiectum → Prop
  vultFinemPropterQuem             : Obiectum → Prop
  vultMediumUtAdFinem              : Obiectum → Prop
  actusPropriusVoluntatisCircaFinem : Voluntas → Obiectum → Prop
  electioCircaMedia                : Voluntas → Obiectum → Prop
  tenditAdActu                     : Actus → Obiectum → Prop
  potentiaImmaterialis             : Voluntas → Prop
  ensCorporeum                     : Entitas → Prop
  corpusCaeleste                   : Entitas → Prop
  movetDirecte                     : Entitas → Voluntas → Prop
  movetSecundumModum               : Entitas → Voluntas → ModusMotionisVoluntatis → Prop
  movetPerModumCausalitatis        : Entitas → Voluntas → CausalitasModus → Prop
  necessitatVoluntatem             : Entitas → Voluntas → Prop
  movetPerAccidensViaCorpusEtSensum : Entitas → Voluntas → Prop
  movetSeipsamRespectu             : Voluntas → Obiectum → Obiectum → Prop
  movetInteriusVoluntatemExercitio : Entitas → Voluntas → Prop
  actualiterConsideratur           : Agens → Obiectum → Prop
  movetEfficaciterContingenter     : Entitas → Voluntas → Actus → Prop
  -- Preserved external contract field for FormalSumma/PhysicsInvariance.lean
  q9a5_celestial_body_only_per_accidens_via_body_and_sense : Prop

/-! ### Question-Level & Disputatio Axiomatizations (`RespondeoBody`) -/

/-- Negatively-guarded standard bijective Disputatio invariant for an unflagged article in `ST I-II, qq. 6-10`. -/
def DisputatioBijectivaArticuli (M : I_II_Q06_Q10_DeActibusHumanisState) (art : ArticulusQ06Q10) : Prop :=
  estArticulusBijectivus art = true ∧
  (∀ n : Nat, n < 3 → (M.mappaDisputatioOrdinaria art n n).isSome = true) ∧
  (∀ r o : Nat, r ≠ o → M.mappaDisputatioOrdinaria art r o = none)

/-- Doctrinal clauses for `ST I-II, q. 6` (*De voluntario et involuntario*, 8 articles). -/
def RespondeoQ6 (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  -- q6.a1: intrinsic principle + perfect knowledge of end -> voluntarium simpliciter & actusHumanus
  ((∀ a, M.estOmissioAbsqueActu a = false → M.principiumIntrinsecum a = true →
      M.cognitioFinis a = .perfectaRatioFinis → M.habetUsumRationis a →
      M.modusIgnorantiae a = none →
      M.voluntariumQual.simpliciter a ∧ M.genusActus a = .actusHumanus) ∧
   (∀ a, M.voluntariumQual.simpliciter a → M.estOmissioAbsqueActu a = false →
      M.principiumIntrinsecum a = true ∧ M.cognitioFinis a = .perfectaRatioFinis) ∧
   (∃ a, M.estOmissioAbsqueActu a = false ∧ M.voluntariumQual.simpliciter a ∧
      M.genusActus a = .actusHumanus ∧
      M.ontologia.gradus (M.agensActus a) = .substantiaCompositaRationalis)) ∧
  -- q6.a2: irrational brutes lack perfect ratio finis & simpliciter, have voluntarium secundum quid
  ((∀ a, M.ontologia.gradus (M.agensActus a) = .substantiaCorporeaBruta →
      M.cognitioFinis a ≠ .perfectaRatioFinis ∧ ¬ M.voluntariumQual.simpliciter a) ∧
   (∀ a, M.ontologia.gradus (M.agensActus a) = .substantiaCorporeaBruta →
      M.cognitioFinis a = .imperfectaSensitiva →
      M.voluntariumQual.secundumQuid .cognitioImperfectaFinis a) ∧
   (∃ a, M.ontologia.gradus (M.agensActus a) = .substantiaCorporeaBruta ∧
      M.cognitioFinis a = .imperfectaSensitiva)) ∧
  -- q6.a3: direct voluntariness requires interior act; omission without act indirectly voluntary iff able & obliged
  ((∀ a, M.modusVoluntariiCausalitas a = some .perSe → M.habetActumInteriorem a = true) ∧
   (∀ a, M.estOmissioAbsqueActu a = true →
      M.habetActumInteriorem a = false ∧ M.modusVoluntariiCausalitas a ≠ some .perSe ∧
      (M.voluntariumQual.simpliciter a ↔ (M.potestAgere a = true ∧ M.debetAgere a = true)) ∧
      ((M.potestAgere a = true ∧ M.debetAgere a = true) ↔
        M.modusVoluntariiCausalitas a = some .perAccidens)) ∧
   (∃ a, M.estOmissioAbsqueActu a = true ∧ M.potestAgere a = true ∧ M.debetAgere a = true) ∧
   (∃ a, M.estOmissioAbsqueActu a = true ∧ ¬ (M.potestAgere a = true ∧ M.debetAgere a = true))) ∧
  -- q6.a4: modal impossibility of violence on elicited acts; modal possibility on commanded acts (retaining w)
  ((∀ w a, M.actusVoluntatisElicitus w a →
      ¬ M.patiturViolentiam w a ∧ ¬ M.ordoModalis.possibile (M.patiturViolentiam w a)) ∧
   (∀ w a, ¬ (M.actusVoluntatisElicitus w a ∧ M.actusVoluntatisImperatus w a)) ∧
   (∃ w a, M.actusVoluntatisElicitus w a) ∧
   (∃ w a, M.actusVoluntatisImperatus w a ∧ M.ordoModalis.possibile (M.patiturViolentiam w a))) ∧
  -- q6.a5: violence proceeds extrinsically and causes involuntarium simpliciter
  ((∀ a, M.exViolentia a →
      M.principiumIntrinsecum a = false ∧
      M.involuntariumQual.simpliciter a ∧ ¬ M.voluntariumQual.simpliciter a) ∧
   (∃ a, M.exViolentia a)) ∧
  -- q6.a6: fear is not violence; voluntary simpliciter here-and-now, involuntary secundum quid abstractly
  ((∀ a, M.exMetu a →
      ¬ M.exViolentia a ∧
      M.voluntariumQual.simpliciter a ∧
      ¬ M.involuntariumQual.simpliciter a ∧
      M.involuntariumQual.secundumQuid .abstracteSineCircumstantia a) ∧
   (∃ a, M.exMetu a)) ∧
  -- q6.a7: concupiscence with habetUsumRationis increases voluntariness; removing reason shifts outside actusHumanus
  ((∀ a, M.exConcupiscentia a → M.habetUsumRationis a →
      M.voluntariumQual.simpliciter a ∧
      M.augetVoluntarium a ∧
      M.voluntariumQual.secundumQuid .exConcupiscentia a ∧
      ¬ M.involuntariumQual.simpliciter a ∧
      ¬ M.involuntariumQual.secundumQuid .abstracteSineCircumstantia a) ∧
   (∀ a, M.exConcupiscentia a → ¬ M.habetUsumRationis a →
      M.genusActus a ≠ .actusHumanus ∧
      ¬ M.voluntariumQual.simpliciter a ∧
      ¬ M.involuntariumQual.simpliciter a) ∧
   (∃ a, M.exConcupiscentia a ∧ M.habetUsumRationis a) ∧
   (∃ a, M.exConcupiscentia a ∧ ¬ M.habetUsumRationis a)) ∧
  -- q6.a8: concomitant -> nonVoluntarium; consequent -> voluntary in cause & secundumQuid; guarded antecedent -> involuntary simpliciter
  ((∀ a, M.modusIgnorantiae a = some .concomitans →
      M.nonVoluntarium a ∧ ¬ M.involuntariumQual.simpliciter a ∧ ¬ M.voluntariumQual.simpliciter a) ∧
   (∀ a, M.modusIgnorantiae a = some .consequens → M.voluntariaIgnorantia a →
      M.voluntariumQual.simpliciter a ∧
      M.involuntariumQual.secundumQuid .quoadActumIgnoratum a ∧
      ¬ M.involuntariumQual.simpliciter a) ∧
   (∀ a, M.modusIgnorantiae a = some .antecedens →
      (¬ M.voluntariaIgnorantia a ∧ M.causaActusNonAliterFacturi a) →
      (M.involuntariumQual.simpliciter a ∧ ¬ M.voluntariumQual.simpliciter a)) ∧
   (∃ a, M.modusIgnorantiae a = some .concomitans) ∧
   (∃ a, M.modusIgnorantiae a = some .consequens ∧ M.voluntariaIgnorantia a) ∧
   (∃ a, M.modusIgnorantiae a = some .antecedens ∧
      ¬ M.voluntariaIgnorantia a ∧ M.causaActusNonAliterFacturi a))

/-- Doctrinal clauses for `ST I-II, q. 7` (*De circumstantiis humanorum actuum*, 4 articles). -/
def RespondeoQ7 (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  -- q7.a1: circumstance as accidensInhaerens outside act-substance yet touching actusHumanus
  ((∀ c, M.ontologia.gradus (M.circumstantiaEntitas c) = .accidensInhaerens) ∧
   (∃ c a, M.genusActus a = .actusHumanus ∧ M.attingitActumExtraSubstantiam c a = true)) ∧
  -- q7.a2: theologian considers circumstances on three grounds (beatitude, goodness/malice, merit)
  (∃ c, M.pertinetAdBeatitudinemBonitatemMeritum c = (true, true, true)) ∧
  -- q7.a3: 8 circumstances cover all 7 seats and harmonize with Tully's 7-item folding
  ((∀ s : CircumstantiaSpecies, ∃ c, M.speciesCircumstantiae c = s) ∧
   inIndiceTulliano .circaQuid = inIndiceTulliano .quid) ∧
  -- q7.a4: cur is most principal (end giving moral species), circaQuid secondarily principal (object/matter)
  ((∀ c, M.datSpeciemMoralemExFine c = true ↔ M.speciesCircumstantiae c = .cur) ∧
   (∀ c, M.estObiectumMateriaActus c = true ↔ M.speciesCircumstantiae c = .circaQuid) ∧
   (∀ c₁ c₂, M.datSpeciemMoralemExFine c₁ = true → M.datSpeciemMoralemExFine c₂ = false →
      priorCircumstantia (M.speciesCircumstantiae c₁) (M.speciesCircumstantiae c₂)) ∧
   (∀ c₁ c₂, M.estObiectumMateriaActus c₁ = true →
      M.datSpeciemMoralemExFine c₂ = false → M.estObiectumMateriaActus c₂ = false →
      priorCircumstantia (M.speciesCircumstantiae c₁) (M.speciesCircumstantiae c₂)))

/-- Doctrinal clauses for `ST I-II, q. 8` (*De voluntate, quorum sit*, 3 articles). -/
def RespondeoQ8 (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  -- q8.a1: formal object apprehended sub ratione boni (true or apparent good), excluding evil per se
  ((∀ a o, M.vultObiectum a o →
      M.apprehenditurSubRationeBoni o ∧
      (M.bonumVerum o ∨ M.bonumApparens o) ∧
      ¬ M.subRationeMaliPerSe a o) ∧
   (∀ o, M.apprehenditurSubRationeBoni o ↔ (M.bonumVerum o ∨ M.bonumApparens o)) ∧
   (∃ a o, M.vultObiectum a o ∧ M.bonumVerum o) ∧
   (∃ a o, M.vultObiectum a o ∧ M.bonumApparens o ∧ ¬ M.bonumVerum o)) ∧
  -- q8.a2: will as power extends to end and means; proper act regards end, electio regards means
  ((∀ w o, (M.vultFinemPropterQuem o ∨ M.vultMediumUtAdFinem o) →
      M.obiectumPotentiaeVoluntatis w o = true) ∧
   (∀ w o, M.actusPropriusVoluntatisCircaFinem w o → M.vultFinemPropterQuem o) ∧
   (∀ w m, M.electioCircaMedia w m → M.vultMediumUtAdFinem m) ∧
   (∃ w f m, M.actusPropriusVoluntatisCircaFinem w f ∧ M.electioCircaMedia w m ∧ f ≠ m)) ∧
  -- q8.a3: end without means possible; means qua means presupposes end; single-act existential for means-for-end
  ((∃ a f, M.vultFinemPropterQuem f ∧ M.tenditAdActu a f ∧
      ∀ m, M.vultMediumUtAdFinem m → ¬ M.tenditAdActu a m) ∧
   (∀ m, M.vultMediumUtAdFinem m →
      ∃ f, M.vultFinemPropterQuem f ∧ M.ordinaturMediumAdFinem m f = true) ∧
   (∃ f m, f ≠ m ∧ M.vultFinemPropterQuem f ∧ M.vultMediumUtAdFinem m ∧
      M.ordinaturMediumAdFinem m f = true ∧
      ∃ a, M.tenditAdActu a f ∧ M.tenditAdActu a m))

/-- Doctrinal clauses for `ST I-II, q. 9` (*De motivo voluntatis*, 6 articles, with `PhysicalCosmology` gating for `q9.a5`). -/
def RespondeoQ9 (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  -- q9.a1: intellect moves will quoadSpecificationem (never quoadExercitium); will moves intellect quoadExercitium
  ((∀ ag, M.movetSecundumModum (M.intellectusAgentis ag) (M.voluntasAgentis ag) .quoadSpecificationem ∧
      ¬ M.movetSecundumModum (M.intellectusAgentis ag) (M.voluntasAgentis ag) .quoadExercitium) ∧
   (∀ ag, M.movetVoluntasPotentiamExercitio (M.voluntasAgentis ag) (M.intellectusAgentis ag) = true)) ∧
  -- q9.a2: sensitive appetite not direct/perSe/exercitium; moves indirectly perAccidens ex parte obiecti (conveniens)
  ((∀ ag, ¬ M.movetDirecte (M.appetitusSensitivusAgentis ag) (M.voluntasAgentis ag) ∧
      ¬ M.movetPerModumCausalitatis (M.appetitusSensitivusAgentis ag) (M.voluntasAgentis ag) .perSe ∧
      ¬ M.movetSecundumModum (M.appetitusSensitivusAgentis ag) (M.voluntasAgentis ag) .quoadExercitium) ∧
   (∃ ag, M.movetPerModumCausalitatis (M.appetitusSensitivusAgentis ag) (M.voluntasAgentis ag) .perAccidens ∧
      M.ordoModalis.conveniens
        (M.movetSecundumModum (M.appetitusSensitivusAgentis ag) (M.voluntasAgentis ag) .quoadSpecificationem))) ∧
  -- q9.a3: no self-motion secundum idem; self-motion toward means through prior volition of end and consilium
  ((∀ w x, ¬ M.movetSeipsamRespectu w x x) ∧
   (∀ w f m, M.movetSeipsamRespectu w f m →
      ¬ M.distinctioMotionisVoluntatis.idemRe f m ∧
      M.distinctioMotionisVoluntatis.differensRatione f m ∧
      M.vultFinemPropterQuem f ∧ M.vultMediumUtAdFinem m ∧ M.ordinaturMediumAdFinem m f = true) ∧
   (∃ w f m, M.movetSeipsamRespectu w f m)) ∧
  -- q9.a4: created will begins to will from passive potency -> exterior principle quoad exercitium required
  ((∀ ag, M.ontologia.habetPotentiamPass (M.agensEntitas ag) ∧
      M.incipitVelleExPotentia (M.voluntasAgentis ag) = true ∧
      M.principiumExteriusExercitii (M.voluntasAgentis ag) ≠ M.agensEntitas ag ∧
      M.movetSecundumModum (M.principiumExteriusExercitii (M.voluntasAgentis ag))
        (M.voluntasAgentis ag) .quoadExercitium)) ∧
  -- q9.a5: corporeal celestial body vs immaterial will (invariant denials + PhysicalCosmology-gated per accidens)
  ((∀ w, M.potentiaImmaterialis w) ∧
   (∀ c, M.corpusCaeleste c → M.ensCorporeum c) ∧
   (∃ c w, M.corpusCaeleste c ∧ M.ensCorporeum c ∧ M.potentiaImmaterialis w) ∧
   (∀ c w, M.ensCorporeum c → M.potentiaImmaterialis w →
      ¬ M.movetDirecte c w ∧
      ¬ M.movetSecundumModum c w .quoadExercitium ∧
      ¬ M.movetSecundumModum c w .quoadSpecificationem ∧
      ¬ M.necessitatVoluntatem c w) ∧
   (∀ C : PhysicalCosmology,
      (C.motusOrbiumCaelestium ∨ C.corpusCaelesteIncorruptibile) →
      M.q9a5_celestial_body_only_per_accidens_via_body_and_sense ∧
      (∃ c w, M.corpusCaeleste c ∧ M.movetPerAccidensViaCorpusEtSensum c w))) ∧
  -- q9.a6: only God (ActusPurus) moves the will interiorly as exterior mover quoad exercitium; no creature can
  ((∃ g, M.ontologia.gradus g = .actusPurusDeus ∧
      ∀ w, M.movetInteriusVoluntatemExercitio g w) ∧
   (∀ e w, M.movetInteriusVoluntatemExercitio e w → M.ontologia.gradus e = .actusPurusDeus) ∧
   (∃ cr, M.ontologia.gradus cr ≠ .actusPurusDeus ∧
      ∀ w, ¬ M.movetInteriusVoluntatemExercitio cr w))

/-- Doctrinal clauses for `ST I-II, q. 10` (*De modo quo voluntas movetur*, 4 articles). -/
def RespondeoQ10 (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  -- q10.a1: natural motion of will to bonum in communi / beatitudo without violence
  ((∀ w, ∃ o, M.naturaBoniObiecti o = .bonumUniversaleExOmniParte ∧
      M.inclinatioNaturalisAdBonumInCommuni w o = true) ∧
   (∀ w a, M.actusVoluntatisElicitus w a → ¬ M.patiturViolentiam w a)) ∧
  -- q10.a2: agent-indexed statusViae, actualiterConsideratur suppositional specification necessity, no absolute necessity for particular goods
  ((∀ ag o, M.statusViae ag = .inVia →
      ¬ M.ordoModalis.necessariumAbsolute
          (M.movetSecundumModum (M.movensObiecti o) (M.voluntasAgentis ag) .quoadExercitium) ∧
      ¬ M.necessitatVoluntatem (M.movensObiecti o) (M.voluntasAgentis ag)) ∧
   (∀ ag o, M.naturaBoniObiecti o = .bonumUniversaleExOmniParte →
      M.actualiterConsideratur ag o →
      M.ordoModalis.necessariumExSuppositione
        (M.movetSecundumModum (M.movensObiecti o) (M.voluntasAgentis ag) .quoadSpecificationem)) ∧
   (∀ ag o, M.statusViae ag = .inVia →
      M.naturaBoniObiecti o = .bonumParticulareDeficiens →
      ¬ M.ordoModalis.necessariumAbsolute
          (M.movetSecundumModum (M.movensObiecti o) (M.voluntasAgentis ag) .quoadSpecificationem) ∧
      ¬ M.ordoModalis.necessariumExSuppositione
          (M.movetSecundumModum (M.movensObiecti o) (M.voluntasAgentis ag) .quoadSpecificationem)) ∧
   (∃ ag o, M.naturaBoniObiecti o = .bonumUniversaleExOmniParte ∧ M.actualiterConsideratur ag o) ∧
   (∃ ag o, M.statusViae ag = .inVia ∧ M.naturaBoniObiecti o = .bonumParticulareDeficiens)) ∧
  -- q10.a3: lower appetite imposes no necessity while reason remains; total binding of reason shifts act to actusHominis
  ((∀ ag a, M.habetUsumRationis a →
      M.ligatTotaliterRationem a = false ∧
      ¬ M.necessitatVoluntatem (M.appetitusSensitivusAgentis ag) (M.voluntasAgentis ag) ∧
      ¬ M.ordoModalis.necessariumAbsolute
          (M.movetPerModumCausalitatis (M.appetitusSensitivusAgentis ag) (M.voluntasAgentis ag) .perAccidens)) ∧
   (∀ a, M.ligatTotaliterRationem a = true →
      ¬ M.habetUsumRationis a ∧ M.genusActus a = .actusHominis) ∧
   (∃ a, M.ligatTotaliterRationem a = true)) ∧
  -- q10.a4: God preserves will's nature without violence; efficacious motion preserves contingency (not necessariumAbsolute)
  ((∀ g w, M.ontologia.gradus g = .actusPurusDeus → M.conservatNaturamVoluntatis g w = true) ∧
   (∀ g w a, M.movetEfficaciterContingenter g w a →
      M.ontologia.gradus g = .actusPurusDeus ∧
      M.conservatNaturamVoluntatis g w = true ∧
      M.voluntariumQual.simpliciter a ∧
      M.ordoModalis.conveniens (M.movetEfficaciterContingenter g w a) ∧
      M.ordoModalis.possibile (M.movetEfficaciterContingenter g w a) ∧
      ¬ M.ordoModalis.necessariumAbsolute (M.movetEfficaciterContingenter g w a)) ∧
   (∃ g w a, M.movetEfficaciterContingenter g w a))

/-- Complete positively- and negatively-guarded Disputatio soundness across all 25 articles (`M-05`). -/
def DisputatioSoundness (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  -- Non-bijective I-II.q6.a8: 3 OBJ, 1 SC, 0 RES, direct respondeo discharge of OBJ_1..3
  (M.directRespQ6A8 .obj1 = some (.concomitans, .directRespondeoDischarge) ∧
   M.directRespQ6A8 .obj2 = some (.consequens, .directRespondeoDischarge) ∧
   M.directRespQ6A8 .obj3 = some (.antecedens, .directRespondeoDischarge) ∧
   (∀ r : ResQ6A8, ∀ o : ObjQ6A8, M.adReplyQ6A8 r o = none) ∧
   (∀ r o : Nat, M.mappaDisputatioOrdinaria .q6_a8 r o = none)) ∧
  -- Non-bijective I-II.q8.a1: 3 OBJ, 1 SC, 3 RES (RES_2 refuting OBJ_1, OBJ_2, OBJ_3) + 4 negative non-edge guards
  (M.mappaDisputatioQ8A1 .res1 .obj1 = some .refutedPremise ∧
   M.mappaDisputatioQ8A1 .res2 .obj1 = some .refutedPremise ∧
   M.mappaDisputatioQ8A1 .res2 .obj2 = some .refutedPremise ∧
   M.mappaDisputatioQ8A1 .res2 .obj3 = some .refutedPremise ∧
   M.mappaDisputatioQ8A1 .res3 .obj3 = some .refutedPremise ∧
   M.mappaDisputatioQ8A1 .res1 .obj2 = none ∧
   M.mappaDisputatioQ8A1 .res1 .obj3 = none ∧
   M.mappaDisputatioQ8A1 .res3 .obj1 = none ∧
   M.mappaDisputatioQ8A1 .res3 .obj2 = none ∧
   (∀ r o : Nat, M.mappaDisputatioOrdinaria .q8_a1 r o = none)) ∧
  -- Non-bijective I-II.q8.a3: 3 OBJ, 1 SC, 4 RES (RES_4 -> SC_1: qualifiedSedContra) + all 12 off-diagonal negative guards
  (M.mappaDisputatioQ8A3 .res1 .obj1 = some .refutedPremise ∧
   M.mappaDisputatioQ8A3 .res2 .obj2 = some .refutedPremise ∧
   M.mappaDisputatioQ8A3 .res3 .obj3 = some .refutedPremise ∧
   M.mappaDisputatioQ8A3 .res4 .sc1  = some .qualifiedSedContra ∧
   (∀ r t, M.mappaDisputatioQ8A3 r t = canonicalMappaQ8A3 r t) ∧
   (∀ r o : Nat, M.mappaDisputatioOrdinaria .q8_a3 r o = none)) ∧
  -- Negatively-guarded bijective Disputatio across all remaining 22 articles
  (∀ art : ArticulusQ06Q10, estArticulusBijectivus art = true → DisputatioBijectivaArticuli M art)

/-- Conjunction of all five isolated Scholastic bridge premises (`IP-0061`..`IP-0065`). -/
def ImplicitPremisesSoundness (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  M.ip.ip_0061_principium_intrinsecum_voluntarii_et_ignorantia ∧
  M.ip.ip_0062_analogia_circumstantiae_et_harmonia_tulliana ∧
  M.ip.ip_0063_bonum_ratione_obiecti_et_unitas_actus_finis_medii ∧
  M.ip.ip_0064_impossibilitas_automotionis_secundum_idem_et_primus_motor ∧
  M.ip.ip_0065_radix_naturalis_distinctio_modalis_et_conservatio_naturae

/-- Restrictive `RespondeoBody` conjoining all doctrinal propositions (qq. 6-10), complete negatively-guarded Disputatio soundness across all 25 articles, and all five isolated implicit premises (`IP-0061`..`IP-0065`). -/
def RespondeoBody (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  RespondeoQ6 M ∧
  RespondeoQ7 M ∧
  RespondeoQ8 M ∧
  RespondeoQ9 M ∧
  RespondeoQ10 M ∧
  DisputatioSoundness M ∧
  ImplicitPremisesSoundness M

/-- Suspending the isolated bridge premises (`suspendedIP`) strictly refutes `RespondeoBody`. -/
theorem suspended_ip_refutes_respondeoBody (M : I_II_Q06_Q10_DeActibusHumanisState)
    (hS : M.ip = suspendedIP) : ¬ RespondeoBody M := by
  intro hB
  have h61 := hB.2.2.2.2.2.2.1
  rw [hS] at h61
  exact h61

/-! ### Adjudicated Article Theorems (`I-II.q6.a1` .. `I-II.q10.a4`, All 25 Articles) -/

/--
@provenance st_id="I-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Motus", "Ratio", "Simpliciter", "Natura"]
@english_summary "There must be voluntariness simpliciter in human acts, proceeding from an intrinsic principle with perfect rational knowledge of the end, separating actusHumanus from actusHominis."
-/
theorem thm_I_II_q6_a1 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.estOmissioAbsqueActu a = false → M.principiumIntrinsecum a = true →
      M.cognitioFinis a = .perfectaRatioFinis → M.habetUsumRationis a →
      M.modusIgnorantiae a = none →
      M.voluntariumQual.simpliciter a ∧ M.genusActus a = .actusHumanus) ∧
    (∃ a, M.estOmissioAbsqueActu a = false ∧ M.voluntariumQual.simpliciter a ∧
      M.genusActus a = .actusHumanus) ∧
    ¬ (∀ a, M.estOmissioAbsqueActu a = false → ¬ M.voluntariumQual.simpliciter a) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    DisputatioBijectivaArticuli M .q6_a1 := by
  rcases hB with ⟨hQ6, _, _, _, _, hDisp, hIP⟩
  have hBr := bridge_ip_0061_voluntarium_et_genus_actus M.ip hIP.1
  rcases hQ6.1 with ⟨hSuff, _, ⟨a0, hNoOm, hVol, hGen, _⟩⟩
  exact ⟨hSuff, ⟨a0, hNoOm, hVol, hGen⟩,
    fun hNeg => hNeg a0 hNoOm hVol,
    hBr.2.1, hDisp.2.2.2 .q6_a1 rfl⟩

/--
@provenance st_id="I-II.q6.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumQuid", "Ratio", "Substantia"]
@english_summary "Irrational animals lack perfect knowledge of the ratio finis and therefore have no voluntariness simpliciter; they possess only voluntariness secundum quid through imperfect sensory apprehension."
-/
theorem thm_I_II_q6_a2 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.ontologia.gradus (M.agensActus a) = .substantiaCorporeaBruta →
      ¬ M.voluntariumQual.simpliciter a) ∧
    (∃ a, M.ontologia.gradus (M.agensActus a) = .substantiaCorporeaBruta ∧
      ¬ M.voluntariumQual.simpliciter a ∧
      M.voluntariumQual.secundumQuid .cognitioImperfectaFinis a) ∧
    ¬ (∃ a, M.ontologia.gradus (M.agensActus a) = .substantiaCorporeaBruta ∧
      M.voluntariumQual.simpliciter a) ∧
    DisputatioBijectivaArticuli M .q6_a2 := by
  rcases hB with ⟨hQ6, _, _, _, _, hDisp, hIP⟩
  have hBr := bridge_ip_0061_voluntarium_et_genus_actus M.ip hIP.1
  rcases hQ6.2.1 with ⟨hNoSimp, hSec, ⟨ab, hGr, hImp⟩⟩
  have hDist := hBr.1 M.voluntariumQual ab .cognitioImperfectaFinis (hNoSimp ab hGr).2 (hSec ab hGr hImp)
  exact ⟨fun a ha => (hNoSimp a ha).2,
    ⟨ab, hGr, hDist.1, hDist.2⟩,
    fun ⟨a, hG, hS⟩ => (hNoSimp a hG).2 hS,
    hDisp.2.2.2 .q6_a2 rfl⟩

/--
@provenance st_id="I-II.q6.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "PerSe", "PerAccidens", "SecundumQuid"]
@english_summary "Direct voluntariness requires an interior act; an omission without any act is indirectly voluntary when and only when the agent can and ought to act."
-/
theorem thm_I_II_q6_a3 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.modusVoluntariiCausalitas a = some .perSe → M.habetActumInteriorem a = true) ∧
    (∀ a, M.estOmissioAbsqueActu a = true →
      (M.voluntariumQual.simpliciter a ↔ (M.potestAgere a = true ∧ M.debetAgere a = true))) ∧
    (∃ a, M.estOmissioAbsqueActu a = true ∧ M.voluntariumQual.simpliciter a ∧
      M.modusVoluntariiCausalitas a = some .perAccidens) ∧
    ¬ (∃ a, M.estOmissioAbsqueActu a = true ∧ M.modusVoluntariiCausalitas a = some .perSe) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    DisputatioBijectivaArticuli M .q6_a3 := by
  rcases hB with ⟨hQ6, _, _, _, _, hDisp, hIP⟩
  have hBr := bridge_ip_0063_bonum_per_se_et_analogia M.ip hIP.2.2.1
  rcases hQ6.2.2.1 with ⟨hDir, hOm, ⟨aOm, hIsOm, hP, hD⟩, _⟩
  have hOmInst := hOm aOm hIsOm
  exact ⟨hDir,
    fun a ha => (hOm a ha).2.2.1,
    ⟨aOm, hIsOm, hOmInst.2.2.1.mpr ⟨hP, hD⟩, hOmInst.2.2.2.mp ⟨hP, hD⟩⟩,
    fun ⟨a, hO, hPS⟩ => (hOm a hO).2.1 hPS,
    hBr.1,
    hDisp.2.2.2 .q6_a3 rfl⟩

/--
@provenance st_id="I-II.q6.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Imperium", "Motus", "Natura"]
@english_summary "Violence cannot possibly be inflicted upon elicited acts of the will (coupled to ordoModalis.possibile with explicit will parameter w), whereas violence is possible upon commanded exterior acts."
-/
theorem thm_I_II_q6_a4 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ w a, M.actusVoluntatisElicitus w a →
      ¬ M.patiturViolentiam w a ∧ ¬ M.ordoModalis.possibile (M.patiturViolentiam w a)) ∧
    (∃ w a, M.actusVoluntatisImperatus w a ∧ M.ordoModalis.possibile (M.patiturViolentiam w a)) ∧
    ¬ (∃ w a, M.actusVoluntatisElicitus w a ∧ M.ordoModalis.possibile (M.patiturViolentiam w a)) ∧
    (∀ w a, M.actusVoluntatisElicitus w a →
      ¬ M.ordoModalis.necessariumExSuppositione (M.patiturViolentiam w a) ∧
      ¬ M.ordoModalis.necessariumAbsolute (M.patiturViolentiam w a)) ∧
    DisputatioBijectivaArticuli M .q6_a4 := by
  rcases hB with ⟨hQ6, _, _, _, _, hDisp, hIP⟩
  have hMod := bridge_ip_0065_ordo_modalis_et_status_viae M.ip hIP.2.2.2.2
  rcases hQ6.2.2.2.1 with ⟨hElic, _, _, hImp⟩
  exact ⟨hElic, hImp,
    fun ⟨w, a, hE, hP⟩ => (hElic w a hE).2 hP,
    fun w a hE => hMod.2.2.1 M.ordoModalis _ (hElic w a hE).2,
    hDisp.2.2.2 .q6_a4 rfl⟩

/--
@provenance st_id="I-II.q6.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Motus", "Simpliciter", "Natura"]
@english_summary "Violence proceeds from an extrinsic principle without patient contribution and causes involuntariness simpliciter while excluding voluntariness simpliciter."
-/
theorem thm_I_II_q6_a5 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.exViolentia a →
      M.principiumIntrinsecum a = false ∧
      M.involuntariumQual.simpliciter a ∧ ¬ M.voluntariumQual.simpliciter a) ∧
    (∃ a, M.exViolentia a) ∧
    ¬ (∃ a, M.exViolentia a ∧ M.voluntariumQual.simpliciter a) ∧
    DisputatioBijectivaArticuli M .q6_a5 := by
  rcases hB with ⟨hQ6, _, _, _, _, hDisp, _⟩
  rcases hQ6.2.2.2.2.1 with ⟨hViol, hEx⟩
  exact ⟨hViol, hEx,
    fun ⟨a, hV, hVol⟩ => (hViol a hV).2.2 hVol,
    hDisp.2.2.2 .q6_a5 rfl⟩

/--
@provenance st_id="I-II.q6.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumQuid", "Circumstantia", "SecundumSe"]
@english_summary "Acts done from fear are explicitly separated from violence (not exViolentia), voluntary simpliciter here and now, and involuntary only secundum quid abstracteSineCircumstantia, with non-vacuous existential witness."
-/
theorem thm_I_II_q6_a6 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.exMetu a →
      ¬ M.exViolentia a ∧
      M.voluntariumQual.simpliciter a ∧
      ¬ M.involuntariumQual.simpliciter a ∧
      M.involuntariumQual.secundumQuid .abstracteSineCircumstantia a) ∧
    (∃ a, M.exMetu a) ∧
    ¬ (∃ a, M.exMetu a ∧ (M.exViolentia a ∨ M.involuntariumQual.simpliciter a)) ∧
    DisputatioBijectivaArticuli M .q6_a6 := by
  rcases hB with ⟨hQ6, _, _, _, _, hDisp, _⟩
  rcases hQ6.2.2.2.2.2.1 with ⟨hFear, hEx⟩
  refine ⟨hFear, hEx, ?_, hDisp.2.2.2 .q6_a6 rfl⟩
  intro ⟨a, hM, hOr⟩
  rcases hOr with hV | hInv
  · exact (hFear a hM).1 hV
  · exact (hFear a hM).2.2.1 hInv

/--
@provenance st_id="I-II.q6.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Motus", "Ratio", "Simpliciter"]
@english_summary "Guarded by habetUsumRationis: concupiscence with the use of reason renders the act voluntary simpliciter and increases voluntariness, whereas concupiscence wholly removing reason shifts the act outside GenusActus.actusHumanus."
-/
theorem thm_I_II_q6_a7 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.exConcupiscentia a → M.habetUsumRationis a →
      M.voluntariumQual.simpliciter a ∧ M.augetVoluntarium a ∧
      M.voluntariumQual.secundumQuid .exConcupiscentia a ∧
      ¬ M.involuntariumQual.simpliciter a) ∧
    (∀ a, M.exConcupiscentia a → ¬ M.habetUsumRationis a →
      M.genusActus a ≠ .actusHumanus ∧ ¬ M.voluntariumQual.simpliciter a) ∧
    (∃ a, M.exConcupiscentia a ∧ M.habetUsumRationis a) ∧
    (∃ a, M.exConcupiscentia a ∧ ¬ M.habetUsumRationis a) ∧
    ¬ (∃ a, M.exConcupiscentia a ∧ ¬ M.habetUsumRationis a ∧ M.genusActus a = .actusHumanus) ∧
    DisputatioBijectivaArticuli M .q6_a7 := by
  rcases hB with ⟨hQ6, _, _, _, _, hDisp, _⟩
  rcases hQ6.2.2.2.2.2.2.1 with ⟨hWithR, hNoR, hEx1, hEx2⟩
  exact ⟨fun a hc hr => ⟨(hWithR a hc hr).1, (hWithR a hc hr).2.1, (hWithR a hc hr).2.2.1, (hWithR a hc hr).2.2.2.1⟩,
    fun a hc hnr => ⟨(hNoR a hc hnr).1, (hNoR a hc hnr).2.1⟩,
    hEx1, hEx2,
    fun ⟨a, hc, hnr, hGen⟩ => (hNoR a hc hnr).1 hGen,
    hDisp.2.2.2 .q6_a7 rfl⟩

/--
@provenance st_id="I-II.q6.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumQuid", "Circumstantia", "Ratio"]
@english_summary "Typed non-bijective Disputatio (3 OBJ, 1 SC, 0 RES, direct respondeo discharge of OBJ_1..OBJ_3): concomitant ignorance yields distinct nonVoluntarium (not involuntarium simpliciter); consequent ignorance is voluntary in cause and involuntary secundum quid; antecedent ignorance guarded by not voluntariaIgnorantia and causaActusNonAliterFacturi yields involuntarium simpliciter and not voluntarium simpliciter."
-/
theorem thm_I_II_q6_a8 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a, M.modusIgnorantiae a = some .concomitans →
      M.nonVoluntarium a ∧ ¬ M.involuntariumQual.simpliciter a ∧ ¬ M.voluntariumQual.simpliciter a) ∧
    (∀ a, M.modusIgnorantiae a = some .consequens → M.voluntariaIgnorantia a →
      M.voluntariumQual.simpliciter a ∧
      M.involuntariumQual.secundumQuid .quoadActumIgnoratum a ∧
      ¬ M.involuntariumQual.simpliciter a) ∧
    (∀ a, M.modusIgnorantiae a = some .antecedens →
      (¬ M.voluntariaIgnorantia a ∧ M.causaActusNonAliterFacturi a) →
      (M.involuntariumQual.simpliciter a ∧ ¬ M.voluntariumQual.simpliciter a)) ∧
    ¬ (∃ a, M.modusIgnorantiae a = some .concomitans ∧ M.involuntariumQual.simpliciter a) ∧
    M.directRespQ6A8 .obj1 = some (.concomitans, .directRespondeoDischarge) ∧
    M.directRespQ6A8 .obj2 = some (.consequens, .directRespondeoDischarge) ∧
    M.directRespQ6A8 .obj3 = some (.antecedens, .directRespondeoDischarge) ∧
    (∀ r : ResQ6A8, ∀ o : ObjQ6A8, M.adReplyQ6A8 r o = none) ∧
    (∀ r o : Nat, M.mappaDisputatioOrdinaria .q6_a8 r o = none) := by
  rcases hB with ⟨hQ6, _, _, _, _, hDisp, _⟩
  rcases hQ6.2.2.2.2.2.2.2 with ⟨hConc, hCons, hAnt, _, _, _⟩
  rcases hDisp.1 with ⟨hd1, hd2, hd3, hNoAd, hNoOrd⟩
  exact ⟨hConc, hCons, hAnt,
    fun ⟨a, hC, hInv⟩ => (hConc a hC).2.1 hInv,
    hd1, hd2, hd3, hNoAd, hNoOrd⟩

/--
@provenance st_id="I-II.q7.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Accidens", "Substantia", "Ens", "SecundumQuid"]
@english_summary "A circumstance stands outside the substance of a human act yet touches it, and therefore is an inhering accident (accidensInhaerens) possessing both subject-aptitude and actual inherence."
-/
theorem thm_I_II_q7_a1 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ c, M.ontologia.gradus (M.circumstantiaEntitas c) = .accidensInhaerens ∧
      M.ontologia.aptitudoAdSubiectum (M.circumstantiaEntitas c) ∧
      M.ontologia.inhaerentiaActualis (M.circumstantiaEntitas c)) ∧
    (∃ c a, M.genusActus a = .actusHumanus ∧ M.attingitActumExtraSubstantiam c a = true) ∧
    ¬ (∃ c, M.ontologia.gradus (M.circumstantiaEntitas c) = .substantiaCompositaRationalis) ∧
    DisputatioBijectivaArticuli M .q7_a1 := by
  rcases hB with ⟨_, hQ7, _, _, _, hDisp, hIP⟩
  have hBr := bridge_ip_0062_circumstantia_accidens_inhaerens M.ip hIP.2.1
  rcases hQ7.1 with ⟨hAcc, hAtt⟩
  refine ⟨fun c => ⟨hAcc c, hBr.1 M.ontologia (M.circumstantiaEntitas c) (hAcc c)⟩,
    hAtt, ?_, hDisp.2.2.2 .q7_a1 rfl⟩
  intro ⟨c, hSub⟩
  exact hBr.2 ((hAcc c).symm.trans hSub)

/--
@provenance st_id="I-II.q7.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Beatitudo", "Voluntarium", "Ratio"]
@english_summary "Theologians must consider the circumstances of human acts on three grounds: order to beatitude, modification of moral goodness/malice, and voluntariness affecting merit/demerit."
-/
theorem thm_I_II_q7_a2 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∃ c, M.pertinetAdBeatitudinemBonitatemMeritum c = (true, true, true)) ∧
    ¬ (∀ c, M.pertinetAdBeatitudinemBonitatemMeritum c = (false, false, false)) ∧
    DisputatioBijectivaArticuli M .q7_a2 := by
  rcases hB with ⟨_, hQ7, _, _, _, hDisp, _⟩
  rcases hQ7.2.1 with ⟨c0, hc0⟩
  refine ⟨⟨c0, hc0⟩, ?_, hDisp.2.2.2 .q7_a2 rfl⟩
  intro hAll
  have hEq := hc0.symm.trans (hAll c0)
  cases hEq

/--
@provenance st_id="I-II.q7.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Accidens", "Conveniens", "Ratio"]
@english_summary "Pure total 7-seat sedesCircumstantiae classifier and inIndiceTulliano folding map reconciling Aristotle's eightfold list with Tully's sevenfold list by proving inIndiceTulliano .circaQuid = inIndiceTulliano .quid."
-/
theorem thm_I_II_q7_a3 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ s : CircumstantiaSpecies, ∃ c, M.speciesCircumstantiae c = s) ∧
    sedesCircumstantiae .quando = .mensura ∧
    sedesCircumstantiae .ubi = .mensura ∧
    sedesCircumstantiae .quomodo = .qualitas ∧
    sedesCircumstantiae .cur = .finalis ∧
    sedesCircumstantiae .circaQuid = .materialisObiectum ∧
    sedesCircumstantiae .quis = .efficiensPrincipalis ∧
    sedesCircumstantiae .quibusAuxiliis = .instrumentalis ∧
    sedesCircumstantiae .quid = .effectusActus ∧
    inIndiceTulliano .circaQuid = inIndiceTulliano .quid ∧
    ¬ (inIndiceTulliano .cur = inIndiceTulliano .quid) ∧
    DisputatioBijectivaArticuli M .q7_a3 := by
  rcases hB with ⟨_, hQ7, _, _, _, hDisp, _⟩
  rcases hQ7.2.2.1 with ⟨hCov, hTul⟩
  exact ⟨hCov, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, hTul, by decide, hDisp.2.2.2 .q7_a3 rfl⟩

/--
@provenance st_id="I-II.q7.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Substantia", "Voluntarium", "Ratio"]
@english_summary "The most principal circumstance is cur (final cause giving moral species from the end), followed secondarily by circaQuid (object/matter of the act), strictly outranking all other circumstances."
-/
theorem thm_I_II_q7_a4 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ c, M.datSpeciemMoralemExFine c = true ↔ M.speciesCircumstantiae c = .cur) ∧
    (∀ c, M.estObiectumMateriaActus c = true ↔ M.speciesCircumstantiae c = .circaQuid) ∧
    priorCircumstantia .cur .circaQuid ∧
    ¬ priorCircumstantia .circaQuid .cur ∧
    (∀ s : CircumstantiaSpecies, s ≠ .cur → priorCircumstantia .cur s) ∧
    DisputatioBijectivaArticuli M .q7_a4 := by
  rcases hB with ⟨_, hQ7, _, _, _, hDisp, _⟩
  rcases hQ7.2.2.2 with ⟨hCur, hCirca, _, _⟩
  exact ⟨hCur, hCirca, prioritas_cur_circaQuid.2.1, by decide,
    prioritas_cur_circaQuid.2.2.1, hDisp.2.2.2 .q7_a4 rfl⟩

/--
@provenance st_id="I-II.q8.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Ratio", "Conveniens", "PerSe", "PerAccidens"]
@english_summary "The will tends solely to objects apprehended sub ratione boni (bonumVerum or bonumApparens) and never subRationeMaliPerSe; closed-enum non-bijective Disputatio records RES_2 refuting OBJ_1, OBJ_2, and OBJ_3 with complete negative guards on non-edges."
-/
theorem thm_I_II_q8_a1 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ a o, M.vultObiectum a o →
      M.apprehenditurSubRationeBoni o ∧
      (M.bonumVerum o ∨ M.bonumApparens o) ∧
      ¬ M.subRationeMaliPerSe a o) ∧
    (∃ a o, M.vultObiectum a o ∧ M.bonumVerum o) ∧
    ¬ (∃ a o, M.vultObiectum a o ∧ M.subRationeMaliPerSe a o) ∧
    M.mappaDisputatioQ8A1 .res1 .obj1 = some .refutedPremise ∧
    M.mappaDisputatioQ8A1 .res2 .obj1 = some .refutedPremise ∧
    M.mappaDisputatioQ8A1 .res2 .obj2 = some .refutedPremise ∧
    M.mappaDisputatioQ8A1 .res2 .obj3 = some .refutedPremise ∧
    M.mappaDisputatioQ8A1 .res3 .obj3 = some .refutedPremise ∧
    M.mappaDisputatioQ8A1 .res1 .obj2 = none ∧
    M.mappaDisputatioQ8A1 .res1 .obj3 = none ∧
    M.mappaDisputatioQ8A1 .res3 .obj1 = none ∧
    M.mappaDisputatioQ8A1 .res3 .obj2 = none := by
  rcases hB with ⟨_, _, hQ8, _, _, hDisp, _⟩
  rcases hQ8.1 with ⟨hSub, _, hExV, _⟩
  rcases hDisp.2.1 with ⟨e1, e21, e22, e23, e3, n12, n13, n31, n32, _⟩
  exact ⟨hSub, hExV,
    fun ⟨a, o, hV, hMal⟩ => (hSub a o hV).2.2 hMal,
    e1, e21, e22, e23, e3, n12, n13, n31, n32⟩

/--
@provenance st_id="I-II.q8.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Ratio", "SecundumSe", "PerSe"]
@english_summary "As a power, voluntas extends to both end and means; as proper act it regards the end in itself, while electio regards means ordered to the end."
-/
theorem thm_I_II_q8_a2 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ w o, (M.vultFinemPropterQuem o ∨ M.vultMediumUtAdFinem o) →
      M.obiectumPotentiaeVoluntatis w o = true) ∧
    (∀ w o, M.actusPropriusVoluntatisCircaFinem w o → M.vultFinemPropterQuem o) ∧
    (∀ w m, M.electioCircaMedia w m → M.vultMediumUtAdFinem m) ∧
    ¬ (∃ w m, M.electioCircaMedia w m ∧ M.obiectumPotentiaeVoluntatis w m = false) ∧
    DisputatioBijectivaArticuli M .q8_a2 := by
  rcases hB with ⟨_, _, hQ8, _, _, hDisp, _⟩
  rcases hQ8.2.1 with ⟨hPot, hFin, hEl, _⟩
  refine ⟨hPot, hFin, hEl, ?_, hDisp.2.2.2 .q8_a2 rfl⟩
  intro ⟨w, m, hE, hF⟩
  have hT := hPot w m (Or.inr (hEl w m hE))
  exact Bool.noConfusion (hF.symm.trans hT)

/--
@provenance st_id="I-II.q8.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Motus", "PerSe", "Ratio"]
@english_summary "The will can tend to the end without means, willing means qua means requires willing an end (vultMediumUtAdFinem m -> exists f, vultFinemPropterQuem f), and willing means for the end occurs in a single act (exists a, tenditAdActu a f and tenditAdActu a m); 4-reply Disputatio records RES_4 -> SC_1: qualifiedSedContra with complete negative guards."
-/
theorem thm_I_II_q8_a3 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∃ a f, M.vultFinemPropterQuem f ∧ M.tenditAdActu a f ∧
      ∀ m, M.vultMediumUtAdFinem m → ¬ M.tenditAdActu a m) ∧
    (∀ m, M.vultMediumUtAdFinem m → ∃ f, M.vultFinemPropterQuem f) ∧
    (∃ f m, f ≠ m ∧ M.vultFinemPropterQuem f ∧ M.vultMediumUtAdFinem m ∧
      ∃ a, M.tenditAdActu a f ∧ M.tenditAdActu a m) ∧
    ¬ (∃ m, M.vultMediumUtAdFinem m ∧ ∀ f, ¬ M.vultFinemPropterQuem f) ∧
    M.mappaDisputatioQ8A3 .res1 .obj1 = some .refutedPremise ∧
    M.mappaDisputatioQ8A3 .res2 .obj2 = some .refutedPremise ∧
    M.mappaDisputatioQ8A3 .res3 .obj3 = some .refutedPremise ∧
    M.mappaDisputatioQ8A3 .res4 .sc1  = some .qualifiedSedContra ∧
    M.mappaDisputatioQ8A3 .res4 .obj1 = none ∧
    M.mappaDisputatioQ8A3 .res4 .obj2 = none ∧
    M.mappaDisputatioQ8A3 .res4 .obj3 = none ∧
    M.mappaDisputatioQ8A3 .res1 .sc1  = none := by
  rcases hB with ⟨_, _, hQ8, _, _, hDisp, _⟩
  rcases hQ8.2.2 with ⟨hEndOnly, hDep, ⟨f, m, hNe, hF, hM, _, hSingle⟩⟩
  rcases hDisp.2.2.1 with ⟨e1, e2, e3, e4, hEq, _⟩
  refine ⟨hEndOnly,
    fun m0 hm0 => let ⟨f0, hf0, _⟩ := hDep m0 hm0; ⟨f0, hf0⟩,
    ⟨f, m, hNe, hF, hM, hSingle⟩,
    fun ⟨m0, hm0, hNoF⟩ => let ⟨f0, hf0, _⟩ := hDep m0 hm0; hNoF f0 hf0,
    e1, e2, e3, e4,
    hEq .res4 .obj1, hEq .res4 .obj2, hEq .res4 .obj3, hEq .res1 .sc1⟩

/--
@provenance st_id="I-II.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Ratio", "Voluntarium", "Imperium"]
@english_summary "The intellect moves the will quoadSpecificationem and never quoadExercitium, whereas the will moves the intellect quoadExercitium."
-/
theorem thm_I_II_q9_a1 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ ag, M.movetSecundumModum (M.intellectusAgentis ag) (M.voluntasAgentis ag) .quoadSpecificationem ∧
      ¬ M.movetSecundumModum (M.intellectusAgentis ag) (M.voluntasAgentis ag) .quoadExercitium) ∧
    (∀ ag, M.movetVoluntasPotentiamExercitio (M.voluntasAgentis ag) (M.intellectusAgentis ag) = true) ∧
    ¬ (∃ ag, M.movetSecundumModum (M.intellectusAgentis ag) (M.voluntasAgentis ag) .quoadExercitium) ∧
    DisputatioBijectivaArticuli M .q9_a1 := by
  rcases hB with ⟨_, _, _, hQ9, _, hDisp, _⟩
  rcases hQ9.1 with ⟨hInt, hWill⟩
  exact ⟨hInt, hWill,
    fun ⟨ag, hEx⟩ => (hInt ag).2 hEx,
    hDisp.2.2.2 .q9_a1 rfl⟩

/--
@provenance st_id="I-II.q9.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "PerSe", "PerAccidens", "Conveniens", "Ratio"]
@english_summary "The sensitive appetite cannot move the will directly, per se, or quoad exercitium, yet can incline it per accidens ex obiecto insofar as passion alters what appears conveniens."
-/
theorem thm_I_II_q9_a2 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ ag, ¬ M.movetDirecte (M.appetitusSensitivusAgentis ag) (M.voluntasAgentis ag) ∧
      ¬ M.movetPerModumCausalitatis (M.appetitusSensitivusAgentis ag) (M.voluntasAgentis ag) .perSe ∧
      ¬ M.movetSecundumModum (M.appetitusSensitivusAgentis ag) (M.voluntasAgentis ag) .quoadExercitium) ∧
    (∃ ag, M.movetPerModumCausalitatis (M.appetitusSensitivusAgentis ag) (M.voluntasAgentis ag) .perAccidens) ∧
    ¬ (∃ ag, M.movetPerModumCausalitatis (M.appetitusSensitivusAgentis ag) (M.voluntasAgentis ag) .perSe) ∧
    DisputatioBijectivaArticuli M .q9_a2 := by
  rcases hB with ⟨_, _, _, hQ9, _, hDisp, _⟩
  rcases hQ9.2.1 with ⟨hDen, ⟨ag0, hPA, _⟩⟩
  exact ⟨hDen, ⟨ag0, hPA⟩,
    fun ⟨ag, hPS⟩ => (hDen ag).2.1 hPS,
    hDisp.2.2.2 .q9_a2 rfl⟩

/--
@provenance st_id="I-II.q9.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Voluntarium", "SecundumQuid", "Ratio"]
@english_summary "The will cannot move itself secundum idem; through actually willing the end, it moves itself via consilium toward distinct means."
-/
theorem thm_I_II_q9_a3 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ w x, ¬ M.movetSeipsamRespectu w x x) ∧
    (∀ w f m, M.movetSeipsamRespectu w f m →
      ¬ M.distinctioMotionisVoluntatis.idemRe f m ∧
      M.distinctioMotionisVoluntatis.differensRatione f m) ∧
    (∃ w f m, M.movetSeipsamRespectu w f m) ∧
    ¬ (∃ w f m, M.movetSeipsamRespectu w f m ∧ M.distinctioMotionisVoluntatis.idemRe f m) ∧
    DisputatioBijectivaArticuli M .q9_a3 := by
  rcases hB with ⟨_, _, _, hQ9, _, hDisp, hIP⟩
  have hBr := bridge_ip_0064_actus_purus_et_distinctio_motionis M.ip hIP.2.2.2.1
  rcases hQ9.2.2.1 with ⟨hIrrefl, hStep, hEx⟩
  refine ⟨hIrrefl,
    fun w f m hM => hBr.2 M.distinctioMotionisVoluntatis f m (hStep w f m hM).1 (hStep w f m hM).2.1,
    hEx,
    fun ⟨w, f, m, hM, hId⟩ => (hStep w f m hM).1 hId,
    hDisp.2.2.2 .q9_a3 rfl⟩

/--
@provenance st_id="I-II.q9.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Voluntarium", "Ens"]
@english_summary "Because created wills possess passive potency and begin to will from non-act, their first movement quoad exercitium requires an exterior principle."
-/
theorem thm_I_II_q9_a4 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ ag, M.ontologia.habetPotentiamPass (M.agensEntitas ag) ∧
      M.incipitVelleExPotentia (M.voluntasAgentis ag) = true ∧
      M.principiumExteriusExercitii (M.voluntasAgentis ag) ≠ M.agensEntitas ag ∧
      M.movetSecundumModum (M.principiumExteriusExercitii (M.voluntasAgentis ag))
        (M.voluntasAgentis ag) .quoadExercitium) ∧
    ¬ (∃ ag, M.principiumExteriusExercitii (M.voluntasAgentis ag) = M.agensEntitas ag) ∧
    DisputatioBijectivaArticuli M .q9_a4 := by
  rcases hB with ⟨_, _, _, hQ9, _, hDisp, _⟩
  have h4 := hQ9.2.2.2.1
  exact ⟨h4, fun ⟨ag, hEq⟩ => (h4 ag).2.2.1 hEq, hDisp.2.2.2 .q9_a4 rfl⟩

/--
@provenance st_id="I-II.q9.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CorpusCaeleste", "Motus", "PerSe", "PerAccidens", "MateriaPrima"]
@english_summary "Physics-invariant core across every PhysicalCosmology C: no corporeal heavenly body (ensCorporeum) can move the immaterial will (potentiaImmaterialis) directly, quoadExercitium, or quoadSpecificationem, nor necessitate it; under medieval celestial-motion hypotheses (motusOrbiumCaelestium or corpusCaelesteIncorruptibile), any influence is strictly per accidens via body and sense."
-/
theorem thm_I_II_q9_a5 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ C : PhysicalCosmology,
      ((∀ c w, M.ensCorporeum c → M.potentiaImmaterialis w →
          ¬ M.movetDirecte c w ∧
          ¬ M.movetSecundumModum c w .quoadExercitium ∧
          ¬ M.movetSecundumModum c w .quoadSpecificationem ∧
          ¬ M.necessitatVoluntatem c w) ∧
       (∃ c w, M.corpusCaeleste c ∧ M.ensCorporeum c ∧ M.potentiaImmaterialis w)) ∧
      (C.motusOrbiumCaelestium →
        M.q9a5_celestial_body_only_per_accidens_via_body_and_sense) ∧
      (((C.motusOrbiumCaelestium ∨ C.corpusCaelesteIncorruptibile) →
          M.q9a5_celestial_body_only_per_accidens_via_body_and_sense ∧
          (∃ c w, M.corpusCaeleste c ∧ M.movetPerAccidensViaCorpusEtSensum c w)) ∧
       (¬ C.corpusCaelesteIncorruptibile →
          ∀ c w, M.corpusCaeleste c → M.potentiaImmaterialis w →
            ¬ M.movetDirecte c w ∧ ¬ M.necessitatVoluntatem c w))) ∧
    ¬ (∃ c w, M.corpusCaeleste c ∧ M.potentiaImmaterialis w ∧
        (M.movetDirecte c w ∨ M.necessitatVoluntatem c w)) ∧
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     ¬ @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology) ∧
    DisputatioBijectivaArticuli M .q9_a5 := by
  rcases hB with ⟨_, _, _, hQ9, _, hDisp, _⟩
  rcases hQ9.2.2.2.2.1 with ⟨_, hCorp, hExCW, hDen, hGate⟩
  refine ⟨fun C => ⟨⟨hDen, hExCW⟩,
                    fun hMot => (hGate C (Or.inl hMot)).1,
                    ⟨hGate C,
                     fun _ c w hC hW =>
                       let hD := hDen c w (hCorp c hC) hW
                       ⟨hD.1, hD.2.2.2⟩⟩⟩,
          ?_,
          cosmologia_mutabilis,
          hDisp.2.2.2 .q9_a5 rfl⟩
  intro ⟨c, w, hC, hW, hOr⟩
  have hD := hDen c w (hCorp c hC) hW
  rcases hOr with hDir | hNec
  · exact hD.1 hDir
  · exact hD.2.2.2 hNec

/-- Physics-invariance certification comparing `AristotelianPtolemaicCosmology` and `ModernDetachedCosmology` for `I-II.q9.a5`. -/
theorem respondeoBody_physics_invariant
    (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M)
    (P_hist : @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis AristotelianPtolemaicCosmology)
    (P_mod  : @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis ModernDetachedCosmology) :
    (∀ c w, M.ensCorporeum c → M.potentiaImmaterialis w →
      ¬ M.movetDirecte c w ∧
      ¬ M.movetSecundumModum c w .quoadExercitium ∧
      ¬ M.movetSecundumModum c w .quoadSpecificationem ∧
      ¬ M.necessitatVoluntatem c w) ∧
    (@PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus
       AristotelianPtolemaicCosmology P_hist ∧
     M.q9a5_celestial_body_only_per_accidens_via_body_and_sense) ∧
    (¬ @PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_corpora_caelestia_et_appetitus_sensitivus
       ModernDetachedCosmology P_mod ∧
     ¬ @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology) := by
  have h95 := thm_I_II_q9_a5 M hB
  have hHist := h95.1 AristotelianPtolemaicCosmology
  refine ⟨hHist.1.1,
          ⟨(@PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_iff_cosmologia
              AristotelianPtolemaicCosmology P_hist).mpr ⟨trivial, trivial, trivial⟩,
            hHist.2.1 trivial⟩,
          ⟨?_, id⟩⟩
  intro hFalse
  exact ((@PhysicalCosmologyPremisesI_II_Q06_Q10_DeActibusHumanis.ip_phys_0061_iff_cosmologia
    ModernDetachedCosmology P_mod).mp hFalse).1

/--
@provenance st_id="I-II.q9.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Ens", "Natura", "BonumCommune", "Motus"]
@english_summary "Only God (ActusPurus, excluding passive potency and prime matter) can move the will interiorly as exterior cause quoad exercitium; no creature can do so."
-/
theorem thm_I_II_q9_a6 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∃ g, M.ontologia.gradus g = .actusPurusDeus ∧
      M.ontologia.esseIdemCumEssentia g ∧
      ¬ M.ontologia.habetPotentiamPass g ∧
      ¬ M.ontologia.materiaPrima g ∧
      ∀ w, M.movetInteriusVoluntatemExercitio g w) ∧
    (∀ e w, M.movetInteriusVoluntatemExercitio e w → M.ontologia.gradus e = .actusPurusDeus) ∧
    ¬ (∃ e w, M.ontologia.gradus e ≠ .actusPurusDeus ∧ M.movetInteriusVoluntatemExercitio e w) ∧
    DisputatioBijectivaArticuli M .q9_a6 := by
  rcases hB with ⟨_, _, _, hQ9, _, hDisp, hIP⟩
  have hBr := bridge_ip_0064_actus_purus_et_distinctio_motionis M.ip hIP.2.2.2.1
  rcases hQ9.2.2.2.2.2 with ⟨⟨g, hg, hMov⟩, hOnly, _⟩
  have hSimp := hBr.1 M.ontologia g hg
  exact ⟨⟨g, hg, hSimp.1, hSimp.2.1, hSimp.2.2, hMov⟩,
    hOnly,
    fun ⟨e, w, hNe, hM⟩ => hNe (hOnly e w hM),
    hDisp.2.2.2 .q9_a6 rfl⟩

/--
@provenance st_id="I-II.q10.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Beatitudo", "BonumCommune", "Voluntarium"]
@english_summary "The will is naturally inclined toward universal good (bonum in communi / beatitude) without violence."
-/
theorem thm_I_II_q10_a1 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ w, ∃ o, M.naturaBoniObiecti o = .bonumUniversaleExOmniParte ∧
      M.inclinatioNaturalisAdBonumInCommuni w o = true) ∧
    (∀ w a, M.actusVoluntatisElicitus w a → ¬ M.patiturViolentiam w a) ∧
    ¬ (∃ w, ∀ o, M.naturaBoniObiecti o = .bonumUniversaleExOmniParte →
      M.inclinatioNaturalisAdBonumInCommuni w o = false) ∧
    DisputatioBijectivaArticuli M .q10_a1 := by
  rcases hB with ⟨_, _, _, _, hQ10, hDisp, _⟩
  rcases hQ10.1 with ⟨hNat, hNoV⟩
  refine ⟨hNat, hNoV, ?_, hDisp.2.2.2 .q10_a1 rfl⟩
  intro ⟨w, hNone⟩
  rcases hNat w with ⟨o, hU, hT⟩
  exact Bool.noConfusion ((hNone o hU).symm.trans hT)

/--
@provenance st_id="I-II.q10.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Motus", "Conveniens", "Ratio", "SecundumSe"]
@english_summary "Agent-indexed statusViae and actualiterConsideratur: in statu viae no object necessitates quoad exercitium; an all-complete universal good when actually considered triggers ordoModalis.necessariumExSuppositione (movetSecundumModum ... .quoadSpecificationem), whereas particular goods impose neither necessariumAbsolute nor necessariumExSuppositione."
-/
theorem thm_I_II_q10_a2 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ ag o, M.statusViae ag = .inVia →
      ¬ M.ordoModalis.necessariumAbsolute
          (M.movetSecundumModum (M.movensObiecti o) (M.voluntasAgentis ag) .quoadExercitium) ∧
      ¬ M.necessitatVoluntatem (M.movensObiecti o) (M.voluntasAgentis ag)) ∧
    (∀ ag o, M.naturaBoniObiecti o = .bonumUniversaleExOmniParte →
      M.actualiterConsideratur ag o →
      M.ordoModalis.necessariumExSuppositione
        (M.movetSecundumModum (M.movensObiecti o) (M.voluntasAgentis ag) .quoadSpecificationem) ∧
      M.ordoModalis.possibile
        (M.movetSecundumModum (M.movensObiecti o) (M.voluntasAgentis ag) .quoadSpecificationem)) ∧
    (∀ ag o, M.statusViae ag = .inVia →
      M.naturaBoniObiecti o = .bonumParticulareDeficiens →
      ¬ M.ordoModalis.necessariumAbsolute
          (M.movetSecundumModum (M.movensObiecti o) (M.voluntasAgentis ag) .quoadSpecificationem) ∧
      ¬ M.ordoModalis.necessariumExSuppositione
          (M.movetSecundumModum (M.movensObiecti o) (M.voluntasAgentis ag) .quoadSpecificationem)) ∧
    ¬ (∃ ag o, M.statusViae ag = .inVia ∧
        M.naturaBoniObiecti o = .bonumParticulareDeficiens ∧
        M.ordoModalis.necessariumAbsolute
          (M.movetSecundumModum (M.movensObiecti o) (M.voluntasAgentis ag) .quoadSpecificationem)) ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    DisputatioBijectivaArticuli M .q10_a2 := by
  rcases hB with ⟨_, _, _, _, hQ10, hDisp, hIP⟩
  have hMod := bridge_ip_0065_ordo_modalis_et_status_viae M.ip hIP.2.2.2.2
  rcases hQ10.2.1 with ⟨hExer, hUniv, hPart, _, _⟩
  exact ⟨hExer,
    fun ag o hU hAct =>
      let hSupp := hUniv ag o hU hAct
      ⟨hSupp, hMod.2.1 M.ordoModalis _ hSupp⟩,
    hPart,
    fun ⟨ag, o, hVia, hP, hAbs⟩ => (hPart ag o hVia hP).1 hAbs,
    hMod.2.2.2,
    hDisp.2.2.2 .q10_a2 rfl⟩

/--
@provenance st_id="I-II.q10.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Ratio", "Voluntarium", "SecundumQuid"]
@english_summary "While the use of reason remains, the lower sensitive appetite never necessitates the will; if vehement passion totally binds reason, the act drops out of actusHumanus into actusHominis."
-/
theorem thm_I_II_q10_a3 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ ag a, M.habetUsumRationis a →
      ¬ M.necessitatVoluntatem (M.appetitusSensitivusAgentis ag) (M.voluntasAgentis ag)) ∧
    (∀ a, M.ligatTotaliterRationem a = true →
      ¬ M.habetUsumRationis a ∧ M.genusActus a = .actusHominis) ∧
    ¬ (∃ a, M.ligatTotaliterRationem a = true ∧ M.genusActus a = .actusHumanus) ∧
    DisputatioBijectivaArticuli M .q10_a3 := by
  rcases hB with ⟨_, _, _, _, hQ10, hDisp, hIP⟩
  have hBr := bridge_ip_0061_voluntarium_et_genus_actus M.ip hIP.1
  rcases hQ10.2.2.1 with ⟨hRem, hBind, _⟩
  refine ⟨fun ag a hr => (hRem ag a hr).2.1, hBind, ?_, hDisp.2.2.2 .q10_a3 rfl⟩
  intro ⟨a, hL, hHum⟩
  exact hBr.2.1 (hHum.symm.trans (hBind a hL).2)

/--
@provenance st_id="I-II.q10.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Contingens", "Gratia", "Voluntarium", "Motus"]
@english_summary "Divine providence preserves created nature without violence, and God's efficacious motion of the will toward particular acts preserves contingency and freedom rather than imposing absolute necessity."
-/
theorem thm_I_II_q10_a4 (M : I_II_Q06_Q10_DeActibusHumanisState) (hB : RespondeoBody M) :
    (∀ g w, M.ontologia.gradus g = .actusPurusDeus → M.conservatNaturamVoluntatis g w = true) ∧
    (∃ g w a, M.movetEfficaciterContingenter g w a ∧
      M.voluntariumQual.simpliciter a ∧
      M.ordoModalis.conveniens (M.movetEfficaciterContingenter g w a) ∧
      ¬ M.ordoModalis.necessariumAbsolute (M.movetEfficaciterContingenter g w a)) ∧
    ¬ (∃ g w a, M.movetEfficaciterContingenter g w a ∧
        M.ordoModalis.necessariumAbsolute (M.movetEfficaciterContingenter g w a)) ∧
    DisputatioBijectivaArticuli M .q10_a4 := by
  rcases hB with ⟨_, _, _, _, hQ10, hDisp, _⟩
  rcases hQ10.2.2.2 with ⟨hCons, hEff, ⟨g0, w0, a0, hM0⟩⟩
  have hD0 := hEff g0 w0 a0 hM0
  exact ⟨hCons,
    ⟨g0, w0, a0, hM0, hD0.2.2.1, hD0.2.2.2.1, hD0.2.2.2.2.2⟩,
    fun ⟨g, w, a, hM, hAbs⟩ => (hEff g w a hM).2.2.2.2.2 hAbs,
    hDisp.2.2.2 .q10_a4 rfl⟩

end FormalSumma.Adjudicated.I_II_Q06_Q10_DeActibusHumanis
