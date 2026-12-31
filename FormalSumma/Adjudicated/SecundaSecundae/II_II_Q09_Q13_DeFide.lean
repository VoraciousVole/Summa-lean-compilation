import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.II_II_Q09_Q13_DeFide

/-!
@provenance st_id="II-II.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Esse", "Voluntarium", "PeccatumMortale", "Gratia", "Virtus", "Vitium", "Simpliciter", "SecundumQuid", "Intentio", "SecundumSe", "Imperium", "Ius", "IusNaturale", "IusPaternum", "IusPositivum", "Essentia", "Iustitia", "ActusHumanus", "StatusViae", "IdemRe", "DifferensRatione"]
@english_summary "Adjudicated formalization of Summa Theologiae Secunda Secundae, Questions 9-13 (II_II_Q09_Q13_DeFide, 26 articles): Gift of Knowledge (q. 9), Unbelief (q. 10), Heresy (q. 11), Apostasy (q. 12), and Blasphemy (q. 13). Integrates ImplicitPremisesII_II_Q09_Q13_DeFide (IP-0091..IP-0095) without PhysicalCosmology leakage, explicitly models all 4 non-bijective Disputatio articles (II-II.q9.a3, II-II.q10.a6, II-II.q10.a10, II-II.q10.a11), and exposes open Prop fields for mutant verification."
-/

namespace FormalSumma.Adjudicated.II_II_Q09_Q13_DeFide

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q09_Q13_DeFide

/-! ## Adjudicated Cluster Vocabulary -/

/-- Structural loci within an article's Scholastic *Disputatio*. -/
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
  deriving DecidableEq, Repr

/-- Formal vs. material object domains separating the gift of knowledge from wisdom (`II-II.q9.a2`). -/
inductive ObiectumScientiae where
  | resDivinaeEtAeternae
  | resCreataeEtHumanae
  deriving DecidableEq, Repr

/-- Speculative vs. practical ordering of the gift of knowledge (`II-II.q9.a3`). -/
inductive ModusScientiae where
  | speculativaPrincipaliter
  | practicaSecundario
  deriving DecidableEq, Repr

/-- Twofold acceptation of unbelief: pure negation vs. culpable opposition (`II-II.q10.a1`). -/
inductive AcceptioInfidelitatis where
  | puraNegatio
  | contrarietasEtRenisus
  deriving DecidableEq, Repr

/-- Proximate cognitive subject vs. universal moving principle of unbelief (`II-II.q10.a2`). -/
inductive PrincipiumActusInfidelitatis where
  | intellectusUtSubiectumProximum
  | voluntasUtPrimumMovens
  deriving DecidableEq, Repr

/-- Three determinate relational species of unbelief (`II-II.q10.a5`, `II-II.q10.a6`). -/
inductive SpeciesInfidelitatis where
  | paganiSiveGentiles
  | iudaei
  | haeretici
  deriving DecidableEq, Repr

/-- Aspects under which the gravity of unbelief species is compared (`II-II.q10.a6`). -/
inductive RespectusGravitatisInfidelitatis where
  | exParteAversionisEtRenisus
  | exParteMultitudinisErrorum
  deriving DecidableEq, Repr

/-- Conditions of hearers governing public disputation about the faith (`II-II.q10.a7`). -/
inductive ConditioAuditorum where
  | instructiEtFirmi
  | simplicesMolestati
  | simplicesNonMolestati
  deriving DecidableEq, Repr

/-- Status of unbeliever dominion over the faithful (`II-II.q10.a10`). -/
inductive StatusDominiiInfidelium where
  | deNovoInstituendum
  | iamPraeexistens
  deriving DecidableEq, Repr

/-- Threefold mode of apostasy (`II-II.q12.a1`). -/
inductive GenusApostasiae where
  | apostasiaPerfidiaeAFide
  | apostasiaInoboedientiae
  | apostasiaAReligioneVelOrdine
  deriving DecidableEq, Repr

/-- Comparison terms and aspects for blasphemy vs. murder (`II-II.q13.a3`). -/
inductive LocusGravitatisPeccati where
  | blasphemia
  | homicidium
  | periurium
  deriving DecidableEq, Repr

/-- Aspects of sin gravity comparing object/intention vs. external harm (`II-II.q13.a3`). -/
inductive RespectusGravitatisBlasphemiae where
  | secundumObiectumEtIntentionem
  | secundumEffectumNocendi
  deriving DecidableEq, Repr

/-- Canonical `Ratio` tokens used with Kernel `QualifiedPred`. -/
def ratio_MaterialiterPerCreaturas : Ratio := ⟨"materialiter per creaturas"⟩
def ratio_GratiaGratisData         : Ratio := ⟨"gratia gratis data"⟩

/-! ### Explicit Finite Indices for the 4 Non-Bijective Disputatio Articles -/

/-- Target loci for `II-II.q9.a3` (`3 OBJ, 1 SC, 2 RES, DirectResp:OBJ_2`). -/
inductive Target_q9_a3 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Reply indices (`RES_1`, `RES_2`) for `II-II.q9.a3`. -/
inductive Res2 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Canonical non-bijective reply map for `II-II.q9.a3`: `RES_1 -> OBJ_1`, `RES_2 -> OBJ_3`; `OBJ_2` answered directly in `RES_1` / `Respondeo`. -/
def disputatioTarget_q9_a3 : Res2 → Target_q9_a3
  | .res1 => .obj1
  | .res2 => .obj3

/-- Canonical non-bijective reply map for `II-II.q10.a10`: `RES_3` resolves `OBJ_1`, `OBJ_2`, and `OBJ_3`. -/
def disputatioTargets_q10_a10 : LocusDisputationis → List LocusDisputationis
  | .res1 => [.obj1]
  | .res2 => [.obj2]
  | .res3 => [.obj1, .obj2, .obj3]
  | _     => []

/-! ## Canonical Adjudicated State (`II_II_Q09_Q13_DeFideState`) -/

/--
@provenance st_id="II-II.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Virtus", "Ratio", "PeccatumMortale", "Voluntarium", "Intentio", "Ius", "Iustitia", "StatusViae"]
@english_summary "Open, universe-free carrier state for cluster II_II_Q09_Q13_DeFide (ST II-II, qq. 9-13, 26 articles). Exposes every key Aquinas thesis as an independent Prop field (or Kernel Prop-valued predicate) alongside ip : ImplicitPremisesII_II_Q09_Q13_DeFide and the Disputatio resolution graph, enabling instantiation over Omega_0 and counterfeit-satisfiable mutant verification without PhysicalCosmology."
-/
structure II_II_Q09_Q13_DeFideState where
  /-- Explicit Scholastic, Aristotelian, and Patristic bridge premises (`IP-0091`..`IP-0095`). -/
  ip : ImplicitPremisesII_II_Q09_Q13_DeFide

  /-- Kernel structural interfaces bound to this cluster's domain. -/
  ordoModalis             : OrdoModalis
  lexEcclesiastica        : Lex LocusGravitatisPeccati
  relatioIurisPaterni     : RelatioIurisEtLegis SpeciesIuris (Lex LocusGravitatisPeccati)
  distSpeculativaEtPract  : DistinctioReEtRatione ModusScientiae
  ontologiaDivina         : OntologiaPrima ObiectumScientiae

  /-- Many-to-many *Disputatio* graph indexed by article `stId`. -/
  disputatioEdge           : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  directeRespondeo         : ArticulusId → LocusDisputationis → Prop
  numObiectiones           : ArticulusId → Nat
  numSedContra             : ArticulusId → Nat
  numResponsiones          : ArticulusId → Nat
  estArticulusNonBijectivus : ArticulusId → Prop

  -- Q9 aa. 1-4: De dono scientiae
  scientiaEstDonumSpiritusSancti                 : Prop
  scientiaDonumSimplexParticipatioIntuitusDivini : Prop
  scientiaDistinguendaAGratiaGratisData          : QualifiedPred ObiectumScientiae Ratio
  donaOrdinanturAdVirtutesTheologicas            : Prop
  scientiaDonumCircaResCreatasFormaliter         : Prop
  sapientiaCircaResDivinasPerCausamAltissimam    : Prop
  obiectumFormaleScientiaePraevaletMateriali     : Prop
  scientiaEstDeDivinis                           : QualifiedPred ObiectumScientiae Ratio
  scientiaDonumPrincipaliterSpeculativa          : Prop
  scientiaDonumSecundarioPractica                : Prop
  scientiaDonumTantumPractica                    : Prop
  scientiaDonumPerGratiamNonErratInIustitia      : Prop
  tertiaBeatitudoLuctusRespondetScientiae        : Prop
  luctusMeritumConsolatioPraemium                : Prop
  beatitudoLuctusSecundumSpeculationemTantum     : Prop

  -- Q10 aa. 1-6: De infidelitate (natura, subiectum, gravitas, actus, species)
  infidelitasPerOppositionemEstPeccatum          : Prop
  infidelitasPuraNegatioEstPeccatum              : Prop
  infidelitasPuraNegatioHabetRationemPoenae      : Prop
  infidelitasExSuperbiaContraNaturamMentis       : Prop
  infidelitasInIntellectuUtSubiectoProximo        : Prop
  infidelitasInVoluntateUtPrimoMovente           : Prop
  infidelitasInVoluntateUtSubiectoProximo        : Prop
  infidelitasGravissimaInterMoraliaExGenere      : Prop
  infidelitasGravissimaOmniCircumstantia         : Prop
  fidelisPeccansInAliisGraviusPeccatCeterisParibus : Prop
  omnisActioInfidelisEstPeccatum                 : Prop
  infidelisSineGratiaNonMeretur                  : Prop
  infidelisPotestBonaConnaturaliaExRatione       : Prop
  actioExInfidelitateEstPeccatum                 : Prop
  speciesInfidelitatisPerHabitudinemAdFidem      : SpeciesInfidelitatis → Prop
  erroresMaterialesInfidelitatisInfiniti         : Prop
  obiectumFormaleSpeciesExSententiaFalsa         : Prop
  infidelitasPaganorumGravissimaSimpliciter      : Prop
  infidelitasHaereticorumGravissimaSimpliciter   : Prop
  qualGravitasInfidelitatis : QualifiedPred SpeciesInfidelitatis RespectusGravitatisInfidelitatis

  -- Q10 aa. 7-12: De infidelitate (disputatio, coactio, communicatio, dominium, tolerantia, baptismus)
  disputatioDeFideExDubitationeEstPeccatum       : Prop
  disputatioPublicaLicitProCondicione            : ConditioAuditorum → Prop
  disputatioPublicaSemperProhibita               : Prop
  nonAcceptantesFidemNonCogendiAdCredendum       : Prop
  infidelesQuiNonSusceperuntCogendiAdCredendum   : Prop
  nonAcceptantesCoercendiNeImpediantFidem        : Prop
  haereticiEtApostataeCompellendiUtImpleantVotum : Prop
  ecclesiaNonExcommunicatQuiNonSusceperuntFidem  : Prop
  ecclesiaExcommunicatHaereticosEtApostatas      : Prop
  communicatioFideliumProFirmitateDistinguenda   : Prop
  omnisCommunicatioCumInfidelibusIllicita        : Prop
  novumDominiumInfideliumProhibendum             : Prop
  iusDivinumGratiaeNonTollitIusHumanum           : Prop
  iusDivinumTollitPerSeIusHumanum                : Prop
  ecclesiaPotestTollereDominiumSubiectorum       : Prop
  regimenHumanumImitaturDivinumInTolerando       : Prop
  ritusIudaeorumTolerandiPropterTestimonium      : Prop
  ritusAliorumTolerandiTantumAdVitandumMaiusMalum : Prop
  ritusInfideliumNulloModoTolerandi              : Prop
  pueriInfideliumInvitisParentibusBaptizandi     : Prop
  consuetudoEcclesiaeEtIusNaturaleProhibent      : Prop
  postUsumRationisFiliusSuiIurisConsentit        : Prop

  -- Q11 aa. 1-4: De haeresi
  haeresisEstSpeciesInfidelitatis                : Prop
  haeresisElectioDogmatisProprioArbitrio        : Prop
  haeresisExProximoFineAdhaesioFalsaeSententiae  : Prop
  haeresisEstSpeciesInfidelitatisPagani          : Prop
  haeresisProprieCircaEaQuaeSuntFidei            : Prop
  haeresisCircaGeometriamVelExtraFidem           : Prop
  haeresisRequiritPertinaciamContraEcclesiam     : Prop
  haereticiPostAdmonitionemExcommunicandiEtTradendi : Prop
  ecclesiaSineAdmonitioneStatimCondemnat         : Prop
  ecclesiaSemperAdmittitRedeuntesAdPaenitentiam  : Prop
  relapsiNonSeruanturAPoenaMortis                : Prop
  relapsiEtiamAPaenitentiaExcluduntur            : Prop

  -- Q12 aa. 1-2: De apostasia
  apostasiaPerfidiaeEstRecessusAFide             : Prop
  apostasiaPerfidiaeCircumstantiaAggravans       : Prop
  apostasiaEstQuartaSpeciesDistincta             : Prop
  apostasiaInoboedientiaeTollitFidemPerSe        : Prop
  dominiumExIureGentiumNonTolliturPerSe          : Prop
  sententiaExcommunicationisAbsolvitSubditos     : Prop
  ecclesiaIudicatNonAcceptantesAdPoenamDominii   : Prop
  subditiSemperOboediuntPrincipiExcommunicato    : Prop

  -- Q13 aa. 1-4: De blasphemia
  blasphemiaDerogatDivinaeBonitati               : Prop
  blasphemiaOrisOpponiturConfessioniFidei        : Prop
  blasphemiaInSanctosNonRedundatInDeum           : Prop
  blasphemiaExGenereEstPeccatumMortale           : Prop
  blasphemiaExSubreptioneSineAdvertentiaVenialis : Prop
  blasphemiaCumAdvertentiaExcusaturAMortali      : Prop
  blasphemiaGravissimaSimpliciterQuoadObiectum   : Prop
  homicidiumGraviusQuoadEffectumNocendi          : Prop
  blasphemiaPeiorQuamPeriurium                   : Prop
  qualGravitasBlasphemiae : QualifiedPred LocusGravitatisPeccati RespectusGravitatisBlasphemiae
  damnatiBlasphemantCordeEtPostResurrectionemOre : Prop
  blasphemiaDamnatorumEstDemeritoria             : Prop
  blasphemiaDamnatorumPertinetAdPoenam           : Prop

/-! ## Shared Disputatio & ImplicitPremises Helpers -/

/-- Standard 3 OBJ, 1 SC, 3 RES bijective pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : II_II_Q09_Q13_DeFideState) (stId : String) : Prop :=
  ¬ M.estArticulusNonBijectivus ⟨stId⟩ ∧
  M.numObiectiones ⟨stId⟩ = 3 ∧
  M.numSedContra ⟨stId⟩ = 1 ∧
  M.numResponsiones ⟨stId⟩ = 3 ∧
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-- 3 OBJ, 1 SC, 3 RES with `RES_1 -> OBJ_1 : DISTINGUISHED_SECUNDUM_QUID` (`q10.a5`, `q13.a3`). -/
def disputatio_3obj_r1_dist (M : II_II_Q09_Q13_DeFideState) (stId : String) : Prop :=
  ¬ M.estArticulusNonBijectivus ⟨stId⟩ ∧
  M.numObiectiones ⟨stId⟩ = 3 ∧
  M.numSedContra ⟨stId⟩ = 1 ∧
  M.numResponsiones ⟨stId⟩ = 3 ∧
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-- 3 OBJ, 1 SC, 3 RES with `RES_2 -> OBJ_2 : DISTINGUISHED_SECUNDUM_QUID` (`q9.a1`). -/
def disputatio_3obj_r2_dist (M : II_II_Q09_Q13_DeFideState) (stId : String) : Prop :=
  ¬ M.estArticulusNonBijectivus ⟨stId⟩ ∧
  M.numObiectiones ⟨stId⟩ = 3 ∧
  M.numSedContra ⟨stId⟩ = 1 ∧
  M.numResponsiones ⟨stId⟩ = 3 ∧
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-- 3 OBJ, 1 SC, 3 RES with `RES_3 -> OBJ_3 : DISTINGUISHED_SECUNDUM_QUID` (`q13.a2`). -/
def disputatio_3obj_r3_dist (M : II_II_Q09_Q13_DeFideState) (stId : String) : Prop :=
  ¬ M.estArticulusNonBijectivus ⟨stId⟩ ∧
  M.numObiectiones ⟨stId⟩ = 3 ∧
  M.numSedContra ⟨stId⟩ = 1 ∧
  M.numResponsiones ⟨stId⟩ = 3 ∧
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- Standard 4 OBJ, 1 SC, 4 RES bijective pattern (`q10.a8`). -/
def disputatio_4obj_refuted (M : II_II_Q09_Q13_DeFideState) (stId : String) : Prop :=
  ¬ M.estArticulusNonBijectivus ⟨stId⟩ ∧
  M.numObiectiones ⟨stId⟩ = 4 ∧
  M.numSedContra ⟨stId⟩ = 1 ∧
  M.numResponsiones ⟨stId⟩ = 4 ∧
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res4 .obj4 .refutedPremise

/-- Standard 5 OBJ, 1 SC, 5 RES bijective pattern (`q10.a12`). -/
def disputatio_5obj_refuted (M : II_II_Q09_Q13_DeFideState) (stId : String) : Prop :=
  ¬ M.estArticulusNonBijectivus ⟨stId⟩ ∧
  M.numObiectiones ⟨stId⟩ = 5 ∧
  M.numSedContra ⟨stId⟩ = 1 ∧
  M.numResponsiones ⟨stId⟩ = 5 ∧
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res4 .obj4 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res5 .obj5 .refutedPremise

/-- Non-bijective *Disputatio* predicate for `II-II.q9.a3`: `3 OBJ, 1 SC, 2 RES` with `RES_1 -> OBJ_1`, `RES_2 -> OBJ_3`, and `DirectResp:OBJ_2`. -/
def disputatio_nonbij_q9_a3 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  M.estArticulusNonBijectivus ⟨"II-II.q9.a3"⟩ ∧
  M.numObiectiones ⟨"II-II.q9.a3"⟩ = 3 ∧
  M.numSedContra ⟨"II-II.q9.a3"⟩ = 1 ∧
  M.numResponsiones ⟨"II-II.q9.a3"⟩ = 2 ∧
  M.directeRespondeo ⟨"II-II.q9.a3"⟩ .obj2 ∧
  M.disputatioEdge ⟨"II-II.q9.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q9.a3"⟩ .res2 .obj3 .refutedPremise

/-- Non-bijective *Disputatio* predicate for `II-II.q10.a6`: `3 OBJ, 1 SC, 0 RES` with `DirectResp:OBJ_1,OBJ_2,OBJ_3`. -/
def disputatio_nonbij_q10_a6 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  M.estArticulusNonBijectivus ⟨"II-II.q10.a6"⟩ ∧
  M.numObiectiones ⟨"II-II.q10.a6"⟩ = 3 ∧
  M.numSedContra ⟨"II-II.q10.a6"⟩ = 1 ∧
  M.numResponsiones ⟨"II-II.q10.a6"⟩ = 0 ∧
  M.directeRespondeo ⟨"II-II.q10.a6"⟩ .obj1 ∧
  M.directeRespondeo ⟨"II-II.q10.a6"⟩ .obj2 ∧
  M.directeRespondeo ⟨"II-II.q10.a6"⟩ .obj3

/-- Non-bijective *Disputatio* predicate for `II-II.q10.a10`: `3 OBJ, 1 SC, 3 RES` with `RES_3` targeting `OBJ_1`, `OBJ_2`, and `OBJ_3`. -/
def disputatio_nonbij_q10_a10 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  M.estArticulusNonBijectivus ⟨"II-II.q10.a10"⟩ ∧
  M.numObiectiones ⟨"II-II.q10.a10"⟩ = 3 ∧
  M.numSedContra ⟨"II-II.q10.a10"⟩ = 1 ∧
  M.numResponsiones ⟨"II-II.q10.a10"⟩ = 3 ∧
  M.disputatioEdge ⟨"II-II.q10.a10"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q10.a10"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"II-II.q10.a10"⟩ .res3 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"II-II.q10.a10"⟩ .res3 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"II-II.q10.a10"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- Non-bijective *Disputatio* predicate for `II-II.q10.a11`: `3 OBJ, 1 SC, 0 RES` with `DirectResp:OBJ_1,OBJ_2,OBJ_3`. -/
def disputatio_nonbij_q10_a11 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  M.estArticulusNonBijectivus ⟨"II-II.q10.a11"⟩ ∧
  M.numObiectiones ⟨"II-II.q10.a11"⟩ = 3 ∧
  M.numSedContra ⟨"II-II.q10.a11"⟩ = 1 ∧
  M.numResponsiones ⟨"II-II.q10.a11"⟩ = 0 ∧
  M.directeRespondeo ⟨"II-II.q10.a11"⟩ .obj1 ∧
  M.directeRespondeo ⟨"II-II.q10.a11"⟩ .obj2 ∧
  M.directeRespondeo ⟨"II-II.q10.a11"⟩ .obj3

/-! ## Per-Article Clauses Composing `RespondeoBody` -/

/-- `II-II.q9.a1` clause: knowledge is a gift of the Holy Spirit (`IP-0091`). -/
def clause_q9_a1 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0091_gratia_scientia_causae_secundae_et_beatitudo →
    M.scientiaEstDonumSpiritusSancti ∧
    M.scientiaDonumSimplexParticipatioIntuitusDivini ∧
    M.scientiaDistinguendaAGratiaGratisData.simpliciter .resCreataeEtHumanae ∧
    M.scientiaDistinguendaAGratiaGratisData.secundumQuid ratio_GratiaGratisData .resCreataeEtHumanae ∧
    M.donaOrdinanturAdVirtutesTheologicas) ∧
  disputatio_3obj_r2_dist M "II-II.q9.a1"

/-- `II-II.q9.a2` clause: gift of knowledge is formally about created things (`IP-0091`). -/
def clause_q9_a2 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0091_gratia_scientia_causae_secundae_et_beatitudo →
    M.scientiaDonumCircaResCreatasFormaliter ∧
    M.sapientiaCircaResDivinasPerCausamAltissimam ∧
    M.obiectumFormaleScientiaePraevaletMateriali ∧
    ¬ M.scientiaEstDeDivinis.simpliciter .resDivinaeEtAeternae ∧
    M.scientiaEstDeDivinis.secundumQuid ratio_MaterialiterPerCreaturas .resDivinaeEtAeternae) ∧
  disputatio_3obj_refuted M "II-II.q9.a2"

/-- `II-II.q9.a3` [NON-BIJ] clause: knowledge is primarily speculative, secondarily practical (`IP-0091`). -/
def clause_q9_a3 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0091_gratia_scientia_causae_secundae_et_beatitudo →
    M.scientiaDonumPrincipaliterSpeculativa ∧
    M.scientiaDonumSecundarioPractica ∧
    ¬ M.scientiaDonumTantumPractica ∧
    M.scientiaDonumPerGratiamNonErratInIustitia ∧
    M.distSpeculativaEtPract.idemRe .speculativaPrincipaliter .speculativaPrincipaliter ∧
    M.distSpeculativaEtPract.differensRatione .speculativaPrincipaliter .practicaSecundario) ∧
  disputatio_nonbij_q9_a3 M

/-- `II-II.q9.a4` clause: the third beatitude of mourning corresponds to the gift of knowledge (`IP-0091`). -/
def clause_q9_a4 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0091_gratia_scientia_causae_secundae_et_beatitudo →
    M.tertiaBeatitudoLuctusRespondetScientiae ∧
    M.luctusMeritumConsolatioPraemium ∧
    ¬ M.beatitudoLuctusSecundumSpeculationemTantum) ∧
  disputatio_3obj_refuted M "II-II.q9.a4"

/-- `II-II.q10.a1` clause: unbelief by way of opposition is a sin; pure negation is punishment (`IP-0092`). -/
def clause_q10_a1 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0092_infidelitas_subiectum_gravitas_natura_et_species →
    M.infidelitasPerOppositionemEstPeccatum ∧
    ¬ M.infidelitasPuraNegatioEstPeccatum ∧
    M.infidelitasPuraNegatioHabetRationemPoenae ∧
    M.infidelitasExSuperbiaContraNaturamMentis) ∧
  disputatio_3obj_refuted M "II-II.q10.a1"

/-- `II-II.q10.a2` clause: unbelief resides in the intellect as proximate subject, moved by the will (`IP-0092`). -/
def clause_q10_a2 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0092_infidelitas_subiectum_gravitas_natura_et_species →
    M.infidelitasInIntellectuUtSubiectoProximo ∧
    M.infidelitasInVoluntateUtPrimoMovente ∧
    ¬ M.infidelitasInVoluntateUtSubiectoProximo) ∧
  disputatio_3obj_refuted M "II-II.q10.a2"

/-- `II-II.q10.a3` clause: unbelief is generically graver than moral vices, though not simpliciter across all theological/circumstantial comparisons (`IP-0092`). -/
def clause_q10_a3 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0092_infidelitas_subiectum_gravitas_natura_et_species →
    M.infidelitasGravissimaInterMoraliaExGenere ∧
    ¬ M.infidelitasGravissimaOmniCircumstantia ∧
    M.fidelisPeccansInAliisGraviusPeccatCeterisParibus) ∧
  disputatio_3obj_refuted M "II-II.q10.a3"

/-- `II-II.q10.a4` clause: not every act of an unbeliever is a sin (`IP-0092`). -/
def clause_q10_a4 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0092_infidelitas_subiectum_gravitas_natura_et_species →
    ¬ M.omnisActioInfidelisEstPeccatum ∧
    M.infidelisSineGratiaNonMeretur ∧
    M.infidelisPotestBonaConnaturaliaExRatione ∧
    M.actioExInfidelitateEstPeccatum) ∧
  disputatio_3obj_refuted M "II-II.q10.a4"

/-- `II-II.q10.a5` clause: three determinate relational species of unbelief (`IP-0092`). -/
def clause_q10_a5 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0092_infidelitas_subiectum_gravitas_natura_et_species →
    M.speciesInfidelitatisPerHabitudinemAdFidem .paganiSiveGentiles ∧
    M.speciesInfidelitatisPerHabitudinemAdFidem .iudaei ∧
    M.speciesInfidelitatisPerHabitudinemAdFidem .haeretici ∧
    M.erroresMaterialesInfidelitatisInfiniti ∧
    M.obiectumFormaleSpeciesExSententiaFalsa) ∧
  disputatio_3obj_r1_dist M "II-II.q10.a5"

/-- `II-II.q10.a6` [NON-BIJ] clause: heretical unbelief is worst *simpliciter*; paganism errs on more points *secundum quid* (`IP-0092`). -/
def clause_q10_a6 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0092_infidelitas_subiectum_gravitas_natura_et_species →
    ¬ M.infidelitasPaganorumGravissimaSimpliciter ∧
    M.infidelitasHaereticorumGravissimaSimpliciter ∧
    M.qualGravitasInfidelitatis.simpliciter .haeretici ∧
    ¬ M.qualGravitasInfidelitatis.simpliciter .paganiSiveGentiles ∧
    M.qualGravitasInfidelitatis.secundumQuid .exParteMultitudinisErrorum .paganiSiveGentiles) ∧
  disputatio_nonbij_q10_a6 M

/-- `II-II.q10.a7` clause: conditions for public disputation with unbelievers (`IP-0093`). -/
def clause_q10_a7 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0093_non_coactio_ius_humanum_tolerantia_et_custodia_paterna →
    M.disputatioDeFideExDubitationeEstPeccatum ∧
    M.disputatioPublicaLicitProCondicione .instructiEtFirmi ∧
    M.disputatioPublicaLicitProCondicione .simplicesMolestati ∧
    ¬ M.disputatioPublicaLicitProCondicione .simplicesNonMolestati ∧
    ¬ M.disputatioPublicaSemperProhibita) ∧
  disputatio_3obj_refuted M "II-II.q10.a7"

/-- `II-II.q10.a8` clause: non-coercion of unreceived faith vs. vow-obligation of professed believers (`IP-0093`). -/
def clause_q10_a8 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0093_non_coactio_ius_humanum_tolerantia_et_custodia_paterna →
    M.nonAcceptantesFidemNonCogendiAdCredendum ∧
    ¬ M.infidelesQuiNonSusceperuntCogendiAdCredendum ∧
    M.nonAcceptantesCoercendiNeImpediantFidem ∧
    M.haereticiEtApostataeCompellendiUtImpleantVotum) ∧
  disputatio_4obj_refuted M "II-II.q10.a8"

/-- `II-II.q10.a9` clause: communication with unbelievers distinguished by punitive jurisdiction and pastoral safety (`IP-0093`). -/
def clause_q10_a9 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0093_non_coactio_ius_humanum_tolerantia_et_custodia_paterna →
    M.ecclesiaNonExcommunicatQuiNonSusceperuntFidem ∧
    M.ecclesiaExcommunicatHaereticosEtApostatas ∧
    M.communicatioFideliumProFirmitateDistinguenda ∧
    ¬ M.omnisCommunicatioCumInfidelibusIllicita) ∧
  disputatio_3obj_refuted M "II-II.q10.a9"

/-- `II-II.q10.a10` [NON-BIJ] clause: grace does not annul `ius humanum`; new unbeliever dominion barred, existing dominion not *per se* voided (`IP-0093`). -/
def clause_q10_a10 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0093_non_coactio_ius_humanum_tolerantia_et_custodia_paterna →
    M.novumDominiumInfideliumProhibendum ∧
    M.iusDivinumGratiaeNonTollitIusHumanum ∧
    ¬ M.iusDivinumTollitPerSeIusHumanum ∧
    M.ecclesiaPotestTollereDominiumSubiectorum ∧
    M.relatioIurisPaterni.ipsaResIusta .iusNaturale ∧
    M.relatioIurisPaterni.estAlteritas .iusNaturale) ∧
  disputatio_nonbij_q10_a10 M

/-- `II-II.q10.a11` [NON-BIJ] clause: human governance imitates divine providence in tolerating unbelievers' rites (`IP-0093`). -/
def clause_q10_a11 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0093_non_coactio_ius_humanum_tolerantia_et_custodia_paterna →
    M.ordoModalis.conveniens M.regimenHumanumImitaturDivinumInTolerando ∧
    M.regimenHumanumImitaturDivinumInTolerando ∧
    M.ritusIudaeorumTolerandiPropterTestimonium ∧
    M.ritusAliorumTolerandiTantumAdVitandumMaiusMalum ∧
    ¬ M.ritusInfideliumNulloModoTolerandi) ∧
  disputatio_nonbij_q10_a11 M

/-- `II-II.q10.a12` clause: children of unbelievers must not be baptized against parents' will before `usus rationis` (`IP-0093`). -/
def clause_q10_a12 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0093_non_coactio_ius_humanum_tolerantia_et_custodia_paterna →
    ¬ M.pueriInfideliumInvitisParentibusBaptizandi ∧
    M.consuetudoEcclesiaeEtIusNaturaleProhibent ∧
    M.postUsumRationisFiliusSuiIurisConsentit ∧
    M.relatioIurisPaterni.species .iusPaternum = .iusPaternum) ∧
  disputatio_5obj_refuted M "II-II.q10.a12"

/-- `II-II.q11.a1` clause: heresy is a species of unbelief corrupting professed Christian dogma (`IP-0094`). -/
def clause_q11_a1 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0094_haeresis_pertinacia_reconciliatio_et_apostasia →
    M.haeresisEstSpeciesInfidelitatis ∧
    M.haeresisElectioDogmatisProprioArbitrio ∧
    M.haeresisExProximoFineAdhaesioFalsaeSententiae ∧
    ¬ M.haeresisEstSpeciesInfidelitatisPagani) ∧
  disputatio_3obj_refuted M "II-II.q11.a1"

/-- `II-II.q11.a2` clause: heresy is properly about matters of faith and requires obstinacy (`pertinacia`) against Church definition (`IP-0094`). -/
def clause_q11_a2 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0094_haeresis_pertinacia_reconciliatio_et_apostasia →
    M.haeresisProprieCircaEaQuaeSuntFidei ∧
    ¬ M.haeresisCircaGeometriamVelExtraFidem ∧
    M.haeresisRequiritPertinaciamContraEcclesiam) ∧
  disputatio_3obj_refuted M "II-II.q11.a2"

/-- `II-II.q11.a3` clause: after first and second admonition, obstinate heretics are excommunicated and delivered to secular judgment (`IP-0094`). -/
def clause_q11_a3 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0094_haeresis_pertinacia_reconciliatio_et_apostasia →
    M.haereticiPostAdmonitionemExcommunicandiEtTradendi ∧
    ¬ M.ecclesiaSineAdmonitioneStatimCondemnat ∧
    estLexVera M.lexEcclesiastica) ∧
  disputatio_3obj_refuted M "II-II.q11.a3"

/-- `II-II.q11.a4` clause: repentant heretics are always admitted to Penance, though relapsed ones are not shielded from death (`IP-0094`). -/
def clause_q11_a4 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0094_haeresis_pertinacia_reconciliatio_et_apostasia →
    M.ecclesiaSemperAdmittitRedeuntesAdPaenitentiam ∧
    M.relapsiNonSeruanturAPoenaMortis ∧
    ¬ M.relapsiEtiamAPaenitentiaExcluduntur ∧
    M.ordoModalis.conveniens M.ecclesiaSemperAdmittitRedeuntesAdPaenitentiam) ∧
  disputatio_3obj_refuted M "II-II.q11.a4"

/-- `II-II.q12.a1` clause: apostasy of perfidy withdraws from faith as total backsliding and aggravating circumstance (`IP-0094`). -/
def clause_q12_a1 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0094_haeresis_pertinacia_reconciliatio_et_apostasia →
    M.apostasiaPerfidiaeEstRecessusAFide ∧
    M.apostasiaPerfidiaeCircumstantiaAggravans ∧
    ¬ M.apostasiaEstQuartaSpeciesDistincta ∧
    ¬ M.apostasiaInoboedientiaeTollitFidemPerSe) ∧
  disputatio_3obj_refuted M "II-II.q12.a1"

/-- `II-II.q12.a2` clause: excommunication for apostasy absolves subjects *ipso facto* from allegiance (`IP-0094`). -/
def clause_q12_a2 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0094_haeresis_pertinacia_reconciliatio_et_apostasia →
    M.dominiumExIureGentiumNonTolliturPerSe ∧
    M.sententiaExcommunicationisAbsolvitSubditos ∧
    ¬ M.ecclesiaIudicatNonAcceptantesAdPoenamDominii ∧
    ¬ M.subditiSemperOboediuntPrincipiExcommunicato) ∧
  disputatio_3obj_refuted M "II-II.q12.a2"

/-- `II-II.q13.a1` clause: blasphemy disparages Divine goodness and outwardly opposes confession of faith (`IP-0095`). -/
def clause_q13_a1 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0095_blasphemia_bonitas_divina_intentio_et_damnati →
    M.blasphemiaDerogatDivinaeBonitati ∧
    M.blasphemiaOrisOpponiturConfessioniFidei ∧
    ¬ M.blasphemiaInSanctosNonRedundatInDeum ∧
    M.ontologiaDivina.gradus .resDivinaeEtAeternae = .actusPurusDeus) ∧
  disputatio_3obj_refuted M "II-II.q13.a1"

/-- `II-II.q13.a2` clause: blasphemy is mortal *ex genere*; only unadvertent speech from passion is venial (`IP-0095`). -/
def clause_q13_a2 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0095_blasphemia_bonitas_divina_intentio_et_damnati →
    M.blasphemiaExGenereEstPeccatumMortale ∧
    M.blasphemiaExSubreptioneSineAdvertentiaVenialis ∧
    ¬ M.blasphemiaCumAdvertentiaExcusaturAMortali) ∧
  disputatio_3obj_r3_dist M "II-II.q13.a2"

/-- `II-II.q13.a3` clause: blasphemy is graver *simpliciter* than murder and perjury (`IP-0095`). -/
def clause_q13_a3 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0095_blasphemia_bonitas_divina_intentio_et_damnati →
    M.blasphemiaGravissimaSimpliciterQuoadObiectum ∧
    M.homicidiumGraviusQuoadEffectumNocendi ∧
    M.blasphemiaPeiorQuamPeriurium ∧
    M.qualGravitasBlasphemiae.simpliciter .blasphemia ∧
    ¬ M.qualGravitasBlasphemiae.simpliciter .homicidium ∧
    M.qualGravitasBlasphemiae.secundumQuid .secundumEffectumNocendi .homicidium) ∧
  disputatio_3obj_r1_dist M "II-II.q13.a3"

/-- `II-II.q13.a4` clause: the damned blaspheme in heart and after resurrection in speech as punishment, not demerit (`IP-0095`). -/
def clause_q13_a4 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  (M.ip.ip_0095_blasphemia_bonitas_divina_intentio_et_damnati →
    M.damnatiBlasphemantCordeEtPostResurrectionemOre ∧
    ¬ M.blasphemiaDamnatorumEstDemeritoria ∧
    M.blasphemiaDamnatorumPertinetAdPoenam) ∧
  disputatio_3obj_refuted M "II-II.q13.a4"

/-! ## Master Cluster Body (`RespondeoBody`) -/

/-- Question 9 sub-conjunction (`II-II.q9.a1` – `II-II.q9.a4`). -/
def RespondeoBodyQ9 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  clause_q9_a1 M ∧ clause_q9_a2 M ∧ clause_q9_a3 M ∧ clause_q9_a4 M

/-- Question 10 sub-conjunction (`II-II.q10.a1` – `II-II.q10.a12`). -/
def RespondeoBodyQ10 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  clause_q10_a1 M ∧ clause_q10_a2 M ∧ clause_q10_a3 M ∧ clause_q10_a4 M ∧
  clause_q10_a5 M ∧ clause_q10_a6 M ∧ clause_q10_a7 M ∧ clause_q10_a8 M ∧
  clause_q10_a9 M ∧ clause_q10_a10 M ∧ clause_q10_a11 M ∧ clause_q10_a12 M

/-- Question 11 sub-conjunction (`II-II.q11.a1` – `II-II.q11.a4`). -/
def RespondeoBodyQ11 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  clause_q11_a1 M ∧ clause_q11_a2 M ∧ clause_q11_a3 M ∧ clause_q11_a4 M

/-- Question 12 sub-conjunction (`II-II.q12.a1` – `II-II.q12.a2`). -/
def RespondeoBodyQ12 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  clause_q12_a1 M ∧ clause_q12_a2 M

/-- Question 13 sub-conjunction (`II-II.q13.a1` – `II-II.q13.a4`). -/
def RespondeoBodyQ13 (M : II_II_Q09_Q13_DeFideState) : Prop :=
  clause_q13_a1 M ∧ clause_q13_a2 M ∧ clause_q13_a3 M ∧ clause_q13_a4 M

/--
@provenance st_id="II-II.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Virtus", "PeccatumMortale", "Ius", "Iustitia", "StatusViae"]
@english_summary "Restrictive conjunction encoding all core Aquinas theses across all 26 articles of ST II-II qq. 9-13, explicitly integrating IP-0091..IP-0095 and all 26 bijective and non-bijective Disputatio graphs so negating any thesis yields counterfeit-satisfiable mutants."
-/
def RespondeoBody (M : II_II_Q09_Q13_DeFideState) : Prop :=
  allNonPhysicalIP M.ip ∧
  RespondeoBodyQ9 M ∧
  RespondeoBodyQ10 M ∧
  RespondeoBodyQ11 M ∧
  RespondeoBodyQ12 M ∧
  RespondeoBodyQ13 M

/-! ## Per-Article Adjudicated Theorems (All 26 Articles) -/

/--
@provenance st_id="II-II.q9.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Virtus", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Knowledge is a gift of the Holy Spirit perfecting human intellectual assent to faith by a sure discerning judgment likened to God's simple non-discursive intuition, distinct from apologetic gratia gratis data and ordained to the theological virtues (IP-0091). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q9_a1 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    M.scientiaEstDonumSpiritusSancti ∧
    M.scientiaDonumSimplexParticipatioIntuitusDivini ∧
    M.scientiaDistinguendaAGratiaGratisData.simpliciter .resCreataeEtHumanae ∧
    M.scientiaDistinguendaAGratiaGratisData.secundumQuid ratio_GratiaGratisData .resCreataeEtHumanae ∧
    M.donaOrdinanturAdVirtutesTheologicas ∧
    disputatio_3obj_r2_dist M "II-II.q9.a1" := by
  have hIP := hB.1.1
  have hBridge := (M.ip.bridge_ip_0091_scientia_et_via hIP).1
  have ⟨hCore, hDisp⟩ := hB.2.1.1
  have ⟨hDon, hSimp, hGr1, hGr2, hOrd⟩ := hCore hIP
  exact ⟨hBridge, hDon, hSimp, hGr1, hGr2, hOrd, hDisp⟩

/--
@provenance st_id="II-II.q9.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Simpliciter", "SecundumQuid", "SacraDoctrina"]
@english_summary "Because judgment follows the order of causes and formal cognitive means specify a habit over material content, the gift of knowledge is formally about created human things through second causes, distinct from wisdom which judges through the highest Divine cause (IP-0091). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q9_a2 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    M.scientiaDonumCircaResCreatasFormaliter ∧
    M.sapientiaCircaResDivinasPerCausamAltissimam ∧
    M.obiectumFormaleScientiaePraevaletMateriali ∧
    ¬ M.scientiaEstDeDivinis.simpliciter .resDivinaeEtAeternae ∧
    M.scientiaEstDeDivinis.secundumQuid ratio_MaterialiterPerCreaturas .resDivinaeEtAeternae ∧
    disputatio_3obj_refuted M "II-II.q9.a2" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.1
  have ⟨hCre, hSap, hForm, hNSimp, hSec⟩ := hCore hIP
  exact ⟨hCre, hSap, hForm, hNSimp, hSec, hDisp⟩

/--
@provenance st_id="II-II.q9.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Gratia", "IdemRe", "DifferensRatione"]
@english_summary "Ordained to the certitude of faith whose First Truth is also the ultimate end of action, the gift of knowledge is primarily speculative and secondarily practical, directing piety and keeping the righteous in justice through grace (IP-0091). Non-bijective Disputatio: 3 OBJ, 1 SC, 2 RES with DirectResp on OBJ_2 and RES_2->OBJ_3. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_3:REFUTED_PREMISE; DirectResp:OBJ_2]"
-/
theorem thm_II_II_q9_a3 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    M.scientiaDonumPrincipaliterSpeculativa ∧
    M.scientiaDonumSecundarioPractica ∧
    ¬ M.scientiaDonumTantumPractica ∧
    M.scientiaDonumPerGratiamNonErratInIustitia ∧
    M.distSpeculativaEtPract.idemRe .speculativaPrincipaliter .speculativaPrincipaliter ∧
    M.distSpeculativaEtPract.differensRatione .speculativaPrincipaliter .practicaSecundario ∧
    disputatio_nonbij_q9_a3 M := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.1
  have ⟨hSpec, hPrac, hNTant, hJust, hId, hDiff⟩ := hCore hIP
  exact ⟨hSpec, hPrac, hNTant, hJust, hId, hDiff, hDisp⟩

/--
@provenance st_id="II-II.q9.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["StatusViae", "InVia", "ComprehensorBeatus", "Ratio"]
@english_summary "Right judgment of creatures under the gift of knowledge reveals how disordered love of created goods causes aversion from God, grounding the third beatitude of mourning (merit inVia) and consolation (reward perfected in comprehensorBeatus) (IP-0091). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q9_a4 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    M.tertiaBeatitudoLuctusRespondetScientiae ∧
    M.luctusMeritumConsolatioPraemium ∧
    ¬ M.beatitudoLuctusSecundumSpeculationemTantum ∧
    disputatio_3obj_refuted M "II-II.q9.a4" := by
  have hIP := hB.1.1
  have hVia := (M.ip.bridge_ip_0091_scientia_et_via hIP).2.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2
  have ⟨hTert, hLuc, hNSpec⟩ := hCore hIP
  exact ⟨hVia, hTert, hLuc, hNSpec, hDisp⟩

/--
@provenance st_id="II-II.q10.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Vitium", "Voluntarium"]
@english_summary "Unbelief taken as proud resistance or contempt toward faith is a sin contrary to the natural openness of the human mind to truth; taken as pure negation in those who have never heard, it has the character of punishment rather than sin (IP-0092). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q10_a1 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    M.infidelitasPerOppositionemEstPeccatum ∧
    ¬ M.infidelitasPuraNegatioEstPeccatum ∧
    M.infidelitasPuraNegatioHabetRationemPoenae ∧
    M.infidelitasExSuperbiaContraNaturamMentis ∧
    disputatio_3obj_refuted M "II-II.q10.a1" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.1
  have ⟨hOpp, hNPur, hPoen, hSup⟩ := hCore hIP
  exact ⟨hOpp, hNPur, hPoen, hSup, hDisp⟩

/--
@provenance st_id="II-II.q10.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Imperium", "Voluntarium", "Ratio"]
@english_summary "Dissent, the proper elicited act of unbelief, resides in the intellect as its proximate subject, while the will's contempt moves and commands it as universal first principle (IP-0092). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q10_a2 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    M.infidelitasInIntellectuUtSubiectoProximo ∧
    M.infidelitasInVoluntateUtPrimoMovente ∧
    ¬ M.infidelitasInVoluntateUtSubiectoProximo ∧
    disputatio_3obj_refuted M "II-II.q10.a2" := by
  have hIP := hB.1.2.1
  have hAct := (M.ip.bridge_ip_0092_infidelitas_et_qualificatio hIP).1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.1
  have ⟨hInt, hVolM, hNVolS⟩ := hCore hIP
  exact ⟨hAct, hInt, hVolM, hNVolS, hDisp⟩

/--
@provenance st_id="II-II.q10.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "Vitium", "Ratio"]
@english_summary "Because sin consists formally in aversion from God and false opinion fails to attain God as object, unbelief is generically graver than moral vices, though mitigated or surpassed in specific circumstances or by direct sins against charity and hope (IP-0092). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q10_a3 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    M.infidelitasGravissimaInterMoraliaExGenere ∧
    ¬ M.infidelitasGravissimaOmniCircumstantia ∧
    M.fidelisPeccansInAliisGraviusPeccatCeterisParibus ∧
    disputatio_3obj_refuted M "II-II.q10.a3" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.1
  have ⟨hGen, hNOmni, hFid⟩ := hCore hIP
  exact ⟨hGen, hNOmni, hFid, hDisp⟩

/--
@provenance st_id="II-II.q10.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Ratio", "Intentio", "PeccatumMortale"]
@english_summary "Mortal sin removes sanctifying grace without wholly destroying the good of nature; hence unbelievers cannot merit supernaturally yet can perform connatural good works directed by natural reason when not referred to unbelief (IP-0092). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q10_a4 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    ¬ M.omnisActioInfidelisEstPeccatum ∧
    M.infidelisSineGratiaNonMeretur ∧
    M.infidelisPotestBonaConnaturaliaExRatione ∧
    M.actioExInfidelitateEstPeccatum ∧
    disputatio_3obj_refuted M "II-II.q10.a4" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.1
  have ⟨hNOmnis, hNMer, hBon, hExInf⟩ := hCore hIP
  exact ⟨hNOmnis, hNMer, hBon, hExInf, hDisp⟩

/--
@provenance st_id="II-II.q10.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Virtus", "Ratio", "Intentio"]
@english_summary "While material errors against faith multiply indefinitely, unbelief divides by its relation to faith into three determinate species: pagan (unaccepted faith), Jewish (accepted figure), and heretical (manifested truth) (IP-0092). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q10_a5 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    M.speciesInfidelitatisPerHabitudinemAdFidem .paganiSiveGentiles ∧
    M.speciesInfidelitatisPerHabitudinemAdFidem .iudaei ∧
    M.speciesInfidelitatisPerHabitudinemAdFidem .haeretici ∧
    M.erroresMaterialesInfidelitatisInfiniti ∧
    M.obiectumFormaleSpeciesExSententiaFalsa ∧
    disputatio_3obj_r1_dist M "II-II.q10.a5" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.2.1
  have ⟨hPag, hIud, hHaer, hInf, hForm⟩ := hCore hIP
  exact ⟨hPag, hIud, hHaer, hInf, hForm, hDisp⟩

/--
@provenance st_id="II-II.q10.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Vitium", "PerSe"]
@english_summary "Speaking simpliciter by guilt of resisting professed faith, heretical unbelief is graver than Jewish and Jewish graver than pagan, even though pagans err on more material points secundum quid (IP-0092). Non-bijective Disputatio: 3 OBJ, 1 SC, 0 RES with DirectResp on OBJ_1, OBJ_2, and OBJ_3. [DirectResp:OBJ_1,OBJ_2,OBJ_3]"
-/
theorem thm_II_II_q10_a6 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    ¬ M.infidelitasPaganorumGravissimaSimpliciter ∧
    M.infidelitasHaereticorumGravissimaSimpliciter ∧
    M.qualGravitasInfidelitatis.simpliciter .haeretici ∧
    ¬ M.qualGravitasInfidelitatis.simpliciter .paganiSiveGentiles ∧
    M.qualGravitasInfidelitatis.secundumQuid .exParteMultitudinisErrorum .paganiSiveGentiles ∧
    disputatio_nonbij_q10_a6 M := by
  have hIP := hB.1.2.1
  have hBridge := M.ip.bridge_ip_0092_infidelitas_et_qualificatio hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.2.2.1
  have ⟨hNPag, hHaer, hSimpH, hNSimpP, hSecP⟩ := hCore hIP
  have hDist := hBridge.2.2 M.qualGravitasInfidelitatis .paganiSiveGentiles
    .exParteMultitudinisErrorum hNSimpP hSecP
  exact ⟨hBridge.2.1, hNPag, hHaer, hSimpH, hDist.1, hDist.2, hDisp⟩

/--
@provenance st_id="II-II.q10.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "Ratio", "Virtus"]
@english_summary "Disputing about the faith as though doubting it is sinful, whereas public disputation to confute error is praiseworthy before instructed believers and necessary before simple believers molested by unbelievers, though dangerous before unmolested simple hearers (IP-0093). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q10_a7 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    M.disputatioDeFideExDubitationeEstPeccatum ∧
    M.disputatioPublicaLicitProCondicione .instructiEtFirmi ∧
    M.disputatioPublicaLicitProCondicione .simplicesMolestati ∧
    ¬ M.disputatioPublicaLicitProCondicione .simplicesNonMolestati ∧
    ¬ M.disputatioPublicaSemperProhibita ∧
    disputatio_3obj_refuted M "II-II.q10.a7" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.2.2.2.1
  have ⟨hDub, hInst, hMol, hNMol, hNProh⟩ := hCore hIP
  exact ⟨hDub, hInst, hMol, hNMol, hNProh, hDisp⟩

/--
@provenance st_id="II-II.q10.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Ius", "Imperium"]
@english_summary "Because believing depends on the will, pagans and Jews who never received the faith must never be compelled to believe (only restrained from hindering faith), whereas professed heretics and apostates are bound as by vow to keep what they promised (IP-0093). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_II_II_q10_a8 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    M.nonAcceptantesFidemNonCogendiAdCredendum ∧
    ¬ M.infidelesQuiNonSusceperuntCogendiAdCredendum ∧
    M.nonAcceptantesCoercendiNeImpediantFidem ∧
    M.haereticiEtApostataeCompellendiUtImpleantVotum ∧
    disputatio_4obj_refuted M "II-II.q10.a8" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.2.2.2.2.1
  have ⟨hNCog, hNFals, hCoer, hComp⟩ := hCore hIP
  exact ⟨hNCog, hNFals, hCoer, hComp, hDisp⟩

/--
@provenance st_id="II-II.q10.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "Iustitia", "Ratio"]
@english_summary "The Church exercises spiritual excommunication over professed heretics and apostates within her fold, not over unbaptized pagans or Jews, while regulating social communication according to the firmness or weakness of the faithful (IP-0093). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q10_a9 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    M.ecclesiaNonExcommunicatQuiNonSusceperuntFidem ∧
    M.ecclesiaExcommunicatHaereticosEtApostatas ∧
    M.communicatioFideliumProFirmitateDistinguenda ∧
    ¬ M.omnisCommunicatioCumInfidelibusIllicita ∧
    disputatio_3obj_refuted M "II-II.q10.a9" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.2.2.2.2.2.1
  have ⟨hNExc, hExc, hDist, hNOmn⟩ := hCore hIP
  exact ⟨hNExc, hExc, hDist, hNOmn, hDisp⟩

/--
@provenance st_id="II-II.q10.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IusNaturale", "IusPositivum", "Gratia", "Ratio"]
@english_summary "While establishing new dominion of unbelievers over believers is forbidden to avoid scandal, the Divine law of grace does not annul human law of natural reason; existing dominion is not per se voided by unbelief unless abrogated by Church sentence over temporal subjects (IP-0093). Non-bijective Disputatio: RES_3 distinguishes OBJ_1, OBJ_2, and OBJ_3. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_1,OBJ_2,OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_II_II_q10_a10 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    (SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum) ∧
    M.novumDominiumInfideliumProhibendum ∧
    M.iusDivinumGratiaeNonTollitIusHumanum ∧
    ¬ M.iusDivinumTollitPerSeIusHumanum ∧
    M.ecclesiaPotestTollereDominiumSubiectorum ∧
    M.relatioIurisPaterni.ipsaResIusta .iusNaturale ∧
    M.relatioIurisPaterni.estAlteritas .iusNaturale ∧
    disputatio_nonbij_q10_a10 M := by
  have hIP := hB.1.2.2.1
  have hBridge := M.ip.bridge_ip_0093_ius_humanum_et_paternum hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.2.2.2.2.2.2.1
  have ⟨hNov, hNAnn, hNFals, hEccl, hResI, hAlt⟩ := hCore hIP
  have hRel := hBridge.2.1 M.relatioIurisPaterni .iusNaturale hResI hAlt
  exact ⟨hBridge.1.1, hNov, hNAnn, hNFals, hEccl, hRel.1, hRel.2, hDisp⟩

/--
@provenance st_id="II-II.q10.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Imperium", "Ratio"]
@english_summary "Human government imitates Divine providence in tolerating lesser evils for greater goods: Jewish rites are tolerated for bearing witness to the faith, and other unbelievers' rites only to avoid greater scandal or hindrance to conversion (IP-0093). Non-bijective Disputatio: 3 OBJ, 1 SC, 0 RES with DirectResp on OBJ_1, OBJ_2, and OBJ_3. [DirectResp:OBJ_1,OBJ_2,OBJ_3]"
-/
theorem thm_II_II_q10_a11 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    (∃ (OM : OrdoModalis) (p : Prop), OM.conveniens p ∧ ¬ OM.necessariumAbsolute p) ∧
    M.ordoModalis.conveniens M.regimenHumanumImitaturDivinumInTolerando ∧
    M.regimenHumanumImitaturDivinumInTolerando ∧
    M.ritusIudaeorumTolerandiPropterTestimonium ∧
    M.ritusAliorumTolerandiTantumAdVitandumMaiusMalum ∧
    ¬ M.ritusInfideliumNulloModoTolerandi ∧
    disputatio_nonbij_q10_a11 M := by
  have hIP := hB.1.2.2.1
  have hMod := (M.ip.bridge_ip_0093_ius_humanum_et_paternum hIP).2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hConv, hReg, hIud, hAl, hNFals⟩ := hCore hIP
  exact ⟨hMod, hConv, hReg, hIud, hAl, hNFals, hDisp⟩

/--
@provenance st_id="II-II.q10.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusNaturale", "IusPaternum", "Iustitia", "Ratio"]
@english_summary "Universal Church custom and natural justice (ius paternum) forbid baptizing children of unbelievers against their parents' will before the use of reason, whereas upon attaining free-will they become sui iuris before God (IP-0093). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE; RES_5->OBJ_5:REFUTED_PREMISE]"
-/
theorem thm_II_II_q10_a12 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    (SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusPositivum) ∧
    ¬ M.pueriInfideliumInvitisParentibusBaptizandi ∧
    M.consuetudoEcclesiaeEtIusNaturaleProhibent ∧
    M.postUsumRationisFiliusSuiIurisConsentit ∧
    M.relatioIurisPaterni.species .iusPaternum = .iusPaternum ∧
    disputatio_5obj_refuted M "II-II.q10.a12" := by
  have hIP := hB.1.2.2.1
  have hPat := (M.ip.bridge_ip_0093_ius_humanum_et_paternum hIP).1.2
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2
  have ⟨hNBap, hCons, hPost, hSp⟩ := hCore hIP
  exact ⟨hPat, hNBap, hCons, hPost, hSp, hDisp⟩

/--
@provenance st_id="II-II.q11.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "Voluntarium", "Vitium"]
@english_summary "Heresy (from electio) is a species of unbelief belonging to those who profess Christ as end yet choose private opinion over authentic Christian dogma, specified by adherence to false opinion as proximate end (IP-0094). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q11_a1 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    M.haeresisEstSpeciesInfidelitatis ∧
    M.haeresisElectioDogmatisProprioArbitrio ∧
    M.haeresisExProximoFineAdhaesioFalsaeSententiae ∧
    ¬ M.haeresisEstSpeciesInfidelitatisPagani ∧
    disputatio_3obj_refuted M "II-II.q11.a1" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.1
  have ⟨hSp, hEl, hProx, hNPag⟩ := hCore hIP
  exact ⟨hSp, hEl, hProx, hNPag, hDisp⟩

/--
@provenance st_id="II-II.q11.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Simpliciter", "SecundumSe"]
@english_summary "Heresy concerns matters of faith directly (articles) or indirectly (consequences corrupting faith), never non-faith disciplines like geometry, and requires obstinate persistence (pertinacia) against authoritative Church definition (IP-0094). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q11_a2 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    M.haeresisProprieCircaEaQuaeSuntFidei ∧
    ¬ M.haeresisCircaGeometriamVelExtraFidem ∧
    M.haeresisRequiritPertinaciamContraEcclesiam ∧
    disputatio_3obj_refuted M "II-II.q11.a2" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.2.1
  have ⟨hFid, hNGeo, hPert⟩ := hCore hIP
  exact ⟨hFid, hNGeo, hPert, hDisp⟩

/--
@provenance st_id="II-II.q11.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "BonumCommune", "Iustitia"]
@english_summary "After merciful first and second admonitions seeking conversion, an obstinate heretic is excommunicated and delivered to the secular tribunal for the spiritual safety of the faithful and common good (IP-0094). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q11_a3 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    (M.lexEcclesiastica.estOrdinatioRationis ∧ M.lexEcclesiastica.adBonumCommune ∧
     M.lexEcclesiastica.aCuraCommunitatis ∧ M.lexEcclesiastica.promulgatio) ∧
    M.haereticiPostAdmonitionemExcommunicandiEtTradendi ∧
    ¬ M.ecclesiaSineAdmonitioneStatimCondemnat ∧
    disputatio_3obj_refuted M "II-II.q11.a3" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.2.2.1
  have ⟨hTrad, hNSim, hLexVera⟩ := hCore hIP
  exact ⟨(M.ip.bridge_ip_0094_haeresis_lex_et_apostasia hIP).1 M.lexEcclesiastica hLexVera, hTrad, hNSim, hDisp⟩

/--
@provenance st_id="II-II.q11.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "BonumCommune", "Gratia"]
@english_summary "Out of charity for spiritual salvation, the Church always admits repentant heretics to Penance regardless of relapse, while withholding protection from temporal death upon relapse to safeguard the common good of the faithful (IP-0094). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q11_a4 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    M.ordoModalis.possibile M.ecclesiaSemperAdmittitRedeuntesAdPaenitentiam ∧
    M.ecclesiaSemperAdmittitRedeuntesAdPaenitentiam ∧
    M.relapsiNonSeruanturAPoenaMortis ∧
    ¬ M.relapsiEtiamAPaenitentiaExcluduntur ∧
    disputatio_3obj_refuted M "II-II.q11.a4" := by
  have hIP := hB.1.2.2.2.1
  have hPossFn := (M.ip.bridge_ip_0094_haeresis_lex_et_apostasia hIP).2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.2.2.2
  have ⟨hAdm, hRel, hNExc, hConv⟩ := hCore hIP
  exact ⟨hPossFn M.ordoModalis M.ecclesiaSemperAdmittitRedeuntesAdPaenitentiam hConv, hAdm, hRel, hNExc, hDisp⟩

/--
@provenance st_id="II-II.q12.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "SecundumSe", "Simpliciter"]
@english_summary "Apostasy from the faith (apostasia perfidiae) withdraws from the foundational union with God and severs man altogether; it pertains to unbelief not as a separate fourth species but as an aggravating terminus ad quem (IP-0094). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q12_a1 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    M.apostasiaPerfidiaeEstRecessusAFide ∧
    M.apostasiaPerfidiaeCircumstantiaAggravans ∧
    ¬ M.apostasiaEstQuartaSpeciesDistincta ∧
    ¬ M.apostasiaInoboedientiaeTollitFidemPerSe ∧
    disputatio_3obj_refuted M "II-II.q12.a1" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1.1
  have ⟨hRec, hAgg, hNQuar, hNInob⟩ := hCore hIP
  exact ⟨hRec, hAgg, hNQuar, hNInob, hDisp⟩

/--
@provenance st_id="II-II.q12.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "Iustitia", "Imperium"]
@english_summary "Although dominion from ius gentium is not per se annulled by unbelief, once sentence of excommunication is pronounced against an apostate prince, subjects are ipso facto absolved from his authority and oath of allegiance (IP-0094). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q12_a2 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    M.dominiumExIureGentiumNonTolliturPerSe ∧
    M.sententiaExcommunicationisAbsolvitSubditos ∧
    ¬ M.ecclesiaIudicatNonAcceptantesAdPoenamDominii ∧
    ¬ M.subditiSemperOboediuntPrincipiExcommunicato ∧
    disputatio_3obj_refuted M "II-II.q12.a2" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1.2
  have ⟨hDom, hAbs, hNInd, hNOb⟩ := hCore hIP
  exact ⟨hDom, hAbs, hNInd, hNOb, hDisp⟩

/--
@provenance st_id="II-II.q13.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Essentia", "ActusPurus", "AnalogiaEntis"]
@english_summary "Because God is the very essence of true goodness (esseIdemCumEssentia), denying what befits God, affirming what does not, or attributing divine properties to creatures all disparage Divine goodness, and outward utterance opposes confession of faith (IP-0095). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q13_a1 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    (M.ontologiaDivina.esseIdemCumEssentia .resDivinaeEtAeternae ∧
     ¬ M.ontologiaDivina.habetPotentiamPass .resDivinaeEtAeternae ∧
     ¬ M.ontologiaDivina.materiaPrima .resDivinaeEtAeternae) ∧
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    M.blasphemiaDerogatDivinaeBonitati ∧
    M.blasphemiaOrisOpponiturConfessioniFidei ∧
    ¬ M.blasphemiaInSanctosNonRedundatInDeum ∧
    disputatio_3obj_refuted M "II-II.q13.a1" := by
  have hIP := hB.1.2.2.2.2
  have hBridge := M.ip.bridge_ip_0095_blasphemia_actus_purus_et_damnati hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.1
  have ⟨hDer, hConf, hNSanc, hGrad⟩ := hCore hIP
  exact ⟨hBridge.1 M.ontologiaDivina .resDivinaeEtAeternae hGrad, hBridge.2.1, hDer, hConf, hNSanc, hDisp⟩

/--
@provenance st_id="II-II.q13.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "Voluntarium", "Ratio"]
@english_summary "Blasphemy opposes Divine charity and is mortal ex genere; sudden passionate speech without advertence to its blasphemous meaning is venial and not properly blasphemy, whereas adverting to its meaning leaves mortal guilt (IP-0095). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_II_II_q13_a2 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    M.blasphemiaExGenereEstPeccatumMortale ∧
    M.blasphemiaExSubreptioneSineAdvertentiaVenialis ∧
    ¬ M.blasphemiaCumAdvertentiaExcusaturAMortali ∧
    disputatio_3obj_r3_dist M "II-II.q13.a2" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.1
  have ⟨hMort, hVen, hNExc⟩ := hCore hIP
  exact ⟨hMort, hVen, hNExc, hDisp⟩

/--
@provenance st_id="II-II.q13.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "Simpliciter", "SecundumQuid", "PeccatumMortale"]
@english_summary "Belonging to unbelief aggravated by will's detestation and speech, blasphemy is graver simpliciter than murder (which exceeds only secundum quid in external harm) because sin gravity follows the evil will's intention and object dignity, and worse than perjury (IP-0095). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q13_a3 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    M.blasphemiaGravissimaSimpliciterQuoadObiectum ∧
    M.homicidiumGraviusQuoadEffectumNocendi ∧
    M.blasphemiaPeiorQuamPeriurium ∧
    M.qualGravitasBlasphemiae.simpliciter .blasphemia ∧
    ¬ M.qualGravitasBlasphemiae.simpliciter .homicidium ∧
    M.qualGravitasBlasphemiae.secundumQuid .secundumEffectumNocendi .homicidium ∧
    disputatio_3obj_r1_dist M "II-II.q13.a3" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.1
  have ⟨hGrav, hHom, hPer, hSimpB, hNSimpH, hSecH⟩ := hCore hIP
  exact ⟨hGrav, hHom, hPer, hSimpB, hNSimpH, hSecH, hDisp⟩

/--
@provenance st_id="II-II.q13.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["StatusViae", "InVia", "Damnatus", "Iustitia"]
@english_summary "The damned retain a perverse will detesting God's just punishments, producing interior blasphemy of heart and post-resurrection vocal blasphemy, functioning not as new demerit (which belongs solely to status viae) but as part of the punishment of damnation (IP-0095). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_II_II_q13_a4 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.damnatus) ∧
    M.damnatiBlasphemantCordeEtPostResurrectionemOre ∧
    ¬ M.blasphemiaDamnatorumEstDemeritoria ∧
    M.blasphemiaDamnatorumPertinetAdPoenam ∧
    disputatio_3obj_refuted M "II-II.q13.a4" := by
  have hIP := hB.1.2.2.2.2
  have hDam := (M.ip.bridge_ip_0095_blasphemia_actus_purus_et_damnati hIP).2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2
  have ⟨hBlas, hNDem, hPoen⟩ := hCore hIP
  exact ⟨hDam, hBlas, hNDem, hPoen, hDisp⟩

/-! ## Explicit Non-Bijective Disputatio Soundness & Cluster Summary -/

/-- Explicit certification of all 4 non-bijective *Disputatio* articles (`II-II.q9.a3`, `II-II.q10.a6`, `II-II.q10.a10`, `II-II.q10.a11`). -/
theorem thm_non_bijective_disputatio_soundness (M : II_II_Q09_Q13_DeFideState)
    (hB : RespondeoBody M) :
    disputatio_nonbij_q9_a3 M ∧
    disputatio_nonbij_q10_a6 M ∧
    disputatio_nonbij_q10_a10 M ∧
    disputatio_nonbij_q10_a11 M :=
  ⟨(thm_II_II_q9_a3 M hB).2.2.2.2.2.2,
   (thm_II_II_q10_a6 M hB).2.2.2.2.2.2,
   (thm_II_II_q10_a10 M hB).2.2.2.2.2.2.2,
   (thm_II_II_q10_a11 M hB).2.2.2.2.2.2⟩

/-- Aggregate certificate tying all 26 article conclusions of `II_II_Q09_Q13_DeFide` together. -/
theorem thm_cluster_all_26 (M : II_II_Q09_Q13_DeFideState) (hB : RespondeoBody M) :
    M.scientiaEstDonumSpiritusSancti ∧
    M.scientiaDonumCircaResCreatasFormaliter ∧
    M.scientiaDonumPrincipaliterSpeculativa ∧
    M.tertiaBeatitudoLuctusRespondetScientiae ∧
    M.infidelitasPerOppositionemEstPeccatum ∧
    M.infidelitasInIntellectuUtSubiectoProximo ∧
    M.infidelitasGravissimaInterMoraliaExGenere ∧
    ¬ M.omnisActioInfidelisEstPeccatum ∧
    M.speciesInfidelitatisPerHabitudinemAdFidem .haeretici ∧
    M.infidelitasHaereticorumGravissimaSimpliciter ∧
    M.disputatioDeFideExDubitationeEstPeccatum ∧
    M.nonAcceptantesFidemNonCogendiAdCredendum ∧
    M.ecclesiaExcommunicatHaereticosEtApostatas ∧
    M.iusDivinumGratiaeNonTollitIusHumanum ∧
    M.ritusIudaeorumTolerandiPropterTestimonium ∧
    ¬ M.pueriInfideliumInvitisParentibusBaptizandi ∧
    M.haeresisEstSpeciesInfidelitatis ∧
    M.haeresisProprieCircaEaQuaeSuntFidei ∧
    M.haereticiPostAdmonitionemExcommunicandiEtTradendi ∧
    M.ecclesiaSemperAdmittitRedeuntesAdPaenitentiam ∧
    M.apostasiaPerfidiaeEstRecessusAFide ∧
    M.sententiaExcommunicationisAbsolvitSubditos ∧
    M.blasphemiaOrisOpponiturConfessioniFidei ∧
    M.blasphemiaExGenereEstPeccatumMortale ∧
    M.blasphemiaGravissimaSimpliciterQuoadObiectum ∧
    M.damnatiBlasphemantCordeEtPostResurrectionemOre :=
  ⟨(thm_II_II_q9_a1 M hB).2.1,
   (thm_II_II_q9_a2 M hB).1,
   (thm_II_II_q9_a3 M hB).1,
   (thm_II_II_q9_a4 M hB).2.1,
   (thm_II_II_q10_a1 M hB).1,
   (thm_II_II_q10_a2 M hB).2.1,
   (thm_II_II_q10_a3 M hB).1,
   (thm_II_II_q10_a4 M hB).1,
   (thm_II_II_q10_a5 M hB).2.2.1,
   (thm_II_II_q10_a6 M hB).2.2.1,
   (thm_II_II_q10_a7 M hB).1,
   (thm_II_II_q10_a8 M hB).1,
   (thm_II_II_q10_a9 M hB).2.1,
   (thm_II_II_q10_a10 M hB).2.2.1,
   (thm_II_II_q10_a11 M hB).2.2.2.1,
   (thm_II_II_q10_a12 M hB).2.1,
   (thm_II_II_q11_a1 M hB).1,
   (thm_II_II_q11_a2 M hB).1,
   (thm_II_II_q11_a3 M hB).2.1,
   (thm_II_II_q11_a4 M hB).2.1,
   (thm_II_II_q12_a1 M hB).1,
   (thm_II_II_q12_a2 M hB).2.1,
   (thm_II_II_q13_a1 M hB).2.2.2.1,
   (thm_II_II_q13_a2 M hB).1,
   (thm_II_II_q13_a3 M hB).1,
   (thm_II_II_q13_a4 M hB).2.1⟩

/-! ## Constructive Consistency & Non-Vacuity Witnesses -/

/-- Canonical constructive inhabitant of `II_II_Q09_Q13_DeFideState` over `defaultIP`. -/
private def canonicalWitness : II_II_Q09_Q13_DeFideState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun _ => False
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h
    supp_impl_poss := fun _ h => False.elim h
    conv_impl_poss := fun _ h => h
  }
  lexEcclesiastica := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun l => l = .blasphemia
  }
  relatioIurisPaterni := {
    ipsaResIusta := fun s => s = .iusNaturale ∨ s = .iusPaternum
    ratioIuris := fun l s => l.adBonumCommune ∧ (s = .iusNaturale ∨ s = .iusPaternum)
    species := fun s => s
    estAlteritas := fun s => s = .iusNaturale ∨ s = .iusPaternum
  }
  distSpeculativaEtPract := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  ontologiaDivina := {
    gradus := fun x =>
      match x with
      | .resDivinaeEtAeternae => .actusPurusDeus
      | .resCreataeEtHumanae => .substantiaCompositaRationalis
    esseIdemCumEssentia := fun x => x = .resDivinaeEtAeternae
    habetPotentiamPass := fun x => x = .resCreataeEtHumanae
    materiaPrima := fun _ => False
    formaSubstantialis := fun x => x = .resCreataeEtHumanae
    aptitudoAdSubiectum := fun _ => False
    inhaerentiaActualis := fun _ => False
    actusPurus_simplicitas := by
      intro x hx
      cases x with
      | resDivinaeEtAeternae => exact ⟨rfl, fun h => ObiectumScientiae.noConfusion h, fun h => h⟩
      | resCreataeEtHumanae => cases hx
    accidens_aptitudo := by
      intro x hx
      cases x <;> rcases hx with h | h <;> cases h
    inhaerens_actualis := by
      intro x hx
      cases x <;> cases hx
    species_sine_subiecto := by
      intro x hx
      cases x <;> cases hx
  }
  disputatioEdge := fun aid res obj mode =>
    (aid = ⟨"II-II.q9.a1"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise))) ∨
    (aid = ⟨"II-II.q9.a3"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj3 ∧ mode = .refutedPremise))) ∨
    (aid = ⟨"II-II.q10.a5"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise))) ∨
    (aid = ⟨"II-II.q10.a8"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise) ∨ (res = .res4 ∧ obj = .obj4 ∧ mode = .refutedPremise))) ∨
    (aid = ⟨"II-II.q10.a10"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ (obj = .obj1 ∨ obj = .obj2 ∨ obj = .obj3) ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = ⟨"II-II.q10.a12"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise) ∨ (res = .res4 ∧ obj = .obj4 ∧ mode = .refutedPremise) ∨ (res = .res5 ∧ obj = .obj5 ∧ mode = .refutedPremise))) ∨
    (aid = ⟨"II-II.q13.a2"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = ⟨"II-II.q13.a3"⟩ ∧ ((res = .res1 ∧ obj = .obj1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise))) ∨
    ((aid = ⟨"II-II.q9.a2"⟩ ∨ aid = ⟨"II-II.q9.a4"⟩ ∨ aid = ⟨"II-II.q10.a1"⟩ ∨ aid = ⟨"II-II.q10.a2"⟩ ∨ aid = ⟨"II-II.q10.a3"⟩ ∨ aid = ⟨"II-II.q10.a4"⟩ ∨ aid = ⟨"II-II.q10.a7"⟩ ∨ aid = ⟨"II-II.q10.a9"⟩ ∨ aid = ⟨"II-II.q11.a1"⟩ ∨ aid = ⟨"II-II.q11.a2"⟩ ∨ aid = ⟨"II-II.q11.a3"⟩ ∨ aid = ⟨"II-II.q11.a4"⟩ ∨ aid = ⟨"II-II.q12.a1"⟩ ∨ aid = ⟨"II-II.q12.a2"⟩ ∨ aid = ⟨"II-II.q13.a1"⟩ ∨ aid = ⟨"II-II.q13.a4"⟩) ∧
      ((res = .res1 ∧ obj = .obj1 ∧ mode = .refutedPremise) ∨ (res = .res2 ∧ obj = .obj2 ∧ mode = .refutedPremise) ∨ (res = .res3 ∧ obj = .obj3 ∧ mode = .refutedPremise)))
  directeRespondeo := fun aid obj =>
    (aid = ⟨"II-II.q9.a3"⟩ ∧ obj = .obj2) ∨
    ((aid = ⟨"II-II.q10.a6"⟩ ∨ aid = ⟨"II-II.q10.a11"⟩) ∧ (obj = .obj1 ∨ obj = .obj2 ∨ obj = .obj3))
  numObiectiones := fun aid =>
    if aid = ⟨"II-II.q10.a8"⟩ then 4
    else if aid = ⟨"II-II.q10.a12"⟩ then 5
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = ⟨"II-II.q9.a3"⟩ then 2
    else if aid = ⟨"II-II.q10.a6"⟩ ∨ aid = ⟨"II-II.q10.a11"⟩ then 0
    else if aid = ⟨"II-II.q10.a8"⟩ then 4
    else if aid = ⟨"II-II.q10.a12"⟩ then 5
    else 3
  estArticulusNonBijectivus := fun aid =>
    aid = ⟨"II-II.q9.a3"⟩ ∨ aid = ⟨"II-II.q10.a6"⟩ ∨
    aid = ⟨"II-II.q10.a10"⟩ ∨ aid = ⟨"II-II.q10.a11"⟩
  scientiaEstDonumSpiritusSancti := True
  scientiaDonumSimplexParticipatioIntuitusDivini := True
  scientiaDistinguendaAGratiaGratisData := {
    simpliciter := fun x => x = .resCreataeEtHumanae
    secundumQuid := fun r x => r = ratio_GratiaGratisData ∧ x = .resCreataeEtHumanae
  }
  donaOrdinanturAdVirtutesTheologicas := True
  scientiaDonumCircaResCreatasFormaliter := True
  sapientiaCircaResDivinasPerCausamAltissimam := True
  obiectumFormaleScientiaePraevaletMateriali := True
  scientiaEstDeDivinis := {
    simpliciter := fun _ => False
    secundumQuid := fun r x => r = ratio_MaterialiterPerCreaturas ∧ x = .resDivinaeEtAeternae
  }
  scientiaDonumPrincipaliterSpeculativa := True
  scientiaDonumSecundarioPractica := True
  scientiaDonumTantumPractica := False
  scientiaDonumPerGratiamNonErratInIustitia := True
  tertiaBeatitudoLuctusRespondetScientiae := True
  luctusMeritumConsolatioPraemium := True
  beatitudoLuctusSecundumSpeculationemTantum := False
  infidelitasPerOppositionemEstPeccatum := True
  infidelitasPuraNegatioEstPeccatum := False
  infidelitasPuraNegatioHabetRationemPoenae := True
  infidelitasExSuperbiaContraNaturamMentis := True
  infidelitasInIntellectuUtSubiectoProximo := True
  infidelitasInVoluntateUtPrimoMovente := True
  infidelitasInVoluntateUtSubiectoProximo := False
  infidelitasGravissimaInterMoraliaExGenere := True
  infidelitasGravissimaOmniCircumstantia := False
  fidelisPeccansInAliisGraviusPeccatCeterisParibus := True
  omnisActioInfidelisEstPeccatum := False
  infidelisSineGratiaNonMeretur := True
  infidelisPotestBonaConnaturaliaExRatione := True
  actioExInfidelitateEstPeccatum := True
  speciesInfidelitatisPerHabitudinemAdFidem := fun _ => True
  erroresMaterialesInfidelitatisInfiniti := True
  obiectumFormaleSpeciesExSententiaFalsa := True
  infidelitasPaganorumGravissimaSimpliciter := False
  infidelitasHaereticorumGravissimaSimpliciter := True
  qualGravitasInfidelitatis := {
    simpliciter := fun s => s = .haeretici
    secundumQuid := fun r s => r = .exParteMultitudinisErrorum ∧ s = .paganiSiveGentiles
  }
  disputatioDeFideExDubitationeEstPeccatum := True
  disputatioPublicaLicitProCondicione := fun c =>
    match c with
    | .instructiEtFirmi => True
    | .simplicesMolestati => True
    | .simplicesNonMolestati => False
  disputatioPublicaSemperProhibita := False
  nonAcceptantesFidemNonCogendiAdCredendum := True
  infidelesQuiNonSusceperuntCogendiAdCredendum := False
  nonAcceptantesCoercendiNeImpediantFidem := True
  haereticiEtApostataeCompellendiUtImpleantVotum := True
  ecclesiaNonExcommunicatQuiNonSusceperuntFidem := True
  ecclesiaExcommunicatHaereticosEtApostatas := True
  communicatioFideliumProFirmitateDistinguenda := True
  omnisCommunicatioCumInfidelibusIllicita := False
  novumDominiumInfideliumProhibendum := True
  iusDivinumGratiaeNonTollitIusHumanum := True
  iusDivinumTollitPerSeIusHumanum := False
  ecclesiaPotestTollereDominiumSubiectorum := True
  regimenHumanumImitaturDivinumInTolerando := True
  ritusIudaeorumTolerandiPropterTestimonium := True
  ritusAliorumTolerandiTantumAdVitandumMaiusMalum := True
  ritusInfideliumNulloModoTolerandi := False
  pueriInfideliumInvitisParentibusBaptizandi := False
  consuetudoEcclesiaeEtIusNaturaleProhibent := True
  postUsumRationisFiliusSuiIurisConsentit := True
  haeresisEstSpeciesInfidelitatis := True
  haeresisElectioDogmatisProprioArbitrio := True
  haeresisExProximoFineAdhaesioFalsaeSententiae := True
  haeresisEstSpeciesInfidelitatisPagani := False
  haeresisProprieCircaEaQuaeSuntFidei := True
  haeresisCircaGeometriamVelExtraFidem := False
  haeresisRequiritPertinaciamContraEcclesiam := True
  haereticiPostAdmonitionemExcommunicandiEtTradendi := True
  ecclesiaSineAdmonitioneStatimCondemnat := False
  ecclesiaSemperAdmittitRedeuntesAdPaenitentiam := True
  relapsiNonSeruanturAPoenaMortis := True
  relapsiEtiamAPaenitentiaExcluduntur := False
  apostasiaPerfidiaeEstRecessusAFide := True
  apostasiaPerfidiaeCircumstantiaAggravans := True
  apostasiaEstQuartaSpeciesDistincta := False
  apostasiaInoboedientiaeTollitFidemPerSe := False
  dominiumExIureGentiumNonTolliturPerSe := True
  sententiaExcommunicationisAbsolvitSubditos := True
  ecclesiaIudicatNonAcceptantesAdPoenamDominii := False
  subditiSemperOboediuntPrincipiExcommunicato := False
  blasphemiaDerogatDivinaeBonitati := True
  blasphemiaOrisOpponiturConfessioniFidei := True
  blasphemiaInSanctosNonRedundatInDeum := False
  blasphemiaExGenereEstPeccatumMortale := True
  blasphemiaExSubreptioneSineAdvertentiaVenialis := True
  blasphemiaCumAdvertentiaExcusaturAMortali := False
  blasphemiaGravissimaSimpliciterQuoadObiectum := True
  homicidiumGraviusQuoadEffectumNocendi := True
  blasphemiaPeiorQuamPeriurium := True
  qualGravitasBlasphemiae := {
    simpliciter := fun l => l = .blasphemia
    secundumQuid := fun r l => r = .secundumEffectumNocendi ∧ l = .homicidium
  }
  damnatiBlasphemantCordeEtPostResurrectionemOre := True
  blasphemiaDamnatorumEstDemeritoria := False
  blasphemiaDamnatorumPertinetAdPoenam := True

/-- Constructive consistency proof certifying `RespondeoBody` is jointly satisfiable without axioms or `PhysicalCosmology`. -/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q09_Q13_DeFideState, RespondeoBody M := by
  refine ⟨canonicalWitness, defaultIP_all_hold, ?_⟩
  simp [RespondeoBodyQ9, RespondeoBodyQ10, RespondeoBodyQ11, RespondeoBodyQ12, RespondeoBodyQ13,
        clause_q9_a1, clause_q9_a2, clause_q9_a3, clause_q9_a4,
        clause_q10_a1, clause_q10_a2, clause_q10_a3, clause_q10_a4,
        clause_q10_a5, clause_q10_a6, clause_q10_a7, clause_q10_a8,
        clause_q10_a9, clause_q10_a10, clause_q10_a11, clause_q10_a12,
        clause_q11_a1, clause_q11_a2, clause_q11_a3, clause_q11_a4,
        clause_q12_a1, clause_q12_a2,
        clause_q13_a1, clause_q13_a2, clause_q13_a3, clause_q13_a4,
        disputatio_3obj_refuted, disputatio_3obj_r1_dist, disputatio_3obj_r2_dist, disputatio_3obj_r3_dist,
        disputatio_4obj_refuted, disputatio_5obj_refuted,
        disputatio_nonbij_q9_a3, disputatio_nonbij_q10_a6,
        disputatio_nonbij_q10_a10, disputatio_nonbij_q10_a11,
        estLexVera, canonicalWitness]

/-- Non-vacuity witness proving representative counterfactual mutants cleanly violate `RespondeoBody`. -/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q09_Q13_DeFideState, M.infidelitasPuraNegatioEstPeccatum ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q09_Q13_DeFideState, M.pueriInfideliumInvitisParentibusBaptizandi ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q09_Q13_DeFideState, M.blasphemiaDamnatorumEstDemeritoria ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with infidelitasPuraNegatioEstPeccatum := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with pueriInfideliumInvitisParentibusBaptizandi := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with blasphemiaDamnatorumEstDemeritoria := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q10_a1 _ hB).2.1 trivial
  · intro hB
    exact (thm_II_II_q10_a12 _ hB).2.1 trivial
  · intro hB
    exact (thm_II_II_q13_a4 _ hB).2.2.1 trivial

end FormalSumma.Adjudicated.II_II_Q09_Q13_DeFide
