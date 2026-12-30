import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.ImplicitPremises.I_Q42_Q43_DeDeoTrino

/-!
@provenance st_id="I.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Essentia", "EssentiaDivina", "Esse", "Ratio", "Natura", "Paternitas", "Filiatio", "Virtus", "Consilium", "Imperium", "Spiratio", "Persona", "PersonaDivina", "Gratia", "Conveniens", "MissioDivina", "RelatioRealis", "RelatioOppositionis", "Simpliciter", "SecundumQuid"]
@english_summary "Adjudicated Stage 1b formalization of Summa Theologiae Prima Pars, Questions 42-43 (De Deo Trino, 14 articles): equality and likeness among the Divine Persons in co-eternity, order of nature without priority, greatness, mutual indwelling (perichoresis), and power (q. 42), together with divine mission—its fittingness, temporality, sanctifying grace, exclusion of the Father, invisible and visible missions, and sending by originating principle vs. common Trinity (q. 43). Imports FormalSumma.Kernel interfaces and explicit ImplicitPremisesI_Q42_Q43_DeDeoTrino (IP-0421..IP-0425), with explicit non-bijective Disputatio encoding for I.q43.a8."
-/

namespace FormalSumma.Adjudicated.I_Q42_Q43_DeDeoTrino

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q42_Q43_DeDeoTrino

/-! ## Auxiliary Structural & Many-to-Many Disputatio Types -/

/-- Canonical identifiers for all 14 articles in cluster `I_Q42_Q43_DeDeoTrino`. -/
inductive ArticulusCluster where
  | I_q42_a1 | I_q42_a2 | I_q42_a3 | I_q42_a4 | I_q42_a5 | I_q42_a6
  | I_q43_a1 | I_q43_a2 | I_q43_a3 | I_q43_a4 | I_q43_a5 | I_q43_a6 | I_q43_a7 | I_q43_a8
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q42_a1 => ⟨"I.q42.a1"⟩
  | .I_q42_a2 => ⟨"I.q42.a2"⟩
  | .I_q42_a3 => ⟨"I.q42.a3"⟩
  | .I_q42_a4 => ⟨"I.q42.a4"⟩
  | .I_q42_a5 => ⟨"I.q42.a5"⟩
  | .I_q42_a6 => ⟨"I.q42.a6"⟩
  | .I_q43_a1 => ⟨"I.q43.a1"⟩
  | .I_q43_a2 => ⟨"I.q43.a2"⟩
  | .I_q43_a3 => ⟨"I.q43.a3"⟩
  | .I_q43_a4 => ⟨"I.q43.a4"⟩
  | .I_q43_a5 => ⟨"I.q43.a5"⟩
  | .I_q43_a6 => ⟨"I.q43.a6"⟩
  | .I_q43_a7 => ⟨"I.q43.a7"⟩
  | .I_q43_a8 => ⟨"I.q43.a8"⟩

/-- Objection tags up to the maximum objection count in this cluster (6 in `I.q43.a7`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5 | obj6
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad sextum`) up to the maximum reply count in this cluster. -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4 | res5 | res6
  deriving DecidableEq, Repr

/-- Sed contra tags (each article in `I_Q42_Q43_DeDeoTrino` carries 1 `Sed contra`). -/
inductive SedContraTag where
  | sc1
  deriving DecidableEq, Repr

/-- Unified disputatio target node accommodating objections and `Sed contra` entries. -/
inductive DisputatioTarget where
  | obj (tag : ObjectionTag)
  | sc  (tag : SedContraTag)
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster disputatio map. -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  | directRespondeo
  deriving DecidableEq, Repr

/-- Pure data record describing the many-to-many disputatio structure of one article. -/
structure DisputatioSignature where
  articulus      : ArticulusCluster
  objectionCount : Nat
  sedContraCount : Nat
  replyCount     : Nat
  bijective      : Bool
  directRespObjs : List ObjectionTag
  replyMappings  : List (ReplyTag × DisputatioTarget × ResolutionMode)
  deriving DecidableEq, Repr

/-- Exact packet-grounded disputatio signature for each of the 14 articles in `I_Q42_Q43_DeDeoTrino`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q42_a1 => ⟨.I_q42_a1, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q42_a2 => ⟨.I_q42_a2, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q42_a3 => ⟨.I_q42_a3, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q42_a4 => ⟨.I_q42_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q42_a5 => ⟨.I_q42_a5, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q42_a6 => ⟨.I_q42_a6, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q43_a1 => ⟨.I_q43_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q43_a2 => ⟨.I_q43_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q43_a3 => ⟨.I_q43_a3, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q43_a4 => ⟨.I_q43_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q43_a5 => ⟨.I_q43_a5, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q43_a6 => ⟨.I_q43_a6, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q43_a7 => ⟨.I_q43_a7, 6, 1, 6, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise),
       (.res6, .obj .obj6, .refutedPremise)]⟩
  | .I_q43_a8 => ⟨.I_q43_a8, 3, 1, 0, false, [.obj1, .obj2, .obj3], []⟩

/-- Explicit non-bijective Disputatio signature for `I.q43.a8` (3 OBJ, 1 SC, 0 RES, direct Respondeo resolution). -/
def disputatio_I_q43_a8 : DisputatioSignature := disputatioOf .I_q43_a8

/-! ## Domain Vocabulary for Questions 42–43 -/

/-- Two kinds of quantity distinguished in `ST I, q. 42, a. 1 ad 1` and `a. 4`. -/
inductive ModusQuantitatis where
  | quantitasMolis
  | quantitasVirtutis
  deriving DecidableEq, Repr

/-- Respectus qualifying scriptural subordination texts (`ST I, q. 42, a. 1 ad 3`; `a. 6 ad 1`; `q. 43, a. 8`). -/
inductive RespectusSubordinationis where
  | secundumNaturamDivinam
  | secundumNaturamHumanam
  deriving DecidableEq, Repr

/-- Three creaturely causes by which a proceeding term can be posterior to its principle (`ST I, q. 42, a. 2`). -/
inductive CausaPosterioritatis where
  | electioTemporisVoluntaria
  | defectusPerfectionisNaturalis
  | actioSuccessivaCumMotu
  deriving DecidableEq, Repr

/-- Three respects of mutual Trinitarian indwelling / circumincession (`ST I, q. 42, a. 5`). -/
inductive AspectusInexistentiae where
  | secundumEssentiam
  | secundumRelationem
  | secundumOriginem
  deriving DecidableEq, Repr

/-- Three ways in which one may proceed from a sender (`ST I, q. 43, a. 1`). -/
inductive ModusProcessionisAdMittentem where
  | secundumImperium
  | secundumConsilium
  | secundumOriginem
  deriving DecidableEq, Repr

/-- Threefold classification of terms expressing divine origin (`ST I, q. 43, a. 2`). -/
inductive GenusTerminiOriginis where
  | solaHabitudoAdPrincipium
  | habitudoCumTerminoAeterno
  | habitudoCumTerminoTemporali
  deriving DecidableEq, Repr

/-- Modes of divine presence in creatures (`ST I, q. 43, a. 3`). -/
inductive ModusInessendiDei where
  | communisPerEssentiamPotentiamPraesentiam
  | specialisUtInTemploPerGratiam
  deriving DecidableEq, Repr

/-- Distinct roles of Son and Holy Spirit in visible missions (`ST I, q. 43, a. 7`). -/
inductive ModusMissionisVisibilis where
  | auctorSanctificationis
  | indiciumEtDonumSanctificationis
  deriving DecidableEq, Repr

/-- Dual signification of the sender in divine mission (`ST I, q. 43, a. 8`). -/
inductive AspectusMittentis where
  | principiumPersonaeMissae
  | principiumEffectusCreati
  deriving DecidableEq, Repr

/-! ## Canonical Carrier State (`I_Q42_Q43_DeDeoTrinoState`) -/

/--
@provenance st_id="I.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "PersonaDivina", "RelatioRealis", "MissioDivina", "Gratia", "Conveniens", "Simpliciter", "SecundumQuid"]
@english_summary "Open canonical state record for ST I, qq. 42-43 (14 articles). All substantive Thomistic theses are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ cleanly and flip individual fields to construct counterfeit-satisfiable OBJ-*/MUT-* mutants."
-/
structure I_Q42_Q43_DeDeoTrinoState where
  -- Explicit isolated bridge assumptions (IP-0421..IP-0425)
  ip                                          : ImplicitPremisesI_Q42_Q43_DeDeoTrino
  -- Core Kernel backbones
  EssentiaDivina                              : Type
  sysTrin                                     : SystemaTrinitarium EssentiaDivina
  ordoModalis                                 : OrdoModalis
  distinctioAeternitasOrdo                    : DistinctioReEtRatione Ratio
  OntologiaU                                  : Type
  ontologia                                   : OntologiaPrima OntologiaU
  deusActusPurus                              : OntologiaU
  subordinatioFilii                           : QualifiedPred PersonaDivina RespectusSubordinationis
  -- Many-to-many Disputatio interface
  hasObjection                                : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                                : ArticulusCluster → SedContraTag → Prop
  hasReply                                    : ArticulusCluster → ReplyTag → Prop
  replyResolvesTarget                         : ArticulusCluster → ReplyTag → DisputatioTarget → ResolutionMode → Prop
  directRespondeoResolves                     : ArticulusCluster → ObjectionTag → Prop
  graph_I_q43_a8                              : DisputatioSignature
  -- Question 42: De aequalitate et similitudine divinarum personarum (a.1-a.6)
  aequalitasNegatioMaiorisEtMinoris           : Prop
  quantitasInDivinisEstEssentia               : ModusQuantitatis → Prop
  aequalitasInDivinisPersonis                 : Prop
  inaequalitasTollitUnitatemEssentiae         : Prop
  generatioFiliiPerNaturamNonVoluntatem       : Prop
  naturaPatrisAbAeternoPerfecta               : Prop
  actioGenerationisNonSuccessiva              : Prop
  exclusaCausaPosterioritatis                 : CausaPosterioritatis → Prop
  personaProcedensCoaeternaPrincipio          : PersonaDivina → Prop
  ordoSemperAdPrincipium                      : Prop
  principiumSecundumOriginemSinePrioritate    : Prop
  ordoNaturaeInDivinis                        : Prop
  magnitudoDeiEstPerfectioNaturae             : Prop
  filiusAequalisPatriInMagnitudine            : Prop
  virtusPatrisNonDefectiva                    : Prop
  transmutatioSuccessivaExclusa               : Prop
  inexistentiaMutua                           : PersonaDivina → PersonaDivina → AspectusInexistentiae → Prop
  verbumManetInDicente                        : Prop
  potentiaAgendiSequiturPerfectionemNaturae   : Prop
  aequalisInPotestate                         : PersonaDivina → PersonaDivina → Prop
  -- Question 43: De missione divinarum personarum (a.1-a.8)
  missioImportatProcessionemEtNovumModum      : Prop
  modusMissionisDivinae                       : ModusProcessionisAdMittentem → Prop
  missioSineMotuLocaliEtMutationeDivina       : Prop
  personaMittiturConveniens                   : PersonaDivina → Prop
  terminusOriginisProprietas                  : GenusTerminiOriginis → Prop
  missioEtDatioTantumTemporales               : Prop
  generatioEtSpiratioTantumAeternae           : Prop
  processioEtExitusAeternaeEtTemporales       : Prop
  modusPraesentiaeInCreatura                  : ModusInessendiDei → Prop
  inhabitatioUtInTemploPerSolamGratiam        : Prop
  potestasFruendiPerGratiamGratumFacientem    : Prop
  missioInvisibilisPerSolamGratiam            : Prop
  missioImportatProcessionemAbAlio            : Prop
  paterNonEstAbAlio                           : Prop
  personaEstAbAlio                            : PersonaDivina → Prop
  missioInvisibilisConvenit                   : PersonaDivina → Prop
  totaTrinitasInhabitatMentemPerGratiam       : Prop
  missioInvisibilisExigitInhabitationem       : Prop
  missioInvisibilisExigitInnovationemGratiae  : Prop
  missioInvisibilisAdOmnesCumDuobus           : Prop
  manuductioPerVisibiliaAdInvisibilia         : Prop
  missioVisibilisConveniensProp               : Prop
  missioVisibilisManifestatInvisibilem        : PersonaDivina → ModusMissionisVisibilis → Prop
  personaMittiturAbOriginante                 : PersonaDivina → PersonaDivina → AspectusMittentis → Prop
  totaTrinitasMittitSecundumEffectum          : PersonaDivina → Prop
  homoNonDatSpiritumSanctum                   : Prop

/-! ## Modular Components of `RespondeoBody` -/

/-- All five explicit bridge premises (`IP-0421`..`IP-0425`) are active in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.ip.ip_0421_quantitas_virtutis_et_aequalitas_essentiae ∧
  M.ip.ip_0422_coaeternitas_non_successiva_et_ordo_sine_priore ∧
  M.ip.ip_0423_circumincessio_essentiae_et_relationum ∧
  M.ip.ip_0424_missio_relatio_temporalis_sine_mutatione ∧
  M.ip.ip_0425_inhabitatio_gratiae_et_signa_visibilia

/-- Non-bijective *Disputatio* structure of `I.q43.a8`: 3 OBJ, 1 SC, 0 RES, direct Respondeo resolution. -/
def DisputatioNonBijective (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.graph_I_q43_a8 = disputatio_I_q43_a8 ∧
  M.hasObjection .I_q43_a8 .obj1 ∧
  M.hasObjection .I_q43_a8 .obj2 ∧
  M.hasObjection .I_q43_a8 .obj3 ∧
  M.hasSedContra .I_q43_a8 .sc1 ∧
  (∀ r, ¬ M.hasReply .I_q43_a8 r) ∧
  M.directRespondeoResolves .I_q43_a8 .obj1 ∧
  M.directRespondeoResolves .I_q43_a8 .obj2 ∧
  M.directRespondeoResolves .I_q43_a8 .obj3

/-- Bijective *Disputatio* resolutions for the other 13 articles in `I_Q42_Q43_DeDeoTrino`. -/
def DisputatioBijective (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  -- I.q42.a1
  (M.replyResolvesTarget .I_q42_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolvesTarget .I_q42_a1 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q42_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
   M.replyResolvesTarget .I_q42_a1 .res4 (.obj .obj4) .refutedPremise) ∧
  -- I.q42.a2
  (M.replyResolvesTarget .I_q42_a2 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolvesTarget .I_q42_a2 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q42_a2 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q42_a2 .res4 (.obj .obj4) .refutedPremise) ∧
  -- I.q42.a3
  (M.replyResolvesTarget .I_q42_a3 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q42_a3 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q42_a3 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q42_a3 .res4 (.obj .obj4) .refutedPremise) ∧
  -- I.q42.a4
  (M.replyResolvesTarget .I_q42_a4 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q42_a4 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q42_a4 .res3 (.obj .obj3) .refutedPremise) ∧
  -- I.q42.a5
  (M.replyResolvesTarget .I_q42_a5 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q42_a5 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q42_a5 .res3 (.obj .obj3) .refutedPremise) ∧
  -- I.q42.a6
  (M.replyResolvesTarget .I_q42_a6 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolvesTarget .I_q42_a6 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q42_a6 .res3 (.obj .obj3) .refutedPremise) ∧
  -- I.q43.a1
  (M.replyResolvesTarget .I_q43_a1 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a1 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a1 .res3 (.obj .obj3) .refutedPremise) ∧
  -- I.q43.a2
  (M.replyResolvesTarget .I_q43_a2 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a2 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a2 .res3 (.obj .obj3) .refutedPremise) ∧
  -- I.q43.a3
  (M.replyResolvesTarget .I_q43_a3 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a3 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a3 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a3 .res4 (.obj .obj4) .distinguishedSecundumQuid) ∧
  -- I.q43.a4
  (M.replyResolvesTarget .I_q43_a4 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a4 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a4 .res3 (.obj .obj3) .refutedPremise) ∧
  -- I.q43.a5
  (M.replyResolvesTarget .I_q43_a5 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a5 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a5 .res3 (.obj .obj3) .refutedPremise) ∧
  -- I.q43.a6
  (M.replyResolvesTarget .I_q43_a6 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a6 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a6 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a6 .res4 (.obj .obj4) .refutedPremise) ∧
  -- I.q43.a7
  (M.replyResolvesTarget .I_q43_a7 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a7 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a7 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a7 .res4 (.obj .obj4) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a7 .res5 (.obj .obj5) .refutedPremise ∧
   M.replyResolvesTarget .I_q43_a7 .res6 (.obj .obj6) .refutedPremise)

/-- Full many-to-many *Disputatio* well-formedness across all 14 articles. -/
def DisputatioWellFormed (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  (∀ a o, M.hasObjection a o →
    (∃ r m, M.hasReply a r ∧ M.replyResolvesTarget a r (.obj o) m) ∨
    M.directRespondeoResolves a o) ∧
  (∀ a r t m, M.replyResolvesTarget a r t m → (r, t, m) ∈ (disputatioOf a).replyMappings) ∧
  DisputatioNonBijective M ∧
  DisputatioBijective M

/-! ### Per-Article Core Doctrinal Predicates (`Q42_A1`..`Q42_A6`, `Q43_A1`..`Q43_A8`) -/

def Q42_A1_Thesis (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.aequalitasNegatioMaiorisEtMinoris ∧
  ¬ M.quantitasInDivinisEstEssentia .quantitasMolis ∧
  M.quantitasInDivinisEstEssentia .quantitasVirtutis ∧
  M.aequalitasInDivinisPersonis ∧
  M.inaequalitasTollitUnitatemEssentiae ∧
  ¬ M.subordinatioFilii.simpliciter .filius ∧
  M.subordinatioFilii.secundumQuid .secundumNaturamHumanam .filius ∧
  ¬ M.subordinatioFilii.secundumQuid .secundumNaturamDivinam .filius

def Q42_A2_Thesis (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.generatioFiliiPerNaturamNonVoluntatem ∧
  M.naturaPatrisAbAeternoPerfecta ∧
  M.actioGenerationisNonSuccessiva ∧
  M.ontologia.gradus M.deusActusPurus = .actusPurusDeus ∧
  (∀ c : CausaPosterioritatis, M.exclusaCausaPosterioritatis c) ∧
  M.personaProcedensCoaeternaPrincipio .filius ∧
  M.personaProcedensCoaeternaPrincipio .spiritusSanctus

def Q42_A3_Thesis (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.ordoSemperAdPrincipium ∧
  M.principiumSecundumOriginemSinePrioritate ∧
  M.ordoNaturaeInDivinis ∧
  M.distinctioAeternitasOrdo.idemRe ⟨"aeternitas"⟩ ⟨"ordo_naturae"⟩ ∧
  M.distinctioAeternitasOrdo.differensRatione ⟨"principium"⟩ ⟨"prius_tempore"⟩

def Q42_A4_Thesis (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.magnitudoDeiEstPerfectioNaturae ∧
  M.filiusAequalisPatriInMagnitudine ∧
  M.virtusPatrisNonDefectiva ∧
  M.transmutatioSuccessivaExclusa ∧
  M.sysTrin.relatioConstitutiva .pater = .paternitas ∧
  M.sysTrin.relatioConstitutiva .filius = .filiatio

def Q42_A5_Thesis (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  (∀ a : AspectusInexistentiae,
    M.inexistentiaMutua .filius .pater a ∧ M.inexistentiaMutua .pater .filius a) ∧
  (∀ a : AspectusInexistentiae,
    M.inexistentiaMutua .spiritusSanctus .pater a ∧
    M.inexistentiaMutua .spiritusSanctus .filius a) ∧
  M.verbumManetInDicente

def Q42_A6_Thesis (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.potentiaAgendiSequiturPerfectionemNaturae ∧
  M.aequalisInPotestate .filius .pater ∧
  M.aequalisInPotestate .spiritusSanctus .pater ∧
  M.aequalisInPotestate .spiritusSanctus .filius

/-- Core Thomistic doctrine for Question 42 (`I.q42.a1`–`I.q42.a6`). -/
def CoreQ42_AequalitasEtSimilitudo (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  Q42_A1_Thesis M ∧ Q42_A2_Thesis M ∧ Q42_A3_Thesis M ∧
  Q42_A4_Thesis M ∧ Q42_A5_Thesis M ∧ Q42_A6_Thesis M

def Q43_A1_Thesis (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.missioImportatProcessionemEtNovumModum ∧
  ¬ M.modusMissionisDivinae .secundumImperium ∧
  ¬ M.modusMissionisDivinae .secundumConsilium ∧
  M.modusMissionisDivinae .secundumOriginem ∧
  M.missioSineMotuLocaliEtMutationeDivina ∧
  M.personaMittiturConveniens .filius ∧
  M.personaMittiturConveniens .spiritusSanctus

def Q43_A2_Thesis (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.terminusOriginisProprietas .habitudoCumTerminoTemporali ∧
  M.terminusOriginisProprietas .habitudoCumTerminoAeterno ∧
  M.terminusOriginisProprietas .solaHabitudoAdPrincipium ∧
  M.missioEtDatioTantumTemporales ∧
  M.generatioEtSpiratioTantumAeternae ∧
  M.processioEtExitusAeternaeEtTemporales

def Q43_A3_Thesis (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.modusPraesentiaeInCreatura .communisPerEssentiamPotentiamPraesentiam ∧
  M.modusPraesentiaeInCreatura .specialisUtInTemploPerGratiam ∧
  M.inhabitatioUtInTemploPerSolamGratiam ∧
  M.potestasFruendiPerGratiamGratumFacientem ∧
  M.missioInvisibilisPerSolamGratiam

def Q43_A4_Thesis (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.missioImportatProcessionemAbAlio ∧
  M.paterNonEstAbAlio ∧
  ¬ M.personaEstAbAlio .pater ∧
  M.personaEstAbAlio .filius ∧
  M.personaEstAbAlio .spiritusSanctus ∧
  ¬ M.personaMittiturConveniens .pater

def Q43_A5_Thesis (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.totaTrinitasInhabitatMentemPerGratiam ∧
  M.missioInvisibilisConvenit .filius ∧
  M.missioInvisibilisConvenit .spiritusSanctus ∧
  ¬ M.missioInvisibilisConvenit .pater

def Q43_A6_Thesis (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.missioInvisibilisExigitInhabitationem ∧
  M.missioInvisibilisExigitInnovationemGratiae ∧
  M.missioInvisibilisAdOmnesCumDuobus

def Q43_A7_Thesis (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.manuductioPerVisibiliaAdInvisibilia ∧
  M.ordoModalis.conveniens M.missioVisibilisConveniensProp ∧
  M.missioVisibilisManifestatInvisibilem .filius .auctorSanctificationis ∧
  M.missioVisibilisManifestatInvisibilem .spiritusSanctus .indiciumEtDonumSanctificationis ∧
  M.sysTrin.relatioConstitutiva .spiritusSanctus = .spiratioPassiva

def Q43_A8_Thesis (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.personaMittiturAbOriginante .pater .filius .principiumPersonaeMissae ∧
  ¬ M.personaMittiturAbOriginante .spiritusSanctus .filius .principiumPersonaeMissae ∧
  M.personaMittiturAbOriginante .pater .spiritusSanctus .principiumPersonaeMissae ∧
  M.personaMittiturAbOriginante .filius .spiritusSanctus .principiumPersonaeMissae ∧
  M.totaTrinitasMittitSecundumEffectum .filius ∧
  M.totaTrinitasMittitSecundumEffectum .spiritusSanctus ∧
  M.personaMittiturAbOriginante .spiritusSanctus .filius .principiumEffectusCreati ∧
  M.homoNonDatSpiritumSanctum

/-- Core Thomistic doctrine for Question 43 (`I.q43.a1`–`I.q43.a8`). -/
def CoreQ43_MissioDivinarumPersonarum (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  Q43_A1_Thesis M ∧ Q43_A2_Thesis M ∧ Q43_A3_Thesis M ∧ Q43_A4_Thesis M ∧
  Q43_A5_Thesis M ∧ Q43_A6_Thesis M ∧ Q43_A7_Thesis M ∧ Q43_A8_Thesis M

/--
Canonical restrictive `RespondeoBody` for cluster `I_Q42_Q43_DeDeoTrino`.
Conjoins the active `ImplicitPremises` (`IP-0421`..`IP-0425`), full packet-faithful
many-to-many *Disputatio* structure (including the non-bijective `I.q43.a8`),
and all core doctrinal theses of ST I, qq. 42–43.
-/
def RespondeoBody (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ42_AequalitasEtSimilitudo M ∧
  CoreQ43_MissioDivinarumPersonarum M

/-! ## Per-Article Proved Theorems (14 Articles) -/

/--
@provenance st_id="I.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "PersonaDivina", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Equality (negation of greater and less) necessarily holds among the Divine Persons because quantity in God is virtual perfection identical with His one essence; scriptural inferiority applies to the Son only secundum quid in His assumed human nature."
-/
theorem thm_I_q42_a1 (M : I_Q42_Q43_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.aequalitasNegatioMaiorisEtMinoris ∧
    ¬ M.quantitasInDivinisEstEssentia .quantitasMolis ∧
    M.quantitasInDivinisEstEssentia .quantitasVirtutis ∧
    M.aequalitasInDivinisPersonis ∧
    M.inaequalitasTollitUnitatemEssentiae ∧
    (∀ p q : PersonaDivina, M.sysTrin.essentiaPersonae p = M.sysTrin.essentiaPersonae q) ∧
    (¬ M.subordinatioFilii.simpliciter .filius ∧
     M.subordinatioFilii.secundumQuid .secundumNaturamHumanam .filius) ∧
    ¬ M.subordinatioFilii.secundumQuid .secundumNaturamDivinam .filius ∧
    M.ip.ip_0421_quantitas_virtutis_et_aequalitas_essentiae ∧
    M.replyResolvesTarget .I_q42_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q42_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q42_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q42_a1 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ42, _⟩ := hB
  rcases hQ42.1 with ⟨hNeg, hNotMol, hVirt, hAeq, hInaeq, hNonSimp, hSecHum, hNotDiv⟩
  rcases hDisp.2.2.2.1 with ⟨hR1, hR2, hR3, hR4⟩
  refine ⟨hNeg, hNotMol, hVirt, hAeq, hInaeq, ?_, ?_, hNotDiv, hIP.1, hR1, hR2, hR3, hR4⟩
  · intro p q
    rw [M.sysTrin.idemReCumEssentia p, M.sysTrin.idemReCumEssentia q]
  · exact distinguo_simpliciter_secundumQuid M.subordinatioFilii .filius
      .secundumNaturamHumanam hNonSimp hSecHum

/--
@provenance st_id="I.q42.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Natura", "PersonaDivina", "Esse", "Essentia", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "The proceeding Person (Son and Holy Spirit) is co-eternal with His principle because the Father begets by nature (not elective will), from an eternally perfect pure-act nature, in a non-successive immaterial act."
-/
theorem thm_I_q42_a2 (M : I_Q42_Q43_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.generatioFiliiPerNaturamNonVoluntatem ∧
    M.naturaPatrisAbAeternoPerfecta ∧
    M.actioGenerationisNonSuccessiva ∧
    (M.ontologia.esseIdemCumEssentia M.deusActusPurus ∧
     ¬ M.ontologia.habetPotentiamPass M.deusActusPurus ∧
     ¬ M.ontologia.materiaPrima M.deusActusPurus) ∧
    (∀ c : CausaPosterioritatis, M.exclusaCausaPosterioritatis c) ∧
    M.personaProcedensCoaeternaPrincipio .filius ∧
    M.personaProcedensCoaeternaPrincipio .spiritusSanctus ∧
    M.ip.ip_0422_coaeternitas_non_successiva_et_ordo_sine_priore ∧
    M.replyResolvesTarget .I_q42_a2 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q42_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q42_a2 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q42_a2 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ42, _⟩ := hB
  rcases hQ42.2.1 with ⟨hNat, hPerf, hNonSucc, hGrad, hExcl, hFil, hSS⟩
  rcases hDisp.2.2.2.2.1 with ⟨hR1, hR2, hR3, hR4⟩
  exact ⟨hNat, hPerf, hNonSucc,
    actusPurus_excludit_compositionem M.ontologia M.deusActusPurus hGrad,
    hExcl, hFil, hSS, hIP.2.1, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q42.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Natura", "Ratio", "PersonaDivina", "IdemRe", "DifferensRatione"]
@english_summary "Because order always refers to a principle and God admits principle according to origin without priority or posteriority, there is an order of nature in the Divine Persons whereby one is from another without one being prior to another."
-/
theorem thm_I_q42_a3 (M : I_Q42_Q43_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.ordoSemperAdPrincipium ∧
    M.principiumSecundumOriginemSinePrioritate ∧
    M.ordoNaturaeInDivinis ∧
    M.distinctioAeternitasOrdo.idemRe ⟨"aeternitas"⟩ ⟨"ordo_naturae"⟩ ∧
    M.distinctioAeternitasOrdo.differensRatione ⟨"principium"⟩ ⟨"prius_tempore"⟩ ∧
    M.ip.ip_0422_coaeternitas_non_successiva_et_ordo_sine_priore ∧
    M.replyResolvesTarget .I_q42_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q42_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q42_a3 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q42_a3 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ42, _⟩ := hB
  rcases hQ42.2.2.1 with ⟨hOrd, hSine, hOrdNat, hIdem, hDiff⟩
  rcases hDisp.2.2.2.2.2.1 with ⟨hR1, hR2, hR3, hR4⟩
  exact ⟨hOrd, hSine, hOrdNat, hIdem, hDiff, hIP.2.1, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q42.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Natura", "Paternitas", "Filiatio", "Virtus", "RelatioOppositionis"]
@english_summary "God's greatness is the perfection of His nature; because true divine paternity and filiation lack defect and successive transmutation, the Son is eternally equal to the Father in greatness."
-/
theorem thm_I_q42_a4 (M : I_Q42_Q43_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.magnitudoDeiEstPerfectioNaturae ∧
    M.filiusAequalisPatriInMagnitudine ∧
    M.virtusPatrisNonDefectiva ∧
    M.transmutatioSuccessivaExclusa ∧
    M.sysTrin.relatioConstitutiva .pater = .paternitas ∧
    M.sysTrin.relatioConstitutiva .filius = .filiatio ∧
    relatioOppositionis (M.sysTrin.relatioConstitutiva .pater)
      (M.sysTrin.relatioConstitutiva .filius) = true ∧
    M.ip.ip_0421_quantitas_virtutis_et_aequalitas_essentiae ∧
    M.replyResolvesTarget .I_q42_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q42_a4 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q42_a4 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ42, _⟩ := hB
  rcases hQ42.2.2.2.1 with ⟨hMag, hEq, hVirt, hTrans, hPat, hFil⟩
  rcases hDisp.2.2.2.2.2.2.1 with ⟨hR1, hR2, hR3⟩
  refine ⟨hMag, hEq, hVirt, hTrans, hPat, hFil, ?_, hIP.1, hR1, hR2, hR3⟩
  rw [hPat, hFil]
  exact filiatio_opponitur_paternitati

/--
@provenance st_id="I.q42.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["EssentiaDivina", "RelatioRealis", "RelatioOppositionis", "PersonaDivina", "IdemRe"]
@english_summary "The Son is in the Father and conversely (and likewise the Holy Spirit) across three respects: numerical identity of communicated essence, correlative mutual inclusion of opposed relations in their concept, and immanent origin of Word and Love."
-/
theorem thm_I_q42_a5 (M : I_Q42_Q43_DeDeoTrinoState) (hB : RespondeoBody M) :
    (∀ a : AspectusInexistentiae,
      M.inexistentiaMutua .filius .pater a ∧ M.inexistentiaMutua .pater .filius a) ∧
    (∀ a : AspectusInexistentiae,
      M.inexistentiaMutua .spiritusSanctus .pater a ∧
      M.inexistentiaMutua .spiritusSanctus .filius a) ∧
    M.verbumManetInDicente ∧
    (∀ p q : PersonaDivina, p ≠ q →
      M.sysTrin.essentiaPersonae p = M.sysTrin.essentiaPersonae q ∧
      M.sysTrin.relatioConstitutiva p ≠ M.sysTrin.relatioConstitutiva q) ∧
    M.ip.ip_0423_circumincessio_essentiae_et_relationum ∧
    M.replyResolvesTarget .I_q42_a5 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q42_a5 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q42_a5 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ42, _⟩ := hB
  rcases hQ42.2.2.2.2.1 with ⟨hFS, hSS, hVerb⟩
  rcases hDisp.2.2.2.2.2.2.2.1 with ⟨hR1, hR2, hR3⟩
  refine ⟨hFS, hSS, hVerb, ?_, hIP.2.2.1, hR1, hR2, hR3⟩
  intro p q hpq
  exact ⟨Eq.trans (M.sysTrin.idemReCumEssentia p) (M.sysTrin.idemReCumEssentia q).symm,
    M.sysTrin.distinctioOppositione p q hpq⟩

/--
@provenance st_id="I.q42.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Virtus", "Natura", "Paternitas", "Filiatio", "Simpliciter", "SecundumQuid"]
@english_summary "Because power of action follows perfection of nature and the Son (as well as the Holy Spirit) equals the Father in perfection of nature, the Son and Holy Spirit are equal to the Father in power; obedience texts apply secundum quid to Christ's humanity."
-/
theorem thm_I_q42_a6 (M : I_Q42_Q43_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.potentiaAgendiSequiturPerfectionemNaturae ∧
    M.filiusAequalisPatriInMagnitudine ∧
    M.aequalisInPotestate .filius .pater ∧
    M.aequalisInPotestate .spiritusSanctus .pater ∧
    M.aequalisInPotestate .spiritusSanctus .filius ∧
    M.ip.ip_0421_quantitas_virtutis_et_aequalitas_essentiae ∧
    M.replyResolvesTarget .I_q42_a6 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q42_a6 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q42_a6 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ42, _⟩ := hB
  rcases hQ42.2.2.2.1 with ⟨_, hMagEq, _, _, _, _⟩
  rcases hQ42.2.2.2.2.2 with ⟨hPow, hFP, hSP, hSF⟩
  rcases hDisp.2.2.2.2.2.2.2.2.1 with ⟨hR1, hR2, hR3⟩
  exact ⟨hPow, hMagEq, hFP, hSP, hSF, hIP.1, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q43.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["MissioDivina", "PersonaDivina", "Imperium", "Consilium", "Conveniens"]
@english_summary "A Divine Person is fittingly sent insofar as mission signifies both eternal procession of origin from the sender (excluding command or counsel) and a new temporal mode of presence in a creature without local motion or divine change."
-/
theorem thm_I_q43_a1 (M : I_Q42_Q43_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.missioImportatProcessionemEtNovumModum ∧
    ¬ M.modusMissionisDivinae .secundumImperium ∧
    ¬ M.modusMissionisDivinae .secundumConsilium ∧
    M.modusMissionisDivinae .secundumOriginem ∧
    M.missioSineMotuLocaliEtMutationeDivina ∧
    M.personaMittiturConveniens .filius ∧
    M.personaMittiturConveniens .spiritusSanctus ∧
    M.ip.ip_0424_missio_relatio_temporalis_sine_mutatione ∧
    M.replyResolvesTarget .I_q43_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a1 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, hQ43⟩ := hB
  rcases hQ43.1 with ⟨hImp, hNotImp, hNotCons, hOrig, hNoMot, hFil, hSS⟩
  rcases hDisp.2.2.2.2.2.2.2.2.2.1 with ⟨hR1, hR2, hR3⟩
  exact ⟨hImp, hNotImp, hNotCons, hOrig, hNoMot, hFil, hSS, hIP.2.2.2.1, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q43.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["MissioDivina", "Spiratio", "PersonaDivina", "Ratio"]
@english_summary "Among words expressing divine origin, generation and spiration connote an eternal term and are exclusively eternal; mission and giving connote a temporal creaturely presence or possession and are exclusively temporal; procession and going forth apply both eternally and temporally."
-/
theorem thm_I_q43_a2 (M : I_Q42_Q43_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.terminusOriginisProprietas .habitudoCumTerminoTemporali ∧
    M.terminusOriginisProprietas .habitudoCumTerminoAeterno ∧
    M.terminusOriginisProprietas .solaHabitudoAdPrincipium ∧
    M.missioEtDatioTantumTemporales ∧
    M.generatioEtSpiratioTantumAeternae ∧
    M.processioEtExitusAeternaeEtTemporales ∧
    M.ip.ip_0424_missio_relatio_temporalis_sine_mutatione ∧
    M.replyResolvesTarget .I_q43_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a2 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, hQ43⟩ := hB
  rcases hQ43.2.1 with ⟨hTemp, hAet, hSol, hMiss, hGen, hProc⟩
  rcases hDisp.2.2.2.2.2.2.2.2.2.2.1 with ⟨hR1, hR2, hR3⟩
  exact ⟨hTemp, hAet, hSol, hMiss, hGen, hProc, hIP.2.2.2.1, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q43.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["MissioDivina", "Gratia", "EssentiaDivina", "Virtus", "SecundumQuid"]
@english_summary "Beyond God's common presence by essence, power, and presence, the Divine Person dwells in a rational creature ut in templo (as known in knower and beloved in lover, with power of fruition) solely by sanctifying grace; hence invisible mission occurs only by sanctifying grace."
-/
theorem thm_I_q43_a3 (M : I_Q42_Q43_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.modusPraesentiaeInCreatura .communisPerEssentiamPotentiamPraesentiam ∧
    M.modusPraesentiaeInCreatura .specialisUtInTemploPerGratiam ∧
    M.inhabitatioUtInTemploPerSolamGratiam ∧
    M.potestasFruendiPerGratiamGratumFacientem ∧
    M.missioInvisibilisPerSolamGratiam ∧
    M.ip.ip_0425_inhabitatio_gratiae_et_signa_visibilia ∧
    M.replyResolvesTarget .I_q43_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a3 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a3 .res4 (.obj .obj4) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, hQ43⟩ := hB
  rcases hQ43.2.2.1 with ⟨hComm, hSpec, hInhab, hFrui, hMiss⟩
  rcases hDisp.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hR1, hR2, hR3, hR4⟩
  exact ⟨hComm, hSpec, hInhab, hFrui, hMiss, hIP.2.2.2.2, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q43.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["MissioDivina", "PersonaDivina", "Paternitas", "Conveniens"]
@english_summary "Because mission imports procession from another according to origin and the Father is not from another, it in no way befits the Father to be sent, but only the Son and the Holy Spirit."
-/
theorem thm_I_q43_a4 (M : I_Q42_Q43_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.missioImportatProcessionemAbAlio ∧
    M.paterNonEstAbAlio ∧
    ¬ M.personaEstAbAlio .pater ∧
    M.personaEstAbAlio .filius ∧
    M.personaEstAbAlio .spiritusSanctus ∧
    ¬ M.personaMittiturConveniens .pater ∧
    M.personaMittiturConveniens .filius ∧
    M.personaMittiturConveniens .spiritusSanctus ∧
    M.replyResolvesTarget .I_q43_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a4 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a4 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ43⟩ := hB
  rcases hQ43.1 with ⟨_, _, _, _, _, hFilConv, hSSConv⟩
  rcases hQ43.2.2.2.1 with ⟨hImp, hPatNot, hNotP, hF, hSS, hNotConvP⟩
  rcases hDisp.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hR1, hR2, hR3⟩
  exact ⟨hImp, hPatNot, hNotP, hF, hSS, hNotConvP, hFilConv, hSSConv, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q43.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["MissioDivina", "Gratia", "PersonaDivina", "Conveniens"]
@english_summary "The whole Trinity dwells in the soul by sanctifying grace; since invisible mission signifies both indwelling by grace and origin from another, both Son and Holy Spirit are invisibly sent, whereas the Father indwells without being sent."
-/
theorem thm_I_q43_a5 (M : I_Q42_Q43_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.totaTrinitasInhabitatMentemPerGratiam ∧
    M.missioInvisibilisConvenit .filius ∧
    M.missioInvisibilisConvenit .spiritusSanctus ∧
    ¬ M.missioInvisibilisConvenit .pater ∧
    PersonaDivina.pater ≠ PersonaDivina.filius ∧
    PersonaDivina.pater ≠ PersonaDivina.spiritusSanctus ∧
    M.replyResolvesTarget .I_q43_a5 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a5 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a5 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ43⟩ := hB
  rcases hQ43.2.2.2.2.1 with ⟨hTrin, hF, hSS, hNotP⟩
  rcases hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hR1, hR2, hR3⟩
  exact ⟨hTrin, hF, hSS, hNotP, by decide, by decide, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q43.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["MissioDivina", "Gratia", "Ratio"]
@english_summary "In the recipient, invisible mission requires both the indwelling of sanctifying grace and a renewal or advancement in grace; hence invisible mission is made to all (including angels and saints) in whom both conditions are found."
-/
theorem thm_I_q43_a6 (M : I_Q42_Q43_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.missioInvisibilisExigitInhabitationem ∧
    M.missioInvisibilisExigitInnovationemGratiae ∧
    M.missioInvisibilisAdOmnesCumDuobus ∧
    M.ip.ip_0425_inhabitatio_gratiae_et_signa_visibilia ∧
    M.replyResolvesTarget .I_q43_a6 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a6 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a6 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a6 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, hQ43⟩ := hB
  rcases hQ43.2.2.2.2.2.1 with ⟨hInhab, hInnov, hOmn⟩
  rcases hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 with ⟨hR1, hR2, hR3, hR4⟩
  exact ⟨hInhab, hInnov, hOmn, hIP.2.2.2.2, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q43.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["MissioDivina", "Conveniens", "PersonaDivina", "Spiratio", "Gratia"]
@english_summary "Because human nature is connaturally led to invisible things by visible things, it is fitting (conveniens, hence possibile) that invisible missions be manifested visibly: the Son as author of sanctification, the Holy Spirit as sign and gift of sanctification."
-/
theorem thm_I_q43_a7 (M : I_Q42_Q43_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.manuductioPerVisibiliaAdInvisibilia ∧
    M.ordoModalis.conveniens M.missioVisibilisConveniensProp ∧
    M.ordoModalis.possibile M.missioVisibilisConveniensProp ∧
    M.missioVisibilisManifestatInvisibilem .filius .auctorSanctificationis ∧
    M.missioVisibilisManifestatInvisibilem .spiritusSanctus .indiciumEtDonumSanctificationis ∧
    M.sysTrin.relatioConstitutiva .spiritusSanctus = .spiratioPassiva ∧
    M.replyResolvesTarget .I_q43_a7 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a7 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a7 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a7 .res4 (.obj .obj4) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a7 .res5 (.obj .obj5) .refutedPremise ∧
    M.replyResolvesTarget .I_q43_a7 .res6 (.obj .obj6) .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ43⟩ := hB
  rcases hQ43.2.2.2.2.2.2.1 with ⟨hMan, hConv, hFil, hSS, hRel⟩
  rcases hDisp.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2 with ⟨hR1, hR2, hR3, hR4, hR5, hR6⟩
  exact ⟨hMan, hConv, M.ordoModalis.conv_impl_poss M.missioVisibilisConveniensProp hConv,
    hFil, hSS, hRel, hR1, hR2, hR3, hR4, hR5, hR6⟩

/--
@provenance st_id="I.q43.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["MissioDivina", "PersonaDivina", "Gratia", "Simpliciter", "SecundumQuid"]
@english_summary "As principle of the Person sent, only the originating Person sends (the Son by the Father alone, the Holy Spirit by Father and Son); as principle of the temporal effect of grace, the whole Trinity sends (while humans cannot send the Spirit because they cannot cause grace). Non-bijective Disputatio: 3 OBJ, 1 SC, 0 RES with OBJ_1, OBJ_2, and OBJ_3 answered directly in Respondeo."
-/
theorem thm_I_q43_a8 (M : I_Q42_Q43_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.personaMittiturAbOriginante .pater .filius .principiumPersonaeMissae ∧
    ¬ M.personaMittiturAbOriginante .spiritusSanctus .filius .principiumPersonaeMissae ∧
    M.personaMittiturAbOriginante .pater .spiritusSanctus .principiumPersonaeMissae ∧
    M.personaMittiturAbOriginante .filius .spiritusSanctus .principiumPersonaeMissae ∧
    M.totaTrinitasMittitSecundumEffectum .filius ∧
    M.totaTrinitasMittitSecundumEffectum .spiritusSanctus ∧
    M.personaMittiturAbOriginante .spiritusSanctus .filius .principiumEffectusCreati ∧
    M.homoNonDatSpiritumSanctum ∧
    M.graph_I_q43_a8.objectionCount = 3 ∧
    M.graph_I_q43_a8.sedContraCount = 1 ∧
    M.graph_I_q43_a8.replyCount = 0 ∧
    M.graph_I_q43_a8.bijective = false ∧
    (∀ r, ¬ M.hasReply .I_q43_a8 r) ∧
    M.directRespondeoResolves .I_q43_a8 .obj1 ∧
    M.directRespondeoResolves .I_q43_a8 .obj2 ∧
    M.directRespondeoResolves .I_q43_a8 .obj3 := by
  obtain ⟨_, hDisp, _, hQ43⟩ := hB
  rcases hQ43.2.2.2.2.2.2.2 with ⟨hPF, hNotSF, hPS, hFS, hTF, hTS, hSF_eff, hHomo⟩
  rcases hDisp.2.2.1 with ⟨hG, _, _, _, _, hNoRep, hD1, hD2, hD3⟩
  refine ⟨hPF, hNotSF, hPS, hFS, hTF, hTS, hSF_eff, hHomo,
    ?_, ?_, ?_, ?_, hNoRep, hD1, hD2, hD3⟩
  · rw [hG]; rfl
  · rw [hG]; rfl
  · rw [hG]; rfl
  · rw [hG]; rfl

/-! ## Non-Vacuity, Implicit-Premise Coupling, and Consistency Certification -/

/-- Universal disputatio coverage theorem derived from `RespondeoBody`. -/
theorem cluster_disputatio_coverage
    (M : I_Q42_Q43_DeDeoTrinoState) (hB : RespondeoBody M)
    (a : ArticulusCluster) (o : ObjectionTag) (hO : M.hasObjection a o) :
    (∃ r m, M.hasReply a r ∧ M.replyResolvesTarget a r (.obj o) m) ∨
    M.directRespondeoResolves a o :=
  hB.2.1.1 a o hO

/-- `RespondeoBody` actively requires all five isolated bridge premises (`IP-0421`..`IP-0425`). -/
theorem respondeoBody_requires_implicitPremises
    (M : I_Q42_Q43_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.ip.ip_0421_quantitas_virtutis_et_aequalitas_essentiae ∧
    M.ip.ip_0422_coaeternitas_non_successiva_et_ordo_sine_priore ∧
    M.ip.ip_0423_circumincessio_essentiae_et_relationum ∧
    M.ip.ip_0424_missio_relatio_temporalis_sine_mutatione ∧
    M.ip.ip_0425_inhabitatio_gratiae_et_signa_visibilia :=
  hB.1

/-- Suspending `ImplicitPremises` (`suspendedIP`) strictly refutes `RespondeoBody`, proving non-vacuity. -/
theorem suspendedIP_refutes_respondeoBody
    (M : I_Q42_Q43_DeDeoTrinoState) (hSusp : M.ip = suspendedIP) :
    ¬ RespondeoBody M := by
  intro hB
  have h0421 : M.ip.ip_0421_quantitas_virtutis_et_aequalitas_essentiae := hB.1.1
  rw [hSusp] at h0421
  exact h0421

/-- Constructive witness certifying that `RespondeoBody` is mutually consistent and non-vacuously satisfiable. -/
theorem respondeoBody_consistent : ∃ M : I_Q42_Q43_DeDeoTrinoState, RespondeoBody M := by
  let sys : SystemaTrinitarium Unit := {
    essentiaUnica := ()
    essentiaPersonae := fun _ => ()
    idemReCumEssentia := fun _ => rfl
    relatioConstitutiva := fun
      | .pater => .paternitas
      | .filius => .filiatio
      | .spiritusSanctus => .spiratioPassiva
    distinctioOppositione := by
      intro p q hpq
      cases p <;> cases q <;> first | exact False.elim (hpq rfl) | decide
  }
  let ordM : OrdoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  let ont : OntologiaPrima GradusEntis := {
    gradus := id
    esseIdemCumEssentia := fun g => g = .actusPurusDeus
    habetPotentiamPass := fun g => g ≠ .actusPurusDeus
    materiaPrima := fun g => g = .substantiaCompositaRationalis ∨ g = .substantiaCorporeaBruta
    formaSubstantialis := fun _ => True
    aptitudoAdSubiectum := fun g =>
      g = .accidensInhaerens ∨ g = .speciesSacramentalisSineSubiecto
    inhaerentiaActualis := fun g => g = .accidensInhaerens
    actusPurus_simplicitas := by
      intro x hx
      dsimp at hx
      subst hx
      refine ⟨rfl, ?_, ?_⟩
      · decide
      · intro h; cases h <;> contradiction
    accidens_aptitudo := fun _ h => h
    inhaerens_actualis := fun _ h => h
    species_sine_subiecto := by
      intro x hx hInh
      dsimp at hx
      subst hx
      contradiction
  }
  let M : I_Q42_Q43_DeDeoTrinoState := {
    ip := defaultIP
    EssentiaDivina := Unit
    sysTrin := sys
    ordoModalis := ordM
    distinctioAeternitasOrdo := ⟨fun _ _ => True, fun a b => a ≠ b⟩
    OntologiaU := GradusEntis
    ontologia := ont
    deusActusPurus := .actusPurusDeus
    subordinatioFilii := {
      simpliciter := fun _ => False
      secundumQuid := fun r p => p = .filius ∧ r = .secundumNaturamHumanam
    }
    hasObjection := fun a o =>
      match a, o with
      | .I_q43_a8, .obj1 => True
      | .I_q43_a8, .obj2 => True
      | .I_q43_a8, .obj3 => True
      | _, _ => False
    hasSedContra := fun a s =>
      match a, s with
      | .I_q43_a8, .sc1 => True
      | _, _ => False
    hasReply := fun a _ =>
      match a with
      | .I_q43_a8 => False
      | _ => True
    replyResolvesTarget := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
    directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
    graph_I_q43_a8 := disputatio_I_q43_a8
    aequalitasNegatioMaiorisEtMinoris := True
    quantitasInDivinisEstEssentia := fun
      | .quantitasMolis => False
      | .quantitasVirtutis => True
    aequalitasInDivinisPersonis := True
    inaequalitasTollitUnitatemEssentiae := True
    generatioFiliiPerNaturamNonVoluntatem := True
    naturaPatrisAbAeternoPerfecta := True
    actioGenerationisNonSuccessiva := True
    exclusaCausaPosterioritatis := fun _ => True
    personaProcedensCoaeternaPrincipio := fun
      | .pater => False
      | .filius => True
      | .spiritusSanctus => True
    ordoSemperAdPrincipium := True
    principiumSecundumOriginemSinePrioritate := True
    ordoNaturaeInDivinis := True
    magnitudoDeiEstPerfectioNaturae := True
    filiusAequalisPatriInMagnitudine := True
    virtusPatrisNonDefectiva := True
    transmutatioSuccessivaExclusa := True
    inexistentiaMutua := fun _ _ _ => True
    verbumManetInDicente := True
    potentiaAgendiSequiturPerfectionemNaturae := True
    aequalisInPotestate := fun _ _ => True
    missioImportatProcessionemEtNovumModum := True
    modusMissionisDivinae := fun
      | .secundumImperium => False
      | .secundumConsilium => False
      | .secundumOriginem => True
    missioSineMotuLocaliEtMutationeDivina := True
    personaMittiturConveniens := fun
      | .pater => False
      | .filius => True
      | .spiritusSanctus => True
    terminusOriginisProprietas := fun _ => True
    missioEtDatioTantumTemporales := True
    generatioEtSpiratioTantumAeternae := True
    processioEtExitusAeternaeEtTemporales := True
    modusPraesentiaeInCreatura := fun _ => True
    inhabitatioUtInTemploPerSolamGratiam := True
    potestasFruendiPerGratiamGratumFacientem := True
    missioInvisibilisPerSolamGratiam := True
    missioImportatProcessionemAbAlio := True
    paterNonEstAbAlio := True
    personaEstAbAlio := fun
      | .pater => False
      | .filius => True
      | .spiritusSanctus => True
    missioInvisibilisConvenit := fun
      | .pater => False
      | .filius => True
      | .spiritusSanctus => True
    totaTrinitasInhabitatMentemPerGratiam := True
    missioInvisibilisExigitInhabitationem := True
    missioInvisibilisExigitInnovationemGratiae := True
    missioInvisibilisAdOmnesCumDuobus := True
    manuductioPerVisibiliaAdInvisibilia := True
    missioVisibilisConveniensProp := True
    missioVisibilisManifestatInvisibilem := fun p m =>
      (p = .filius ∧ m = .auctorSanctificationis) ∨
      (p = .spiritusSanctus ∧ m = .indiciumEtDonumSanctificationis)
    personaMittiturAbOriginante := fun sender sent aspect =>
      match aspect with
      | .principiumPersonaeMissae =>
        (sender = .pater ∧ sent = .filius) ∨
        ((sender = .pater ∨ sender = .filius) ∧ sent = .spiritusSanctus)
      | .principiumEffectusCreati =>
        sent = .filius ∨ sent = .spiritusSanctus
    totaTrinitasMittitSecundumEffectum := fun
      | .pater => False
      | .filius => True
      | .spiritusSanctus => True
    homoNonDatSpiritumSanctum := True
  }
  refine ⟨M, ?_, ?_, ?_, ?_⟩
  · -- ImplicitPremisesActive
    exact defaultIP_conjunction
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro a o hO
      cases a <;> cases o <;> simp [M, disputatioOf] at hO ⊢
    · intro _ _ _ _ h
      exact h
    · refine ⟨rfl, trivial, trivial, trivial, trivial, ?_, by decide, by decide, by decide⟩
      intro r hR
      cases r <;> simp [M] at hR
    · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · refine ⟨by decide, by decide, by decide, by decide⟩
      · refine ⟨by decide, by decide, by decide, by decide⟩
      · refine ⟨by decide, by decide, by decide, by decide⟩
      · refine ⟨by decide, by decide, by decide⟩
      · refine ⟨by decide, by decide, by decide⟩
      · refine ⟨by decide, by decide, by decide⟩
      · refine ⟨by decide, by decide, by decide⟩
      · refine ⟨by decide, by decide, by decide⟩
      · refine ⟨by decide, by decide, by decide, by decide⟩
      · refine ⟨by decide, by decide, by decide⟩
      · refine ⟨by decide, by decide, by decide⟩
      · refine ⟨by decide, by decide, by decide, by decide⟩
      · refine ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩
  · -- CoreQ42_AequalitasEtSimilitudo
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · refine ⟨trivial, id, trivial, trivial, trivial, id, ⟨rfl, rfl⟩, ?_⟩
      intro h; cases h.2
    · refine ⟨trivial, trivial, trivial, rfl, fun _ => trivial, trivial, trivial⟩
    · refine ⟨trivial, trivial, trivial, trivial, ?_⟩
      decide
    · refine ⟨trivial, trivial, trivial, trivial, rfl, rfl⟩
    · refine ⟨fun _ => ⟨trivial, trivial⟩, fun _ => ⟨trivial, trivial⟩, trivial⟩
    · refine ⟨trivial, trivial, trivial, trivial⟩
  · -- CoreQ43_MissioDivinarumPersonarum
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · refine ⟨trivial, id, id, trivial, trivial, trivial, trivial⟩
    · refine ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩
    · refine ⟨trivial, trivial, trivial, trivial, trivial⟩
    · refine ⟨trivial, trivial, id, trivial, trivial, id⟩
    · refine ⟨trivial, trivial, trivial, id⟩
    · refine ⟨trivial, trivial, trivial⟩
    · refine ⟨trivial, trivial, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩, rfl⟩
    · refine ⟨Or.inl ⟨rfl, rfl⟩, ?_, Or.inr ⟨Or.inl rfl, rfl⟩, Or.inr ⟨Or.inr rfl, rfl⟩,
        trivial, trivial, Or.inl rfl, trivial⟩
      · intro h; rcases h with ⟨h1, _⟩ | ⟨_, h2⟩ <;> contradiction

end FormalSumma.Adjudicated.I_Q42_Q43_DeDeoTrino
