import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.ImplicitPremises.I_Q32_Q36_DeDeoTrino

/-!
@provenance st_id="I.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Essentia", "RelatioRealis", "RelatioOppositionis", "Paternitas", "Filiatio", "Spiratio", "Ratio", "Natura", "Simpliciter", "SecundumQuid", "Conveniens", "NecessariumAbsolute"]
@english_summary "Adjudicated formalization of Summa Theologiae Prima Pars, Questions 32-36 (17 articles, De Deo Trino): knowledge of the Divine Persons and notions (q. 32), the Father as principle and unbegotten (q. 33), the Son as Word (q. 34) and Image (q. 35), and the Holy Spirit's name, procession Filioque, per Filium, and unity of spirative principle (q. 36). Imports Kernel interfaces and explicit ImplicitPremisesI_Q32_Q36_DeDeoTrino (IP-0321..IP-0325)."
-/

namespace FormalSumma.Adjudicated.I_Q32_Q36_DeDeoTrino

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q32_Q36_DeDeoTrino

/-! ## Auxiliary Structural & Many-to-Many Disputatio Types -/

/-- Canonical identifiers for all 17 articles in cluster `I_Q32_Q36_DeDeoTrino`. -/
inductive ArticulusCluster where
  | I_q32_a1 | I_q32_a2 | I_q32_a3 | I_q32_a4
  | I_q33_a1 | I_q33_a2 | I_q33_a3 | I_q33_a4
  | I_q34_a1 | I_q34_a2 | I_q34_a3
  | I_q35_a1 | I_q35_a2
  | I_q36_a1 | I_q36_a2 | I_q36_a3 | I_q36_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q32_a1 => ⟨"I.q32.a1"⟩
  | .I_q32_a2 => ⟨"I.q32.a2"⟩
  | .I_q32_a3 => ⟨"I.q32.a3"⟩
  | .I_q32_a4 => ⟨"I.q32.a4"⟩
  | .I_q33_a1 => ⟨"I.q33.a1"⟩
  | .I_q33_a2 => ⟨"I.q33.a2"⟩
  | .I_q33_a3 => ⟨"I.q33.a3"⟩
  | .I_q33_a4 => ⟨"I.q33.a4"⟩
  | .I_q34_a1 => ⟨"I.q34.a1"⟩
  | .I_q34_a2 => ⟨"I.q34.a2"⟩
  | .I_q34_a3 => ⟨"I.q34.a3"⟩
  | .I_q35_a1 => ⟨"I.q35.a1"⟩
  | .I_q35_a2 => ⟨"I.q35.a2"⟩
  | .I_q36_a1 => ⟨"I.q36.a1"⟩
  | .I_q36_a2 => ⟨"I.q36.a2"⟩
  | .I_q36_a3 => ⟨"I.q36.a3"⟩
  | .I_q36_a4 => ⟨"I.q36.a4"⟩

/-- Objection tags up to the maximum objection count in this cluster (7 in `I.q36.a2` and `I.q36.a4`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5 | obj6 | obj7
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad septimum`) up to the maximum reply count in this cluster. -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4 | res5 | res6 | res7
  deriving DecidableEq, Repr

/-- Sed contra tags (`I.q32.a3` carries two `Sed contra` entries). -/
inductive SedContraTag where
  | sc1 | sc2
  deriving DecidableEq, Repr

/-- Unified disputatio target node accommodating both objections and qualified `Sed contra` entries (`I.q32.a3`). -/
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

/-- The five Trinitarian notions enumerated in `ST I, q. 32, a. 3`. -/
inductive NotioDivina where
  | innascibilitas
  | paternitas
  | filiatio
  | spiratioCommunis
  | processio
  deriving DecidableEq, Repr

/-- Four of the five notions are real relations (`innascibilitas` is a relation only by reduction). -/
def estRelatioNotio : NotioDivina → Bool
  | .innascibilitas   => false
  | .paternitas       => true
  | .filiatio         => true
  | .spiratioCommunis => true
  | .processio        => true

/-- Four of the five notions are personal properties (`spiratioCommunis` belongs to two Persons). -/
def estProprietasPersonalis : NotioDivina → Bool
  | .innascibilitas   => true
  | .paternitas       => true
  | .filiatio         => true
  | .spiratioCommunis => false
  | .processio        => true

/-- Three of the five notions are personal/constitutive of a Divine Person (`paternitas`, `filiatio`, `processio`). -/
def estNotioConstitutiva : NotioDivina → Bool
  | .innascibilitas   => false
  | .paternitas       => true
  | .filiatio         => true
  | .spiratioCommunis => false
  | .processio        => true

/-- Two modes in which truths pertain to Catholic faith (`ST I, q. 32, a. 4`). -/
inductive ModusPertinendiAdFidem where
  | directe
  | indirecte
  deriving DecidableEq, Repr

/-- Fourfold analogical modes of divine paternity toward creatures (`ST I, q. 33, a. 3`). -/
inductive ModusPaternitatisInCreaturis where
  | vestigium
  | imago
  | gratia
  | gloria
  deriving DecidableEq, Repr

/-- Three proper senses and one figurative sense of *verbum* (`ST I, q. 34, a. 1`). -/
inductive SensusVerbi where
  | conceptusIntellectus
  | voxSignificans
  | imaginatioVocis
  | resSignificataPerVerbum
  deriving DecidableEq, Repr

/-- Dual causal orientation of the preposition *per* (`ST I, q. 36, a. 3`). -/
inductive ModusCausalitatisPer where
  | auctoritasInRecto
  | auctoritasInObliquo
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

/-- Exact packet-grounded disputatio signature for each of the 17 articles in `I_Q32_Q36_DeDeoTrino`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q32_a1 => ⟨.I_q32_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q32_a2 => ⟨.I_q32_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q32_a3 => ⟨.I_q32_a3, 3, 2, 5, false, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .sc .sc1, .qualifiedSedContra),
       (.res5, .sc .sc2, .qualifiedSedContra)]⟩
  | .I_q32_a4 => ⟨.I_q32_a4, 2, 1, 0, false, [.obj1, .obj2], []⟩
  | .I_q33_a1 => ⟨.I_q33_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q33_a2 => ⟨.I_q33_a2, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q33_a3 => ⟨.I_q33_a3, 3, 1, 2, false, [.obj3],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise)]⟩
  | .I_q33_a4 => ⟨.I_q33_a4, 5, 1, 5, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise)]⟩
  | .I_q34_a1 => ⟨.I_q34_a1, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q34_a2 => ⟨.I_q34_a2, 5, 1, 5, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise)]⟩
  | .I_q34_a3 => ⟨.I_q34_a3, 5, 1, 5, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise)]⟩
  | .I_q35_a1 => ⟨.I_q35_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q35_a2 => ⟨.I_q35_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q36_a1 => ⟨.I_q36_a1, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q36_a2 => ⟨.I_q36_a2, 7, 1, 7, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise),
       (.res6, .obj .obj6, .distinguishedSecundumQuid),
       (.res7, .obj .obj7, .refutedPremise)]⟩
  | .I_q36_a3 => ⟨.I_q36_a3, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q36_a4 => ⟨.I_q36_a4, 7, 1, 7, true, [],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise),
       (.res4, .obj .obj4, .refutedPremise),
       (.res5, .obj .obj5, .refutedPremise),
       (.res6, .obj .obj6, .refutedPremise),
       (.res7, .obj .obj7, .refutedPremise)]⟩

/-! ## Canonical Carrier State (`I_Q32_Q36_DeDeoTrinoState`) -/

/--
@provenance st_id="I.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Essentia", "RelatioRealis", "Paternitas", "Filiatio", "Spiratio", "Ratio"]
@english_summary "Open canonical state record for ST I, qq. 32-36 (17 articles). All substantive Thomistic theses are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ cleanly and flip individual fields to construct counterfeit-satisfiable OBJ-*/MUT-* mutants."
-/
structure I_Q32_Q36_DeDeoTrinoState where
  -- Explicit isolated bridge assumptions (IP-0321..IP-0325)
  ip                                          : ImplicitPremisesI_Q32_Q36_DeDeoTrino
  -- Core Kernel backbones
  EssentiaDivina                              : Type
  sysTrin                                     : SystemaTrinitarium EssentiaDivina
  ordoModalis                                 : OrdoModalis
  distinctioNotionalis                        : DistinctioReEtRatione Ratio
  -- Many-to-many Disputatio interface
  hasObjection                                : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                                : ArticulusCluster → SedContraTag → Prop
  hasReply                                    : ArticulusCluster → ReplyTag → Prop
  replyResolvesTarget                         : ArticulusCluster → ReplyTag → DisputatioTarget → ResolutionMode → Prop
  directRespondeoResolves                     : ArticulusCluster → ObjectionTag → Prop
  -- Question 32: De cognitione divinarum personarum (a.1-a.4)
  trinitasCognoscibilisRationeNaturali        : Prop
  unitasEssentiaeCognoscibilisRatione         : Prop
  distinctioPersonarumCognoscibilisRatione    : Prop
  virtusCreativaCommunisTrinitati             : Prop
  derogatFideiProbareTrinitatem               : Prop
  rationesCongruaeTrinitatis                  : Prop
  suntNotionesInDivinis                       : Prop
  errorPraepositiviRefutatus                  : Prop
  modusSignificandiAbstractusEtConcretus      : Prop
  notionesNonPraeiudicantSimplicitati         : Prop
  paterDuabusRelationibusRefertur             : Prop
  notioPertinetAd                             : NotioDivina → PersonaDivina → Prop
  numerusNotionumQuinque                      : Prop
  quattuorRelationesInNotionibus              : Prop
  quattuorProprietatesInNotionibus            : Prop
  tresNotionesPersonales                      : Prop
  innascibilitasRelatioPerReductionem         : Prop
  spiratioCommunisNonProprietas               : Prop
  pertinetAdFidem                             : ModusPertinendiAdFidem → Prop
  licetOpinariCircaNotionesSineContraFidem    : Prop
  opinioContraFidemVelPertinaxHaeresis        : Prop
  ecclesiaDeterminanteNonLicetErrare          : Prop
  -- Question 33: De persona Patris (a.1-a.4)
  principiumSignificatUndeProcedit            : Prop
  paterEstPrincipium                          : Prop
  principiumSinePrioriEtPosteriori            : Prop
  principiumNonImportatCausamInDivinis        : Prop
  nomenPropriumPersonaeDistinguit             : Prop
  paterEstNomenPropriumPersonaePatris         : Prop
  paternitasDistinguitPatrem                  : Prop
  perPriusUbiRatioPerfecteSalvatur            : Prop
  analogiaPaternitatis                        : AnalogiaEntis
  unaNaturaPatrisEtFilii                      : Prop
  paternitasPerfecteInDivinis                 : Prop
  paternitasInCreaturis                       : ModusPaternitatisInCreaturis → Prop
  paterPerPriusPersonaliterQuamEssentialiter  : Prop
  paterPrincipiumNonDePrincipio               : Prop
  filiusPrincipiumDePrincipio                 : Prop
  ingenitumPropriumPatri                      : Prop
  innascibilitasSignificatFontalemPlenitudinem : Prop
  -- Question 34: De persona Filii / Verbum (a.1-a.3)
  verbumProprieConceptusIntellectus           : Prop
  verbumImportatProcessionemAbAlio            : Prop
  verbumInDivinisPersonaliter                 : Prop
  verbumInDivinisEssentialiter                : Prop
  sensusVerbiOrdo                             : SensusVerbi → Nat
  verbumSignificatEmanationemIntellectus      : Prop
  filiusProceditUtVerbumPerIntellectum        : Prop
  verbumEstNomenPropriumFilii                 : Prop
  deusCognoscendoSeCognoscitCreaturas         : Prop
  verbumExpressivumPatris                      : Prop
  verbumExpressivumEtOperativumCreaturarum    : Prop
  verbumImportatRespectumAdCreaturas          : Prop
  -- Question 35: De Imagine (a.1-a.2)
  imagoExigitSimilitudinemSpeciei             : Prop
  imagoExigitOriginemAbExemplari              : Prop
  processioInDivinisAdPersonasPertinet        : Prop
  imagoInDivinisPersonaliter                  : Prop
  imagoInDivinisEssentialiter                 : Prop
  imagoEstPropriaFilii                        : Prop
  imagoEstPropriaSpiritusSancti               : Prop
  verbumExSuaRationeSimileSpeciei             : Prop
  amorNonExSuaRationeSimileSpeciei            : Prop
  -- Question 36: De persona Spiritus Sancti (a.1-a.4)
  processioAmorisInnominata                   : Prop
  spiritusSanctusAccommodatumScripturae       : Prop
  spiritusSanctusPropriumTertiaePersonae      : Prop
  communitasSpiritusEtSanctitatis             : Prop
  spiritusSignificatImpulsumAmoris            : Prop
  spiritusSanctusProceditAFilio               : Prop
  distinctioPersonarumSolaOppositioneRelationis : Prop
  amorProceditAVerbo                          : Prop
  ordoImmaterialiumAbUnoPrincipio             : Prop
  filiusProceditASpirituSancto                : Prop
  praepositioPerDesignatPrincipium            : ModusCausalitatisPer → Prop
  filiusAccipitAPatreQuodSpiritusAbEoProcedat : Prop
  paterSpiratSpiritumPerFilium                : Prop
  spiritusSanctusProceditAPatrePerFilium      : Prop
  paterEtFiliusUnumUbiNonOppositioRelationis  : Prop
  paterEtFiliusOpponunturInSpiratione         : Prop
  paterEtFiliusUnumPrincipiumSpiritusSancti   : Prop
  principiumSignificaturPerModumSubstantivi   : Prop
  unitasFormaeSpirativae                      : Prop

/-! ## Modular Components of `RespondeoBody` -/

/-- All five explicit bridge premises (`IP-0321`..`IP-0325`) are engaged in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q32_Q36_DeDeoTrinoState) : Prop :=
  M.ip.ip_0321_effect_to_common_cause_epistemic_limit ∧
  M.ip.ip_0322_modus_significandi_abstract_concrete ∧
  M.ip.ip_0323_priority_of_perfect_exemplar_and_principle ∧
  M.ip.ip_0324_verbum_cordis_and_origin_based_image ∧
  M.ip.ip_0325_intellect_before_will_and_immaterial_order

/-- Non-bijective *Disputatio* structure of `I.q32.a3`, `I.q32.a4`, and `I.q33.a3`. -/
def DisputatioNonBijective (M : I_Q32_Q36_DeDeoTrinoState) : Prop :=
  -- I.q32.a3 [NON-BIJ]: 3 OBJ, 2 SC, 5 RES (res4 qualifies SC_1, res5 qualifies SC_2)
  (M.hasObjection .I_q32_a3 .obj1 ∧
   M.hasObjection .I_q32_a3 .obj2 ∧
   M.hasObjection .I_q32_a3 .obj3 ∧
   M.hasSedContra .I_q32_a3 .sc1 ∧
   M.hasSedContra .I_q32_a3 .sc2 ∧
   M.hasReply .I_q32_a3 .res1 ∧
   M.hasReply .I_q32_a3 .res2 ∧
   M.hasReply .I_q32_a3 .res3 ∧
   M.hasReply .I_q32_a3 .res4 ∧
   M.hasReply .I_q32_a3 .res5 ∧
   M.replyResolvesTarget .I_q32_a3 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolvesTarget .I_q32_a3 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolvesTarget .I_q32_a3 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolvesTarget .I_q32_a3 .res4 (.sc .sc1) .qualifiedSedContra ∧
   M.replyResolvesTarget .I_q32_a3 .res5 (.sc .sc2) .qualifiedSedContra ∧
   (∀ o, ¬ M.directRespondeoResolves .I_q32_a3 o)) ∧
  -- I.q32.a4 [NON-BIJ]: 2 OBJ, 1 SC, 0 RES (direct Respondeo resolution of obj1 & obj2)
  (M.hasObjection .I_q32_a4 .obj1 ∧
   M.hasObjection .I_q32_a4 .obj2 ∧
   M.hasSedContra .I_q32_a4 .sc1 ∧
   (∀ r, ¬ M.hasReply .I_q32_a4 r) ∧
   M.directRespondeoResolves .I_q32_a4 .obj1 ∧
   M.directRespondeoResolves .I_q32_a4 .obj2) ∧
  -- I.q33.a3 [NON-BIJ]: 3 OBJ, 1 SC, 2 RES (res1->obj1, res2->obj2; direct Respondeo resolves obj3)
  (M.hasObjection .I_q33_a3 .obj1 ∧
   M.hasObjection .I_q33_a3 .obj2 ∧
   M.hasObjection .I_q33_a3 .obj3 ∧
   M.hasSedContra .I_q33_a3 .sc1 ∧
   M.hasReply .I_q33_a3 .res1 ∧
   M.hasReply .I_q33_a3 .res2 ∧
   (∀ r, r ≠ .res1 → r ≠ .res2 → ¬ M.hasReply .I_q33_a3 r) ∧
   M.replyResolvesTarget .I_q33_a3 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolvesTarget .I_q33_a3 .res2 (.obj .obj2) .refutedPremise ∧
   ¬ M.directRespondeoResolves .I_q33_a3 .obj1 ∧
   ¬ M.directRespondeoResolves .I_q33_a3 .obj2 ∧
   M.directRespondeoResolves .I_q33_a3 .obj3)

/-- Bijective *Disputatio* resolutions for the remaining 14 articles in `I_Q32_Q36_DeDeoTrino`. -/
def DisputatioBijective (M : I_Q32_Q36_DeDeoTrinoState) : Prop :=
  -- I.q32.a1
  M.replyResolvesTarget .I_q32_a1 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q32_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q32_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
  -- I.q32.a2
  M.replyResolvesTarget .I_q32_a2 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q32_a2 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q32_a2 .res3 (.obj .obj3) .refutedPremise ∧
  -- I.q33.a1
  M.replyResolvesTarget .I_q33_a1 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q33_a1 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q33_a1 .res3 (.obj .obj3) .refutedPremise ∧
  -- I.q33.a2
  M.replyResolvesTarget .I_q33_a2 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q33_a2 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q33_a2 .res3 (.obj .obj3) .refutedPremise ∧
  M.replyResolvesTarget .I_q33_a2 .res4 (.obj .obj4) .refutedPremise ∧
  -- I.q33.a4
  M.replyResolvesTarget .I_q33_a4 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q33_a4 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q33_a4 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q33_a4 .res4 (.obj .obj4) .refutedPremise ∧
  M.replyResolvesTarget .I_q33_a4 .res5 (.obj .obj5) .refutedPremise ∧
  -- I.q34.a1
  M.replyResolvesTarget .I_q34_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q34_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q34_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q34_a1 .res4 (.obj .obj4) .refutedPremise ∧
  -- I.q34.a2
  M.replyResolvesTarget .I_q34_a2 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q34_a2 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q34_a2 .res3 (.obj .obj3) .refutedPremise ∧
  M.replyResolvesTarget .I_q34_a2 .res4 (.obj .obj4) .refutedPremise ∧
  M.replyResolvesTarget .I_q34_a2 .res5 (.obj .obj5) .refutedPremise ∧
  -- I.q34.a3
  M.replyResolvesTarget .I_q34_a3 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q34_a3 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q34_a3 .res3 (.obj .obj3) .refutedPremise ∧
  M.replyResolvesTarget .I_q34_a3 .res4 (.obj .obj4) .refutedPremise ∧
  M.replyResolvesTarget .I_q34_a3 .res5 (.obj .obj5) .refutedPremise ∧
  -- I.q35.a1
  M.replyResolvesTarget .I_q35_a1 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q35_a1 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q35_a1 .res3 (.obj .obj3) .refutedPremise ∧
  -- I.q35.a2
  M.replyResolvesTarget .I_q35_a2 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q35_a2 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q35_a2 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
  -- I.q36.a1
  M.replyResolvesTarget .I_q36_a1 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q36_a1 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q36_a1 .res3 (.obj .obj3) .refutedPremise ∧
  -- I.q36.a2
  M.replyResolvesTarget .I_q36_a2 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q36_a2 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q36_a2 .res3 (.obj .obj3) .refutedPremise ∧
  M.replyResolvesTarget .I_q36_a2 .res4 (.obj .obj4) .refutedPremise ∧
  M.replyResolvesTarget .I_q36_a2 .res5 (.obj .obj5) .refutedPremise ∧
  M.replyResolvesTarget .I_q36_a2 .res6 (.obj .obj6) .distinguishedSecundumQuid ∧
  M.replyResolvesTarget .I_q36_a2 .res7 (.obj .obj7) .refutedPremise ∧
  -- I.q36.a3
  M.replyResolvesTarget .I_q36_a3 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q36_a3 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q36_a3 .res3 (.obj .obj3) .refutedPremise ∧
  M.replyResolvesTarget .I_q36_a3 .res4 (.obj .obj4) .refutedPremise ∧
  -- I.q36.a4
  M.replyResolvesTarget .I_q36_a4 .res1 (.obj .obj1) .refutedPremise ∧
  M.replyResolvesTarget .I_q36_a4 .res2 (.obj .obj2) .refutedPremise ∧
  M.replyResolvesTarget .I_q36_a4 .res3 (.obj .obj3) .refutedPremise ∧
  M.replyResolvesTarget .I_q36_a4 .res4 (.obj .obj4) .refutedPremise ∧
  M.replyResolvesTarget .I_q36_a4 .res5 (.obj .obj5) .refutedPremise ∧
  M.replyResolvesTarget .I_q36_a4 .res6 (.obj .obj6) .refutedPremise ∧
  M.replyResolvesTarget .I_q36_a4 .res7 (.obj .obj7) .refutedPremise

/-- Full many-to-many *Disputatio* well-formedness across all 17 articles. -/
def DisputatioWellFormed (M : I_Q32_Q36_DeDeoTrinoState) : Prop :=
  (∀ a o, M.hasObjection a o →
    (∃ r m, M.hasReply a r ∧ M.replyResolvesTarget a r (.obj o) m) ∨
    M.directRespondeoResolves a o) ∧
  (∀ a r t m, M.replyResolvesTarget a r t m → (r, t, m) ∈ (disputatioOf a).replyMappings) ∧
  DisputatioNonBijective M ∧
  DisputatioBijective M

/-! ### Per-Question Core Doctrinal Predicates (`CoreQ32` .. `CoreQ36`) -/

/-- Core Thomistic doctrine for Question 32: *De cognitione divinarum personarum* (`I.q32.a1`–`I.q32.a4`). -/
def CoreQ32_CognitioPersonarum (M : I_Q32_Q36_DeDeoTrinoState) : Prop :=
  -- a.1: Impossibility of knowing the Trinity by natural reason
  (¬ M.trinitasCognoscibilisRationeNaturali ∧
   M.unitasEssentiaeCognoscibilisRatione ∧
   ¬ M.distinctioPersonarumCognoscibilisRatione ∧
   M.virtusCreativaCommunisTrinitati ∧
   M.derogatFideiProbareTrinitatem ∧
   M.ordoModalis.conveniens M.rationesCongruaeTrinitatis ∧
   ¬ M.ordoModalis.necessariumAbsolute M.rationesCongruaeTrinitatis) ∧
  -- a.2: Existence of notions in God without prejudice to simplicity
  (M.suntNotionesInDivinis ∧
   M.errorPraepositiviRefutatus ∧
   M.modusSignificandiAbstractusEtConcretus ∧
   M.notionesNonPraeiudicantSimplicitati ∧
   M.paterDuabusRelationibusRefertur ∧
   M.distinctioNotionalis.idemRe ⟨"paternitas"⟩ ⟨"Pater"⟩ ∧
   M.distinctioNotionalis.differensRatione ⟨"paternitas"⟩ ⟨"Pater"⟩) ∧
  -- a.3: Five notions, four relations, four properties, three personal notions
  (M.numerusNotionumQuinque ∧
   M.quattuorRelationesInNotionibus ∧
   M.quattuorProprietatesInNotionibus ∧
   M.tresNotionesPersonales ∧
   M.innascibilitasRelatioPerReductionem ∧
   M.spiratioCommunisNonProprietas ∧
   M.notioPertinetAd .innascibilitas .pater ∧
   M.notioPertinetAd .paternitas .pater ∧
   M.notioPertinetAd .filiatio .filius ∧
   M.notioPertinetAd .spiratioCommunis .pater ∧
   M.notioPertinetAd .spiratioCommunis .filius ∧
   ¬ M.notioPertinetAd .spiratioCommunis .spiritusSanctus ∧
   M.notioPertinetAd .processio .spiritusSanctus) ∧
  -- a.4: Lawfulness of divergent opinions on notions unless against faith or obstinate
  (M.pertinetAdFidem .directe ∧
   M.pertinetAdFidem .indirecte ∧
   M.licetOpinariCircaNotionesSineContraFidem ∧
   M.opinioContraFidemVelPertinaxHaeresis ∧
   M.ecclesiaDeterminanteNonLicetErrare)

/-- Core Thomistic doctrine for Question 33: *De persona Patris* (`I.q33.a1`–`I.q33.a4`). -/
def CoreQ33_PersonaPatris (M : I_Q32_Q36_DeDeoTrinoState) : Prop :=
  -- a.1: Father as principle (without temporal priority or causality)
  (M.principiumSignificatUndeProcedit ∧
   M.paterEstPrincipium ∧
   M.principiumSinePrioriEtPosteriori ∧
   M.principiumNonImportatCausamInDivinis) ∧
  -- a.2: "Father" as the proper personal name of the First Person
  (M.nomenPropriumPersonaeDistinguit ∧
   M.paterEstNomenPropriumPersonaePatris ∧
   M.paternitasDistinguitPatrem ∧
   M.sysTrin.relatioConstitutiva .pater = .paternitas) ∧
  -- a.3: "Father" applied *per prius* personally than essentially to creatures
  (M.perPriusUbiRatioPerfecteSalvatur ∧
   M.analogiaPaternitatis = .analogiaAttributionis ∧
   M.unaNaturaPatrisEtFilii ∧
   M.paternitasPerfecteInDivinis ∧
   (∀ m : ModusPaternitatisInCreaturis, M.paternitasInCreaturis m) ∧
   M.paterPerPriusPersonaliterQuamEssentialiter) ∧
  -- a.4: Unbegotten (*innascibilitas*) proper to the Father as principle not from a principle
  (M.paterPrincipiumNonDePrincipio ∧
   M.filiusPrincipiumDePrincipio ∧
   M.ingenitumPropriumPatri ∧
   M.innascibilitasSignificatFontalemPlenitudinem)

/-- Core Thomistic doctrine for Question 34: *De persona Filii (Verbum)* (`I.q34.a1`–`I.q34.a3`). -/
def CoreQ34_PersonaFiliiVerbum (M : I_Q32_Q36_DeDeoTrinoState) : Prop :=
  -- a.1: "Word" in God taken properly is personal, never essential
  (M.verbumProprieConceptusIntellectus ∧
   M.verbumImportatProcessionemAbAlio ∧
   M.verbumInDivinisPersonaliter ∧
   ¬ M.verbumInDivinisEssentialiter ∧
   M.sensusVerbiOrdo .conceptusIntellectus < M.sensusVerbiOrdo .voxSignificans ∧
   M.sensusVerbiOrdo .voxSignificans < M.sensusVerbiOrdo .imaginatioVocis ∧
   M.sensusVerbiOrdo .imaginatioVocis < M.sensusVerbiOrdo .resSignificataPerVerbum) ∧
  -- a.2: "Word" is the proper name of the Son alone
  (M.verbumSignificatEmanationemIntellectus ∧
   M.filiusProceditUtVerbumPerIntellectum ∧
   M.verbumEstNomenPropriumFilii ∧
   M.sysTrin.relatioConstitutiva .filius = .filiatio) ∧
  -- a.3: "Word" imports cognitive and operative relation to creatures
  (M.deusCognoscendoSeCognoscitCreaturas ∧
   M.verbumExpressivumPatris ∧
   M.verbumExpressivumEtOperativumCreaturarum ∧
   M.verbumImportatRespectumAdCreaturas)

/-- Core Thomistic doctrine for Question 35: *De Imagine* (`I.q35.a1`–`I.q35.a2`). -/
def CoreQ35_Imago (M : I_Q32_Q36_DeDeoTrinoState) : Prop :=
  -- a.1: "Image" in God is a personal name
  (M.imagoExigitSimilitudinemSpeciei ∧
   M.imagoExigitOriginemAbExemplari ∧
   M.processioInDivinisAdPersonasPertinet ∧
   M.imagoInDivinisPersonaliter ∧
   ¬ M.imagoInDivinisEssentialiter) ∧
  -- a.2: "Image" is proper to the Son, not the Holy Spirit
  (M.imagoEstPropriaFilii ∧
   ¬ M.imagoEstPropriaSpiritusSancti ∧
   M.verbumExSuaRationeSimileSpeciei ∧
   M.amorNonExSuaRationeSimileSpeciei)

/-- Core Thomistic doctrine for Question 36: *De persona Spiritus Sancti* (`I.q36.a1`–`I.q36.a4`). -/
def CoreQ36_PersonaSpiritusSancti (M : I_Q32_Q36_DeDeoTrinoState) : Prop :=
  -- a.1: "Holy Ghost" accommodated as the proper name of the Third Person
  (M.processioAmorisInnominata ∧
   M.spiritusSanctusAccommodatumScripturae ∧
   M.spiritusSanctusPropriumTertiaePersonae ∧
   M.communitasSpiritusEtSanctitatis ∧
   M.spiritusSignificatImpulsumAmoris ∧
   M.sysTrin.relatioConstitutiva .spiritusSanctus = .spiratioPassiva) ∧
  -- a.2: Procession of the Holy Spirit from the Son (*Filioque*)
  (M.spiritusSanctusProceditAFilio ∧
   M.distinctioPersonarumSolaOppositioneRelationis ∧
   M.amorProceditAVerbo ∧
   M.ordoImmaterialiumAbUnoPrincipio ∧
   ¬ M.filiusProceditASpirituSancto) ∧
  -- a.3: Procession from the Father through the Son (*per Filium*)
  ((∀ c : ModusCausalitatisPer, M.praepositioPerDesignatPrincipium c) ∧
   M.filiusAccipitAPatreQuodSpiritusAbEoProcedat ∧
   M.paterSpiratSpiritumPerFilium ∧
   M.spiritusSanctusProceditAPatrePerFilium) ∧
  -- a.4: Father and Son are one principle of the Holy Spirit
  (M.paterEtFiliusUnumUbiNonOppositioRelationis ∧
   ¬ M.paterEtFiliusOpponunturInSpiratione ∧
   M.paterEtFiliusUnumPrincipiumSpiritusSancti ∧
   M.principiumSignificaturPerModumSubstantivi ∧
   M.unitasFormaeSpirativae)

/--
Canonical restrictive `RespondeoBody` for cluster `I_Q32_Q36_DeDeoTrino`.
Conjoins the active `ImplicitPremises` (`IP-0321`..`IP-0325`), full packet-faithful
many-to-many *Disputatio* structure (including the 3 non-bijective articles),
and all core doctrinal theses of ST I, qq. 32–36.
-/
def RespondeoBody (M : I_Q32_Q36_DeDeoTrinoState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ32_CognitioPersonarum M ∧
  CoreQ33_PersonaPatris M ∧
  CoreQ34_PersonaFiliiVerbum M ∧
  CoreQ35_Imago M ∧
  CoreQ36_PersonaSpiritusSancti M

/-! ## Per-Article Proved Theorems (17 Articles) -/

/--
@provenance st_id="I.q32.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Essentia", "Virtus", "Ratio", "Conveniens", "NecessariumAbsolute"]
@english_summary "Natural reason cannot attain knowledge of the Trinity of divine Persons, because creatures manifest only creative power common to the unity of essence; rational persuasions yield only post-faith fittingness (conveniens), not absolute demonstration, lest faith be derogated."
-/
theorem thm_I_q32_a1 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    ¬ M.trinitasCognoscibilisRationeNaturali ∧
    M.unitasEssentiaeCognoscibilisRatione ∧
    ¬ M.distinctioPersonarumCognoscibilisRatione ∧
    M.virtusCreativaCommunisTrinitati ∧
    M.derogatFideiProbareTrinitatem ∧
    M.ordoModalis.conveniens M.rationesCongruaeTrinitatis ∧
    ¬ M.ordoModalis.necessariumAbsolute M.rationesCongruaeTrinitatis ∧
    M.ordoModalis.possibile M.rationesCongruaeTrinitatis ∧
    (∀ p q : PersonaDivina, M.sysTrin.essentiaPersonae p = M.sysTrin.essentiaPersonae q) ∧
    M.replyResolvesTarget .I_q32_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q32_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q32_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, hQ32, _, _, _, _⟩ := hB
  rcases hQ32.1 with ⟨hNotNat, hUnit, hNotDist, hVirt, hDer, hConv, hNotNec⟩
  rcases hDisp.2.2.2 with ⟨hR1, hR2, hR3, _⟩
  refine ⟨hNotNat, hUnit, hNotDist, hVirt, hDer, hConv, hNotNec, ?_, ?_, hR1, hR2, hR3⟩
  · exact M.ordoModalis.conv_impl_poss M.rationesCongruaeTrinitatis hConv
  · intro p q
    rw [M.sysTrin.idemReCumEssentia p, M.sysTrin.idemReCumEssentia q]

/--
@provenance st_id="I.q32.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Ratio", "Simpliciter", "Paternitas", "RelatioRealis", "IdemRe", "DifferensRatione"]
@english_summary "Against Prepositivus, notions exist in God and are signified in the abstract according to our human mode of understanding without prejudicing divine simplicity, both to answer heretics and because the Father bears two real relations in one Person."
-/
theorem thm_I_q32_a2 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.suntNotionesInDivinis ∧
    M.errorPraepositiviRefutatus ∧
    M.modusSignificandiAbstractusEtConcretus ∧
    M.notionesNonPraeiudicantSimplicitati ∧
    M.paterDuabusRelationibusRefertur ∧
    M.distinctioNotionalis.idemRe ⟨"paternitas"⟩ ⟨"Pater"⟩ ∧
    M.distinctioNotionalis.differensRatione ⟨"paternitas"⟩ ⟨"Pater"⟩ ∧
    M.ip.ip_0322_modus_significandi_abstract_concrete ∧
    M.replyResolvesTarget .I_q32_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q32_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q32_a2 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ32, _, _, _, _⟩ := hB
  rcases hQ32.2.1 with ⟨hNot, hPraep, hMod, hSimp, hPat, hIdem, hDiff⟩
  rcases hDisp.2.2.2 with ⟨_, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hNot, hPraep, hMod, hSimp, hPat, hIdem, hDiff, hIP.2.1, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q32.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Paternitas", "Filiatio", "Spiratio", "RelatioRealis"]
@english_summary "There are exactly five notions in God (innascibility, paternity, filiation, common spiration, procession), of which four are relations, four are properties, and three are personal constitutive notions; non-bijective disputatio where RES_4 qualifies SC_1 and RES_5 (Ad quintum) qualifies SC_2."
-/
theorem thm_I_q32_a3 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.numerusNotionumQuinque ∧
    M.quattuorRelationesInNotionibus ∧
    M.quattuorProprietatesInNotionibus ∧
    M.tresNotionesPersonales ∧
    M.innascibilitasRelatioPerReductionem ∧
    M.spiratioCommunisNonProprietas ∧
    M.notioPertinetAd .innascibilitas .pater ∧
    M.notioPertinetAd .paternitas .pater ∧
    M.notioPertinetAd .filiatio .filius ∧
    M.notioPertinetAd .spiratioCommunis .pater ∧
    M.notioPertinetAd .spiratioCommunis .filius ∧
    ¬ M.notioPertinetAd .spiratioCommunis .spiritusSanctus ∧
    M.notioPertinetAd .processio .spiritusSanctus ∧
    estRelatioNotio .innascibilitas = false ∧
    estProprietasPersonalis .spiratioCommunis = false ∧
    estNotioConstitutiva .paternitas = true ∧
    estNotioConstitutiva .filiatio = true ∧
    estNotioConstitutiva .processio = true ∧
    M.hasSedContra .I_q32_a3 .sc1 ∧
    M.hasSedContra .I_q32_a3 .sc2 ∧
    M.replyResolvesTarget .I_q32_a3 .res4 (.sc .sc1) .qualifiedSedContra ∧
    M.replyResolvesTarget .I_q32_a3 .res5 (.sc .sc2) .qualifiedSedContra := by
  obtain ⟨_, hDisp, hQ32, _, _, _, _⟩ := hB
  rcases hQ32.2.2.1 with ⟨h5, h4r, h4p, h3p, hInnR, hSpNP, hIPat, hPPat, hFFil, hSPat, hSFil, hNSS, hProc⟩
  rcases hDisp.2.2.1.1 with ⟨_, _, _, hSC1, hSC2, _, _, _, _, _, _, _, _, hR4, hR5, _⟩
  exact ⟨h5, h4r, h4p, h3p, hInnR, hSpNP, hIPat, hPPat, hFFil, hSPat, hSFil, hNSS, hProc,
    rfl, rfl, rfl, rfl, rfl, hSC1, hSC2, hR4, hR5⟩

/--
@provenance st_id="I.q32.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Truths belong to faith either directly or indirectly; divergent opinions about the notions are lawful when held without obstinacy and without intending or knowing consequences contrary to faith (non-bijective disputatio: 0 standalone replies, direct Respondeo resolution of OBJ_1 and OBJ_2)."
-/
theorem thm_I_q32_a4 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.pertinetAdFidem .directe ∧
    M.pertinetAdFidem .indirecte ∧
    M.licetOpinariCircaNotionesSineContraFidem ∧
    M.opinioContraFidemVelPertinaxHaeresis ∧
    M.ecclesiaDeterminanteNonLicetErrare ∧
    M.ip.ip_0321_effect_to_common_cause_epistemic_limit ∧
    (∀ r, ¬ M.hasReply .I_q32_a4 r) ∧
    M.directRespondeoResolves .I_q32_a4 .obj1 ∧
    M.directRespondeoResolves .I_q32_a4 .obj2 := by
  obtain ⟨hIP, hDisp, hQ32, _, _, _, _⟩ := hB
  rcases hQ32.2.2.2 with ⟨hDir, hInd, hLic, hHaer, hEccl⟩
  rcases hDisp.2.2.1.2.1 with ⟨_, _, _, hNoRep, hD1, hD2⟩
  exact ⟨hDir, hInd, hLic, hHaer, hEccl, hIP.1, hNoRep, hD1, hD2⟩

/--
@provenance st_id="I.q33.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Ratio", "Paternitas"]
@english_summary "The name 'principle' signifies strictly that whence another proceeds, without temporal priority or causal dependence; hence it belongs to the Father to be the principle."
-/
theorem thm_I_q33_a1 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.principiumSignificatUndeProcedit ∧
    M.paterEstPrincipium ∧
    M.principiumSinePrioriEtPosteriori ∧
    M.principiumNonImportatCausamInDivinis ∧
    M.ip.ip_0323_priority_of_perfect_exemplar_and_principle ∧
    M.replyResolvesTarget .I_q33_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q33_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q33_a1 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, hQ33, _, _, _⟩ := hB
  rcases hQ33.1 with ⟨hSig, hPat, hSine, hNonC⟩
  rcases hDisp.2.2.2 with ⟨_, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hSig, hPat, hSine, hNonC, hIP.2.2.1, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q33.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Paternitas", "Filiatio", "RelatioRealis", "RelatioOppositionis"]
@english_summary "Because the proper name of any person signifies that whereby the person is distinguished from all others, and paternity distinguishes the Father from Son and Spirit, 'Father' is properly the personal name of the First Person."
-/
theorem thm_I_q33_a2 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.nomenPropriumPersonaeDistinguit ∧
    M.paterEstNomenPropriumPersonaePatris ∧
    M.paternitasDistinguitPatrem ∧
    M.sysTrin.relatioConstitutiva .pater = .paternitas ∧
    M.sysTrin.relatioConstitutiva .pater ≠ M.sysTrin.relatioConstitutiva .filius ∧
    M.sysTrin.relatioConstitutiva .pater ≠ M.sysTrin.relatioConstitutiva .spiritusSanctus ∧
    relatioOppositionis RelatioRealis.paternitas RelatioRealis.filiatio = true ∧
    M.replyResolvesTarget .I_q33_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q33_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q33_a2 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q33_a2 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ33, _, _, _⟩ := hB
  rcases hQ33.2.1 with ⟨hDist, hNom, hPat, hRel⟩
  rcases hDisp.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, hR1, hR2, hR3, hR4, _⟩
  refine ⟨hDist, hNom, hPat, hRel, ?_, ?_, filiatio_opponitur_paternitati, hR1, hR2, hR3, hR4⟩
  · exact M.sysTrin.distinctioOppositione .pater .filius (by decide)
  · exact M.sysTrin.distinctioOppositione .pater .spiritusSanctus (by decide)

/--
@provenance st_id="I.q33.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Natura", "Paternitas", "Filiatio", "Ratio"]
@english_summary "A name is predicated per prius where its complete ratio is found perfectly; because Father and Son share one divine nature, 'Father' is applied to God firstly as a personal name and only analogically to creatures (non-bijective disputatio: 2 replies plus direct Respondeo resolution of OBJ_3)."
-/
theorem thm_I_q33_a3 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.perPriusUbiRatioPerfecteSalvatur ∧
    M.analogiaPaternitatis = .analogiaAttributionis ∧
    M.analogiaPaternitatis ≠ .univocum ∧
    M.analogiaPaternitatis ≠ .aequivocum ∧
    M.unaNaturaPatrisEtFilii ∧
    M.paternitasPerfecteInDivinis ∧
    (∀ m : ModusPaternitatisInCreaturis, M.paternitasInCreaturis m) ∧
    M.paterPerPriusPersonaliterQuamEssentialiter ∧
    M.replyResolvesTarget .I_q33_a3 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q33_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.directRespondeoResolves .I_q33_a3 .obj3 ∧
    (∀ r, r ≠ .res1 → r ≠ .res2 → ¬ M.hasReply .I_q33_a3 r) := by
  obtain ⟨_, hDisp, _, hQ33, _, _, _⟩ := hB
  rcases hQ33.2.2.1 with ⟨hPer, hAna, hUna, hPerf, hCreat, hPrius⟩
  rcases hDisp.2.2.1.2.2 with ⟨_, _, _, _, _, _, hNoMore, hR1, hR2, _, _, hD3⟩
  refine ⟨hPer, hAna, ?_, ?_, hUna, hPerf, hCreat, hPrius, hR1, hR2, hD3, hNoMore⟩
  · rw [hAna]; decide
  · rw [hAna]; decide

/--
@provenance st_id="I.q33.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Paternitas", "Simpliciter", "SecundumQuid"]
@english_summary "In God (without temporal priority) there is a principle not from a principle (the Father) and a principle from a principle (the Son); being unbegotten (innascibility) is proper to the Father and signifies His fontal plenitude."
-/
theorem thm_I_q33_a4 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.paterPrincipiumNonDePrincipio ∧
    M.filiusPrincipiumDePrincipio ∧
    M.ingenitumPropriumPatri ∧
    M.innascibilitasSignificatFontalemPlenitudinem ∧
    M.replyResolvesTarget .I_q33_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q33_a4 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q33_a4 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q33_a4 .res4 (.obj .obj4) .refutedPremise ∧
    M.replyResolvesTarget .I_q33_a4 .res5 (.obj .obj5) .refutedPremise := by
  obtain ⟨_, hDisp, _, hQ33, _, _, _⟩ := hB
  rcases hQ33.2.2.2 with ⟨hPat, hFil, hIng, hFont⟩
  rcases hDisp.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, hR4, hR5, _⟩
  exact ⟨hPat, hFil, hIng, hFont, hR1, hR2, hR3, hR4, hR5⟩

/--
@provenance st_id="I.q34.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Ratio", "SecundumQuid"]
@english_summary "Properly taken, 'Word' in God signifies the interior concept of the intellect proceeding from the knower; since proceeding from another pertains to personal origin, 'Word' in God is said personally and never essentially."
-/
theorem thm_I_q34_a1 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.verbumProprieConceptusIntellectus ∧
    M.verbumImportatProcessionemAbAlio ∧
    M.verbumInDivinisPersonaliter ∧
    ¬ M.verbumInDivinisEssentialiter ∧
    M.sensusVerbiOrdo .conceptusIntellectus < M.sensusVerbiOrdo .voxSignificans ∧
    M.sensusVerbiOrdo .voxSignificans < M.sensusVerbiOrdo .imaginatioVocis ∧
    M.sensusVerbiOrdo .imaginatioVocis < M.sensusVerbiOrdo .resSignificataPerVerbum ∧
    M.ip.ip_0324_verbum_cordis_and_origin_based_image ∧
    M.replyResolvesTarget .I_q34_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q34_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q34_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q34_a1 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, hQ34, _, _⟩ := hB
  rcases hQ34.1 with ⟨hCon, hProc, hPers, hNotEss, hO1, hO2, hO3⟩
  rcases hDisp.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, hR4, _⟩
  exact ⟨hCon, hProc, hPers, hNotEss, hO1, hO2, hO3, hIP.2.2.2.1, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q34.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Filiatio", "RelatioRealis"]
@english_summary "Because 'Word' in God signifies an emanation of the intellect, and the Person proceeding by way of intellect (generation) is the Son, 'Word' is the proper name of the Son alone."
-/
theorem thm_I_q34_a2 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.verbumSignificatEmanationemIntellectus ∧
    M.filiusProceditUtVerbumPerIntellectum ∧
    M.verbumEstNomenPropriumFilii ∧
    M.sysTrin.relatioConstitutiva .filius = .filiatio ∧
    M.replyResolvesTarget .I_q34_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q34_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q34_a2 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q34_a2 .res4 (.obj .obj4) .refutedPremise ∧
    M.replyResolvesTarget .I_q34_a2 .res5 (.obj .obj5) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ34, _, _⟩ := hB
  rcases hQ34.2.1 with ⟨hEm, hFil, hNom, hRel⟩
  rcases hDisp.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, hR4, hR5, _⟩
  exact ⟨hEm, hFil, hNom, hRel, hR1, hR2, hR3, hR4, hR5⟩

/--
@provenance st_id="I.q34.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Ratio", "Essentia"]
@english_summary "By knowing Himself, God knows every creature; hence His one Word is expressive of the Father alone cognitively, yet both expressive and operative with respect to creatures, importing relation to creatures."
-/
theorem thm_I_q34_a3 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.deusCognoscendoSeCognoscitCreaturas ∧
    M.verbumExpressivumPatris ∧
    M.verbumExpressivumEtOperativumCreaturarum ∧
    M.verbumImportatRespectumAdCreaturas ∧
    M.replyResolvesTarget .I_q34_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q34_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q34_a3 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q34_a3 .res4 (.obj .obj4) .refutedPremise ∧
    M.replyResolvesTarget .I_q34_a3 .res5 (.obj .obj5) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ34, _, _⟩ := hB
  rcases hQ34.2.2 with ⟨hCog, hExpP, hExpC, hResp⟩
  rcases hDisp.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, hR4, hR5, _⟩
  exact ⟨hCog, hExpP, hExpC, hResp, hR1, hR2, hR3, hR4, hR5⟩

/--
@provenance st_id="I.q35.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Ratio"]
@english_summary "A true image requires both similitude of species (or specific sign) and real origin from its exemplar; because origin in God belongs to the Persons, 'Image' is a personal name."
-/
theorem thm_I_q35_a1 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.imagoExigitSimilitudinemSpeciei ∧
    M.imagoExigitOriginemAbExemplari ∧
    M.processioInDivinisAdPersonasPertinet ∧
    M.imagoInDivinisPersonaliter ∧
    ¬ M.imagoInDivinisEssentialiter ∧
    M.replyResolvesTarget .I_q35_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q35_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q35_a1 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ35, _⟩ := hB
  rcases hQ35.1 with ⟨hSim, hOrig, hProc, hPers, hNotEss⟩
  rcases hDisp.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hSim, hOrig, hProc, hPers, hNotEss, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q35.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Filiatio", "Ratio"]
@english_summary "'Image' is proper to the Son and not the Holy Spirit because the Son proceeds as Word—to whose ratio likeness of species belongs essentially—whereas this does not belong essentially to love."
-/
theorem thm_I_q35_a2 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.imagoEstPropriaFilii ∧
    ¬ M.imagoEstPropriaSpiritusSancti ∧
    M.verbumExSuaRationeSimileSpeciei ∧
    M.amorNonExSuaRationeSimileSpeciei ∧
    PersonaDivina.filius ≠ PersonaDivina.spiritusSanctus ∧
    M.replyResolvesTarget .I_q35_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q35_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q35_a2 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, hQ35, _⟩ := hB
  rcases hQ35.2 with ⟨hFil, hNotSS, hVerb, hAmor⟩
  rcases hDisp.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hFil, hNotSS, hVerb, hAmor, by decide, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q36.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Spiratio", "RelatioRealis"]
@english_summary "Because the procession of love in God lacks an intrinsic proper name, Scripture accommodates 'Holy Ghost' as the proper name of the Third Person, fitting both what is common to Father and Son (Spirit and Holy) and love's impulsive ordering toward God."
-/
theorem thm_I_q36_a1 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.processioAmorisInnominata ∧
    M.spiritusSanctusAccommodatumScripturae ∧
    M.spiritusSanctusPropriumTertiaePersonae ∧
    M.communitasSpiritusEtSanctitatis ∧
    M.spiritusSignificatImpulsumAmoris ∧
    M.sysTrin.relatioConstitutiva .spiritusSanctus = .spiratioPassiva ∧
    M.replyResolvesTarget .I_q36_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q36_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q36_a1 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, _, hQ36⟩ := hB
  rcases hQ36.1 with ⟨hInn, hAcc, hProp, hComm, hImp, hRel⟩
  rcases hDisp.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hInn, hAcc, hProp, hComm, hImp, hRel, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q36.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Spiratio", "RelatioRealis", "RelatioOppositionis"]
@english_summary "The Holy Spirit necessarily proceeds from the Son (Filioque), because divine Persons are distinguished solely by opposite relations of origin, love proceeds from Word, and immaterial realities from one Father require mutual order of origin."
-/
theorem thm_I_q36_a2 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.spiritusSanctusProceditAFilio ∧
    M.distinctioPersonarumSolaOppositioneRelationis ∧
    M.amorProceditAVerbo ∧
    M.ordoImmaterialiumAbUnoPrincipio ∧
    ¬ M.filiusProceditASpirituSancto ∧
    relatioOppositionis RelatioRealis.spiratioActiva RelatioRealis.spiratioPassiva = true ∧
    M.ip.ip_0325_intellect_before_will_and_immaterial_order ∧
    M.replyResolvesTarget .I_q36_a2 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q36_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q36_a2 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q36_a2 .res4 (.obj .obj4) .refutedPremise ∧
    M.replyResolvesTarget .I_q36_a2 .res5 (.obj .obj5) .refutedPremise ∧
    M.replyResolvesTarget .I_q36_a2 .res6 (.obj .obj6) .distinguishedSecundumQuid ∧
    M.replyResolvesTarget .I_q36_a2 .res7 (.obj .obj7) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ36⟩ := hB
  rcases hQ36.2.1 with ⟨hFil, hOpp, hAmor, hOrd, hNotSon⟩
  rcases hDisp.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, hR4, hR5, hR6, hR7, _⟩
  exact ⟨hFil, hOpp, hAmor, hOrd, hNotSon, rfl, hIP.2.2.2.2, hR1, hR2, hR3, hR4, hR5, hR6, hR7⟩

/--
@provenance st_id="I.q36.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Spiratio", "Ratio"]
@english_summary "Because the preposition 'through' designates a principle of action (either auctoritas in recto or in obliquo) and the Son receives from the Father that the Holy Spirit proceeds from Him, the Holy Spirit proceeds from the Father through the Son."
-/
theorem thm_I_q36_a3 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    (∀ c : ModusCausalitatisPer, M.praepositioPerDesignatPrincipium c) ∧
    M.filiusAccipitAPatreQuodSpiritusAbEoProcedat ∧
    M.paterSpiratSpiritumPerFilium ∧
    M.spiritusSanctusProceditAPatrePerFilium ∧
    M.replyResolvesTarget .I_q36_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q36_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q36_a3 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q36_a3 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, _, hQ36⟩ := hB
  rcases hQ36.2.2.1 with ⟨hPer, hAcc, hPat, hSS⟩
  rcases hDisp.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, hR4, _⟩
  exact ⟨hPer, hAcc, hPat, hSS, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q36.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["PersonaDivina", "Spiratio", "RelatioRealis", "RelatioOppositionis", "Essentia"]
@english_summary "Father and Son are one wherever no opposite relation distinguishes them; lacking relative opposition in active spiration and signifying 'principle' substantively from the unity of spirative power, Father and Son are one principle of the Holy Spirit."
-/
theorem thm_I_q36_a4 (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.paterEtFiliusUnumUbiNonOppositioRelationis ∧
    ¬ M.paterEtFiliusOpponunturInSpiratione ∧
    M.paterEtFiliusUnumPrincipiumSpiritusSancti ∧
    M.principiumSignificaturPerModumSubstantivi ∧
    M.unitasFormaeSpirativae ∧
    relatioOppositionis RelatioRealis.paternitas RelatioRealis.spiratioActiva = false ∧
    M.replyResolvesTarget .I_q36_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolvesTarget .I_q36_a4 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolvesTarget .I_q36_a4 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolvesTarget .I_q36_a4 .res4 (.obj .obj4) .refutedPremise ∧
    M.replyResolvesTarget .I_q36_a4 .res5 (.obj .obj5) .refutedPremise ∧
    M.replyResolvesTarget .I_q36_a4 .res6 (.obj .obj6) .refutedPremise ∧
    M.replyResolvesTarget .I_q36_a4 .res7 (.obj .obj7) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, _, hQ36⟩ := hB
  rcases hQ36.2.2.2 with ⟨hUnum, hNotOpp, hPrin, hSubst, hUnit⟩
  rcases hDisp.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, hR4, hR5, hR6, hR7⟩
  exact ⟨hUnum, hNotOpp, hPrin, hSubst, hUnit, rfl, hR1, hR2, hR3, hR4, hR5, hR6, hR7⟩

/-! ## Non-Vacuity, Implicit-Premise Coupling, and Consistency Certification -/

/-- Universal disputatio coverage theorem derived from `RespondeoBody`. -/
theorem cluster_disputatio_coverage
    (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M)
    (a : ArticulusCluster) (o : ObjectionTag) (hO : M.hasObjection a o) :
    (∃ r m, M.hasReply a r ∧ M.replyResolvesTarget a r (.obj o) m) ∨
    M.directRespondeoResolves a o :=
  hB.2.1.1 a o hO

/-- `RespondeoBody` actively requires all five isolated bridge premises (`IP-0321`..`IP-0325`). -/
theorem respondeoBody_requires_implicitPremises
    (M : I_Q32_Q36_DeDeoTrinoState) (hB : RespondeoBody M) :
    M.ip.ip_0321_effect_to_common_cause_epistemic_limit ∧
    M.ip.ip_0322_modus_significandi_abstract_concrete ∧
    M.ip.ip_0323_priority_of_perfect_exemplar_and_principle ∧
    M.ip.ip_0324_verbum_cordis_and_origin_based_image ∧
    M.ip.ip_0325_intellect_before_will_and_immaterial_order :=
  hB.1

/-- Suspending `ImplicitPremises` (`suspendedIP`) strictly refutes `RespondeoBody`, proving non-vacuity. -/
theorem suspendedIP_refutes_respondeoBody
    (M : I_Q32_Q36_DeDeoTrinoState) (hSusp : M.ip = suspendedIP) :
    ¬ RespondeoBody M := by
  intro hB
  have h0321 : M.ip.ip_0321_effect_to_common_cause_epistemic_limit := hB.1.1
  rw [hSusp] at h0321
  exact h0321

/-- Constructive witness certifying that `RespondeoBody` is mutually consistent and non-vacuously satisfiable. -/
theorem respondeoBody_consistent : ∃ M : I_Q32_Q36_DeDeoTrinoState, RespondeoBody M := by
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
  let M : I_Q32_Q36_DeDeoTrinoState := {
    ip := defaultIP
    EssentiaDivina := Unit
    sysTrin := sys
    ordoModalis := ordM
    distinctioNotionalis := ⟨fun _ _ => True, fun a b => a ≠ b⟩
    hasObjection := fun a o =>
      match a, o with
      | .I_q32_a3, .obj1 => True
      | .I_q32_a3, .obj2 => True
      | .I_q32_a3, .obj3 => True
      | .I_q32_a4, .obj1 => True
      | .I_q32_a4, .obj2 => True
      | .I_q33_a3, .obj1 => True
      | .I_q33_a3, .obj2 => True
      | .I_q33_a3, .obj3 => True
      | _, _ => False
    hasSedContra := fun a s =>
      match a, s with
      | .I_q32_a3, .sc1 => True
      | .I_q32_a3, .sc2 => True
      | .I_q32_a4, .sc1 => True
      | .I_q33_a3, .sc1 => True
      | _, _ => False
    hasReply := fun a r =>
      match a, r with
      | .I_q32_a4, _ => False
      | .I_q33_a3, .res1 => True
      | .I_q33_a3, .res2 => True
      | .I_q33_a3, _ => False
      | _, _ => True
    replyResolvesTarget := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
    directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
    trinitasCognoscibilisRationeNaturali := False
    unitasEssentiaeCognoscibilisRatione := True
    distinctioPersonarumCognoscibilisRatione := False
    virtusCreativaCommunisTrinitati := True
    derogatFideiProbareTrinitatem := True
    rationesCongruaeTrinitatis := True
    suntNotionesInDivinis := True
    errorPraepositiviRefutatus := True
    modusSignificandiAbstractusEtConcretus := True
    notionesNonPraeiudicantSimplicitati := True
    paterDuabusRelationibusRefertur := True
    notioPertinetAd := fun n p =>
      match n, p with
      | .innascibilitas, .pater => True
      | .paternitas, .pater => True
      | .filiatio, .filius => True
      | .spiratioCommunis, .pater => True
      | .spiratioCommunis, .filius => True
      | .processio, .spiritusSanctus => True
      | _, _ => False
    numerusNotionumQuinque := True
    quattuorRelationesInNotionibus := True
    quattuorProprietatesInNotionibus := True
    tresNotionesPersonales := True
    innascibilitasRelatioPerReductionem := True
    spiratioCommunisNonProprietas := True
    pertinetAdFidem := fun _ => True
    licetOpinariCircaNotionesSineContraFidem := True
    opinioContraFidemVelPertinaxHaeresis := True
    ecclesiaDeterminanteNonLicetErrare := True
    principiumSignificatUndeProcedit := True
    paterEstPrincipium := True
    principiumSinePrioriEtPosteriori := True
    principiumNonImportatCausamInDivinis := True
    nomenPropriumPersonaeDistinguit := True
    paterEstNomenPropriumPersonaePatris := True
    paternitasDistinguitPatrem := True
    perPriusUbiRatioPerfecteSalvatur := True
    analogiaPaternitatis := .analogiaAttributionis
    unaNaturaPatrisEtFilii := True
    paternitasPerfecteInDivinis := True
    paternitasInCreaturis := fun _ => True
    paterPerPriusPersonaliterQuamEssentialiter := True
    paterPrincipiumNonDePrincipio := True
    filiusPrincipiumDePrincipio := True
    ingenitumPropriumPatri := True
    innascibilitasSignificatFontalemPlenitudinem := True
    verbumProprieConceptusIntellectus := True
    verbumImportatProcessionemAbAlio := True
    verbumInDivinisPersonaliter := True
    verbumInDivinisEssentialiter := False
    sensusVerbiOrdo := fun
      | .conceptusIntellectus => 1
      | .voxSignificans => 2
      | .imaginatioVocis => 3
      | .resSignificataPerVerbum => 4
    verbumSignificatEmanationemIntellectus := True
    filiusProceditUtVerbumPerIntellectum := True
    verbumEstNomenPropriumFilii := True
    deusCognoscendoSeCognoscitCreaturas := True
    verbumExpressivumPatris := True
    verbumExpressivumEtOperativumCreaturarum := True
    verbumImportatRespectumAdCreaturas := True
    imagoExigitSimilitudinemSpeciei := True
    imagoExigitOriginemAbExemplari := True
    processioInDivinisAdPersonasPertinet := True
    imagoInDivinisPersonaliter := True
    imagoInDivinisEssentialiter := False
    imagoEstPropriaFilii := True
    imagoEstPropriaSpiritusSancti := False
    verbumExSuaRationeSimileSpeciei := True
    amorNonExSuaRationeSimileSpeciei := True
    processioAmorisInnominata := True
    spiritusSanctusAccommodatumScripturae := True
    spiritusSanctusPropriumTertiaePersonae := True
    communitasSpiritusEtSanctitatis := True
    spiritusSignificatImpulsumAmoris := True
    spiritusSanctusProceditAFilio := True
    distinctioPersonarumSolaOppositioneRelationis := True
    amorProceditAVerbo := True
    ordoImmaterialiumAbUnoPrincipio := True
    filiusProceditASpirituSancto := False
    praepositioPerDesignatPrincipium := fun _ => True
    filiusAccipitAPatreQuodSpiritusAbEoProcedat := True
    paterSpiratSpiritumPerFilium := True
    spiritusSanctusProceditAPatrePerFilium := True
    paterEtFiliusUnumUbiNonOppositioRelationis := True
    paterEtFiliusOpponunturInSpiratione := False
    paterEtFiliusUnumPrincipiumSpiritusSancti := True
    principiumSignificaturPerModumSubstantivi := True
    unitasFormaeSpirativae := True
  }
  refine ⟨M, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- ImplicitPremisesActive
    exact defaultIP_all_hold
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro a o hO
      cases a <;> cases o <;> simp [M, disputatioOf] at hO ⊢
    · intro _ _ _ _ h; exact h
    · refine ⟨?_, ?_, ?_⟩
      · refine ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial,
          by decide, by decide, by decide, by decide, by decide, ?_⟩
        intro o hD; cases o <;> simp [M, disputatioOf] at hD
      · refine ⟨trivial, trivial, trivial, fun _ h => h, by decide, by decide⟩
      · refine ⟨trivial, trivial, trivial, trivial, trivial, trivial, ?_,
          by decide, by decide, by decide, by decide, by decide⟩
        intro r hr1 hr2 hR; cases r <;> simp [M] at hr1 hr2 hR
    · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide
  · -- CoreQ32_CognitioPersonarum
    refine ⟨⟨id, trivial, id, trivial, trivial, trivial, id⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, trivial, by decide⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, id, trivial⟩,
      ⟨trivial, trivial, trivial, trivial, trivial⟩⟩
  · -- CoreQ33_PersonaPatris
    refine ⟨⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, rfl⟩,
      ⟨trivial, rfl, trivial, trivial, fun _ => trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩⟩
  · -- CoreQ34_PersonaFiliiVerbum
    refine ⟨⟨trivial, trivial, trivial, id, by decide, by decide, by decide⟩,
      ⟨trivial, trivial, trivial, rfl⟩,
      ⟨trivial, trivial, trivial, trivial⟩⟩
  · -- CoreQ35_Imago
    refine ⟨⟨trivial, trivial, trivial, trivial, id⟩,
      ⟨trivial, id, trivial, trivial⟩⟩
  · -- CoreQ36_PersonaSpiritusSancti
    refine ⟨⟨trivial, trivial, trivial, trivial, trivial, rfl⟩,
      ⟨trivial, trivial, trivial, trivial, id⟩,
      ⟨fun _ => trivial, trivial, trivial, trivial⟩,
      ⟨trivial, id, trivial, trivial, trivial⟩⟩

end FormalSumma.Adjudicated.I_Q32_Q36_DeDeoTrino
