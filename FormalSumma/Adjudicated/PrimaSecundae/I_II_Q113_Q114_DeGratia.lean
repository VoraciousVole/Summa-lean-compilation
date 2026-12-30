import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.I_II_Q113_Q114_DeGratia

/-!
@provenance st_id="I-II.q113.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Virtus", "BonumCommune", "Iustitia", "IustitiaLegalis", "PeccatumMortale", "Gratia", "Ratio", "Esse", "FormaSubstantialis", "SecundumSe", "Natura", "Simpliciter", "SecundumQuid", "Ius", "IusPaternum", "PerSe", "Voluntarium", "UltimusFinis"]
@english_summary "Adjudicated formalization of Summa Theologiae Prima Secundae, Questions 113-114 (I_II_Q113_Q114_DeGratia, 20 articles): De effectibus gratiae — De iustificatione impii (q. 113) and De merito (q. 114). Imports Kernel interfaces and ImplicitPremisesI_II_Q113_Q114_DeGratia (IP-1131..IP-1142), explicitly models all 3 non-bijective Disputatio articles (I-II.q113.a9, I-II.q114.a9, I-II.q114.a10), and exposes open Prop fields for Ω₀ instantiation and counterfactual mutant verification."
-/

namespace FormalSumma.Adjudicated.I_II_Q113_Q114_DeGratia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q113_Q114_DeGratia

/-! ## Adjudicated Cluster Vocabulary -/

/-- Dual sense of justice: inter-agent virtue (`IustitiaLegalis` / particular) vs. interior metaphorical rectitude (`ST I-II, q. 113, a. 1`). -/
inductive SensusIustitiae where
  | interAgentemParticularemVelLegalem
  | interiorRectitudoMetaphorica
  deriving DecidableEq, Repr

/-- The four ordered requisites concurring in the justification of the ungodly (`ST I-II, q. 113, aa. 6, 8`). -/
inductive RequisitumIustificationis where
  | infusioGratiae
  | motusLiberiArbitriiInDeumPerFidem
  | motusLiberiArbitriiContraPeccatum
  | remissioCulpae
  deriving DecidableEq, Repr

/-- Subject classes regarding the necessity of an actual free-will movement (`ST I-II, q. 113, a. 3`). -/
inductive SubiectumIustificationis where
  | adultusCumUsuRationis
  | parvulusVelCarensUsuRationis
  deriving DecidableEq, Repr

/-- Formed faith informed by charity vs. unformed faith alone (`ST I-II, q. 113, a. 4`). -/
inductive ModusFidei where
  | fidesInformisSola
  | fidesFormataPerCaritatem
  deriving DecidableEq, Repr

/-- Manner of contrition required against sin in justification (`ST I-II, q. 113, a. 5`). -/
inductive ModusContritionis where
  | detestatioPeccatorumCumProposito
  | rememoratioExplicitaOmniumOblitorum
  deriving DecidableEq, Repr

/-- Instantaneous divine infusion vs. successive temporal mutation (`ST I-II, q. 113, a. 7`). -/
inductive OrdoTemporisIustificationis where
  | inInstantiExInfinitateVirtutisDivinae
  | successiveInTemporeExResistentia
  deriving DecidableEq, Repr

/-- Respectus comparing divine works: mode of production, proportion of gift, and final glory (`ST I-II, q. 113, a. 9`). -/
inductive RespectusMagnitudinisOperis where
  | exParteModiAgendiExNihilo
  | exParteOperisEtQuantitatisProportionis
  | glorificatioSimpliciterInTermino
  deriving DecidableEq, Repr

/-- Ordinary non-miraculous justification vs. miraculous suddenness in mode (`ST I-II, q. 113, a. 10`). -/
inductive ModusMiraculi where
  | ordinariaIustificatioAnimaeCapacisDei
  | extraordinariaSubitoPraeterConsuetumModumUtPaulus
  deriving DecidableEq, Repr

/-- Respectus of debt in merit before God: strict equality vs. divine ordination and paternal right (`ST I-II, q. 114, a. 1`). -/
inductive RespectusDebitiDivini where
  | simpliciterInterAequales
  | secundumOrdinationemDivinamEtIusPaternum
  deriving DecidableEq, Repr

/-- States of man considered with respect to meriting eternal life (`ST I-II, q. 114, a. 2`). -/
inductive StatusHominisAdMeritum where
  | naturaIntegraSineGratia
  | naturaCorruptaSineGratia
  | statusGratiae
  deriving DecidableEq, Repr

/-- Dual principle of a meritorious act: free will alone vs. Holy Spirit's grace and adoption (`ST I-II, q. 114, a. 3`). -/
inductive PrincipiumMeriti where
  | exLiberoArbitrioTantum
  | exGratiaSpiritusSanctiEtAdoptione
  deriving DecidableEq, Repr

/-- Condign merit vs. congruous merit (`ST I-II, q. 114, aa. 3, 5-8`). -/
inductive ModusMeriti where
  | exCondigno
  | exCongruo
  deriving DecidableEq, Repr

/-- Meriting first grace for another: mere just human vs. Christ as Head of the Church (`ST I-II, q. 114, a. 6`). -/
inductive PersonaMerensProAlio where
  | purusHomoIustus
  | christusCaputEcclesiae
  deriving DecidableEq, Repr

/-- Wayfarer perseverance (*in via*) vs. beatific perseverance (*in patria*) (`ST I-II, q. 114, a. 9`). -/
inductive SpeciesPerseverantiae where
  | perseverantiaViae
  | perseverantiaGloriaeInPatria
  deriving DecidableEq, Repr

/-- Aspect under which temporal goods fall under merit (`ST I-II, q. 114, a. 10`). -/
inductive RespectusBonorumTemporalium where
  | utInstrumentaAdFinemUltimum
  | secundumSeUtBonaParticularia
  deriving DecidableEq, Repr

/-- Structural loci within an article's Scholastic *Disputatio* (including direct Respondeo and SC qualification). -/
inductive LocusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  | sc1
  | respondeo
  | res1
  | res2
  | res3
  | res4
  | res5
  deriving DecidableEq, Repr

/-- Dialectical relation tagging each many-to-many *Disputatio* edge. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  | directRespondeo
  deriving DecidableEq, Repr

/-! ## Canonical Adjudicated State -/

/--
Open, universe-free carrier state for cluster `I_II_Q113_Q114_DeGratia` (`ST I-II, qq. 113-114`).
Every doctrinal thesis is exposed as an independent `Prop` field (or Kernel `Prop`-valued
structure/predicate) alongside `ip : ImplicitPremisesI_II_Q113_Q114_DeGratia`, enabling faithful
instantiation over `Ω₀` and single-field counterfactual mutant verification.
-/
structure I_II_Q113_Q114_DeGratiaState where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-1131`..`IP-1142`). -/
  ip : ImplicitPremisesI_II_Q113_Q114_DeGratia
  /-- Three-tier Thomistic modality separating fittingness, suppositional necessity, and possibility. -/
  ordoModalis : OrdoModalis
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Q113 a.1: Justification of the ungodly as remission of sins
  iustitiaSecundumSensum : SensusIustitiae → Prop
  iustificatioImpiiEstTransmutatioAdIustitiam : Prop
  iustificatioImpiiEstRemissioPeccatorum : Prop
  -- Q113 a.2: Infusion of grace required for remission of guilt
  remissioOffensaeExigitBenevolentiamDei : Prop
  remissioCulpaeExigitGratiaeInfusionem : Prop
  cessatioActusVelTransitusAdAliudVitiumTollitReatum : Prop
  -- Q113 a.3: Movement of free choice required in adults
  deusMovetOmniaSecundumPropriamNaturam : Prop
  requiriturMotusLiberiArbitrii : SubiectumIustificationis → Prop
  -- Q113 a.4: Movement of formed faith required
  fidesEstPrimaConversioMentisAdDeum : Prop
  requiriturMotusFidei : ModusFidei → Prop
  -- Q113 a.5: Movement of free choice against sin
  requiriturMotusContraPeccatum : ModusContritionis → Prop
  contritioUniversalisSufficitProOblitis : Prop
  -- Q113 a.6: Four requisites & substance-vs.-object identity of grace and remission
  infusioEtRemissio : DistinctioReEtRatione RequisitumIustificationis
  connumeraturInIustificatione : RequisitumIustificationis → Prop
  -- Q113 a.7: Instantaneity of justification
  iustificatioFitInTempore : OrdoTemporisIustificationis → Prop
  daturUltimumTempusPeccatiEtPrimumInstansGratiae : Prop
  daturUltimumInstansPeccati : Prop
  -- Q113 a.8: Natural order of the four requisites
  gratiaeInfusioEstNaturaliterPrima : Prop
  ordoNaturalisPraeceditMotusInDeumMotumContraPeccatum : Prop
  motusContraPeccatumPraeceditRemissionemCulpae : Prop
  -- Q113 a.9: Justification as God's greatest work (qualified comparison)
  creatioExNihiloMaximusModusAgendi : Prop
  bonumGratiaeUniusMaiusBonoNaturaeTotiusUniversi : Prop
  iustificatioMaiorGlorificatione : QualifiedPred Unit RespectusMagnitudinisOperis
  -- Q113 a.10: Non-miraculous vs. miraculous quoad modum
  animaEstNaturaliterCapaxDeiUtImago : Prop
  iustificatioEstMiraculosa : ModusMiraculi → Prop
  -- Q114 a.1: Merit before God by divine ordination & proportional right
  homoPotestMereriADeo : QualifiedPred Unit RespectusDebitiDivini
  meritumExigitMotumVoluntarium : Prop
  meritumFacitDeumDebitoremSibiIpsi : Prop
  -- Q114 a.2: No merit of eternal life without grace
  potestMereriVitamAeternam : StatusHominisAdMeritum → Prop
  nihilAgitUltraSuamVirtutem : Prop
  -- Q114 a.3: Condign vs. congruous merit in grace
  mereturVitamAeternamExPrincipio : PrincipiumMeriti → ModusMeriti → Prop
  meritumCondignumInGratiaConveniens : Prop
  -- Q114 a.4: Charity as principal principle of merit
  caritasEstPrincipalePrincipiumMerendi : Prop
  caritasImperatOmnibusVirtutibusUtFinisUltimus : Prop
  dilectioMaximeFacitActumVoluntarium : Prop
  -- Q114 a.5: No one can merit first grace for himself
  homoPotestSibiMereriPrimamGratiam : ModusMeriti → Prop
  principiumMeritiNonCaditSubEodemMerito : Prop
  -- Q114 a.6: Meriting first grace for another (Christ condignly vs. saints congruously)
  potestMereriPrimamGratiamAlteri : PersonaMerensProAlio → ModusMeriti → Prop
  -- Q114 a.7: No merit of restoration after a future fall
  homoPotestSibiMereriReparationemPostLapsum : ModusMeriti → Prop
  peccatumMortaleInterrumpitMotionemGratiae : Prop
  -- Q114 a.8: Merit of increase of grace and charity
  homoInGratiaMereturAugmentumGratiaeEtCaritatis : ModusMeriti → Prop
  motusGratiaeExtenditurAdAugmentum : Prop
  -- Q114 a.9: No merit of wayfarer perseverance vs. perseverance of glory
  homoPotestMereriPerseverantiam : SpeciesPerseverantiae → Prop
  perseverantiaViaeDependetExSoloMotuDivinoUtPrincipio : Prop
  -- Q114 a.10: Temporal goods falling under merit simpliciter vs. secundum quid
  bonaTemporaliaCaduntSubMerito : QualifiedPred RespectusBonorumTemporalium Unit

/-! ## Shared Bridge Conjunction & Disputatio Helpers -/

/-- Complete conjunction of all five non-physical implicit premises (`IP-1131`..`IP-1142`). -/
def allNonPhysicalIP (ip : ImplicitPremisesI_II_Q113_Q114_DeGratia) : Prop :=
  ip.ip_1131_iustitia_metaphorica_pax_gratiae_et_motus_liberi_arbitrii ∧
  ip.ip_1132_motus_triplex_accessus_recessus_et_identitas_actu ∧
  ip.ip_1133_instantaneitas_ordo_naturae_et_ratio_miraculi ∧
  ip.ip_1141_iustitia_proportionis_condignum_et_primatus_caritatis ∧
  ip.ip_1142_terminus_vs_principium_meriti_et_bona_temporalia

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q113_Q114_DeGratiaState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-! ## Article-Level Clauses Composing `RespondeoBody` -/

/-- `I-II.q113.a1` core doctrinal clause: justification of the ungodly as interior rectitude and remission of sins (`IP-1131`). -/
def clause_q113_a1 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1131_iustitia_metaphorica_pax_gratiae_et_motus_liberi_arbitrii →
    M.iustitiaSecundumSensum .interAgentemParticularemVelLegalem ∧
    M.iustitiaSecundumSensum .interiorRectitudoMetaphorica ∧
    M.iustificatioImpiiEstTransmutatioAdIustitiam ∧
    M.iustificatioImpiiEstRemissioPeccatorum) ∧
  disputatio_3obj_refuted M "I-II.q113.a1"

/-- `I-II.q113.a2` core doctrinal clause: infusion of grace required for remission of guilt (`IP-1131`). -/
def clause_q113_a2 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1131_iustitia_metaphorica_pax_gratiae_et_motus_liberi_arbitrii →
    M.remissioOffensaeExigitBenevolentiamDei ∧
    M.remissioCulpaeExigitGratiaeInfusionem ∧
    ¬ M.cessatioActusVelTransitusAdAliudVitiumTollitReatum) ∧
  M.disputatioEdge ⟨"I-II.q113.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q113.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q113.a2"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q113.a3` core doctrinal clause: adult justification requires a movement of free choice (`IP-1131`). -/
def clause_q113_a3 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1131_iustitia_metaphorica_pax_gratiae_et_motus_liberi_arbitrii →
    M.deusMovetOmniaSecundumPropriamNaturam ∧
    M.requiriturMotusLiberiArbitrii .adultusCumUsuRationis ∧
    ¬ M.requiriturMotusLiberiArbitrii .parvulusVelCarensUsuRationis) ∧
  disputatio_3obj_refuted M "I-II.q113.a3"

/-- `I-II.q113.a4` core doctrinal clause: justification requires a movement of formed faith (`IP-1132`). -/
def clause_q113_a4 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1132_motus_triplex_accessus_recessus_et_identitas_actu →
    M.fidesEstPrimaConversioMentisAdDeum ∧
    M.requiriturMotusFidei .fidesFormataPerCaritatem ∧
    ¬ M.requiriturMotusFidei .fidesInformisSola) ∧
  disputatio_3obj_refuted M "I-II.q113.a4"

/-- `I-II.q113.a5` core doctrinal clause: justification requires a movement of free choice against sin (`IP-1132`). -/
def clause_q113_a5 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1132_motus_triplex_accessus_recessus_et_identitas_actu →
    M.requiriturMotusContraPeccatum .detestatioPeccatorumCumProposito ∧
    ¬ M.requiriturMotusContraPeccatum .rememoratioExplicitaOmniumOblitorum ∧
    M.contritioUniversalisSufficitProOblitis) ∧
  disputatio_3obj_refuted M "I-II.q113.a5"

/-- `I-II.q113.a6` core doctrinal clause: remission of sins connumerated among the four requisites (`IP-1132`). -/
def clause_q113_a6 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1132_motus_triplex_accessus_recessus_et_identitas_actu →
    M.infusioEtRemissio.idemRe .infusioGratiae .remissioCulpae ∧
    M.infusioEtRemissio.differensRatione .infusioGratiae .remissioCulpae ∧
    M.connumeraturInIustificatione .infusioGratiae ∧
    M.connumeraturInIustificatione .motusLiberiArbitriiInDeumPerFidem ∧
    M.connumeraturInIustificatione .motusLiberiArbitriiContraPeccatum ∧
    M.connumeraturInIustificatione .remissioCulpae) ∧
  M.disputatioEdge ⟨"I-II.q113.a6"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q113.a6"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q113.a6"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q113.a7` core doctrinal clause: justification occurs instantaneously, not successively (`IP-1133`). -/
def clause_q113_a7 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1133_instantaneitas_ordo_naturae_et_ratio_miraculi →
    M.iustificatioFitInTempore .inInstantiExInfinitateVirtutisDivinae ∧
    ¬ M.iustificatioFitInTempore .successiveInTemporeExResistentia ∧
    M.daturUltimumTempusPeccatiEtPrimumInstansGratiae ∧
    ¬ M.daturUltimumInstansPeccati) ∧
  M.disputatioEdge ⟨"I-II.q113.a7"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q113.a7"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q113.a7"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q113.a7"⟩ .res4 .obj4 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q113.a7"⟩ .res5 .obj5 .distinguishedSecundumQuid

/-- `I-II.q113.a8` core doctrinal clause: infusion of grace is naturally first among the four requisites (`IP-1133`). -/
def clause_q113_a8 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1133_instantaneitas_ordo_naturae_et_ratio_miraculi →
    M.gratiaeInfusioEstNaturaliterPrima ∧
    M.ordoNaturalisPraeceditMotusInDeumMotumContraPeccatum ∧
    M.motusContraPeccatumPraeceditRemissionemCulpae) ∧
  M.disputatioEdge ⟨"I-II.q113.a8"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q113.a8"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q113.a8"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q113.a9` core doctrinal clause (non-bijective *Disputatio*): justification as God's greatest work by proportional magnitude (`IP-1133`). -/
def clause_q113_a9 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1133_instantaneitas_ordo_naturae_et_ratio_miraculi →
    M.creatioExNihiloMaximusModusAgendi ∧
    M.bonumGratiaeUniusMaiusBonoNaturaeTotiusUniversi ∧
    ¬ M.iustificatioMaiorGlorificatione.simpliciter () ∧
    M.iustificatioMaiorGlorificatione.secundumQuid .exParteOperisEtQuantitatisProportionis () ∧
    ¬ M.iustificatioMaiorGlorificatione.secundumQuid .glorificatioSimpliciterInTermino ()) ∧
  M.disputatioEdge ⟨"I-II.q113.a9"⟩ .respondeo .obj1 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q113.a9"⟩ .res1 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q113.a9"⟩ .res2 .obj3 .refutedPremise

/-- `I-II.q113.a10` core doctrinal clause: ordinary justification is non-miraculous because the soul is naturally *capax Dei* (`IP-1133`). -/
def clause_q113_a10 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1133_instantaneitas_ordo_naturae_et_ratio_miraculi →
    M.animaEstNaturaliterCapaxDeiUtImago ∧
    ¬ M.iustificatioEstMiraculosa .ordinariaIustificatioAnimaeCapacisDei ∧
    M.iustificatioEstMiraculosa .extraordinariaSubitoPraeterConsuetumModumUtPaulus) ∧
  disputatio_3obj_refuted M "I-II.q113.a10"

/-- `I-II.q114.a1` core doctrinal clause: man merits from God by proportional right presupposing divine ordination (`IP-1141`). -/
def clause_q114_a1 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1141_iustitia_proportionis_condignum_et_primatus_caritatis →
    ¬ M.homoPotestMereriADeo.simpliciter () ∧
    ¬ M.homoPotestMereriADeo.secundumQuid .simpliciterInterAequales () ∧
    M.homoPotestMereriADeo.secundumQuid .secundumOrdinationemDivinamEtIusPaternum () ∧
    M.meritumExigitMotumVoluntarium ∧
    M.meritumFacitDeumDebitoremSibiIpsi) ∧
  M.disputatioEdge ⟨"I-II.q114.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q114.a1"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q114.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q114.a2` core doctrinal clause: no one without grace can merit eternal life in intact or fallen nature (`IP-1141`). -/
def clause_q114_a2 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1141_iustitia_proportionis_condignum_et_primatus_caritatis →
    M.nihilAgitUltraSuamVirtutem ∧
    ¬ M.potestMereriVitamAeternam .naturaIntegraSineGratia ∧
    ¬ M.potestMereriVitamAeternam .naturaCorruptaSineGratia ∧
    M.potestMereriVitamAeternam .statusGratiae) ∧
  disputatio_3obj_refuted M "I-II.q114.a2"

/-- `I-II.q114.a3` core doctrinal clause: a person in grace merits eternal life condignly from the Holy Spirit's motion (`IP-1141`). -/
def clause_q114_a3 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1141_iustitia_proportionis_condignum_et_primatus_caritatis →
    M.mereturVitamAeternamExPrincipio .exGratiaSpiritusSanctiEtAdoptione .exCondigno ∧
    ¬ M.mereturVitamAeternamExPrincipio .exLiberoArbitrioTantum .exCondigno ∧
    M.mereturVitamAeternamExPrincipio .exLiberoArbitrioTantum .exCongruo ∧
    M.ordoModalis.conveniens M.meritumCondignumInGratiaConveniens ∧
    M.meritumCondignumInGratiaConveniens) ∧
  M.disputatioEdge ⟨"I-II.q114.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q114.a3"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q114.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q114.a4` core doctrinal clause: grace is the principle of merit principally through charity (`IP-1141`). -/
def clause_q114_a4 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1141_iustitia_proportionis_condignum_et_primatus_caritatis →
    M.caritasEstPrincipalePrincipiumMerendi ∧
    M.caritasImperatOmnibusVirtutibusUtFinisUltimus ∧
    M.dilectioMaximeFacitActumVoluntarium) ∧
  M.disputatioEdge ⟨"I-II.q114.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q114.a4"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q114.a4"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q114.a5` core doctrinal clause: no man can merit the first grace for himself (`IP-1142`). -/
def clause_q114_a5 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1142_terminus_vs_principium_meriti_et_bona_temporalia →
    M.principiumMeritiNonCaditSubEodemMerito ∧
    ¬ M.homoPotestSibiMereriPrimamGratiam .exCondigno ∧
    ¬ M.homoPotestSibiMereriPrimamGratiam .exCongruo) ∧
  disputatio_3obj_refuted M "I-II.q114.a5"

/-- `I-II.q114.a6` core doctrinal clause: no mere man merits first grace condignly for another; saints merit it congruously, Christ condignly (`IP-1142`). -/
def clause_q114_a6 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1142_terminus_vs_principium_meriti_et_bona_temporalia →
    M.potestMereriPrimamGratiamAlteri .christusCaputEcclesiae .exCondigno ∧
    ¬ M.potestMereriPrimamGratiamAlteri .purusHomoIustus .exCondigno ∧
    M.potestMereriPrimamGratiamAlteri .purusHomoIustus .exCongruo) ∧
  disputatio_3obj_refuted M "I-II.q114.a6"

/-- `I-II.q114.a7` core doctrinal clause: no one can merit restoration after a future mortal fall (`IP-1142`). -/
def clause_q114_a7 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1142_terminus_vs_principium_meriti_et_bona_temporalia →
    M.peccatumMortaleInterrumpitMotionemGratiae ∧
    ¬ M.homoPotestSibiMereriReparationemPostLapsum .exCondigno ∧
    ¬ M.homoPotestSibiMereriReparationemPostLapsum .exCongruo) ∧
  M.disputatioEdge ⟨"I-II.q114.a7"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q114.a7"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q114.a7"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q114.a8` core doctrinal clause: a person in grace merits condignly the increase of grace and charity (`IP-1142`). -/
def clause_q114_a8 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1142_terminus_vs_principium_meriti_et_bona_temporalia →
    M.motusGratiaeExtenditurAdAugmentum ∧
    M.homoInGratiaMereturAugmentumGratiaeEtCaritatis .exCondigno) ∧
  disputatio_3obj_refuted M "I-II.q114.a8"

/-- `I-II.q114.a9` core doctrinal clause (non-bijective *Disputatio*): wayfarer perseverance cannot be merited, unlike perseverance in glory (`IP-1142`). -/
def clause_q114_a9 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1142_terminus_vs_principium_meriti_et_bona_temporalia →
    M.perseverantiaViaeDependetExSoloMotuDivinoUtPrincipio ∧
    ¬ M.homoPotestMereriPerseverantiam .perseverantiaViae ∧
    M.homoPotestMereriPerseverantiam .perseverantiaGloriaeInPatria) ∧
  M.disputatioEdge ⟨"I-II.q114.a9"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q114.a9"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q114.a9"⟩ .respondeo .obj3 .directRespondeo

/-- `I-II.q114.a10` core doctrinal clause (non-bijective *Disputatio*): temporal goods fall under merit *simpliciter* as aids to beatitude, *secundum quid* in themselves (`IP-1142`). -/
def clause_q114_a10 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  (M.ip.ip_1142_terminus_vs_principium_meriti_et_bona_temporalia →
    M.bonaTemporaliaCaduntSubMerito.simpliciter .utInstrumentaAdFinemUltimum ∧
    ¬ M.bonaTemporaliaCaduntSubMerito.simpliciter .secundumSeUtBonaParticularia ∧
    M.bonaTemporaliaCaduntSubMerito.secundumQuid () .secundumSeUtBonaParticularia) ∧
  M.disputatioEdge ⟨"I-II.q114.a10"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q114.a10"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q114.a10"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q114.a10"⟩ .res4 .sc1 .qualifiedSedContra

/-! ## Master Cluster Body (`RespondeoBody`) -/

/-- Question 113 sub-conjunction (`I-II.q113.a1` – `I-II.q113.a10`). -/
def RespondeoBodyQ113 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  clause_q113_a1 M ∧ clause_q113_a2 M ∧ clause_q113_a3 M ∧ clause_q113_a4 M ∧ clause_q113_a5 M ∧
  clause_q113_a6 M ∧ clause_q113_a7 M ∧ clause_q113_a8 M ∧ clause_q113_a9 M ∧ clause_q113_a10 M

/-- Question 114 sub-conjunction (`I-II.q114.a1` – `I-II.q114.a10`). -/
def RespondeoBodyQ114 (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  clause_q114_a1 M ∧ clause_q114_a2 M ∧ clause_q114_a3 M ∧ clause_q114_a4 M ∧ clause_q114_a5 M ∧
  clause_q114_a6 M ∧ clause_q114_a7 M ∧ clause_q114_a8 M ∧ clause_q114_a9 M ∧ clause_q114_a10 M

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 20 articles of
`ST I-II, qq. 113-114` together with explicit `IP-1131..IP-1142` bridge premises and full
bijective and non-bijective (`I-II.q113.a9`, `I-II.q114.a9`, `I-II.q114.a10`) *Disputatio* soundness.
Negating any individual conjunct yields a counterfeit-satisfiable mutant (`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q113_Q114_DeGratiaState) : Prop :=
  allNonPhysicalIP M.ip ∧
  RespondeoBodyQ113 M ∧
  RespondeoBodyQ114 M

/-! ## Question 113: De iustificatione impii (`I-II.q113.a1` – `I-II.q113.a10`) -/

/--
@provenance st_id="I-II.q113.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IustitiaLegalis", "PeccatumMortale", "Motus", "Ratio"]
@english_summary "Taken passively, the justification of the ungodly is a movement from the contrary state of injustice to interior metaphorical justice (the subjection of mind to God and lower powers to reason), and therefore consists in the remission of sins (IP-1131). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q113_a1 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    M.iustitiaSecundumSensum .interAgentemParticularemVelLegalem ∧
    M.iustitiaSecundumSensum .interiorRectitudoMetaphorica ∧
    M.iustificatioImpiiEstTransmutatioAdIustitiam ∧
    M.iustificatioImpiiEstRemissioPeccatorum ∧
    disputatio_3obj_refuted M "I-II.q113.a1" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.1
  have ⟨hInter, hMet, hTrans, hRem⟩ := hCore hIP
  exact ⟨hInter, hMet, hTrans, hRem, hDisp⟩

/--
@provenance st_id="I-II.q113.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "PeccatumMortale", "Iustitia"]
@english_summary "Because mortal sin offends God, remission of guilt requires reconciliation of God's active goodwill imprinting the created gift of habitual grace; merely ceasing an act or turning to a contrary vice leaves the debt of aversion intact (IP-1131). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q113_a2 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    M.remissioOffensaeExigitBenevolentiamDei ∧
    M.remissioCulpaeExigitGratiaeInfusionem ∧
    ¬ M.cessatioActusVelTransitusAdAliudVitiumTollitReatum ∧
    M.disputatioEdge ⟨"I-II.q113.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q113.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q113.a2"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.1
  have ⟨hBen, hInf, hNCess⟩ := hCore hIP
  exact ⟨hBen, hInf, hNCess, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q113.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Natura", "Voluntarium"]
@english_summary "God moves every creature according to its proper nature; hence adult justification requires a deliberate movement of free choice (ActusHumanus) consenting to grace, whereas infants and those lacking reason are justified without their own actual movement (IP-1131). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q113_a3 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    M.deusMovetOmniaSecundumPropriamNaturam ∧
    M.requiriturMotusLiberiArbitrii .adultusCumUsuRationis ∧
    ¬ M.requiriturMotusLiberiArbitrii .parvulusVelCarensUsuRationis ∧
    disputatio_3obj_refuted M "I-II.q113.a3" := by
  have hIP := hB.1.1
  have hBridge := M.ip.bridge_ip_1131_motus_liberi_arbitrii hIP
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.1
  have ⟨hNat, hAd, hParv⟩ := hCore hIP
  exact ⟨hBridge.1, hNat, hAd, hParv, hDisp⟩

/--
@provenance st_id="I-II.q113.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Gratia", "Virtus"]
@english_summary "Because the first conversion of the human mind to God occurs through faith, a movement of faith informed by charity (rather than unformed faith alone) is required for the justification of the ungodly (IP-1132). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q113_a4 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    M.fidesEstPrimaConversioMentisAdDeum ∧
    M.requiriturMotusFidei .fidesFormataPerCaritatem ∧
    ¬ M.requiriturMotusFidei .fidesInformisSola ∧
    disputatio_3obj_refuted M "I-II.q113.a4" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.1
  have ⟨hPrim, hForm, hNInf⟩ := hCore hIP
  exact ⟨hPrim, hForm, hNInf, hDisp⟩

/--
@provenance st_id="I-II.q113.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "PeccatumMortale", "Voluntarium"]
@english_summary "Since motion between contraries involves withdrawal from the terminus a quo, justification requires a movement of free choice detesting sin with purpose of amendment; universal contrition suffices for forgotten sins without explicit recall of each (IP-1132). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q113_a5 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    M.requiriturMotusContraPeccatum .detestatioPeccatorumCumProposito ∧
    ¬ M.requiriturMotusContraPeccatum .rememoratioExplicitaOmniumOblitorum ∧
    M.contritioUniversalisSufficitProOblitis ∧
    disputatio_3obj_refuted M "I-II.q113.a5" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.2.1
  have ⟨hDet, hNRem, hUniv⟩ := hCore hIP
  exact ⟨hDet, hNRem, hUniv, hDisp⟩

/--
@provenance st_id="I-II.q113.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "PerSe", "Ratio"]
@english_summary "Four principles concur in justification—infusion of grace, movement of faith toward God, movement against sin, and remission of guilt—where grace-infusion and guilt-remission are identical in act (idem re) yet distinct in object (differens ratione) (IP-1132). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q113_a6 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    M.infusioEtRemissio.idemRe .infusioGratiae .remissioCulpae ∧
    M.infusioEtRemissio.differensRatione .infusioGratiae .remissioCulpae ∧
    M.connumeraturInIustificatione .infusioGratiae ∧
    M.connumeraturInIustificatione .motusLiberiArbitriiInDeumPerFidem ∧
    M.connumeraturInIustificatione .motusLiberiArbitriiContraPeccatum ∧
    M.connumeraturInIustificatione .remissioCulpae ∧
    M.disputatioEdge ⟨"I-II.q113.a6"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q113.a6"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q113.a6"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.1
  have hBridge := M.ip.bridge_ip_1132_infusio_et_remissio hIP
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.2.2.2.2.1
  have ⟨hId, hDiff, hG, hF, hC, hRem⟩ := hCore hIP
  have hDist := hBridge.1 M.infusioEtRemissio .infusioGratiae .remissioCulpae hId hDiff
  exact ⟨hBridge.2, hDist.1, hDist.2, hG, hF, hC, hRem, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q113.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "SecundumSe"]
@english_summary "Because infinite divine power disposes the soul instantaneously without resistance, justification occurs in an instant rather than successively, having a last time of sin and first instant of grace with no last instant of sin (IP-1133). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE; RES_5->OBJ_5:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q113_a7 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    M.iustificatioFitInTempore .inInstantiExInfinitateVirtutisDivinae ∧
    ¬ M.iustificatioFitInTempore .successiveInTemporeExResistentia ∧
    M.daturUltimumTempusPeccatiEtPrimumInstansGratiae ∧
    ¬ M.daturUltimumInstansPeccati ∧
    M.disputatioEdge ⟨"I-II.q113.a7"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q113.a7"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q113.a7"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q113.a7"⟩ .res4 .obj4 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q113.a7"⟩ .res5 .obj5 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4, hR5⟩ := hB.2.1.2.2.2.2.2.2.1
  have ⟨hInst, hNSucc, hUltT, hNUltI⟩ := hCore hIP
  exact ⟨hInst, hNSucc, hUltT, hNUltI, hR1, hR2, hR3, hR4, hR5⟩

/--
@provenance st_id="I-II.q113.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "Motus"]
@english_summary "Although temporally simultaneous, the four requisites follow a strict natural order: infusion of grace is naturally first, followed by free choice moving toward God, then against sin, terminating in remission of guilt (IP-1133). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q113_a8 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    M.gratiaeInfusioEstNaturaliterPrima ∧
    M.ordoNaturalisPraeceditMotusInDeumMotumContraPeccatum ∧
    M.motusContraPeccatumPraeceditRemissionemCulpae ∧
    M.disputatioEdge ⟨"I-II.q113.a8"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q113.a8"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q113.a8"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.2.2.2.2.2.2.1
  have ⟨hPrim, hMot, hRem⟩ := hCore hIP
  exact ⟨hPrim, hMot, hRem, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q113.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Creation excels in mode of action (ex nihilo), whereas justification excels in greatness of the work itself (the good of grace in one soul exceeds the natural good of the whole universe) and in proportional distance over glorification (IP-1133). Non-bijective Disputatio: 3 OBJ, 1 SC, 2 RES with DirectResp to OBJ_1. [RESPONDEO->OBJ_1:DIRECT_RESPONDEO; RES_1->OBJ_2:REFUTED_PREMISE; RES_2->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q113_a9 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    M.creatioExNihiloMaximusModusAgendi ∧
    M.bonumGratiaeUniusMaiusBonoNaturaeTotiusUniversi ∧
    ¬ M.iustificatioMaiorGlorificatione.simpliciter () ∧
    M.iustificatioMaiorGlorificatione.secundumQuid .exParteOperisEtQuantitatisProportionis () ∧
    ¬ M.iustificatioMaiorGlorificatione.secundumQuid .glorificatioSimpliciterInTermino () ∧
    M.disputatioEdge ⟨"I-II.q113.a9"⟩ .respondeo .obj1 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q113.a9"⟩ .res1 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q113.a9"⟩ .res2 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have hBridge := M.ip.bridge_ip_1133_ordo_naturae_et_miraculum hIP
  have ⟨hCore, hDR, hR1, hR2⟩ := hB.2.1.2.2.2.2.2.2.2.2.1
  have ⟨hCr, hBon, hNSimp, hProp, hNGlor⟩ := hCore hIP
  exact ⟨hBridge.1, hBridge.2, hCr, hBon, hNSimp, hProp, hNGlor, hDR, hR1, hR2⟩

/--
@provenance st_id="I-II.q113.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "Esse"]
@english_summary "Because the rational soul is naturally capax Dei as image of God, ordinary justification is not miraculous, though it can be miraculous quoad modum when sudden perfection bypasses customary gradual preparation (as in St. Paul) (IP-1133). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q113_a10 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    M.animaEstNaturaliterCapaxDeiUtImago ∧
    ¬ M.iustificatioEstMiraculosa .ordinariaIustificatioAnimaeCapacisDei ∧
    M.iustificatioEstMiraculosa .extraordinariaSubitoPraeterConsuetumModumUtPaulus ∧
    disputatio_3obj_refuted M "I-II.q113.a10" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.2.2.2.2.2.2
  have ⟨hCap, hNOrd, hExt⟩ := hCore hIP
  exact ⟨hCap, hNOrd, hExt, hDisp⟩

/-! ## Question 114: De merito (`I-II.q114.a1` – `I-II.q114.a10`) -/

/--
@provenance st_id="I-II.q114.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "IusPaternum", "Voluntarium", "Simpliciter", "SecundumQuid"]
@english_summary "Because strict justice requires equality, man cannot merit from God simpliciter as an equal, but only by proportional right analogous to ius paternum presupposing divine ordination, whereby God becomes debtor to Himself while man acts voluntarily (IP-1141). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q114_a1 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    (SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusPositivum) ∧
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    ¬ M.homoPotestMereriADeo.simpliciter () ∧
    ¬ M.homoPotestMereriADeo.secundumQuid .simpliciterInterAequales () ∧
    M.homoPotestMereriADeo.secundumQuid .secundumOrdinationemDivinamEtIusPaternum () ∧
    M.meritumExigitMotumVoluntarium ∧
    M.meritumFacitDeumDebitoremSibiIpsi ∧
    M.disputatioEdge ⟨"I-II.q114.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q114.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q114.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.2.1
  have hBridge := M.ip.bridge_ip_1141_ius_proportionis_et_condignum hIP
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.1
  have ⟨hNSimp, hNAeq, hOrd, hVol, hDeb⟩ := hCore hIP
  exact ⟨hBridge.1, hBridge.2.1, hNSimp, hNAeq, hOrd, hVol, hDeb, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q114.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Natura", "Virtus"]
@english_summary "Because nothing acts beyond its power (nihil agit ultra suam virtutem) and eternal life exceeds every created nature's proportion, no one without superadded grace can merit eternal life in either intact or corrupt nature (IP-1141). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q114_a2 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    M.nihilAgitUltraSuamVirtutem ∧
    ¬ M.potestMereriVitamAeternam .naturaIntegraSineGratia ∧
    ¬ M.potestMereriVitamAeternam .naturaCorruptaSineGratia ∧
    M.potestMereriVitamAeternam .statusGratiae ∧
    disputatio_3obj_refuted M "I-II.q114.a2" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1
  have ⟨hNihil, hNInt, hNCorr, hGr⟩ := hCore hIP
  exact ⟨hNihil, hNInt, hNCorr, hGr, hDisp⟩

/--
@provenance st_id="I-II.q114.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Virtus", "Iustitia"]
@english_summary "Considered as proceeding from free choice alone, a human work merits at most congruously; considered as proceeding from the grace of the Holy Spirit and adoptive sonship, a person in grace merits eternal life condignly (ex condigno) (IP-1141). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q114_a3 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    M.mereturVitamAeternamExPrincipio .exGratiaSpiritusSanctiEtAdoptione .exCondigno ∧
    ¬ M.mereturVitamAeternamExPrincipio .exLiberoArbitrioTantum .exCondigno ∧
    M.mereturVitamAeternamExPrincipio .exLiberoArbitrioTantum .exCongruo ∧
    M.ordoModalis.possibile M.meritumCondignumInGratiaConveniens ∧
    M.meritumCondignumInGratiaConveniens ∧
    M.disputatioEdge ⟨"I-II.q114.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q114.a3"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q114.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.2.1
  have hBridge := M.ip.bridge_ip_1141_ius_proportionis_et_condignum hIP
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.1
  have ⟨hCond, hNLibCond, hLibCong, hConv, hHolds⟩ := hCore hIP
  have hPoss := hBridge.2.2 M.ordoModalis M.meritumCondignumInGratiaConveniens hConv
  exact ⟨hCond, hNLibCond, hLibCong, hPoss, hHolds, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q114.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Virtus", "UltimusFinis", "Voluntarium"]
@english_summary "Grace is the principle of merit principally through charity, both because charity directly orders man to God as ultimate end (commanding all other virtues) and because love renders acts maximally voluntary (IP-1141). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q114_a4 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    M.caritasEstPrincipalePrincipiumMerendi ∧
    M.caritasImperatOmnibusVirtutibusUtFinisUltimus ∧
    M.dilectioMaximeFacitActumVoluntarium ∧
    M.disputatioEdge ⟨"I-II.q114.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q114.a4"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q114.a4"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.1
  have ⟨hCar, hImp, hVol⟩ := hCore hIP
  exact ⟨hCar, hImp, hVol, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q114.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Natura"]
@english_summary "Since what serves as the principle of meritorious motion cannot fall as term under that same merit, no man can merit for himself the first grace, either condignly or congruously (IP-1142). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q114_a5 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    M.principiumMeritiNonCaditSubEodemMerito ∧
    ¬ M.homoPotestSibiMereriPrimamGratiam .exCondigno ∧
    ¬ M.homoPotestSibiMereriPrimamGratiam .exCongruo ∧
    disputatio_3obj_refuted M "I-II.q114.a5" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.1
  have ⟨hPrinc, hNCond, hNCong⟩ := hCore hIP
  exact ⟨hPrinc, hNCond, hNCong, hDisp⟩

/--
@provenance st_id="I-II.q114.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Virtus"]
@english_summary "No mere human can merit the first grace condignly for another—that belongs solely to Christ as Head of the Church—yet a justified friend of God can merit another's first grace congruously (ex congruo) (IP-1142). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q114_a6 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    (∃ (Om : OrdoModalis) (p : Prop), Om.conveniens p ∧ ¬ Om.necessariumAbsolute p) ∧
    M.potestMereriPrimamGratiamAlteri .christusCaputEcclesiae .exCondigno ∧
    ¬ M.potestMereriPrimamGratiamAlteri .purusHomoIustus .exCondigno ∧
    M.potestMereriPrimamGratiamAlteri .purusHomoIustus .exCongruo ∧
    disputatio_3obj_refuted M "I-II.q114.a6" := by
  have hIP := hB.1.2.2.2.2
  have hBridge := M.ip.bridge_ip_1142_status_viae_et_bona_temporalia hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.1
  have ⟨hChr, hNPurCond, hPurCong⟩ := hCore hIP
  exact ⟨hBridge.2.1, hChr, hNPurCond, hPurCong, hDisp⟩

/--
@provenance st_id="I-II.q114.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "PeccatumMortale", "Motus"]
@english_summary "No one in grace can merit for himself restoration after a future mortal fall, neither condignly (since mortal sin severs the motion of prior grace) nor congruously (since the obstacle of sin resides in the same person) (IP-1142). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q114_a7 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    M.peccatumMortaleInterrumpitMotionemGratiae ∧
    ¬ M.homoPotestSibiMereriReparationemPostLapsum .exCondigno ∧
    ¬ M.homoPotestSibiMereriReparationemPostLapsum .exCongruo ∧
    M.disputatioEdge ⟨"I-II.q114.a7"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q114.a7"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q114.a7"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.2.2.2.1
  have ⟨hInt, hNCond, hNCong⟩ := hCore hIP
  exact ⟨hInt, hNCond, hNCong, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q114.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "Virtus"]
@english_summary "Because the motion of grace extends to every intermediate perfection up to eternal life, a person in grace condignly merits the increase of grace and charity (IP-1142). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q114_a8 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    M.motusGratiaeExtenditurAdAugmentum ∧
    M.homoInGratiaMereturAugmentumGratiaeEtCaritatis .exCondigno ∧
    disputatio_3obj_refuted M "I-II.q114.a8" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.1
  have ⟨hExt, hAug⟩ := hCore hIP
  exact ⟨hExt, hAug, hDisp⟩

/--
@provenance st_id="I-II.q114.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Motus", "UltimusFinis"]
@english_summary "Unlike perseverance in glory, final perseverance in this life (inVia) depends solely on the divine motion of grace as principle and therefore cannot be merited by man (IP-1142). Non-bijective Disputatio: 3 OBJ, 1 SC, 2 RES with DirectResp to OBJ_3. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RESPONDEO->OBJ_3:DIRECT_RESPONDEO]"
-/
theorem thm_I_II_q114_a9 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    M.perseverantiaViaeDependetExSoloMotuDivinoUtPrincipio ∧
    ¬ M.homoPotestMereriPerseverantiam .perseverantiaViae ∧
    M.homoPotestMereriPerseverantiam .perseverantiaGloriaeInPatria ∧
    M.disputatioEdge ⟨"I-II.q114.a9"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q114.a9"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q114.a9"⟩ .respondeo .obj3 .directRespondeo := by
  have hIP := hB.1.2.2.2.2
  have hBridge := M.ip.bridge_ip_1142_status_viae_et_bona_temporalia hIP
  have ⟨hCore, hR1, hR2, hDR⟩ := hB.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hDep, hNVia, hGlor⟩ := hCore hIP
  exact ⟨hBridge.1, hDep, hNVia, hGlor, hR1, hR2, hDR⟩

/--
@provenance st_id="I-II.q114.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Simpliciter", "SecundumQuid", "Gratia"]
@english_summary "Temporal goods fall under merit simpliciter insofar as they serve as instrumental aids toward the ultimate end, whereas considered in themselves they fall under merit only secundum quid (IP-1142). Non-bijective Disputatio: 3 OBJ, 1 SC, 4 RES with RES_4 qualifying SC_1. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->SC_1:QUALIFIED_SED_CONTRA]"
-/
theorem thm_I_II_q114_a10 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    M.bonaTemporaliaCaduntSubMerito.simpliciter .utInstrumentaAdFinemUltimum ∧
    ¬ M.bonaTemporaliaCaduntSubMerito.simpliciter .secundumSeUtBonaParticularia ∧
    M.bonaTemporaliaCaduntSubMerito.secundumQuid () .secundumSeUtBonaParticularia ∧
    M.disputatioEdge ⟨"I-II.q114.a10"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q114.a10"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q114.a10"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q114.a10"⟩ .res4 .sc1 .qualifiedSedContra := by
  have hIP := hB.1.2.2.2.2
  have hBridge := M.ip.bridge_ip_1142_status_viae_et_bona_temporalia hIP
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.2.2.2.2.2.2.2.2.2.2
  have ⟨hInst, hNPart, hSecPart⟩ := hCore hIP
  have hDist := hBridge.2.2 M.bonaTemporaliaCaduntSubMerito .secundumSeUtBonaParticularia () hNPart hSecPart
  exact ⟨hInst, hDist.1, hDist.2, hR1, hR2, hR3, hR4⟩

/-! ## Explicit Non-Bijective Disputatio Soundness & Cluster Summary -/

/-- Explicit certification of all three non-bijective *Disputatio* articles (`I-II.q113.a9`, `I-II.q114.a9`, `I-II.q114.a10`). -/
theorem thm_non_bijective_disputatio_soundness (M : I_II_Q113_Q114_DeGratiaState)
    (hB : RespondeoBody M) :
    (M.disputatioEdge ⟨"I-II.q113.a9"⟩ .respondeo .obj1 .directRespondeo ∧
     M.disputatioEdge ⟨"I-II.q113.a9"⟩ .res1 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q113.a9"⟩ .res2 .obj3 .refutedPremise) ∧
    (M.disputatioEdge ⟨"I-II.q114.a9"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q114.a9"⟩ .res2 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q114.a9"⟩ .respondeo .obj3 .directRespondeo) ∧
    (M.disputatioEdge ⟨"I-II.q114.a10"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q114.a10"⟩ .res2 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q114.a10"⟩ .res3 .obj3 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q114.a10"⟩ .res4 .sc1 .qualifiedSedContra) := by
  have h113_9 := thm_I_II_q113_a9 M hB
  have h114_9 := thm_I_II_q114_a9 M hB
  have h114_10 := thm_I_II_q114_a10 M hB
  exact ⟨⟨h113_9.2.2.2.2.2.2.2.1, h113_9.2.2.2.2.2.2.2.2.1, h113_9.2.2.2.2.2.2.2.2.2⟩,
         ⟨h114_9.2.2.2.2.1, h114_9.2.2.2.2.2.1, h114_9.2.2.2.2.2.2⟩,
         ⟨h114_10.2.2.2.1, h114_10.2.2.2.2.1, h114_10.2.2.2.2.2.1, h114_10.2.2.2.2.2.2⟩⟩

/-- Aggregate certificate tying key doctrinal theses across all 20 articles of `I_II_Q113_Q114_DeGratia`. -/
theorem thm_cluster_all_20 (M : I_II_Q113_Q114_DeGratiaState) (hB : RespondeoBody M) :
    M.iustificatioImpiiEstRemissioPeccatorum ∧
    M.remissioCulpaeExigitGratiaeInfusionem ∧
    (M.requiriturMotusLiberiArbitrii .adultusCumUsuRationis ∧
      ¬ M.requiriturMotusLiberiArbitrii .parvulusVelCarensUsuRationis) ∧
    (M.requiriturMotusFidei .fidesFormataPerCaritatem ∧
      ¬ M.requiriturMotusFidei .fidesInformisSola) ∧
    M.requiriturMotusContraPeccatum .detestatioPeccatorumCumProposito ∧
    (M.infusioEtRemissio.idemRe .infusioGratiae .remissioCulpae ∧
      M.infusioEtRemissio.differensRatione .infusioGratiae .remissioCulpae) ∧
    (M.iustificatioFitInTempore .inInstantiExInfinitateVirtutisDivinae ∧
      ¬ M.daturUltimumInstansPeccati) ∧
    M.gratiaeInfusioEstNaturaliterPrima ∧
    M.bonumGratiaeUniusMaiusBonoNaturaeTotiusUniversi ∧
    ¬ M.iustificatioEstMiraculosa .ordinariaIustificatioAnimaeCapacisDei ∧
    M.homoPotestMereriADeo.secundumQuid .secundumOrdinationemDivinamEtIusPaternum () ∧
    (¬ M.potestMereriVitamAeternam .naturaIntegraSineGratia ∧
      ¬ M.potestMereriVitamAeternam .naturaCorruptaSineGratia) ∧
    M.mereturVitamAeternamExPrincipio .exGratiaSpiritusSanctiEtAdoptione .exCondigno ∧
    M.caritasEstPrincipalePrincipiumMerendi ∧
    ¬ M.homoPotestSibiMereriPrimamGratiam .exCondigno ∧
    (M.potestMereriPrimamGratiamAlteri .christusCaputEcclesiae .exCondigno ∧
      ¬ M.potestMereriPrimamGratiamAlteri .purusHomoIustus .exCondigno ∧
      M.potestMereriPrimamGratiamAlteri .purusHomoIustus .exCongruo) ∧
    ¬ M.homoPotestSibiMereriReparationemPostLapsum .exCondigno ∧
    M.homoInGratiaMereturAugmentumGratiaeEtCaritatis .exCondigno ∧
    (¬ M.homoPotestMereriPerseverantiam .perseverantiaViae ∧
      M.homoPotestMereriPerseverantiam .perseverantiaGloriaeInPatria) ∧
    (M.bonaTemporaliaCaduntSubMerito.simpliciter .utInstrumentaAdFinemUltimum ∧
      ¬ M.bonaTemporaliaCaduntSubMerito.simpliciter .secundumSeUtBonaParticularia) :=
  ⟨(thm_I_II_q113_a1 M hB).2.2.2.1,
   (thm_I_II_q113_a2 M hB).2.1,
   ⟨(thm_I_II_q113_a3 M hB).2.2.1, (thm_I_II_q113_a3 M hB).2.2.2.1⟩,
   ⟨(thm_I_II_q113_a4 M hB).2.1, (thm_I_II_q113_a4 M hB).2.2.1⟩,
   (thm_I_II_q113_a5 M hB).1,
   ⟨(thm_I_II_q113_a6 M hB).2.1, (thm_I_II_q113_a6 M hB).2.2.1⟩,
   ⟨(thm_I_II_q113_a7 M hB).1, (thm_I_II_q113_a7 M hB).2.2.2.1⟩,
   (thm_I_II_q113_a8 M hB).1,
   (thm_I_II_q113_a9 M hB).2.2.2.1,
   (thm_I_II_q113_a10 M hB).2.1,
   (thm_I_II_q114_a1 M hB).2.2.2.2.1,
   ⟨(thm_I_II_q114_a2 M hB).2.1, (thm_I_II_q114_a2 M hB).2.2.1⟩,
   (thm_I_II_q114_a3 M hB).1,
   (thm_I_II_q114_a4 M hB).1,
   (thm_I_II_q114_a5 M hB).2.1,
   ⟨(thm_I_II_q114_a6 M hB).2.1, (thm_I_II_q114_a6 M hB).2.2.1, (thm_I_II_q114_a6 M hB).2.2.2.1⟩,
   (thm_I_II_q114_a7 M hB).2.1,
   (thm_I_II_q114_a8 M hB).2.1,
   ⟨(thm_I_II_q114_a9 M hB).2.2.1, (thm_I_II_q114_a9 M hB).2.2.2.1⟩,
   ⟨(thm_I_II_q114_a10 M hB).1, (thm_I_II_q114_a10 M hB).2.1⟩⟩

end FormalSumma.Adjudicated.I_II_Q113_Q114_DeGratia
