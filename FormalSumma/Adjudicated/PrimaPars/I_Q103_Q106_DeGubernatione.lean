import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q103_Q106_DeGubernatione

/-!
@provenance st_id="I.q103.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Essentia", "PerSe", "PerAccidens", "Virtus", "Motus", "Simpliciter", "SecundumQuid", "PotentiaActiva", "PotentiaPassiva", "UltimusFinis", "BonumCommune", "ActusPrimus", "ActusSecundus", "Substantia", "Gratia", "Possibile"]
@english_summary "Adjudicated formalization of Summa Theologiae Prima Pars, Questions 103-106 (I_Q103_Q106_DeGubernatione, 24 articles): divine government in general (q. 103, aa. 1-8), conservation in being and annihilation (q. 104, aa. 1-4), immediate divine motion and concurrence without occasionalism plus miracles (q. 105, aa. 1-8), and angelic enlightenment and hierarchy (q. 106, aa. 1-4). Integrates FormalSumma.Kernel and ImplicitPremisesI_Q103_Q106_DeGubernatione (IP-1031..IP-1035), explicitly encoding the 2 non-bijective Disputatio articles (I.q103.a4, I.q105.a8) and the PhysicalCosmology invariance hook (I.q104.a1)."
-/

namespace FormalSumma.Adjudicated.I_Q103_Q106_DeGubernatione

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q103_Q106_DeGubernatione

/-! ## Auxiliary Structural, Domain & Disputatio Types -/

/-- Canonical identifiers for all 24 articles in cluster `I_Q103_Q106_DeGubernatione`. -/
inductive ArticulusCluster where
  | I_q103_a1
  | I_q103_a2
  | I_q103_a3
  | I_q103_a4
  | I_q103_a5
  | I_q103_a6
  | I_q103_a7
  | I_q103_a8
  | I_q104_a1
  | I_q104_a2
  | I_q104_a3
  | I_q104_a4
  | I_q105_a1
  | I_q105_a2
  | I_q105_a3
  | I_q105_a4
  | I_q105_a5
  | I_q105_a6
  | I_q105_a7
  | I_q105_a8
  | I_q106_a1
  | I_q106_a2
  | I_q106_a3
  | I_q106_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q103_a1 => ⟨"I.q103.a1"⟩
  | .I_q103_a2 => ⟨"I.q103.a2"⟩
  | .I_q103_a3 => ⟨"I.q103.a3"⟩
  | .I_q103_a4 => ⟨"I.q103.a4"⟩
  | .I_q103_a5 => ⟨"I.q103.a5"⟩
  | .I_q103_a6 => ⟨"I.q103.a6"⟩
  | .I_q103_a7 => ⟨"I.q103.a7"⟩
  | .I_q103_a8 => ⟨"I.q103.a8"⟩
  | .I_q104_a1 => ⟨"I.q104.a1"⟩
  | .I_q104_a2 => ⟨"I.q104.a2"⟩
  | .I_q104_a3 => ⟨"I.q104.a3"⟩
  | .I_q104_a4 => ⟨"I.q104.a4"⟩
  | .I_q105_a1 => ⟨"I.q105.a1"⟩
  | .I_q105_a2 => ⟨"I.q105.a2"⟩
  | .I_q105_a3 => ⟨"I.q105.a3"⟩
  | .I_q105_a4 => ⟨"I.q105.a4"⟩
  | .I_q105_a5 => ⟨"I.q105.a5"⟩
  | .I_q105_a6 => ⟨"I.q105.a6"⟩
  | .I_q105_a7 => ⟨"I.q105.a7"⟩
  | .I_q105_a8 => ⟨"I.q105.a8"⟩
  | .I_q106_a1 => ⟨"I.q106.a1"⟩
  | .I_q106_a2 => ⟨"I.q106.a2"⟩
  | .I_q106_a3 => ⟨"I.q106.a3"⟩
  | .I_q106_a4 => ⟨"I.q106.a4"⟩

/-- Dialectical node inside a Scholastic article (objection or *sed contra*). -/
inductive NodusDisputationis where
  | obj (idx : Nat)
  | sc  (idx : Nat)
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the packet *Disputatio* map. -/
inductive GenusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Directed edge from a numbered *ad* reply (`RES_k`) to a dialectical node. -/
structure ArcusResponsionis where
  resIdx  : Nat
  target  : NodusDisputationis
  relatio : GenusResponsionis
  deriving DecidableEq, Repr

/-- Pure structural summary of an article's many-to-many *Disputatio* map. -/
structure DisputatioSignature where
  articulus  : ArticulusCluster
  numObj     : Nat
  numSc      : Nat
  numRes     : Nat
  bijective  : Bool
  edges      : List ArcusResponsionis
  directResp : List NodusDisputationis
  deriving DecidableEq, Repr

/-! ### Explicit Finite Indices for Non-Bijective Disputatio Articles (`I.q103.a4`, `I.q105.a8`) -/

/-- Three-objection index for non-bijective article `I.q103.a4`. -/
inductive Obj_I_q103_a4 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Two-reply index for non-bijective article `I.q103.a4` (`OBJ_3` answered via `DirectResp`). -/
inductive Res_I_q103_a4 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Canonical non-surjective *Disputatio* map for `I.q103.a4` (`DirectResp: OBJ_3`). -/
def disputatioTarget_I_q103_a4 : Res_I_q103_a4 → Obj_I_q103_a4
  | .res1 => .obj1
  | .res2 => .obj2

/-- Two-objection index for non-bijective article `I.q105.a8`. -/
inductive Obj_I_q105_a8 where
  | obj1 | obj2
  deriving DecidableEq, Repr

/-- Empty reply index for non-bijective article `I.q105.a8` (`0 RES`; both objections via `DirectResp`). -/
inductive Res_I_q105_a8 where
  deriving DecidableEq, Repr

/-- Canonical vacuous reply-to-objection map for `I.q105.a8` (`DirectResp: OBJ_1, OBJ_2`). -/
def disputatioTarget_I_q105_a8 : Res_I_q105_a8 → Obj_I_q105_a8 :=
  fun r => nomatch r

/-- Exact packet-grounded *Disputatio* signature for all 24 articles in `I_Q103_Q106_DeGubernatione`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q103_a1 => ⟨.I_q103_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q103_a2 => ⟨.I_q103_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q103_a3 => ⟨.I_q103_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q103_a4 => ⟨.I_q103_a4, 3, 1, 2, false,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩], [.obj 3]⟩
  | .I_q103_a5 => ⟨.I_q103_a5, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .distinguishedSecundumQuid⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q103_a6 => ⟨.I_q103_a6, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q103_a7 => ⟨.I_q103_a7, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q103_a8 => ⟨.I_q103_a8, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q104_a1 => ⟨.I_q104_a1, 4, 1, 4, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩,
       ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_q104_a2 => ⟨.I_q104_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q104_a3 => ⟨.I_q104_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q104_a4 => ⟨.I_q104_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_q105_a1 => ⟨.I_q105_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .distinguishedSecundumQuid⟩], []⟩
  | .I_q105_a2 => ⟨.I_q105_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q105_a3 => ⟨.I_q105_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q105_a4 => ⟨.I_q105_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q105_a5 => ⟨.I_q105_a5, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q105_a6 => ⟨.I_q105_a6, 3, 1, 3, true,
      [⟨1, .obj 1, .distinguishedSecundumQuid⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q105_a7 => ⟨.I_q105_a7, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q105_a8 => ⟨.I_q105_a8, 2, 1, 0, false,
      [], [.obj 1, .obj 2]⟩
  | .I_q106_a1 => ⟨.I_q106_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q106_a2 => ⟨.I_q106_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q106_a3 => ⟨.I_q106_a3, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q106_a4 => ⟨.I_q106_a4, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩

/-! ### Domain Qualification Respects & Taxonomies -/

/-- Causal-order qualification respects (`secundumQuid`) separating universal divine order from
particular secondary causal order (`I.q103.a7`, `I.q103.a8`, `I.q105.a6`). -/
inductive OrdoCausalis where
  | ordoUniversalisPrimaeCausae
  | ordoParticularisSecundaeCausae
  deriving DecidableEq, Repr

/-- Threefold mode of considering the effects of divine government (`I.q103.a4`). -/
inductive ModumEffectusGubernationis where
  | exParteFinis
  | exParteMediorumInGenerali
  | inParticulari
  deriving DecidableEq, Repr

/-- Threefold rank of miracles surpassing the power of nature (`I.q105.a8`). -/
inductive GradusMiraculi where
  | summusSubstantiaFacti
  | secundusSubiectumInQuo
  | infimusModusEtOrdo
  deriving DecidableEq, Repr

/-! ## Structural Non-Bijectivity Lemmas (`I.q103.a4`, `I.q105.a8`) -/

/-- The canonical reply-to-objection maps of `I.q103.a4` and `I.q105.a8` are both non-surjective
(leaving `OBJ_3` in `I.q103.a4` and `OBJ_1, OBJ_2` in `I.q105.a8` to `DirectResp`), matching `bijective = false`. -/
theorem disputatio_non_bijective_witnesses :
    ¬ Function.Surjective disputatioTarget_I_q103_a4 ∧
    ¬ Function.Surjective disputatioTarget_I_q105_a8 ∧
    (disputatioOf .I_q103_a4).bijective = false ∧
    (disputatioOf .I_q105_a8).bijective = false ∧
    .obj 3 ∈ (disputatioOf .I_q103_a4).directResp ∧
    .obj 1 ∈ (disputatioOf .I_q105_a8).directResp ∧
    .obj 2 ∈ (disputatioOf .I_q105_a8).directResp := by
  refine ⟨?_, ?_, rfl, rfl, by simp [disputatioOf], by simp [disputatioOf], by simp [disputatioOf]⟩
  · intro hSurj
    obtain ⟨r, hr⟩ := hSurj .obj3
    cases r <;> cases hr
  · intro hSurj
    obtain ⟨r, _⟩ := hSurj .obj1
    nomatch r

/-! ## Open Canonical State Record (`I_Q103_Q106_DeGubernationeState`) -/

/--
@provenance st_id="I.q103.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Essentia", "PerSe", "PerAccidens", "Virtus", "Motus", "Simpliciter", "SecundumQuid", "PotentiaActiva", "PotentiaPassiva", "UltimusFinis", "BonumCommune", "Substantia", "Possibile"]
@english_summary "Open canonical state record for ST I, qq. 103-106 (24 articles). All substantive doctrinal propositions are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ directly and flip individual fields for counterfeit-satisfiable mutants."
-/
structure I_Q103_Q106_DeGubernationeState where
  -- Explicit isolated Scholastic/Aristotelian/Patristic bridge premises (`IP-1031`..`IP-1035`)
  ip : ImplicitPremisesI_Q103_Q106_DeGubernatione

  -- Kernel backbones
  U                  : Type
  onto               : OntologiaPrima U
  modalis            : OrdoModalis
  Actus              : Type
  lexDivina          : Lex Actus
  Obiectum           : Type
  Species            : Type
  illuminatioMedium  : CognitioMedium Obiectum Species
  deus               : U
  creaturaRationalis : U
  creaturaMaterialis : U
  angelusSuperior    : U
  angelusInferior    : U
  effectusContingens : U

  -- Many-to-many *Disputatio* interface (explicitly retaining non-bijective `I.q103.a4`, `I.q105.a8`)
  hasDisputatioEdge             : ArticulusCluster → ArcusResponsionis → Prop
  hasDirectRespNode             : ArticulusCluster → NodusDisputationis → Prop
  disputatioCounts              : ArticulusCluster → Nat × Nat × Nat
  graph_I_q103_a4               : DisputatioSignature
  target_q103_a4                : Res_I_q103_a4 → Obj_I_q103_a4
  directResp_q103_a4_satisfies  : Obj_I_q103_a4 → Prop
  graph_I_q105_a8               : DisputatioSignature
  target_q105_a8                : Res_I_q105_a8 → Obj_I_q105_a8
  directResp_q105_a8_satisfies  : Obj_I_q105_a8 → Prop

  -- Question 103: Government of things in general (`I.q103.a1`–`a8`)
  mundusRegiturFortuito                                 : Prop
  mundusGubernaturAbAliquo                              : Prop
  inNaturaSemperAutInPluriumBonum                       : Prop
  ordoCertusSignumGubernationis                         : Prop
  bonitasDivinaProduxitEtPerducitAdFinem                : Prop
  resNaturalesDirectaeUtSagitta                         : Prop
  stabileEtMotusIndigentGubernatione                    : Prop
  necessitasNaturalisImpressioDeiNonViolenta            : Prop
  finisRespondetPrincipio                               : Prop
  principiumRerumExtrinsecumDeus                        : Prop
  finisGubernationisExtraMundum                         : Prop
  bonumUniversalePerEssentiamDeus                       : Prop
  bonumCreatumPerParticipationem                        : Prop
  finisUtHabitusEtRepraesentatus                        : Prop
  ordoUniversiFinisProximusNonUltimus                   : Prop
  mundusGubernaturAbUno                                 : Prop
  gubernatioOptimaAbUno                                 : Prop
  unitasPertinetAdRationemBoni                          : Prop
  intentioGubernantisPaxEtUnitas                        : Prop
  perSeUnumMeliorCausaUnitatisQuamMulti                 : Prop
  difformitasMotuumExDiversitateMobilium                : Prop
  contrariaConveniuntInFiniUltimo                       : Prop
  essentialiterBonoNullaAdditio                         : Prop
  effectusGubernationisSecundumModum                    : ModumEffectusGubernationis → Prop
  effectusUnusExParteFinisAssimilatio                   : Prop
  conservatioRerumInBono                                : Prop
  motioRerumAdBonum                                     : Prop
  effectusInParticulariInnumerabiles                    : Prop
  ordoUniversiIncluditConservationemEtMotionem          : Prop
  omniaSubdunturDivinaeGubernationi                     : Prop
  deusCausaUniversalisTotiusEntis                       : Prop
  nihilNonOrdinatumInDivinamBonitatem                   : Prop
  inferioraCorruptibiliaEtHumanaSubduntur               : Prop
  casualiaSubOrdineSuperiori                            : Prop
  irrationaliaAgunturNonAguntPerSe                      : Prop
  creaturaRationalisRegiturEtGubernatSeipsam            : Prop
  deusImmediateGubernatQuantumAdRationem                : Prop
  deusMediateGubernatQuantumAdExecutionem               : Prop
  creaturaeCausaeBonitatisInAliis                       : Prop
  providentiaNonDivisaUtPlato                           : Prop
  mediatioExDignitateNonExDefectu                       : Prop
  praeterOrdinemQual                                    : QualifiedPred U OrdoCausalis
  causaImpediensReduciturAdPrimamCausam                 : Prop
  nihilTotaliterMalum                                   : Prop
  casualeEtContingensRespectuCausaeProximae             : Prop
  resistentiaOrdiniQual                                 : QualifiedPred U OrdoCausalis
  omneAgensTenditInBonum                                : Prop
  omnisInclinatioImpressioPrimiMoventis                 : Prop
  peccatorContranititurParticulariBono                  : Prop
  resContrariaeImpugnantOrdinemParticularem             : Prop

  -- Question 104: Special effects — conservation and annihilation (`I.q104.a1`–`a4`)
  creaturaeIndigentConservationePerSe                   : Prop
  conservatioIndirectaOmnibusNecessaria                 : Prop
  causaFiendiVsCausaEssendi                             : Prop
  creaturaAdDeumUtAerAdSolem                            : Prop
  potentiaAdNonEsseMagisInDeoSubtrahente                : Prop
  incommunicabileCreaturaeSubsistereSineDeo             : Prop
  conservatioContinuatioActionisSineMotu                : Prop
  deusConservatQuasdamMediantibusCausis                 : Prop
  deusPrincipalisConservatorOmnium                      : Prop
  creaturaNonPotestConservareSeipsam                    : Prop
  creaturaConservatFormamSineNovaMutatione              : Prop
  deusProduxitResExLiberaVoluntate                      : Prop
  deusAgitExNecessitateNaturae                          : Prop
  deusPotestAnnihilare                                  : Prop
  annihilatioPerCessationemInfluxusNonActionem          : Prop
  annihilatioSineDetrimentoDivinaeBonitatis             : Prop
  aliquidAnnihilatur                                    : Prop
  creaturaeImmaterialesSinePotentiaAdNonEsse            : Prop
  creaturaeMaterialesManentSecundumMateriam             : Prop
  annihilatioNonManifestatGratiam                       : Prop
  conservatioPerpetuaCreaturarum                        : Prop
  duratioInfinitaExInfinitaVirtuteDei                   : Prop
  formaeEtAccidentiaManentInPotentiaMateriae            : Prop

  -- Question 105: Change of creatures by God & miracles (`I.q105.a1`–`a8`)
  deusImmediateMovetMateriamAdFormam                    : Prop
  potentiaPassivaSubVirtuteActiva                       : Prop
  assimilatioPerVirtualemContinentiam                   : Prop
  angeliImprimuntFormasPerSeSineSeminibus               : Prop
  deusCognoscitRationesPropriasOmniumFormarum           : Prop
  deusOrdinansCausasSecundasPotestSineIpsas             : Prop
  deusImmediateMovetQuodcumqueCorpus                    : Prop
  motusCorporisConsequiturAutTenditAdFormam             : Prop
  tactusVirtualisSineTactuCorporali                     : Prop
  deusMovetUtDesideratumEtNotumASeipso                  : Prop
  potentiaInfinitaNonInMagnitudineMovetInTempore        : Prop
  deusImmediateMovetIntellectumCreatum                  : Prop
  deusDatVirtutemIntelligendi                           : Prop
  deusImprimitSpeciesIntelligibiles                     : Prop
  operatioIntellectualisADeoUtPrimaCausa                : Prop
  movetIntellectumSineVisioneEssentiaePerSimilitudines  : Prop
  deusMovetVoluntatemUtObiectumEtInterius               : Prop
  solusDeusBonumUniversale                              : Prop
  solusDeusCausatVirtutemVolendi                        : Prop
  motioDivinaNonCogitVoluntatem                         : Prop
  moveriExSeNonRepugnatMoveriADeo                       : Prop
  ratioMeritiEtDemeritiSalva                            : Prop
  deusOperaturInOmniOperante                            : Prop
  occasionalismusImpossibilis                           : Prop
  creaturaeHabentPropriamOperationem                    : Prop
  deusOperaturTripliciterFinisAgensForma                : Prop
  unaActioAPrimoEtSecundoAgente                         : Prop
  deusPotestContraOrdinemPrimaeCausae                   : Prop
  deusPotestPraeterOrdinemCausarumSecundarum            : Prop
  miraculumEstContraNaturam                             : Prop
  deusMutaturFaciendoMiracula                           : Prop
  miraculumCausaSimpliciterOccultaOmnibus               : Prop
  creatioEtIustificatioProprieMiracula                  : Prop
  miraculumExceditFacultatemEtConsuetudinemNaturae      : Prop
  scientiaApostolorumManifestaInEffectibus              : Prop
  miraculumDiciturComparatumAdNaturamNonAdDeum          : Prop
  gradusMiraculorumDistincti                            : GradusMiraculi → Prop

  -- Question 106: How one creature moves another — angelic enlightenment (`I.q106.a1`–`a4`)
  unusAngelusIlluminatAlium                             : Prop
  illuminatioFortificandoVirtutemIntellectivam          : Prop
  illuminatioProponendoVeritatemParticulatam            : Prop
  omnesAngeliVidentEssentiamDei                         : Prop
  superiorAngelusCognoscitPluraInDeo                    : Prop
  angelusTraditLumenNaturaeGratiaeVelGloria             : Prop
  angelusMovetVoluntatemExPartePotentiae                : Prop
  angelusSufficienterMovetUtObiectum                    : Prop
  angelusInclinatVoluntatemPerModumSuadentis            : Prop
  purgatioAngelicaADefectuNescientiae                   : Prop
  inferiorAngelusIlluminatSuperiorem                    : Prop
  semperInferioresASuperioribusIlluminantur             : Prop
  ordoSpiritualiumNunquamPraetermittitur                : Prop
  ecclesiasticaHierarchiaImperfecteImitaturCaelestem    : Prop
  voluntasAngeliRegulataLegeDivina                      : Prop
  bonumEstDiffusivumSui                                 : Prop
  superiorImpartitOmniaQuaePercipitQuantumPossibile     : Prop
  inferiusRecipitNonItaExcellenter                      : Prop
  inferioresPenitusIgnoraveruntIncarnationem            : Prop
  semperNovaUsqueAdIudiciumRevelantur                   : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five isolated Scholastic/Aristotelian/Patristic bridge premises (`IP-1031`..`IP-1035`) are active. -/
def ImplicitPremisesActive (M : I_Q103_Q106_DeGubernationeState) : Prop :=
  M.ip.ip_1031_teleologia_unitas_et_regimen_universale ∧
  M.ip.ip_1032_providentia_executio_et_ordo_causarum ∧
  M.ip.ip_1033_causa_essendi_et_conservatio_libera ∧
  M.ip.ip_1034_concursus_immediatus_sine_occasionalismo ∧
  M.ip.ip_1035_illuminatio_diffusiva_et_hierarchia_ordinis

/-- Many-to-many *Disputatio* soundness across all 24 articles, explicitly encoding non-bijective
`I.q103.a4` and `I.q105.a8`. -/
def DisputatioWellFormed (M : I_Q103_Q106_DeGubernationeState) : Prop :=
  (∀ a : ArticulusCluster,
    M.disputatioCounts a = ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)) ∧
  (∀ a : ArticulusCluster, ∀ e : ArcusResponsionis,
    M.hasDisputatioEdge a e ↔ e ∈ (disputatioOf a).edges) ∧
  (∀ a : ArticulusCluster, ∀ n : NodusDisputationis,
    M.hasDirectRespNode a n ↔ n ∈ (disputatioOf a).directResp) ∧
  -- Non-bijective `I.q103.a4`: 3 OBJ, 1 SC, 2 RES, DirectResp: OBJ_3
  M.graph_I_q103_a4 = disputatioOf .I_q103_a4 ∧
  M.target_q103_a4 = disputatioTarget_I_q103_a4 ∧
  M.directResp_q103_a4_satisfies .obj3 ∧
  -- Non-bijective `I.q105.a8`: 2 OBJ, 1 SC, 0 RES, DirectResp: OBJ_1, OBJ_2
  M.graph_I_q105_a8 = disputatioOf .I_q105_a8 ∧
  M.target_q105_a8 = disputatioTarget_I_q105_a8 ∧
  M.directResp_q105_a8_satisfies .obj1 ∧
  M.directResp_q105_a8_satisfies .obj2

/-- Core kernel metaphysical & legal grounding across `I_Q103_Q106_DeGubernatione`. -/
def CoreKernelGrounding (M : I_Q103_Q106_DeGubernationeState) : Prop :=
  M.onto.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.onto.gradus M.creaturaRationalis = GradusEntis.substantiaCompositaRationalis ∧
  M.onto.gradus M.creaturaMaterialis = GradusEntis.substantiaCorporeaBruta ∧
  M.onto.gradus M.angelusSuperior = GradusEntis.substantiaSeparataAngelus ∧
  M.onto.gradus M.angelusInferior = GradusEntis.substantiaSeparataAngelus ∧
  estLexVera M.lexDivina

/-- Core doctrine for `I.q103.a1`–`a4`: existence, extrinsic end, unity, and effects of government. -/
def CoreQ103_Part1 (M : I_Q103_Q106_DeGubernationeState) : Prop :=
  (¬ M.mundusRegiturFortuito ∧
   M.mundusGubernaturAbAliquo ∧
   M.inNaturaSemperAutInPluriumBonum ∧
   M.ordoCertusSignumGubernationis ∧
   M.bonitasDivinaProduxitEtPerducitAdFinem ∧
   M.resNaturalesDirectaeUtSagitta ∧
   M.stabileEtMotusIndigentGubernatione ∧
   M.necessitasNaturalisImpressioDeiNonViolenta) ∧
  (M.finisRespondetPrincipio ∧
   M.principiumRerumExtrinsecumDeus ∧
   M.finisGubernationisExtraMundum ∧
   M.bonumUniversalePerEssentiamDeus ∧
   M.bonumCreatumPerParticipationem ∧
   M.finisUtHabitusEtRepraesentatus ∧
   M.ordoUniversiFinisProximusNonUltimus) ∧
  (M.mundusGubernaturAbUno ∧
   M.gubernatioOptimaAbUno ∧
   M.unitasPertinetAdRationemBoni ∧
   M.intentioGubernantisPaxEtUnitas ∧
   M.perSeUnumMeliorCausaUnitatisQuamMulti ∧
   M.difformitasMotuumExDiversitateMobilium ∧
   M.contrariaConveniuntInFiniUltimo ∧
   M.essentialiterBonoNullaAdditio) ∧
  (M.effectusGubernationisSecundumModum .exParteFinis ∧
   M.effectusGubernationisSecundumModum .exParteMediorumInGenerali ∧
   M.effectusGubernationisSecundumModum .inParticulari ∧
   M.effectusUnusExParteFinisAssimilatio ∧
   M.conservatioRerumInBono ∧
   M.motioRerumAdBonum ∧
   M.effectusInParticulariInnumerabiles ∧
   M.ordoUniversiIncluditConservationemEtMotionem)

/-- Core doctrine for `I.q103.a5`–`a8`: universality, providence/execution, contingency, and irresistibility. -/
def CoreQ103_Part2 (M : I_Q103_Q106_DeGubernationeState) : Prop :=
  (M.omniaSubdunturDivinaeGubernationi ∧
   M.deusCausaUniversalisTotiusEntis ∧
   M.nihilNonOrdinatumInDivinamBonitatem ∧
   M.inferioraCorruptibiliaEtHumanaSubduntur ∧
   M.casualiaSubOrdineSuperiori ∧
   M.irrationaliaAgunturNonAguntPerSe ∧
   M.creaturaRationalisRegiturEtGubernatSeipsam) ∧
  (M.deusImmediateGubernatQuantumAdRationem ∧
   M.deusMediateGubernatQuantumAdExecutionem ∧
   M.creaturaeCausaeBonitatisInAliis ∧
   M.providentiaNonDivisaUtPlato ∧
   M.mediatioExDignitateNonExDefectu) ∧
  (¬ M.praeterOrdinemQual.simpliciter M.effectusContingens ∧
   M.praeterOrdinemQual.secundumQuid .ordoParticularisSecundaeCausae M.effectusContingens ∧
   M.causaImpediensReduciturAdPrimamCausam ∧
   M.nihilTotaliterMalum ∧
   M.casualeEtContingensRespectuCausaeProximae) ∧
  (¬ M.resistentiaOrdiniQual.simpliciter M.creaturaRationalis ∧
   M.resistentiaOrdiniQual.secundumQuid .ordoParticularisSecundaeCausae M.creaturaRationalis ∧
   M.omneAgensTenditInBonum ∧
   M.omnisInclinatioImpressioPrimiMoventis ∧
   M.peccatorContranititurParticulariBono ∧
   M.resContrariaeImpugnantOrdinemParticularem)

/-- Core doctrine for Question 104: conservation in being and annihilation (`I.q104.a1`–`a4`). -/
def CoreQ104_Conservatio (M : I_Q103_Q106_DeGubernationeState) : Prop :=
  (M.creaturaeIndigentConservationePerSe ∧
   ¬ M.conservatioIndirectaOmnibusNecessaria ∧
   M.causaFiendiVsCausaEssendi ∧
   M.creaturaAdDeumUtAerAdSolem ∧
   M.potentiaAdNonEsseMagisInDeoSubtrahente ∧
   M.incommunicabileCreaturaeSubsistereSineDeo ∧
   M.conservatioContinuatioActionisSineMotu) ∧
  (M.deusConservatQuasdamMediantibusCausis ∧
   M.deusPrincipalisConservatorOmnium ∧
   M.creaturaNonPotestConservareSeipsam ∧
   M.creaturaConservatFormamSineNovaMutatione) ∧
  (M.deusProduxitResExLiberaVoluntate ∧
   ¬ M.deusAgitExNecessitateNaturae ∧
   M.deusPotestAnnihilare ∧
   M.modalis.possibile M.deusPotestAnnihilare ∧
   ¬ M.modalis.necessariumAbsolute M.conservatioPerpetuaCreaturarum ∧
   M.annihilatioPerCessationemInfluxusNonActionem ∧
   M.annihilatioSineDetrimentoDivinaeBonitatis) ∧
  (¬ M.aliquidAnnihilatur ∧
   M.creaturaeImmaterialesSinePotentiaAdNonEsse ∧
   M.creaturaeMaterialesManentSecundumMateriam ∧
   M.annihilatioNonManifestatGratiam ∧
   M.conservatioPerpetuaCreaturarum ∧
   M.modalis.conveniens M.conservatioPerpetuaCreaturarum ∧
   M.modalis.necessariumExSuppositione M.conservatioPerpetuaCreaturarum ∧
   M.duratioInfinitaExInfinitaVirtuteDei ∧
   M.formaeEtAccidentiaManentInPotentiaMateriae)

/-- Core doctrine for `I.q105.a1`–`a4`: immediate divine motion of matter, body, intellect, and will. -/
def CoreQ105_Part1 (M : I_Q103_Q106_DeGubernationeState) : Prop :=
  (M.deusImmediateMovetMateriamAdFormam ∧
   M.potentiaPassivaSubVirtuteActiva ∧
   M.assimilatioPerVirtualemContinentiam ∧
   ¬ M.angeliImprimuntFormasPerSeSineSeminibus ∧
   M.deusCognoscitRationesPropriasOmniumFormarum ∧
   M.deusOrdinansCausasSecundasPotestSineIpsas) ∧
  (M.deusImmediateMovetQuodcumqueCorpus ∧
   M.motusCorporisConsequiturAutTenditAdFormam ∧
   M.tactusVirtualisSineTactuCorporali ∧
   M.deusMovetUtDesideratumEtNotumASeipso ∧
   M.potentiaInfinitaNonInMagnitudineMovetInTempore) ∧
  (M.deusImmediateMovetIntellectumCreatum ∧
   M.deusDatVirtutemIntelligendi ∧
   M.deusImprimitSpeciesIntelligibiles ∧
   M.operatioIntellectualisADeoUtPrimaCausa ∧
   M.movetIntellectumSineVisioneEssentiaePerSimilitudines) ∧
  (M.deusMovetVoluntatemUtObiectumEtInterius ∧
   M.solusDeusBonumUniversale ∧
   M.solusDeusCausatVirtutemVolendi ∧
   M.motioDivinaNonCogitVoluntatem ∧
   M.moveriExSeNonRepugnatMoveriADeo ∧
   M.ratioMeritiEtDemeritiSalva)

/-- Core doctrine for `I.q105.a5`–`a8`: divine concurrence without occasionalism and miracles. -/
def CoreQ105_Part2 (M : I_Q103_Q106_DeGubernationeState) : Prop :=
  (M.deusOperaturInOmniOperante ∧
   M.occasionalismusImpossibilis ∧
   M.creaturaeHabentPropriamOperationem ∧
   M.deusOperaturTripliciterFinisAgensForma ∧
   M.unaActioAPrimoEtSecundoAgente) ∧
  (¬ M.deusPotestContraOrdinemPrimaeCausae ∧
   M.deusPotestPraeterOrdinemCausarumSecundarum ∧
   ¬ M.miraculumEstContraNaturam ∧
   ¬ M.deusMutaturFaciendoMiracula) ∧
  (M.miraculumCausaSimpliciterOccultaOmnibus ∧
   ¬ M.creatioEtIustificatioProprieMiracula ∧
   M.miraculumExceditFacultatemEtConsuetudinemNaturae ∧
   M.scientiaApostolorumManifestaInEffectibus) ∧
  (M.miraculumDiciturComparatumAdNaturamNonAdDeum ∧
   M.gradusMiraculorumDistincti .summusSubstantiaFacti ∧
   M.gradusMiraculorumDistincti .secundusSubiectumInQuo ∧
   M.gradusMiraculorumDistincti .infimusModusEtOrdo)

/-- Core doctrine for Question 106: angelic enlightenment, will, and hierarchy (`I.q106.a1`–`a4`). -/
def CoreQ106_Illuminatio (M : I_Q103_Q106_DeGubernationeState) : Prop :=
  (M.unusAngelusIlluminatAlium ∧
   M.illuminatioFortificandoVirtutemIntellectivam ∧
   M.illuminatioProponendoVeritatemParticulatam ∧
   M.omnesAngeliVidentEssentiamDei ∧
   M.superiorAngelusCognoscitPluraInDeo ∧
   ¬ M.angelusTraditLumenNaturaeGratiaeVelGloria) ∧
  (¬ M.angelusMovetVoluntatemExPartePotentiae ∧
   ¬ M.angelusSufficienterMovetUtObiectum ∧
   M.angelusInclinatVoluntatemPerModumSuadentis ∧
   M.purgatioAngelicaADefectuNescientiae) ∧
  (¬ M.inferiorAngelusIlluminatSuperiorem ∧
   M.semperInferioresASuperioribusIlluminantur ∧
   M.ordoSpiritualiumNunquamPraetermittitur ∧
   M.ecclesiasticaHierarchiaImperfecteImitaturCaelestem ∧
   M.voluntasAngeliRegulataLegeDivina) ∧
  (M.bonumEstDiffusivumSui ∧
   M.superiorImpartitOmniaQuaePercipitQuantumPossibile ∧
   M.inferiusRecipitNonItaExcellenter ∧
   ¬ M.inferioresPenitusIgnoraveruntIncarnationem ∧
   M.semperNovaUsqueAdIudiciumRevelantur)

/-- Restrictive block-level *Respondeo* hypothesis conjoining explicit `IP-1031`..`IP-1035`,
many-to-many *Disputatio* soundness (including non-bijective `I.q103.a4` and `I.q105.a8`),
kernel grounding, and all core doctrinal propositions of `ST I, qq. 103-106`. -/
def RespondeoBody (M : I_Q103_Q106_DeGubernationeState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreKernelGrounding M ∧
  CoreQ103_Part1 M ∧
  CoreQ103_Part2 M ∧
  CoreQ104_Conservatio M ∧
  CoreQ105_Part1 M ∧
  CoreQ105_Part2 M ∧
  CoreQ106_Illuminatio M

/-! ## Adjudicated Article Theorems (`I.q103.a1` .. `I.q106.a4`, 24 Articles) -/

/--
@provenance st_id="I.q103.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PerSe", "PerAccidens", "Esse", "Natura", "Motus", "UltimusFinis"]
@english_summary "Refuting ancient philosophers who attributed all events to chance (per accidens), the world is governed by God: things in nature happen semper aut ut in pluribus for the best, manifesting an ordering reason (IP-1031), and divine goodness both produces things in esse and leads them to their ultimate end—directing non-rational natures like an archer's arrow without violence."
-/
theorem thm_I_q103_a1 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.mundusRegiturFortuito ∧
    M.mundusGubernaturAbAliquo ∧
    M.inNaturaSemperAutInPluriumBonum ∧
    M.ordoCertusSignumGubernationis ∧
    M.bonitasDivinaProduxitEtPerducitAdFinem ∧
    M.resNaturalesDirectaeUtSagitta ∧
    M.stabileEtMotusIndigentGubernatione ∧
    M.necessitasNaturalisImpressioDeiNonViolenta ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.ip.ip_1031_teleologia_unitas_et_regimen_universale ∧
    M.hasDisputatioEdge .I_q103_a1 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ ∧
    M.hasDisputatioEdge .I_q103_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, hQ103a, _⟩ := hB
  obtain ⟨⟨hNoFort, hGub, hSemper, hOrdo, hBon, hSag, hStab, hNec⟩, _⟩ := hQ103a
  have hCausal := (M.ip.bridge_ip_1031_causa_perSe_et_actusPurus hIP.1).1
  have hEdge1 := (hDisp.2.1 .I_q103_a1 ⟨1, .obj 1, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  have hEdge3 := (hDisp.2.1 .I_q103_a1 ⟨3, .obj 3, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hNoFort, hGub, hSemper, hOrdo, hBon, hSag, hStab, hNec, hCausal, hIP.1, hEdge1, hEdge3⟩

/--
@provenance st_id="I.q103.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Essentia", "UltimusFinis", "PerSe"]
@english_summary "Because the end corresponds to the beginning (IP-1031) and God is the extrinsic principle of the universe whose essence is His own esse and goodness, the ultimate end of the world's government is the extrinsic Universal Good itself—possessed and represented by creatures through analogical participation, while the intrinsic order of the universe is a proximate end ordered to God."
-/
theorem thm_I_q103_a2 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.finisRespondetPrincipio ∧
    M.principiumRerumExtrinsecumDeus ∧
    M.finisGubernationisExtraMundum ∧
    M.bonumUniversalePerEssentiamDeus ∧
    M.bonumCreatumPerParticipationem ∧
    M.finisUtHabitusEtRepraesentatus ∧
    M.ordoUniversiFinisProximusNonUltimus ∧
    M.onto.esseIdemCumEssentia M.deus ∧
    ¬ M.onto.habetPotentiamPass M.deus ∧
    AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum ∧
    M.ip.ip_1031_teleologia_unitas_et_regimen_universale ∧
    M.hasDisputatioEdge .I_q103_a2 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, hKer, hQ103a, _⟩ := hB
  obtain ⟨_, ⟨hFinPr, hExtr, hExtraM, hBonEss, hPart, hHab, hOrd⟩, _⟩ := hQ103a
  have hDeusSimp := (M.ip.bridge_ip_1031_causa_perSe_et_actusPurus hIP.1).2 M.onto M.deus hKer.1
  have hAnal := (M.ip.bridge_ip_1035_illuminatio_et_analogia hIP.2.2.2.2).2
  have hEdge1 := (hDisp.2.1 .I_q103_a2 ⟨1, .obj 1, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  exact ⟨hFinPr, hExtr, hExtraM, hBonEss, hPart, hHab, hOrd,
    hDeusSimp.1, hDeusSimp.2.1, hAnal, hIP.1, hEdge1⟩

/--
@provenance st_id="I.q103.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Ratio", "Intentio", "PerSe", "Motus"]
@english_summary "The world is governed by one: since its end is the essential good, its government must be the best, and unity belongs to the ratio boni (IP-1031). A ruler intends unity or peace, and what is one per se causes unity better than many united; diversity of movements comes from the perfection of diverse things moved, and contraries agree in the one ultimate end."
-/
theorem thm_I_q103_a3 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.mundusGubernaturAbUno ∧
    M.gubernatioOptimaAbUno ∧
    M.unitasPertinetAdRationemBoni ∧
    M.intentioGubernantisPaxEtUnitas ∧
    M.perSeUnumMeliorCausaUnitatisQuamMulti ∧
    M.difformitasMotuumExDiversitateMobilium ∧
    M.contrariaConveniuntInFiniUltimo ∧
    M.essentialiterBonoNullaAdditio ∧
    M.ip.ip_1031_teleologia_unitas_et_regimen_universale ∧
    M.hasDisputatioEdge .I_q103_a3 ⟨2, .obj 2, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, hQ103a, _⟩ := hB
  obtain ⟨_, _, ⟨hUno, hOpt, hUnit, hPax, hPerSe, hDif, hContr, hNoAdd⟩, _⟩ := hQ103a
  have hEdge2 := (hDisp.2.1 .I_q103_a3 ⟨2, .obj 2, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hUno, hOpt, hUnit, hPax, hPerSe, hDif, hContr, hNoAdd, hIP.1, hEdge2⟩

/--
@provenance st_id="I.q103.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["UltimusFinis", "Motus", "Virtus"]
@english_summary "The effect of government is considered threefold: ex parte finis it is one (assimilation to the supreme good); in general regarding the means whereby creatures imitate God it is twofold (preservation in goodness and moving things to good); and in individual creatures the effects are innumerable (IP-1031). Explicit non-bijective Disputatio (2 RES: RES_1->OBJ_1, RES_2->OBJ_2; DirectResp:OBJ_3)."
-/
theorem thm_I_q103_a4 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.effectusGubernationisSecundumModum .exParteFinis ∧
    M.effectusGubernationisSecundumModum .exParteMediorumInGenerali ∧
    M.effectusGubernationisSecundumModum .inParticulari ∧
    M.effectusUnusExParteFinisAssimilatio ∧
    M.conservatioRerumInBono ∧
    M.motioRerumAdBonum ∧
    M.effectusInParticulariInnumerabiles ∧
    M.ordoUniversiIncluditConservationemEtMotionem ∧
    M.ip.ip_1031_teleologia_unitas_et_regimen_universale ∧
    -- Explicit non-bijective Disputatio properties (`I.q103.a4`)
    M.graph_I_q103_a4.bijective = false ∧
    ¬ Function.Surjective M.target_q103_a4 ∧
    M.hasDisputatioEdge .I_q103_a4 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_q103_a4 ⟨2, .obj 2, .refutedPremise⟩ ∧
    M.hasDirectRespNode .I_q103_a4 (.obj 3) ∧
    M.directResp_q103_a4_satisfies .obj3 := by
  obtain ⟨hIP, hDisp, _, hQ103a, _⟩ := hB
  obtain ⟨_, _, _, ⟨hM1, hM2, hM3, hAss, hCons, hMot, hInnum, hOrdInc⟩⟩ := hQ103a
  obtain ⟨_, hEdge, hDirNode, hG103_4, hT103_4, hS103_4, _⟩ := hDisp
  have hNonBij := disputatio_non_bijective_witnesses
  have hBijFalse : M.graph_I_q103_a4.bijective = false := by
    rw [hG103_4]; exact hNonBij.2.2.1
  have hNotSurj : ¬ Function.Surjective M.target_q103_a4 := by
    simpa [hT103_4] using hNonBij.1
  have hEdge1 := (hEdge .I_q103_a4 ⟨1, .obj 1, .refutedPremise⟩).2 (by simp [disputatioOf])
  have hEdge2 := (hEdge .I_q103_a4 ⟨2, .obj 2, .refutedPremise⟩).2 (by simp [disputatioOf])
  have hNode3 := (hDirNode .I_q103_a4 (.obj 3)).2 (by simp [disputatioOf])
  exact ⟨hM1, hM2, hM3, hAss, hCons, hMot, hInnum, hOrdInc, hIP.1,
    hBijFalse, hNotSurj, hEdge1, hEdge2, hNode3, hS103_4⟩

/--
@provenance st_id="I.q103.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "PerSe", "PerAccidens", "BonumCommune"]
@english_summary "All things—corruptible, singular, casual, irrational, and rational—are subject to Divine government: God is the universal cause of all being and the universal end of goodness (IP-1031). Even chance defects prove teleological direction under a higher cause, and rational creatures that govern themselves remain governed above by God's eternal law and providence."
-/
theorem thm_I_q103_a5 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.omniaSubdunturDivinaeGubernationi ∧
    M.deusCausaUniversalisTotiusEntis ∧
    M.nihilNonOrdinatumInDivinamBonitatem ∧
    M.inferioraCorruptibiliaEtHumanaSubduntur ∧
    M.casualiaSubOrdineSuperiori ∧
    M.irrationaliaAgunturNonAguntPerSe ∧
    M.creaturaRationalisRegiturEtGubernatSeipsam ∧
    M.lexDivina.estOrdinatioRationis ∧
    M.lexDivina.adBonumCommune ∧
    M.ip.ip_1031_teleologia_unitas_et_regimen_universale ∧
    M.hasDisputatioEdge .I_q103_a5 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, hKer, _, hQ103b, _⟩ := hB
  obtain ⟨⟨hOmn, hUniv, hOrd, hInf, hCas, hIrr, hRat⟩, _⟩ := hQ103b
  have hLex := M.ip.bridge_ip_1034_concursus_et_bonumCommune hIP.2.2.2.1 M.lexDivina hKer.2.2.2.2.2
  have hEdge1 := (hDisp.2.1 .I_q103_a5 ⟨1, .obj 1, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  exact ⟨hOmn, hUniv, hOrd, hInf, hCas, hIrr, hRat, hLex.1, hLex.2, hIP.1, hEdge1⟩

/--
@provenance st_id="I.q103.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Virtus"]
@english_summary "Government comprises the design (ratio gubernationis, which is providence) and its execution (IP-1032). As to the design, God immediately governs even the least singulars; as to execution, He governs through secondary causes—not from divine defect, but to communicate the higher perfection of causal dignity by making creatures causes of goodness in others."
-/
theorem thm_I_q103_a6 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.deusImmediateGubernatQuantumAdRationem ∧
    M.deusMediateGubernatQuantumAdExecutionem ∧
    M.creaturaeCausaeBonitatisInAliis ∧
    M.providentiaNonDivisaUtPlato ∧
    M.mediatioExDignitateNonExDefectu ∧
    M.ip.ip_1032_providentia_executio_et_ordo_causarum ∧
    M.hasDisputatioEdge .I_q103_a6 ⟨2, .obj 2, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ103b, _⟩ := hB
  obtain ⟨_, ⟨hImm, hMed, hCaus, hNoPlato, hDig⟩, _⟩ := hQ103b
  have hEdge2 := (hDisp.2.1 .I_q103_a6 ⟨2, .obj 2, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hImm, hMed, hCaus, hNoPlato, hDig, hIP.2.1, hEdge2⟩

/--
@provenance st_id="I.q103.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Ens"]
@english_summary "An effect can happen outside the order of a particular secondary cause (secundum quid) via an impeding cause, yet nothing can happen simpliciter outside the universal order of Divine government (IP-1032): every impeding cause reduces to the First Universal Cause of all being, evil is always founded in good, and chance/contingency are relative only to proximate causes."
-/
theorem thm_I_q103_a7 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.praeterOrdinemQual.simpliciter M.effectusContingens ∧
    M.praeterOrdinemQual.secundumQuid .ordoParticularisSecundaeCausae M.effectusContingens ∧
    M.causaImpediensReduciturAdPrimamCausam ∧
    M.nihilTotaliterMalum ∧
    M.casualeEtContingensRespectuCausaeProximae ∧
    M.ip.ip_1032_providentia_executio_et_ordo_causarum ∧
    M.hasDisputatioEdge .I_q103_a7 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ103b, _⟩ := hB
  obtain ⟨_, _, ⟨hNotSimp, hSec, hRed, hMal, hCas⟩, _⟩ := hQ103b
  have hDist := M.ip.bridge_ip_1032_ordo_distinguo hIP.2.1
    M.praeterOrdinemQual M.effectusContingens .ordoParticularisSecundaeCausae hNotSimp hSec
  have hEdge3 := (hDisp.2.1 .I_q103_a7 ⟨3, .obj 3, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hDist.1, hDist.2, hRed, hMal, hCas, hIP.2.1, hEdge3⟩

/--
@provenance st_id="I.q103.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Intentio"]
@english_summary "Nothing can resist the universal order of Divine government simpliciter (IP-1032), both because every agent operates intending some good and because every natural or voluntary inclination is an impression from the First Mover ordering all things sweetly; resistance occurs only secundum quid against a particular cause or particular good suited to a sinner's state."
-/
theorem thm_I_q103_a8 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.resistentiaOrdiniQual.simpliciter M.creaturaRationalis ∧
    M.resistentiaOrdiniQual.secundumQuid .ordoParticularisSecundaeCausae M.creaturaRationalis ∧
    M.omneAgensTenditInBonum ∧
    M.omnisInclinatioImpressioPrimiMoventis ∧
    M.peccatorContranititurParticulariBono ∧
    M.resContrariaeImpugnantOrdinemParticularem ∧
    M.ip.ip_1032_providentia_executio_et_ordo_causarum ∧
    M.hasDisputatioEdge .I_q103_a8 ⟨1, .obj 1, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ103b, _⟩ := hB
  obtain ⟨_, _, _, ⟨hNotSimp, hSec, hBon, hImp, hPecc, hContr⟩⟩ := hQ103b
  have hDist := M.ip.bridge_ip_1032_ordo_distinguo hIP.2.1
    M.resistentiaOrdiniQual M.creaturaRationalis .ordoParticularisSecundaeCausae hNotSimp hSec
  have hEdge1 := (hDisp.2.1 .I_q103_a8 ⟨1, .obj 1, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hDist.1, hDist.2, hBon, hImp, hPecc, hContr, hIP.2.1, hEdge1⟩

/--
@provenance st_id="I.q104.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Essentia", "PerSe", "Motus"]
@english_summary "Every creature needs to be conserved in esse per se by God (IP-1033): univocal natural agents cause only becoming (fieri), whereas God alone—whose essence is His esse—is causa essendi, so creatures depend continually on His timeless influx as illuminated air depends on the sun. This metaphysical dependence stands invariant even when 13th-century celestial hypotheses (IP-PHYS-1031) fail under ModernDetachedCosmology."
-/
theorem thm_I_q104_a1 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.creaturaeIndigentConservationePerSe ∧
    ¬ M.conservatioIndirectaOmnibusNecessaria ∧
    M.causaFiendiVsCausaEssendi ∧
    M.creaturaAdDeumUtAerAdSolem ∧
    M.potentiaAdNonEsseMagisInDeoSubtrahente ∧
    M.incommunicabileCreaturaeSubsistereSineDeo ∧
    M.conservatioContinuatioActionisSineMotu ∧
    M.ip.ip_1033_causa_essendi_et_conservatio_libera ∧
    ¬ @PhysicalCosmologyPremisesI_Q103_Q106_DeGubernatione.ip_phys_1031_corpora_caelestia_et_conservatio
      ModernDetachedCosmology detachedPhysIP ∧
    M.hasDisputatioEdge .I_q104_a1 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ104, _⟩ := hB
  obtain ⟨⟨hInd, hNoIndir, hFieri, hAer, hPot, hIncomm, hCont⟩, _⟩ := hQ104
  have hEdge1 := (hDisp.2.1 .I_q104_a1 ⟨1, .obj 1, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  exact ⟨hInd, hNoIndir, hFieri, hAer, hPot, hIncomm, hCont, hIP.2.2.1,
    ip_phys_1031_cosmology_sensitive.2, hEdge1⟩

/--
@provenance st_id="I.q104.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "PerSe", "PerAccidens"]
@english_summary "God is the principal preserver of all creatures, yet preserves certain things through intermediate created causes (IP-1033)—both indirectly by removing corrupting agents and directly in an ordered causal series where the effect depends principally on the First Cause and secondarily on middle causes; no creature can preserve itself, though it can preserve another."
-/
theorem thm_I_q104_a2 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.deusConservatQuasdamMediantibusCausis ∧
    M.deusPrincipalisConservatorOmnium ∧
    M.creaturaNonPotestConservareSeipsam ∧
    M.creaturaConservatFormamSineNovaMutatione ∧
    M.ip.ip_1033_causa_essendi_et_conservatio_libera ∧
    M.hasDisputatioEdge .I_q104_a2 ⟨2, .obj 2, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ104, _⟩ := hB
  obtain ⟨_, ⟨hMed, hPrinc, hNoSelf, hSineMut⟩, _⟩ := hQ104
  have hEdge2 := (hDisp.2.1 .I_q104_a2 ⟨2, .obj 2, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hMed, hPrinc, hNoSelf, hSineMut, hIP.2.2.1, hEdge2⟩

/--
@provenance st_id="I.q104.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Possibile", "NecessariumAbsolute", "PerAccidens"]
@english_summary "Because God creates and conserves ex voluntate rather than natural necessity (IP-1033), He can annihilate any creature—not by a positive action terminating in non-being, but simply by ceasing His continual influx of esse without detriment to His goodness; hence annihilation is possible while perpetual conservation is not an absolute natural necessity."
-/
theorem thm_I_q104_a3 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.deusProduxitResExLiberaVoluntate ∧
    ¬ M.deusAgitExNecessitateNaturae ∧
    M.deusPotestAnnihilare ∧
    M.modalis.possibile M.deusPotestAnnihilare ∧
    ¬ M.modalis.necessariumAbsolute M.conservatioPerpetuaCreaturarum ∧
    M.annihilatioPerCessationemInfluxusNonActionem ∧
    M.annihilatioSineDetrimentoDivinaeBonitatis ∧
    M.ip.ip_1033_causa_essendi_et_conservatio_libera ∧
    M.hasDisputatioEdge .I_q104_a3 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ104, _⟩ := hB
  obtain ⟨_, _, ⟨hLib, hNoNecNat, hPotAnn, hModPoss, hNotAbs, hCess, hSinDet⟩, _⟩ := hQ104
  have hEdge1 := (hDisp.2.1 .I_q104_a3 ⟨1, .obj 1, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  exact ⟨hLib, hNoNecNat, hPotAnn, hModPoss, hNotAbs, hCess, hSinDet, hIP.2.2.1, hEdge1⟩

/--
@provenance st_id="I.q104.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Gratia", "Conveniens", "NecessariumExSuppositione", "Possibile", "Simpliciter"]
@english_summary "Nothing at all is annihilated simpliciter (IP-1033): immaterial creatures have no potentiality to non-being and material creatures endure at least in incorruptible prime matter (while forms and accidents remain in the potency of matter/subject), and in the order of grace miracles manifest divine power and goodness by preserving rather than destroying creatures."
-/
theorem thm_I_q104_a4 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.aliquidAnnihilatur ∧
    M.creaturaeImmaterialesSinePotentiaAdNonEsse ∧
    M.creaturaeMaterialesManentSecundumMateriam ∧
    M.annihilatioNonManifestatGratiam ∧
    M.conservatioPerpetuaCreaturarum ∧
    M.modalis.conveniens M.conservatioPerpetuaCreaturarum ∧
    M.modalis.necessariumExSuppositione M.conservatioPerpetuaCreaturarum ∧
    M.modalis.possibile M.conservatioPerpetuaCreaturarum ∧
    M.duratioInfinitaExInfinitaVirtuteDei ∧
    M.formaeEtAccidentiaManentInPotentiaMateriae ∧
    M.ip.ip_1033_causa_essendi_et_conservatio_libera ∧
    M.hasDisputatioEdge .I_q104_a4 ⟨3, .obj 3, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ104, _⟩ := hB
  obtain ⟨_, _, _, ⟨hNoAnn, hImm, hMat, hNoGrat, hPerp, hConv, hSupp, hDur, hForm⟩⟩ := hQ104
  have hModPoss := (M.ip.bridge_ip_1033_conservatio_modalis hIP.2.2.1).2 M.modalis
    M.conservatioPerpetuaCreaturarum hSupp
  have hEdge3 := (hDisp.2.1 .I_q104_a4 ⟨3, .obj 3, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  exact ⟨hNoAnn, hImm, hMat, hNoGrat, hPerp, hConv, hSupp, hModPoss, hDur, hForm, hIP.2.2.1, hEdge3⟩

/--
@provenance st_id="I.q105.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PotentiaPassiva", "PotentiaActiva", "Natura"]
@english_summary "God can move matter immediately to form (IP-1034): whatever is in passive potency is reducible to act by an active power extending over that potency, and divine power produces and contains matter; the resulting composite resembles God by virtual inclusion, and acting by intellect and will He imprints determinate forms without needing secondary causes."
-/
theorem thm_I_q105_a1 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.deusImmediateMovetMateriamAdFormam ∧
    M.potentiaPassivaSubVirtuteActiva ∧
    M.assimilatioPerVirtualemContinentiam ∧
    ¬ M.angeliImprimuntFormasPerSeSineSeminibus ∧
    M.deusCognoscitRationesPropriasOmniumFormarum ∧
    M.deusOrdinansCausasSecundasPotestSineIpsas ∧
    M.ip.ip_1034_concursus_immediatus_sine_occasionalismo ∧
    M.hasDisputatioEdge .I_q105_a1 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ105a, _⟩ := hB
  obtain ⟨⟨hMov, hPot, hAss, hNoAng, hCogn, hOrd⟩, _⟩ := hQ105a
  have hEdge1 := (hDisp.2.1 .I_q105_a1 ⟨1, .obj 1, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  exact ⟨hMov, hPot, hAss, hNoAng, hCogn, hOrd, hIP.2.2.2.1, hEdge1⟩

/--
@provenance st_id="I.q105.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "Virtus"]
@english_summary "God can immediately move any body (IP-1034): every corporeal motion either follows form or tends to form, and since God can imprint form immediately He can cause every bodily motion; He touches creatures virtually without corporeal contact and, as an intelligent infinite power not in magnitude, moves bodies fittingly in time rather than instantaneously."
-/
theorem thm_I_q105_a2 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.deusImmediateMovetQuodcumqueCorpus ∧
    M.motusCorporisConsequiturAutTenditAdFormam ∧
    M.tactusVirtualisSineTactuCorporali ∧
    M.deusMovetUtDesideratumEtNotumASeipso ∧
    M.potentiaInfinitaNonInMagnitudineMovetInTempore ∧
    M.ip.ip_1034_concursus_immediatus_sine_occasionalismo ∧
    M.hasDisputatioEdge .I_q105_a2 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ105a, _⟩ := hB
  obtain ⟨_, ⟨hMov, hMot, hTac, hDes, hTemp⟩, _⟩ := hQ105a
  have hEdge3 := (hDisp.2.1 .I_q105_a2 ⟨3, .obj 3, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hMov, hMot, hTac, hDes, hTemp, hIP.2.2.2.1, hEdge3⟩

/--
@provenance st_id="I.q105.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Motus", "Essentia"]
@english_summary "God moves the created intellect immediately in both principles of intellectual operation (IP-1034): as First immaterial and intelligent Being He bestows and preserves intellectual power (natural or superadded), and as First Being containing all intelligible types He impresses intelligible species—which move the intellect without sufficing by themselves for beatific vision of His essence."
-/
theorem thm_I_q105_a3 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.deusImmediateMovetIntellectumCreatum ∧
    M.deusDatVirtutemIntelligendi ∧
    M.deusImprimitSpeciesIntelligibiles ∧
    M.operatioIntellectualisADeoUtPrimaCausa ∧
    M.movetIntellectumSineVisioneEssentiaePerSimilitudines ∧
    M.ip.ip_1034_concursus_immediatus_sine_occasionalismo ∧
    M.hasDisputatioEdge .I_q105_a3 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ105a, _⟩ := hB
  obtain ⟨_, _, ⟨hInt, hVirt, hSpec, hOp, hNoVis⟩, _⟩ := hQ105a
  have hEdge3 := (hDisp.2.1 .I_q105_a3 ⟨3, .obj 3, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hInt, hVirt, hSpec, hOp, hNoVis, hIP.2.2.2.1, hEdge3⟩

/--
@provenance st_id="I.q105.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "BonumCommune", "UltimusFinis"]
@english_summary "God alone moves the created will sufficiently and efficaciously as its universal-good object and especially interiorly by causing and inclining the power of willing (IP-1034): because God gives the will its own natural inclination, divine motion does not coerce the will, nor does it destroy self-movement or merit and demerit."
-/
theorem thm_I_q105_a4 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.deusMovetVoluntatemUtObiectumEtInterius ∧
    M.solusDeusBonumUniversale ∧
    M.solusDeusCausatVirtutemVolendi ∧
    M.motioDivinaNonCogitVoluntatem ∧
    M.moveriExSeNonRepugnatMoveriADeo ∧
    M.ratioMeritiEtDemeritiSalva ∧
    M.ip.ip_1034_concursus_immediatus_sine_occasionalismo ∧
    M.hasDisputatioEdge .I_q105_a4 ⟨1, .obj 1, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ105a, _⟩ := hB
  obtain ⟨_, _, _, ⟨hVol, hBon, hCaus, hNoCog, hExSe, hMer⟩⟩ := hQ105a
  have hEdge1 := (hDisp.2.1 .I_q105_a4 ⟨1, .obj 1, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hVol, hBon, hCaus, hNoCog, hExSe, hMer, hIP.2.2.2.1, hEdge1⟩

/--
@provenance st_id="I.q105.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPrimus", "ActusSecundus", "Virtus", "Esse"]
@english_summary "God works intimately in every agent without destroying secondary causality—refuting occasionalism as impossible (IP-1034), since form (actus primus) exists for operation (actus secundus). God concurs in every created action as end, as First Agent moving secondary agents, and by giving and conserving forms and universal esse innermost in things."
-/
theorem thm_I_q105_a5 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.deusOperaturInOmniOperante ∧
    M.occasionalismusImpossibilis ∧
    M.creaturaeHabentPropriamOperationem ∧
    M.deusOperaturTripliciterFinisAgensForma ∧
    M.unaActioAPrimoEtSecundoAgente ∧
    M.ip.ip_1034_concursus_immediatus_sine_occasionalismo ∧
    M.hasDisputatioEdge .I_q105_a5 ⟨2, .obj 2, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, hQ105b, _⟩ := hB
  obtain ⟨⟨hOp, hNoOcc, hProp, hTrip, hUna⟩, _⟩ := hQ105b
  have hEdge2 := (hDisp.2.1 .I_q105_a5 ⟨2, .obj 2, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hOp, hNoOcc, hProp, hTrip, hUna, hIP.2.2.2.1, hEdge2⟩

/--
@provenance st_id="I.q105.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Simpliciter", "SecundumQuid"]
@english_summary "God cannot act against the order dependent on the First Cause (His foreknowledge, will, goodness, or justice), yet He can act outside the order imposed on secondary causes (IP-1032) because that order proceeds from His free will rather than natural necessity; hence miracles are not contrary to nature or divine immutability."
-/
theorem thm_I_q105_a6 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.deusPotestContraOrdinemPrimaeCausae ∧
    M.deusPotestPraeterOrdinemCausarumSecundarum ∧
    ¬ M.miraculumEstContraNaturam ∧
    ¬ M.deusMutaturFaciendoMiracula ∧
    M.ip.ip_1032_providentia_executio_et_ordo_causarum ∧
    M.hasDisputatioEdge .I_q105_a6 ⟨1, .obj 1, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, hQ105b, _⟩ := hB
  obtain ⟨_, ⟨hNoPrim, hPraet, hNoContra, hNoMut⟩, _⟩ := hQ105b
  have hEdge1 := (hDisp.2.1 .I_q105_a6 ⟨1, .obj 1, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  exact ⟨hNoPrim, hPraet, hNoContra, hNoMut, hIP.2.1, hEdge1⟩

/--
@provenance st_id="I.q105.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "Natura", "Virtus"]
@english_summary "A miracle is properly that which God performs outside all causes known to us, having a cause simpliciter hidden from everyone (IP-1032); creation and justification of the ungodly are not strictly miracles since they do not belong to the order of natural causes, whereas miracles exceed nature's faculty and ordinary course in substance or mode."
-/
theorem thm_I_q105_a7 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.miraculumCausaSimpliciterOccultaOmnibus ∧
    ¬ M.creatioEtIustificatioProprieMiracula ∧
    M.miraculumExceditFacultatemEtConsuetudinemNaturae ∧
    M.scientiaApostolorumManifestaInEffectibus ∧
    M.ip.ip_1032_providentia_executio_et_ordo_causarum ∧
    M.hasDisputatioEdge .I_q105_a7 ⟨1, .obj 1, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, hQ105b, _⟩ := hB
  obtain ⟨_, _, ⟨hOcc, hNoCreat, hExc, hAp⟩, _⟩ := hQ105b
  have hEdge1 := (hDisp.2.1 .I_q105_a7 ⟨1, .obj 1, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hOcc, hNoCreat, hExc, hAp, hIP.2.1, hEdge1⟩

/--
@provenance st_id="I.q105.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Substantia", "Virtus"]
@english_summary "Miracles are ranked not in comparison with God's infinite power, but by how far they surpass nature's power (IP-1032): highest in the substance of the deed, second in the subject wherein it is wrought, and lowest in the sudden manner and order of production. Explicit non-bijective Disputatio (0 RES; DirectResp:OBJ_1,OBJ_2)."
-/
theorem thm_I_q105_a8 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.miraculumDiciturComparatumAdNaturamNonAdDeum ∧
    M.gradusMiraculorumDistincti .summusSubstantiaFacti ∧
    M.gradusMiraculorumDistincti .secundusSubiectumInQuo ∧
    M.gradusMiraculorumDistincti .infimusModusEtOrdo ∧
    M.ip.ip_1032_providentia_executio_et_ordo_causarum ∧
    -- Explicit non-bijective Disputatio properties (`I.q105.a8`: 0 RES, both OBJ via DirectResp)
    M.graph_I_q105_a8.bijective = false ∧
    M.graph_I_q105_a8.numRes = 0 ∧
    ¬ Function.Surjective M.target_q105_a8 ∧
    M.hasDirectRespNode .I_q105_a8 (.obj 1) ∧
    M.hasDirectRespNode .I_q105_a8 (.obj 2) ∧
    M.directResp_q105_a8_satisfies .obj1 ∧
    M.directResp_q105_a8_satisfies .obj2 := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, hQ105b, _⟩ := hB
  obtain ⟨_, _, _, ⟨hComp, hG1, hG2, hG3⟩⟩ := hQ105b
  obtain ⟨_, _, hDirNode, _, _, _, hG105_8, hT105_8, hS105_1, hS105_2⟩ := hDisp
  have hNonBij := disputatio_non_bijective_witnesses
  have hBijFalse : M.graph_I_q105_a8.bijective = false := by
    rw [hG105_8]; exact hNonBij.2.2.2.1
  have hNumResZero : M.graph_I_q105_a8.numRes = 0 := by
    rw [hG105_8]; rfl
  have hNotSurj : ¬ Function.Surjective M.target_q105_a8 := by
    simpa [hT105_8] using hNonBij.2.1
  have hNode1 := (hDirNode .I_q105_a8 (.obj 1)).2 (by simp [disputatioOf])
  have hNode2 := (hDirNode .I_q105_a8 (.obj 2)).2 (by simp [disputatioOf])
  exact ⟨hComp, hG1, hG2, hG3, hIP.2.1, hBijFalse, hNumResZero, hNotSurj,
    hNode1, hNode2, hS105_1, hS105_2⟩

/--
@provenance st_id="I.q106.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Natura", "Gratia"]
@english_summary "One angel enlightens another by manifesting known truth (IP-1035), both strengthening the inferior angel's intellectual power by turning toward him and dividing universally conceived truth into particular points suited to his capacity—without directly bestowing the light of nature, grace, or glory, which come from God alone."
-/
theorem thm_I_q106_a1 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.unusAngelusIlluminatAlium ∧
    M.illuminatioFortificandoVirtutemIntellectivam ∧
    M.illuminatioProponendoVeritatemParticulatam ∧
    M.omnesAngeliVidentEssentiamDei ∧
    M.superiorAngelusCognoscitPluraInDeo ∧
    ¬ M.angelusTraditLumenNaturaeGratiaeVelGloria ∧
    M.illuminatioMedium.quodIntelligitur = M.illuminatioMedium.quodIntelligitur ∧
    M.ip.ip_1035_illuminatio_diffusiva_et_hierarchia_ordinis ∧
    M.hasDisputatioEdge .I_q106_a1 ⟨2, .obj 2, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, _, hQ106⟩ := hB
  obtain ⟨⟨hIll, hFort, hProp, hOmnes, hPlura, hNoLum⟩, _⟩ := hQ106
  have hMed := (M.ip.bridge_ip_1035_illuminatio_et_analogia hIP.2.2.2.2).1 M.illuminatioMedium
  have hEdge2 := (hDisp.2.1 .I_q106_a1 ⟨2, .obj 2, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hIll, hFort, hProp, hOmnes, hPlura, hNoLum, hMed.1, hIP.2.2.2.2, hEdge2⟩

/--
@provenance st_id="I.q106.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Natura"]
@english_summary "An angel cannot move another angel's will on the part of the power (which belongs to God alone as author of intellectual nature) nor sufficiently as object (IP-1035), yet can incline the will by way of persuasion by manifesting created goods ordered to God; Dionysian cleansing in angels thus signifies enlightenment removing nescience."
-/
theorem thm_I_q106_a2 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.angelusMovetVoluntatemExPartePotentiae ∧
    ¬ M.angelusSufficienterMovetUtObiectum ∧
    M.angelusInclinatVoluntatemPerModumSuadentis ∧
    M.purgatioAngelicaADefectuNescientiae ∧
    M.ip.ip_1035_illuminatio_diffusiva_et_hierarchia_ordinis ∧
    M.hasDisputatioEdge .I_q106_a2 ⟨1, .obj 1, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, _, hQ106⟩ := hB
  obtain ⟨_, ⟨hNoPot, hNoObj, hSuad, hPurg⟩, _⟩ := hQ106
  have hEdge1 := (hDisp.2.1 .I_q106_a2 ⟨1, .obj 1, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hNoPot, hNoObj, hSuad, hPurg, hIP.2.2.2.2, hEdge1⟩

/--
@provenance st_id="I.q106.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus"]
@english_summary "Inferior angels never enlighten superior angels, but are always enlightened by them (IP-1035): while God bypasses corporeal order in miracles to lead men to faith, the hidden order of spiritual substances is never passed over, angelic nearness to God strictly aligns rank with clarity of knowledge, and angelic wills follow divine law."
-/
theorem thm_I_q106_a3 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    ¬ M.inferiorAngelusIlluminatSuperiorem ∧
    M.semperInferioresASuperioribusIlluminantur ∧
    M.ordoSpiritualiumNunquamPraetermittitur ∧
    M.ecclesiasticaHierarchiaImperfecteImitaturCaelestem ∧
    M.voluntasAngeliRegulataLegeDivina ∧
    M.ip.ip_1035_illuminatio_diffusiva_et_hierarchia_ordinis ∧
    M.hasDisputatioEdge .I_q106_a3 ⟨2, .obj 2, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, _, hQ106⟩ := hB
  obtain ⟨_, _, ⟨hNoInf, hSemp, hNunq, hEccl, hReg⟩, _⟩ := hQ106
  have hEdge2 := (hDisp.2.1 .I_q106_a3 ⟨2, .obj 2, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hNoInf, hSemp, hNunq, hEccl, hReg, hIP.2.2.2.2, hEdge2⟩

/--
@provenance st_id="I.q106.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Natura"]
@english_summary "Because good is diffusive of itself (IP-1035), the holy angels—enjoying plenitude of participation in divine goodness—impart to inferiors all they receive from God as far as possible; yet inferiors receive it in a less excellent mode, leaving the superior order intact, while new divine revelations continue until Judgment Day."
-/
theorem thm_I_q106_a4 (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    M.bonumEstDiffusivumSui ∧
    M.superiorImpartitOmniaQuaePercipitQuantumPossibile ∧
    M.inferiusRecipitNonItaExcellenter ∧
    ¬ M.inferioresPenitusIgnoraveruntIncarnationem ∧
    M.semperNovaUsqueAdIudiciumRevelantur ∧
    M.ip.ip_1035_illuminatio_diffusiva_et_hierarchia_ordinis ∧
    M.hasDisputatioEdge .I_q106_a4 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, _, hQ106⟩ := hB
  obtain ⟨_, _, _, ⟨hDiff, hImp, hMin, hNoIgn, hNova⟩⟩ := hQ106
  have hEdge3 := (hDisp.2.1 .I_q106_a4 ⟨3, .obj 3, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hDiff, hImp, hMin, hNoIgn, hNova, hIP.2.2.2.2, hEdge3⟩

/-- Physics-invariance witness confirming that the core metaphysical doctrines of
`ST I, qq. 103-106` (divine governance, conservation in being, concurrence without occasionalism,
and angelic illumination) stand whether 13th-century celestial hypotheses (`IP-PHYS-1031`, `I.q104.a1`)
hold under `AristotelianPtolemaicCosmology` or fail under `ModernDetachedCosmology`. -/
theorem thm_I_q103_q106_phys_invariant (M : I_Q103_Q106_DeGubernationeState) (hB : RespondeoBody M) :
    (M.mundusGubernaturAbUno ∧
     M.creaturaeIndigentConservationePerSe ∧
     ¬ M.aliquidAnnihilatur ∧
     M.occasionalismusImpossibilis ∧
     M.unusAngelusIlluminatAlium) ∧
    @PhysicalCosmologyPremisesI_Q103_Q106_DeGubernatione.ip_phys_1031_corpora_caelestia_et_conservatio
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q103_Q106_DeGubernatione.ip_phys_1031_corpora_caelestia_et_conservatio
      ModernDetachedCosmology detachedPhysIP := by
  obtain ⟨_, _, _, hQ103a, _, hQ104, _, hQ105b, hQ106⟩ := hB
  obtain ⟨_, _, ⟨hUno, _⟩, _⟩ := hQ103a
  obtain ⟨⟨hCons, _⟩, _, _, ⟨hNoAnn, _⟩⟩ := hQ104
  obtain ⟨⟨_, hNoOcc, _⟩, _⟩ := hQ105b
  obtain ⟨⟨hIll, _⟩, _⟩ := hQ106
  exact ⟨⟨hUno, hCons, hNoAnn, hNoOcc, hIll⟩,
    ip_phys_1031_cosmology_sensitive.1, ip_phys_1031_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.I_Q103_Q106_DeGubernatione
