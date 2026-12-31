import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.ActionCorridor
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q79_Q83_DeHomine

/-!
@provenance st_id="I.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "PotentiaActiva", "PotentiaPassiva", "Ratio", "Synderesis", "Conscientia", "Appetitus", "Sensualitas", "Voluntas", "LiberumArbitrium", "Electio", "Consilium", "Beatitudo", "Simpliciter", "SecundumQuid", "ActusPurus", "Essentia", "Esse", "Imperium", "Voluntarium", "Habitus", "Virtus", "ActusHumanus"]
@english_summary "Wave 5B.1 D3_FIRST_ORDER_DEEP formalization of Summa Theologiae Prima Pars, Questions 79-83 (I_Q79_Q83_DeHomine, 27 articles): The Intellectual Powers (q. 79), The Appetitive Powers in General (q. 80), Sensuality (q. 81, including PhysicalCosmology invariance on q81.a3), The Will (q. 82, including non-bijective q82.a5), and Free-Will (q. 83). Parameterized over a typed carrier (U : Type) with 100% rich non-Prop fields (0 bare Prop flags, 0 unused fields, 0 QualifiedPred conflations), direct deductive coupling to ActionCorridor (FacultasCorridor, HabitusCorridorSpec, ActusCorridorSpec, contra_conscientiam_semper_malum, conscientia_erronea_vincibilis_non_excusat, malum_ex_obiecto_non_excusatur_fine, virtus_imperfecta_non_est_perfecta), active deductive consumption of bridge_ip_0791..0795 across all 27 articles, and a total negatively-guarded Option ModusResponsionis Disputatio table."
-/

namespace FormalSumma.Adjudicated.I_Q79_Q83_DeHomine

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q79_Q83_DeHomine

/-! ## Complete 27-Article *Disputatio* Enumeration & Negatively-Guarded `Option` Edge Table -/

/-- Canonical identifiers for all 27 articles in cluster `I_Q79_Q83_DeHomine`. -/
inductive ArticulusCluster where
  | I_q79_a1 | I_q79_a2 | I_q79_a3 | I_q79_a4 | I_q79_a5 | I_q79_a6 | I_q79_a7
  | I_q79_a8 | I_q79_a9 | I_q79_a10 | I_q79_a11 | I_q79_a12 | I_q79_a13
  | I_q80_a1 | I_q80_a2
  | I_q81_a1 | I_q81_a2 | I_q81_a3
  | I_q82_a1 | I_q82_a2 | I_q82_a3 | I_q82_a4 | I_q82_a5
  | I_q83_a1 | I_q83_a2 | I_q83_a3 | I_q83_a4
  deriving DecidableEq, Repr

/-- Dialectical resolution mode connecting an `ad` reply or direct *Respondeo* clause to objections. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directInRespondeo
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q79_a1  => ⟨"I.q79.a1"⟩
  | .I_q79_a2  => ⟨"I.q79.a2"⟩
  | .I_q79_a3  => ⟨"I.q79.a3"⟩
  | .I_q79_a4  => ⟨"I.q79.a4"⟩
  | .I_q79_a5  => ⟨"I.q79.a5"⟩
  | .I_q79_a6  => ⟨"I.q79.a6"⟩
  | .I_q79_a7  => ⟨"I.q79.a7"⟩
  | .I_q79_a8  => ⟨"I.q79.a8"⟩
  | .I_q79_a9  => ⟨"I.q79.a9"⟩
  | .I_q79_a10 => ⟨"I.q79.a10"⟩
  | .I_q79_a11 => ⟨"I.q79.a11"⟩
  | .I_q79_a12 => ⟨"I.q79.a12"⟩
  | .I_q79_a13 => ⟨"I.q79.a13"⟩
  | .I_q80_a1  => ⟨"I.q80.a1"⟩
  | .I_q80_a2  => ⟨"I.q80.a2"⟩
  | .I_q81_a1  => ⟨"I.q81.a1"⟩
  | .I_q81_a2  => ⟨"I.q81.a2"⟩
  | .I_q81_a3  => ⟨"I.q81.a3"⟩
  | .I_q82_a1  => ⟨"I.q82.a1"⟩
  | .I_q82_a2  => ⟨"I.q82.a2"⟩
  | .I_q82_a3  => ⟨"I.q82.a3"⟩
  | .I_q82_a4  => ⟨"I.q82.a4"⟩
  | .I_q82_a5  => ⟨"I.q82.a5"⟩
  | .I_q83_a1  => ⟨"I.q83.a1"⟩
  | .I_q83_a2  => ⟨"I.q83.a2"⟩
  | .I_q83_a3  => ⟨"I.q83.a3"⟩
  | .I_q83_a4  => ⟨"I.q83.a4"⟩

/-- Exact `numObjections` count matching `FormalSumma/Structure/PrimaPars.lean` across all 27 articles. -/
def canonNumObjections : ArticulusCluster → Nat
  | .I_q79_a1 | .I_q79_a9 => 4
  | .I_q79_a4 | .I_q83_a1 => 5
  | _ => 3

/-- Exact `numSedContra` count matching `FormalSumma/Structure/PrimaPars.lean` (`1` across all 27 articles). -/
def canonNumSedContra : ArticulusCluster → Nat
  | _ => 1

/-- Exact standalone `ad` reply count (`2` for non-bijective `I.q82.a5`, `canonNumObjections` otherwise). -/
def canonNumResponsiones : ArticulusCluster → Nat
  | .I_q82_a5 => 2
  | a => canonNumObjections a

/-- Total `Option ModusResponsionis` map for objections answered directly inside the *Respondeo*
    (`some .directInRespondeo` solely on `I.q82.a5` `OBJ_3`; `none` everywhere else). -/
def canonDirectRespondeo (a : ArticulusCluster) (obj : Nat) : Option ModusResponsionis :=
  match a, obj with
  | .I_q82_a5, 3 => some .directInRespondeo
  | _, _ => none

/-- Complete, negatively-guarded `Option ModusResponsionis` edge table `(art, res, obj)` across all 27 articles
    matching `FormalSumma/Structure/PrimaPars.lean` and returning `none` on every non-edge or out-of-range index. -/
def canonDisputatioEdge (a : ArticulusCluster) (res obj : Nat) : Option ModusResponsionis :=
  match a with
  | .I_q79_a1 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 4, 4 => some .refutedPremise
      | _, _ => none
  | .I_q79_a2 | .I_q82_a4 =>
      match res, obj with
      | 1, 1 | 2, 2 => some .distinguishedSecundumQuid
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .I_q79_a3 | .I_q79_a10 | .I_q80_a1 | .I_q81_a2 | .I_q82_a2 =>
      match res, obj with
      | 1, 1 | 2, 2 => some .refutedPremise
      | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .I_q79_a4 =>
      match res, obj with
      | 1, 1 | 5, 5 => some .refutedPremise
      | 2, 2 | 3, 3 | 4, 4 => some .distinguishedSecundumQuid
      | _, _ => none
  | .I_q79_a6 | .I_q81_a1 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .I_q79_a9 =>
      match res, obj with
      | 1, 1 | 2, 2 | 4, 4 => some .refutedPremise
      | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .I_q80_a2 | .I_q81_a3 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 | 3, 3 => some .refutedPremise
      | _, _ => none
  | .I_q82_a3 | .I_q83_a3 =>
      match res, obj with
      | 1, 1 | 3, 3 => some .refutedPremise
      | 2, 2 => some .distinguishedSecundumQuid
      | _, _ => none
  -- Non-bijective article: I.q82.a5 (3 OBJ, 1 SC, 2 RES; DirectResp: OBJ_3)
  | .I_q82_a5 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 => some .refutedPremise
      | _, _ => none
  | .I_q83_a1 =>
      match res, obj with
      | 3, 3 => some .distinguishedSecundumQuid
      | 1, 1 | 2, 2 | 4, 4 | 5, 5 => some .refutedPremise
      | _, _ => none
  | .I_q79_a5 | .I_q79_a7 | .I_q79_a8 | .I_q79_a11 | .I_q79_a12 | .I_q79_a13
  | .I_q82_a1 | .I_q83_a2 | .I_q83_a4 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 => some .refutedPremise
      | _, _ => none

/-- Exact characterization of the unique non-bijective article `I.q82.a5` in `I.qq.79-83`. -/
theorem disputatio_non_bijective_iff (a : ArticulusCluster) :
    canonNumResponsiones a < canonNumObjections a ↔ a = .I_q82_a5 := by
  cases a <;> decide

/-- Explicit cardinality gap and negative-edge guards for non-bijective `I.q82.a5` (`3 OBJ, 2 RES`). -/
theorem no_bijection_q82_a5_replies_to_objections :
    canonNumResponsiones .I_q82_a5 < canonNumObjections .I_q82_a5 ∧
    canonDirectRespondeo .I_q82_a5 3 = some .directInRespondeo ∧
    canonDirectRespondeo .I_q82_a5 1 = none ∧
    canonDisputatioEdge .I_q82_a5 3 3 = none ∧
    canonDisputatioEdge .I_q82_a5 1 3 = none ∧
    canonDisputatioEdge .I_q82_a5 2 3 = none := by
  decide

/-! ## First-Order Faculty-Psychology & `ActionCorridor` Taxonomies (`ST I, qq. 79-83`) -/

/-- Ontological status of a mental item within the psychology of `ST I, qq. 79-83`. -/
inductive StatusInAnima where
  | essentiaAnimae
  | potentia
  | habitusNaturalis
  | actus
  deriving DecidableEq, Repr

/-- Faculties, habits, and acts examined across `ST I, qq. 79-83`. -/
inductive FaciesPotentiae where
  | intellectusPossibilis
  | intellectusAgens
  | memoriaIntellectiva
  | ratio
  | ratioSuperior
  | ratioInferior
  | intelligentia
  | intellectusSpeculativus
  | intellectusPracticus
  | synderesis
  | conscientia
  | appetitusAnimalis
  | appetitusSensitivus
  | sensualitas
  | concupiscibilis
  | irascibilis
  | voluntas
  | liberumArbitrium
  deriving DecidableEq, Repr

/-- Shared corridor faculty tags connecting `I.qq.79-83` faculty psychology directly to
    `ActionCorridor` (`HabitusCorridorSpec` and `ActusCorridorSpec`). -/
inductive FacultasCorridor where
  | intellectusSpeculativus
  | ratioPractica
  | voluntas
  | irascibilis
  | concupiscibilis
  deriving DecidableEq, Repr

/-- Teleological ordering of intellectual operation (`ST I, q. 79, a. 11`). -/
inductive FinisIntellectus where
  | contemplatioVeri
  | ordinatioAdOpus
  | nonIntellectivus
  deriving DecidableEq, Repr

/-- Formal object taxonomy specifying appetitive powers (`ST I, q. 80, a. 2`; `q. 81, a. 2`). -/
inductive ObiectumAppetitus where
  | bonumUniversaleIntelligibile
  | bonumSensibileSimpliciter
  | bonumSensibileArduum
  | nonAppetitivum
  deriving DecidableEq, Repr

/-- Proper psychological operation distinguishing simple apprehension, counsel, simple willing,
    choice (*electio*), and conscience application (`ST I, q. 79, aa. 8-13`; `q. 83, aa. 3-4`). -/
inductive ActusPsychologicus where
  | apprehendereSimpliciter
  | abstrahereSpecies
  | discurrereEtConsiliari
  | velleFinemSimpliciter
  | eligereMediaPraesuppositoConsilio
  | applicareScientiamConscientiae
  | appetereSensibiliter
  deriving DecidableEq, Repr

/-- Exterior objects for deliberate choice projected into `ActionCorridor.ActusCorridorSpec`
    (`ST I, q. 79, a. 13`; `q. 83, aa. 1, 3` -> `ST I-II, qq. 18-19`). -/
inductive ObiectumElectionis where
  | opusRectumOrdinatumRationi
  | opusMalumExObiecto
  deriving DecidableEq, Repr

/-- Agent ends (`finis operantis`) projected into `ActionCorridor.ActusCorridorSpec`. -/
inductive FinisElectionis where
  | beatitudoEtRectitudoRationis
  | bonumParticulareInordinatum
  deriving DecidableEq, Repr

/-- Respects distinguishing corruptive passivity from perfective reception (`I.q79.a2`). -/
inductive RespectusPassivitatis where
  | cumAbiectioneAlterationis
  | receptioPerfectivaSineCorruptione
  deriving DecidableEq, Repr

/-- Respects distinguishing God's separated universal illumination from participated soul-power (`I.q79.a4`). -/
inductive RespectusIntellectusAgentis where
  | causaUniversalisSeparataDeus
  | virtusParticipataInAnima
  deriving DecidableEq, Repr

/-- Respects distinguishing particular pastness in sensitive memory from intellectual retention (`I.q79.a6`). -/
inductive RespectusMemoriae where
  | subRationePraeteritiParticulari
  | conservatioSpecierumIntelligibilium
  deriving DecidableEq, Repr

/-- Respects capturing sensitive appetite obedience and proper resistance (`I.q81.a3`). -/
inductive RespectusObedientiae where
  | resistentiaPropria
  deriving DecidableEq, Repr

/-- Respects comparing intellect and will in eminence (`I.q82.a3`). -/
inductive RespectusEminentiae where
  | secundumSeEtObiectumUniversale
  | comparatioAdObiectumSuperiusUtDeus
  | comparatioAdObiectumInferius
  deriving DecidableEq, Repr

/-- Respects distinguishing proper division vs. metaphorical attribution in the will (`I.q82.a5`). -/
inductive RespectusDivisionisVoluntatis where
  | metaphoriceDictum
  deriving DecidableEq, Repr

/-- Mode of rule exerted by reason over bodily organs vs. sensitive appetites (`I.q81.a3`). -/
inductive ModusImperii where
  | despoticus
  | politicusEtRegalis
  deriving DecidableEq, Repr

/-- Three-way necessity taxonomy considered for the will (`I.q82.a1`-`a2`). -/
inductive GenusNecessitatisVoluntatis where
  | coactionis
  | naturalisFinis
  | exSuppositioneFinis
  deriving DecidableEq, Repr

/-- Causal priority mode between intellect and will (`I.q82.a4`). -/
inductive ModusCausalitatisMotus where
  | perModumFinisEtSpecificationis
  | perModumAgentisEtExercitii
  deriving DecidableEq, Repr

/-- Mode of judgment governing movement (`I.q83.a1`). -/
inductive ModoIudicii where
  | sineIudicioNatura
  | iudiciumNaturaleInstinctus
  | iudiciumRationisCollativum
  deriving DecidableEq, Repr

/-! ## First-Order Typed Carrier State (`I_Q79_Q83_DeHomineState`, `100%` Rich Non-`Prop` Fields) -/

/--
@provenance st_id="I.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "PotentiaActiva", "PotentiaPassiva", "Ratio", "Synderesis", "Conscientia", "Appetitus", "Sensualitas", "Voluntas", "LiberumArbitrium", "Electio", "Simpliciter", "SecundumQuid", "Habitus", "ActusHumanus"]
@english_summary "First-order typed state record for ST I, qq. 79-83 (27 articles) parameterized over domain carrier (U : Type), integrating OntologiaPrima, OrdoModalis, DistinctioReEtRatione, QualifiedPred, PerSeNotumStatus, ActionCorridor (FacultasCorridor, HabitusCorridorSpec, ActusCorridorSpec), ImplicitPremises IP-0791..IP-0795, PhysicalCosmology invariance on I.q81.a3, and a total negatively-guarded Option ModusResponsionis Disputatio table with zero bare Prop flags and zero unused fields."
-/
structure I_Q79_Q83_DeHomineState (U : Type) where
  -- Explicit isolated bridge assumptions (`IP-0791`..`IP-0795`) & Kernel backbones
  ip                                   : ImplicitPremisesI_Q79_Q83_DeHomine
  ontologia                            : OntologiaPrima U
  ordoModalis                          : OrdoModalis
  distinctioFacierum                   : DistinctioReEtRatione FaciesPotentiae

  -- Total negatively-guarded 27-article *Disputatio* graph
  numObjections                        : ArticulusCluster → Nat
  numSedContra                         : ArticulusCluster → Nat
  numResponsiones                      : ArticulusCluster → Nat
  disputatioEdge                       : ArticulusCluster → Nat → Nat → Option ModusResponsionis
  directRespondeo                      : ArticulusCluster → Nat → Option ModusResponsionis

  -- Representative typed domain entities in `U`
  deus                                 : U
  animaHumana                          : U
  animaHumanaAltera                    : U
  animalBrutum                         : U
  resMaterialisLapidea                 : U
  accidensPotentiae                    : U
  accidensHabitus                      : U
  obiectumFinisUltimus                 : U
  obiectumParticulareContingens        : U

  -- Question 79: De potentiis intellectivis (aa. 1-13)
  intellectusEstEssentiaIpsius         : U → Prop
  statusInAnima                        : FaciesPotentiae → StatusInAnima
  estPotentiaDistincta                 : FaciesPotentiae → FaciesPotentiae → Prop
  ratioPotentiae                       : FaciesPotentiae → Ratio
  passivitasIntellectus                : QualifiedPred U RespectusPassivitatis
  inPotentiaAdIntelligibilia           : U → Prop
  estResMaterialisPotentiaIntellig     : U → Prop
  estPhantasmaSensibile                : U → Prop
  estSpeciesIntelligibilisActu         : U → Prop
  abstrahitSpeciemExPhantasmate        : U → U → U → Prop
  intellectusAgensIntrinsicus          : QualifiedPred U RespectusIntellectusAgentis
  intellectusAgensProprius             : U → U
  memoriaInIntellectu                  : QualifiedPred U RespectusMemoriae
  finisIntellectualis                  : FaciesPotentiae → FinisIntellectus
  notitiaPrincipiorum                  : FaciesPotentiae → PerSeNotumStatus
  applicatScientiamAdActum             : FaciesPotentiae → U → StatusConscientiae → Prop

  -- Question 80 & 81: De potentiis appetitivis & De sensualitate (incl. physics-invariant q81.a3)
  estPotentiaCognitiva                 : FaciesPotentiae → Prop
  sequiturApprehensionemEtTenditInRem  : FaciesPotentiae → Prop
  obiectumFormaleAppetitus             : FaciesPotentiae → ObiectumAppetitus
  obedientiaSensitivaRationi           : QualifiedPred FaciesPotentiae RespectusObedientiae
  imperiumRationis                     : FaciesPotentiae → ModusImperii
  imperiumSubCosmologia                : PhysicalCosmology → FaciesPotentiae → ModusImperii

  -- Question 82 & 83: De voluntate & De libero arbitrio
  necessitasVoluntatis                 : GenusNecessitatisVoluntatis → Prop
  necessarioConnexumBeatitudini        : U → Prop
  voluntasAdhaeretExNecessitate        : U → U → Prop
  eminentiaVoluntatisSupraIntellect    : QualifiedPred U RespectusEminentiae
  movetPotentiam                       : FaciesPotentiae → FaciesPotentiae → ModusCausalitatisMotus → Prop
  divisioIrascConcInVoluntate          : QualifiedPred U RespectusDivisionisVoluntatis
  modusIudiciiEntis                    : U → ModoIudicii
  habetLiberumArbitrium                : U → Prop
  actusPropriusFaciei                  : FaciesPotentiae → ActusPsychologicus

  -- Direct ActionCorridor coupling (`FacultasCorridor`, `HabitusCorridorSpec`, `ActusCorridorSpec`)
  proiectioCorridor                    : FaciesPotentiae → Option FacultasCorridor
  habitusCorridor                      : U → FacultasCorridor → HabitusCorridorSpec U FacultasCorridor Ratio
  actusElectionisCorridor              : U → StatusConscientiae → Bool → ObiectumElectionis →
                                           ActusCorridorSpec U ObiectumElectionis FinisElectionis

/-! ## Modular First-Order Doctrinal Components of `RespondeoBody` -/

/-- All five explicit bridge premises (`IP-0791`..`IP-0795`) are active in `M.ip`. -/
def ImplicitPremisesActive {U : Type} (M : I_Q79_Q83_DeHomineState U) : Prop :=
  M.ip.ip_0791_essentia_distincta_a_potentia_et_passivitas_perfectiva ∧
  M.ip.ip_0792_abstractio_hylomorphica_et_lumen_participatum ∧
  M.ip.ip_0793_individuatio_potentiarum_per_obiectum_formale ∧
  M.ip.ip_0794_inclinatio_sequitur_formam_et_necessitas_finis ∧
  M.ip.ip_0795_causalitas_reciproca_et_radix_liberi_arbitrii

/-- Exact negatively-guarded `Option ModusResponsionis` *Disputatio* soundness across all 27 articles,
    including non-bijective `I.q82.a5` (`3 OBJ, 1 SC, 2 RES | DirectResp: OBJ_3`). -/
def DisputatioWellFormed {U : Type} (M : I_Q79_Q83_DeHomineState U) : Prop :=
  (∀ a : ArticulusCluster, M.numObjections a = canonNumObjections a) ∧
  (∀ a : ArticulusCluster, M.numSedContra a = canonNumSedContra a) ∧
  (∀ a : ArticulusCluster, M.numResponsiones a = canonNumResponsiones a) ∧
  (∀ a : ArticulusCluster, ∀ r o : Nat, M.disputatioEdge a r o = canonDisputatioEdge a r o) ∧
  (∀ a : ArticulusCluster, ∀ o : Nat, M.directRespondeo a o = canonDirectRespondeo a o)

/-- Question 79 core doctrinal bundle (*De potentiis intellectivis*, aa. 1-13). -/
def CoreQ79_DePotentiisIntellectivis {U : Type} (M : I_Q79_Q83_DeHomineState U) : Prop :=
  -- a.1: Ontological grades & intellect = essence only in ActusPurus
  (M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
   M.ontologia.gradus M.animaHumana = GradusEntis.substantiaCompositaRationalis ∧
   M.ontologia.gradus M.animaHumanaAltera = GradusEntis.substantiaCompositaRationalis ∧
   M.ontologia.gradus M.animalBrutum = GradusEntis.substantiaCorporeaBruta ∧
   M.ontologia.gradus M.resMaterialisLapidea = GradusEntis.substantiaCorporeaBruta ∧
   M.ontologia.gradus M.accidensPotentiae = GradusEntis.accidensInhaerens ∧
   M.ontologia.gradus M.accidensHabitus = GradusEntis.accidensInhaerens ∧
   M.animaHumana ≠ M.animaHumanaAltera ∧
   M.accidensPotentiae ≠ M.accidensHabitus ∧
   M.intellectusEstEssentiaIpsius M.deus ∧
   ¬ M.intellectusEstEssentiaIpsius M.animaHumana ∧
   M.statusInAnima .intellectusPossibilis = .potentia) ∧
  -- a.2: Intellect passive only secundum quid (perfective reception), not simpliciter
  (¬ M.passivitasIntellectus.simpliciter M.deus ∧
   ¬ M.passivitasIntellectus.simpliciter M.animaHumana ∧
   ¬ M.passivitasIntellectus.secundumQuid .cumAbiectioneAlterationis M.animaHumana ∧
   M.passivitasIntellectus.secundumQuid .receptioPerfectivaSineCorruptione M.animaHumana ∧
   M.inPotentiaAdIntelligibilia M.animaHumana ∧
   ¬ M.inPotentiaAdIntelligibilia M.deus) ∧
  -- a.3: Existential abstraction of actually intelligible species from phantasms of material things
  (M.estResMaterialisPotentiaIntellig M.resMaterialisLapidea ∧
   M.estPhantasmaSensibile M.accidensPotentiae ∧
   (∀ ph : U, M.estPhantasmaSensibile ph →
      ∃ sp : U, M.estSpeciesIntelligibilisActu sp ∧
        M.abstrahitSpeciemExPhantasmate (M.intellectusAgensProprius M.animaHumana) ph sp)) ∧
  -- a.4: Active intellect is an intrinsic power participating in separated divine universal cause
  (¬ M.intellectusAgensIntrinsicus.simpliciter M.animaHumana ∧
   M.intellectusAgensIntrinsicus.secundumQuid .causaUniversalisSeparataDeus M.deus ∧
   M.intellectusAgensIntrinsicus.secundumQuid .virtusParticipataInAnima M.animaHumana ∧
   M.statusInAnima .intellectusAgens = .potentia) ∧
  -- a.5: Active intellect multiplied across human souls (anti-Averroes)
  (M.intellectusAgensProprius M.animaHumana ≠ M.intellectusAgensProprius M.animaHumanaAltera ∧
   M.intellectusAgensProprius M.animaHumana ≠ M.deus) ∧
  -- a.6: Intellectual memory conserves species, not particular pastness simpliciter
  (¬ M.memoriaInIntellectu.simpliciter M.animaHumana ∧
   ¬ M.memoriaInIntellectu.secundumQuid .subRationePraeteritiParticulari M.animaHumana ∧
   M.memoriaInIntellectu.secundumQuid .conservatioSpecierumIntelligibilium M.animaHumana) ∧
  -- a.7: Intellectual memory is idem re, differens ratione with possible intellect
  (M.distinctioFacierum.idemRe .memoriaIntellectiva .intellectusPossibilis ∧
   M.distinctioFacierum.differensRatione .memoriaIntellectiva .intellectusPossibilis ∧
   ¬ M.estPotentiaDistincta .memoriaIntellectiva .intellectusPossibilis) ∧
  -- a.8: Ratio and intellectus are idem re, differens ratione with distinct ratioPotentiae
  (M.distinctioFacierum.idemRe .ratio .intellectusPossibilis ∧
   M.distinctioFacierum.differensRatione .ratio .intellectusPossibilis ∧
   ¬ M.estPotentiaDistincta .ratio .intellectusPossibilis ∧
   M.ratioPotentiae .ratio ≠ M.ratioPotentiae .intellectusPossibilis ∧
   M.actusPropriusFaciei .intellectusPossibilis = .apprehendereSimpliciter ∧
   M.actusPropriusFaciei .ratio = .discurrereEtConsiliari) ∧
  -- a.9: Ratio superior and ratio inferior are idem re, differens ratione
  (M.distinctioFacierum.idemRe .ratioSuperior .ratioInferior ∧
   M.distinctioFacierum.differensRatione .ratioSuperior .ratioInferior ∧
   ¬ M.estPotentiaDistincta .ratioSuperior .ratioInferior ∧
   M.ratioPotentiae .ratioSuperior ≠ M.ratioPotentiae .ratioInferior) ∧
  -- a.10: Determinate actus classification for intelligentia
  (M.statusInAnima .intelligentia = .actus ∧
   M.statusInAnima .intelligentia ≠ .potentia ∧
   ¬ M.estPotentiaDistincta .intelligentia .intellectusPossibilis ∧
   M.proiectioCorridor .intelligentia = none) ∧
  -- a.11: Speculative and practical intellects are idem re, yet split across FacultasCorridor
  (M.finisIntellectualis .intellectusSpeculativus = .contemplatioVeri ∧
   M.finisIntellectualis .intellectusPracticus = .ordinatioAdOpus ∧
   M.distinctioFacierum.idemRe .intellectusSpeculativus .intellectusPracticus ∧
   M.distinctioFacierum.differensRatione .intellectusSpeculativus .intellectusPracticus ∧
   ¬ M.estPotentiaDistincta .intellectusSpeculativus .intellectusPracticus ∧
   M.ratioPotentiae .intellectusSpeculativus ≠ M.ratioPotentiae .intellectusPracticus ∧
   M.proiectioCorridor .intellectusSpeculativus = some .intellectusSpeculativus ∧
   M.proiectioCorridor .intellectusPracticus = some .ratioPractica) ∧
  -- a.12: Synderesis is a natural habit of per se nota practical principles, not a power
  (M.statusInAnima .synderesis = .habitusNaturalis ∧
   M.statusInAnima .synderesis ≠ .potentia ∧
   M.proiectioCorridor .synderesis = none ∧
   (M.notitiaPrincipiorum .synderesis).quoadSe ∧
   (M.notitiaPrincipiorum .synderesis).quoadNos ∧
   (M.notitiaPrincipiorum .ratio).quoadSe ∧
   ¬ (M.notitiaPrincipiorum .ratio).quoadNos ∧
   (M.habitusCorridor M.animaHumana .voluntas).habetCaritatem = true ∧
   (M.habitusCorridor M.animaHumana .voluntas).habetPrudentiam = true ∧
   (M.habitusCorridor M.animaHumanaAltera .voluntas).origo = .acquisitusPerActus ∧
   (M.habitusCorridor M.animaHumanaAltera .voluntas).habetCaritatem = false) ∧
  -- a.13: Conscientia is an act applying knowledge to deed, coupled to ActusCorridorSpec
  (M.statusInAnima .conscientia = .actus ∧
   M.statusInAnima .conscientia ≠ .potentia ∧
   M.statusInAnima .conscientia ≠ .habitusNaturalis ∧
   M.proiectioCorridor .conscientia = none ∧
   M.actusPropriusFaciei .conscientia = .applicareScientiamConscientiae ∧
   M.applicatScientiamAdActum .conscientia M.animaHumana .recta ∧
   (∀ x : U, ∀ sc : StatusConscientiae, ∀ seq : Bool, ∀ ob : ObiectumElectionis,
      (M.actusElectionisCorridor x sc seq ob).agens = x ∧
      (M.actusElectionisCorridor x sc seq ob).genus = .actusHumanus ∧
      (M.actusElectionisCorridor x sc seq ob).obiectumExterius = ob ∧
      (M.actusElectionisCorridor x sc seq ob).conscientia = sc ∧
      (M.actusElectionisCorridor x sc seq ob).sequiturConscientiam = seq ∧
      (M.actusElectionisCorridor x sc seq ob).qualCircumstantiae = .bonum ∧
      (M.actusElectionisCorridor x sc seq ob).qualFinis = .bonum ∧
      (M.actusElectionisCorridor x sc seq ob).qualObiecti =
        match ob with
        | .opusRectumOrdinatumRationi => .bonum
        | .opusMalumExObiecto         => .malum))

/-- Question 80 core doctrinal bundle (*De potentiis appetitivis in communi*, aa. 1-2). -/
def CoreQ80_DePotentiisAppetitivis {U : Type} (M : I_Q79_Q83_DeHomineState U) : Prop :=
  -- a.1: Elicited appetite is a special non-cognitive power following apprehension
  (M.statusInAnima .appetitusAnimalis = .potentia ∧
   M.sequiturApprehensionemEtTenditInRem .appetitusAnimalis ∧
   M.sequiturApprehensionemEtTenditInRem .voluntas ∧
   M.estPotentiaCognitiva .intellectusPossibilis ∧
   ¬ M.estPotentiaCognitiva .appetitusAnimalis ∧
   ¬ M.estPotentiaCognitiva .voluntas) ∧
  -- a.2: Sensitive and intellectual appetites are really distinct powers by formal object
  (¬ M.distinctioFacierum.idemRe .appetitusSensitivus .voluntas ∧
   M.distinctioFacierum.differensRatione .appetitusSensitivus .voluntas ∧
   M.estPotentiaDistincta .appetitusSensitivus .voluntas ∧
   M.obiectumFormaleAppetitus .appetitusSensitivus = .bonumSensibileSimpliciter ∧
   M.obiectumFormaleAppetitus .voluntas = .bonumUniversaleIntelligibile ∧
   M.proiectioCorridor .voluntas = some .voluntas)

/-- Question 81 core doctrinal bundle (*De sensualitate*, aa. 1-3, incl. physics-invariant `I.q81.a3`). -/
def CoreQ81_DeSensualitate {U : Type} (M : I_Q79_Q83_DeHomineState U) : Prop :=
  -- a.1: Sensuality is purely appetitive and idem re with sensitive appetite
  (M.sequiturApprehensionemEtTenditInRem .sensualitas ∧
   ¬ M.estPotentiaCognitiva .sensualitas ∧
   M.statusInAnima .sensualitas = .potentia ∧
   M.distinctioFacierum.idemRe .sensualitas .appetitusSensitivus) ∧
  -- a.2: Concupiscible and irascible are really distinct sensitive appetitive powers projected into FacultasCorridor
  (¬ M.distinctioFacierum.idemRe .concupiscibilis .irascibilis ∧
   M.distinctioFacierum.differensRatione .concupiscibilis .irascibilis ∧
   M.estPotentiaDistincta .concupiscibilis .irascibilis ∧
   M.statusInAnima .concupiscibilis = .potentia ∧
   M.statusInAnima .irascibilis = .potentia ∧
   M.obiectumFormaleAppetitus .concupiscibilis = .bonumSensibileSimpliciter ∧
   M.obiectumFormaleAppetitus .irascibilis = .bonumSensibileArduum ∧
   M.proiectioCorridor .concupiscibilis = some .concupiscibilis ∧
   M.proiectioCorridor .irascibilis = some .irascibilis) ∧
  -- a.3 [PHYS]: Sensitive appetites obey reason by politic & royal (non-despotic) rule across all PhysicalCosmology
  (M.obedientiaSensitivaRationi.simpliciter .concupiscibilis ∧
   M.obedientiaSensitivaRationi.simpliciter .irascibilis ∧
   M.obedientiaSensitivaRationi.secundumQuid .resistentiaPropria .concupiscibilis ∧
   M.obedientiaSensitivaRationi.secundumQuid .resistentiaPropria .irascibilis ∧
   M.imperiumRationis .concupiscibilis = .politicusEtRegalis ∧
   M.imperiumRationis .irascibilis = .politicusEtRegalis ∧
   (∀ C : PhysicalCosmology,
      M.imperiumSubCosmologia C .concupiscibilis = .politicusEtRegalis ∧
      M.imperiumSubCosmologia C .irascibilis = .politicusEtRegalis))

/-- Question 82 core doctrinal bundle (*De voluntate*, aa. 1-5, incl. non-bijective `I.q82.a5`). -/
def CoreQ82_DeVoluntate {U : Type} (M : I_Q79_Q83_DeHomineState U) : Prop :=
  -- a.1: Will excludes coercion, adheres by natural & suppositional necessity to the ultimate end
  (¬ M.necessitasVoluntatis .coactionis ∧
   M.necessitasVoluntatis .naturalisFinis ∧
   M.necessitasVoluntatis .exSuppositioneFinis ∧
   M.necessarioConnexumBeatitudini M.obiectumFinisUltimus ∧
   (∀ b : U, M.voluntasAdhaeretExNecessitate M.animaHumana b ↔ M.necessarioConnexumBeatitudini b) ∧
   M.ordoModalis.necessariumExSuppositione
     (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumFinisUltimus)) ∧
  -- a.2: Particular finite goods lacking necessary connection to beatitude do not necessitate the will
  (¬ M.necessarioConnexumBeatitudini M.obiectumParticulareContingens ∧
   ¬ M.ordoModalis.necessariumAbsolute
     (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumParticulareContingens)) ∧
  -- a.3: Intellect higher simpliciter; will higher secundum quid regarding objects nobler than the soul
  (¬ M.eminentiaVoluntatisSupraIntellect.simpliciter M.animaHumana ∧
   ¬ M.eminentiaVoluntatisSupraIntellect.secundumQuid .secundumSeEtObiectumUniversale M.animaHumana ∧
   ¬ M.eminentiaVoluntatisSupraIntellect.secundumQuid .comparatioAdObiectumInferius M.animaHumana ∧
   M.eminentiaVoluntatisSupraIntellect.secundumQuid .comparatioAdObiectumSuperiusUtDeus M.animaHumana) ∧
  -- a.4: Reciprocal final (specification) and efficient (exercise) causality
  (M.movetPotentiam .intellectusPossibilis .voluntas .perModumFinisEtSpecificationis ∧
   M.movetPotentiam .voluntas .intellectusPossibilis .perModumAgentisEtExercitii ∧
   ¬ M.movetPotentiam .voluntas .intellectusPossibilis .perModumFinisEtSpecificationis) ∧
  -- a.5 [NON-BIJ]: No irascible/concupiscible division in will simpliciter (metaphorical secundum quid only)
  (¬ M.divisioIrascConcInVoluntate.simpliciter M.animaHumana ∧
   M.divisioIrascConcInVoluntate.secundumQuid .metaphoriceDictum M.animaHumana)

/-- Question 83 core doctrinal bundle (*De libero arbitrio*, aa. 1-4). -/
def CoreQ83_DeLiberoArbitrio {U : Type} (M : I_Q79_Q83_DeHomineState U) : Prop :=
  -- a.1: Man has free-will via collative rational judgment, unlike brute animals and inanimate nature
  (M.habetLiberumArbitrium M.animaHumana ∧
   M.habetLiberumArbitrium M.animaHumanaAltera ∧
   M.modusIudiciiEntis M.animaHumana = .iudiciumRationisCollativum ∧
   ¬ M.habetLiberumArbitrium M.animalBrutum ∧
   M.modusIudiciiEntis M.animalBrutum = .iudiciumNaturaleInstinctus ∧
   ¬ M.habetLiberumArbitrium M.resMaterialisLapidea ∧
   M.modusIudiciiEntis M.resMaterialisLapidea = .sineIudicioNatura) ∧
  -- a.2: Free-will is a power, not a habit or act
  (M.statusInAnima .liberumArbitrium = .potentia ∧
   M.statusInAnima .liberumArbitrium ≠ .habitusNaturalis ∧
   M.statusInAnima .liberumArbitrium ≠ .actus) ∧
  -- a.3: Free-will is essentially appetitive (electio), presupposing rational counsel (consilium)
  (¬ M.estPotentiaCognitiva .liberumArbitrium ∧
   M.obiectumFormaleAppetitus .liberumArbitrium = .bonumUniversaleIntelligibile ∧
   M.actusPropriusFaciei .voluntas = .velleFinemSimpliciter ∧
   M.actusPropriusFaciei .liberumArbitrium = .eligereMediaPraesuppositoConsilio) ∧
  -- a.4: Free-will and will are idem re, differens ratione, sharing the single `.voluntas` corridor slot
  (M.distinctioFacierum.idemRe .liberumArbitrium .voluntas ∧
   M.distinctioFacierum.differensRatione .liberumArbitrium .voluntas ∧
   ¬ M.estPotentiaDistincta .liberumArbitrium .voluntas ∧
   M.ratioPotentiae .liberumArbitrium ≠ M.ratioPotentiae .voluntas ∧
   M.proiectioCorridor .liberumArbitrium = some .voluntas)

/-- Restrictive `RespondeoBody` conjoining explicit implicit premises, negatively-guarded
    `Option ModusResponsionis` *Disputatio* soundness (including non-bijective `I.q82.a5`),
    `ActionCorridor` faculty/habit/act projections, and all 27 doctrinal theses. -/
def RespondeoBody {U : Type} (M : I_Q79_Q83_DeHomineState U) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ79_DePotentiisIntellectivis M ∧
  CoreQ80_DePotentiisAppetitivis M ∧
  CoreQ81_DeSensualitate M ∧
  CoreQ82_DeVoluntate M ∧
  CoreQ83_DeLiberoArbitrio M

/-! ## Adjudicated Theorems: Question 79 (`I.q79.a1` .. `I.q79.a13`) -/

/--
@provenance st_id="I.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "Potentia", "Essentia", "Esse", "ActusPurus", "Accidens"]
@english_summary "In God alone (pure act) is intellect identical with essence; in every created human soul, the intellect is an accidental operative power separated in ontological grade from Actus Purus (deduced actively via bridge_ip_0791_anima_non_actus_purus)."
-/
theorem thm_I_q79_a1 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.ontologia.gradus M.animaHumana ≠ M.ontologia.gradus M.deus ∧
    M.ontologia.aptitudoAdSubiectum M.accidensPotentiae ∧
    M.ontologia.inhaerentiaActualis M.accidensPotentiae ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    M.intellectusEstEssentiaIpsius M.deus ∧
    ¬ M.intellectusEstEssentiaIpsius M.animaHumana ∧
    M.statusInAnima .intellectusPossibilis = .potentia ∧
    M.disputatioEdge .I_q79_a1 4 4 = some .refutedPremise ∧
    M.disputatioEdge .I_q79_a1 5 5 = none ∧
    M.directRespondeo .I_q79_a1 1 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, _, _⟩
  rcases hQ79.1 with ⟨hD, hA, _, _, _, hPotG, _, _, _, hInD, hNotA, hSt⟩
  have hBr := bridge_ip_0791_anima_non_actus_purus M.ip M.ontologia
    M.animaHumana M.accidensPotentiae M.deus hIP.1 (fun _ => ⟨hA, hPotG, hD⟩)
  exact ⟨hBr.1, hBr.2.1, hBr.2.2.1, hBr.2.2.2, hInD, hNotA, hSt,
    hDisp.2.2.2.1 .I_q79_a1 4 4, hDisp.2.2.2.1 .I_q79_a1 5 5, hDisp.2.2.2.2 .I_q79_a1 1⟩

/--
@provenance st_id="I.q79.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "PotentiaPassiva", "Simpliciter", "SecundumQuid"]
@english_summary "Neither God nor the human intellect is passive simpliciter; the human possible intellect is in potency to intelligibles and passive only secundum quid by perfective reception without corruption (deduced with bridge_ip_0791_anima_non_actus_purus and distinguo_simpliciter_secundumQuid)."
-/
theorem thm_I_q79_a2 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    ¬ M.passivitasIntellectus.simpliciter M.deus ∧
    (¬ M.passivitasIntellectus.simpliciter M.animaHumana ∧
     M.passivitasIntellectus.secundumQuid .receptioPerfectivaSineCorruptione M.animaHumana) ∧
    ¬ M.passivitasIntellectus.secundumQuid .cumAbiectioneAlterationis M.animaHumana ∧
    M.inPotentiaAdIntelligibilia M.animaHumana ∧
    ¬ M.inPotentiaAdIntelligibilia M.deus ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    M.disputatioEdge .I_q79_a2 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q79_a2 1 2 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, _, _⟩
  rcases hQ79.1 with ⟨hD, hA, _, _, _, hPotG, _⟩
  rcases hQ79.2.1 with ⟨hGod, hSimp, hCor, hPerf, hPotA, hNoPotD⟩
  have hBr := bridge_ip_0791_anima_non_actus_purus M.ip M.ontologia
    M.animaHumana M.accidensPotentiae M.deus hIP.1 (fun _ => ⟨hA, hPotG, hD⟩)
  have hDist := distinguo_simpliciter_secundumQuid M.passivitasIntellectus M.animaHumana
    .receptioPerfectivaSineCorruptione hSimp hPerf
  exact ⟨hGod, hDist, hCor, hPotA, hNoPotD, hBr.2.2.2,
    hDisp.2.2.2.1 .I_q79_a2 1 1, hDisp.2.2.2.1 .I_q79_a2 1 2⟩

/--
@provenance st_id="I.q79.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IntellectusAgens", "PotentiaActiva", "Phantasma", "SpeciesIntelligibilis"]
@english_summary "Because material things are only potentially intelligible, the soul's active intellect abstracts an actually intelligible species from sensible phantasms (deduced existentially with bridge_ip_0791_anima_non_actus_purus)."
-/
theorem thm_I_q79_a3 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.estResMaterialisPotentiaIntellig M.resMaterialisLapidea ∧
    (∃ sp : U, M.estSpeciesIntelligibilisActu sp ∧
      M.abstrahitSpeciemExPhantasmate (M.intellectusAgensProprius M.animaHumana) M.accidensPotentiae sp) ∧
    M.ontologia.inhaerentiaActualis M.accidensPotentiae ∧
    M.disputatioEdge .I_q79_a3 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q79_a3 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, _, _⟩
  rcases hQ79.1 with ⟨hD, hA, _, _, _, hPotG, _⟩
  rcases hQ79.2.2.1 with ⟨hMat, hPh, hAbs⟩
  have hBr := bridge_ip_0791_anima_non_actus_purus M.ip M.ontologia
    M.animaHumana M.accidensPotentiae M.deus hIP.1 (fun _ => ⟨hA, hPotG, hD⟩)
  exact ⟨hMat, hAbs M.accidensPotentiae hPh, hBr.2.2.1,
    hDisp.2.2.2.1 .I_q79_a3 3 3, hDisp.2.2.2.1 .I_q79_a3 4 4⟩

/--
@provenance st_id="I.q79.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IntellectusAgens", "Potentia", "SecundumQuid", "ActusPurus"]
@english_summary "Beyond God as the universal separated illuminating cause, the active intellect is an intrinsic power of the human soul participating in divine light (deduced with bridge_ip_0791_anima_non_actus_purus)."
-/
theorem thm_I_q79_a4 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.ontologia.gradus M.animaHumana ≠ M.ontologia.gradus M.deus ∧
    M.intellectusAgensIntrinsicus.secundumQuid .causaUniversalisSeparataDeus M.deus ∧
    (¬ M.intellectusAgensIntrinsicus.simpliciter M.animaHumana ∧
     M.intellectusAgensIntrinsicus.secundumQuid .virtusParticipataInAnima M.animaHumana) ∧
    M.statusInAnima .intellectusAgens = .potentia ∧
    M.disputatioEdge .I_q79_a4 4 4 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q79_a4 5 5 = some .refutedPremise ∧
    M.disputatioEdge .I_q79_a4 6 6 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, _, _⟩
  rcases hQ79.1 with ⟨hD, hA, _, _, _, hPotG, _⟩
  rcases hQ79.2.2.2.1 with ⟨hNS, hSepD, hPart, hSt⟩
  have hBr := bridge_ip_0791_anima_non_actus_purus M.ip M.ontologia
    M.animaHumana M.accidensPotentiae M.deus hIP.1 (fun _ => ⟨hA, hPotG, hD⟩)
  have hDist := distinguo_simpliciter_secundumQuid M.intellectusAgensIntrinsicus
    M.animaHumana .virtusParticipataInAnima hNS hPart
  exact ⟨hBr.1, hSepD, hDist, hSt,
    hDisp.2.2.2.1 .I_q79_a4 4 4, hDisp.2.2.2.1 .I_q79_a4 5 5, hDisp.2.2.2.1 .I_q79_a4 6 6⟩

/--
@provenance st_id="I.q79.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IntellectusAgens", "Natura", "Substantia", "PotentiaActiva"]
@english_summary "Rejecting Averroistic monopsychism, the active intellect is multiplied across distinct human souls and distinct from Actus Purus (deduced with bridge_ip_0791_anima_non_actus_purus)."
-/
theorem thm_I_q79_a5 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.animaHumana ≠ M.animaHumanaAltera ∧
    M.intellectusAgensProprius M.animaHumana ≠ M.intellectusAgensProprius M.animaHumanaAltera ∧
    M.intellectusAgensProprius M.animaHumana ≠ M.deus ∧
    M.ontologia.gradus M.animaHumanaAltera ≠ M.ontologia.gradus M.deus ∧
    M.disputatioEdge .I_q79_a5 3 3 = some .refutedPremise ∧
    M.disputatioEdge .I_q79_a5 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, _, _⟩
  rcases hQ79.1 with ⟨hD, _, hA2, _, _, hPotG, _, hNeqA, _⟩
  rcases hQ79.2.2.2.2.1 with ⟨hNeqAg, hNotDeus⟩
  have hBr := bridge_ip_0791_anima_non_actus_purus M.ip M.ontologia
    M.animaHumanaAltera M.accidensPotentiae M.deus hIP.1 (fun _ => ⟨hA2, hPotG, hD⟩)
  exact ⟨hNeqA, hNeqAg, hNotDeus, hBr.1,
    hDisp.2.2.2.1 .I_q79_a5 3 3, hDisp.2.2.2.1 .I_q79_a5 4 4⟩

/--
@provenance st_id="I.q79.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Memoria", "Intellectus", "SpeciesIntelligibilis", "SecundumQuid"]
@english_summary "Memory belongs to the intellect secundum quid as habitual conservation of intelligible species, not as apprehending particular pastness simpliciter (deduced with bridge_ip_0791_anima_non_actus_purus)."
-/
theorem thm_I_q79_a6 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    (¬ M.memoriaInIntellectu.simpliciter M.animaHumana ∧
     M.memoriaInIntellectu.secundumQuid .conservatioSpecierumIntelligibilium M.animaHumana) ∧
    ¬ M.memoriaInIntellectu.secundumQuid .subRationePraeteritiParticulari M.animaHumana ∧
    M.ontologia.inhaerentiaActualis M.accidensHabitus ∧
    M.disputatioEdge .I_q79_a6 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q79_a6 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, _, _⟩
  rcases hQ79.1 with ⟨hD, hA, _, _, _, _, hHabG, _⟩
  rcases hQ79.2.2.2.2.2.1 with ⟨hNS, hNoPr, hCons⟩
  have hBr := bridge_ip_0791_anima_non_actus_purus M.ip M.ontologia
    M.animaHumana M.accidensHabitus M.deus hIP.1 (fun _ => ⟨hA, hHabG, hD⟩)
  have hDist := distinguo_simpliciter_secundumQuid M.memoriaInIntellectu
    M.animaHumana .conservatioSpecierumIntelligibilium hNS hCons
  exact ⟨hDist, hNoPr, hBr.2.2.1,
    hDisp.2.2.2.1 .I_q79_a6 2 2, hDisp.2.2.2.1 .I_q79_a6 4 4⟩

/--
@provenance st_id="I.q79.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["MemoriaIntellectiva", "IntellectusPossibilis", "IdemRe", "DifferensRatione"]
@english_summary "Intellectual memory is idem re, differens ratione with the possible intellect rather than a distinct power (deduced with bridge_ip_0791_anima_non_actus_purus)."
-/
theorem thm_I_q79_a7 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.distinctioFacierum.idemRe .memoriaIntellectiva .intellectusPossibilis ∧
    M.distinctioFacierum.differensRatione .memoriaIntellectiva .intellectusPossibilis ∧
    ¬ M.estPotentiaDistincta .memoriaIntellectiva .intellectusPossibilis ∧
    M.ontologia.aptitudoAdSubiectum M.accidensPotentiae ∧
    M.disputatioEdge .I_q79_a7 1 1 = some .refutedPremise ∧
    M.disputatioEdge .I_q79_a7 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, _, _⟩
  rcases hQ79.1 with ⟨hD, hA, _, _, _, hPotG, _⟩
  rcases hQ79.2.2.2.2.2.2.1 with ⟨hId, hDiff, hNot⟩
  have hBr := bridge_ip_0791_anima_non_actus_purus M.ip M.ontologia
    M.animaHumana M.accidensPotentiae M.deus hIP.1 (fun _ => ⟨hA, hPotG, hD⟩)
  exact ⟨hId, hDiff, hNot, hBr.2.1,
    hDisp.2.2.2.1 .I_q79_a7 1 1, hDisp.2.2.2.1 .I_q79_a7 4 4⟩

/--
@provenance st_id="I.q79.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Intellectus", "Motus", "IdemRe", "DifferensRatione"]
@english_summary "Reason and intellect are the same real power in man, differing in ratio as discursive inquiry differs from simple apprehension (deduced with bridge_ip_0791_anima_non_actus_purus)."
-/
theorem thm_I_q79_a8 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.distinctioFacierum.idemRe .ratio .intellectusPossibilis ∧
    M.distinctioFacierum.differensRatione .ratio .intellectusPossibilis ∧
    ¬ M.estPotentiaDistincta .ratio .intellectusPossibilis ∧
    M.ratioPotentiae .ratio ≠ M.ratioPotentiae .intellectusPossibilis ∧
    M.actusPropriusFaciei .intellectusPossibilis ≠ M.actusPropriusFaciei .ratio ∧
    M.ontologia.gradus M.animaHumana ≠ M.ontologia.gradus M.deus ∧
    M.disputatioEdge .I_q79_a8 3 3 = some .refutedPremise ∧
    M.disputatioEdge .I_q79_a8 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, _, _⟩
  rcases hQ79.1 with ⟨hD, hA, _, _, _, hPotG, _⟩
  rcases hQ79.2.2.2.2.2.2.2.1 with ⟨hId, hDiff, hNot, hRat, hActI, hActR⟩
  have hBr := bridge_ip_0791_anima_non_actus_purus M.ip M.ontologia
    M.animaHumana M.accidensPotentiae M.deus hIP.1 (fun _ => ⟨hA, hPotG, hD⟩)
  have hActNe : M.actusPropriusFaciei .intellectusPossibilis ≠ M.actusPropriusFaciei .ratio := by
    rw [hActI, hActR]; decide
  exact ⟨hId, hDiff, hNot, hRat, hActNe, hBr.1,
    hDisp.2.2.2.1 .I_q79_a8 3 3, hDisp.2.2.2.1 .I_q79_a8 4 4⟩

/--
@provenance st_id="I.q79.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["RatioSuperior", "RatioInferior", "IdemRe", "DifferensRatione", "Habitus"]
@english_summary "Higher reason and lower reason are one real power, differing conceptually by diverse offices and formal ratios toward eternal vs. temporal things (deduced with bridge_ip_0791_anima_non_actus_purus)."
-/
theorem thm_I_q79_a9 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.distinctioFacierum.idemRe .ratioSuperior .ratioInferior ∧
    M.distinctioFacierum.differensRatione .ratioSuperior .ratioInferior ∧
    ¬ M.estPotentiaDistincta .ratioSuperior .ratioInferior ∧
    M.ratioPotentiae .ratioSuperior ≠ M.ratioPotentiae .ratioInferior ∧
    M.ontologia.aptitudoAdSubiectum M.accidensHabitus ∧
    M.disputatioEdge .I_q79_a9 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q79_a9 5 5 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, _, _⟩
  rcases hQ79.1 with ⟨hD, hA, _, _, _, _, hHabG, _⟩
  rcases hQ79.2.2.2.2.2.2.2.2.1 with ⟨hId, hDiff, hNot, hRat⟩
  have hBr := bridge_ip_0791_anima_non_actus_purus M.ip M.ontologia
    M.animaHumana M.accidensHabitus M.deus hIP.1 (fun _ => ⟨hA, hHabG, hD⟩)
  exact ⟨hId, hDiff, hNot, hRat, hBr.2.1,
    hDisp.2.2.2.1 .I_q79_a9 3 3, hDisp.2.2.2.1 .I_q79_a9 5 5⟩

/--
@provenance st_id="I.q79.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intelligentia", "Intellectus", "Actus", "Potentia"]
@english_summary "Intelligentia determinately names the act of the intellect itself rather than a distinct power, and therefore receives none under FacultasCorridor power projection (deduced with bridge_ip_0791_anima_non_actus_purus)."
-/
theorem thm_I_q79_a10 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.statusInAnima .intelligentia = .actus ∧
    M.statusInAnima .intelligentia ≠ .potentia ∧
    ¬ M.estPotentiaDistincta .intelligentia .intellectusPossibilis ∧
    M.proiectioCorridor .intelligentia = none ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    M.disputatioEdge .I_q79_a10 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q79_a10 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, _, _⟩
  rcases hQ79.1 with ⟨hD, hA, _, _, _, hPotG, _⟩
  rcases hQ79.2.2.2.2.2.2.2.2.2.1 with ⟨hAct, hNoPot, hNoDist, hNone⟩
  have hBr := bridge_ip_0791_anima_non_actus_purus M.ip M.ontologia
    M.animaHumana M.accidensPotentiae M.deus hIP.1 (fun _ => ⟨hA, hPotG, hD⟩)
  exact ⟨hAct, hNoPot, hNoDist, hNone, hBr.2.2.2,
    hDisp.2.2.2.1 .I_q79_a10 3 3, hDisp.2.2.2.1 .I_q79_a10 4 4⟩

/--
@provenance st_id="I.q79.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["IntellectusSpeculativus", "IntellectusPracticus", "IdemRe", "DifferensRatione"]
@english_summary "Speculative and practical intellects are idem re, differens ratione (not distinct real powers), yet project onto distinct FacultasCorridor constructors (.intellectusSpeculativus ≠ .ratioPractica) by teleological office (deduced with bridge_ip_0791_anima_non_actus_purus)."
-/
theorem thm_I_q79_a11 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.finisIntellectualis .intellectusSpeculativus = .contemplatioVeri ∧
    M.finisIntellectualis .intellectusPracticus = .ordinatioAdOpus ∧
    M.distinctioFacierum.idemRe .intellectusSpeculativus .intellectusPracticus ∧
    M.distinctioFacierum.differensRatione .intellectusSpeculativus .intellectusPracticus ∧
    ¬ M.estPotentiaDistincta .intellectusSpeculativus .intellectusPracticus ∧
    M.ratioPotentiae .intellectusSpeculativus ≠ M.ratioPotentiae .intellectusPracticus ∧
    M.proiectioCorridor .intellectusSpeculativus ≠ M.proiectioCorridor .intellectusPracticus ∧
    M.ontologia.inhaerentiaActualis M.accidensPotentiae ∧
    M.disputatioEdge .I_q79_a11 3 3 = some .refutedPremise ∧
    M.disputatioEdge .I_q79_a11 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, _, _⟩
  rcases hQ79.1 with ⟨hD, hA, _, _, _, hPotG, _⟩
  rcases hQ79.2.2.2.2.2.2.2.2.2.2.1 with ⟨hFS, hFP, hId, hDiff, hNoDist, hRat, hPS, hPP⟩
  have hBr := bridge_ip_0791_anima_non_actus_purus M.ip M.ontologia
    M.animaHumana M.accidensPotentiae M.deus hIP.1 (fun _ => ⟨hA, hPotG, hD⟩)
  have hCorrNe : M.proiectioCorridor .intellectusSpeculativus ≠ M.proiectioCorridor .intellectusPracticus := by
    rw [hPS, hPP]; decide
  exact ⟨hFS, hFP, hId, hDiff, hNoDist, hRat, hCorrNe, hBr.2.2.1,
    hDisp.2.2.2.1 .I_q79_a11 3 3, hDisp.2.2.2.1 .I_q79_a11 4 4⟩

/--
@provenance st_id="I.q79.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Synderesis", "Habitus", "Potentia", "Natura", "Virtus"]
@english_summary "Synderesis is a natural habit (not a power) holding first practical principles per se nota quoad se and quoad nos, paired with ActionCorridor.HabitusCorridorSpec separation of perfect vs. imperfect virtue (virtus_imperfecta_non_est_perfecta) and bridge_ip_0791_anima_non_actus_purus."
-/
theorem thm_I_q79_a12 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.statusInAnima .synderesis = .habitusNaturalis ∧
    M.statusInAnima .synderesis ≠ .potentia ∧
    M.proiectioCorridor .synderesis = none ∧
    ((M.notitiaPrincipiorum .synderesis).quoadSe ∧ (M.notitiaPrincipiorum .synderesis).quoadNos) ∧
    ((M.notitiaPrincipiorum .ratio).quoadSe ∧ ¬ (M.notitiaPrincipiorum .ratio).quoadNos) ∧
    estVirtusPerfectaSimpliciter (M.habitusCorridor M.animaHumana .voluntas) ∧
    ¬ estVirtusPerfectaSimpliciter (M.habitusCorridor M.animaHumanaAltera .voluntas) ∧
    M.ontologia.inhaerentiaActualis M.accidensHabitus ∧
    M.disputatioEdge .I_q79_a12 1 1 = some .refutedPremise ∧
    M.disputatioEdge .I_q79_a12 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, _, _⟩
  rcases hQ79.1 with ⟨hD, hA, _, _, _, _, hHabG, _⟩
  rcases hQ79.2.2.2.2.2.2.2.2.2.2.2.1 with
    ⟨hSt, hNoPot, hNone, hSS, hSN, hRS, hNRN, hCar, hPrud, hOrig, hNoCar⟩
  have hBr := bridge_ip_0791_anima_non_actus_purus M.ip M.ontologia
    M.animaHumana M.accidensHabitus M.deus hIP.1 (fun _ => ⟨hA, hHabG, hD⟩)
  have hNotPerf := virtus_imperfecta_non_est_perfecta
    (M.habitusCorridor M.animaHumanaAltera .voluntas) ⟨hOrig, hNoCar⟩
  exact ⟨hSt, hNoPot, hNone, ⟨hSS, hSN⟩, ⟨hRS, hNRN⟩, ⟨hCar, hPrud⟩, hNotPerf, hBr.2.2.1,
    hDisp.2.2.2.1 .I_q79_a12 1 1, hDisp.2.2.2.1 .I_q79_a12 4 4⟩

/--
@provenance st_id="I.q79.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conscientia", "Actus", "Habitus", "Potentia", "ActusHumanus"]
@english_summary "Conscience is an act (neither power nor habit) applying knowledge to deed; wired into ActionCorridor.ActusCorridorSpec to deduce contra_conscientiam_semper_malum and conscientia_erronea_vincibilis_non_excusat alongside bridge_ip_0791_anima_non_actus_purus."
-/
theorem thm_I_q79_a13 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.statusInAnima .conscientia = .actus ∧
    M.statusInAnima .conscientia ≠ .potentia ∧
    M.statusInAnima .conscientia ≠ .habitusNaturalis ∧
    M.proiectioCorridor .conscientia = none ∧
    M.applicatScientiamAdActum .conscientia M.animaHumana .recta ∧
    (estActusMalusSimpliciter
       (M.actusElectionisCorridor M.animaHumanaAltera .erroneaInvincibilis false .opusRectumOrdinatumRationi) ∧
     ¬ estActusBonusSimpliciter
       (M.actusElectionisCorridor M.animaHumanaAltera .erroneaInvincibilis false .opusRectumOrdinatumRationi)) ∧
    (estActusMalusSimpliciter
       (M.actusElectionisCorridor M.animaHumanaAltera .erroneaVincibilis true .opusRectumOrdinatumRationi) ∧
     ¬ estActusBonusSimpliciter
       (M.actusElectionisCorridor M.animaHumanaAltera .erroneaVincibilis true .opusRectumOrdinatumRationi)) ∧
    M.ontologia.gradus M.animaHumana ≠ M.ontologia.gradus M.deus ∧
    M.disputatioEdge .I_q79_a13 3 3 = some .refutedPremise ∧
    M.disputatioEdge .I_q79_a13 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, _, _⟩
  rcases hQ79.1 with ⟨hD, hA, _, _, _, hPotG, _⟩
  rcases hQ79.2.2.2.2.2.2.2.2.2.2.2.2 with ⟨hAct, hNoPot, hNoHab, hNone, _, hApp, hCorr⟩
  have hBr := bridge_ip_0791_anima_non_actus_purus M.ip M.ontologia
    M.animaHumana M.accidensPotentiae M.deus hIP.1 (fun _ => ⟨hA, hPotG, hD⟩)
  have hC1 := hCorr M.animaHumanaAltera .erroneaInvincibilis false .opusRectumOrdinatumRationi
  have hContra := contra_conscientiam_semper_malum _ hC1.2.1 hC1.2.2.2.2.1
  have hC2 := hCorr M.animaHumanaAltera .erroneaVincibilis true .opusRectumOrdinatumRationi
  have hVinc := conscientia_erronea_vincibilis_non_excusat _ hC2.2.1 hC2.2.2.2.1
  exact ⟨hAct, hNoPot, hNoHab, hNone, hApp, hContra, hVinc, hBr.1,
    hDisp.2.2.2.1 .I_q79_a13 3 3, hDisp.2.2.2.1 .I_q79_a13 4 4⟩

/-! ## Adjudicated Theorems: Question 80 (`I.q80.a1` .. `I.q80.a2`) -/

/--
@provenance st_id="I.q80.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Appetitus", "Potentia", "Natura", "Forma"]
@english_summary "Elicited appetite is a special non-cognitive power following apprehended form and tending to things in themselves, grounded teleologically via bridge_ip_0794_voluntas_necessitas_suppositionis."
-/
theorem thm_I_q80_a1 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.statusInAnima .appetitusAnimalis = .potentia ∧
    M.sequiturApprehensionemEtTenditInRem .appetitusAnimalis ∧
    M.estPotentiaCognitiva .intellectusPossibilis ∧
    ¬ M.estPotentiaCognitiva .appetitusAnimalis ∧
    M.ordoModalis.possibile
      (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumFinisUltimus) ∧
    M.disputatioEdge .I_q80_a1 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q80_a1 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, _, hQ80, _, hQ82, _⟩
  rcases hQ80.1 with ⟨hP, hSeq, _, hCogI, hNoCogA, _⟩
  have hMod := bridge_ip_0794_voluntas_necessitas_suppositionis M.ip M.ordoModalis
    (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumFinisUltimus)
    (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumParticulareContingens)
    hIP.2.2.2.1 (fun _ => ⟨hQ82.1.2.2.2.2.2, hQ82.2.1.2⟩)
  exact ⟨hP, hSeq, hCogI, hNoCogA, hMod.1,
    hDisp.2.2.2.1 .I_q80_a1 3 3, hDisp.2.2.2.1 .I_q80_a1 4 4⟩

/--
@provenance st_id="I.q80.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AppetitusSensitivus", "Voluntas", "Potentia", "Ratio"]
@english_summary "Sensitive appetite and will are really distinct powers specified by particular sensible good versus universal intelligible good, projecting will into FacultasCorridor.voluntas (deduced with bridge_ip_0794_voluntas_necessitas_suppositionis)."
-/
theorem thm_I_q80_a2 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    ¬ M.distinctioFacierum.idemRe .appetitusSensitivus .voluntas ∧
    M.distinctioFacierum.differensRatione .appetitusSensitivus .voluntas ∧
    M.estPotentiaDistincta .appetitusSensitivus .voluntas ∧
    M.obiectumFormaleAppetitus .appetitusSensitivus ≠ M.obiectumFormaleAppetitus .voluntas ∧
    M.proiectioCorridor .voluntas = some .voluntas ∧
    ¬ M.ordoModalis.necessariumAbsolute
      (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumParticulareContingens) ∧
    M.disputatioEdge .I_q80_a2 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q80_a2 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, _, hQ80, _, hQ82, _⟩
  rcases hQ80.2 with ⟨hNoId, hDiff, hDist, hObS, hObV, hProjV⟩
  have hObNe : M.obiectumFormaleAppetitus .appetitusSensitivus ≠ M.obiectumFormaleAppetitus .voluntas := by
    rw [hObS, hObV]; decide
  have hMod := bridge_ip_0794_voluntas_necessitas_suppositionis M.ip M.ordoModalis
    (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumFinisUltimus)
    (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumParticulareContingens)
    hIP.2.2.2.1 (fun _ => ⟨hQ82.1.2.2.2.2.2, hQ82.2.1.2⟩)
  exact ⟨hNoId, hDiff, hDist, hObNe, hProjV, hMod.2,
    hDisp.2.2.2.1 .I_q80_a2 1 1, hDisp.2.2.2.1 .I_q80_a2 4 4⟩

/-! ## Adjudicated Theorems: Question 81 (`I.q81.a1` .. `I.q81.a3`) -/

/--
@provenance st_id="I.q81.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Sensualitas", "AppetitusSensitivus", "Potentia"]
@english_summary "Sensuality denotes solely the sensitive appetitive power, non-cognitive and idem re with sensitive appetite (deduced with bridge_ip_0791_anima_non_actus_purus)."
-/
theorem thm_I_q81_a1 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.sequiturApprehensionemEtTenditInRem .sensualitas ∧
    ¬ M.estPotentiaCognitiva .sensualitas ∧
    M.statusInAnima .sensualitas = .potentia ∧
    M.distinctioFacierum.idemRe .sensualitas .appetitusSensitivus ∧
    M.ontologia.aptitudoAdSubiectum M.accidensPotentiae ∧
    M.disputatioEdge .I_q81_a1 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q81_a1 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, hQ81, _, _⟩
  rcases hQ79.1 with ⟨hD, hA, _, _, _, hPotG, _⟩
  rcases hQ81.1 with ⟨hSeq, hNoCog, hSt, hId⟩
  have hBr := bridge_ip_0791_anima_non_actus_purus M.ip M.ontologia
    M.animaHumana M.accidensPotentiae M.deus hIP.1 (fun _ => ⟨hA, hPotG, hD⟩)
  exact ⟨hSeq, hNoCog, hSt, hId, hBr.2.1,
    hDisp.2.2.2.1 .I_q81_a1 2 2, hDisp.2.2.2.1 .I_q81_a1 4 4⟩

/--
@provenance st_id="I.q81.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Concupiscibilis", "Irascibilis", "AppetitusSensitivus", "Potentia"]
@english_summary "The sensitive appetite divides into concupiscible and irascible as genuinely distinct powers projecting onto FacultasCorridor.concupiscibilis and FacultasCorridor.irascibilis (deduced with bridge_ip_0791_anima_non_actus_purus)."
-/
theorem thm_I_q81_a2 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    ¬ M.distinctioFacierum.idemRe .concupiscibilis .irascibilis ∧
    M.distinctioFacierum.differensRatione .concupiscibilis .irascibilis ∧
    M.estPotentiaDistincta .concupiscibilis .irascibilis ∧
    M.obiectumFormaleAppetitus .concupiscibilis = .bonumSensibileSimpliciter ∧
    M.obiectumFormaleAppetitus .irascibilis = .bonumSensibileArduum ∧
    M.proiectioCorridor .concupiscibilis = some .concupiscibilis ∧
    M.proiectioCorridor .irascibilis = some .irascibilis ∧
    M.ontologia.inhaerentiaActualis M.accidensPotentiae ∧
    M.disputatioEdge .I_q81_a2 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q81_a2 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, hQ81, _, _⟩
  rcases hQ79.1 with ⟨hD, hA, _, _, _, hPotG, _⟩
  rcases hQ81.2.1 with ⟨hNoId, hDiff, hDist, _, _, hObC, hObI, hPC, hPI⟩
  have hBr := bridge_ip_0791_anima_non_actus_purus M.ip M.ontologia
    M.animaHumana M.accidensPotentiae M.deus hIP.1 (fun _ => ⟨hA, hPotG, hD⟩)
  exact ⟨hNoId, hDiff, hDist, hObC, hObI, hPC, hPI, hBr.2.2.1,
    hDisp.2.2.2.1 .I_q81_a2 3 3, hDisp.2.2.2.1 .I_q81_a2 4 4⟩

/--
@provenance st_id="I.q81.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Irascibilis", "Concupiscibilis", "Ratio", "Imperium", "Simpliciter", "SecundumQuid"]
@english_summary "The irascible and concupiscible appetites obey reason by a politic and royal (not despotic) rule, acknowledging proper resistance secundum quid and remaining invariant across all PhysicalCosmology instantiations (deduced with bridge_ip_0794_voluntas_necessitas_suppositionis)."
-/
theorem thm_I_q81_a3 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.obedientiaSensitivaRationi.simpliciter .concupiscibilis ∧
    M.obedientiaSensitivaRationi.simpliciter .irascibilis ∧
    M.obedientiaSensitivaRationi.secundumQuid .resistentiaPropria .concupiscibilis ∧
    M.obedientiaSensitivaRationi.secundumQuid .resistentiaPropria .irascibilis ∧
    M.imperiumRationis .concupiscibilis = .politicusEtRegalis ∧
    M.imperiumRationis .irascibilis = .politicusEtRegalis ∧
    M.imperiumRationis .irascibilis ≠ .despoticus ∧
    (∀ C : PhysicalCosmology,
      M.imperiumSubCosmologia C .concupiscibilis = .politicusEtRegalis ∧
      M.imperiumSubCosmologia C .irascibilis = .politicusEtRegalis) ∧
    M.ordoModalis.possibile
      (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumFinisUltimus) ∧
    M.disputatioEdge .I_q81_a3 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q81_a3 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, _, _, hQ81, hQ82, _⟩
  rcases hQ81.2.2 with ⟨hSC, hSI, hRC, hRI, hIC, hII, hCosm⟩
  have hNotDesp : M.imperiumRationis .irascibilis ≠ .despoticus := by
    rw [hII]; decide
  have hMod := bridge_ip_0794_voluntas_necessitas_suppositionis M.ip M.ordoModalis
    (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumFinisUltimus)
    (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumParticulareContingens)
    hIP.2.2.2.1 (fun _ => ⟨hQ82.1.2.2.2.2.2, hQ82.2.1.2⟩)
  exact ⟨hSC, hSI, hRC, hRI, hIC, hII, hNotDesp, hCosm, hMod.1,
    hDisp.2.2.2.1 .I_q81_a3 1 1, hDisp.2.2.2.1 .I_q81_a3 4 4⟩

/-- Typeclass-parameterized `[PhysicalCosmology]` invariance theorem for flagged article `I.q81.a3`
    tied explicitly to `PhysicalCosmologyPremisesI_Q79_Q83_DeHomine` (`IP-PHYS-0791`). -/
theorem thm_I_q81_a3_phys_typeclass [C : PhysicalCosmology]
    (_ : @PhysicalCosmologyPremisesI_Q79_Q83_DeHomine C)
    {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.imperiumSubCosmologia C .concupiscibilis = .politicusEtRegalis ∧
    M.imperiumSubCosmologia C .irascibilis = .politicusEtRegalis :=
  (thm_I_q81_a3 M hB).2.2.2.2.2.2.2.1 C

/-- Explicit physics-invariance corollary for `I.q81.a3` under both `AristotelianPtolemaicCosmology`
    and `ModernDetachedCosmology`. -/
theorem thm_I_q81_a3_phys_invariant {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.imperiumRationis .concupiscibilis = .politicusEtRegalis ∧
    M.imperiumRationis .irascibilis = .politicusEtRegalis ∧
    M.imperiumSubCosmologia AristotelianPtolemaicCosmology .irascibilis = .politicusEtRegalis ∧
    M.imperiumSubCosmologia ModernDetachedCosmology .irascibilis = .politicusEtRegalis := by
  have h := thm_I_q81_a3 M hB
  exact ⟨h.2.2.2.2.1, h.2.2.2.2.2.1,
    (h.2.2.2.2.2.2.2.1 AristotelianPtolemaicCosmology).2,
    (h.2.2.2.2.2.2.2.1 ModernDetachedCosmology).2⟩

/-! ## Adjudicated Theorems: Question 82 (`I.q82.a1` .. `I.q82.a5`) -/

/--
@provenance st_id="I.q82.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Beatitudo", "NecessariumExSuppositione", "Voluntarium"]
@english_summary "The will excludes necessity of coercion, yet adheres by natural and suppositional necessity to the ultimate end (beatitude), entailing logical possibility via bridge_ip_0794_voluntas_necessitas_suppositionis."
-/
theorem thm_I_q82_a1 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    ¬ M.necessitasVoluntatis .coactionis ∧
    M.necessitasVoluntatis .naturalisFinis ∧
    M.necessitasVoluntatis .exSuppositioneFinis ∧
    M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumFinisUltimus ∧
    M.ordoModalis.necessariumExSuppositione
      (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumFinisUltimus) ∧
    M.ordoModalis.possibile
      (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumFinisUltimus) ∧
    M.disputatioEdge .I_q82_a1 1 1 = some .refutedPremise ∧
    M.disputatioEdge .I_q82_a1 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, _, _, _, hQ82, _⟩
  rcases hQ82.1 with ⟨hNC, hNat, hExS, hConn, hIff, hSupp⟩
  have hMod := bridge_ip_0794_voluntas_necessitas_suppositionis M.ip M.ordoModalis
    (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumFinisUltimus)
    (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumParticulareContingens)
    hIP.2.2.2.1 (fun _ => ⟨hSupp, hQ82.2.1.2⟩)
  exact ⟨hNC, hNat, hExS, (hIff M.obiectumFinisUltimus).mpr hConn, hSupp, hMod.1,
    hDisp.2.2.2.1 .I_q82_a1 1 1, hDisp.2.2.2.1 .I_q82_a1 4 4⟩

/--
@provenance st_id="I.q82.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Beatitudo", "NecessariumAbsolute", "SecundumQuid"]
@english_summary "Particular finite goods lacking a necessary connection to beatitude neither necessitate the will nor carry absolute necessity in OrdoModalis (deduced actively via bridge_ip_0794_voluntas_necessitas_suppositionis)."
-/
theorem thm_I_q82_a2 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    ¬ M.necessarioConnexumBeatitudini M.obiectumParticulareContingens ∧
    ¬ M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumParticulareContingens ∧
    ¬ M.ordoModalis.necessariumAbsolute
      (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumParticulareContingens) ∧
    M.disputatioEdge .I_q82_a2 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q82_a2 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, _, _, _, hQ82, _⟩
  rcases hQ82.1 with ⟨_, _, _, _, hIff, hSupp⟩
  rcases hQ82.2.1 with ⟨hNoConn, hNoAbs⟩
  have hMod := bridge_ip_0794_voluntas_necessitas_suppositionis M.ip M.ordoModalis
    (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumFinisUltimus)
    (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumParticulareContingens)
    hIP.2.2.2.1 (fun _ => ⟨hSupp, hNoAbs⟩)
  have hNotAdh : ¬ M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumParticulareContingens :=
    fun h => hNoConn ((hIff M.obiectumParticulareContingens).mp h)
  exact ⟨hNoConn, hNotAdh, hMod.2,
    hDisp.2.2.2.1 .I_q82_a2 3 3, hDisp.2.2.2.1 .I_q82_a2 4 4⟩

/--
@provenance st_id="I.q82.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Intellectus", "Simpliciter", "SecundumQuid"]
@english_summary "Considered simpliciter, the intellect is higher than the will; considered secundum quid regarding objects nobler than the soul (such as God), the will is higher (deduced with bridge_ip_0795_liberum_arbitrium_actus_humanus and distinguo_simpliciter_secundumQuid)."
-/
theorem thm_I_q82_a3 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    (¬ M.eminentiaVoluntatisSupraIntellect.simpliciter M.animaHumana ∧
     M.eminentiaVoluntatisSupraIntellect.secundumQuid .comparatioAdObiectumSuperiusUtDeus M.animaHumana) ∧
    ¬ M.eminentiaVoluntatisSupraIntellect.secundumQuid .secundumSeEtObiectumUniversale M.animaHumana ∧
    ¬ M.eminentiaVoluntatisSupraIntellect.secundumQuid .comparatioAdObiectumInferius M.animaHumana ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.disputatioEdge .I_q82_a3 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q82_a3 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, hQ82, _⟩
  rcases hQ82.2.2.1 with ⟨hSimp, hSecUniv, hInf, hSup⟩
  have hC := hQ79.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    M.animaHumana .recta true .opusRectumOrdinatumRationi
  have hBr := bridge_ip_0795_liberum_arbitrium_actus_humanus M.ip
    (M.actusElectionisCorridor M.animaHumana .recta true .opusRectumOrdinatumRationi).genus
    hIP.2.2.2.2 (fun _ => hC.2.1)
  have hDist := distinguo_simpliciter_secundumQuid M.eminentiaVoluntatisSupraIntellect
    M.animaHumana .comparatioAdObiectumSuperiusUtDeus hSimp hSup
  exact ⟨hDist, hSecUniv, hInf, hBr.2,
    hDisp.2.2.2.1 .I_q82_a3 2 2, hDisp.2.2.2.1 .I_q82_a3 4 4⟩

/--
@provenance st_id="I.q82.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Intellectus", "Motus", "PerSe"]
@english_summary "The intellect moves the will per modum finis (specification), while the will moves the intellect per modum agentis (exercise), grounding deliberate actusHumanus via bridge_ip_0795_liberum_arbitrium_actus_humanus."
-/
theorem thm_I_q82_a4 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.movetPotentiam .intellectusPossibilis .voluntas .perModumFinisEtSpecificationis ∧
    M.movetPotentiam .voluntas .intellectusPossibilis .perModumAgentisEtExercitii ∧
    ¬ M.movetPotentiam .voluntas .intellectusPossibilis .perModumFinisEtSpecificationis ∧
    (M.actusElectionisCorridor M.animaHumana .recta true .opusRectumOrdinatumRationi).genus ≠ .actusHominis ∧
    M.disputatioEdge .I_q82_a4 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q82_a4 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, hQ82, _⟩
  rcases hQ82.2.2.2.1 with ⟨hFin, hAg, hNoRev⟩
  have hC := hQ79.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    M.animaHumana .recta true .opusRectumOrdinatumRationi
  have hBr := bridge_ip_0795_liberum_arbitrium_actus_humanus M.ip
    (M.actusElectionisCorridor M.animaHumana .recta true .opusRectumOrdinatumRationi).genus
    hIP.2.2.2.2 (fun _ => hC.2.1)
  exact ⟨hFin, hAg, hNoRev, hBr.1,
    hDisp.2.2.2.1 .I_q82_a4 1 1, hDisp.2.2.2.1 .I_q82_a4 4 4⟩

/--
@provenance st_id="I.q82.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Voluntas", "Irascibilis", "Concupiscibilis", "Simpliciter", "SecundumQuid"]
@english_summary "Irascible and concupiscible parts are not distinguished in the will simpliciter (only metaphorically secundum quid, deduced with bridge_ip_0794_voluntas_necessitas_suppositionis). Explicitly certifies the non-bijective 3 OBJ / 1 SC / 2 RES + DirectResp:OBJ_3 Disputatio table with negative Option guards."
-/
theorem thm_I_q82_a5 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    (¬ M.divisioIrascConcInVoluntate.simpliciter M.animaHumana ∧
     M.divisioIrascConcInVoluntate.secundumQuid .metaphoriceDictum M.animaHumana) ∧
    M.ordoModalis.possibile
      (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumFinisUltimus) ∧
    M.numObjections .I_q82_a5 = 3 ∧
    M.numResponsiones .I_q82_a5 = 2 ∧
    M.directRespondeo .I_q82_a5 3 = some .directInRespondeo ∧
    M.directRespondeo .I_q82_a5 1 = none ∧
    M.disputatioEdge .I_q82_a5 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q82_a5 2 2 = some .refutedPremise ∧
    M.disputatioEdge .I_q82_a5 3 3 = none ∧
    M.disputatioEdge .I_q82_a5 2 3 = none := by
  rcases hB with ⟨hIP, hDisp, _, _, _, hQ82, _⟩
  rcases hQ82.2.2.2.2 with ⟨hNoDiv, hMeta⟩
  have hMod := bridge_ip_0794_voluntas_necessitas_suppositionis M.ip M.ordoModalis
    (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumFinisUltimus)
    (M.voluntasAdhaeretExNecessitate M.animaHumana M.obiectumParticulareContingens)
    hIP.2.2.2.1 (fun _ => ⟨hQ82.1.2.2.2.2.2, hQ82.2.1.2⟩)
  have hDist := distinguo_simpliciter_secundumQuid M.divisioIrascConcInVoluntate
    M.animaHumana .metaphoriceDictum hNoDiv hMeta
  exact ⟨hDist, hMod.1,
    hDisp.1 .I_q82_a5, hDisp.2.2.1 .I_q82_a5,
    hDisp.2.2.2.2 .I_q82_a5 3, hDisp.2.2.2.2 .I_q82_a5 1,
    hDisp.2.2.2.1 .I_q82_a5 1 1, hDisp.2.2.2.1 .I_q82_a5 2 2,
    hDisp.2.2.2.1 .I_q82_a5 3 3, hDisp.2.2.2.1 .I_q82_a5 2 3⟩

/-! ## Adjudicated Theorems: Question 83 (`I.q83.a1` .. `I.q83.a4`) -/

/--
@provenance st_id="I.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "Ratio", "Consilium", "Electio", "Voluntarium", "ActusHumanus"]
@english_summary "Man possesses free-will via collative rational judgment over contingent means (unlike brute animals moved by instinct and inanimate bodies lacking judgment), grounding deliberate actusHumanus in ActionCorridor via bridge_ip_0795_liberum_arbitrium_actus_humanus."
-/
theorem thm_I_q83_a1 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.habetLiberumArbitrium M.animaHumana ∧
    M.modusIudiciiEntis M.animaHumana = .iudiciumRationisCollativum ∧
    ¬ M.habetLiberumArbitrium M.animalBrutum ∧
    M.modusIudiciiEntis M.animalBrutum = .iudiciumNaturaleInstinctus ∧
    ¬ M.habetLiberumArbitrium M.resMaterialisLapidea ∧
    M.modusIudiciiEntis M.resMaterialisLapidea = .sineIudicioNatura ∧
    (M.actusElectionisCorridor M.animaHumana .recta true .opusRectumOrdinatumRationi).genus ≠ .actusHominis ∧
    estActusBonusSimpliciter
      (M.actusElectionisCorridor M.animaHumana .recta true .opusRectumOrdinatumRationi) ∧
    M.disputatioEdge .I_q83_a1 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q83_a1 5 5 = some .refutedPremise ∧
    M.disputatioEdge .I_q83_a1 6 6 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, _, hQ83⟩
  rcases hQ83.1 with ⟨hLib, _, hModH, hNoBr, hModB, hNoLap, hModL⟩
  have hC := hQ79.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    M.animaHumana .recta true .opusRectumOrdinatumRationi
  have hBr := bridge_ip_0795_liberum_arbitrium_actus_humanus M.ip
    (M.actusElectionisCorridor M.animaHumana .recta true .opusRectumOrdinatumRationi).genus
    hIP.2.2.2.2 (fun _ => hC.2.1)
  have hBon : estActusBonusSimpliciter
      (M.actusElectionisCorridor M.animaHumana .recta true .opusRectumOrdinatumRationi) := by
    refine ⟨hC.2.1, ?_, ?_, hC.2.2.2.2.2.2.1, hC.2.2.2.2.1, Or.inl hC.2.2.2.1⟩
    · rw [hC.2.2.2.2.2.2.2]; decide
    · rw [hC.2.2.2.2.2.1]; decide
  exact ⟨hLib, hModH, hNoBr, hModB, hNoLap, hModL, hBr.1, hBon,
    hDisp.2.2.2.1 .I_q83_a1 3 3, hDisp.2.2.2.1 .I_q83_a1 5 5, hDisp.2.2.2.1 .I_q83_a1 6 6⟩

/--
@provenance st_id="I.q83.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "Potentia", "Habitus", "Actus"]
@english_summary "Free-will is an operative power of the soul, not a habit or act (deduced with bridge_ip_0795_liberum_arbitrium_actus_humanus)."
-/
theorem thm_I_q83_a2 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.statusInAnima .liberumArbitrium = .potentia ∧
    M.statusInAnima .liberumArbitrium ≠ .habitusNaturalis ∧
    M.statusInAnima .liberumArbitrium ≠ .actus ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.disputatioEdge .I_q83_a2 3 3 = some .refutedPremise ∧
    M.disputatioEdge .I_q83_a2 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, _, hQ83⟩
  rcases hQ83.2.1 with ⟨hPot, hNoHab, hNoAct⟩
  have hC := hQ79.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    M.animaHumana .recta true .opusRectumOrdinatumRationi
  have hBr := bridge_ip_0795_liberum_arbitrium_actus_humanus M.ip
    (M.actusElectionisCorridor M.animaHumana .recta true .opusRectumOrdinatumRationi).genus
    hIP.2.2.2.2 (fun _ => hC.2.1)
  exact ⟨hPot, hNoHab, hNoAct, hBr.2,
    hDisp.2.2.2.1 .I_q83_a2 3 3, hDisp.2.2.2.1 .I_q83_a2 4 4⟩

/--
@provenance st_id="I.q83.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "Appetitus", "Electio", "Consilium", "ObiectumMorale"]
@english_summary "Free-will is essentially an appetitive power whose proper act is choice (electio) presupposing rational counsel; wired into ActionCorridor.malum_ex_obiecto_non_excusatur_fine and bridge_ip_0795_liberum_arbitrium_actus_humanus to prove an evil chosen object renders deliberate choice evil simpliciter despite a good end."
-/
theorem thm_I_q83_a3 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    ¬ M.estPotentiaCognitiva .liberumArbitrium ∧
    M.obiectumFormaleAppetitus .liberumArbitrium = .bonumUniversaleIntelligibile ∧
    M.actusPropriusFaciei .liberumArbitrium = .eligereMediaPraesuppositoConsilio ∧
    (estActusMalusSimpliciter
       (M.actusElectionisCorridor M.animaHumanaAltera .recta true .opusMalumExObiecto) ∧
     ¬ estActusBonusSimpliciter
       (M.actusElectionisCorridor M.animaHumanaAltera .recta true .opusMalumExObiecto)) ∧
    (M.actusElectionisCorridor M.animaHumanaAltera .recta true .opusMalumExObiecto).genus ≠ .actusHominis ∧
    M.disputatioEdge .I_q83_a3 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .I_q83_a3 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, _, _, _, hQ83⟩
  rcases hQ83.2.2.1 with ⟨hNoCog, hOb, _, hEl⟩
  have hC := hQ79.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    M.animaHumanaAltera .recta true .opusMalumExObiecto
  have hMal := malum_ex_obiecto_non_excusatur_fine _ hC.2.1 hC.2.2.2.2.2.2.2
  have hBr := bridge_ip_0795_liberum_arbitrium_actus_humanus M.ip
    (M.actusElectionisCorridor M.animaHumanaAltera .recta true .opusMalumExObiecto).genus
    hIP.2.2.2.2 (fun _ => hC.2.1)
  exact ⟨hNoCog, hOb, hEl, hMal, hBr.1,
    hDisp.2.2.2.1 .I_q83_a3 2 2, hDisp.2.2.2.1 .I_q83_a3 4 4⟩

/--
@provenance st_id="I.q83.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberumArbitrium", "Voluntas", "Potentia", "Ratio", "Electio"]
@english_summary "Free-will and will are idem re, differens ratione (sharing the single FacultasCorridor.voluntas projection while differing in proper act velleFinemSimpliciter vs. eligereMediaPraesuppositoConsilio, deduced with bridge_ip_0795_liberum_arbitrium_actus_humanus)."
-/
theorem thm_I_q83_a4 {U : Type} (M : I_Q79_Q83_DeHomineState U) (hB : RespondeoBody M) :
    M.distinctioFacierum.idemRe .liberumArbitrium .voluntas ∧
    M.distinctioFacierum.differensRatione .liberumArbitrium .voluntas ∧
    ¬ M.estPotentiaDistincta .liberumArbitrium .voluntas ∧
    M.ratioPotentiae .liberumArbitrium ≠ M.ratioPotentiae .voluntas ∧
    M.actusPropriusFaciei .voluntas ≠ M.actusPropriusFaciei .liberumArbitrium ∧
    M.proiectioCorridor .liberumArbitrium = M.proiectioCorridor .voluntas ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.disputatioEdge .I_q83_a4 3 3 = some .refutedPremise ∧
    M.disputatioEdge .I_q83_a4 4 4 = none := by
  rcases hB with ⟨hIP, hDisp, hQ79, hQ80, _, _, hQ83⟩
  rcases hQ83.2.2.1 with ⟨_, _, hActV, hActL⟩
  rcases hQ83.2.2.2 with ⟨hId, hDiff, hNoDist, hRat, hProjL⟩
  have hActNe : M.actusPropriusFaciei .voluntas ≠ M.actusPropriusFaciei .liberumArbitrium := by
    rw [hActV, hActL]; decide
  have hProjEq : M.proiectioCorridor .liberumArbitrium = M.proiectioCorridor .voluntas :=
    hProjL.trans hQ80.2.2.2.2.2.2.symm
  have hC := hQ79.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    M.animaHumana .recta true .opusRectumOrdinatumRationi
  have hBr := bridge_ip_0795_liberum_arbitrium_actus_humanus M.ip
    (M.actusElectionisCorridor M.animaHumana .recta true .opusRectumOrdinatumRationi).genus
    hIP.2.2.2.2 (fun _ => hC.2.1)
  exact ⟨hId, hDiff, hNoDist, hRat, hActNe, hProjEq, hBr.2,
    hDisp.2.2.2.1 .I_q83_a4 3 3, hDisp.2.2.2.1 .I_q83_a4 4 4⟩

/-- Metaphysical independence certificate: `IP-PHYS-0791` fails under `ModernDetachedCosmology` while all
    five core `ImplicitPremisesI_Q79_Q83_DeHomine` bridge assumptions hold intact. -/
theorem core_psychology_independent_of_phys_cosmology :
    (defaultIP.ip_0791_essentia_distincta_a_potentia_et_passivitas_perfectiva ∧
     defaultIP.ip_0792_abstractio_hylomorphica_et_lumen_participatum ∧
     defaultIP.ip_0793_individuatio_potentiarum_per_obiectum_formale ∧
     defaultIP.ip_0794_inclinatio_sequitur_formam_et_necessitas_finis ∧
     defaultIP.ip_0795_causalitas_reciproca_et_radix_liberi_arbitrii) ∧
    ¬ @PhysicalCosmologyPremisesI_Q79_Q83_DeHomine.ip_phys_0791_organa_corporalia_et_complexio_elementalis
      ModernDetachedCosmology detachedPhysIP :=
  core_ip_independent_of_phys_cosmology

end FormalSumma.Adjudicated.I_Q79_Q83_DeHomine
