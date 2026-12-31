import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.ActionCorridor
import FormalSumma.ImplicitPremises.I_II_Q71_Q73_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Essentia", "Virtus", "Vitium", "Natura", "Habitus", "Motus", "Possibile", "PeccatumMortale", "PeccatumVeniale", "Accidens", "PerSe", "PerAccidens", "Voluntarium", "Ratio", "ActusHumanus", "Lex", "LexAeterna", "Iustitia", "Intentio", "Substantia", "Simpliciter", "SecundumQuid", "Circumstantia", "Persona"]
@english_summary "Wave 5B.1 D3_FIRST_ORDER_DEEP Adjudicated Lean 4 formalization of Summa Theologiae Prima Secundae, Questions 71-73 (I_II_Q71_Q73_DeVitiisEtPeccatis, 25 articles): Nature of Vice and Sin (q. 71), Specific Distinction of Sins (q. 72), and Comparative Gravity of Sins (q. 73). Parameterized over a first-order typed carrier (U : Type) with 100% rich non-Prop fields (0 bare Prop flags), integrating ActusCorridorSpec and HabitusCorridorSpec, preserving all 10 Wave-2 divergence resolutions and QualifiedPred (U × U) comparative-gravity pairs, actively invoking bridge_ip_0711..0715 across article proofs, and enforcing a total negatively-guarded Option ModusResponsionis Disputatio table across all 25 articles."
-/

namespace FormalSumma.Adjudicated.I_II_Q71_Q73_DeVitiisEtPeccatis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q71_Q73_DeVitiisEtPeccatis

/-! ## Adjudicated Cluster Taxonomies -/

/-- Human faculties serving as subjects of moral/intellectual/theological habits (`ST I-II, q. 71, aa. 1–4`). -/
inductive FacultasMoralis where
  | ratioIntellectus
  | voluntas
  | irascibilis
  | concupiscibilis
  deriving DecidableEq, Repr

/-- Ontological grade between pure potency, intermediate habit, and complete act (`ST I-II, q. 71, a. 3`). -/
inductive OrdoPotentiaHabitusActus where
  | potentiaNuda
  | habitusMedius
  | actusPerfectus
  deriving DecidableEq, Repr

/-- Respectus of human nature in evaluating vice (`ST I-II, q. 71, a. 2`). -/
inductive RespectusNaturae where
  | naturaRationalis
  | naturaSensitivaParticularis
  deriving DecidableEq, Repr

/-- Respectus comparing a habit of vice and a vicious act of the same species (`ST I-II, q. 71, a. 3`). -/
inductive RespectusPeioris where
  | inActuEtPerfectione
  | inPermanentiDispositione
  | inInclinationeAdMalum
  deriving DecidableEq, Repr

/-- Respectus of compatibility between sin and virtue (`ST I-II, q. 71, a. 4`). -/
inductive RespectusCompatibilitatis where
  | secundumHabitum
  | secundumActum
  deriving DecidableEq, Repr

/-- Debt-of-punishment and charity-aversion genus dividing mortal and venial sin (`ST I-II, q. 71, a. 4`; `q. 72, a. 5`). -/
inductive GenusReatus where
  | peccatumMortale
  | peccatumVeniale
  deriving DecidableEq, Repr

/-- Punishment corresponding to mortal vs. venial guilt (`ST I-II, q. 72, a. 5`). -/
inductive ReatusPoenae where
  | poenaAeterna
  | poenaTemporalis
  deriving DecidableEq, Repr

/-- Reparability of the soul's vital principle of charity (`ST I-II, q. 72, a. 5`). -/
inductive StatusPrincipiiVitalis where
  | irreparabileAbIntrinseco
  | reparabileSalvoPrincipio
  deriving DecidableEq, Repr

/-- Constitutive vs. consequent role in distinguishing mortal and venial sin (`ST I-II, q. 72, a. 5`). -/
inductive AspectusDifferentiaeReatus where
  | exDeordinationeCircaFinem
  | exReatuPoenae
  deriving DecidableEq, Repr

/-- Metaphysical rank of a difference: constitutive of diversity vs. consequent upon it (`ST I-II, q. 72, a. 5`). -/
inductive OrdoDifferentiae where
  | differentiaConstitutiva
  | differentiaConsequens
  deriving DecidableEq, Repr

/-- Positive commission vs. voluntary omission (`ST I-II, q. 71, a. 5`; `q. 72, a. 6`). -/
inductive ModalitasPeccati where
  | commissio
  | omissio
  deriving DecidableEq, Repr

/-- Material act modes named in Augustine's definition of sin (`ST I-II, q. 71, a. 6`). -/
inductive FormaActusPeccati where
  | dictum
  | factum
  | concupitum
  deriving DecidableEq, Repr

/-- Object pleasure distinguishing spiritual from carnal sins (`ST I-II, q. 72, a. 2`; `q. 73, a. 5`). -/
inductive GenusDelectationis where
  | spiritualis
  | carnalis
  deriving DecidableEq, Repr

/-- The four Aristotelian causal genera (`ST I-II, q. 72, a. 3`). -/
inductive GenusCausaAristotelica where
  | materialis
  | formalis
  | efficiens
  | finalis
  deriving DecidableEq, Repr

/-- Threefold proximate due order disrupted directly by sin (`ST I-II, q. 72, a. 4`). -/
inductive OrdoPeccati where
  | inDeum
  | inSeipsum
  | inProximum
  deriving DecidableEq, Repr

/-- Conceptual aspects of violating eternal law commonly vs. disrupting a proximate order (`ST I-II, q. 72, a. 4`). -/
inductive AspectusViolationis where
  | contraLegemAeternamCommuniter
  | contraOrdinemProximum
  deriving DecidableEq, Repr

/-- Material vs. formal respect comparing commission and omission (`ST I-II, q. 72, a. 6`). -/
inductive RespectusMaterialisFormalis where
  | materialiter
  | formaliter
  deriving DecidableEq, Repr

/-- Three progressive stages within a single sinful movement (`ST I-II, q. 72, a. 7`). -/
inductive GradusProcessusPeccati where
  | cogitatio
  | locutio
  | opus
  deriving DecidableEq, Repr

/-- Respectus qualifying progression in thought, word, and deed (`ST I-II, q. 72, a. 7`). -/
inductive RespectusProcessus where
  | gradusUniusMotus
  | speciesIndependens
  deriving DecidableEq, Repr

/-- Contrary ways of departing from the mean of virtue (`ST I-II, q. 72, a. 8`). -/
inductive DeviatioAMedio where
  | abundantia
  | defectus
  deriving DecidableEq, Repr

/-- Accidental circumstance vs. circumstance entering the condition of the object (`ST I-II, q. 72, a. 9`). -/
inductive ModusCircumstantiae where
  | mereAccidens
  | inCondicioneObiecti
  deriving DecidableEq, Repr

/-- Dignity tier of virtues directly opposed by sins (`ST I-II, q. 73, a. 4`). -/
inductive OrdoDignitatisVirtutis where
  | virtusTheologica
  | virtusMoralisVelIntellectualis
  deriving DecidableEq, Repr

/-- Respectus comparing spiritual and carnal sins in guilt vs. outward shame/infamy (`ST I-II, q. 73, a. 5`). -/
inductive RespectusGravitatis where
  | culpa
  | turpitudoEtInfamia
  deriving DecidableEq, Repr

/-- Intrinsic voluntary source of sin (`ST I-II, q. 73, a. 6`). -/
inductive CausaPeccati where
  | exIgnorantia
  | exInfirmitate
  | exCertaMalitia
  deriving DecidableEq, Repr

/-- Direction of change in voluntariness (`ST I-II, q. 73, a. 6`). -/
inductive ModificatioVoluntarii where
  | augetVoluntarium
  | diminuitVoluntarium
  deriving DecidableEq, Repr

/-- Ways in which a circumstance aggravates a sin (`ST I-II, q. 73, a. 7`). -/
inductive ModusCircumstantiaeAggravantis where
  | mutatSpeciem
  | multiplicatEandemSpeciem
  | augetDeordinationem
  deriving DecidableEq, Repr

/-- Epistemic, volitional, and causal relation of harm (*nocumentum*) to sin (`ST I-II, q. 73, a. 8`). -/
inductive RelatioNocumenti where
  | praevisumEtIntentum
  | praevisumNonIntentum
  | necPraevisumNecIntentumPerSe
  | necPraevisumNecIntentumPerAccidens
  deriving DecidableEq, Repr

/-- Direct vs. indirect aggravation by harm (`ST I-II, q. 73, a. 8`). -/
inductive RespectusNocumenti where
  | directe
  | indirecte
  deriving DecidableEq, Repr

/-- Respectus of deliberation vs. sudden passion in the sinning person (`ST I-II, q. 73, a. 10`). -/
inductive RespectusDeliberationis where
  | exDeliberatione
  | exSubreptionePassionis
  deriving DecidableEq, Repr

/-- Threefold substantive ground why excellence of the sinning person aggravates deliberate sin (`ST I-II, q. 73, a. 10`). -/
inductive RatioAggravationisPersonae where
  | maiorObligatioStatus
  | maiorGratitudoDebita
  | inducitScandalum
  deriving DecidableEq, Repr

/-! ## Complete Negatively-Guarded `Option` *Disputatio* Architecture (`qq. 71–73`, 25 Articles) -/

/-- Closed enumeration of all 25 articles of `ST I-II, qq. 71–73`. -/
inductive ArticulusQ71Q73 where
  | q71_a1 | q71_a2 | q71_a3 | q71_a4 | q71_a5 | q71_a6
  | q72_a1 | q72_a2 | q72_a3 | q72_a4 | q72_a5 | q72_a6 | q72_a7 | q72_a8 | q72_a9
  | q73_a1 | q73_a2 | q73_a3 | q73_a4 | q73_a5 | q73_a6 | q73_a7 | q73_a8 | q73_a9 | q73_a10
  deriving DecidableEq, Repr

/-- Bijection from `ArticulusQ71Q73` to canonical `ArticulusId` strings. -/
def articulusIdOf : ArticulusQ71Q73 → ArticulusId
  | .q71_a1  => ⟨"I-II.q71.a1"⟩
  | .q71_a2  => ⟨"I-II.q71.a2"⟩
  | .q71_a3  => ⟨"I-II.q71.a3"⟩
  | .q71_a4  => ⟨"I-II.q71.a4"⟩
  | .q71_a5  => ⟨"I-II.q71.a5"⟩
  | .q71_a6  => ⟨"I-II.q71.a6"⟩
  | .q72_a1  => ⟨"I-II.q72.a1"⟩
  | .q72_a2  => ⟨"I-II.q72.a2"⟩
  | .q72_a3  => ⟨"I-II.q72.a3"⟩
  | .q72_a4  => ⟨"I-II.q72.a4"⟩
  | .q72_a5  => ⟨"I-II.q72.a5"⟩
  | .q72_a6  => ⟨"I-II.q72.a6"⟩
  | .q72_a7  => ⟨"I-II.q72.a7"⟩
  | .q72_a8  => ⟨"I-II.q72.a8"⟩
  | .q72_a9  => ⟨"I-II.q72.a9"⟩
  | .q73_a1  => ⟨"I-II.q73.a1"⟩
  | .q73_a2  => ⟨"I-II.q73.a2"⟩
  | .q73_a3  => ⟨"I-II.q73.a3"⟩
  | .q73_a4  => ⟨"I-II.q73.a4"⟩
  | .q73_a5  => ⟨"I-II.q73.a5"⟩
  | .q73_a6  => ⟨"I-II.q73.a6"⟩
  | .q73_a7  => ⟨"I-II.q73.a7"⟩
  | .q73_a8  => ⟨"I-II.q73.a8"⟩
  | .q73_a9  => ⟨"I-II.q73.a9"⟩
  | .q73_a10 => ⟨"I-II.q73.a10"⟩

/-- Resolution source locus within an article's Scholastic *Disputatio* (`Respondeo` or `RES_1..RES_5`). -/
inductive FonsResolutionis where
  | respondeo
  | res1
  | res2
  | res3
  | res4
  | res5
  deriving DecidableEq, Repr

/-- Target locus addressed by a resolution (`OBJ_1..OBJ_5` or `SC_1`). -/
inductive ScopusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  | sc1
  deriving DecidableEq, Repr

/-- Dialectical disposition tagging each *Disputatio* resolution edge. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Exact `numObjections` count matching `FormalSumma/Structure/PrimaSecundae.lean`. -/
def canonNumObjections : ArticulusQ71Q73 → Nat
  | .q71_a2 | .q72_a2 => 4
  | .q71_a6           => 5
  | _                 => 3

/-- Exact `numSedContra` count matching `FormalSumma/Structure/PrimaSecundae.lean`. -/
def canonNumSedContra : ArticulusQ71Q73 → Nat
  | _ => 1

/-- Exact `resolutions.length` count matching `FormalSumma/Structure/PrimaSecundae.lean`
(`3` for `q72.a2` despite `4` objections because `OBJ_2` is resolved directly in *Respondeo*). -/
def canonNumResolutions : ArticulusQ71Q73 → Nat
  | .q71_a2 => 4
  | .q71_a6 => 5
  | _       => 3

/--
Total, negatively-guarded `Option ModusResponsionis` *Disputatio* table across all 25 articles of
`ST I-II, qq. 71–73`, matching `FormalSumma/Structure/PrimaSecundae.lean` and returning `none` on
every non-edge, out-of-range locus, or unmapped *ad* slot (including `q72.a2` and `q72.a4`).
-/
def canonDisputatioEdge (a : ArticulusQ71Q73) (src : FonsResolutionis)
    (tgt : ScopusDisputationis) : Option ModusResponsionis :=
  match a with
  | .q71_a2 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .distinguishedSecundumQuid
      | .res4, .obj4 => some .refutedPremise
      | _, _         => none
  | .q71_a3 =>
      match src, tgt with
      | .res1, .obj1 => some .distinguishedSecundumQuid
      | .res2, .obj2 => some .distinguishedSecundumQuid
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none
  | .q71_a4 | .q72_a7 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .distinguishedSecundumQuid
      | _, _         => none
  | .q71_a6 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | .res4, .obj4 => some .refutedPremise
      | .res5, .obj5 => some .refutedPremise
      | _, _         => none
  | .q72_a2 =>
      match src, tgt with
      | .res1,      .obj1 => some .refutedPremise
      | .respondeo, .obj2 => some .directRespondeo
      | .res2,      .obj3 => some .refutedPremise
      | .res3,      .obj4 => some .refutedPremise
      | _, _              => none
  | .q72_a4 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res1, .obj2 => some .refutedPremise
      | .res1, .obj3 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none
  | .q73_a8 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .distinguishedSecundumQuid
      | .res3, .obj3 => some .distinguishedSecundumQuid
      | _, _         => none
  | .q71_a1 | .q71_a5
  | .q72_a1 | .q72_a3 | .q72_a5 | .q72_a6 | .q72_a8 | .q72_a9
  | .q73_a1 | .q73_a2 | .q73_a3 | .q73_a4 | .q73_a5 | .q73_a6 | .q73_a7 | .q73_a9 | .q73_a10 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none

/-! ## First-Order Typed Carrier State (`100%` Rich Non-`Prop` Fields, `0` Bare `: Prop` Flags) -/

/--
First-order typed carrier state for cluster `I_II_Q71_Q73_DeVitiisEtPeccatis` parameterized over
domain `(U : Type)`. Every field is a typed Kernel/Corridor projection, relational/functional
predicate over `U`, `QualifiedPred` (preserving all Wave-2 `QualifiedPred (U × U)` comparative
gravity pairs), `DistinctioReEtRatione`, `Lex`, or total `Option` *Disputatio* map (`0` bare `: Prop`
flags, `0` unused fields, `0` `QualifiedPred α α` conflations).
-/
structure I_II_Q71_Q73_DeVitiisEtPeccatisState (U : Type) where
  /-- Explicit Scholastic, Aristotelian, and Patristic bridge premises (`IP-0711`..`IP-0715`). -/
  ip          : ImplicitPremisesI_II_Q71_Q73_DeVitiisEtPeccatis
  /-- Core `Prima Pars` ontology separating `actusPurusDeus` from composite substances and inherent accidents. -/
  ontologia   : OntologiaPrima U
  /-- Three-tier Thomistic modal hierarchy (`necessariumAbsolute`, `necessariumExSuppositione`, `conveniens`, `possibile`). -/
  ordoModalis : OrdoModalis
  /-- Uncreated divine *Actus Purus* anchoring `LexAeterna` and supreme offended-person dignity (`q. 71, a. 6`; `q. 73, a. 9`). -/
  deusActusPurus : U
  /-- Eternal law (`LexAeterna`) against which sin is formally measured (`ST I-II, q. 71, a. 6`). -/
  lexAeterna  : Lex U

  -- Complete 25-article negatively-guarded Disputatio table and corpus counts
  numObjections  : ArticulusQ71Q73 → Nat
  numSedContra   : ArticulusQ71Q73 → Nat
  numResolutions : ArticulusQ71Q73 → Nat
  disputatioEdge : ArticulusQ71Q73 → FonsResolutionis → ScopusDisputationis → Option ModusResponsionis

  -- Cross-treatise ActionCorridor & HabitusCorridor projections
  actusCorridor   : U → ActusCorridorSpec U U U
  habitusCorridor : U → HabitusCorridorSpec U FacultasMoralis Ratio

  -- Q71 aa. 1–6: Nature of vice and sin
  estVirtus                      : U → Prop
  estVitium                      : U → Prop
  estActusVirtutis               : U → Prop
  estActusPeccati                : U → Prop
  contrariusHabitus              : U → U → Prop
  contrariusActus                : U → U → Prop
  vitiumContraNaturam            : QualifiedPred U RespectusNaturae
  congruensNaturae               : U → RespectusNaturae → Prop
  gradusInterPotentiamEtActum    : U → OrdoPotentiaHabitusActus
  actusVitiiEiusdem              : U → U → Prop
  vitiumPeiusActu                : QualifiedPred (U × U) RespectusPeioris
  genusReatusPeccati             : U → GenusReatus
  simulInSubiectoCumVirtute      : QualifiedPred (U × U) RespectusCompatibilitatis
  destruitVirtutemStatim         : U → U → Prop
  modalitasCommissionisOmissionis : U → ModalitasPeccati
  estActusInteriorVoluntatis     : U → Prop
  estActusExteriorCommandatus    : U → Prop
  pertinetAdPeccatum             : U → U → Prop
  actusPraecedensCausaOmissionis : U → U → Prop
  formaActusAugustini            : U → FormaActusPeccati
  contraLegemAeternam            : U → Prop

  -- Q72 aa. 1–9: Specific distinction of sins
  ratioObiectiFormalis                : U → Ratio
  differuntSpeciePeccati              : U → U → Prop
  modusSpecificationisObiecti         : U → CausalitasModus
  delectatioPeccati                   : U → GenusDelectationis
  modusCausalitatisSpeciei            : GenusCausaAristotelica → CausalitasModus
  causaPeccatiInGenere                : GenusCausaAristotelica → U → Ratio
  distinctioRationumCausae            : DistinctioReEtRatione Ratio
  violatOrdinemProximumDirecte        : U → OrdoPeccati → Prop
  distinctioViolationisLegisEtOrdinis : DistinctioReEtRatione AspectusViolationis
  avertitAFineUltimoCaritatis         : U → Prop
  reparabilitasPrincipiiInterni       : U → StatusPrincipiiVitalis
  reatusPoenaeDeGenere                : GenusReatus → ReatusPoenae
  ordoDifferentiaeMortalisVenialis    : AspectusDifferentiaeReatus → OrdoDifferentiae
  commissioEtOmissioDifferunt         : QualifiedPred (U × U) RespectusMaterialisFormalis
  gradusProcessusPeccati              : U → GradusProcessusPeccati
  idemMotusPeccati                    : U → U → Prop
  processusDiversificatSpeciem        : QualifiedPred (U × U) RespectusProcessus
  deviatioAMedioVirtutis              : U → Option DeviatioAMedio
  mediumVirtutisOppositae             : U → MediumVirtutis
  modusCircumstantiaePeccati          : U → ModusCircumstantiae
  additNovamRepugnantiamRationi       : U → Prop

  -- Q73 aa. 1–10: Comparative gravity of sins
  connexioCumOmniPeccato              : U → Prop
  bonumCommutabileAppetitum           : U → U
  gradusRecessusARatione              : U → Nat
  graviusPeccatumCeterisParibus       : U → U → Prop
  dignitasObiectiMoralis              : U → Nat
  virtusDirecteOpposita               : U → U
  ordoVirtutisDirecteOppositae        : U → OrdoDignitatisVirtutis
  gravitasSecundumVirtutemOppositam   : CausalitasModus → Prop
  carnaleGraviusSpirituali            : QualifiedPred (U × U) RespectusGravitatis
  origoVoluntariaPeccati              : U → CausaPeccati
  ceterisParibusVoluntarium           : U → U → Prop
  mutatioVoluntariiAggravat           : ModificatioVoluntarii → Prop
  circumstantiaAggravatModis          : U → ModusCircumstantiaeAggravantis → Prop
  estNocumentum                       : U → Prop
  relatioNocumentiDe                  : U → U → RelatioNocumenti
  intentioNocumenti                   : U → U → Prop
  nocumentumImprovPerSe               : QualifiedPred (U × U) RespectusNocumenti
  personaOffensaPeccati               : U → U
  dignitasPersonae                    : U → Nat
  relatioIustitiaeOffensae            : RelatioIurisEtLegis U U
  personaPeccans                      : U → U → Prop
  exDeliberationePeccans              : U → Prop
  ratioAggravationisPersonae          : U → RatioAggravationisPersonae → Prop
  personaPeccansAggravat              : QualifiedPred (U × U) RespectusDeliberationis

/-! ## Total *Disputatio* Soundness & Shared Helpers -/

/-- Exact total *Disputatio* soundness across all 25 articles of `ST I-II, qq. 71–73` (positive and `= none` negative guards). -/
def DisputatioClusterSound {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  (∀ a : ArticulusQ71Q73, M.numObjections a = canonNumObjections a) ∧
  (∀ a : ArticulusQ71Q73, M.numSedContra a = canonNumSedContra a) ∧
  (∀ a : ArticulusQ71Q73, M.numResolutions a = canonNumResolutions a) ∧
  (∀ a : ArticulusQ71Q73, ∀ src : FonsResolutionis, ∀ tgt : ScopusDisputationis,
    M.disputatioEdge a src tgt = canonDisputatioEdge a src tgt)

/-- Standard 3-objection refutation helper with explicit `= none` negative guards. -/
def disputatio_3obj_refuted {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (a : ArticulusQ71Q73) : Prop :=
  M.numObjections a = 3 ∧
  M.numSedContra a = 1 ∧
  M.numResolutions a = 3 ∧
  M.disputatioEdge a .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge a .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge a .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge a .respondeo .obj1 = none ∧
  M.disputatioEdge a .res4 .obj4 = none

/-- Exact non-bijective *Disputatio* helper for `I-II.q72.a2` (`4 OBJ, 1 SC, 3 RES, DirectResp:OBJ_2`). -/
def disputatio_q72_a2_nonbij {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.numObjections .q72_a2 = 4 ∧
  M.numSedContra .q72_a2 = 1 ∧
  M.numResolutions .q72_a2 = 3 ∧
  M.disputatioEdge .q72_a2 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q72_a2 .respondeo .obj2 = some .directRespondeo ∧
  M.disputatioEdge .q72_a2 .res2 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q72_a2 .res3 .obj4 = some .refutedPremise ∧
  M.disputatioEdge .q72_a2 .res1 .obj2 = none ∧
  M.disputatioEdge .q72_a2 .res2 .obj2 = none ∧
  M.disputatioEdge .q72_a2 .res3 .obj2 = none ∧
  M.disputatioEdge .q72_a2 .res4 .obj4 = none

/-- Exact non-bijective many-to-many *Disputatio* helper for `I-II.q72.a4`
(`3 OBJ, 1 SC, 3 RES`: `RES_1 -> OBJ_1, OBJ_2, OBJ_3`; `RES_2 -> OBJ_2`; `RES_3 -> OBJ_3`). -/
def disputatio_q72_a4_nonbij {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.numObjections .q72_a4 = 3 ∧
  M.numSedContra .q72_a4 = 1 ∧
  M.numResolutions .q72_a4 = 3 ∧
  M.disputatioEdge .q72_a4 .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge .q72_a4 .res1 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q72_a4 .res1 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q72_a4 .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge .q72_a4 .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge .q72_a4 .res2 .obj1 = none ∧
  M.disputatioEdge .q72_a4 .res3 .obj1 = none ∧
  M.disputatioEdge .q72_a4 .respondeo .obj1 = none

/-! ## Article-Level First-Order Clauses Composing `RespondeoBody` -/

/-- `I-II.q71.a1`: Vice is a bad habit (`accidensInhaerens`) contrary to virtue, and sin is an evil human act (`estActusMalusSimpliciter`) contrary to a virtuous act (`IP-0711`). -/
def clause_q71_a1 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0711_contrarietas_natura_habitus_et_compatibilitas →
    (∀ v, M.estVitium v →
      ¬ M.estVirtus v ∧
      M.ontologia.gradus v = .accidensInhaerens ∧
      ∃ w, M.estVirtus w ∧ M.contrariusHabitus v w) ∧
    (∀ s, M.estActusPeccati s →
      estActusMalusSimpliciter (M.actusCorridor s) ∧
      ¬ M.estActusVirtutis s) ∧
    (∃ v w s b,
      M.estVitium v ∧ M.estVirtus w ∧ M.contrariusHabitus v w ∧
      M.estActusPeccati s ∧ M.estActusVirtutis b ∧ M.contrariusActus s b ∧
      estActusBonusSimpliciter (M.actusCorridor b))

/-- `I-II.q71.a2` (Divergence #1): Vice is *simpliciter* contrary to rational human nature, while modally compatible and existentially congruent *secundum quid* with particular sensitive appetite (`IP-0711`). -/
def clause_q71_a2 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0711_contrarietas_natura_habitus_et_compatibilitas →
    (∀ w, M.estVirtus w → M.congruensNaturae w .naturaRationalis) ∧
    (∀ v, M.estVitium v →
      M.vitiumContraNaturam.simpliciter v ∧
      M.vitiumContraNaturam.secundumQuid .naturaRationalis v ∧
      ¬ M.congruensNaturae v .naturaRationalis ∧
      M.ordoModalis.possibile (¬ M.vitiumContraNaturam.secundumQuid .naturaSensitivaParticularis v)) ∧
    (∃ vSens, M.estVitium vSens ∧
      M.vitiumContraNaturam.simpliciter vSens ∧
      ¬ M.vitiumContraNaturam.secundumQuid .naturaSensitivaParticularis vSens ∧
      M.congruensNaturae vSens .naturaSensitivaParticularis)

/-- `I-II.q71.a3` (Divergence #2): Habit stands midway between potency and act; a vicious act is *simpliciter* worse than a habit of the same vice (`actusVitiiEiusdem`), whereas the habit is worse *secundum quid* in permanence and proneness (`IP-0711`). -/
def clause_q71_a3 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0711_contrarietas_natura_habitus_et_compatibilitas →
    (∀ v, M.estVitium v → M.gradusInterPotentiamEtActum v = .habitusMedius) ∧
    (∀ a, M.estActusPeccati a → M.gradusInterPotentiamEtActum a = .actusPerfectus) ∧
    (∃ v a : U, M.estVitium v ∧ M.estActusPeccati a ∧ M.actusVitiiEiusdem a v) ∧
    (∀ v a : U, M.estVitium v → M.estActusPeccati a → M.actusVitiiEiusdem a v →
      ¬ M.vitiumPeiusActu.simpliciter (v, a) ∧
      ¬ M.vitiumPeiusActu.secundumQuid .inActuEtPerfectione (v, a) ∧
      M.vitiumPeiusActu.secundumQuid .inPermanentiDispositione (v, a) ∧
      M.vitiumPeiusActu.secundumQuid .inInclinationeAdMalum (v, a))

/-- `I-II.q71.a4` (Divergence #3 + `HabitusCorridorSpec`): Compatibility of sin with acquired vs. infused virtue (`estVirtusImperfectaSecundumQuid` vs. `estVirtusPerfectaSimpliciter`, `IP-0711`). -/
def clause_q71_a4 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0711_contrarietas_natura_habitus_et_compatibilitas →
    (∀ s w, M.estActusPeccati s → M.estVirtus w →
      ¬ M.simulInSubiectoCumVirtute.simpliciter (s, w) ∧
      ¬ M.simulInSubiectoCumVirtute.secundumQuid .secundumActum (s, w) ∧
      ((M.habitusCorridor w).origo = .acquisitusPerActus →
        M.simulInSubiectoCumVirtute.secundumQuid .secundumHabitum (s, w) ∧
        M.ordoModalis.possibile (M.simulInSubiectoCumVirtute.secundumQuid .secundumHabitum (s, w)) ∧
        ¬ M.destruitVirtutemStatim s w) ∧
      ((M.habitusCorridor w).origo = .infususADeo →
        estVirtusPerfectaSimpliciter (M.habitusCorridor w) ∧
        (M.genusReatusPeccati s = .peccatumMortale →
          M.destruitVirtutemStatim s w ∧
          ¬ M.simulInSubiectoCumVirtute.secundumQuid .secundumHabitum (s, w)) ∧
        (M.genusReatusPeccati s = .peccatumVeniale →
          M.simulInSubiectoCumVirtute.secundumQuid .secundumHabitum (s, w) ∧
          M.ordoModalis.possibile (M.simulInSubiectoCumVirtute.secundumQuid .secundumHabitum (s, w)) ∧
          ¬ M.destruitVirtutemStatim s w))) ∧
    (∃ wAcq wInf sMort sVen,
      M.estVirtus wAcq ∧ estVirtusImperfectaSecundumQuid (M.habitusCorridor wAcq) ∧
      M.estVirtus wInf ∧ (M.habitusCorridor wInf).origo = .infususADeo ∧
      M.estActusPeccati sMort ∧ M.genusReatusPeccati sMort = .peccatumMortale ∧
      M.estActusPeccati sVen ∧ M.genusReatusPeccati sVen = .peccatumVeniale)

/-- `I-II.q71.a5` (Divergence #4): Every sin (commission or omission) belongs to `actusHumanus` and binds an interior or preceding voluntary act via `pertinetAdPeccatum`, while omission may lack any exterior act (`IP-0712`). -/
def clause_q71_a5 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0712_actus_voluntarius_omissionis_et_lex_aeterna →
    (∀ s, M.estActusPeccati s →
      (M.actusCorridor s).genus = .actusHumanus ∧
      (M.modalitasCommissionisOmissionis s = .commissio →
        ∃ a, M.pertinetAdPeccatum a s ∧
          (M.estActusInteriorVoluntatis a ∨ M.estActusExteriorCommandatus a)) ∧
      (M.modalitasCommissionisOmissionis s = .omissio →
        (∃ a, M.estActusInteriorVoluntatis a ∧ M.pertinetAdPeccatum a s) ∨
        (∃ p, M.actusPraecedensCausaOmissionis p s ∧ M.pertinetAdPeccatum p s))) ∧
    (∃ sOm, M.estActusPeccati sOm ∧
      M.modalitasCommissionisOmissionis sOm = .omissio ∧
      ∀ e, M.estActusExteriorCommandatus e → ¬ M.pertinetAdPeccatum e sOm)

/-- `I-II.q71.a6`: Augustine's definition (*dictum vel factum vel concupitum contra legem aeternam*) fittingly unites voluntary `actusHumanus` with deformity against `lexAeterna` (`IP-0712`). -/
def clause_q71_a6 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0712_actus_voluntarius_omissionis_et_lex_aeterna →
    estLexVera M.lexAeterna ∧
    (∀ s, M.estActusPeccati s →
      (M.actusCorridor s).genus = .actusHumanus ∧
      M.contraLegemAeternam s ∧
      ¬ M.lexAeterna.praecipit s) ∧
    (∃ sDict sFact sConc,
      M.estActusPeccati sDict ∧ M.formaActusAugustini sDict = .dictum ∧
      M.estActusPeccati sFact ∧ M.formaActusAugustini sFact = .factum ∧
      M.estActusPeccati sConc ∧ M.formaActusAugustini sConc = .concupitum) ∧
    M.ordoModalis.conveniens (estLexVera M.lexAeterna) ∧
    ¬ M.ordoModalis.necessariumAbsolute (∃ s, M.estActusPeccati s)

/-- `I-II.q72.a1`: Sins differ specifically *per se* according to the formal `Ratio` of their objects rather than mere privation (`IP-0713`). -/
def clause_q72_a1 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0713_specificatio_per_obiectum_causas_et_triplicem_ordinem →
    (∀ s, M.estActusPeccati s → M.modusSpecificationisObiecti s = .perSe) ∧
    (∀ s₁ s₂, M.estActusPeccati s₁ → M.estActusPeccati s₂ →
      (M.differuntSpeciePeccati s₁ s₂ ↔
        M.distinctioRationumCausae.differensRatione
          (M.ratioObiectiFormalis s₁) (M.ratioObiectiFormalis s₂))) ∧
    (∃ s₁ s₂, M.estActusPeccati s₁ ∧ M.estActusPeccati s₂ ∧ M.differuntSpeciePeccati s₁ s₂)

/-- `I-II.q72.a2` (Divergence #5): Spiritual and carnal sins are mutually exclusive and exhaustive species distinguished by inordinate spiritual vs. bodily delight (`IP-0713`). -/
def clause_q72_a2 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0713_specificatio_per_obiectum_causas_et_triplicem_ordinem →
    (∀ s, M.estActusPeccati s →
      M.delectatioPeccati s = .spiritualis ∨ M.delectatioPeccati s = .carnalis) ∧
    (∀ s₁ s₂, M.estActusPeccati s₁ → M.estActusPeccati s₂ →
      M.delectatioPeccati s₁ ≠ M.delectatioPeccati s₂ → M.differuntSpeciePeccati s₁ s₂) ∧
    (∃ sSp sCa,
      M.estActusPeccati sSp ∧ M.delectatioPeccati sSp = .spiritualis ∧
      M.estActusPeccati sCa ∧ M.delectatioPeccati sCa = .carnalis)

/-- `I-II.q72.a3` (Divergence #6): Formal and final causes specify sins *per se*, whereas efficient and material causes diversify sins only *per accidens* (`IP-0713`). -/
def clause_q72_a3 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0713_specificatio_per_obiectum_causas_et_triplicem_ordinem →
    M.modusCausalitatisSpeciei .formalis = .perSe ∧
    M.modusCausalitatisSpeciei .finalis = .perSe ∧
    M.modusCausalitatisSpeciei .efficiens = .perAccidens ∧
    M.modusCausalitatisSpeciei .materialis = .perAccidens ∧
    (∀ s₁ s₂, M.estActusPeccati s₁ → M.estActusPeccati s₂ →
      (M.distinctioRationumCausae.differensRatione
        (M.causaPeccatiInGenere .formalis s₁) (M.causaPeccatiInGenere .formalis s₂) →
        M.differuntSpeciePeccati s₁ s₂) ∧
      (M.distinctioRationumCausae.differensRatione
        (M.causaPeccatiInGenere .finalis s₁) (M.causaPeccatiInGenere .finalis s₂) →
        M.differuntSpeciePeccati s₁ s₂)) ∧
    ¬ (∀ s₁ s₂, M.estActusPeccati s₁ → M.estActusPeccati s₂ →
        M.distinctioRationumCausae.differensRatione
          (M.causaPeccatiInGenere .materialis s₁) (M.causaPeccatiInGenere .materialis s₂) →
        M.differuntSpeciePeccati s₁ s₂) ∧
    ¬ (∀ s₁ s₂, M.estActusPeccati s₁ → M.estActusPeccati s₂ →
        M.distinctioRationumCausae.differensRatione
          (M.causaPeccatiInGenere .efficiens s₁) (M.causaPeccatiInGenere .efficiens s₂) →
        M.differuntSpeciePeccati s₁ s₂)

/-- `I-II.q72.a4` (Divergence #7): Every sin commonly opposes God by violating `LexAeterna`, yet sins divide specifically by the proximate due order *directly* violated (God, self, neighbor, `IP-0713`). -/
def clause_q72_a4 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0713_specificatio_per_obiectum_causas_et_triplicem_ordinem →
    M.distinctioViolationisLegisEtOrdinis.idemRe
      .contraLegemAeternamCommuniter .contraOrdinemProximum ∧
    M.distinctioViolationisLegisEtOrdinis.differensRatione
      .contraLegemAeternamCommuniter .contraOrdinemProximum ∧
    (∀ s₁ s₂ o₁ o₂, M.estActusPeccati s₁ → M.estActusPeccati s₂ →
      M.violatOrdinemProximumDirecte s₁ o₁ →
      M.violatOrdinemProximumDirecte s₂ o₂ →
      o₁ ≠ o₂ → M.differuntSpeciePeccati s₁ s₂) ∧
    (∃ sDeu sSei sPrx,
      M.estActusPeccati sDeu ∧ M.contraLegemAeternam sDeu ∧ M.violatOrdinemProximumDirecte sDeu .inDeum ∧
      M.estActusPeccati sSei ∧ M.contraLegemAeternam sSei ∧ M.violatOrdinemProximumDirecte sSei .inSeipsum ∧
      M.estActusPeccati sPrx ∧ M.contraLegemAeternam sPrx ∧ M.violatOrdinemProximumDirecte sPrx .inProximum)

/-- `I-II.q72.a5`: Mortal and venial sin differ constitutively by irreparable aversion from the ultimate end of charity versus reparable disorder preserving it, grounding eternal vs. temporal debt of punishment consequently (`IP-0714`). -/
def clause_q72_a5 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0714_differentia_constitutiva_motus_medium_et_circumstantia →
    M.reatusPoenaeDeGenere .peccatumMortale = .poenaAeterna ∧
    M.reatusPoenaeDeGenere .peccatumVeniale = .poenaTemporalis ∧
    M.ordoDifferentiaeMortalisVenialis .exDeordinationeCircaFinem = .differentiaConstitutiva ∧
    M.ordoDifferentiaeMortalisVenialis .exReatuPoenae = .differentiaConsequens ∧
    (∀ s, M.estActusPeccati s →
      (M.genusReatusPeccati s = .peccatumMortale ↔ M.avertitAFineUltimoCaritatis s) ∧
      (M.genusReatusPeccati s = .peccatumMortale →
        M.reparabilitasPrincipiiInterni s = .irreparabileAbIntrinseco) ∧
      (M.genusReatusPeccati s = .peccatumVeniale →
        ¬ M.avertitAFineUltimoCaritatis s ∧
        M.reparabilitasPrincipiiInterni s = .reparabileSalvoPrincipio)) ∧
    (∃ sMort sVen,
      M.estActusPeccati sMort ∧ estActusMalusSimpliciter (M.actusCorridor sMort) ∧
      M.genusReatusPeccati sMort = .peccatumMortale ∧
      M.estActusPeccati sVen ∧ estActusMalusSimpliciter (M.actusCorridor sVen) ∧
      M.genusReatusPeccati sVen = .peccatumVeniale)

/-- `I-II.q72.a6`: Commission and omission opposing the same formal object/precept differ *secundum quid* materially, not *simpliciter* or formally in species (`IP-0714`). -/
def clause_q72_a6 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0714_differentia_constitutiva_motus_medium_et_circumstantia →
    (∃ sCom sOm,
      M.estActusPeccati sCom ∧ M.estActusPeccati sOm ∧
      M.modalitasCommissionisOmissionis sCom = .commissio ∧
      M.modalitasCommissionisOmissionis sOm = .omissio ∧
      M.ratioObiectiFormalis sCom = M.ratioObiectiFormalis sOm) ∧
    (∀ sCom sOm,
      M.estActusPeccati sCom → M.estActusPeccati sOm →
      M.modalitasCommissionisOmissionis sCom = .commissio →
      M.modalitasCommissionisOmissionis sOm = .omissio →
      M.ratioObiectiFormalis sCom = M.ratioObiectiFormalis sOm →
        ¬ M.commissioEtOmissioDifferunt.simpliciter (sCom, sOm) ∧
        M.commissioEtOmissioDifferunt.secundumQuid .materialiter (sCom, sOm) ∧
        ¬ M.commissioEtOmissioDifferunt.secundumQuid .formaliter (sCom, sOm) ∧
        ¬ M.differuntSpeciePeccati sCom sOm)

/-- `I-II.q72.a7`: Thought, word, and deed within one continuous sinful movement mark progressive grades *secundum quid* rather than independent species *simpliciter* (`IP-0714`). -/
def clause_q72_a7 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0714_differentia_constitutiva_motus_medium_et_circumstantia →
    (∃ sCog sLoc sOp,
      M.estActusPeccati sCog ∧ M.gradusProcessusPeccati sCog = .cogitatio ∧
      M.estActusPeccati sLoc ∧ M.gradusProcessusPeccati sLoc = .locutio ∧
      M.estActusPeccati sOp  ∧ M.gradusProcessusPeccati sOp  = .opus ∧
      M.idemMotusPeccati sCog sLoc ∧ M.idemMotusPeccati sLoc sOp ∧ M.idemMotusPeccati sCog sOp) ∧
    (∀ s₁ s₂, M.estActusPeccati s₁ → M.estActusPeccati s₂ →
      M.idemMotusPeccati s₁ s₂ →
      M.gradusProcessusPeccati s₁ ≠ M.gradusProcessusPeccati s₂ →
        ¬ M.processusDiversificatSpeciem.simpliciter (s₁, s₂) ∧
        M.processusDiversificatSpeciem.secundumQuid .gradusUniusMotus (s₁, s₂) ∧
        ¬ M.processusDiversificatSpeciem.secundumQuid .speciesIndependens (s₁, s₂) ∧
        ¬ M.differuntSpeciePeccati s₁ s₂)

/-- `I-II.q72.a8`: Excess and deficiency departing in contrary directions from the virtuous mean (`mediumRei` or `mediumRationis`) constitute distinct species of sin (`IP-0714`). -/
def clause_q72_a8 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0714_differentia_constitutiva_motus_medium_et_circumstantia →
    (∀ s₁ s₂, M.estActusPeccati s₁ → M.estActusPeccati s₂ →
      M.deviatioAMedioVirtutis s₁ = some .abundantia →
      M.deviatioAMedioVirtutis s₂ = some .defectus →
      M.differuntSpeciePeccati s₁ s₂) ∧
    (∃ sEx sDef sRei,
      M.estActusPeccati sEx ∧ M.deviatioAMedioVirtutis sEx = some .abundantia ∧
      M.mediumVirtutisOppositae sEx = .mediumRationis ∧
      M.estActusPeccati sDef ∧ M.deviatioAMedioVirtutis sDef = some .defectus ∧
      M.mediumVirtutisOppositae sDef = .mediumRationis ∧
      M.estActusPeccati sRei ∧ M.mediumVirtutisOppositae sRei = .mediumRei)

/-- `I-II.q72.a9`: A circumstance is ontologically accidental (`aptitudoAdSubiectum`) and diversifies species iff it enters the condition of the object with new repugnance to reason (`IP-0714`). -/
def clause_q72_a9 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0714_differentia_constitutiva_motus_medium_et_circumstantia →
    (∀ s, M.estActusPeccati s →
      M.ontologia.aptitudoAdSubiectum s ∧
      (M.modusCircumstantiaePeccati s = .inCondicioneObiecti ↔
        M.additNovamRepugnantiamRationi s)) ∧
    (∃ sMer sCond,
      M.estActusPeccati sMer ∧ M.modusCircumstantiaePeccati sMer = .mereAccidens ∧
      M.estActusPeccati sCond ∧ M.modusCircumstantiaePeccati sCond = .inCondicioneObiecti ∧
      M.differuntSpeciePeccati sMer sCond)

/-- `I-II.q73.a1`: Sins are not mutually connected on the side of diverse mutable goods, though every mortal sin severs charity (`IP-0715`). -/
def clause_q73_a1 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    (∀ s, M.estActusPeccati s → ¬ M.connexioCumOmniPeccato s) ∧
    (∃ s₁ s₂, M.estActusPeccati s₁ ∧ M.estActusPeccati s₂ ∧
      M.bonumCommutabileAppetitum s₁ ≠ M.bonumCommutabileAppetitum s₂) ∧
    (∀ s, M.estActusPeccati s → M.genusReatusPeccati s = .peccatumMortale →
      M.avertitAFineUltimoCaritatis s)

/-- `I-II.q73.a2`: Anti-Stoic inequality of sins measured by degree of departure from reason (`IP-0715`). -/
def clause_q73_a2 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    (∀ s₁ s₂, M.estActusPeccati s₁ → M.estActusPeccati s₂ →
      (M.graviusPeccatumCeterisParibus s₁ s₂ ↔
        M.gradusRecessusARatione s₁ > M.gradusRecessusARatione s₂)) ∧
    (∃ sGrav sLev,
      M.estActusPeccati sGrav ∧ M.estActusPeccati sLev ∧
      M.graviusPeccatumCeterisParibus sGrav sLev)

/-- `I-II.q73.a3`: Gravity of sins varies *per se* with the dignity of their objects, *ceteris paribus* (`IP-0715`). -/
def clause_q73_a3 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    (∃ sAlta sIma,
      M.estActusPeccati sAlta ∧ M.estActusPeccati sIma ∧
      M.dignitasObiectiMoralis (M.actusCorridor sAlta).obiectumExterius >
        M.dignitasObiectiMoralis (M.actusCorridor sIma).obiectumExterius ∧
      M.graviusPeccatumCeterisParibus sAlta sIma)

/-- `I-II.q73.a4`: Gravity follows the dignity of the virtue directly (*per se*, not universally *per accidens*) opposed—theological excelling moral and intellectual (`IP-0715`). -/
def clause_q73_a4 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    M.gravitasSecundumVirtutemOppositam .perSe ∧
    ¬ M.gravitasSecundumVirtutemOppositam .perAccidens ∧
    (∀ s, M.estActusPeccati s → M.estVirtus (M.virtusDirecteOpposita s)) ∧
    (∃ sTheol sMor,
      M.estActusPeccati sTheol ∧ M.ordoVirtutisDirecteOppositae sTheol = .virtusTheologica ∧
      M.estActusPeccati sMor ∧ M.ordoVirtutisDirecteOppositae sMor = .virtusMoralisVelIntellectualis ∧
      M.graviusPeccatumCeterisParibus sTheol sMor)

/-- `I-II.q73.a5`: Preserving Wave-2 `QualifiedPred (U × U)`, spiritual sins exceed carnal sins in guilt *simpliciter*, while carnal sins carry greater shame/infamy *secundum quid* (`IP-0715`). -/
def clause_q73_a5 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    (∃ sSp sCa,
      M.estActusPeccati sSp ∧ M.delectatioPeccati sSp = .spiritualis ∧
      M.estActusPeccati sCa ∧ M.delectatioPeccati sCa = .carnalis ∧
      M.graviusPeccatumCeterisParibus sSp sCa) ∧
    (∀ sCa sSp,
      M.estActusPeccati sCa → M.delectatioPeccati sCa = .carnalis →
      M.estActusPeccati sSp → M.delectatioPeccati sSp = .spiritualis →
        ¬ M.carnaleGraviusSpirituali.simpliciter (sCa, sSp) ∧
        ¬ M.carnaleGraviusSpirituali.secundumQuid .culpa (sCa, sSp) ∧
        M.carnaleGraviusSpirituali.secundumQuid .turpitudoEtInfamia (sCa, sSp))

/-- `I-II.q73.a6` (Divergence #8): Gravity scales with voluntariness (`augetVoluntarium` aggravates, `diminuitVoluntarium` does not; deliberate malice > weakness/passion or ignorance under `ceterisParibusVoluntarium`, `IP-0715`). -/
def clause_q73_a6 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    M.mutatioVoluntariiAggravat .augetVoluntarium ∧
    ¬ M.mutatioVoluntariiAggravat .diminuitVoluntarium ∧
    (∀ s₁ s₂, M.estActusPeccati s₁ → M.estActusPeccati s₂ →
      M.ceterisParibusVoluntarium s₁ s₂ →
      ((M.origoVoluntariaPeccati s₁ = .exCertaMalitia ∧
        (M.origoVoluntariaPeccati s₂ = .exInfirmitate ∨ M.origoVoluntariaPeccati s₂ = .exIgnorantia)) →
        M.graviusPeccatumCeterisParibus s₁ s₂) ∧
      ((M.origoVoluntariaPeccati s₁ = .exInfirmitate ∧
        M.origoVoluntariaPeccati s₂ = .exIgnorantia) →
        M.graviusPeccatumCeterisParibus s₁ s₂)) ∧
    (∃ sMal sInf sIgn,
      M.estActusPeccati sMal ∧ M.origoVoluntariaPeccati sMal = .exCertaMalitia ∧
      M.estActusPeccati sInf ∧ M.origoVoluntariaPeccati sInf = .exInfirmitate ∧
      M.estActusPeccati sIgn ∧ M.origoVoluntariaPeccati sIgn = .exIgnorantia ∧
      M.ceterisParibusVoluntarium sMal sInf ∧ M.ceterisParibusVoluntarium sInf sIgn)

/-- `I-II.q73.a7`: Three modes by which a circumstance aggravates sin (`mutatSpeciem` when entering `.inCondicioneObiecti`, `multiplicatEandemSpeciem`, `augetDeordinationem`, `IP-0715`). -/
def clause_q73_a7 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    (∀ s, M.estActusPeccati s →
      (M.circumstantiaAggravatModis s .mutatSpeciem ↔
        M.modusCircumstantiaePeccati s = .inCondicioneObiecti)) ∧
    (∃ sMut sMult sAug,
      M.estActusPeccati sMut  ∧ M.circumstantiaAggravatModis sMut .mutatSpeciem ∧
      M.estActusPeccati sMult ∧ M.circumstantiaAggravatModis sMult .multiplicatEandemSpeciem ∧
      M.estActusPeccati sAug  ∧ M.circumstantiaAggravatModis sAug .augetDeordinationem)

/-- `I-II.q73.a8` (Divergence #9): Preserving Wave-2 `nocumentumImprovPerSe : QualifiedPred (U × U) RespectusNocumenti`, foreseen harm aggravates `.directe` (recording `intentioNocumenti` when intended), unforeseen *per se* harm aggravates `.indirecte` (`¬ simpliciter`), and unforeseen *per accidens* harm does not aggravate (`IP-0715`). -/
def clause_q73_a8 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    (∃ nPI nPNI nPSe nPAcc s,
      M.estActusPeccati s ∧
      M.estNocumentum nPI   ∧ M.relatioNocumentiDe nPI s   = .praevisumEtIntentum ∧
      M.estNocumentum nPNI  ∧ M.relatioNocumentiDe nPNI s  = .praevisumNonIntentum ∧
      M.estNocumentum nPSe  ∧ M.relatioNocumentiDe nPSe s  = .necPraevisumNecIntentumPerSe ∧
      M.estNocumentum nPAcc ∧ M.relatioNocumentiDe nPAcc s = .necPraevisumNecIntentumPerAccidens) ∧
    (∀ n s : U, M.estNocumentum n → M.estActusPeccati s →
      (M.relatioNocumentiDe n s = .praevisumEtIntentum → M.intentioNocumenti s n) ∧
      ((M.relatioNocumentiDe n s = .praevisumEtIntentum ∨
        M.relatioNocumentiDe n s = .praevisumNonIntentum) →
        M.nocumentumImprovPerSe.secundumQuid .directe (n, s)) ∧
      (M.relatioNocumentiDe n s = .necPraevisumNecIntentumPerSe →
        ¬ M.nocumentumImprovPerSe.simpliciter (n, s) ∧
        M.nocumentumImprovPerSe.secundumQuid .indirecte (n, s)) ∧
      (M.relatioNocumentiDe n s = .necPraevisumNecIntentumPerAccidens →
        ¬ M.nocumentumImprovPerSe.simpliciter (n, s) ∧
        ¬ M.nocumentumImprovPerSe.secundumQuid .directe (n, s) ∧
        ¬ M.nocumentumImprovPerSe.secundumQuid .indirecte (n, s)))

/-- `I-II.q73.a9`: Dignity of the offended person aggravates sin under justice alterity (`ipsaResIusta`, `estAlteritas`), culminating in offense against `deusActusPurus` (`IP-0715`). -/
def clause_q73_a9 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    M.ontologia.gradus M.deusActusPurus = .actusPurusDeus ∧
    (∀ s, M.estActusPeccati s →
      M.relatioIustitiaeOffensae.ipsaResIusta s ∧
      M.relatioIustitiaeOffensae.estAlteritas s) ∧
    (∃ sDeu sHom,
      M.estActusPeccati sDeu ∧ M.personaOffensaPeccati sDeu = M.deusActusPurus ∧
      M.estActusPeccati sHom ∧ M.personaOffensaPeccati sHom ≠ M.deusActusPurus ∧
      M.dignitasPersonae (M.personaOffensaPeccati sDeu) >
        M.dignitasPersonae (M.personaOffensaPeccati sHom) ∧
      M.graviusPeccatumCeterisParibus sDeu sHom)

/-- `I-II.q73.a10` (Divergence #10): Preserving Wave-2 `personaPeccansAggravat : QualifiedPred (U × U) RespectusDeliberationis`, excellence of the sinning person aggravates deliberate sin on all three substantive grounds (obligation, gratitude, scandal), while allowing modal mitigation in sudden passion (`IP-0715`). -/
def clause_q73_a10 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  M.ip.ip_0715_inaequalitas_gravitatis_voluntarium_nocumentum_et_persona →
    (∃ pDelib sDelib pPass sPass,
      M.personaPeccans pDelib sDelib ∧ M.exDeliberationePeccans sDelib ∧
      M.personaPeccans pPass sPass ∧ ¬ M.exDeliberationePeccans sPass ∧
      ¬ M.personaPeccansAggravat.secundumQuid .exSubreptionePassionis (pPass, sPass)) ∧
    (∀ p s : U, M.personaPeccans p s →
      ¬ M.personaPeccansAggravat.simpliciter (p, s) ∧
      (M.exDeliberationePeccans s →
        M.personaPeccansAggravat.secundumQuid .exDeliberatione (p, s) ∧
        M.ratioAggravationisPersonae s .maiorObligatioStatus ∧
        M.ratioAggravationisPersonae s .maiorGratitudoDebita ∧
        M.ratioAggravationisPersonae s .inducitScandalum) ∧
      (¬ M.exDeliberationePeccans s →
        M.ordoModalis.possibile
          (¬ M.personaPeccansAggravat.secundumQuid .exSubreptionePassionis (p, s))))

/-! ## Master Cluster Body (`RespondeoBody`) -/

/-- Question 71 sub-conjunction (`I-II.q71.a1` – `I-II.q71.a6`). -/
def RespondeoBodyQ71 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  clause_q71_a1 M ∧ clause_q71_a2 M ∧ clause_q71_a3 M ∧
  clause_q71_a4 M ∧ clause_q71_a5 M ∧ clause_q71_a6 M

/-- Question 72 sub-conjunction (`I-II.q72.a1` – `I-II.q72.a9`). -/
def RespondeoBodyQ72 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  clause_q72_a1 M ∧ clause_q72_a2 M ∧ clause_q72_a3 M ∧
  clause_q72_a4 M ∧ clause_q72_a5 M ∧ clause_q72_a6 M ∧
  clause_q72_a7 M ∧ clause_q72_a8 M ∧ clause_q72_a9 M

/-- Question 73 sub-conjunction (`I-II.q73.a1` – `I-II.q73.a10`). -/
def RespondeoBodyQ73 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  clause_q73_a1 M ∧ clause_q73_a2 M ∧ clause_q73_a3 M ∧
  clause_q73_a4 M ∧ clause_q73_a5 M ∧ clause_q73_a6 M ∧
  clause_q73_a7 M ∧ clause_q73_a8 M ∧ clause_q73_a9 M ∧
  clause_q73_a10 M

/--
Master first-order `RespondeoBody` across all 25 articles of `ST I-II, qq. 71–73`,
conjoining `IP-0711..IP-0715`, total negatively-guarded `DisputatioClusterSound`,
and per-question doctrinal sub-conjunctions `RespondeoBodyQ71`, `RespondeoBodyQ72`, `RespondeoBodyQ73`.
-/
def RespondeoBody {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U) : Prop :=
  allNonPhysicalIP M.ip ∧
  DisputatioClusterSound M ∧
  RespondeoBodyQ71 M ∧
  RespondeoBodyQ72 M ∧
  RespondeoBodyQ73 M

private theorem extract_3obj {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hD : DisputatioClusterSound M) (a : ArticulusQ71Q73)
    (hO : canonNumObjections a = 3) (hR : canonNumResolutions a = 3)
    (h1 : canonDisputatioEdge a .res1 .obj1 = some .refutedPremise)
    (h2 : canonDisputatioEdge a .res2 .obj2 = some .refutedPremise)
    (h3 : canonDisputatioEdge a .res3 .obj3 = some .refutedPremise)
    (hN1 : canonDisputatioEdge a .respondeo .obj1 = none)
    (hN4 : canonDisputatioEdge a .res4 .obj4 = none) :
    disputatio_3obj_refuted M a :=
  ⟨(hD.1 a).trans hO, hD.2.1 a, (hD.2.2.1 a).trans hR,
   (hD.2.2.2 a .res1 .obj1).trans h1,
   (hD.2.2.2 a .res2 .obj2).trans h2,
   (hD.2.2.2 a .res3 .obj3).trans h3,
   (hD.2.2.2 a .respondeo .obj1).trans hN1,
   (hD.2.2.2 a .res4 .obj4).trans hN4⟩

/-! ## Quaestio 71: De vitiis et peccatis secundum seipsa (`I-II.q71.a1` – `I-II.q71.a6`) -/

/--
@provenance st_id="I-II.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Virtus", "Habitus", "Essentia", "Natura", "Ratio"]
@english_summary "Vice is an inherent accidental bad habit directly contrary to virtue according to reason, and sin is an evil human act (estActusMalusSimpliciter) contrary to a virtuous act (IP-0711). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q71_a1 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (∀ v, M.estVitium v →
      ¬ M.estVirtus v ∧
      M.ontologia.aptitudoAdSubiectum v ∧
      M.ontologia.inhaerentiaActualis v ∧
      ∃ w, M.estVirtus w ∧ M.contrariusHabitus v w) ∧
    (∀ s, M.estActusPeccati s →
      estActusMalusSimpliciter (M.actusCorridor s) ∧ ¬ M.estActusVirtutis s) ∧
    (∃ v w s b,
      M.estVitium v ∧ M.estVirtus w ∧ M.contrariusHabitus v w ∧
      M.estActusPeccati s ∧ M.estActusVirtutis b ∧ M.contrariusActus s b ∧
      estActusBonusSimpliciter (M.actusCorridor b)) ∧
    disputatio_3obj_refuted M .q71_a1 := by
  have hIP := hB.1.1
  have _hBr := M.ip.bridge_ip_0711_qualificatio_et_modalitas hIP
  have ⟨hVit, hPec, hWit⟩ := hB.2.2.1.1 hIP
  refine ⟨fun v hv => ?_, hPec, hWit,
    extract_3obj M hB.2.1 .q71_a1 rfl rfl rfl rfl rfl rfl rfl⟩
  have ⟨hNV, hGr, hCW⟩ := hVit v hv
  exact ⟨hNV, M.ontologia.accidens_aptitudo v (Or.inl hGr),
    M.ontologia.inhaerens_actualis v hGr, hCW⟩

/--
@provenance st_id="I-II.q71.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Natura", "Ratio", "Simpliciter", "SecundumQuid", "Virtus"]
@english_summary "Vice is simpliciter contrary to human rational nature, while modally compatible and existentially congruent secundum quid with particular sensitive appetite (IP-0711). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q71_a2 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (∀ w, M.estVirtus w → M.congruensNaturae w .naturaRationalis) ∧
    (∀ v, M.estVitium v →
      M.vitiumContraNaturam.simpliciter v ∧
      M.vitiumContraNaturam.secundumQuid .naturaRationalis v ∧
      ¬ M.congruensNaturae v .naturaRationalis ∧
      M.ordoModalis.possibile (¬ M.vitiumContraNaturam.secundumQuid .naturaSensitivaParticularis v)) ∧
    (∃ vSens, M.estVitium vSens ∧
      M.vitiumContraNaturam.simpliciter vSens ∧
      ¬ M.vitiumContraNaturam.secundumQuid .naturaSensitivaParticularis vSens ∧
      M.congruensNaturae vSens .naturaSensitivaParticularis) ∧
    M.numObjections .q71_a2 = 4 ∧
    M.disputatioEdge .q71_a2 .res3 .obj3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q71_a2 .res5 .obj5 = none := by
  have hIP := hB.1.1
  have _hBr := M.ip.bridge_ip_0711_qualificatio_et_modalitas hIP
  have ⟨hVirt, hVit, hSens⟩ := hB.2.2.1.2.1 hIP
  exact ⟨hVirt, hVit, hSens, hB.2.1.1 .q71_a2,
    hB.2.1.2.2.2 .q71_a2 .res3 .obj3,
    hB.2.1.2.2.2 .q71_a2 .res5 .obj5⟩

/--
@provenance st_id="I-II.q71.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Habitus", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Because a habit stands midway between potency and act, a vicious act is simpliciter worse than a habit of that same vice (actusVitiiEiusdem), while the habit is worse secundum quid in permanence and inclination (IP-0711). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q71_a3 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (∀ v, M.estVitium v → M.gradusInterPotentiamEtActum v = .habitusMedius) ∧
    (∀ a, M.estActusPeccati a → M.gradusInterPotentiamEtActum a = .actusPerfectus) ∧
    (∃ v a : U, M.estVitium v ∧ M.estActusPeccati a ∧ M.actusVitiiEiusdem a v) ∧
    (∀ v a : U, M.estVitium v → M.estActusPeccati a → M.actusVitiiEiusdem a v →
      (¬ M.vitiumPeiusActu.simpliciter (v, a) ∧
        M.vitiumPeiusActu.secundumQuid .inPermanentiDispositione (v, a)) ∧
      (¬ M.vitiumPeiusActu.simpliciter (v, a) ∧
        M.vitiumPeiusActu.secundumQuid .inInclinationeAdMalum (v, a)) ∧
      ¬ M.vitiumPeiusActu.secundumQuid .inActuEtPerfectione (v, a)) ∧
    M.disputatioEdge .q71_a3 .res1 .obj1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q71_a3 .res2 .obj2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q71_a3 .res3 .obj3 = some .refutedPremise ∧
    M.disputatioEdge .q71_a3 .respondeo .obj1 = none := by
  have hIP := hB.1.1
  have hBr := M.ip.bridge_ip_0711_qualificatio_et_modalitas hIP
  have ⟨hMed, hPerf, hWit, hRel⟩ := hB.2.2.1.2.2.1 hIP
  refine ⟨hMed, hPerf, hWit, ?_,
    hB.2.1.2.2.2 .q71_a3 .res1 .obj1,
    hB.2.1.2.2.2 .q71_a3 .res2 .obj2,
    hB.2.1.2.2.2 .q71_a3 .res3 .obj3,
    hB.2.1.2.2.2 .q71_a3 .respondeo .obj1⟩
  intro v a hv ha hav
  have ⟨hNSimp, hNAct, hPerm, hIncl⟩ := hRel v a hv ha hav
  exact ⟨hBr.1 M.vitiumPeiusActu (v, a) .inPermanentiDispositione hNSimp hPerm,
         hBr.1 M.vitiumPeiusActu (v, a) .inInclinationeAdMalum hNSimp hIncl,
         hNAct⟩

/--
@provenance st_id="I-II.q71.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "PeccatumMortale", "PeccatumVeniale", "Possibile", "Simpliciter", "SecundumQuid"]
@english_summary "A sinful act cannot coexist with virtue in act, yet coexists secundum habitum without immediate destruction of acquired virtue (estVirtusImperfectaSecundumQuid); mortal sin immediately destroys infused virtue (estVirtusPerfectaSimpliciter), whereas venial sin does not (IP-0711). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q71_a4 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (∀ s w, M.estActusPeccati s → M.estVirtus w →
      ¬ M.simulInSubiectoCumVirtute.simpliciter (s, w) ∧
      ¬ M.simulInSubiectoCumVirtute.secundumQuid .secundumActum (s, w) ∧
      ((M.habitusCorridor w).origo = .acquisitusPerActus →
        (¬ M.simulInSubiectoCumVirtute.simpliciter (s, w) ∧
          M.simulInSubiectoCumVirtute.secundumQuid .secundumHabitum (s, w)) ∧
        ¬ M.destruitVirtutemStatim s w) ∧
      ((M.habitusCorridor w).origo = .infususADeo →
        estVirtusPerfectaSimpliciter (M.habitusCorridor w) ∧
        (M.genusReatusPeccati s = .peccatumMortale →
          M.destruitVirtutemStatim s w ∧
          ¬ M.simulInSubiectoCumVirtute.secundumQuid .secundumHabitum (s, w)) ∧
        (M.genusReatusPeccati s = .peccatumVeniale →
          M.ordoModalis.possibile (M.simulInSubiectoCumVirtute.secundumQuid .secundumHabitum (s, w)) ∧
          ¬ M.destruitVirtutemStatim s w))) ∧
    (∃ wAcq, M.estVirtus wAcq ∧ ¬ estVirtusPerfectaSimpliciter (M.habitusCorridor wAcq)) ∧
    M.disputatioEdge .q71_a4 .res3 .obj3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q71_a4 .respondeo .obj3 = none := by
  have hIP := hB.1.1
  have hBr := M.ip.bridge_ip_0711_qualificatio_et_modalitas hIP
  have ⟨hUniv, hWit⟩ := hB.2.2.1.2.2.2.1 hIP
  rcases hWit with ⟨wAcq, _, _, _, hWAcq, hImpAcq, _⟩
  refine ⟨fun s w hs hw => ?_,
    ⟨wAcq, hWAcq, virtus_imperfecta_non_est_perfecta (M.habitusCorridor wAcq) hImpAcq⟩,
    hB.2.1.2.2.2 .q71_a4 .res3 .obj3,
    hB.2.1.2.2.2 .q71_a4 .respondeo .obj3⟩
  have ⟨hNSimp, hNAct, hAcq, hInf⟩ := hUniv s w hs hw
  refine ⟨hNSimp, hNAct, fun hO => ?_, fun hO => ?_⟩
  · have ⟨hHab, _, hNDest⟩ := hAcq hO
    exact ⟨hBr.1 M.simulInSubiectoCumVirtute (s, w) .secundumHabitum hNSimp hHab, hNDest⟩
  · have ⟨hPerf, hMort, hVen⟩ := hInf hO
    exact ⟨hPerf, hMort, fun hGV => ⟨(hVen hGV).2.1, (hVen hGV).2.2⟩⟩

/--
@provenance st_id="I-II.q71.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Voluntarium", "PerSe", "PerAccidens"]
@english_summary "Every sin belongs to actusHumanus (distinct from actusHominis) and includes a linked voluntary act (pertinetAdPeccatum), even when a sin of omission lacks any exterior act (IP-0712). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q71_a5 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ s, M.estActusPeccati s →
      (M.actusCorridor s).genus = .actusHumanus ∧
      (M.actusCorridor s).genus ≠ .actusHominis ∧
      (M.modalitasCommissionisOmissionis s = .omissio →
        (∃ a, M.estActusInteriorVoluntatis a ∧ M.pertinetAdPeccatum a s) ∨
        (∃ p, M.actusPraecedensCausaOmissionis p s ∧ M.pertinetAdPeccatum p s))) ∧
    (∃ sOm, M.estActusPeccati sOm ∧
      M.modalitasCommissionisOmissionis sOm = .omissio ∧
      ∀ e, M.estActusExteriorCommandatus e → ¬ M.pertinetAdPeccatum e sOm) ∧
    disputatio_3obj_refuted M .q71_a5 := by
  have hIP := hB.1.2.1
  have hActSep := (M.ip.bridge_ip_0712_lex_aeterna_et_actus_humanus hIP).1
  have ⟨hUniv, hOmWit⟩ := hB.2.2.1.2.2.2.2.1 hIP
  refine ⟨hActSep, fun s hs => ?_, hOmWit,
    extract_3obj M hB.2.1 .q71_a5 rfl rfl rfl rfl rfl rfl rfl⟩
  have ⟨hHum, _, hOm⟩ := hUniv s hs
  have hNotHom : (M.actusCorridor s).genus ≠ .actusHominis := by
    rw [hHum]; exact hActSep
  exact ⟨hHum, hNotHom, hOm⟩

/--
@provenance st_id="I-II.q71.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "LexAeterna", "ActusHumanus", "Ratio", "Voluntarium", "Possibile"]
@english_summary "Sin is fittingly defined (Augustine) as word, deed, or desire contrary to LexAeterna satisfying all four estLexVera conditions via IP-0712. [RES_1..5->OBJ_1..5:REFUTED_PREMISE]"
-/
theorem thm_I_II_q71_a6 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (M.lexAeterna.estOrdinatioRationis ∧
      M.lexAeterna.adBonumCommune ∧
      M.lexAeterna.aCuraCommunitatis ∧
      M.lexAeterna.promulgatio) ∧
    M.ordoModalis.possibile (estLexVera M.lexAeterna) ∧
    (∀ s, M.estActusPeccati s → M.contraLegemAeternam s ∧ ¬ M.lexAeterna.praecipit s) ∧
    (∃ sDict sFact sConc,
      M.estActusPeccati sDict ∧ M.formaActusAugustini sDict = .dictum ∧
      M.estActusPeccati sFact ∧ M.formaActusAugustini sFact = .factum ∧
      M.estActusPeccati sConc ∧ M.formaActusAugustini sConc = .concupitum) ∧
    M.numObjections .q71_a6 = 5 ∧
    M.disputatioEdge .q71_a6 .res5 .obj5 = some .refutedPremise ∧
    M.disputatioEdge .q71_a6 .respondeo .obj5 = none := by
  have hIP := hB.1.2.1
  have hBr := M.ip.bridge_ip_0712_lex_aeterna_et_actus_humanus hIP
  have ⟨hLex, hSins, hForms, hConv, _⟩ := hB.2.2.1.2.2.2.2.2 hIP
  exact ⟨hBr.2.1 M.lexAeterna hLex,
    hBr.2.2 M.ordoModalis (estLexVera M.lexAeterna) hConv,
    fun s hs => ⟨(hSins s hs).2.1, (hSins s hs).2.2⟩,
    hForms,
    hB.2.1.1 .q71_a6,
    hB.2.1.2.2.2 .q71_a6 .res5 .obj5,
    hB.2.1.2.2.2 .q71_a6 .respondeo .obj5⟩

/-! ## Quaestio 72: De distinctione peccatorum (`I-II.q72.a1` – `I-II.q72.a9`) -/

/--
@provenance st_id="I-II.q72.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "PerSe", "PerAccidens", "Ratio"]
@english_summary "Sins differ specifically per se (distinct from per accidens) according to the formal Ratio of their objects rather than mere privation (IP-0713). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q72_a1 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (∀ s, M.estActusPeccati s →
      M.modusSpecificationisObiecti s = .perSe ∧
      M.modusSpecificationisObiecti s ≠ .perAccidens) ∧
    (∃ s₁ s₂, M.estActusPeccati s₁ ∧ M.estActusPeccati s₂ ∧ M.differuntSpeciePeccati s₁ s₂) ∧
    disputatio_3obj_refuted M .q72_a1 := by
  have hIP := hB.1.2.2.1
  have hCausSep := (M.ip.bridge_ip_0713_causae_et_distinctio hIP).1
  have ⟨hPerSe, _, hWit⟩ := hB.2.2.2.1.1 hIP
  refine ⟨fun s hs => ?_, hWit,
    extract_3obj M hB.2.1 .q72_a1 rfl rfl rfl rfl rfl rfl rfl⟩
  have hPS := hPerSe s hs
  have hNPA : M.modusSpecificationisObiecti s ≠ .perAccidens := by
    rw [hPS]; exact hCausSep
  exact ⟨hPS, hNPA⟩

/--
@provenance st_id="I-II.q72.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Essentia", "ActusHumanus"]
@english_summary "Spiritual and carnal sins are exhaustive and mutually exclusive species differentiated by spiritual vs. bodily delight (IP-0713). Non-bijective Disputatio (4 OBJ, 1 SC, 3 RES): RES_1->OBJ_1, DirectResp:OBJ_2, RES_2->OBJ_3, RES_3->OBJ_4."
-/
theorem thm_I_II_q72_a2 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (∀ s, M.estActusPeccati s →
      M.delectatioPeccati s = .spiritualis ∨ M.delectatioPeccati s = .carnalis) ∧
    (∃ sSp sCa,
      M.estActusPeccati sSp ∧ M.delectatioPeccati sSp = .spiritualis ∧
      M.estActusPeccati sCa ∧ M.delectatioPeccati sCa = .carnalis ∧
      M.differuntSpeciePeccati sSp sCa) ∧
    disputatio_q72_a2_nonbij M := by
  have hIP := hB.1.2.2.1
  have _hBr := M.ip.bridge_ip_0713_causae_et_distinctio hIP
  have ⟨hExh, hDiff, sSp, sCa, hSp, hDSp, hCa, hDCa⟩ := hB.2.2.2.1.2.1 hIP
  have hNe : M.delectatioPeccati sSp ≠ M.delectatioPeccati sCa := by
    rw [hDSp, hDCa]; decide
  exact ⟨hExh, ⟨sSp, sCa, hSp, hDSp, hCa, hDCa, hDiff sSp sCa hSp hCa hNe⟩,
    ⟨hB.2.1.1 .q72_a2, hB.2.1.2.1 .q72_a2, hB.2.1.2.2.1 .q72_a2,
     hB.2.1.2.2.2 .q72_a2 .res1 .obj1,
     hB.2.1.2.2.2 .q72_a2 .respondeo .obj2,
     hB.2.1.2.2.2 .q72_a2 .res2 .obj3,
     hB.2.1.2.2.2 .q72_a2 .res3 .obj4,
     hB.2.1.2.2.2 .q72_a2 .res1 .obj2,
     hB.2.1.2.2.2 .q72_a2 .res2 .obj2,
     hB.2.1.2.2.2 .q72_a2 .res3 .obj2,
     hB.2.1.2.2.2 .q72_a2 .res4 .obj4⟩⟩

/--
@provenance st_id="I-II.q72.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Intentio", "Ratio"]
@english_summary "Formal and final causes specify sins per se, whereas efficient and material causes diversify sins only per accidens and fail universal species differentiation (IP-0713). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q72_a3 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    M.modusCausalitatisSpeciei .formalis = .perSe ∧
    M.modusCausalitatisSpeciei .finalis = .perSe ∧
    M.modusCausalitatisSpeciei .efficiens = .perAccidens ∧
    M.modusCausalitatisSpeciei .materialis = .perAccidens ∧
    M.modusCausalitatisSpeciei .formalis ≠ M.modusCausalitatisSpeciei .materialis ∧
    ¬ (∀ s₁ s₂, M.estActusPeccati s₁ → M.estActusPeccati s₂ →
        M.distinctioRationumCausae.differensRatione
          (M.causaPeccatiInGenere .materialis s₁) (M.causaPeccatiInGenere .materialis s₂) →
        M.differuntSpeciePeccati s₁ s₂) ∧
    disputatio_3obj_refuted M .q72_a3 := by
  have hIP := hB.1.2.2.1
  have hCausSep := (M.ip.bridge_ip_0713_causae_et_distinctio hIP).1
  have ⟨hForm, hFin, hEff, hMat, _, hNMat, _⟩ := hB.2.2.2.1.2.2.1 hIP
  have hNe : M.modusCausalitatisSpeciei .formalis ≠ M.modusCausalitatisSpeciei .materialis := by
    rw [hForm, hMat]; exact hCausSep
  exact ⟨hForm, hFin, hEff, hMat, hNe, hNMat,
    extract_3obj M hB.2.1 .q72_a3 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q72.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexAeterna", "Ratio", "Iustitia", "Persona"]
@english_summary "Every sin commonly violates LexAeterna against God, yet sins divide specifically by the proximate due order directly violated (toward God, self, or neighbor), preserving idem re / differens ratione (IP-0713). Non-bijective Disputatio: RES_1->OBJ_1,OBJ_2,OBJ_3; RES_2->OBJ_2; RES_3->OBJ_3."
-/
theorem thm_I_II_q72_a4 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (M.distinctioViolationisLegisEtOrdinis.idemRe
        .contraLegemAeternamCommuniter .contraOrdinemProximum ∧
      M.distinctioViolationisLegisEtOrdinis.differensRatione
        .contraLegemAeternamCommuniter .contraOrdinemProximum) ∧
    (∃ sDeu sSei sPrx,
      M.estActusPeccati sDeu ∧ M.contraLegemAeternam sDeu ∧ M.violatOrdinemProximumDirecte sDeu .inDeum ∧
      M.estActusPeccati sSei ∧ M.contraLegemAeternam sSei ∧ M.violatOrdinemProximumDirecte sSei .inSeipsum ∧
      M.estActusPeccati sPrx ∧ M.contraLegemAeternam sPrx ∧ M.violatOrdinemProximumDirecte sPrx .inProximum ∧
      M.differuntSpeciePeccati sDeu sPrx) ∧
    disputatio_q72_a4_nonbij M := by
  have hIP := hB.1.2.2.1
  have hDistBr := M.ip.bridge_ip_0713_causae_et_distinctio hIP
  have ⟨hId, hDiff, hOrdDiff, sDeu, sSei, sPrx,
        hD1, hD2, hD3, hS1, hS2, hS3, hP1, hP2, hP3⟩ := hB.2.2.2.1.2.2.2.1 hIP
  have hDP : M.differuntSpeciePeccati sDeu sPrx :=
    hOrdDiff sDeu sPrx .inDeum .inProximum hD1 hP1 hD3 hP3 (by decide)
  exact ⟨hDistBr.2 M.distinctioViolationisLegisEtOrdinis
      .contraLegemAeternamCommuniter .contraOrdinemProximum hId hDiff,
    ⟨sDeu, sSei, sPrx, hD1, hD2, hD3, hS1, hS2, hS3, hP1, hP2, hP3, hDP⟩,
    ⟨hB.2.1.1 .q72_a4, hB.2.1.2.1 .q72_a4, hB.2.1.2.2.1 .q72_a4,
     hB.2.1.2.2.2 .q72_a4 .res1 .obj1,
     hB.2.1.2.2.2 .q72_a4 .res1 .obj2,
     hB.2.1.2.2.2 .q72_a4 .res1 .obj3,
     hB.2.1.2.2.2 .q72_a4 .res2 .obj2,
     hB.2.1.2.2.2 .q72_a4 .res3 .obj3,
     hB.2.1.2.2.2 .q72_a4 .res2 .obj1,
     hB.2.1.2.2.2 .q72_a4 .res3 .obj1,
     hB.2.1.2.2.2 .q72_a4 .respondeo .obj1⟩⟩

/--
@provenance st_id="I-II.q72.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "PeccatumVeniale", "Essentia", "PerSe"]
@english_summary "Mortal and venial sin both satisfy ActionCorridor's estActusMalusSimpliciter yet differ constitutively by irreparable aversion from the ultimate end of charity versus reparable disorder preserving it, grounding eternal vs. temporal punishment consequently (IP-0714). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q72_a5 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    M.reatusPoenaeDeGenere .peccatumMortale = .poenaAeterna ∧
    M.reatusPoenaeDeGenere .peccatumVeniale = .poenaTemporalis ∧
    M.reatusPoenaeDeGenere .peccatumMortale ≠ M.reatusPoenaeDeGenere .peccatumVeniale ∧
    M.ordoDifferentiaeMortalisVenialis .exDeordinationeCircaFinem = .differentiaConstitutiva ∧
    M.ordoDifferentiaeMortalisVenialis .exReatuPoenae = .differentiaConsequens ∧
    (∃ sMort sVen,
      M.estActusPeccati sMort ∧ estActusMalusSimpliciter (M.actusCorridor sMort) ∧
      M.avertitAFineUltimoCaritatis sMort ∧
      M.reparabilitasPrincipiiInterni sMort = .irreparabileAbIntrinseco ∧
      M.estActusPeccati sVen ∧ estActusMalusSimpliciter (M.actusCorridor sVen) ∧
      ¬ M.avertitAFineUltimoCaritatis sVen ∧
      M.reparabilitasPrincipiiInterni sVen = .reparabileSalvoPrincipio) ∧
    disputatio_3obj_refuted M .q72_a5 := by
  have hIP := hB.1.2.2.2.1
  have _hBr := M.ip.bridge_ip_0714_medium_et_materialiter_formaliter hIP
  have ⟨hPM, hPV, hConst, hCons, hUniv, sMort, sVen,
        hSM, hMalM, hGM, hSV, hMalV, hGV⟩ := hB.2.2.2.1.2.2.2.2.1 hIP
  have hNe : M.reatusPoenaeDeGenere .peccatumMortale ≠ M.reatusPoenaeDeGenere .peccatumVeniale := by
    rw [hPM, hPV]; decide
  have hUM := hUniv sMort hSM
  have hUV := hUniv sVen hSV
  exact ⟨hPM, hPV, hNe, hConst, hCons,
    ⟨sMort, sVen, hSM, hMalM, hUM.1.mp hGM, hUM.2.1 hGM,
     hSV, hMalV, (hUV.2.2 hGV).1, (hUV.2.2 hGV).2⟩,
    extract_3obj M hB.2.1 .q72_a5 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q72.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Simpliciter", "SecundumQuid", "Intentio"]
@english_summary "Commission and omission opposing the same formal object differ secundum quid materially, not simpliciter or formally in species (IP-0714). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q72_a6 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (∃ sCom sOm,
      M.estActusPeccati sCom ∧ M.estActusPeccati sOm ∧
      (¬ M.commissioEtOmissioDifferunt.simpliciter (sCom, sOm) ∧
        M.commissioEtOmissioDifferunt.secundumQuid .materialiter (sCom, sOm)) ∧
      ¬ M.commissioEtOmissioDifferunt.secundumQuid .formaliter (sCom, sOm) ∧
      ¬ M.differuntSpeciePeccati sCom sOm) ∧
    disputatio_3obj_refuted M .q72_a6 := by
  have hIP := hB.1.2.2.2.1
  have hDistBr := M.ip.bridge_ip_0714_medium_et_materialiter_formaliter hIP
  have ⟨⟨sCom, sOm, hSC, hSO, hMC, hMO, hEqR⟩, hUniv⟩ := hB.2.2.2.1.2.2.2.2.2.1 hIP
  have ⟨hNSimp, hMat, hNForm, hNSpec⟩ := hUniv sCom sOm hSC hSO hMC hMO hEqR
  exact ⟨⟨sCom, sOm, hSC, hSO,
    hDistBr.2 M.commissioEtOmissioDifferunt (sCom, sOm) .materialiter hNSimp hMat,
    hNForm, hNSpec⟩,
    extract_3obj M hB.2.1 .q72_a6 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q72.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Thought, word, and deed within one continuous sinful movement mark progressive grades secundum quid rather than independent species simpliciter (IP-0714). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q72_a7 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (∃ sCog sOp,
      M.estActusPeccati sCog ∧ M.gradusProcessusPeccati sCog = .cogitatio ∧
      M.estActusPeccati sOp  ∧ M.gradusProcessusPeccati sOp  = .opus ∧
      (¬ M.processusDiversificatSpeciem.simpliciter (sCog, sOp) ∧
        M.processusDiversificatSpeciem.secundumQuid .gradusUniusMotus (sCog, sOp)) ∧
      ¬ M.processusDiversificatSpeciem.secundumQuid .speciesIndependens (sCog, sOp) ∧
      ¬ M.differuntSpeciePeccati sCog sOp) ∧
    M.disputatioEdge .q72_a7 .res3 .obj3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q72_a7 .respondeo .obj3 = none := by
  have hIP := hB.1.2.2.2.1
  have hDistBr := M.ip.bridge_ip_0714_medium_et_materialiter_formaliter hIP
  have ⟨⟨sCog, _, sOp, hC, hGC, _, _, hO, hGO, _, _, hMotCO⟩, hUniv⟩ :=
    hB.2.2.2.1.2.2.2.2.2.2.1 hIP
  have hNeG : M.gradusProcessusPeccati sCog ≠ M.gradusProcessusPeccati sOp := by
    rw [hGC, hGO]; decide
  have ⟨hNSimp, hGrad, hNInd, hNSpec⟩ := hUniv sCog sOp hC hO hMotCO hNeG
  exact ⟨⟨sCog, sOp, hC, hGC, hO, hGO,
    hDistBr.2 M.processusDiversificatSpeciem (sCog, sOp) .gradusUniusMotus hNSimp hGrad,
    hNInd, hNSpec⟩,
    hB.2.1.2.2.2 .q72_a7 .res3 .obj3,
    hB.2.1.2.2.2 .q72_a7 .respondeo .obj3⟩

/--
@provenance st_id="I-II.q72.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Motus", "Ratio", "PerSe"]
@english_summary "Excess and deficiency diverge in contrary directions from the virtuous mean (mediumRei ≠ mediumRationis via IP-0714) and constitute distinct species of sin. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q72_a8 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∃ sEx sDef,
      M.estActusPeccati sEx ∧ M.deviatioAMedioVirtutis sEx = some .abundantia ∧
      M.estActusPeccati sDef ∧ M.deviatioAMedioVirtutis sDef = some .defectus ∧
      M.differuntSpeciePeccati sEx sDef) ∧
    disputatio_3obj_refuted M .q72_a8 := by
  have hIP := hB.1.2.2.2.1
  have hMedSep := (M.ip.bridge_ip_0714_medium_et_materialiter_formaliter hIP).1
  have ⟨hDiff, sEx, sDef, _, hEx, hDEx, _, hDef, hDDef, _, _, _⟩ :=
    hB.2.2.2.1.2.2.2.2.2.2.2.1 hIP
  exact ⟨hMedSep,
    ⟨sEx, sDef, hEx, hDEx, hDef, hDDef, hDiff sEx sDef hEx hDef hDEx hDDef⟩,
    extract_3obj M hB.2.1 .q72_a8 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q72.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Accidens", "Ratio"]
@english_summary "A circumstance diversifies the species of sin iff it enters the condition of the object with new repugnance to reason (IP-0714). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q72_a9 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (∃ sMer sCond,
      M.estActusPeccati sMer ∧ M.ontologia.aptitudoAdSubiectum sMer ∧
      ¬ M.additNovamRepugnantiamRationi sMer ∧
      M.estActusPeccati sCond ∧ M.additNovamRepugnantiamRationi sCond ∧
      M.differuntSpeciePeccati sMer sCond) ∧
    disputatio_3obj_refuted M .q72_a9 := by
  have hIP := hB.1.2.2.2.1
  have _hBr := M.ip.bridge_ip_0714_medium_et_materialiter_formaliter hIP
  have ⟨hUniv, sMer, sCond, hSM, hMM, hSC, hMC, hDiff⟩ :=
    hB.2.2.2.1.2.2.2.2.2.2.2.2 hIP
  have hNRep : ¬ M.additNovamRepugnantiamRationi sMer := by
    intro hR
    have hIn := (hUniv sMer hSM).2.mpr hR
    rw [hMM] at hIn; cases hIn
  exact ⟨⟨sMer, sCond, hSM, (hUniv sMer hSM).1, hNRep, hSC,
    (hUniv sCond hSC).2.mp hMC, hDiff⟩,
    extract_3obj M hB.2.1 .q72_a9 rfl rfl rfl rfl rfl rfl rfl⟩

/-! ## Quaestio 73: De comparatione peccatorum ad invicem (`I-II.q73.a1` – `I-II.q73.a10`) -/

/--
@provenance st_id="I-II.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Vitium", "Ratio", "Intentio"]
@english_summary "Sins are not all connected because they diverge toward disparate mutable goods, even though every mortal sin severs charity (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a1 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (∀ s, M.estActusPeccati s → ¬ M.connexioCumOmniPeccato s) ∧
    (∃ s₁ s₂, M.estActusPeccati s₁ ∧ M.estActusPeccati s₂ ∧
      M.bonumCommutabileAppetitum s₁ ≠ M.bonumCommutabileAppetitum s₂) ∧
    disputatio_3obj_refuted M .q73_a1 := by
  have hIP := hB.1.2.2.2.2
  have ⟨hNConn, hDiv, _⟩ := hB.2.2.2.2.1 hIP
  exact ⟨hNConn, hDiv, extract_3obj M hB.2.1 .q73_a1 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q73.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Motus", "Simpliciter"]
@english_summary "Rejecting the Stoic paradox of equality, sins differ in gravity according to unequal degrees of departure from reason (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a2 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    ¬ (∀ s₁ s₂, M.estActusPeccati s₁ → M.estActusPeccati s₂ →
        M.gradusRecessusARatione s₁ = M.gradusRecessusARatione s₂) ∧
    (∃ sGrav sLev,
      M.estActusPeccati sGrav ∧ M.estActusPeccati sLev ∧
      M.graviusPeccatumCeterisParibus sGrav sLev) ∧
    disputatio_3obj_refuted M .q73_a2 := by
  have hIP := hB.1.2.2.2.2
  have ⟨hIff, sGrav, sLev, hG, hL, hGrav⟩ := hB.2.2.2.2.2.1 hIP
  have hGt := (hIff sGrav sLev hG hL).mp hGrav
  refine ⟨fun hAllEq => ?_, ⟨sGrav, sLev, hG, hL, hGrav⟩,
    extract_3obj M hB.2.1 .q73_a2 rfl rfl rfl rfl rfl rfl rfl⟩
  have hEq := hAllEq sGrav sLev hG hL
  omega

/--
@provenance st_id="I-II.q73.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Essentia", "PerSe"]
@english_summary "Gravity of sins varies per se with the dignity of their moral objects, ceteris paribus (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a3 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (∃ sAlta sIma,
      M.estActusPeccati sAlta ∧ M.estActusPeccati sIma ∧
      M.dignitasObiectiMoralis (M.actusCorridor sAlta).obiectumExterius >
        M.dignitasObiectiMoralis (M.actusCorridor sIma).obiectumExterius ∧
      M.graviusPeccatumCeterisParibus sAlta sIma) ∧
    disputatio_3obj_refuted M .q73_a3 := by
  have hIP := hB.1.2.2.2.2
  exact ⟨hB.2.2.2.2.2.2.1 hIP,
    extract_3obj M hB.2.1 .q73_a3 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q73.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PerSe", "PerAccidens", "Iustitia"]
@english_summary "Gravity follows the dignity of the virtue directly (per se, not per accidens) opposed—theological virtues excelling moral and intellectual (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a4 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    M.gravitasSecundumVirtutemOppositam .perSe ∧
    ¬ M.gravitasSecundumVirtutemOppositam .perAccidens ∧
    (∃ sTheol sMor,
      M.estActusPeccati sTheol ∧ M.ordoVirtutisDirecteOppositae sTheol = .virtusTheologica ∧
      M.estActusPeccati sMor ∧ M.ordoVirtutisDirecteOppositae sMor = .virtusMoralisVelIntellectualis ∧
      M.graviusPeccatumCeterisParibus sTheol sMor) ∧
    disputatio_3obj_refuted M .q73_a4 := by
  have hIP := hB.1.2.2.2.2
  have _hBr := M.ip.bridge_ip_0715_gravitas_iustitia_et_actus_purus hIP
  have ⟨hPS, hNPA, _, hWit⟩ := hB.2.2.2.2.2.2.2.1 hIP
  exact ⟨hPS, hNPA, hWit,
    extract_3obj M hB.2.1 .q73_a4 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q73.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Voluntarium"]
@english_summary "Spiritual sins exceed carnal sins in guilt simpliciter, while carnal sins carry greater shame/infamy secundum quid over QualifiedPred (U × U) (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a5 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (∃ sSp sCa,
      M.estActusPeccati sSp ∧ M.delectatioPeccati sSp = .spiritualis ∧
      M.estActusPeccati sCa ∧ M.delectatioPeccati sCa = .carnalis ∧
      M.graviusPeccatumCeterisParibus sSp sCa ∧
      (¬ M.carnaleGraviusSpirituali.simpliciter (sCa, sSp) ∧
        M.carnaleGraviusSpirituali.secundumQuid .turpitudoEtInfamia (sCa, sSp)) ∧
      ¬ M.carnaleGraviusSpirituali.secundumQuid .culpa (sCa, sSp)) ∧
    disputatio_3obj_refuted M .q73_a5 := by
  have hIP := hB.1.2.2.2.2
  have hDistBr := M.ip.bridge_ip_0715_gravitas_iustitia_et_actus_purus hIP
  have ⟨⟨sSp, sCa, hSp, hDSp, hCa, hDCa, hGrav⟩, hUniv⟩ := hB.2.2.2.2.2.2.2.2.1 hIP
  have ⟨hNSimp, hNCulp, hTurp⟩ := hUniv sCa sSp hCa hDCa hSp hDSp
  exact ⟨⟨sSp, sCa, hSp, hDSp, hCa, hDCa, hGrav,
    hDistBr.1 M.carnaleGraviusSpirituali (sCa, sSp) .turpitudoEtInfamia hNSimp hTurp,
    hNCulp⟩,
    extract_3obj M hB.2.1 .q73_a5 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q73.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Intentio", "Ratio"]
@english_summary "Gravity scales with voluntariness: deliberate malice exceeds weakness/passion and ignorance under ceterisParibusVoluntarium (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a6 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    M.mutatioVoluntariiAggravat .augetVoluntarium ∧
    ¬ M.mutatioVoluntariiAggravat .diminuitVoluntarium ∧
    (∃ sMal sInf sIgn,
      M.estActusPeccati sMal ∧ M.origoVoluntariaPeccati sMal = .exCertaMalitia ∧
      M.estActusPeccati sInf ∧ M.origoVoluntariaPeccati sInf = .exInfirmitate ∧
      M.estActusPeccati sIgn ∧ M.origoVoluntariaPeccati sIgn = .exIgnorantia ∧
      M.graviusPeccatumCeterisParibus sMal sInf ∧
      M.graviusPeccatumCeterisParibus sInf sIgn) ∧
    disputatio_3obj_refuted M .q73_a6 := by
  have hIP := hB.1.2.2.2.2
  have ⟨hAug, hNDim, hUniv, sMal, sInf, sIgn,
        hSM, hOM, hSI, hOI, hSG, hOG, hCP1, hCP2⟩ := hB.2.2.2.2.2.2.2.2.2.1 hIP
  have hG1 := (hUniv sMal sInf hSM hSI hCP1).1 ⟨hOM, Or.inl hOI⟩
  have hG2 := (hUniv sInf sIgn hSI hSG hCP2).2 ⟨hOI, hOG⟩
  exact ⟨hAug, hNDim,
    ⟨sMal, sInf, sIgn, hSM, hOM, hSI, hOI, hSG, hOG, hG1, hG2⟩,
    extract_3obj M hB.2.1 .q73_a6 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q73.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Accidens", "PerSe"]
@english_summary "A circumstance aggravates sin by shifting species (inCondicioneObiecti), multiplying deformity, or intensifying inordination (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a7 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (∃ sMut sMult sAug,
      M.estActusPeccati sMut  ∧ M.modusCircumstantiaePeccati sMut = .inCondicioneObiecti ∧
      M.estActusPeccati sMult ∧ M.circumstantiaAggravatModis sMult .multiplicatEandemSpeciem ∧
      M.estActusPeccati sAug  ∧ M.circumstantiaAggravatModis sAug .augetDeordinationem) ∧
    disputatio_3obj_refuted M .q73_a7 := by
  have hIP := hB.1.2.2.2.2
  have ⟨hIff, sMut, sMult, sAug, hS1, hM1, hS2, hM2, hS3, hM3⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.1 hIP
  exact ⟨⟨sMut, sMult, sAug, hS1, (hIff sMut hS1).mp hM1, hS2, hM2, hS3, hM3⟩,
    extract_3obj M hB.2.1 .q73_a7 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q73.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Harm aggravates sin directly when foreseen, indirectly secundum quid when unforeseen yet following per se over QualifiedPred (U × U), and not at all when unforeseen per accidens (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q73_a8 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (∃ nPSe s : U, M.estNocumentum nPSe ∧ M.estActusPeccati s ∧
      M.relatioNocumentiDe nPSe s = .necPraevisumNecIntentumPerSe) ∧
    (∀ n s : U, M.estNocumentum n → M.estActusPeccati s →
      (M.relatioNocumentiDe n s = .praevisumEtIntentum → M.intentioNocumenti s n) ∧
      ((M.relatioNocumentiDe n s = .praevisumEtIntentum ∨
        M.relatioNocumentiDe n s = .praevisumNonIntentum) →
        M.nocumentumImprovPerSe.secundumQuid .directe (n, s)) ∧
      (M.relatioNocumentiDe n s = .necPraevisumNecIntentumPerSe →
        ¬ M.nocumentumImprovPerSe.simpliciter (n, s) ∧
        M.nocumentumImprovPerSe.secundumQuid .indirecte (n, s)) ∧
      (M.relatioNocumentiDe n s = .necPraevisumNecIntentumPerAccidens →
        ¬ M.nocumentumImprovPerSe.secundumQuid .directe (n, s) ∧
        ¬ M.nocumentumImprovPerSe.secundumQuid .indirecte (n, s))) ∧
    M.disputatioEdge .q73_a8 .res2 .obj2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q73_a8 .res3 .obj3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q73_a8 .respondeo .obj2 = none := by
  have hIP := hB.1.2.2.2.2
  have hDistBr := M.ip.bridge_ip_0715_gravitas_iustitia_et_actus_purus hIP
  have ⟨⟨_, _, nPSe, _, s, hs, _, _, _, _, hnPSe, hRelPSe, _, _⟩, hUniv⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.1 hIP
  refine ⟨⟨nPSe, s, hnPSe, hs, hRelPSe⟩, ?_,
    hB.2.1.2.2.2 .q73_a8 .res2 .obj2,
    hB.2.1.2.2.2 .q73_a8 .res3 .obj3,
    hB.2.1.2.2.2 .q73_a8 .respondeo .obj2⟩
  intro n s' hn hs'
  have ⟨hInt, hDir, hPSe, hPAcc⟩ := hUniv n s' hn hs'
  refine ⟨hInt, hDir, fun hr => ?_, fun hr => ⟨(hPAcc hr).2.1, (hPAcc hr).2.2⟩⟩
  have ⟨hNSimp, hInd⟩ := hPSe hr
  exact hDistBr.1 M.nocumentumImprovPerSe (n, s') .indirecte hNSimp hInd

/--
@provenance st_id="I-II.q73.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "Iustitia", "Esse", "Essentia", "Ratio"]
@english_summary "Dignity of the offended person aggravates sin under justice alterity (ipsaResIusta, estAlteritas), culminating in offense against simple ActusPurus (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a9 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (M.ontologia.esseIdemCumEssentia M.deusActusPurus ∧
      ¬ M.ontologia.habetPotentiamPass M.deusActusPurus ∧
      ¬ M.ontologia.materiaPrima M.deusActusPurus) ∧
    (∃ sDeu sHom,
      M.estActusPeccati sDeu ∧
      (M.relatioIustitiaeOffensae.ipsaResIusta sDeu ∧ M.relatioIustitiaeOffensae.estAlteritas sDeu) ∧
      M.personaOffensaPeccati sDeu = M.deusActusPurus ∧
      M.estActusPeccati sHom ∧
      M.graviusPeccatumCeterisParibus sDeu sHom) ∧
    disputatio_3obj_refuted M .q73_a9 := by
  have hIP := hB.1.2.2.2.2
  have hBr := M.ip.bridge_ip_0715_gravitas_iustitia_et_actus_purus hIP
  have ⟨hDeus, hIus, sDeu, sHom, hSD, hPD, hSH, _, _, hGrav⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP
  have ⟨hR, hA⟩ := hIus sDeu hSD
  exact ⟨hBr.2.2 M.ontologia M.deusActusPurus hDeus,
    ⟨sDeu, sHom, hSD, hBr.2.1 M.relatioIustitiaeOffensae sDeu hR hA, hPD, hSH, hGrav⟩,
    extract_3obj M hB.2.1 .q73_a9 rfl rfl rfl rfl rfl rfl rfl⟩

/--
@provenance st_id="I-II.q73.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "Voluntarium", "Simpliciter", "SecundumQuid", "Possibile"]
@english_summary "Excellence of the sinning person aggravates deliberate sin (obligation, gratitude, scandal) over QualifiedPred (U × U) while allowing modal mitigation in sudden passion (IP-0715). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q73_a10 {U : Type} (M : I_II_Q71_Q73_DeVitiisEtPeccatisState U)
    (hB : RespondeoBody M) :
    (∃ p s : U, M.personaPeccans p s ∧ M.exDeliberationePeccans s) ∧
    ¬ (∀ p s : U, M.personaPeccans p s → ¬ M.exDeliberationePeccans s →
        M.personaPeccansAggravat.secundumQuid .exSubreptionePassionis (p, s)) ∧
    (∀ p s : U, M.personaPeccans p s →
      (M.exDeliberationePeccans s →
        (¬ M.personaPeccansAggravat.simpliciter (p, s) ∧
          M.personaPeccansAggravat.secundumQuid .exDeliberatione (p, s)) ∧
        M.ratioAggravationisPersonae s .maiorObligatioStatus ∧
        M.ratioAggravationisPersonae s .maiorGratitudoDebita ∧
        M.ratioAggravationisPersonae s .inducitScandalum) ∧
      (¬ M.exDeliberationePeccans s →
        ¬ M.personaPeccansAggravat.simpliciter (p, s) ∧
        M.ordoModalis.possibile
          (¬ M.personaPeccansAggravat.secundumQuid .exSubreptionePassionis (p, s)))) ∧
    disputatio_3obj_refuted M .q73_a10 := by
  have hIP := hB.1.2.2.2.2
  have hDistBr := M.ip.bridge_ip_0715_gravitas_iustitia_et_actus_purus hIP
  have ⟨⟨pD, sD, pP, sP, hpD, hdD, hpP, hndP, hNSub⟩, hUniv⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2 hIP
  refine ⟨⟨pD, sD, hpD, hdD⟩,
    fun hAll => hNSub (hAll pP sP hpP hndP),
    ?_,
    extract_3obj M hB.2.1 .q73_a10 rfl rfl rfl rfl rfl rfl rfl⟩
  intro p s hps
  have ⟨hNSimp, hDelib, hPass⟩ := hUniv p s hps
  refine ⟨fun hD => ?_, fun hND => ⟨hNSimp, hPass hND⟩⟩
  have ⟨hSecD, hObl, hGrat, hScand⟩ := hDelib hD
  exact ⟨hDistBr.1 M.personaPeccansAggravat (p, s) .exDeliberatione hNSimp hSecD,
    hObl, hGrat, hScand⟩

end FormalSumma.Adjudicated.I_II_Q71_Q73_DeVitiisEtPeccatis
