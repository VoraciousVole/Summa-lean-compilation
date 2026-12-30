import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.II_II_Q04_Q08_DeFide

/-!
@provenance st_id="II-II.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Substantia", "Consensus", "Habitus", "Virtus", "VirtusTheologica", "Ratio", "PerSe", "Conveniens", "PeccatumMortale", "Gratia", "ActusHumanus", "Accidens", "PerAccidens", "UltimusFinis", "Simpliciter", "SecundumQuid", "QuoadNos", "SecundumSe", "Imperium"]
@english_summary "Adjudicated formalization of Summa Theologiae Secunda Secundae, Questions 4-8 (II_II_Q04_Q08_DeFide, 24 articles): Virtue of Faith (q. 4), Subjects of Faith (q. 5), Cause of Faith (q. 6), Effects of Faith (q. 7), and the Gift of Understanding (q. 8). Imports Kernel interfaces and ImplicitPremisesII_II_Q04_Q08_DeFide (IP-0041..IP-0045), explicitly models both non-bijective Disputatio articles (II-II.q8.a2, II-II.q8.a7), and exposes open Prop fields for mutant verification."
-/

namespace FormalSumma.Adjudicated.II_II_Q04_Q08_DeFide

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q04_Q08_DeFide

/-! ## Adjudicated Cluster Vocabulary -/

/-- Formed vs. lifeless faith (`ST II-II, q. 4, aa. 3-5`; `q. 7, aa. 1-2`). -/
inductive HabitusFidei where
  | fidesFormata
  | fidesInformis
  deriving DecidableEq, Repr

/-- Powers of the soul considered as subject of faith (`ST II-II, q. 4, a. 2`). -/
inductive PotentiaAnimae where
  | intellectus
  | voluntas
  deriving DecidableEq, Repr

/-- Aspects under which faith's unity is evaluated (`ST II-II, q. 4, a. 6`). -/
inductive AspectusFidei where
  | exParteObiectiFormalis
  | exParteSubiecti
  | idQuodCreditur
  deriving DecidableEq, Repr

/-- Respectus of certainty comparing faith and intellectual virtues (`ST II-II, q. 4, a. 8`). -/
inductive RespectusCertitudinis where
  | exParteCausaeSecundumSe
  | exParteSubiectiQuoadNos
  deriving DecidableEq, Repr

/-- Subjects evaluated for possession of faith (`ST II-II, q. 5, aa. 1-3`). -/
inductive SubiectumFidei where
  | angelusAnteConfirmationem
  | homoAntePeccatum
  | comprehensorInGloria
  | haereticusPertinax
  deriving DecidableEq, Repr

/-- Modes of belief distinguishing Christian faith from demonic conviction (`ST II-II, q. 5, a. 2`). -/
inductive ModusFideiDaemonum where
  | exConvictioneSignorum
  | exVoluntateAdBonumOrdinata
  deriving DecidableEq, Repr

/-- Modes along which faith can be greater in one believer than another (`ST II-II, q. 5, a. 4`). -/
inductive ModusIncrementiFidei where
  | exParteObiectiFormalis
  | exExplicitioriCognitioneMateriae
  | exMaioriCertitudineIntellectus
  | exMaioriDevotioneVoluntatis
  deriving DecidableEq, Repr

/-- Servile vs. filial fear as effects of lifeless vs. living faith (`ST II-II, q. 7, a. 1`). -/
inductive GenusTimoris where
  | timorServilis
  | timorFilialis
  deriving DecidableEq, Repr

/-- Direct vs. subordinate objects of faith (`ST II-II, q. 8, aa. 2-3`). -/
inductive ObiectumFideiEtIntellectus where
  | directumPerSeUtTrinitasEtIncarnatio
  | subordinatumUtScripturaEtActus
  deriving DecidableEq, Repr

/-- Perfect quidditative vs. imperfect non-repugnance understanding (`ST II-II, q. 8, a. 2`). -/
inductive ModusIntelligendi where
  | intellectusPerfectusQuidditatis
  | intellectusImperfectusNonRepugnantiae
  deriving DecidableEq, Repr

/-- The seven Gifts of the Holy Spirit (`ST II-II, q. 8, a. 6`). -/
inductive DonumSpiritusSancti where
  | intellectus
  | sapientia
  | scientia
  | consilium
  | pietas
  | fortitudo
  | timor
  deriving DecidableEq, Repr

/-- Preambular appetitive cleanness vs. completive intellectual cleanness (`ST II-II, q. 8, a. 7`). -/
inductive ModusMunditiaeCordis where
  | munditiaPraeambulaPerVirtutesAppetitivas
  | munditiaCompletivaPerDonumIntellectus
  deriving DecidableEq, Repr

/-- Perfect beatific vision in patria vs. imperfect negative vision in via (`ST II-II, q. 8, a. 7`). -/
inductive ModusVisionisDei where
  | visioPerfectaEssentiaeInPatria
  | visioImperfectaInViaPerRemotionem
  deriving DecidableEq, Repr

/-- Cognitive vs. affective Fruits corresponding to the Gift of Understanding (`ST II-II, q. 8, a. 8`). -/
inductive GenusFructusIntellectus where
  | fidesUtCertitudoFidei
  | gaudiumInVoluntate
  deriving DecidableEq, Repr

/-- Structural loci within an article's Scholastic *Disputatio* (including direct Respondeo resolution). -/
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
  | directRespondeo
  deriving DecidableEq, Repr

/-! ## Canonical Adjudicated State -/

/--
Open, universe-free carrier state for cluster `II_II_Q04_Q08_DeFide`.
Every doctrinal thesis is exposed as an independent `Prop` field (or Kernel `Prop`-valued
predicate) alongside `ip : ImplicitPremisesII_II_Q04_Q08_DeFide`, enabling faithful
instantiation over `Ω₀` and single-field counterfactual mutant refutation.
-/
structure II_II_Q04_Q08_DeFideState where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-0041`..`IP-0045`). -/
  ip : ImplicitPremisesII_II_Q04_Q08_DeFide
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Q4 aa. 1-8: Virtue of Faith
  definitioFideiApostoliConveniens          : Prop
  fidesSubstantiaSperandarumRerum           : Prop
  fidesArgumentumNonApparentium             : Prop
  fidesDistinguiturAbOpinioneEtScientia     : Prop
  subiectumFidei                            : PotentiaAnimae → Prop
  credereActusIntellectusImperatusAVoluntate : Prop
  actusPerfectusExUtroquePrincipioPerficiendus : Prop
  caritasEstFormaExtrinsecaFidei            : Prop
  actusVoluntariiSpeciemAccipiuntAFine      : Prop
  bonumDivinumFinisFideiEstObiectumCaritatis : Prop
  fidesFormataEtInformis                    : DistinctioReEtRatione HabitusFidei
  informitasNonDiffertSpeciemIntellectus    : Prop
  fidesEstVirtus                            : HabitusFidei → Prop
  virtusRedditHominemEtOpusBonum            : Prop
  fidesInformisDeficitExParteVoluntatis     : Prop
  fidesUna                                  : AspectusFidei → Prop
  fidesPrimaInterVirtutes                   : CausalitasModus → Prop
  aliaeVirtutesPraeceduntFidemPerAccidens   : Prop
  intellectusApprehenditFinemAnteVoluntatem : Prop
  fidesCertiorIntellectualibus              : QualifiedPred Unit RespectusCertitudinis
  donaPraesupponuntFidemUtPrincipium        : Prop
  -- Q5 aa. 1-4: Subjects of Faith
  fidesInSubiecto                           : SubiectumFidei → Prop
  angelusEtHomoCreatiInGratiaSineVisione    : Prop
  fidesDaemonum                             : ModusFideiDaemonum → Prop
  fidesLaudabilisNonEstInDaemonibus         : Prop
  haereticusAdhaeretPropriaeVoluntati       : Prop
  remansioSoliusOpinionisInHaeretico        : Prop
  fidesMaiorInUnoQuamInAlio                 : ModusIncrementiFidei → Prop
  -- Q6 aa. 1-2: Cause of Faith
  fidesInfunditurADeoPerGratiam             : Prop
  propositioExternaEtMotioInternaADeo       : Prop
  errorPelagianorumDeInitioFideiReiectus    : Prop
  fidesInformisEstDonumDei                  : Prop
  informitasEstPrivatioExtrinseca           : Prop
  causaSpecieiNonEstCausaPrivationis        : Prop
  -- Q7 aa. 1-2: Effects of Faith
  timorEffectusFidei                        : HabitusFidei → GenusTimoris → Prop
  fidesPurificatCor                         : HabitusFidei → Prop
  impuritasCordisExSubiectioneAdTemporalia  : Prop
  fidesInchoatPurificationemCaritasPerficit : Prop
  -- Q8 aa. 1-8: Gift of Understanding
  intellectusEstDonumSpiritusSancti         : Prop
  intelligereEstIntusLegereEssentiam        : Prop
  lumenSupernaturaleUltraNaturale           : Prop
  donumIntellectusCumFideInVia              : ObiectumFideiEtIntellectus → ModusIntelligendi → Prop
  donumIntellectusEstSpeculativumEtPracticum : Prop
  obiectumPrincipaleExtenditurPerLegemAeternam : Prop
  donumIntellectusInOmnibusHabentibusGratiam : Prop
  rectitudoVoluntatisExigitCognitionemFinis : Prop
  donumIntellectusSineGratiaGratumFaciente  : Prop
  rectaAestimatioDeUltimoFineExigitGratiam  : Prop
  donumIntellectusDistinctum                : DonumSpiritusSancti → Prop
  apprehensioPenetransDistinctaAIudicio     : Prop
  sextaBeatitudoRespondetDonoIntellectus    : Prop
  munditiaCordisRespondetIntellectui        : ModusMunditiaeCordis → Prop
  visioDeiRespondetIntellectui              : ModusVisionisDei → Prop
  fructusRespondensDonoIntellectus          : GenusFructusIntellectus → Prop
  fructusEstUltimumEtDelectabile            : Prop

/-! ## Shared Disputatio Pattern Helpers -/

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : II_II_Q04_Q08_DeFideState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-- Standard 4-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_4obj_refuted (M : II_II_Q04_Q08_DeFideState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res4 .obj4 .refutedPremise

/-- Standard 5-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_5obj_refuted (M : II_II_Q04_Q08_DeFideState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res4 .obj4 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res5 .obj5 .refutedPremise

/-- Non-bijective direct-Respondeo pattern (`0 RES`, all 3 `OBJ_i` resolved directly in `Respondeo`). -/
def disputatio_3obj_directRespondeo (M : II_II_Q04_Q08_DeFideState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .respondeo .obj1 .directRespondeo ∧
  M.disputatioEdge ⟨stId⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨stId⟩ .respondeo .obj3 .directRespondeo

/-! ## Article-Level Clauses Composing `RespondeoBody` -/

/-- `II-II.q4.a1` core doctrinal clause: Hebrews 11:1 fittingly defines faith (`IP-0041`). -/
def clause_q4_a1 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0041_assensus_intellectus_ex_imperio_voluntatis_et_ratio_virtutis →
    M.definitioFideiApostoliConveniens ∧
    M.fidesSubstantiaSperandarumRerum ∧
    M.fidesArgumentumNonApparentium ∧
    M.fidesDistinguiturAbOpinioneEtScientia) ∧
  disputatio_5obj_refuted M "II-II.q4.a1"

/-- `II-II.q4.a2` core doctrinal clause: faith resides in the intellect as subject (`IP-0041`). -/
def clause_q4_a2 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0041_assensus_intellectus_ex_imperio_voluntatis_et_ratio_virtutis →
    M.subiectumFidei .intellectus ∧
    ¬ M.subiectumFidei .voluntas ∧
    M.credereActusIntellectusImperatusAVoluntate ∧
    M.actusPerfectusExUtroquePrincipioPerficiendus) ∧
  disputatio_3obj_refuted M "II-II.q4.a2"

/-- `II-II.q4.a3` core doctrinal clause: charity is the extrinsic form of faith (`IP-0042`). -/
def clause_q4_a3 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0042_forma_caritatis_identitas_habituum_et_indivisibilitas_obiecti →
    M.caritasEstFormaExtrinsecaFidei ∧
    M.actusVoluntariiSpeciemAccipiuntAFine ∧
    M.bonumDivinumFinisFideiEstObiectumCaritatis) ∧
  disputatio_3obj_refuted M "II-II.q4.a3"

/-- `II-II.q4.a4` core doctrinal clause: living and lifeless faith are one and the same habit (`IP-0042`). -/
def clause_q4_a4 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0042_forma_caritatis_identitas_habituum_et_indivisibilitas_obiecti →
    M.fidesFormataEtInformis.idemRe .fidesFormata .fidesInformis ∧
    M.fidesFormataEtInformis.differensRatione .fidesFormata .fidesInformis ∧
    M.informitasNonDiffertSpeciemIntellectus) ∧
  M.disputatioEdge ⟨"II-II.q4.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"II-II.q4.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q4.a4"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"II-II.q4.a4"⟩ .res4 .obj4 .refutedPremise

/-- `II-II.q4.a5` core doctrinal clause: living faith is a virtue, lifeless faith is not (`IP-0041`). -/
def clause_q4_a5 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0041_assensus_intellectus_ex_imperio_voluntatis_et_ratio_virtutis →
    M.fidesEstVirtus .fidesFormata ∧
    ¬ M.fidesEstVirtus .fidesInformis ∧
    M.virtusRedditHominemEtOpusBonum ∧
    M.fidesInformisDeficitExParteVoluntatis) ∧
  disputatio_4obj_refuted M "II-II.q4.a5"

/-- `II-II.q4.a6` core doctrinal clause: faith is specifically one virtue (`IP-0042`). -/
def clause_q4_a6 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0042_forma_caritatis_identitas_habituum_et_indivisibilitas_obiecti →
    M.fidesUna .exParteObiectiFormalis ∧
    M.fidesUna .idQuodCreditur ∧
    ¬ M.fidesUna .exParteSubiecti) ∧
  disputatio_3obj_refuted M "II-II.q4.a6"

/-- `II-II.q4.a7` core doctrinal clause: faith is the first of all virtues *per se* (`IP-0043`). -/
def clause_q4_a7 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0043_ordo_generationis_certitudo_secundum_se_et_status_subiecti →
    M.fidesPrimaInterVirtutes .perSe ∧
    ¬ M.fidesPrimaInterVirtutes .perAccidens ∧
    M.aliaeVirtutesPraeceduntFidemPerAccidens ∧
    M.intellectusApprehenditFinemAnteVoluntatem) ∧
  M.disputatioEdge ⟨"II-II.q4.a7"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q4.a7"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"II-II.q4.a7"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"II-II.q4.a7"⟩ .res4 .obj4 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q4.a7"⟩ .res5 .obj5 .refutedPremise

/-- `II-II.q4.a8` core doctrinal clause: faith is more certain *simpliciter* than intellectual virtues (`IP-0043`). -/
def clause_q4_a8 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0043_ordo_generationis_certitudo_secundum_se_et_status_subiecti →
    M.fidesCertiorIntellectualibus.simpliciter () ∧
    M.fidesCertiorIntellectualibus.secundumQuid .exParteCausaeSecundumSe () ∧
    ¬ M.fidesCertiorIntellectualibus.secundumQuid .exParteSubiectiQuoadNos () ∧
    M.donaPraesupponuntFidemUtPrincipium) ∧
  M.disputatioEdge ⟨"II-II.q4.a8"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"II-II.q4.a8"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q4.a8"⟩ .res3 .obj3 .refutedPremise

/-- `II-II.q5.a1` core doctrinal clause: angels before confirmation and man before sin had faith (`IP-0043`). -/
def clause_q5_a1 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0043_ordo_generationis_certitudo_secundum_se_et_status_subiecti →
    M.fidesInSubiecto .angelusAnteConfirmationem ∧
    M.fidesInSubiecto .homoAntePeccatum ∧
    ¬ M.fidesInSubiecto .comprehensorInGloria ∧
    M.angelusEtHomoCreatiInGratiaSineVisione) ∧
  disputatio_3obj_refuted M "II-II.q5.a1"

/-- `II-II.q5.a2` core doctrinal clause: demons possess only forced conviction, not praiseworthy faith (`IP-0043`). -/
def clause_q5_a2 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0043_ordo_generationis_certitudo_secundum_se_et_status_subiecti →
    M.fidesDaemonum .exConvictioneSignorum ∧
    ¬ M.fidesDaemonum .exVoluntateAdBonumOrdinata ∧
    M.fidesLaudabilisNonEstInDaemonibus) ∧
  disputatio_3obj_refuted M "II-II.q5.a2"

/-- `II-II.q5.a3` core doctrinal clause: a heretic rejecting one article lacks faith in the rest (`IP-0042`). -/
def clause_q5_a3 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0042_forma_caritatis_identitas_habituum_et_indivisibilitas_obiecti →
    ¬ M.fidesInSubiecto .haereticusPertinax ∧
    M.haereticusAdhaeretPropriaeVoluntati ∧
    M.remansioSoliusOpinionisInHaeretico) ∧
  M.disputatioEdge ⟨"II-II.q5.a3"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"II-II.q5.a3"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q5.a3"⟩ .res3 .obj3 .refutedPremise

/-- `II-II.q5.a4` core doctrinal clause: faith can be greater in one believer explicitly and intensively (`IP-0043`). -/
def clause_q5_a4 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0043_ordo_generationis_certitudo_secundum_se_et_status_subiecti →
    ¬ M.fidesMaiorInUnoQuamInAlio .exParteObiectiFormalis ∧
    M.fidesMaiorInUnoQuamInAlio .exExplicitioriCognitioneMateriae ∧
    M.fidesMaiorInUnoQuamInAlio .exMaioriCertitudineIntellectus ∧
    M.fidesMaiorInUnoQuamInAlio .exMaioriDevotioneVoluntatis) ∧
  disputatio_3obj_refuted M "II-II.q5.a4"

/-- `II-II.q6.a1` core doctrinal clause: faith is infused into man by God moving inwardly by grace (`IP-0044`). -/
def clause_q6_a1 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0044_infusio_gratiae_asymmetry_privationis_et_purificatio_cordis →
    M.fidesInfunditurADeoPerGratiam ∧
    M.propositioExternaEtMotioInternaADeo ∧
    M.errorPelagianorumDeInitioFideiReiectus) ∧
  disputatio_3obj_refuted M "II-II.q6.a1"

/-- `II-II.q6.a2` core doctrinal clause: lifeless faith is a gift of God despite its extrinsic privation (`IP-0044`). -/
def clause_q6_a2 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0044_infusio_gratiae_asymmetry_privationis_et_purificatio_cordis →
    M.fidesInformisEstDonumDei ∧
    M.informitasEstPrivatioExtrinseca ∧
    M.causaSpecieiNonEstCausaPrivationis) ∧
  disputatio_3obj_refuted M "II-II.q6.a2"

/-- `II-II.q7.a1` core doctrinal clause: servile fear arises from lifeless faith, filial fear from living faith (`IP-0044`). -/
def clause_q7_a1 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0044_infusio_gratiae_asymmetry_privationis_et_purificatio_cordis →
    M.timorEffectusFidei .fidesInformis .timorServilis ∧
    M.timorEffectusFidei .fidesFormata .timorFilialis ∧
    ¬ M.timorEffectusFidei .fidesInformis .timorFilialis) ∧
  disputatio_3obj_refuted M "II-II.q7.a1"

/-- `II-II.q7.a2` core doctrinal clause: faith initiates purification of heart, charity perfects it (`IP-0044`). -/
def clause_q7_a2 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0044_infusio_gratiae_asymmetry_privationis_et_purificatio_cordis →
    M.fidesPurificatCor .fidesInformis ∧
    M.fidesPurificatCor .fidesFormata ∧
    M.impuritasCordisExSubiectioneAdTemporalia ∧
    M.fidesInchoatPurificationemCaritasPerficit) ∧
  disputatio_3obj_refuted M "II-II.q7.a2"

/-- `II-II.q8.a1` core doctrinal clause: understanding (*intus legere*) is a Gift of the Holy Spirit (`IP-0045`). -/
def clause_q8_a1 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0045_donum_intellectus_illuminatio_et_connexio_in_gratia →
    M.intellectusEstDonumSpiritusSancti ∧
    M.intelligereEstIntusLegereEssentiam ∧
    M.lumenSupernaturaleUltraNaturale) ∧
  disputatio_3obj_refuted M "II-II.q8.a1"

/-- `II-II.q8.a2` core doctrinal clause (non-bijective *Disputatio*): Gift of Understanding coexists with faith (`IP-0045`). -/
def clause_q8_a2 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0045_donum_intellectus_illuminatio_et_connexio_in_gratia →
    ¬ M.donumIntellectusCumFideInVia .directumPerSeUtTrinitasEtIncarnatio .intellectusPerfectusQuidditatis ∧
    M.donumIntellectusCumFideInVia .subordinatumUtScripturaEtActus .intellectusPerfectusQuidditatis ∧
    M.donumIntellectusCumFideInVia .directumPerSeUtTrinitasEtIncarnatio .intellectusImperfectusNonRepugnantiae) ∧
  disputatio_3obj_directRespondeo M "II-II.q8.a2"

/-- `II-II.q8.a3` core doctrinal clause: Gift of Understanding is both speculative and practical (`IP-0045`). -/
def clause_q8_a3 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0045_donum_intellectus_illuminatio_et_connexio_in_gratia →
    M.donumIntellectusEstSpeculativumEtPracticum ∧
    M.obiectumPrincipaleExtenditurPerLegemAeternam) ∧
  disputatio_3obj_refuted M "II-II.q8.a3"

/-- `II-II.q8.a4` core doctrinal clause: Gift of Understanding is in all who are in sanctifying grace (`IP-0045`). -/
def clause_q8_a4 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0045_donum_intellectus_illuminatio_et_connexio_in_gratia →
    M.donumIntellectusInOmnibusHabentibusGratiam ∧
    M.rectitudoVoluntatisExigitCognitionemFinis) ∧
  disputatio_3obj_refuted M "II-II.q8.a4"

/-- `II-II.q8.a5` core doctrinal clause: Gift of Understanding is absent in those lacking sanctifying grace (`IP-0045`). -/
def clause_q8_a5 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0045_donum_intellectus_illuminatio_et_connexio_in_gratia →
    ¬ M.donumIntellectusSineGratiaGratumFaciente ∧
    M.rectaAestimatioDeUltimoFineExigitGratiam) ∧
  disputatio_3obj_refuted M "II-II.q8.a5"

/-- `II-II.q8.a6` core doctrinal clause: Gift of Understanding is distinct from the other six Gifts (`IP-0045`). -/
def clause_q8_a6 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0045_donum_intellectus_illuminatio_et_connexio_in_gratia →
    ¬ M.donumIntellectusDistinctum .intellectus ∧
    M.donumIntellectusDistinctum .sapientia ∧
    M.donumIntellectusDistinctum .scientia ∧
    M.donumIntellectusDistinctum .consilium ∧
    M.donumIntellectusDistinctum .pietas ∧
    M.donumIntellectusDistinctum .fortitudo ∧
    M.donumIntellectusDistinctum .timor ∧
    M.apprehensioPenetransDistinctaAIudicio) ∧
  disputatio_3obj_refuted M "II-II.q8.a6"

/-- `II-II.q8.a7` core doctrinal clause (non-bijective *Disputatio*): sixth Beatitude responds to Understanding (`IP-0045`). -/
def clause_q8_a7 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0045_donum_intellectus_illuminatio_et_connexio_in_gratia →
    M.sextaBeatitudoRespondetDonoIntellectus ∧
    M.munditiaCordisRespondetIntellectui .munditiaCompletivaPerDonumIntellectus ∧
    ¬ M.munditiaCordisRespondetIntellectui .munditiaPraeambulaPerVirtutesAppetitivas ∧
    M.visioDeiRespondetIntellectui .visioPerfectaEssentiaeInPatria ∧
    M.visioDeiRespondetIntellectui .visioImperfectaInViaPerRemotionem) ∧
  disputatio_3obj_directRespondeo M "II-II.q8.a7"

/-- `II-II.q8.a8` core doctrinal clause: the Fruit of faith (certainty of faith) responds to Understanding (`IP-0045`). -/
def clause_q8_a8 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  (M.ip.ip_0045_donum_intellectus_illuminatio_et_connexio_in_gratia →
    M.fructusRespondensDonoIntellectus .fidesUtCertitudoFidei ∧
    M.fructusRespondensDonoIntellectus .gaudiumInVoluntate ∧
    M.fructusEstUltimumEtDelectabile) ∧
  disputatio_3obj_refuted M "II-II.q8.a8"

/-! ## Master Cluster Body (`RespondeoBody`) -/

/-- Question 4 sub-conjunction (`II-II.q4.a1` – `II-II.q4.a8`). -/
def RespondeoBodyQ04 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  clause_q4_a1 M ∧ clause_q4_a2 M ∧ clause_q4_a3 M ∧ clause_q4_a4 M ∧
  clause_q4_a5 M ∧ clause_q4_a6 M ∧ clause_q4_a7 M ∧ clause_q4_a8 M

/-- Question 5 sub-conjunction (`II-II.q5.a1` – `II-II.q5.a4`). -/
def RespondeoBodyQ05 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  clause_q5_a1 M ∧ clause_q5_a2 M ∧ clause_q5_a3 M ∧ clause_q5_a4 M

/-- Question 6 sub-conjunction (`II-II.q6.a1` – `II-II.q6.a2`). -/
def RespondeoBodyQ06 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  clause_q6_a1 M ∧ clause_q6_a2 M

/-- Question 7 sub-conjunction (`II-II.q7.a1` – `II-II.q7.a2`). -/
def RespondeoBodyQ07 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  clause_q7_a1 M ∧ clause_q7_a2 M

/-- Question 8 sub-conjunction (`II-II.q8.a1` – `II-II.q8.a8`). -/
def RespondeoBodyQ08 (M : II_II_Q04_Q08_DeFideState) : Prop :=
  clause_q8_a1 M ∧ clause_q8_a2 M ∧ clause_q8_a3 M ∧ clause_q8_a4 M ∧
  clause_q8_a5 M ∧ clause_q8_a6 M ∧ clause_q8_a7 M ∧ clause_q8_a8 M

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 24 articles of
`ST II-II, qq. 4-8` together with explicit `IP-0041..IP-0045` bridge premises and full
bijective and non-bijective *Disputatio* soundness.
Negating any individual conjunct yields a counterfeit-satisfiable mutant (`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : II_II_Q04_Q08_DeFideState) : Prop :=
  allNonPhysicalIP M.ip ∧
  RespondeoBodyQ04 M ∧
  RespondeoBodyQ05 M ∧
  RespondeoBodyQ06 M ∧
  RespondeoBodyQ07 M ∧
  RespondeoBodyQ08 M

/-! ## Question 4: De ipsa fidei virtute (`II-II.q4.a1` – `II-II.q4.a8`) -/

/--
@provenance st_id="II-II.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Substantia", "Habitus", "Virtus", "VirtusTheologica", "UltimusFinis", "Imperium"]
@english_summary "Hebrews 11:1 fittingly defines faith by its proper act and object: analogical substance (inchoate principle) of things hoped for and argumentum (firm adhesion) to unseen First Truth, separating faith from opinion and science (IP-0041). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE; RES_5->OBJ_5:REFUTED_PREMISE]"
-/
theorem thm_II_II_q4_a1 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    (AnalogiaEntis.analogiaProportionalitatis ≠ AnalogiaEntis.univocum) ∧
    M.definitioFideiApostoliConveniens ∧
    M.fidesSubstantiaSperandarumRerum ∧
    M.fidesArgumentumNonApparentium ∧
    M.fidesDistinguiturAbOpinioneEtScientia ∧
    disputatio_5obj_refuted M "II-II.q4.a1" := by
  have hIP := hB.1.1
  have hAnal := (M.ip.bridge_ip_0041_actus_et_analogia hIP).2
  have ⟨hCore, hDisp⟩ := hB.2.1.1
  have ⟨hConv, hSub, hArg, hDist⟩ := hCore hIP
  exact ⟨hAnal, hConv, hSub, hArg, hDist, hDisp⟩

/--
@provenance st_id="II-II.q4.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Habitus", "Imperium", "Consensus", "Virtus"]
@english_summary "Faith resides in the speculative intellect as its proper subject because believing is immediately an act of the intellect whose object is the true, albeit commanded as an ActusHumanus by the will (IP-0041). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q4_a2 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    M.subiectumFidei .intellectus ∧
    ¬ M.subiectumFidei .voluntas ∧
    M.credereActusIntellectusImperatusAVoluntate ∧
    M.actusPerfectusExUtroquePrincipioPerficiendus ∧
    disputatio_3obj_refuted M "II-II.q4.a2" := by
  have hIP := hB.1.1
  have hAct := (M.ip.bridge_ip_0041_actus_et_analogia hIP).1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.1
  have ⟨hInt, hNVol, hImp, hPerf⟩ := hCore hIP
  exact ⟨hAct, hInt, hNVol, hImp, hPerf, hDisp⟩

/--
@provenance st_id="II-II.q4.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Virtus", "VirtusTheologica"]
@english_summary "Charity is the extrinsic form of faith because voluntary acts take their species and formal perfection from their end (UltimusFinis), and the Divine Good to which faith tends is charity's proper object (IP-0042). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q4_a3 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    M.caritasEstFormaExtrinsecaFidei ∧
    M.actusVoluntariiSpeciemAccipiuntAFine ∧
    M.bonumDivinumFinisFideiEstObiectumCaritatis ∧
    disputatio_3obj_refuted M "II-II.q4.a3" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.1
  have ⟨hForm, hSpec, hDiv⟩ := hCore hIP
  exact ⟨hForm, hSpec, hDiv, hDisp⟩

/--
@provenance st_id="II-II.q4.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "IdemRe", "DifferensRatione", "PeccatumMortale", "Accidens"]
@english_summary "Living and lifeless faith are numerically the same habit (idemRe, differing conceptually in relation to charity), because animation or loss by PeccatumMortale pertains to the will rather than differentiating the intellectual habit (IP-0042). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_II_II_q4_a4 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    M.fidesFormataEtInformis.idemRe .fidesFormata .fidesInformis ∧
    M.fidesFormataEtInformis.differensRatione .fidesFormata .fidesInformis ∧
    M.informitasNonDiffertSpeciemIntellectus ∧
    M.disputatioEdge ⟨"II-II.q4.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"II-II.q4.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q4.a4"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"II-II.q4.a4"⟩ .res4 .obj4 .refutedPremise := by
  have hIP := hB.1.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.1.2.2.2.1
  have ⟨hId, hDiff, hInf⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0042_identitas_et_veritas_prima hIP).1
    M.fidesFormataEtInformis .fidesFormata .fidesInformis hId hDiff
  exact ⟨hDist.1, hDist.2, hInf, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="II-II.q4.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusTheologica", "Habitus", "UltimusFinis"]
@english_summary "Living faith is a true virtue rendering both agent and act good through infallible intellective adherence to truth and charity-directed will; lifeless faith lacks the will's perfection and is not a virtue (IP-0041). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_II_II_q4_a5 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    M.fidesEstVirtus .fidesFormata ∧
    ¬ M.fidesEstVirtus .fidesInformis ∧
    M.virtusRedditHominemEtOpusBonum ∧
    M.fidesInformisDeficitExParteVoluntatis ∧
    disputatio_4obj_refuted M "II-II.q4.a5" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.2.1
  have ⟨hForm, hNInf, hRed, hDef⟩ := hCore hIP
  exact ⟨hForm, hNInf, hRed, hDef, hDisp⟩

/--
@provenance st_id="II-II.q4.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "ActusPurus"]
@english_summary "Faith is one specific virtue by its single formal object (First Truth) and unified in what is believed, though numerically multiplied across individual believers as subjects (IP-0042). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q4_a6 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    M.fidesUna .exParteObiectiFormalis ∧
    M.fidesUna .idQuodCreditur ∧
    ¬ M.fidesUna .exParteSubiecti ∧
    disputatio_3obj_refuted M "II-II.q4.a6" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.2.2.1
  have ⟨hOb, hCred, hNSub⟩ := hCore hIP
  exact ⟨hOb, hCred, hNSub, hDisp⟩

/--
@provenance st_id="II-II.q4.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PerSe", "PerAccidens", "UltimusFinis"]
@english_summary "Faith precedes all other virtues per se in the order of generation because the intellect must first present the supernatural ultimate end before the will tends toward it; other virtues like fortitude or humility precede faith only per accidens by removing obstacles (IP-0043). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID; RES_4->OBJ_4:REFUTED_PREMISE; RES_5->OBJ_5:REFUTED_PREMISE]"
-/
theorem thm_II_II_q4_a7 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    M.fidesPrimaInterVirtutes .perSe ∧
    ¬ M.fidesPrimaInterVirtutes .perAccidens ∧
    M.aliaeVirtutesPraeceduntFidemPerAccidens ∧
    M.intellectusApprehenditFinemAnteVoluntatem ∧
    M.disputatioEdge ⟨"II-II.q4.a7"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q4.a7"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"II-II.q4.a7"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"II-II.q4.a7"⟩ .res4 .obj4 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q4.a7"⟩ .res5 .obj5 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4, hR5⟩ := hB.2.1.2.2.2.2.2.2.1
  have ⟨hPerSe, hNPerAcc, hAliae, hInt⟩ := hCore hIP
  exact ⟨hPerSe, hNPerAcc, hAliae, hInt, hR1, hR2, hR3, hR4, hR5⟩

/--
@provenance st_id="II-II.q4.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "SecundumSe", "QuoadNos", "Virtus"]
@english_summary "Faith is more certain simpliciter and secundum se than science, wisdom, and understanding because its cause is infallible Divine Truth, though human intellectual virtues are clearer quoad nos to finite human intellect; as Gifts of the Holy Spirit, they presuppose faith (IP-0043). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q4_a8 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    M.fidesCertiorIntellectualibus.simpliciter () ∧
    M.fidesCertiorIntellectualibus.secundumQuid .exParteCausaeSecundumSe () ∧
    ¬ M.fidesCertiorIntellectualibus.secundumQuid .exParteSubiectiQuoadNos () ∧
    M.donaPraesupponuntFidemUtPrincipium ∧
    M.disputatioEdge ⟨"II-II.q4.a8"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"II-II.q4.a8"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q4.a8"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have hPSN := (M.ip.bridge_ip_0043_certitudo_et_status_viae hIP).2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.2.2.2.2.2.2
  have ⟨hSimp, hCau, hNQuoad, hDona⟩ := hCore hIP
  exact ⟨hPSN, hSimp, hCau, hNQuoad, hDona, hR1, hR2, hR3⟩

/-! ## Question 5: De habentibus fidem (`II-II.q5.a1` – `II-II.q5.a4`) -/

/--
@provenance st_id="II-II.q5.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "StatusViae", "ComprehensorBeatus", "Virtus"]
@english_summary "Angels before confirmation and man before sin possessed faith because they were created in grace without yet attaining the Beatific Vision of the Divine Essence (IP-0043). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q5_a1 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    M.fidesInSubiecto .angelusAnteConfirmationem ∧
    M.fidesInSubiecto .homoAntePeccatum ∧
    ¬ M.fidesInSubiecto .comprehensorInGloria ∧
    M.angelusEtHomoCreatiInGratiaSineVisione ∧
    disputatio_3obj_refuted M "II-II.q5.a1" := by
  have hIP := hB.1.2.2.1
  have hStat := (M.ip.bridge_ip_0043_certitudo_et_status_viae hIP).2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.1.1
  have ⟨hAng, hHom, hNComp, hGr⟩ := hCore hIP
  exact ⟨hStat, hAng, hHom, hNComp, hGr, hDisp⟩

/--
@provenance st_id="II-II.q5.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consensus", "Ratio", "Imperium"]
@english_summary "Demons do not possess praiseworthy faith directed by a good will; their belief is only forced intellectual conviction from evident signs compelling them to recognize divine teaching (IP-0043). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q5_a2 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    M.fidesDaemonum .exConvictioneSignorum ∧
    ¬ M.fidesDaemonum .exVoluntateAdBonumOrdinata ∧
    M.fidesLaudabilisNonEstInDaemonibus ∧
    disputatio_3obj_refuted M "II-II.q5.a2" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.1
  have ⟨hConv, hNVol, hNLaud⟩ := hCore hIP
  exact ⟨hConv, hNVol, hNLaud, hDisp⟩

/--
@provenance st_id="II-II.q5.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Ratio", "Consensus"]
@english_summary "A heretic who obstinately disbelieves even one article of faith possesses neither living nor lifeless faith in the remaining articles, because rejecting the Church's infallible rule destroys the formal object of faith and leaves mere opinion (IP-0042). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q5_a3 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    ¬ M.fidesInSubiecto .haereticusPertinax ∧
    M.haereticusAdhaeretPropriaeVoluntati ∧
    M.remansioSoliusOpinionisInHaeretico ∧
    M.disputatioEdge ⟨"II-II.q5.a3"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"II-II.q5.a3"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"II-II.q5.a3"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.1.2.2.1
  have ⟨hNHaer, hVol, hOp⟩ := hCore hIP
  exact ⟨hNHaer, hVol, hOp, hR1, hR2, hR3⟩

/--
@provenance st_id="II-II.q5.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "Ratio"]
@english_summary "Faith is equal across all believers as to its simple formal object (First Truth), yet can be greater in one man than another through more explicit knowledge of the material articles, firmer intellectual certitude, or greater voluntary devotion (IP-0043). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q5_a4 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    ¬ M.fidesMaiorInUnoQuamInAlio .exParteObiectiFormalis ∧
    M.fidesMaiorInUnoQuamInAlio .exExplicitioriCognitioneMateriae ∧
    M.fidesMaiorInUnoQuamInAlio .exMaioriCertitudineIntellectus ∧
    M.fidesMaiorInUnoQuamInAlio .exMaioriDevotioneVoluntatis ∧
    disputatio_3obj_refuted M "II-II.q5.a4" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2
  have ⟨hNForm, hExp, hCert, hDev⟩ := hCore hIP
  exact ⟨hNForm, hExp, hCert, hDev, hDisp⟩

/-! ## Question 6: De causa fidei (`II-II.q6.a1` – `II-II.q6.a2`) -/

/--
@provenance st_id="II-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "PerSe", "Consensus", "Natura"]
@english_summary "Faith is infused into man by God both as to the external proposal of supernatural truths and the interior supernatural grace moving the soul to assent, refuting the Pelagian claim that faith's beginning comes from unaided free will (IP-0044). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q6_a1 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    M.fidesInfunditurADeoPerGratiam ∧
    M.propositioExternaEtMotioInternaADeo ∧
    M.errorPelagianorumDeInitioFideiReiectus ∧
    disputatio_3obj_refuted M "II-II.q6.a1" := by
  have hIP := hB.1.2.2.2.1
  have hCau := (M.ip.bridge_ip_0044_causalitas_gratiae hIP).1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.1
  have ⟨hInf, hProp, hPel⟩ := hCore hIP
  exact ⟨hCau, hInf, hProp, hPel, hDisp⟩

/--
@provenance st_id="II-II.q6.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "PerAccidens", "Habitus"]
@english_summary "Lifeless faith is a gift of God because lifelessness is an extrinsic privation (lack of charity) not entering into the species of faith, and what causes the habit in its proper species is God (IP-0044). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q6_a2 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    M.fidesInformisEstDonumDei ∧
    M.informitasEstPrivatioExtrinseca ∧
    M.causaSpecieiNonEstCausaPrivationis ∧
    disputatio_3obj_refuted M "II-II.q6.a2" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.2
  have ⟨hDon, hPriv, hCau⟩ := hCore hIP
  exact ⟨hDon, hPriv, hCau, hDisp⟩

/-! ## Question 7: De effectibus fidei (`II-II.q7.a1` – `II-II.q7.a2`) -/

/--
@provenance st_id="II-II.q7.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Gratia"]
@english_summary "Fear is an effect of faith because appetitive movement follows cognitive apprehension: lifeless faith causes servile fear of punishment, while living faith causes filial fear of separation from God (IP-0044). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q7_a1 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    M.timorEffectusFidei .fidesInformis .timorServilis ∧
    M.timorEffectusFidei .fidesFormata .timorFilialis ∧
    ¬ M.timorEffectusFidei .fidesInformis .timorFilialis ∧
    disputatio_3obj_refuted M "II-II.q7.a1" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1.1
  have ⟨hServ, hFil, hNFil⟩ := hCore hIP
  exact ⟨hServ, hFil, hNFil, hDisp⟩

/--
@provenance st_id="II-II.q7.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Gratia", "UltimusFinis"]
@english_summary "Faith has the effect of purifying the heart from impure subjection to transient creatures by initiating the soul's movement toward God, which charity brings to perfection (IP-0044). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q7_a2 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    (∃ (O : OrdoModalis) (p : Prop), O.conveniens p ∧ ¬ O.necessariumAbsolute p) ∧
    M.fidesPurificatCor .fidesInformis ∧
    M.fidesPurificatCor .fidesFormata ∧
    M.impuritasCordisExSubiectioneAdTemporalia ∧
    M.fidesInchoatPurificationemCaritasPerficit ∧
    disputatio_3obj_refuted M "II-II.q7.a2" := by
  have hIP := hB.1.2.2.2.1
  have hMod := (M.ip.bridge_ip_0044_causalitas_gratiae hIP).2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1.2
  have ⟨hInf, hForm, hImp, hInc⟩ := hCore hIP
  exact ⟨hMod, hInf, hForm, hImp, hInc, hDisp⟩

/-! ## Question 8: De dono intellectus (`II-II.q8.a1` – `II-II.q8.a8`) -/

/--
@provenance st_id="II-II.q8.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Ratio", "Substantia", "Natura"]
@english_summary "Understanding (intus legere) is a Gift of the Holy Spirit because finite natural intellectual light cannot penetrate supernatural truths hidden beneath words, figures, and sensible appearances without supernatural illumination (IP-0045). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q8_a1 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    M.intellectusEstDonumSpiritusSancti ∧
    M.intelligereEstIntusLegereEssentiam ∧
    M.lumenSupernaturaleUltraNaturale ∧
    disputatio_3obj_refuted M "II-II.q8.a1" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.1
  have ⟨hDon, hInt, hLum⟩ := hCore hIP
  exact ⟨hDon, hInt, hLum, hDisp⟩

/--
@provenance st_id="II-II.q8.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["StatusViae", "InVia", "ComprehensorBeatus", "Ratio"]
@english_summary "The Gift of Understanding coexists with faith in StatusViae.inVia: while direct mysteries like the Trinity cannot be comprehended quidditatively during faith, subordinate truths can be so understood and direct mysteries are imperfectly understood as non-contradictory to outward appearances (IP-0045). Non-bijective Disputatio: 0 RES, all 3 OBJ answered directly in the Respondeo. [DirectResp:OBJ_1,OBJ_2,OBJ_3]"
-/
theorem thm_II_II_q8_a2 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    ¬ M.donumIntellectusCumFideInVia .directumPerSeUtTrinitasEtIncarnatio .intellectusPerfectusQuidditatis ∧
    M.donumIntellectusCumFideInVia .subordinatumUtScripturaEtActus .intellectusPerfectusQuidditatis ∧
    M.donumIntellectusCumFideInVia .directumPerSeUtTrinitasEtIncarnatio .intellectusImperfectusNonRepugnantiae ∧
    disputatio_3obj_directRespondeo M "II-II.q8.a2" := by
  have hIP := hB.1.2.2.2.2
  have hStat := (M.ip.bridge_ip_0045_donum_intellectus hIP).1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.1
  have ⟨hNPerf, hSub, hImp⟩ := hCore hIP
  exact ⟨hStat, hNPerf, hSub, hImp, hDisp⟩

/--
@provenance st_id="II-II.q8.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "ActusHumanus"]
@english_summary "The Gift of Understanding is not merely speculative but also practical, because good actions relate to faith working through charity and higher reason consults the eternal law as rule of human acts (IP-0045). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q8_a3 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    (∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune) ∧
    M.donumIntellectusEstSpeculativumEtPracticum ∧
    M.obiectumPrincipaleExtenditurPerLegemAeternam ∧
    disputatio_3obj_refuted M "II-II.q8.a3" := by
  have hIP := hB.1.2.2.2.2
  have hLex : ∀ {Actus : Type} (l : Lex Actus),
      estLexVera l → l.estOrdinatioRationis ∧ l.adBonumCommune :=
    fun l hl => (M.ip.bridge_ip_0045_donum_intellectus hIP).2 l hl
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.1
  have ⟨hSpec, hExt⟩ := hCore hIP
  exact ⟨hLex, hSpec, hExt, hDisp⟩

/--
@provenance st_id="II-II.q8.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "UltimusFinis", "Ratio"]
@english_summary "The Gift of Understanding is present in all who are in a state of sanctifying grace, because rectitude of the will through charity presupposes intellectual enlightenment regarding the supernatural end (IP-0045). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q8_a4 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    M.donumIntellectusInOmnibusHabentibusGratiam ∧
    M.rectitudoVoluntatisExigitCognitionemFinis ∧
    disputatio_3obj_refuted M "II-II.q8.a4" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.1
  have ⟨hOmn, hRect⟩ := hCore hIP
  exact ⟨hOmn, hRect, hDisp⟩

/--
@provenance st_id="II-II.q8.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "UltimusFinis", "Virtus"]
@english_summary "The Gift of Understanding is not found in those lacking sanctifying grace, because docility to the Holy Spirit requires a right and firm adherence to the ultimate end which only sanctifying grace confers (IP-0045). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q8_a5 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    ¬ M.donumIntellectusSineGratiaGratumFaciente ∧
    M.rectaAestimatioDeUltimoFineExigitGratiam ∧
    disputatio_3obj_refuted M "II-II.q8.a5" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.1
  have ⟨hNSine, hAest⟩ := hCore hIP
  exact ⟨hNSine, hAest, hDisp⟩

/--
@provenance st_id="II-II.q8.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Habitus"]
@english_summary "The Gift of Understanding is distinct from all six other Gifts: from piety, fortitude, and fear as cognitive rather than appetitive, and from wisdom, knowledge, and counsel as penetrating apprehension rather than judgment (IP-0045). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q8_a6 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    ¬ M.donumIntellectusDistinctum .intellectus ∧
    M.donumIntellectusDistinctum .sapientia ∧
    M.donumIntellectusDistinctum .scientia ∧
    M.donumIntellectusDistinctum .consilium ∧
    M.donumIntellectusDistinctum .pietas ∧
    M.donumIntellectusDistinctum .fortitudo ∧
    M.donumIntellectusDistinctum .timor ∧
    M.apprehensioPenetransDistinctaAIudicio ∧
    disputatio_3obj_refuted M "II-II.q8.a6" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hNI, hSap, hSci, hCon, hPie, hFor, hTim, hApp⟩ := hCore hIP
  exact ⟨hNI, hSap, hSci, hCon, hPie, hFor, hTim, hApp, hDisp⟩

/--
@provenance st_id="II-II.q8.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["StatusViae", "InVia", "ComprehensorBeatus", "Gratia"]
@english_summary "The sixth Beatitude ('Blessed are the clean of heart, for they shall see God') responds to the Gift of Understanding as to completive intellectual cleanness purged of phantasms and errors and as to both imperfect negative vision in via and perfect vision of the Divine Essence in patria (IP-0045). Non-bijective Disputatio: 0 RES, all 3 OBJ answered directly in the Respondeo. [DirectResp:OBJ_1,OBJ_2,OBJ_3]"
-/
theorem thm_II_II_q8_a7 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    M.sextaBeatitudoRespondetDonoIntellectus ∧
    M.munditiaCordisRespondetIntellectui .munditiaCompletivaPerDonumIntellectus ∧
    ¬ M.munditiaCordisRespondetIntellectui .munditiaPraeambulaPerVirtutesAppetitivas ∧
    M.visioDeiRespondetIntellectui .visioPerfectaEssentiaeInPatria ∧
    M.visioDeiRespondetIntellectui .visioImperfectaInViaPerRemotionem ∧
    disputatio_3obj_directRespondeo M "II-II.q8.a7" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hBeat, hComp, hNPrae, hPerf, hImp⟩ := hCore hIP
  exact ⟨hBeat, hComp, hNPrae, hPerf, hImp, hDisp⟩

/--
@provenance st_id="II-II.q8.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "UltimusFinis"]
@english_summary "Among the Fruits of the Spirit, faith (meaning the certitude of faith) properly responds to the Gift of Understanding in the cognitive power, while joy responds as ultimate fruit in the will (IP-0045). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q8_a8 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    M.fructusRespondensDonoIntellectus .fidesUtCertitudoFidei ∧
    M.fructusRespondensDonoIntellectus .gaudiumInVoluntate ∧
    M.fructusEstUltimumEtDelectabile ∧
    disputatio_3obj_refuted M "II-II.q8.a8" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2
  have ⟨hFid, hGau, hUlt⟩ := hCore hIP
  exact ⟨hFid, hGau, hUlt, hDisp⟩

/-! ## Explicit Non-Bijective Disputatio Soundness & Cluster Summary -/

/-- Explicit certification of both non-bijective *Disputatio* signatures (`II-II.q8.a2`, `II-II.q8.a7`). -/
theorem thm_non_bijective_disputatio_soundness (M : II_II_Q04_Q08_DeFideState)
    (hB : RespondeoBody M) :
    disputatio_3obj_directRespondeo M "II-II.q8.a2" ∧
    disputatio_3obj_directRespondeo M "II-II.q8.a7" :=
  ⟨(thm_II_II_q8_a2 M hB).2.2.2.2, (thm_II_II_q8_a7 M hB).2.2.2.2.2⟩

/-- Aggregate certificate tying all 24 article theorems of `II_II_Q04_Q08_DeFide` together. -/
theorem thm_cluster_all_24 (M : II_II_Q04_Q08_DeFideState) (hB : RespondeoBody M) :
    M.definitioFideiApostoliConveniens ∧
    (M.subiectumFidei .intellectus ∧ ¬ M.subiectumFidei .voluntas) ∧
    M.caritasEstFormaExtrinsecaFidei ∧
    (M.fidesFormataEtInformis.idemRe .fidesFormata .fidesInformis ∧
      M.fidesFormataEtInformis.differensRatione .fidesFormata .fidesInformis) ∧
    (M.fidesEstVirtus .fidesFormata ∧ ¬ M.fidesEstVirtus .fidesInformis) ∧
    (M.fidesUna .exParteObiectiFormalis ∧ ¬ M.fidesUna .exParteSubiecti) ∧
    (M.fidesPrimaInterVirtutes .perSe ∧ ¬ M.fidesPrimaInterVirtutes .perAccidens) ∧
    (M.fidesCertiorIntellectualibus.simpliciter () ∧
      ¬ M.fidesCertiorIntellectualibus.secundumQuid .exParteSubiectiQuoadNos ()) ∧
    (M.fidesInSubiecto .angelusAnteConfirmationem ∧ M.fidesInSubiecto .homoAntePeccatum) ∧
    (M.fidesDaemonum .exConvictioneSignorum ∧ ¬ M.fidesDaemonum .exVoluntateAdBonumOrdinata) ∧
    ¬ M.fidesInSubiecto .haereticusPertinax ∧
    (¬ M.fidesMaiorInUnoQuamInAlio .exParteObiectiFormalis ∧
      M.fidesMaiorInUnoQuamInAlio .exMaioriDevotioneVoluntatis) ∧
    M.fidesInfunditurADeoPerGratiam ∧
    M.fidesInformisEstDonumDei ∧
    (M.timorEffectusFidei .fidesInformis .timorServilis ∧
      M.timorEffectusFidei .fidesFormata .timorFilialis) ∧
    M.fidesPurificatCor .fidesFormata ∧
    M.intellectusEstDonumSpiritusSancti ∧
    (¬ M.donumIntellectusCumFideInVia .directumPerSeUtTrinitasEtIncarnatio .intellectusPerfectusQuidditatis ∧
      M.donumIntellectusCumFideInVia .directumPerSeUtTrinitasEtIncarnatio .intellectusImperfectusNonRepugnantiae) ∧
    M.donumIntellectusEstSpeculativumEtPracticum ∧
    M.donumIntellectusInOmnibusHabentibusGratiam ∧
    ¬ M.donumIntellectusSineGratiaGratumFaciente ∧
    (M.donumIntellectusDistinctum .sapientia ∧ M.apprehensioPenetransDistinctaAIudicio) ∧
    (M.sextaBeatitudoRespondetDonoIntellectus ∧
      M.munditiaCordisRespondetIntellectui .munditiaCompletivaPerDonumIntellectus) ∧
    M.fructusRespondensDonoIntellectus .fidesUtCertitudoFidei :=
  ⟨(thm_II_II_q4_a1 M hB).2.1,
   ⟨(thm_II_II_q4_a2 M hB).2.1, (thm_II_II_q4_a2 M hB).2.2.1⟩,
   (thm_II_II_q4_a3 M hB).1,
   ⟨(thm_II_II_q4_a4 M hB).1, (thm_II_II_q4_a4 M hB).2.1⟩,
   ⟨(thm_II_II_q4_a5 M hB).1, (thm_II_II_q4_a5 M hB).2.1⟩,
   ⟨(thm_II_II_q4_a6 M hB).1, (thm_II_II_q4_a6 M hB).2.2.1⟩,
   ⟨(thm_II_II_q4_a7 M hB).1, (thm_II_II_q4_a7 M hB).2.1⟩,
   ⟨(thm_II_II_q4_a8 M hB).2.1, (thm_II_II_q4_a8 M hB).2.2.2.1⟩,
   ⟨(thm_II_II_q5_a1 M hB).2.1, (thm_II_II_q5_a1 M hB).2.2.1⟩,
   ⟨(thm_II_II_q5_a2 M hB).1, (thm_II_II_q5_a2 M hB).2.1⟩,
   (thm_II_II_q5_a3 M hB).1,
   ⟨(thm_II_II_q5_a4 M hB).1, (thm_II_II_q5_a4 M hB).2.2.2.1⟩,
   (thm_II_II_q6_a1 M hB).2.1,
   (thm_II_II_q6_a2 M hB).1,
   ⟨(thm_II_II_q7_a1 M hB).1, (thm_II_II_q7_a1 M hB).2.1⟩,
   (thm_II_II_q7_a2 M hB).2.2.1,
   (thm_II_II_q8_a1 M hB).1,
   ⟨(thm_II_II_q8_a2 M hB).2.1, (thm_II_II_q8_a2 M hB).2.2.2.1⟩,
   (thm_II_II_q8_a3 M hB).2.1,
   (thm_II_II_q8_a4 M hB).1,
   (thm_II_II_q8_a5 M hB).1,
   ⟨(thm_II_II_q8_a6 M hB).2.1, (thm_II_II_q8_a6 M hB).2.2.2.2.2.2.2.1⟩,
   ⟨(thm_II_II_q8_a7 M hB).1, (thm_II_II_q8_a7 M hB).2.1⟩,
   (thm_II_II_q8_a8 M hB).1⟩

end FormalSumma.Adjudicated.II_II_Q04_Q08_DeFide
