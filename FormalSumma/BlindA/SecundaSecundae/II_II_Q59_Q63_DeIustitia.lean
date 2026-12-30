import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality

/-!
Pure specification-only Lean 4 module (BlindA) for `Summa Theologiae`, Secunda Secundae,
qq. 59-63 (26 articles, register `S3_ACTION_LAW_VIRTUE`, authorship `AUTHENTIC_ST`):
- q. 59: De iniustitia (4 articles; `II-II.q59.a1` non-bijective disputatio)
- q. 60: De iudicio (6 articles; `II-II.q60.a5` non-bijective disputatio)
- q. 61: De partibus iustitiae (4 articles; `II-II.q61.a3` non-bijective disputatio)
- q. 62: De restitutione (8 articles; `II-II.q62.a3`, `II-II.q62.a4` non-bijective disputatio)
- q. 63: De acceptione personarum (4 articles; `II-II.q63.a3` non-bijective disputatio)

No proof scripts, placeholders, or external assumptions appear in this module.
-/
namespace FormalSumma.BlindA.II_II_Q59_Q63_DeIustitia

open FormalSumma.Kernel

/-- Scholastic reply mode recorded in an article's disputatio map. -/
inductive ModusResponsionis where
  | refutataPraemissa
  | distinctaSecundumQuid
  | responsioDirectaInCorpore
  deriving DecidableEq, Repr

/-- Directed edge connecting an `ad` reply index to an objection index. -/
structure NexusDisputationis where
  numerusRes : Nat
  numerusObj : Nat
  modus      : ModusResponsionis
  deriving DecidableEq, Repr

/-- Structural disputatio map encoding many-to-many objection/reply relations and direct corpus answers. -/
structure MappaDisputationis where
  numObj           : Nat
  numSedContra     : Nat
  numAdObj         : Nat
  nexus            : List NexusDisputationis
  directeInCorpore : List Nat
  deriving DecidableEq, Repr

/-- Species of justice distinguished in `ST II-II, qq. 58-61`. -/
inductive SpeciesIustitiae where
  | iustitiaLegalis
  | iustitiaCommutativa
  | iustitiaDistributiva
  deriving DecidableEq, Repr

/-- Proportionality mode defining the real mean (`mediumRei`) of particular justice (`ST II-II, q. 61, a. 2`). -/
inductive ModusProportionalitatis where
  | arithmetica
  | geometrica
  deriving DecidableEq, Repr

/-- Mode under which injustice is called a special or general vice (`ST II-II, q. 59, a. 1`). -/
inductive ModusIniustitiae where
  | vitiumSpeciale
  | vitiumGenerale
  deriving DecidableEq, Repr

/-- Category of good distributed or rendered in `ST II-II, q. 63`. -/
inductive SpeciesBoniDistributi where
  | bonumTemporale
  | bonumSpirituale
  | honor
  | sententiaIudicialis
  deriving DecidableEq, Repr

/-- Nine modes of cooperation in unjust taking or damage (`ST II-II, q. 62, a. 7`). -/
inductive ModusCooperationisRestitutio where
  | iussio
  | consilium
  | consensus
  | palpo
  | receptatio
  | participatio
  | mutus
  | nonObstans
  | nonManifestans
  deriving DecidableEq, Repr

/-- Measure or mode of restitution separating debt of equality from punitive multiplication (`ST II-II, q. 62, a. 3-4`). -/
inductive ModusRestitutionis where
  | restitutioSimplex
  | restitutioMultiplicataPoenalis
  | compensatioAequivalens
  deriving DecidableEq, Repr

/-- Conditions excusing immediate restitution (`ST II-II, q. 62, a. 8`). -/
inductive CondicioExcusansStatim where
  | impossibilitasPhysica
  | ignorantiaDomini
  | consensuDominiDilatio
  | periculumGrave
  deriving DecidableEq, Repr

/-- Ground upon which a person is assigned a good in distribution, honor, or judgment (`ST II-II, q. 63`). -/
inductive CausaDignitatis where
  | meritumCausae
  | idoneitasSpiritualis
  | virtusEtOfficium
  | condicioIrrelevans
  deriving DecidableEq, Repr

/-- Moral and jurisdictional status of a judicial act (`ST II-II, q. 60, a. 2-3, 6`). -/
inductive StatusIudicii where
  | iudiciumRectum
  | iudiciumTemerarium
  | iudiciumUsurpatum
  | iudiciumIniquum
  deriving DecidableEq, Repr

/-- Scholastic respects used in `QualifiedPred` distinctions across `qq. 59-63`. -/
inductive RespectusQualificatio where
  | secundumSubstantiamActus
  | secundumElectionem
  | perAccidens
  | exParvitateMateriae
  | exImperfectioneActus
  | inRebusDubiis
  | quoadEffectumExterius
  | exNecessitateSalutis
  | inCasuNecessitatisExtremae
  deriving DecidableEq, Repr

/-- Non-bijective disputatio map for `II-II.q59.a1` (3 OBJ, 1 SC, 3 RES; replies 2 and 3 jointly address OBJs 1-3). -/
def disputatio_II_II_q59_a1 : MappaDisputationis := {
  numObj           := 3
  numSedContra     := 1
  numAdObj         := 3
  nexus            := [
    { numerusRes := 1, numerusObj := 1, modus := ModusResponsionis.refutataPraemissa },
    { numerusRes := 2, numerusObj := 1, modus := ModusResponsionis.refutataPraemissa },
    { numerusRes := 2, numerusObj := 2, modus := ModusResponsionis.refutataPraemissa },
    { numerusRes := 2, numerusObj := 3, modus := ModusResponsionis.refutataPraemissa },
    { numerusRes := 3, numerusObj := 1, modus := ModusResponsionis.refutataPraemissa },
    { numerusRes := 3, numerusObj := 2, modus := ModusResponsionis.refutataPraemissa },
    { numerusRes := 3, numerusObj := 3, modus := ModusResponsionis.refutataPraemissa }
  ]
  directeInCorpore := []
}

/-- Non-bijective disputatio map for `II-II.q60.a5` (3 OBJ, 1 SC, 2 RES; OBJ 3 answered directly in corpus). -/
def disputatio_II_II_q60_a5 : MappaDisputationis := {
  numObj           := 3
  numSedContra     := 1
  numAdObj         := 2
  nexus            := [
    { numerusRes := 1, numerusObj := 1, modus := ModusResponsionis.distinctaSecundumQuid },
    { numerusRes := 2, numerusObj := 2, modus := ModusResponsionis.refutataPraemissa }
  ]
  directeInCorpore := [3]
}

/-- Non-bijective disputatio map for `II-II.q61.a3` (3 OBJ, 1 SC, 0 RES; OBJs 1-3 answered directly in corpus). -/
def disputatio_II_II_q61_a3 : MappaDisputationis := {
  numObj           := 3
  numSedContra     := 1
  numAdObj         := 0
  nexus            := []
  directeInCorpore := [1, 2, 3]
}

/-- Non-bijective disputatio map for `II-II.q62.a3` (3 OBJ, 1 SC, 2 RES; OBJ 1 answered directly in corpus). -/
def disputatio_II_II_q62_a3 : MappaDisputationis := {
  numObj           := 3
  numSedContra     := 1
  numAdObj         := 2
  nexus            := [
    { numerusRes := 1, numerusObj := 2, modus := ModusResponsionis.refutataPraemissa },
    { numerusRes := 2, numerusObj := 3, modus := ModusResponsionis.refutataPraemissa }
  ]
  directeInCorpore := [1]
}

/-- Non-bijective disputatio map for `II-II.q62.a4` (3 OBJ, 1 SC, 1 RES; OBJs 1-2 answered directly in corpus). -/
def disputatio_II_II_q62_a4 : MappaDisputationis := {
  numObj           := 3
  numSedContra     := 1
  numAdObj         := 1
  nexus            := [
    { numerusRes := 1, numerusObj := 3, modus := ModusResponsionis.refutataPraemissa }
  ]
  directeInCorpore := [1, 2]
}

/-- Non-bijective disputatio map for `II-II.q63.a3` (3 OBJ, 1 SC, 0 RES; OBJs 1-3 answered directly in corpus). -/
def disputatio_II_II_q63_a3 : MappaDisputationis := {
  numObj           := 3
  numSedContra     := 1
  numAdObj         := 0
  nexus            := []
  directeInCorpore := [1, 2, 3]
}

/-- Pure domain specification interface for `ST II-II, qq. 59-63` over carrier `U : Type`. -/
structure SpecII_II_Q59_Q63_DeIustitia (U : Type) where
  -- Disputatio topology and kernel bridges
  disputatio                     : ArticulusId → MappaDisputationis
  ordoModalis                    : OrdoModalis
  relatioIuris                   : RelatioIurisEtLegis U U
  lexStructura                   : U → Lex U
  derivatioLegis                 : U → DerivatioLegis
  genusActus                     : U → GenusActus
  -- Shared moral, legal, and metaphysical predicates
  estLexScripta                  : U → Prop
  estIusta                       : U → Prop
  continetIusNaturale            : U → Prop
  ratioEpikeiae                  : U → U → Prop
  estCasusApplicationis          : U → U → Prop
  estBonumCommune                : U → Prop
  estVirtus                      : U → Prop
  estVitium                      : U → Prop
  estHabitus                     : U → Prop
  estPeccatum                    : U → Prop
  estPeccatumMortale             : U → Prop
  estPeccatumVeniale             : U → Prop
  estInOrdinemAdAlterum          : U → Prop
  estAequalitas                  : U → U → Prop
  estAequalitasProportionis      : U → U → Prop
  estPersona                     : U → Prop
  estResExterna                  : U → Prop
  estActus                       : U → Prop
  estActusRationis               : U → Prop
  estActusLegitimus              : U → Prop
  estVoluntarium                 : U → Prop
  estExElectione                 : U → Prop
  estContraVoluntatem            : U → U → Prop
  estInimicitiaCaritatis         : U → Prop
  -- Q59: De iniustitia
  estIniustitia                  : U → Prop
  modusIniustitiae               : U → ModusIniustitiae → Prop
  opponiturIustitiae             : U → SpeciesIustitiae → Prop
  contemptusBoniCommunis         : U → Prop
  agitIniustum                   : U → U → Prop
  estIniustusQuoadHabitum        : U → Prop
  iniusteAgerePred               : QualifiedPred U RespectusQualificatio
  patiturIniustum                : U → U → Prop
  patiturNocumentum              : U → U → Prop
  patiVolensPred                 : QualifiedPred U RespectusQualificatio
  iniustitiaMortalePred          : QualifiedPred U RespectusQualificatio
  parvitasMateriae               : U → Prop
  imperfectioActus               : U → Prop
  -- Q60: De iudicio
  estIudicium                    : U → Prop
  determinatIus                  : U → U → Prop
  proceditAbInclinatioIustitiae  : U → Prop
  habetAuctoritatemPublicam      : U → Prop
  estSecundumPrudentiam          : U → Prop
  statusIudicii                  : U → StatusIudicii
  estSuspicio                    : U → Prop
  fundaturInIndiciisLevibus      : U → Prop
  fundaturInIndiciisCertis       : U → Prop
  estMalumDubium                 : U → Prop
  interpretaturInMelioremPartem  : U → Prop
  habetManifestaIndiciaContraria : U → Prop
  laeditFamam                    : U → Prop
  iudiciumProferturSecundum      : U → U → Prop
  perUsurpationem                : U → Prop
  estSententiaMaterialiterVera   : U → Prop
  -- Q61: De partibus iustitiae
  estIustitiaParticularis        : U → Prop
  speciesIustitiae               : U → SpeciesIustitiae
  mediumIustitiae                : SpeciesIustitiae → MediumVirtutis
  proportionalitasIustitiae      : SpeciesIustitiae → ModusProportionalitatis
  ordinaTotumAdPartem            : U → Prop
  ordinaPartemAdPartem           : U → Prop
  estMateriaIustitiae            : U → Prop
  estCommutatioVoluntaria        : U → Prop
  estCommutatioInvoluntaria      : U → Prop
  estContrapassum                : U → U → Prop
  estIustumSecundum              : SpeciesIustitiae → U → U → Prop
  contrapassumPred               : QualifiedPred U RespectusQualificatio
  -- Q62: De restitutione
  estRestitutio                  : U → Prop
  actusPertinetAd                : U → SpeciesIustitiae → Prop
  restituens                     : U → U → Prop
  destinatarius                  : U → U → Prop
  dominusVerus                   : U → U → Prop
  ablatumInRestitutione          : U → U → Prop
  ablator                        : U → U → Prop
  tenetRemAlienam                : U → U → Prop
  causavitDamnum                 : U → U → Prop
  sineAcceptioneRei              : U → U → Prop
  modusRestitutionis             : U → ModusRestitutionis
  estPoenaIudicialis             : U → Prop
  quantumDamnum                  : U → Nat
  quantumRestitutum              : U → Nat
  quantumMultiplicatum           : U → Nat
  restitutioEstDebita            : U → U → Prop
  restitutioEstImmediata         : U → Prop
  habetExcusationemDilatio       : U → CondicioExcusansStatim → Prop
  remittitDominus                : U → U → Prop
  estPossibilisActu              : U → Prop
  habetVotumRestituendi          : U → U → Prop
  periculumExRedditione          : U → U → Prop
  adPiosUsusVelCommune           : U → Prop
  cooperatioModus                : U → U → ModusCooperationisRestitutio → Prop
  teneturExOfficioImpedire       : U → U → Prop
  estSolaOmissio                 : U → U → Prop
  estRestitutioNecessariaAdSalutem : U → U → Prop
  dilatioIniustaAggravatDamnum   : U → Prop
  immediataPred                  : QualifiedPred U RespectusQualificatio
  -- Q63: De acceptione personarum
  estAcceptioPersonarum          : U → Prop
  estDistributio                 : U → Prop
  genusBoniDistributi            : U → SpeciesBoniDistributi
  causaAttribuendi               : U → CausaDignitatis
  estDispensatioSpiritualium     : U → Prop
  estGratiaGratisData            : U → Prop
  estExhibitioHonorum            : U → Prop
  estHonorRationeOfficiiAutVirtutis : U → Prop
  estSententiaIudicialis         : U → Prop
  secundumMeritaCausae           : U → Prop
  estIniquaDistributio           : U → Prop

/--
@provenance st_id="II-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "IustitiaParticularis", "Iustitia", "BonumCommune", "SecundumSe", "PerAccidens"]
@english_summary "Injustice is a special vice insofar as it opposes particular justice, and a general vice insofar as it involves contempt of the common good and legal justice; encodes the non-bijective disputatio where replies 2 and 3 jointly refute objections 1 through 3."
-/
def thesis_II_II_q59_a1 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  (∀ v, S.estIniustitia v →
    S.estVitium v ∧
    S.estInOrdinemAdAlterum v ∧
    (S.opponiturIustitiae v SpeciesIustitiae.iustitiaCommutativa ∨
      S.opponiturIustitiae v SpeciesIustitiae.iustitiaDistributiva →
      S.modusIniustitiae v ModusIniustitiae.vitiumSpeciale) ∧
    (S.opponiturIustitiae v SpeciesIustitiae.iustitiaLegalis →
      S.modusIniustitiae v ModusIniustitiae.vitiumGenerale ∧ S.contemptusBoniCommunis v)) ∧
  S.disputatio ⟨"II-II.q59.a1"⟩ = disputatio_II_II_q59_a1 ∧
  (disputatio_II_II_q59_a1.nexus.length > disputatio_II_II_q59_a1.numObj)

/--
@provenance st_id="II-II.q59.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Habitus", "Voluntarium", "SecundumSe", "PerAccidens", "Simpliciter"]
@english_summary "Doing an unjust deed is proper to an unjust person only when performed voluntarily and by deliberate choice from habit; done without choice, it constitutes injustice only per accidens and does not prove the habit of injustice."
-/
def thesis_II_II_q59_a2 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  (∀ a x, S.agitIniustum a x → S.estVoluntarium x → S.estExElectione x →
    S.iniusteAgerePred.simpliciter x ∧ S.estIniustusQuoadHabitum a ∧ S.estHabitus a) ∧
  (∀ a x, S.agitIniustum a x → ¬ S.estExElectione x →
    S.iniusteAgerePred.secundumQuid RespectusQualificatio.perAccidens x ∧
    ¬ S.iniusteAgerePred.simpliciter x) ∧
  (∃ a x, S.agitIniustum a x ∧
    S.iniusteAgerePred.secundumQuid RespectusQualificatio.perAccidens x ∧
    ¬ S.estIniustusQuoadHabitum a)

/--
@provenance st_id="II-II.q59.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "PerSe", "PerAccidens", "Simpliciter", "Iustitia"]
@english_summary "Strictly speaking no one suffers injustice willingly, since formal injustice acts against the sufferer's will; a person may willingly undergo material harm only per accidens, which is not formally suffering injustice."
-/
def thesis_II_II_q59_a3 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  (∀ p x, S.patiturIniustum p x →
    S.estContraVoluntatem x p ∧ ¬ S.patiVolensPred.simpliciter x) ∧
  (∀ p x, S.patiturNocumentum p x → S.estVoluntarium x →
    S.patiVolensPred.secundumQuid RespectusQualificatio.perAccidens x ∧
    ¬ S.patiturIniustum p x)

/--
@provenance st_id="II-II.q59.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "Vitium", "PerAccidens", "Simpliciter", "Iustitia"]
@english_summary "By its genus injustice is a mortal sin because it opposes charity toward one's neighbor and the equality of justice; per accidens it becomes venial through slightness of matter or imperfection of deliberation."
-/
def thesis_II_II_q59_a4 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  (∀ x, S.estIniustitia x →
    S.estInimicitiaCaritatis x ∧
    S.iniustitiaMortalePred.simpliciter x ∧
    (¬ S.parvitasMateriae x → ¬ S.imperfectioActus x → S.estPeccatumMortale x)) ∧
  (∀ x, S.estIniustitia x → (S.parvitasMateriae x ∨ S.imperfectioActus x) →
    (S.iniustitiaMortalePred.secundumQuid RespectusQualificatio.exParvitateMateriae x ∨
      S.iniustitiaMortalePred.secundumQuid RespectusQualificatio.exImperfectioneActus x) ∧
    S.estPeccatumVeniale x ∧ ¬ S.estPeccatumMortale x)

/--
@provenance st_id="II-II.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ratio", "Ius", "Virtus", "Habitus"]
@english_summary "Judgment is elicited as an act of reason determining what is right (ius), yet properly belongs to justice insofar as right judgment proceeds from the inclinative habit of justice."
-/
def thesis_II_II_q60_a1 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  ∀ j, S.estIudicium j →
    S.estActus j ∧
    S.estActusRationis j ∧
    S.genusActus j = GenusActus.actusHumanus ∧
    (∃ r, S.determinatIus j r ∧ S.relatioIuris.ipsaResIusta r) ∧
    (S.statusIudicii j = StatusIudicii.iudiciumRectum → S.proceditAbInclinatioIustitiae j)

/--
@provenance st_id="II-II.q60.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ratio", "Virtus", "Vitium", "BonumCommune"]
@english_summary "Judgment is lawful when and only when it proceeds from the inclination of justice, derives from public authority, and follows right reason of prudence; failing any condition yields an iniquitous, usurped, or rash judgment."
-/
def thesis_II_II_q60_a2 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  (∀ j, S.estActusLegitimus j ↔
    (S.estIudicium j ∧
      S.proceditAbInclinatioIustitiae j ∧
      S.habetAuctoritatemPublicam j ∧
      S.estSecundumPrudentiam j)) ∧
  (∀ j, S.estIudicium j → ¬ S.proceditAbInclinatioIustitiae j →
    S.statusIudicii j = StatusIudicii.iudiciumIniquum) ∧
  (∀ j, S.estIudicium j → ¬ S.habetAuctoritatemPublicam j →
    S.statusIudicii j = StatusIudicii.iudiciumUsurpatum) ∧
  (∀ j, S.estIudicium j → ¬ S.estSecundumPrudentiam j →
    S.statusIudicii j = StatusIudicii.iudiciumTemerarium)

/--
@provenance st_id="II-II.q60.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Vitium", "Ratio", "Accidens"]
@english_summary "Forming a judgment from mere suspicion based on slight or insufficient signs is rash, unlawful, and unjust; sound judgment requires certain and sufficient indications."
-/
def thesis_II_II_q60_a3 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  (∀ j, S.estIudicium j → S.estSuspicio j → S.fundaturInIndiciisLevibus j →
    ¬ S.estActusLegitimus j ∧
    ¬ S.estSecundumPrudentiam j ∧
    S.statusIudicii j = StatusIudicii.iudiciumTemerarium ∧
    S.estIniustitia j) ∧
  (∀ j, S.estIudicium j → S.statusIudicii j = StatusIudicii.iudiciumRectum →
    S.fundaturInIndiciisCertis j)

/--
@provenance st_id="II-II.q60.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ratio", "Simpliciter", "Persona"]
@english_summary "Unless manifest signs indicate the contrary, doubtful matters concerning another's conduct must be interpreted for the best, because thinking ill without sufficient cause injures another's good name."
-/
def thesis_II_II_q60_a4 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  (∀ f, S.estMalumDubium f → ¬ S.habetManifestaIndiciaContraria f →
    S.interpretaturInMelioremPartem f) ∧
  (∀ f, S.estMalumDubium f → ¬ S.habetManifestaIndiciaContraria f →
    ¬ S.interpretaturInMelioremPartem f → S.laeditFamam f ∧ S.estIniustitia f)

/--
@provenance st_id="II-II.q60.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "IusNaturale", "IusPositivum", "Determinatio", "BonumCommune", "Ratio"]
@english_summary "Lawful judgment follows written laws that genuinely conform to natural right and lack an epikeia exception; unjust statutes contrary to natural right or cases failing the common good are not governed by the rigid letter; encodes the non-bijective disputatio where objection 3 is resolved directly in the corpus."
-/
def thesis_II_II_q60_a5 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  (∀ j l, S.estActusLegitimus j → S.estLexScripta l →
    estLexVera (S.lexStructura l) → S.estIusta l →
    (S.derivatioLegis l = DerivatioLegis.conclusioExPrincipiis ∨
      S.derivatioLegis l = DerivatioLegis.determinatio) →
    (∀ c, S.estCasusApplicationis c j → ¬ S.ratioEpikeiae l c) →
    S.iudiciumProferturSecundum j l) ∧
  (∀ j l, S.estLexScripta l →
    (¬ S.estIusta l ∨ ¬ S.continetIusNaturale l) →
    S.estActusLegitimus j → ¬ S.iudiciumProferturSecundum j l) ∧
  (∀ j l c, S.estLexScripta l → S.estCasusApplicationis c j → S.ratioEpikeiae l c →
    S.estActusLegitimus j →
    ∃ r, S.determinatIus j r ∧ S.relatioIuris.species r = SpeciesIuris.iusNaturale) ∧
  S.disputatio ⟨"II-II.q60.a5"⟩ = disputatio_II_II_q60_a5 ∧
  disputatio_II_II_q60_a5.directeInCorpore = [3]

/--
@provenance st_id="II-II.q60.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "BonumCommune", "Lex", "Vitium", "Persona"]
@english_summary "Judgment pronounced by usurpation without public authority is perverse, unlawful, and unjust, even if its sentence happens to be materially true."
-/
def thesis_II_II_q60_a6 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  ∀ j, S.estIudicium j → S.perUsurpationem j →
    ¬ S.habetAuctoritatemPublicam j ∧
    S.statusIudicii j = StatusIudicii.iudiciumUsurpatum ∧
    ¬ S.estActusLegitimus j ∧
    S.estIniustitia j ∧
    (S.estSententiaMaterialiterVera j → ¬ S.estActusLegitimus j)

/--
@provenance st_id="II-II.q61.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "IustitiaDistributiva", "BonumCommune", "Virtus", "Persona"]
@english_summary "Particular justice comprises exactly two species: commutative justice ordering part to part in exchanges, and distributive justice ordering the whole to parts in allocating common goods."
-/
def thesis_II_II_q61_a1 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  SpeciesIustitiae.iustitiaCommutativa ≠ SpeciesIustitiae.iustitiaDistributiva ∧
  (∀ x, S.estIustitiaParticularis x →
    (S.speciesIustitiae x = SpeciesIustitiae.iustitiaCommutativa ∨
      S.speciesIustitiae x = SpeciesIustitiae.iustitiaDistributiva) ∧
    S.speciesIustitiae x ≠ SpeciesIustitiae.iustitiaLegalis) ∧
  (∀ x, S.speciesIustitiae x = SpeciesIustitiae.iustitiaCommutativa → S.ordinaPartemAdPartem x) ∧
  (∀ x, S.speciesIustitiae x = SpeciesIustitiae.iustitiaDistributiva → S.ordinaTotumAdPartem x)

/--
@provenance st_id="II-II.q61.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "IustitiaDistributiva", "Ratio", "Persona"]
@english_summary "Both commutative and distributive justice observe the real mean (mediumRei), yet differently: commutative justice observes arithmetical equality of thing to thing, whereas distributive justice observes geometrical proportionality relative to persons."
-/
def thesis_II_II_q61_a2 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  ModusProportionalitatis.arithmetica ≠ ModusProportionalitatis.geometrica ∧
  S.mediumIustitiae SpeciesIustitiae.iustitiaCommutativa = MediumVirtutis.mediumRei ∧
  S.mediumIustitiae SpeciesIustitiae.iustitiaDistributiva = MediumVirtutis.mediumRei ∧
  S.proportionalitasIustitiae SpeciesIustitiae.iustitiaCommutativa = ModusProportionalitatis.arithmetica ∧
  S.proportionalitasIustitiae SpeciesIustitiae.iustitiaDistributiva = ModusProportionalitatis.geometrica ∧
  (∀ x y, S.estIustumSecundum SpeciesIustitiae.iustitiaCommutativa x y → S.estAequalitas x y) ∧
  (∀ x y, S.estIustumSecundum SpeciesIustitiae.iustitiaDistributiva x y → S.estAequalitasProportionis x y)

/--
@provenance st_id="II-II.q61.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "IustitiaDistributiva", "Persona", "Ratio", "Natura"]
@english_summary "Commutative and distributive justice share external things, persons, and actions as their common matter, yet differ formally in their ordering (voluntary or involuntary commutations versus distribution of common goods); encodes the non-bijective disputatio where all three objections are resolved directly in the corpus."
-/
def thesis_II_II_q61_a3 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  (∀ m, S.estMateriaIustitiae m →
    S.estResExterna m ∨ S.estPersona m ∨ S.estActus m) ∧
  (∀ x, S.estIustitiaParticularis x →
    (S.speciesIustitiae x = SpeciesIustitiae.iustitiaCommutativa →
      S.estCommutatioVoluntaria x ∨ S.estCommutatioInvoluntaria x) ∧
    (S.speciesIustitiae x = SpeciesIustitiae.iustitiaDistributiva →
      S.estDistributio x ∧ S.ordinaTotumAdPartem x)) ∧
  S.disputatio ⟨"II-II.q61.a3"⟩ = disputatio_II_II_q61_a3 ∧
  disputatio_II_II_q61_a3.numAdObj = 0 ∧
  disputatio_II_II_q61_a3.directeInCorpore = [1, 2, 3]

/--
@provenance st_id="II-II.q61.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "IustitiaDistributiva", "Simpliciter", "Ratio"]
@english_summary "The just is not simpliciter identical with retaliation (contrapassum): it has no place in distributive justice, and in commutative justice equality must be adjusted proportionally rather than by crude like-for-like identity."
-/
def thesis_II_II_q61_a4 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  (∀ x y, S.estIustumSecundum SpeciesIustitiae.iustitiaDistributiva x y →
    ¬ S.estContrapassum x y) ∧
  (∃ x y, S.estContrapassum x y ∧
    ¬ S.contrapassumPred.simpliciter x ∧
    ¬ S.estIustumSecundum SpeciesIustitiae.iustitiaCommutativa x y) ∧
  (∀ x y, S.estContrapassum x y →
    S.estIustumSecundum SpeciesIustitiae.iustitiaCommutativa x y →
    S.contrapassumPred.secundumQuid RespectusQualificatio.quoadEffectumExterius x)

/--
@provenance st_id="II-II.q62.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "Ius", "Virtus", "Ratio"]
@english_summary "Restitution is an act of commutative justice because it restores a thing to its rightful owner in order to re-establish the real equality (mediumRei) between thing and thing."
-/
def thesis_II_II_q62_a1 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  ∀ r, S.estRestitutio r →
    S.actusPertinetAd r SpeciesIustitiae.iustitiaCommutativa ∧
    S.mediumIustitiae SpeciesIustitiae.iustitiaCommutativa = MediumVirtutis.mediumRei ∧
    (∃ d x, S.ablatumInRestitutione r x ∧ S.dominusVerus d x ∧ S.estAequalitas r x)

/--
@provenance st_id="II-II.q62.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "PeccatumMortale", "Voluntarium", "Simpliciter"]
@english_summary "Restitution of what was unjustly taken is necessary for salvation by suppositional necessity (not absolute necessity, since the owner may remit the debt); when present execution is impossible, a firm intention to restore suffices."
-/
def thesis_II_II_q62_a2 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  ∀ d o x, S.dominusVerus o x → (S.ablator d x ∨ S.tenetRemAlienam d x) →
    ¬ S.remittitDominus o x →
    S.estRestitutioNecessariaAdSalutem d x ∧
    S.ordoModalis.necessariumExSuppositione (S.estRestitutioNecessariaAdSalutem d x) ∧
    ¬ S.ordoModalis.necessariumAbsolute (S.estRestitutioNecessariaAdSalutem d x) ∧
    (∀ r, S.restituens d r → S.ablatumInRestitutione r x →
      ¬ S.estPossibilisActu r → S.habetVotumRestituendi d x)

/--
@provenance st_id="II-II.q62.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "Ius", "Ratio", "Lex"]
@english_summary "Simple restitution equal to the exact amount taken suffices to restore the debt of commutative justice; manifold restitution belongs to judicial punishment rather than to the intrinsic measure of restitution; encodes the non-bijective disputatio where objection 1 is resolved directly in the corpus."
-/
def thesis_II_II_q62_a3 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  (∀ r x, S.estRestitutio r → S.ablatumInRestitutione r x →
    S.modusRestitutionis r = ModusRestitutionis.restitutioSimplex →
    S.quantumRestitutum r = S.quantumDamnum x ∧
    S.actusPertinetAd r SpeciesIustitiae.iustitiaCommutativa) ∧
  (∀ r x, S.estRestitutio r → S.ablatumInRestitutione r x →
    S.modusRestitutionis r = ModusRestitutionis.restitutioMultiplicataPoenalis →
    S.quantumMultiplicatum r > S.quantumDamnum x ∧ S.estPoenaIudicialis r) ∧
  S.disputatio ⟨"II-II.q62.a3"⟩ = disputatio_II_II_q62_a3 ∧
  disputatio_II_II_q62_a3.directeInCorpore = [1]

/--
@provenance st_id="II-II.q62.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "Accidens", "PerSe", "Ius"]
@english_summary "A person can be bound to restore even without having received the thing, namely when unjustly causing loss or damage to another, fulfilled by equivalent compensation; encodes the non-bijective disputatio where objections 1 and 2 are resolved directly in the corpus."
-/
def thesis_II_II_q62_a4 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  (∀ a d, S.causavitDamnum a d → S.sineAcceptioneRei a d →
    S.restitutioEstDebita a d ∧
    ∃ r, S.estRestitutio r ∧ S.restituens a r ∧
      S.modusRestitutionis r = ModusRestitutionis.compensatioAequivalens) ∧
  S.disputatio ⟨"II-II.q62.a4"⟩ = disputatio_II_II_q62_a4 ∧
  disputatio_II_II_q62_a4.directeInCorpore = [1, 2]

/--
@provenance st_id="II-II.q62.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "BonumCommune", "Persona", "Ratio"]
@english_summary "Restitution is normally directed to the rightful owner from whom the thing was taken; where direct return threatens grave harm to the owner or others, delivery is withheld in favor of safekeeping or application to pious and common uses."
-/
def thesis_II_II_q62_a5 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  ∀ r x d, S.estRestitutio r → S.ablatumInRestitutione r x → S.dominusVerus d x →
    (¬ S.periculumExRedditione d x → S.destinatarius d r) ∧
    (S.periculumExRedditione d x → ¬ S.destinatarius d r ∧ S.adPiosUsusVelCommune r)

/--
@provenance st_id="II-II.q62.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Persona", "PerSe"]
@english_summary "Whoever has unjustly taken another's thing or retains possession of what belongs to another is bound to restore it unless the rightful owner remits the debt."
-/
def thesis_II_II_q62_a6 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  ∀ a x, (S.ablator a x ∨ S.tenetRemAlienam a x) →
    (∀ d, S.dominusVerus d x → ¬ S.remittitDominus d x) →
    S.restitutioEstDebita a x

/--
@provenance st_id="II-II.q62.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "Consensus", "Participatio", "Iustitia", "Persona"]
@english_summary "Those who did not take the thing are nonetheless bound to restitution through positive cooperation (command, counsel, consent, flattery, shelter, participation), and through negative modes (silence, non-prevention, non-disclosure) only when bound by office to prevent or disclose."
-/
def thesis_II_II_q62_a7 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  (∀ c d m,
    (m = ModusCooperationisRestitutio.iussio ∨
      m = ModusCooperationisRestitutio.consilium ∨
      m = ModusCooperationisRestitutio.consensus ∨
      m = ModusCooperationisRestitutio.palpo ∨
      m = ModusCooperationisRestitutio.receptatio ∨
      m = ModusCooperationisRestitutio.participatio) →
    S.cooperatioModus c d m → S.restitutioEstDebita c d) ∧
  (∀ c d m,
    (m = ModusCooperationisRestitutio.mutus ∨
      m = ModusCooperationisRestitutio.nonObstans ∨
      m = ModusCooperationisRestitutio.nonManifestans) →
    S.cooperatioModus c d m →
    (S.teneturExOfficioImpedire c d → S.restitutioEstDebita c d) ∧
    (S.estSolaOmissio c d → ¬ S.teneturExOfficioImpedire c d → ¬ S.restitutioEstDebita c d))

/--
@provenance st_id="II-II.q62.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Voluntarium", "Simpliciter", "Ratio"]
@english_summary "Because retaining another's property violates justice, a debtor is bound to immediate restitution unless excused by impossibility, lack of notice of the owner, owner's consent to delay, or grave danger; unjustified delay aggravates the damage."
-/
def thesis_II_II_q62_a8 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  ∀ d x r, S.restitutioEstDebita d x → S.estRestitutio r →
    S.restituens d r → S.ablatumInRestitutione r x →
    ((∀ e, ¬ S.habetExcusationemDilatio r e) →
      S.restitutioEstImmediata r ∧ S.immediataPred.simpliciter r) ∧
    ((∃ e, S.habetExcusationemDilatio r e) →
      S.immediataPred.secundumQuid RespectusQualificatio.inCasuNecessitatisExtremae r) ∧
    ((∀ e, ¬ S.habetExcusationemDilatio r e) →
      ¬ S.restitutioEstImmediata r → S.dilatioIniustaAggravatDamnum r)

/--
@provenance st_id="II-II.q63.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaDistributiva", "Persona", "Vitium", "Ratio"]
@english_summary "Respect of persons is a sin opposed to distributive justice, occurring when a good is assigned on account of an irrelevant personal condition rather than the due cause of worthiness, breaking geometrical proportionality."
-/
def thesis_II_II_q63_a1 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  ∀ a, (S.estDistributio a ∧ S.causaAttribuendi a = CausaDignitatis.condicioIrrelevans) →
    S.estAcceptioPersonarum a ∧
    S.estPeccatum a ∧
    S.opponiturIustitiae a SpeciesIustitiae.iustitiaDistributiva ∧
    S.estIniquaDistributio a

/--
@provenance st_id="II-II.q63.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaDistributiva", "Persona", "BonumCommune", "Vitium"]
@english_summary "Respect of persons takes place in the entrusted dispensation of spiritual goods whenever they are conferred for irrelevant personal conditions rather than spiritual suitability, while freely bestowed unowed grace incurs no respect of persons."
-/
def thesis_II_II_q63_a2 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  (∀ a, S.estDispensatioSpiritualium a → ¬ S.estGratiaGratisData a →
    S.genusBoniDistributi a = SpeciesBoniDistributi.bonumSpirituale →
    S.causaAttribuendi a = CausaDignitatis.condicioIrrelevans →
    S.estAcceptioPersonarum a ∧ S.estPeccatum a) ∧
  (∀ a, S.estGratiaGratisData a → ¬ S.estAcceptioPersonarum a)

/--
@provenance st_id="II-II.q63.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaDistributiva", "Persona", "Virtus", "Ratio"]
@english_summary "In showing honor, respect of persons occurs when honor is paid for an irrelevant attribute rather than excellence of virtue or rightful office; encodes the non-bijective disputatio where all three objections are resolved directly in the corpus."
-/
def thesis_II_II_q63_a3 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  (∀ a, S.estExhibitioHonorum a →
    S.genusBoniDistributi a = SpeciesBoniDistributi.honor →
    S.estHonorRationeOfficiiAutVirtutis a →
    S.causaAttribuendi a = CausaDignitatis.virtusEtOfficium →
    ¬ S.estAcceptioPersonarum a) ∧
  (∀ a, S.estExhibitioHonorum a →
    S.causaAttribuendi a = CausaDignitatis.condicioIrrelevans →
    S.estAcceptioPersonarum a ∧ S.estPeccatum a) ∧
  S.disputatio ⟨"II-II.q63.a3"⟩ = disputatio_II_II_q63_a3 ∧
  disputatio_II_II_q63_a3.numAdObj = 0 ∧
  disputatio_II_II_q63_a3.directeInCorpore = [1, 2, 3]

/--
@provenance st_id="II-II.q63.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaDistributiva", "IustitiaParticularis", "Persona", "Ratio", "Vitium"]
@english_summary "Respect of persons occurs in judicial sentences when a judge departs from the merits of the cause to favor an irrelevant personal condition, corrupting both distributive and commutative justice and rendering the sentence iniquitous."
-/
def thesis_II_II_q63_a4 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  ∀ a, S.estSententiaIudicialis a →
    S.genusBoniDistributi a = SpeciesBoniDistributi.sententiaIudicialis →
    ¬ S.secundumMeritaCausae a →
    S.causaAttribuendi a = CausaDignitatis.condicioIrrelevans →
    S.estAcceptioPersonarum a ∧
    S.estPeccatum a ∧
    S.opponiturIustitiae a SpeciesIustitiae.iustitiaDistributiva ∧
    S.opponiturIustitiae a SpeciesIustitiae.iustitiaCommutativa ∧
    S.statusIudicii a = StatusIudicii.iudiciumIniquum

end FormalSumma.BlindA.II_II_Q59_Q63_DeIustitia
