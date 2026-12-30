import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q55_Q59_DeAngelis

/-!
@provenance st_id="I.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Essentia", "Esse", "Substantia", "Natura", "Quidditas", "Ratio", "Accidens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "CognitioMedium", "QuodIntelligitur", "QuoIntelligitur", "GradusEntis", "ActusPurus", "CorpusCaeleste", "Motus"]
@english_summary "Adjudicated specification and proof module for Summa Theologiae Prima Pars, qq. 55-59 (I_Q55_Q59_DeAngelis, 22 articles): angelic cognitive media and connatural species (q. 55), angelic self-knowledge, mutual knowledge, and natural knowledge of God (q. 56), knowledge of material natures, singulars, future contingents, secret thoughts, and mysteries of grace (q. 57), mode of angelic intellection, non-discursivity, quidditative infallibility, and morning/evening knowledge (q. 58), and angelic will, real distinction of powers, free-will, and non-division of intellective appetite (q. 59). Explicitly isolates IP-0551..IP-0555, models the non-bijective Disputatio of I.q58.a5, and keeps I.q58.a1 and I.q58.a3 invariant across PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.I_Q55_Q59_DeAngelis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q55_Q59_DeAngelis

/-! ## Auxiliary Structural & Many-to-Many Disputatio Types -/

/-- Canonical identifiers for all 22 articles in cluster `I_Q55_Q59_DeAngelis`. -/
inductive ArticulusCluster where
  | I_q55_a1 | I_q55_a2 | I_q55_a3
  | I_q56_a1 | I_q56_a2 | I_q56_a3
  | I_q57_a1 | I_q57_a2 | I_q57_a3 | I_q57_a4 | I_q57_a5
  | I_q58_a1 | I_q58_a2 | I_q58_a3 | I_q58_a4 | I_q58_a5 | I_q58_a6 | I_q58_a7
  | I_q59_a1 | I_q59_a2 | I_q59_a3 | I_q59_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q55_a1 => ⟨"I.q55.a1"⟩
  | .I_q55_a2 => ⟨"I.q55.a2"⟩
  | .I_q55_a3 => ⟨"I.q55.a3"⟩
  | .I_q56_a1 => ⟨"I.q56.a1"⟩
  | .I_q56_a2 => ⟨"I.q56.a2"⟩
  | .I_q56_a3 => ⟨"I.q56.a3"⟩
  | .I_q57_a1 => ⟨"I.q57.a1"⟩
  | .I_q57_a2 => ⟨"I.q57.a2"⟩
  | .I_q57_a3 => ⟨"I.q57.a3"⟩
  | .I_q57_a4 => ⟨"I.q57.a4"⟩
  | .I_q57_a5 => ⟨"I.q57.a5"⟩
  | .I_q58_a1 => ⟨"I.q58.a1"⟩
  | .I_q58_a2 => ⟨"I.q58.a2"⟩
  | .I_q58_a3 => ⟨"I.q58.a3"⟩
  | .I_q58_a4 => ⟨"I.q58.a4"⟩
  | .I_q58_a5 => ⟨"I.q58.a5"⟩
  | .I_q58_a6 => ⟨"I.q58.a6"⟩
  | .I_q58_a7 => ⟨"I.q58.a7"⟩
  | .I_q59_a1 => ⟨"I.q59.a1"⟩
  | .I_q59_a2 => ⟨"I.q59.a2"⟩
  | .I_q59_a3 => ⟨"I.q59.a3"⟩
  | .I_q59_a4 => ⟨"I.q59.a4"⟩

/-- Objection tags up to the maximum count in this block (4 in `I.q56.a2` and `I.q57.a3`). -/
inductive ObjTag where
  | obj1 | obj2 | obj3 | obj4
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad quartum`) up to the maximum count in this block. -/
inductive ResTag where
  | res1 | res2 | res3 | res4
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster *Disputatio* map. -/
inductive StatusDialecticus where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Respects of angelic cognition of God (`ST I, q. 56, a. 3`). -/
inductive RespectusCognitionisDei where
  | perEssentiamDivinam
  | inSpeculoNaturaePropriae
  | perCreaturasExteriores
  deriving DecidableEq, Repr

/-- Respects in which a secret thought of the heart may be known (`ST I, q. 57, a. 4`). -/
inductive RespectusCogitationis where
  | inEffectuCorporeo
  | inVoluntateProprie
  deriving DecidableEq, Repr

/-- Respects in which mysteries of grace may be known (`ST I, q. 57, a. 5`). -/
inductive RespectusMysteriiGratiae where
  | exNaturalibus
  | perRevelationemInVerbo
  deriving DecidableEq, Repr

/-- Two senses of intellectual potentiality (`ST I, q. 58, a. 1`, Aristotle *De Anima* III.4). -/
inductive ModusPotentiaeIntellectus where
  | anteHabitumSeuSpeciem
  | habetSpeciemSedNonConsiderat
  deriving DecidableEq, Repr

/-- Two media by which evening knowledge attains the *esse* of things in proper nature (`ST I, q. 58, a. 7`). -/
inductive MediumVespertinae where
  | perVerbum
  | perSpeciesInnatas
  deriving DecidableEq, Repr

/-- Three grades of appetite in created things (`ST I, q. 59, a. 1`). -/
inductive ModusAppetitus where
  | naturalisSineCognitione
  | sensitivusCumParticulari
  | intellectivusCumUniversali
  deriving DecidableEq, Repr

/-! ## Non-Bijective Disputatio Map (`I.q58.a5`) & Full Block Metadata -/

/-- Relational predicate characterizing a bijective response-to-objection mapping. -/
def estBijectiva {ResIdx ObjIdx : Type} (rel : ResIdx → ObjIdx → Prop) : Prop :=
  (∀ o : ObjIdx, ∃ r : ResIdx, rel r o ∧ ∀ r' : ResIdx, rel r' o → r' = r) ∧
  (∀ r : ResIdx, ∃ o : ObjIdx, rel r o ∧ ∀ o' : ObjIdx, rel r o' → o' = o)

/-- Objection indices for non-bijective article `I.q58.a5` (3 objections). -/
inductive Obj_I_q58_a5 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Empty response index type for `I.q58.a5` (`0 RES`: all 3 objections resolved directly in `Respondeo`). -/
inductive Res_I_q58_a5 where
  deriving DecidableEq, Repr

/-- Empty reply-to-objection relation for `I.q58.a5` (`0 RES`, `DirectResp:OBJ_1,OBJ_2,OBJ_3`). -/
def edge_I_q58_a5 (_ : Res_I_q58_a5) (_ : Obj_I_q58_a5) : Prop := False

/-- Non-bijectivity of `I.q58.a5`: `obj1` has no dedicated `Ad primum` reply node (`0 RES`). -/
theorem nonBijectiva_I_q58_a5 : ¬ estBijectiva edge_I_q58_a5 := by
  intro hBij
  obtain ⟨r, hRel, _⟩ := hBij.1 .obj1
  exact hRel

/-- Pure data record describing the many-to-many *Disputatio* structure of one article. -/
structure DisputatioMeta where
  articulus      : ArticulusCluster
  objCount       : Nat
  scCount        : Nat
  resCount       : Nat
  bijective      : Bool
  directRespObjs : List ObjTag
  replyMappings  : List (ResTag × ObjTag × StatusDialecticus)
  deriving DecidableEq, Repr

/-- Exact packet-grounded *Disputatio* mapping table for all 22 articles of `I_Q55_Q59_DeAngelis`. -/
def disputatioOf : ArticulusCluster → DisputatioMeta
  | .I_q55_a1 => ⟨.I_q55_a1, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q55_a2 => ⟨.I_q55_a2, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q55_a3 => ⟨.I_q55_a3, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q56_a1 => ⟨.I_q56_a1, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q56_a2 => ⟨.I_q56_a2, 4, 1, 4, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .refutedPremise)]⟩
  | .I_q56_a3 => ⟨.I_q56_a3, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q57_a1 => ⟨.I_q57_a1, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q57_a2 => ⟨.I_q57_a2, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q57_a3 => ⟨.I_q57_a3, 4, 1, 4, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .refutedPremise)]⟩
  | .I_q57_a4 => ⟨.I_q57_a4, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q57_a5 => ⟨.I_q57_a5, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q58_a1 => ⟨.I_q58_a1, 3, 1, 3, true, [],
      [(.res1, .obj1, .distinguishedSecundumQuid),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q58_a2 => ⟨.I_q58_a2, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q58_a3 => ⟨.I_q58_a3, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q58_a4 => ⟨.I_q58_a4, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q58_a5 => ⟨.I_q58_a5, 3, 1, 0, false, [.obj1, .obj2, .obj3], []⟩
  | .I_q58_a6 => ⟨.I_q58_a6, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q58_a7 => ⟨.I_q58_a7, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q59_a1 => ⟨.I_q59_a1, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q59_a2 => ⟨.I_q59_a2, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q59_a3 => ⟨.I_q59_a3, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q59_a4 => ⟨.I_q59_a4, 3, 1, 3, true, [],
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩

/-! ## Open Canonical State Record (`I_Q55_Q59_DeAngelisState`) -/

/--
@provenance st_id="I.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Essentia", "Esse", "Substantia", "Quidditas", "Ratio", "CognitioMedium", "GradusEntis", "ActusPurus"]
@english_summary "Open canonical state record for ST I, qq. 55-59 (22 articles). All substantive Thomistic theses are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ directly and flip individual fields to construct counterfeit-satisfiable OBJ-*/MUT-* mutants."
-/
structure I_Q55_Q59_DeAngelisState where
  -- Explicit isolated bridge assumptions (IP-0551..IP-0555)
  ip                                             : ImplicitPremisesI_Q55_Q59_DeAngelis
  -- Kernel backbones and representatives
  U                                              : Type
  Species                                        : Type
  onto                                           : OntologiaPrima U
  modalis                                        : OrdoModalis
  deus                                           : U
  angelus                                        : U
  angelusSuperior                                : U
  angelusInferior                                : U
  angelusBonus                                   : U
  daemon                                         : U
  homo                                           : U
  essentiaAngeli                                 : U
  intellectusAngeli                              : U
  voluntasAngeli                                 : U
  futurumEventum                                 : Prop
  -- Concept-locked media and distinctions
  cognitioMediumAngelus                          : CognitioMedium U Species
  distinctioPotentiarum                          : DistinctioReEtRatione U
  -- Many-to-many Disputatio interface
  hasObjection                                   : ArticulusCluster → ObjTag → Prop
  hasSedContra                                   : ArticulusCluster → Prop
  hasReply                                       : ArticulusCluster → ResTag → Prop
  replyResolvesObjection                         : ArticulusCluster → ResTag → ObjTag → StatusDialecticus → Prop
  directRespondeoResolves                        : ArticulusCluster → ObjTag → Prop
  -- Question 55: De medio cognitionis angelicae (aa. 1-3)
  obiectumIntellectusEnsCommune                  : Prop
  essentiaDeterminataAdGenusEtSpeciem            : U → Prop
  cognoscitOmniaPerEssentiam                     : U → Prop
  cognoscitPerSpecies                            : U → Prop
  quoIntelligiturNonEstEssentia                  : U → Prop
  speciesAcceptaeARebus                          : U → Prop
  speciesConnaturales                            : U → Prop
  totaliterAbsolutaACorpore                      : U → Prop
  effluxusIntelligibilisAVerbo                   : U → Prop
  propinquiorUniPrimo                            : U → U → Prop
  paucioresSpecies                               : U → U → Prop
  speciesMagisUniversales                        : U → U → Prop
  cognoscitOmniaPerUnum                          : U → Prop
  -- Question 56: De cognitione immaterialium (aa. 1-3)
  actioImmanensIntelligere                       : Prop
  unioObiectiEtCognoscentis                      : Prop
  formaPerSeSubsistens                           : U → Prop
  intelligibilisInActu                           : U → Prop
  cognoscitSePerEssentiamSuam                    : U → Prop
  actusIntelligendiIdemCumSubstantia             : U → Prop
  rationesOmniumImpressaeAVerbo                  : U → Prop
  ratioPropriaSecundumEsseNatEtInt               : U → Prop
  ratioAliorumSecundumEsseIntTantum              : U → Prop
  cognoscitAliumAngelum                          : U → U → Prop
  cognoscitAliumPerEssentiamIllius               : U → U → Prop
  cognoscitDeumNaturaliter                       : QualifiedPred U RespectusCognitionisDei
  modusCognitionisDeiMedius                      : U → Prop
  -- Question 57: De cognitione materialium, singularium, futurorum, cordium, gratiae (aa. 1-5)
  praeexistuntMaterialiaEminenterInAngelis       : Prop
  inSubjectoPerModumSubjecti                     : Prop
  cognoscitResMaterialesImmaterialiter           : U → Prop
  cognoscitSingularia                            : U → Prop
  cognoscitSingulariaInCausisUnivTantum          : U → Prop
  speciesRepraesentantFormamEtMateriam           : Prop
  cognoscitUniversaliaEtSingulariaUnaVi          : U → Prop
  cognoscitFuturaInSeipsis                       : U → Prop
  cognoscitFuturaInCausis                        : U → Prop
  certitudoFuturiNecessarii                      : U → Prop
  coniecturaFuturiUtInPluribus                   : U → Prop
  cognoscitCasualiaUtInPaucioribus               : U → Prop
  cogitatioCordisQual                            : QualifiedPred U RespectusCogitationis
  solusDeusScrutatorCordium                      : U → Prop
  mysteriaGratiaeExPuraVoluntateDei              : Prop
  cognoscitMysteriaGratiaeQual                   : QualifiedPred U RespectusMysteriiGratiae
  cognoscitOmniaMysteriaGratiaeAequaliter        : Prop
  superiorIlluminatInferiorem                    : U → U → Prop
  -- Question 58: De modo intelligendi (aa. 1-7)
  intellectusInPotentia                          : ModusPotentiaeIntellectus → U → Prop
  intellectusInPotentiaPrimaAdRevelata           : U → Prop
  intellectusInPotentiaSecundaAdVerbum           : U → Prop
  beatitudoInActuVisionisVerbi                   : U → Prop
  unitasOperationisExUnitateObiecti              : Prop
  intelligitSimulSubUnaSpecie                    : U → Prop
  intelligitOmniaSimulInVerbo                    : U → Prop
  intelligitSimulSubDiversisSpeciebusUtDiversa   : U → Prop
  intelligitDiscurrendo                          : U → Prop
  intelligitStatimInPrincipiis                   : U → Prop
  intueturConclusionesInPrincipiis               : U → Prop
  intelligitComponendoEtDividendo                : U → Prop
  inQuidditateIntueturOmniaAttribuenda           : U → Prop
  intelligitCompositionemEnuntiationumSimpliciter : U → Prop
  falsitasPerSeInAngelo                          : U → Prop
  falsitasModusInAngelo                          : CausalitasModus
  errorInBonisAngelis                            : U → Prop
  errorInDaemonibusCircaNaturalia                : U → Prop
  errorPerAccidensInDaemonibusCircaSupernaturalia : U → Prop
  cognitioMatutinaInVerbo                        : U → Prop
  cognitioVespertinaInNaturaPropria              : U → Prop
  effluxusEsseAVerboAdNaturam                    : Prop
  matutinaEtVespertinaEademEssentia              : MediumVespertinae → Prop
  matutinaPerfectiorVespertinaInnatis            : Prop
  -- Question 59: De voluntate angelorum (aa. 1-4)
  inclinatioAdBonum                              : ModusAppetitus → Prop
  cognoscitUniversalemRationemBoni               : U → Prop
  habetVoluntatem                                : U → Prop
  bonumInfinitumExtraEssentiamCreaturae          : Prop
  intellectusIntraVoluntasExtra                  : Prop
  agitAbAlioSineArbitrio                         : Prop
  agitArbitrioNonLibero                          : Prop
  agitIudicioLibero                              : U → Prop
  ubicunqueIntellectusIbiLiberumArbitrium        : Prop
  habetLiberumArbitrium                          : U → Prop
  liberumArbitriumExcellentiusInAngelis          : Prop
  potentiaeDistinguunturPerRationemFormalem      : Prop
  obiectumVoluntatisBonumCommune                 : Prop
  dividiturAppetitusIntellectivus                : U → Prop
  dividiturAppetitusSensitivus                   : Prop
  habetAppetitumSensitivum                       : U → Prop

/-! ## Restrictive Components of `RespondeoBody` -/

/-- All five explicit Scholastic bridge premises (`IP-0551`..`IP-0555`) are active. -/
def ImplicitPremisesActive (M : I_Q55_Q59_DeAngelisState) : Prop :=
  M.ip.IP_0551_species_connaturales_et_hierarchia_universalitatis ∧
  M.ip.IP_0552_immanentis_actio_et_cognitio_sui_et_Dei_naturalis ∧
  M.ip.IP_0553_exemplarismus_singularium_et_limites_cognitionis_naturalis ∧
  M.ip.IP_0554_intuitus_sine_discursu_et_infallibilitas_quidditatis ∧
  M.ip.IP_0555_voluntas_distincta_et_liberum_arbitrium_angelicum

/-- Exact *Disputatio* soundness across all 22 articles, explicitly certifying non-bijective `I.q58.a5` (`3 OBJ, 1 SC, 0 RES`, direct Respondeo resolution of `obj1`..`obj3`). -/
def DisputatioWellFormed (M : I_Q55_Q59_DeAngelisState) : Prop :=
  (∀ a r o s, M.replyResolvesObjection a r o s → (r, o, s) ∈ (disputatioOf a).replyMappings) ∧
  (∀ a r o s, (r, o, s) ∈ (disputatioOf a).replyMappings → M.replyResolvesObjection a r o s) ∧
  (∀ a, M.hasSedContra a) ∧
  -- I.q58.a5 [NON-BIJ]: 3 OBJ, 1 SC, 0 RES, DirectResp:OBJ_1,OBJ_2,OBJ_3
  (M.hasObjection .I_q58_a5 .obj1 ∧
   M.hasObjection .I_q58_a5 .obj2 ∧
   M.hasObjection .I_q58_a5 .obj3 ∧
   M.hasSedContra .I_q58_a5 ∧
   (∀ r, ¬ M.hasReply .I_q58_a5 r) ∧
   M.directRespondeoResolves .I_q58_a5 .obj1 ∧
   M.directRespondeoResolves .I_q58_a5 .obj2 ∧
   M.directRespondeoResolves .I_q58_a5 .obj3)

/-- Core Thomistic doctrine for Question 55: *De medio cognitionis angelicae* (`I.q55.a1`–`I.q55.a3`). -/
def CoreQ55_MediumCognitionis (M : I_Q55_Q59_DeAngelisState) : Prop :=
  -- a.1
  (M.onto.gradus M.deus = GradusEntis.actusPurusDeus ∧
   M.onto.gradus M.angelus = GradusEntis.substantiaSeparataAngelus ∧
   ¬ M.onto.esseIdemCumEssentia M.angelus ∧
   M.obiectumIntellectusEnsCommune ∧
   M.essentiaDeterminataAdGenusEtSpeciem M.angelus ∧
   M.cognoscitOmniaPerEssentiam M.deus ∧
   ¬ M.cognoscitOmniaPerEssentiam M.angelus ∧
   M.cognoscitPerSpecies M.angelus ∧
   M.quoIntelligiturNonEstEssentia M.angelus) ∧
  -- a.2
  (¬ M.speciesAcceptaeARebus M.angelus ∧
   M.speciesAcceptaeARebus M.homo ∧
   M.speciesConnaturales M.angelus ∧
   M.totaliterAbsolutaACorpore M.angelus ∧
   M.effluxusIntelligibilisAVerbo M.angelus) ∧
  -- a.3
  (M.propinquiorUniPrimo M.angelusSuperior M.angelusInferior ∧
   M.paucioresSpecies M.angelusSuperior M.angelusInferior ∧
   M.speciesMagisUniversales M.angelusSuperior M.angelusInferior ∧
   M.cognoscitOmniaPerUnum M.deus)

/-- Core Thomistic doctrine for Question 56: *De cognitione immaterialium* (`I.q56.a1`–`I.q56.a3`). -/
def CoreQ56_CognitioImmaterialium (M : I_Q55_Q59_DeAngelisState) : Prop :=
  -- a.1
  (M.actioImmanensIntelligere ∧
   M.unioObiectiEtCognoscentis ∧
   M.formaPerSeSubsistens M.angelus ∧
   M.intelligibilisInActu M.angelus ∧
   M.cognoscitSePerEssentiamSuam M.angelus ∧
   ¬ M.actusIntelligendiIdemCumSubstantia M.angelus) ∧
  -- a.2
  (M.rationesOmniumImpressaeAVerbo M.angelus ∧
   M.ratioPropriaSecundumEsseNatEtInt M.angelus ∧
   M.ratioAliorumSecundumEsseIntTantum M.angelus ∧
   M.cognoscitAliumAngelum M.angelusSuperior M.angelusInferior ∧
   ¬ M.cognoscitAliumPerEssentiamIllius M.angelusSuperior M.angelusInferior) ∧
  -- a.3
  (¬ M.cognoscitDeumNaturaliter.simpliciter M.angelus ∧
   M.cognoscitDeumNaturaliter.secundumQuid .inSpeculoNaturaePropriae M.angelus ∧
   M.modusCognitionisDeiMedius M.angelus)

/-- Core Thomistic doctrine for Question 57: *De cognitione materialium, singularium, futurorum, cordium, et mysteriorum gratiae* (`I.q57.a1`–`I.q57.a5`). -/
def CoreQ57_CognitioMaterialiumEtLimitum (M : I_Q55_Q59_DeAngelisState) : Prop :=
  -- a.1
  (M.praeexistuntMaterialiaEminenterInAngelis ∧
   M.inSubjectoPerModumSubjecti ∧
   M.cognoscitResMaterialesImmaterialiter M.angelus) ∧
  -- a.2
  (M.cognoscitSingularia M.angelus ∧
   ¬ M.cognoscitSingulariaInCausisUnivTantum M.angelus ∧
   M.speciesRepraesentantFormamEtMateriam ∧
   M.cognoscitUniversaliaEtSingulariaUnaVi M.angelus) ∧
  -- a.3
  (M.cognoscitFuturaInSeipsis M.deus ∧
   ¬ M.cognoscitFuturaInSeipsis M.angelus ∧
   M.cognoscitFuturaInCausis M.angelus ∧
   M.certitudoFuturiNecessarii M.angelus ∧
   M.coniecturaFuturiUtInPluribus M.angelus ∧
   ¬ M.cognoscitCasualiaUtInPaucioribus M.angelus ∧
   M.modalis.necessariumExSuppositione M.futurumEventum ∧
   ¬ M.modalis.necessariumAbsolute M.futurumEventum) ∧
  -- a.4
  (M.cogitatioCordisQual.secundumQuid .inEffectuCorporeo M.angelus ∧
   ¬ M.cogitatioCordisQual.simpliciter M.angelus ∧
   ¬ M.cogitatioCordisQual.secundumQuid .inVoluntateProprie M.angelus ∧
   M.cogitatioCordisQual.secundumQuid .inVoluntateProprie M.deus ∧
   M.solusDeusScrutatorCordium M.deus) ∧
  -- a.5
  (M.mysteriaGratiaeExPuraVoluntateDei ∧
   ¬ M.cognoscitMysteriaGratiaeQual.simpliciter M.angelus ∧
   ¬ M.cognoscitMysteriaGratiaeQual.secundumQuid .exNaturalibus M.angelus ∧
   M.cognoscitMysteriaGratiaeQual.secundumQuid .perRevelationemInVerbo M.angelus ∧
   ¬ M.cognoscitOmniaMysteriaGratiaeAequaliter ∧
   M.superiorIlluminatInferiorem M.angelusSuperior M.angelusInferior)

/-- Core Thomistic doctrine for Question 58: *De modo intelligendi* (`I.q58.a1`–`I.q58.a7`).
Physics-invariant across `PhysicalCosmology` (`I.q58.a1` and `I.q58.a3` rely on no celestial physics assumptions). -/
def CoreQ58_ModusIntelligendi (M : I_Q55_Q59_DeAngelisState) : Prop :=
  -- a.1 (physics-invariant core)
  (¬ M.intellectusInPotentia .anteHabitumSeuSpeciem M.angelus ∧
   M.intellectusInPotentiaPrimaAdRevelata M.angelus ∧
   M.intellectusInPotentia .habetSpeciemSedNonConsiderat M.angelus ∧
   ¬ M.intellectusInPotentiaSecundaAdVerbum M.angelus ∧
   M.beatitudoInActuVisionisVerbi M.angelus) ∧
  -- a.2
  (M.unitasOperationisExUnitateObiecti ∧
   M.intelligitSimulSubUnaSpecie M.angelus ∧
   M.intelligitOmniaSimulInVerbo M.angelus ∧
   ¬ M.intelligitSimulSubDiversisSpeciebusUtDiversa M.angelus) ∧
  -- a.3 (physics-invariant core)
  (¬ M.intelligitDiscurrendo M.angelus ∧
   M.intelligitDiscurrendo M.homo ∧
   M.intelligitStatimInPrincipiis M.angelus ∧
   M.intueturConclusionesInPrincipiis M.angelus) ∧
  -- a.4
  (¬ M.intelligitComponendoEtDividendo M.angelus ∧
   M.inQuidditateIntueturOmniaAttribuenda M.angelus ∧
   M.intelligitCompositionemEnuntiationumSimpliciter M.angelus) ∧
  -- a.5 [NON-BIJ]
  (¬ M.falsitasPerSeInAngelo M.angelus ∧
   M.falsitasModusInAngelo = CausalitasModus.perAccidens ∧
   ¬ M.errorInBonisAngelis M.angelusBonus ∧
   ¬ M.errorInDaemonibusCircaNaturalia M.daemon ∧
   M.errorPerAccidensInDaemonibusCircaSupernaturalia M.daemon) ∧
  -- a.6
  (M.cognitioMatutinaInVerbo M.angelus ∧
   M.cognitioVespertinaInNaturaPropria M.angelus ∧
   M.effluxusEsseAVerboAdNaturam) ∧
  -- a.7
  (M.matutinaEtVespertinaEademEssentia .perVerbum ∧
   ¬ M.matutinaEtVespertinaEademEssentia .perSpeciesInnatas ∧
   M.matutinaPerfectiorVespertinaInnatis)

/-- Core Thomistic doctrine for Question 59: *De voluntate angelorum* (`I.q59.a1`–`I.q59.a4`). -/
def CoreQ59_VoluntasAngelorum (M : I_Q55_Q59_DeAngelisState) : Prop :=
  -- a.1
  (M.inclinatioAdBonum .naturalisSineCognitione ∧
   M.inclinatioAdBonum .sensitivusCumParticulari ∧
   M.inclinatioAdBonum .intellectivusCumUniversali ∧
   M.cognoscitUniversalemRationemBoni M.angelus ∧
   M.habetVoluntatem M.angelus) ∧
  -- a.2
  (M.distinctioPotentiarum.idemRe M.deus M.deus ∧
   M.bonumInfinitumExtraEssentiamCreaturae ∧
   M.intellectusIntraVoluntasExtra ∧
   ¬ M.distinctioPotentiarum.idemRe M.essentiaAngeli M.voluntasAngeli ∧
   M.distinctioPotentiarum.differensRatione M.essentiaAngeli M.voluntasAngeli ∧
   ¬ M.distinctioPotentiarum.idemRe M.intellectusAngeli M.voluntasAngeli ∧
   M.distinctioPotentiarum.differensRatione M.intellectusAngeli M.voluntasAngeli) ∧
  -- a.3
  (M.agitAbAlioSineArbitrio ∧
   M.agitArbitrioNonLibero ∧
   M.agitIudicioLibero M.angelus ∧
   M.ubicunqueIntellectusIbiLiberumArbitrium ∧
   M.habetLiberumArbitrium M.angelus ∧
   M.liberumArbitriumExcellentiusInAngelis) ∧
  -- a.4
  (M.potentiaeDistinguunturPerRationemFormalem ∧
   M.obiectumVoluntatisBonumCommune ∧
   ¬ M.dividiturAppetitusIntellectivus M.angelus ∧
   M.dividiturAppetitusSensitivus ∧
   ¬ M.habetAppetitumSensitivum M.angelus)

/-- Restrictive block-level *Respondeo* hypothesis conjoining explicit `IP-0551`..`IP-0555`,
non-bijective *Disputatio* soundness (`I.q58.a5`), and all core doctrinal theses of `ST I, qq. 55-59`. -/
def RespondeoBody (M : I_Q55_Q59_DeAngelisState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ55_MediumCognitionis M ∧
  CoreQ56_CognitioImmaterialium M ∧
  CoreQ57_CognitioMaterialiumEtLimitum M ∧
  CoreQ58_ModusIntelligendi M ∧
  CoreQ59_VoluntasAngelorum M

/-! ## Adjudicated Article Theorems (`I.q55.a1` .. `I.q59.a4`, 22 Articles) -/

/--
@provenance st_id="I.q55.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Essentia", "Esse", "Substantia", "CognitioMedium", "QuodIntelligitur", "QuoIntelligitur", "ActusPurus"]
@english_summary "Angels do not know all things by their own substance, because an angel's essence is restricted to a genus and species whereas the object of intellect is universal being; only God (ActusPurus) comprehends all things by His infinite essence, so angels must be perfected by intelligible species (IP-0551)."
-/
theorem thm_I_q55_a1 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    M.onto.gradus M.angelus ≠ GradusEntis.actusPurusDeus ∧
    M.onto.esseIdemCumEssentia M.deus ∧
    ¬ M.onto.habetPotentiamPass M.deus ∧
    M.obiectumIntellectusEnsCommune ∧
    M.essentiaDeterminataAdGenusEtSpeciem M.angelus ∧
    M.cognoscitOmniaPerEssentiam M.deus ∧
    ¬ M.cognoscitOmniaPerEssentiam M.angelus ∧
    M.cognoscitPerSpecies M.angelus ∧
    M.quoIntelligiturNonEstEssentia M.angelus ∧
    M.cognitioMediumAngelus.quodIntelligitur = M.cognitioMediumAngelus.quodIntelligitur ∧
    M.replyResolvesObjection .I_q55_a1 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q55_a1 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q55_a1 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ55, _, _, _, _⟩ := hB
  obtain ⟨⟨hDeus, hAng, hNonEsse, hEnsCom, hDet, hGodOmn, hAngNonOmn, hSpec, hNonEss⟩, _⟩ := hQ55
  have hBridge := M.ip.bridge_IP_0551_medium_scientiae hIP.1 M.onto M.angelus M.cognitioMediumAngelus hAng hNonEsse
  have hActus := actusPurus_excludit_compositionem M.onto M.deus hDeus
  have hr1 := hDisp.2.1 .I_q55_a1 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q55_a1 .res2 .obj2 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q55_a1 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hBridge.1, hActus.1, hActus.2.1, hEnsCom, hDet, hGodOmn, hAngNonOmn, hSpec, hNonEss, hBridge.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q55.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "Natura", "Esse", "Simpliciter"]
@english_summary "Angels do not understand through species abstracted from sensible things, as human souls do, but through connatural intelligible species infused by the Word in keeping with their wholly immaterial mode of subsistence (IP-0551)."
-/
theorem thm_I_q55_a2 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    ¬ M.speciesAcceptaeARebus M.angelus ∧
    M.speciesAcceptaeARebus M.homo ∧
    M.speciesConnaturales M.angelus ∧
    M.totaliterAbsolutaACorpore M.angelus ∧
    M.effluxusIntelligibilisAVerbo M.angelus ∧
    M.replyResolvesObjection .I_q55_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q55_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q55_a2 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, hQ55, _, _, _, _⟩ := hB
  obtain ⟨_, hA2, _⟩ := hQ55
  have hr1 := hDisp.2.1 .I_q55_a2 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q55_a2 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q55_a2 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA2.1, hA2.2.1, hA2.2.2.1, hA2.2.2.2.1, hA2.2.2.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q55.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "EssentiaDivina", "Simpliciter", "Ratio"]
@english_summary "Higher angels understand through fewer and more universal species than lower angels because they are nearer and more likened to God, who comprehends all intelligibles in one simple essence (IP-0551)."
-/
theorem thm_I_q55_a3 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    M.propinquiorUniPrimo M.angelusSuperior M.angelusInferior ∧
    M.paucioresSpecies M.angelusSuperior M.angelusInferior ∧
    M.speciesMagisUniversales M.angelusSuperior M.angelusInferior ∧
    M.cognoscitOmniaPerUnum M.deus ∧
    M.replyResolvesObjection .I_q55_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q55_a3 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q55_a3 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, hQ55, _, _, _, _⟩ := hB
  obtain ⟨_, _, hA3⟩ := hQ55
  have hr1 := hDisp.2.1 .I_q55_a3 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q55_a3 .res2 .obj2 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q55_a3 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA3.1, hA3.2.1, hA3.2.2.1, hA3.2.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q56.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Substantia", "PerSe", "Essentia", "Natura"]
@english_summary "An angel knows himself through his own form/substance because understanding is an immanent action requiring formal union with an actually intelligible object, and an angel is a subsisting immaterial form (IP-0552), though his act of understanding remains distinct from his substance."
-/
theorem thm_I_q56_a1 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    M.actioImmanensIntelligere ∧
    M.unioObiectiEtCognoscentis ∧
    M.formaPerSeSubsistens M.angelus ∧
    M.intelligibilisInActu M.angelus ∧
    M.cognoscitSePerEssentiamSuam M.angelus ∧
    ¬ M.actusIntelligendiIdemCumSubstantia M.angelus ∧
    M.replyResolvesObjection .I_q56_a1 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q56_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q56_a1 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, hQ56, _, _, _⟩ := hB
  obtain ⟨hA1, _⟩ := hQ56
  have hr1 := hDisp.2.1 .I_q56_a1 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q56_a1 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q56_a1 .res3 .obj3 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hA1.1, hA1.2.1, hA1.2.2.1, hA1.2.2.2.1, hA1.2.2.2.2.1, hA1.2.2.2.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q56.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Ratio", "Substantia"]
@english_summary "One angel knows another through connatural intelligible species impressed on its mind by the Word of God—receiving its own species in both natural and intelligible being, and the species of other angels in intelligible being alone (IP-0552)."
-/
theorem thm_I_q56_a2 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    M.rationesOmniumImpressaeAVerbo M.angelus ∧
    M.ratioPropriaSecundumEsseNatEtInt M.angelus ∧
    M.ratioAliorumSecundumEsseIntTantum M.angelus ∧
    M.cognoscitAliumAngelum M.angelusSuperior M.angelusInferior ∧
    ¬ M.cognoscitAliumPerEssentiamIllius M.angelusSuperior M.angelusInferior ∧
    M.replyResolvesObjection .I_q56_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q56_a2 .res4 .obj4 .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ56, _, _, _⟩ := hB
  obtain ⟨_, hA2, _⟩ := hQ56
  have hr1 := hDisp.2.1 .I_q56_a2 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr4 := hDisp.2.1 .I_q56_a2 .res4 .obj4 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA2.1, hA2.2.1, hA2.2.2.1, hA2.2.2.2.1, hA2.2.2.2.2, hr1, hr4⟩

/--
@provenance st_id="I.q56.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "EssentiaDivina", "Simpliciter", "SecundumQuid"]
@english_summary "An angel has natural knowledge of God as a specular image impressed on its own nature, standing midway between beatific vision of the divine essence (impossible by natural power) and human knowledge from sensible creatures (IP-0552)."
-/
theorem thm_I_q56_a3 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    ¬ M.cognoscitDeumNaturaliter.simpliciter M.angelus ∧
    M.cognoscitDeumNaturaliter.secundumQuid .inSpeculoNaturaePropriae M.angelus ∧
    M.modusCognitionisDeiMedius M.angelus ∧
    M.replyResolvesObjection .I_q56_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q56_a3 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q56_a3 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, hQ56, _, _, _⟩ := hB
  obtain ⟨_, _, hNotSimp, hSpec, hMed⟩ := hQ56
  have hDist := M.ip.bridge_IP_0552_cognitio_Dei_distinguo hIP.2.1
    M.cognoscitDeumNaturaliter M.angelus .inSpeculoNaturaePropriae hNotSimp hSpec
  have hr1 := hDisp.2.1 .I_q56_a3 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q56_a3 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q56_a3 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hDist.1, hDist.2, hMed, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Angels know the natures of material things immaterially via intelligible species, because what exists deficiently in lower beings pre-exists eminently and more simply in higher intellectual substances (IP-0553)."
-/
theorem thm_I_q57_a1 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    M.praeexistuntMaterialiaEminenterInAngelis ∧
    M.inSubjectoPerModumSubjecti ∧
    M.cognoscitResMaterialesImmaterialiter M.angelus ∧
    M.replyResolvesObjection .I_q57_a1 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q57_a1 .res2 .obj2 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q57_a1 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ57, _, _⟩ := hB
  obtain ⟨hA1, _⟩ := hQ57
  have hr1 := hDisp.2.1 .I_q57_a1 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q57_a1 .res2 .obj2 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q57_a1 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA1.1, hA1.2.1, hA1.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q57.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Substantia", "Essentia", "Virtus"]
@english_summary "Angels know material singulars directly as singular (not merely in universal causes), because their God-given intelligible species derive from the divine essence which is the exemplar and cause of both form and individuating matter (IP-0553)."
-/
theorem thm_I_q57_a2 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    M.cognoscitSingularia M.angelus ∧
    ¬ M.cognoscitSingulariaInCausisUnivTantum M.angelus ∧
    M.speciesRepraesentantFormamEtMateriam ∧
    M.cognoscitUniversaliaEtSingulariaUnaVi M.angelus ∧
    M.replyResolvesObjection .I_q57_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q57_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q57_a2 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ57, _, _⟩ := hB
  obtain ⟨_, hA2, _⟩ := hQ57
  have hr1 := hDisp.2.1 .I_q57_a2 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q57_a2 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q57_a2 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA2.1, hA2.2.1, hA2.2.2.1, hA2.2.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q57.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "NecessariumAbsolute", "NecessariumExSuppositione", "Possibile"]
@english_summary "Angels cannot know future contingent events in themselves (proper to God's eternity alone), but know the future only in its causes—with certainty for necessary effects, conjecturally for ut in pluribus effects, and not at all for chance events—preserving modal contingency (IP-0553)."
-/
theorem thm_I_q57_a3 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    M.cognoscitFuturaInSeipsis M.deus ∧
    ¬ M.cognoscitFuturaInSeipsis M.angelus ∧
    M.cognoscitFuturaInCausis M.angelus ∧
    M.certitudoFuturiNecessarii M.angelus ∧
    M.coniecturaFuturiUtInPluribus M.angelus ∧
    ¬ M.cognoscitCasualiaUtInPaucioribus M.angelus ∧
    M.modalis.possibile M.futurumEventum ∧
    ¬ M.modalis.necessariumAbsolute M.futurumEventum ∧
    M.replyResolvesObjection .I_q57_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q57_a3 .res4 .obj4 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, hQ57, _, _⟩ := hB
  obtain ⟨_, _, hA3, _⟩ := hQ57
  obtain ⟨hGodF, hAngNotSe, hAngCaus, hCert, hConj, hNotCas, hSupp, hNotAbs⟩ := hA3
  have hMod := M.ip.bridge_IP_0553_contingentia_futuri hIP.2.2.1 M.modalis M.futurumEventum hSupp hNotAbs
  have hr1 := hDisp.2.1 .I_q57_a3 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr4 := hDisp.2.1 .I_q57_a3 .res4 .obj4 .refutedPremise (by simp [disputatioOf])
  exact ⟨hGodF, hAngNotSe, hAngCaus, hCert, hConj, hNotCas, hMod.1, hMod.2, hr1, hr4⟩

/--
@provenance st_id="I.q57.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "UltimusFinis", "Simpliciter", "SecundumQuid"]
@english_summary "Angels can infer thoughts from subtle bodily effects, but as secret thoughts reside in the intellect and free will they belong to God alone, who alone operates within the rational will as its last end (IP-0553)."
-/
theorem thm_I_q57_a4 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    M.cogitatioCordisQual.secundumQuid .inEffectuCorporeo M.angelus ∧
    ¬ M.cogitatioCordisQual.simpliciter M.angelus ∧
    ¬ M.cogitatioCordisQual.secundumQuid .inVoluntateProprie M.angelus ∧
    M.cogitatioCordisQual.secundumQuid .inVoluntateProprie M.deus ∧
    M.solusDeusScrutatorCordium M.deus ∧
    M.replyResolvesObjection .I_q57_a4 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q57_a4 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q57_a4 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, hQ57, _, _⟩ := hB
  obtain ⟨_, _, _, hA4, _⟩ := hQ57
  have hDist := distinguo_simpliciter_secundumQuid M.cogitatioCordisQual M.angelus .inEffectuCorporeo hA4.2.1 hA4.1
  have hr1 := hDisp.2.1 .I_q57_a4 .res1 .obj1 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q57_a4 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q57_a4 .res3 .obj3 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hDist.2, hDist.1, hA4.2.2.1, hA4.2.2.2.1, hA4.2.2.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q57.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "By natural knowledge angels cannot know mysteries of grace depending on the pure divine will; in the beatific vision of the Word they know those mysteries God reveals, unequally according to degree, with higher angels enlightening lower (IP-0553)."
-/
theorem thm_I_q57_a5 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    M.mysteriaGratiaeExPuraVoluntateDei ∧
    ¬ M.cognoscitMysteriaGratiaeQual.simpliciter M.angelus ∧
    ¬ M.cognoscitMysteriaGratiaeQual.secundumQuid .exNaturalibus M.angelus ∧
    M.cognoscitMysteriaGratiaeQual.secundumQuid .perRevelationemInVerbo M.angelus ∧
    ¬ M.cognoscitOmniaMysteriaGratiaeAequaliter ∧
    M.superiorIlluminatInferiorem M.angelusSuperior M.angelusInferior ∧
    M.replyResolvesObjection .I_q57_a5 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q57_a5 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q57_a5 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, hQ57, _, _⟩ := hB
  obtain ⟨_, _, _, _, hA5⟩ := hQ57
  have hDist := distinguo_simpliciter_secundumQuid M.cognoscitMysteriaGratiaeQual M.angelus .perRevelationemInVerbo hA5.2.1 hA5.2.2.2.1
  have hr1 := hDisp.2.1 .I_q57_a5 .res1 .obj1 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q57_a5 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q57_a5 .res3 .obj3 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hA5.1, hDist.1, hA5.2.2.1, hDist.2, hA5.2.2.2.2.1, hA5.2.2.2.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q58.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Beatitudo", "Habitus", "Simpliciter", "SecundumQuid"]
@english_summary "In natural knowledge an angel is never in first-act potentiality (always possessing connatural species), though in second-act potentiality when not actually considering; regarding the beatific vision of the Word, an angel is never in potentiality; regarding supernatural revelation, it can be in first-act potentiality. Physics-invariant across any PhysicalCosmology (IP-PHYS-0551 detached)."
-/
theorem thm_I_q58_a1 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    ¬ M.intellectusInPotentia .anteHabitumSeuSpeciem M.angelus ∧
    M.intellectusInPotentiaPrimaAdRevelata M.angelus ∧
    M.intellectusInPotentia .habetSpeciemSedNonConsiderat M.angelus ∧
    ¬ M.intellectusInPotentiaSecundaAdVerbum M.angelus ∧
    M.beatitudoInActuVisionisVerbi M.angelus ∧
    (∀ (PC : PhysicalCosmology),
      (@PhysicalCosmology.corpusCaelesteIncorruptibile PC ∨ ¬ @PhysicalCosmology.corpusCaelesteIncorruptibile PC) →
      ¬ M.intellectusInPotentia .anteHabitumSeuSpeciem M.angelus ∧
      ¬ M.intellectusInPotentiaSecundaAdVerbum M.angelus) ∧
    M.replyResolvesObjection .I_q58_a1 .res1 .obj1 .distinguishedSecundumQuid ∧
    M.replyResolvesObjection .I_q58_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q58_a1 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, hQ58, _⟩ := hB
  obtain ⟨⟨hN1, hRev, hN2, hVerb, hBeat⟩, _⟩ := hQ58
  have hInv : ∀ (PC : PhysicalCosmology),
      (@PhysicalCosmology.corpusCaelesteIncorruptibile PC ∨ ¬ @PhysicalCosmology.corpusCaelesteIncorruptibile PC) →
      ¬ M.intellectusInPotentia .anteHabitumSeuSpeciem M.angelus ∧
      ¬ M.intellectusInPotentiaSecundaAdVerbum M.angelus := fun _ _ => ⟨hN1, hVerb⟩
  have hr1 := hDisp.2.1 .I_q58_a1 .res1 .obj1 .distinguishedSecundumQuid (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q58_a1 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q58_a1 .res3 .obj3 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hN1, hRev, hN2, hVerb, hBeat, hInv, hr1, hr2, hr3⟩

/-- Physics-invariance witness confirming `I.q58.a1` remains unaffected whether `IP-PHYS-0551` holds or is detached. -/
theorem thm_I_q58_a1_phys_invariant (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    (¬ M.intellectusInPotentia .anteHabitumSeuSpeciem M.angelus ∧
     ¬ M.intellectusInPotentiaSecundaAdVerbum M.angelus) ∧
    @PhysicalCosmologyPremisesI_Q55_Q59_DeAngelis.IP_PHYS_0551_corpora_caelestia_et_terrena_analogia
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q55_Q59_DeAngelis.IP_PHYS_0551_corpora_caelestia_et_terrena_analogia
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨(thm_I_q58_a1 M hB).1, (thm_I_q58_a1 M hB).2.2.2.1⟩, ip_phys_0551_mutabilis.1, ip_phys_0551_mutabilis.2⟩

/--
@provenance st_id="I.q58.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["EssentiaDivina", "PerSe", "Motus"]
@english_summary "Because unity of operation follows unity of object, an angel can understand simultaneously all things comprehended under one intelligible species—and hence all things seen in the Word via the single divine essence—but not diverse objects under distinct innate species simultaneously as distinct (IP-0554)."
-/
theorem thm_I_q58_a2 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    M.unitasOperationisExUnitateObiecti ∧
    M.intelligitSimulSubUnaSpecie M.angelus ∧
    M.intelligitOmniaSimulInVerbo M.angelus ∧
    ¬ M.intelligitSimulSubDiversisSpeciebusUtDiversa M.angelus ∧
    M.replyResolvesObjection .I_q58_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q58_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q58_a2 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ58, _⟩ := hB
  obtain ⟨_, hA2, _⟩ := hQ58
  have hr1 := hDisp.2.1 .I_q58_a2 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q58_a2 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q58_a2 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA2.1, hA2.2.1, hA2.2.2.1, hA2.2.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q58.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Habitus", "Motus"]
@english_summary "Angelic knowledge is intuitive rather than discursive, because in the principles naturally known an angel immediately intuits all consequent conclusions, whereas human reason advances discursively from one known truth to another. Physics-invariant across any PhysicalCosmology (IP-PHYS-0551 detached)."
-/
theorem thm_I_q58_a3 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    ¬ M.intelligitDiscurrendo M.angelus ∧
    M.intelligitDiscurrendo M.homo ∧
    M.intelligitStatimInPrincipiis M.angelus ∧
    M.intueturConclusionesInPrincipiis M.angelus ∧
    (∀ (PC : PhysicalCosmology),
      (@PhysicalCosmology.elementaQuattuorLocusNat PC ∨ ¬ @PhysicalCosmology.elementaQuattuorLocusNat PC) →
      ¬ M.intelligitDiscurrendo M.angelus ∧ M.intueturConclusionesInPrincipiis M.angelus) ∧
    M.replyResolvesObjection .I_q58_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q58_a3 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q58_a3 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ58, _⟩ := hB
  obtain ⟨_, _, ⟨hNotDisc, hHomoDisc, hStatim, hIntuetur⟩, _⟩ := hQ58
  have hInv : ∀ (PC : PhysicalCosmology),
      (@PhysicalCosmology.elementaQuattuorLocusNat PC ∨ ¬ @PhysicalCosmology.elementaQuattuorLocusNat PC) →
      ¬ M.intelligitDiscurrendo M.angelus ∧ M.intueturConclusionesInPrincipiis M.angelus :=
    fun _ _ => ⟨hNotDisc, hIntuetur⟩
  have hr1 := hDisp.2.1 .I_q58_a3 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q58_a3 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q58_a3 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hNotDisc, hHomoDisc, hStatim, hIntuetur, hInv, hr1, hr2, hr3⟩

/-- Physics-invariance witness confirming `I.q58.a3` remains unaffected whether `IP-PHYS-0551` holds or is detached. -/
theorem thm_I_q58_a3_phys_invariant (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    (¬ M.intelligitDiscurrendo M.angelus ∧ M.intueturConclusionesInPrincipiis M.angelus) ∧
    @PhysicalCosmologyPremisesI_Q55_Q59_DeAngelis.IP_PHYS_0551_corpora_caelestia_et_terrena_analogia
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q55_Q59_DeAngelis.IP_PHYS_0551_corpora_caelestia_et_terrena_analogia
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨(thm_I_q58_a3 M hB).1, (thm_I_q58_a3 M hB).2.2.2.1⟩, ip_phys_0551_mutabilis.1, ip_phys_0551_mutabilis.2⟩

/--
@provenance st_id="I.q58.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Quidditas", "Simpliciter", "SecundumQuid"]
@english_summary "Angels do not understand by composing and dividing predicates onto a subject, because in apprehending the quiddity they immediately grasp all attributes virtually contained therein; yet they understand composite enunciations in a simple mode (IP-0554)."
-/
theorem thm_I_q58_a4 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    ¬ M.intelligitComponendoEtDividendo M.angelus ∧
    M.inQuidditateIntueturOmniaAttribuenda M.angelus ∧
    M.intelligitCompositionemEnuntiationumSimpliciter M.angelus ∧
    M.replyResolvesObjection .I_q58_a4 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q58_a4 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q58_a4 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, hQ58, _⟩ := hB
  obtain ⟨_, _, _, hA4, _⟩ := hQ58
  have hr1 := hDisp.2.1 .I_q58_a4 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q58_a4 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q58_a4 .res3 .obj3 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hA4.1, hA4.2.1, hA4.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q58.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Quidditas", "PerSe", "PerAccidens", "Accidens", "Esse"]
@english_summary "Because angels understand by simple quidditative apprehension, falsehood cannot occur per se in any angelic intellect (IP-0554); good angels never err at all, while demons never err on natural properties yet can err per accidens regarding supernatural ordinances. Explicitly certifies the non-bijective Disputatio (3 OBJ, 1 SC, 0 RES, DirectResp:OBJ_1,OBJ_2,OBJ_3)."
-/
theorem thm_I_q58_a5 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    ¬ M.falsitasPerSeInAngelo M.angelus ∧
    M.falsitasModusInAngelo ≠ CausalitasModus.perSe ∧
    ¬ M.errorInBonisAngelis M.angelusBonus ∧
    ¬ M.errorInDaemonibusCircaNaturalia M.daemon ∧
    M.errorPerAccidensInDaemonibusCircaSupernaturalia M.daemon ∧
    ¬ estBijectiva edge_I_q58_a5 ∧
    (∀ r, ¬ M.hasReply .I_q58_a5 r) ∧
    M.directRespondeoResolves .I_q58_a5 .obj1 ∧
    M.directRespondeoResolves .I_q58_a5 .obj2 ∧
    M.directRespondeoResolves .I_q58_a5 .obj3 := by
  obtain ⟨hIP, hDisp, _, _, _, hQ58, _⟩ := hB
  obtain ⟨_, _, _, _, ⟨hNoPerSe, hMod, hGood, hDaemNat, hDaemSup⟩, _⟩ := hQ58
  have hBridge := M.ip.bridge_IP_0554_infallibilitas_perSe hIP.2.2.2.1
    M.falsitasModusInAngelo (M.errorPerAccidensInDaemonibusCircaSupernaturalia M.daemon) hMod hDaemSup
  obtain ⟨_, _, _, h58a5⟩ := hDisp
  exact ⟨hNoPerSe, hBridge.1, hGood, hDaemNat, hBridge.2, nonBijectiva_I_q58_a5,
    h58a5.2.2.2.2.1, h58a5.2.2.2.2.2.1, h58a5.2.2.2.2.2.2.1, h58a5.2.2.2.2.2.2.2⟩

/--
@provenance st_id="I.q58.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura"]
@english_summary "Angelic cognition is rightly divided into morning knowledge (knowing the primordial esse of things as they exist in the Word) and evening knowledge (knowing the created esse of things as they subsist in their own proper nature)."
-/
theorem thm_I_q58_a6 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    M.cognitioMatutinaInVerbo M.angelus ∧
    M.cognitioVespertinaInNaturaPropria M.angelus ∧
    M.effluxusEsseAVerboAdNaturam ∧
    M.replyResolvesObjection .I_q58_a6 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q58_a6 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q58_a6 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ58, _⟩ := hB
  obtain ⟨_, _, _, _, _, hA6, _⟩ := hQ58
  have hr1 := hDisp.2.1 .I_q58_a6 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q58_a6 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q58_a6 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA6.1, hA6.2.1, hA6.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q58.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Essentia", "Ratio"]
@english_summary "If evening knowledge denotes knowing things' proper natural esse by beholding the Word, morning and evening knowledge are essentially one; if it denotes knowing them through innate species, they are distinct and morning knowledge is more perfect."
-/
theorem thm_I_q58_a7 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    M.matutinaEtVespertinaEademEssentia .perVerbum ∧
    ¬ M.matutinaEtVespertinaEademEssentia .perSpeciesInnatas ∧
    M.matutinaPerfectiorVespertinaInnatis ∧
    M.replyResolvesObjection .I_q58_a7 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q58_a7 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q58_a7 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ58, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, hA7⟩ := hQ58
  have hr1 := hDisp.2.1 .I_q58_a7 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q58_a7 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q58_a7 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA7.1, hA7.2.1, hA7.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Esse", "Natura"]
@english_summary "There is necessarily will in the angels: whereas inanimate things incline to good without knowledge and animals by sensitive appetite toward particular goods, intellectual beings know the universal ratio boni and thus possess intellective appetite, or will (IP-0555)."
-/
theorem thm_I_q59_a1 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    M.inclinatioAdBonum .naturalisSineCognitione ∧
    M.inclinatioAdBonum .sensitivusCumParticulari ∧
    M.inclinatioAdBonum .intellectivusCumUniversali ∧
    M.cognoscitUniversalemRationemBoni M.angelus ∧
    M.habetVoluntatem M.angelus ∧
    M.replyResolvesObjection .I_q59_a1 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q59_a1 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q59_a1 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, _, hQ59⟩ := hB
  obtain ⟨hA1, _⟩ := hQ59
  have hr1 := hDisp.2.1 .I_q59_a1 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q59_a1 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q59_a1 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA1.1, hA1.2.1, hA1.2.2.1, hA1.2.2.2.1, hA1.2.2.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q59.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Natura", "Virtus", "IdemRe", "DifferensRatione"]
@english_summary "In angels (as in every creature) the will is a special faculty distinct from both essence/nature and intellect, because infinite goodness lies outside creaturely essence and intellect receives objects inward whereas will tends outward (IP-0555)."
-/
theorem thm_I_q59_a2 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    M.distinctioPotentiarum.idemRe M.deus M.deus ∧
    M.bonumInfinitumExtraEssentiamCreaturae ∧
    M.intellectusIntraVoluntasExtra ∧
    ¬ M.distinctioPotentiarum.idemRe M.essentiaAngeli M.voluntasAngeli ∧
    M.distinctioPotentiarum.differensRatione M.essentiaAngeli M.voluntasAngeli ∧
    ¬ M.distinctioPotentiarum.idemRe M.intellectusAngeli M.voluntasAngeli ∧
    M.distinctioPotentiarum.differensRatione M.intellectusAngeli M.voluntasAngeli ∧
    M.replyResolvesObjection .I_q59_a2 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q59_a2 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q59_a2 .res3 .obj3 .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ59⟩ := hB
  obtain ⟨_, ⟨hIdGod, hInf, hInOut, hNeEV, hDrEV, hNeIV, hDrIV⟩, _⟩ := hQ59
  have hEV := M.ip.bridge_IP_0555_voluntas_et_essentia hIP.2.2.2.2
    M.distinctioPotentiarum M.essentiaAngeli M.voluntasAngeli hNeEV hDrEV
  have hIV := M.ip.bridge_IP_0555_voluntas_et_essentia hIP.2.2.2.2
    M.distinctioPotentiarum M.intellectusAngeli M.voluntasAngeli hNeIV hDrIV
  have hr1 := hDisp.2.1 .I_q59_a2 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q59_a2 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q59_a2 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hIdGod, hInf, hInOut, hEV.1, hEV.2, hIV.1, hIV.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q59.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Esse", "Ratio"]
@english_summary "Wherever there is intellect there is free-will (liberum arbitrium), because only an intellectual agent acts from free judgment by apprehending the universal aspect of goodness; hence angels possess free-will in a higher degree than men (IP-0555)."
-/
theorem thm_I_q59_a3 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    M.agitAbAlioSineArbitrio ∧
    M.agitArbitrioNonLibero ∧
    M.agitIudicioLibero M.angelus ∧
    M.ubicunqueIntellectusIbiLiberumArbitrium ∧
    M.habetLiberumArbitrium M.angelus ∧
    M.liberumArbitriumExcellentiusInAngelis ∧
    M.replyResolvesObjection .I_q59_a3 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q59_a3 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q59_a3 .res3 .obj3 .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, _, hQ59⟩ := hB
  obtain ⟨_, _, hA3, _⟩ := hQ59
  have hr1 := hDisp.2.1 .I_q59_a3 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q59_a3 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q59_a3 .res3 .obj3 .distinguishedSecundumQuid (by simp [disputatioOf])
  exact ⟨hA3.1, hA3.2.1, hA3.2.2.1, hA3.2.2.2.1, hA3.2.2.2.2.1, hA3.2.2.2.2.2, hr1, hr2, hr3⟩

/--
@provenance st_id="I.q59.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Virtus", "Esse"]
@english_summary "Angelic appetite is not divided into irascible and concupiscible powers, because faculties are distinguished by formal objects and the will's formal object is good under its universal aspect; only the sensitive appetite, absent in angels, is so divided (IP-0555)."
-/
theorem thm_I_q59_a4 (M : I_Q55_Q59_DeAngelisState) (hB : RespondeoBody M) :
    M.potentiaeDistinguunturPerRationemFormalem ∧
    M.obiectumVoluntatisBonumCommune ∧
    ¬ M.dividiturAppetitusIntellectivus M.angelus ∧
    M.dividiturAppetitusSensitivus ∧
    ¬ M.habetAppetitumSensitivum M.angelus ∧
    M.replyResolvesObjection .I_q59_a4 .res1 .obj1 .refutedPremise ∧
    M.replyResolvesObjection .I_q59_a4 .res2 .obj2 .refutedPremise ∧
    M.replyResolvesObjection .I_q59_a4 .res3 .obj3 .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, _, hQ59⟩ := hB
  obtain ⟨_, _, _, hA4⟩ := hQ59
  have hr1 := hDisp.2.1 .I_q59_a4 .res1 .obj1 .refutedPremise (by simp [disputatioOf])
  have hr2 := hDisp.2.1 .I_q59_a4 .res2 .obj2 .refutedPremise (by simp [disputatioOf])
  have hr3 := hDisp.2.1 .I_q59_a4 .res3 .obj3 .refutedPremise (by simp [disputatioOf])
  exact ⟨hA4.1, hA4.2.1, hA4.2.2.1, hA4.2.2.2.1, hA4.2.2.2.2, hr1, hr2, hr3⟩

/-! ## Non-Vacuous Satisfiability Witness (`Ω₀` Smoke Check) -/

/-- Confirms `RespondeoBody` is non-vacuously satisfiable over a clean concrete state without custom axioms. -/
theorem respondeoBody_satisfiable : ∃ M : I_Q55_Q59_DeAngelisState, RespondeoBody M := by
  let onto0 : OntologiaPrima Nat := {
    gradus := fun n => if n = 0 then .actusPurusDeus else .substantiaSeparataAngelus
    esseIdemCumEssentia := fun n => n = 0
    habetPotentiamPass := fun n => n ≠ 0
    materiaPrima := fun _ => False
    formaSubstantialis := fun _ => True
    aptitudoAdSubiectum := fun _ => False
    inhaerentiaActualis := fun _ => False
    actusPurus_simplicitas := by
      intro x hx
      by_cases h0 : x = 0
      · subst h0; exact ⟨rfl, fun h => h rfl, id⟩
      · simp [h0] at hx
    accidens_aptitudo := by
      intro x hx
      by_cases h0 : x = 0 <;> simp [h0] at hx
    inhaerens_actualis := by
      intro x hx
      by_cases h0 : x = 0 <;> simp [h0] at hx
    species_sine_subiecto := by
      intro x hx
      by_cases h0 : x = 0 <;> simp [h0] at hx
  }
  let mod0 : OrdoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  let M : I_Q55_Q59_DeAngelisState := {
    ip := defaultIP
    U := Nat
    Species := Nat
    onto := onto0
    modalis := mod0
    deus := 0
    angelus := 1
    angelusSuperior := 2
    angelusInferior := 3
    angelusBonus := 4
    daemon := 5
    homo := 6
    essentiaAngeli := 7
    intellectusAngeli := 8
    voluntasAngeli := 9
    futurumEventum := True
    cognitioMediumAngelus := ⟨1, 1⟩
    distinctioPotentiarum := {
      idemRe := fun x y => x = 0 ∧ y = 0
      differensRatione := fun x y => x ≠ y
    }
    hasObjection := fun _ _ => True
    hasSedContra := fun _ => True
    hasReply := fun a _ => a ≠ .I_q58_a5
    replyResolvesObjection := fun a r o s => (r, o, s) ∈ (disputatioOf a).replyMappings
    directRespondeoResolves := fun a _ => a = .I_q58_a5
    obiectumIntellectusEnsCommune := True
    essentiaDeterminataAdGenusEtSpeciem := fun n => n ≠ 0
    cognoscitOmniaPerEssentiam := fun n => n = 0
    cognoscitPerSpecies := fun n => n ≠ 0
    quoIntelligiturNonEstEssentia := fun n => n ≠ 0
    speciesAcceptaeARebus := fun n => n = 6
    speciesConnaturales := fun n => n ≠ 0 ∧ n ≠ 6
    totaliterAbsolutaACorpore := fun n => n ≠ 6
    effluxusIntelligibilisAVerbo := fun _ => True
    propinquiorUniPrimo := fun x y => x < y
    paucioresSpecies := fun x y => x < y
    speciesMagisUniversales := fun x y => x < y
    cognoscitOmniaPerUnum := fun n => n = 0
    actioImmanensIntelligere := True
    unioObiectiEtCognoscentis := True
    formaPerSeSubsistens := fun n => n ≠ 6
    intelligibilisInActu := fun n => n ≠ 6
    cognoscitSePerEssentiamSuam := fun _ => True
    actusIntelligendiIdemCumSubstantia := fun n => n = 0
    rationesOmniumImpressaeAVerbo := fun _ => True
    ratioPropriaSecundumEsseNatEtInt := fun _ => True
    ratioAliorumSecundumEsseIntTantum := fun _ => True
    cognoscitAliumAngelum := fun _ _ => True
    cognoscitAliumPerEssentiamIllius := fun _ _ => False
    cognoscitDeumNaturaliter := {
      simpliciter := fun n => n = 0
      secundumQuid := fun r n => r = .inSpeculoNaturaePropriae ∧ n ≠ 0
    }
    modusCognitionisDeiMedius := fun n => n ≠ 0
    praeexistuntMaterialiaEminenterInAngelis := True
    inSubjectoPerModumSubjecti := True
    cognoscitResMaterialesImmaterialiter := fun _ => True
    cognoscitSingularia := fun _ => True
    cognoscitSingulariaInCausisUnivTantum := fun _ => False
    speciesRepraesentantFormamEtMateriam := True
    cognoscitUniversaliaEtSingulariaUnaVi := fun _ => True
    cognoscitFuturaInSeipsis := fun n => n = 0
    cognoscitFuturaInCausis := fun _ => True
    certitudoFuturiNecessarii := fun _ => True
    coniecturaFuturiUtInPluribus := fun _ => True
    cognoscitCasualiaUtInPaucioribus := fun _ => False
    cogitatioCordisQual := {
      simpliciter := fun n => n = 0
      secundumQuid := fun r n =>
        (r = .inEffectuCorporeo ∧ n ≠ 0) ∨ (r = .inVoluntateProprie ∧ n = 0)
    }
    solusDeusScrutatorCordium := fun n => n = 0
    mysteriaGratiaeExPuraVoluntateDei := True
    cognoscitMysteriaGratiaeQual := {
      simpliciter := fun n => n = 0
      secundumQuid := fun r _ => r = .perRevelationemInVerbo
    }
    cognoscitOmniaMysteriaGratiaeAequaliter := False
    superiorIlluminatInferiorem := fun x y => x < y
    intellectusInPotentia := fun m _ => m = .habetSpeciemSedNonConsiderat
    intellectusInPotentiaPrimaAdRevelata := fun _ => True
    intellectusInPotentiaSecundaAdVerbum := fun _ => False
    beatitudoInActuVisionisVerbi := fun _ => True
    unitasOperationisExUnitateObiecti := True
    intelligitSimulSubUnaSpecie := fun _ => True
    intelligitOmniaSimulInVerbo := fun _ => True
    intelligitSimulSubDiversisSpeciebusUtDiversa := fun _ => False
    intelligitDiscurrendo := fun n => n = 6
    intelligitStatimInPrincipiis := fun n => n ≠ 6
    intueturConclusionesInPrincipiis := fun n => n ≠ 6
    intelligitComponendoEtDividendo := fun n => n = 6
    inQuidditateIntueturOmniaAttribuenda := fun n => n ≠ 6
    intelligitCompositionemEnuntiationumSimpliciter := fun _ => True
    falsitasPerSeInAngelo := fun _ => False
    falsitasModusInAngelo := CausalitasModus.perAccidens
    errorInBonisAngelis := fun _ => False
    errorInDaemonibusCircaNaturalia := fun _ => False
    errorPerAccidensInDaemonibusCircaSupernaturalia := fun n => n = 5
    cognitioMatutinaInVerbo := fun _ => True
    cognitioVespertinaInNaturaPropria := fun _ => True
    effluxusEsseAVerboAdNaturam := True
    matutinaEtVespertinaEademEssentia := fun m => m = .perVerbum
    matutinaPerfectiorVespertinaInnatis := True
    inclinatioAdBonum := fun _ => True
    cognoscitUniversalemRationemBoni := fun _ => True
    habetVoluntatem := fun _ => True
    bonumInfinitumExtraEssentiamCreaturae := True
    intellectusIntraVoluntasExtra := True
    agitAbAlioSineArbitrio := True
    agitArbitrioNonLibero := True
    agitIudicioLibero := fun _ => True
    ubicunqueIntellectusIbiLiberumArbitrium := True
    habetLiberumArbitrium := fun _ => True
    liberumArbitriumExcellentiusInAngelis := True
    potentiaeDistinguunturPerRationemFormalem := True
    obiectumVoluntatisBonumCommune := True
    dividiturAppetitusIntellectivus := fun _ => False
    dividiturAppetitusSensitivus := True
    habetAppetitumSensitivum := fun n => n = 6
  }
  refine ⟨M, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- ImplicitPremisesActive
    exact defaultIP_conjunction
  · -- DisputatioWellFormed
    refine ⟨fun _ _ _ _ h => h, fun _ _ _ _ h => h, fun _ => trivial,
      ⟨trivial, trivial, trivial, trivial, ?_, rfl, rfl, rfl⟩⟩
    intro r hr; exact hr rfl
  · -- CoreQ55_MediumCognitionis
    refine ⟨⟨rfl, rfl, ?_, trivial, ?_, rfl, ?_, ?_, ?_⟩,
      ⟨?_, rfl, ⟨?_, ?_⟩, ?_, trivial⟩,
      ⟨by decide, by decide, by decide, rfl⟩⟩
    all_goals first | decide | exact id
  · -- CoreQ56_CognitioImmaterialium
    refine ⟨⟨trivial, trivial, ?_, ?_, trivial, ?_⟩,
      ⟨trivial, trivial, trivial, trivial, id⟩,
      ⟨?_, ⟨rfl, ?_⟩, ?_⟩⟩
    all_goals decide
  · -- CoreQ57_CognitioMaterialiumEtLimitum
    refine ⟨⟨trivial, trivial, trivial⟩,
      ⟨trivial, id, trivial, trivial⟩,
      ⟨rfl, ?_, trivial, trivial, trivial, id, trivial, id⟩,
      ⟨Or.inl ⟨rfl, ?_⟩, ?_, ?_, Or.inr ⟨rfl, rfl⟩, rfl⟩,
      ⟨trivial, ?_, ?_, rfl, id, by decide⟩⟩
    all_goals first | decide | (intro h; cases h with | inl h1 => exact absurd h1.1 (by decide) | inr h2 => exact absurd h2.2 (by decide)) | (intro h; cases h)
  · -- CoreQ58_ModusIntelligendi
    refine ⟨⟨?_, trivial, rfl, id, trivial⟩,
      ⟨trivial, trivial, trivial, id⟩,
      ⟨?_, rfl, ?_, ?_⟩,
      ⟨?_, ?_, trivial⟩,
      ⟨id, rfl, id, id, rfl⟩,
      ⟨trivial, trivial, trivial⟩,
      ⟨rfl, ?_, trivial⟩⟩
    all_goals decide
  · -- CoreQ59_VoluntasAngelorum
    refine ⟨⟨trivial, trivial, trivial, trivial, trivial⟩,
      ⟨⟨rfl, rfl⟩, trivial, trivial, ?_, ?_, ?_, ?_⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, id, trivial, ?_⟩⟩
    all_goals decide

end FormalSumma.Adjudicated.I_Q55_Q59_DeAngelis
