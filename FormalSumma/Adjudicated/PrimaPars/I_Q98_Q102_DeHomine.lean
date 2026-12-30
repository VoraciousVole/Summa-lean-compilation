import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q98_Q102_DeHomine

/-!
@provenance st_id="I.q98.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "PerSe", "Intentio", "Virtus", "Motus", "Accidens", "Iustitia", "Essentia", "Possibile", "Conveniens", "Simpliciter", "SecundumQuid"]
@english_summary "Adjudicated formalization of Summa Theologiae Prima Pars, Questions 98-102 (I_Q98_Q102_DeHomine, 12 articles): generation and coition in the state of innocence (q. 98, aa. 1-2), bodily strength and sex diversity of offspring (q. 99, aa. 1-2), transmission of original righteousness without confirmation (q. 100, aa. 1-2), developmental knowledge and use of reason in infants (q. 101, aa. 1-2), and the corporeal reality, fittingness, purpose, and entry into earthly paradise (q. 102, aa. 1-4). Integrates FormalSumma.Kernel and ImplicitPremisesI_Q98_Q102_DeHomine (IP-0981..IP-0985), explicitly encoding the 3 non-bijective Disputatio articles (I.q100.a1, I.q102.a3, I.q102.a4)."
-/

namespace FormalSumma.Adjudicated.I_Q98_Q102_DeHomine

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q98_Q102_DeHomine

/-! ## Auxiliary Structural, Domain & Disputatio Types -/

/-- Canonical identifiers for all 12 articles in cluster `I_Q98_Q102_DeHomine`. -/
inductive ArticulusCluster where
  | I_q98_a1
  | I_q98_a2
  | I_q99_a1
  | I_q99_a2
  | I_q100_a1
  | I_q100_a2
  | I_q101_a1
  | I_q101_a2
  | I_q102_a1
  | I_q102_a2
  | I_q102_a3
  | I_q102_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q98_a1  => ⟨"I.q98.a1"⟩
  | .I_q98_a2  => ⟨"I.q98.a2"⟩
  | .I_q99_a1  => ⟨"I.q99.a1"⟩
  | .I_q99_a2  => ⟨"I.q99.a2"⟩
  | .I_q100_a1 => ⟨"I.q100.a1"⟩
  | .I_q100_a2 => ⟨"I.q100.a2"⟩
  | .I_q101_a1 => ⟨"I.q101.a1"⟩
  | .I_q101_a2 => ⟨"I.q101.a2"⟩
  | .I_q102_a1 => ⟨"I.q102.a1"⟩
  | .I_q102_a2 => ⟨"I.q102.a2"⟩
  | .I_q102_a3 => ⟨"I.q102.a3"⟩
  | .I_q102_a4 => ⟨"I.q102.a4"⟩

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

/-! ### Explicit Finite Indices for Non-Bijective Disputatio Articles (`I.q100.a1`, `I.q102.a3`, `I.q102.a4`) -/

/-- Three-objection index for non-bijective article `I.q100.a1`. -/
inductive Obj_I_q100_a1 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Two-reply index for non-bijective article `I.q100.a1` (`OBJ_3` is answered via `DirectResp`). -/
inductive Res_I_q100_a1 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Canonical non-surjective *Disputatio* map for `I.q100.a1` (`DirectResp: OBJ_3`). -/
def disputatioTarget_I_q100_a1 : Res_I_q100_a1 → Obj_I_q100_a1
  | .res1 => .obj1
  | .res2 => .obj2

/-- Three-objection index for non-bijective article `I.q102.a3`. -/
inductive Obj_I_q102_a3 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Empty reply index for non-bijective article `I.q102.a3` (`0 RES`; all 3 objections via `DirectResp`). -/
inductive Res_I_q102_a3 where
  deriving DecidableEq, Repr

/-- Canonical vacuous reply-to-objection map for `I.q102.a3` (`DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatioTarget_I_q102_a3 : Res_I_q102_a3 → Obj_I_q102_a3 :=
  fun r => nomatch r

/-- Three-objection index for non-bijective article `I.q102.a4`. -/
inductive Obj_I_q102_a4 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Two-reply index for non-bijective article `I.q102.a4` (`RES_1->OBJ_1`, `RES_2->OBJ_3`, `DirectResp: OBJ_2`). -/
inductive Res_I_q102_a4 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Canonical non-surjective *Disputatio* map for `I.q102.a4` (`DirectResp: OBJ_2`). -/
def disputatioTarget_I_q102_a4 : Res_I_q102_a4 → Obj_I_q102_a4
  | .res1 => .obj1
  | .res2 => .obj3

/-- Exact packet-grounded *Disputatio* signature for all 12 articles in `I_Q98_Q102_DeHomine`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q98_a1 => ⟨.I_q98_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q98_a2 => ⟨.I_q98_a2, 4, 2, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩,
       ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_q99_a1 => ⟨.I_q99_a1, 4, 1, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩,
       ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_q99_a2 => ⟨.I_q99_a2, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q100_a1 => ⟨.I_q100_a1, 3, 1, 2, false,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩], [.obj 3]⟩
  | .I_q100_a2 => ⟨.I_q100_a2, 4, 1, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩,
       ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_q101_a1 => ⟨.I_q101_a1, 3, 1, 3, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩], []⟩
  | .I_q101_a2 => ⟨.I_q101_a2, 2, 1, 2, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩], []⟩
  | .I_q102_a1 => ⟨.I_q102_a1, 5, 1, 5, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩,
       ⟨4, .obj 4, .refutedPremise⟩,
       ⟨5, .obj 5, .distinguishedSecundumQuid⟩], []⟩
  | .I_q102_a2 => ⟨.I_q102_a2, 4, 1, 4, true,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 2, .refutedPremise⟩,
       ⟨3, .obj 3, .refutedPremise⟩,
       ⟨4, .obj 4, .refutedPremise⟩], []⟩
  | .I_q102_a3 => ⟨.I_q102_a3, 3, 1, 0, false,
      [], [.obj 1, .obj 2, .obj 3]⟩
  | .I_q102_a4 => ⟨.I_q102_a4, 3, 1, 2, false,
      [⟨1, .obj 1, .refutedPremise⟩,
       ⟨2, .obj 3, .refutedPremise⟩], [.obj 2]⟩

/-! ### Domain Qualification Respects & Taxonomies -/

/-- Qualification respects (`secundumQuid`) for bodily strength of infants (`I.q99.a1`). -/
inductive RespectusVirtutisCorporeae where
  | adQuoslibetActus
  | adActusPueritiaeConvenientes
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for infant use of reason (`I.q101.a2`). -/
inductive RespectusUsusRationis where
  | perfectusAetateAdulta
  | conveniensStatuiInnocentiae
  deriving DecidableEq, Repr

/-- Distinction between particular nature and universal nature in generation (`I.q99.a2 ad 1`). -/
inductive OrdoNaturaeGenerationis where
  | naturaParticularis
  | naturaUniversalis
  deriving DecidableEq, Repr

/-- Twofold sense of Scripture on earthly paradise (`I.q102.a1`): literal history vs. spiritual exposition. -/
inductive SensusParadisi where
  | historicusCorporalis
  | spiritualisExpositivus
  deriving DecidableEq, Repr

/-- Twofold interpretation of dressing and keeping paradise (`I.q102.a3`). -/
inductive SensusOperandiParadisi where
  | deusOperaturIustificandoEtCustodit
  | homoOperaturIucundeEtCustoditNeAmittat
  deriving DecidableEq, Repr

/-! ## Structural Non-Bijectivity Lemmas (`I.q100.a1`, `I.q102.a3`, `I.q102.a4`) -/

/-- The canonical reply-to-objection maps of `I.q100.a1`, `I.q102.a3`, and `I.q102.a4` are all
non-surjective (each leaves at least one objection to `DirectResp`), matching `bijective = false`. -/
theorem disputatio_non_bijective_witnesses :
    ¬ Function.Surjective disputatioTarget_I_q100_a1 ∧
    ¬ Function.Surjective disputatioTarget_I_q102_a3 ∧
    ¬ Function.Surjective disputatioTarget_I_q102_a4 ∧
    (disputatioOf .I_q100_a1).bijective = false ∧
    (disputatioOf .I_q102_a3).bijective = false ∧
    (disputatioOf .I_q102_a4).bijective = false ∧
    .obj 3 ∈ (disputatioOf .I_q100_a1).directResp ∧
    .obj 1 ∈ (disputatioOf .I_q102_a3).directResp ∧
    .obj 2 ∈ (disputatioOf .I_q102_a3).directResp ∧
    .obj 3 ∈ (disputatioOf .I_q102_a3).directResp ∧
    .obj 2 ∈ (disputatioOf .I_q102_a4).directResp := by
  refine ⟨?_, ?_, ?_, rfl, rfl, rfl, by simp [disputatioOf], by simp [disputatioOf],
    by simp [disputatioOf], by simp [disputatioOf], by simp [disputatioOf]⟩
  · intro hSurj
    obtain ⟨r, hr⟩ := hSurj .obj3
    cases r <;> cases hr
  · intro hSurj
    obtain ⟨r, _⟩ := hSurj .obj1
    nomatch r
  · intro hSurj
    obtain ⟨r, hr⟩ := hSurj .obj2
    cases r <;> cases hr

/-! ## Open Canonical State Record (`I_Q98_Q102_DeHomineState`) -/

/--
@provenance st_id="I.q98.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "PerSe", "Intentio", "Virtus", "Motus", "Accidens", "Iustitia", "Essentia", "Possibile", "Conveniens"]
@english_summary "Open canonical state record for ST I, qq. 98-102 (12 articles). All substantive doctrinal propositions are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ directly and flip individual fields for counterfeit-satisfiable mutants."
-/
structure I_Q98_Q102_DeHomineState where
  -- Explicit isolated Scholastic/Aristotelian/Patristic bridge premises (`IP-0981`..`IP-0985`)
  ip : ImplicitPremisesI_Q98_Q102_DeHomine

  -- Kernel backbones
  U                  : Type
  onto               : OntologiaPrima U
  modalis            : OrdoModalis
  homoInInnocentia   : U
  infansInInnocentia : U
  parensInInnocentia : U
  angelus            : U
  statusParentum     : StatusViae
  statusBeatorum     : StatusViae

  -- Many-to-many *Disputatio* interface (explicitly retaining non-bijective `I.q100.a1`, `I.q102.a3`, `I.q102.a4`)
  hasDisputatioEdge             : ArticulusCluster → ArcusResponsionis → Prop
  hasDirectRespNode             : ArticulusCluster → NodusDisputationis → Prop
  disputatioCounts              : ArticulusCluster → Nat × Nat × Nat
  graph_I_q100_a1               : DisputatioSignature
  target_q100_a1                : Res_I_q100_a1 → Obj_I_q100_a1
  directResp_q100_a1_satisfies  : Obj_I_q100_a1 → Prop
  graph_I_q102_a3               : DisputatioSignature
  target_q102_a3                : Res_I_q102_a3 → Obj_I_q102_a3
  directResp_q102_a3_satisfies  : Obj_I_q102_a3 → Prop
  graph_I_q102_a4               : DisputatioSignature
  target_q102_a4                : Res_I_q102_a4 → Obj_I_q102_a4
  directResp_q102_a4_satisfies  : Obj_I_q102_a4 → Prop

  -- Question 98: Generation and coition in the state of innocence (`I.q98.a1`–`a2`)
  animaNaturaliterIncorruptibilis        : Prop
  corpusNaturaliterCorruptibile          : Prop
  corpusPraeservabilePerAnimam           : Prop
  bonumSpecieiPerSeIntentum              : Prop
  individuumPerSeIntentum                : Prop
  generatioInInnocentia                  : Prop
  generatioExParteCorporis               : Prop
  multiplicatioIndividuorumPerSeIntenta  : Prop
  peccatumNecessariumAdMultiplicationem  : Prop
  communitasPossessionisAbsqueDiscordia  : Prop
  multiplicatioSineCoituUtAngeli         : Prop
  quodEstNaturaleNonTolliturPerPeccatum  : Prop
  generatioPerCoitumInInnocentia         : Prop
  vitaAnimalisAntePeccatum               : Prop
  mensSpiritualisUtAngelus               : Prop
  corpusSpiritualePostResurrectionem     : Prop
  virtusActivaInMare                     : Prop
  virtusPassivaInFemina                  : Prop
  deformitasImmoderataeConcupiscentiae   : Prop
  inferioresViresSubiectaeRationi        : Prop
  minorDelectatioSensibilis              : Prop
  delectatioRegulataPerRationem          : Prop
  integritasVirginalisSalva              : Prop
  partusSineDolore                       : Prop

  -- Question 99: Condition of offspring as to body and sex (`I.q99.a1`–`a2`)
  supernaturaliaSolaFideTenentur         : Prop
  sequiNaturamPraeterAuctoritatem        : Prop
  generatumPrimoImperfectum              : Prop
  divinaVirtutePossibilePerfectaVirtus   : Prop
  perfectaSubiectioCorporisAdAnimam      : Prop
  membrumRepugnatOrdinataeVoluntati      : Prop
  virtusCorporeaeQual                    : QualifiedPred U RespectusVirtutisCorporeae
  defectusPuerilisExGeneratione          : Prop
  defectusSenilisAdCorruptionem          : Prop
  complementumHumanaeNaturae             : Prop
  diversitasSexusAdPerfectionemNaturae   : Prop
  uterqueSexusGeneratus                  : Prop
  praeterIntentionem                     : OrdoNaturaeGenerationis → Prop
  feminaExDefectuVirtutisAutMateriae     : Prop
  sexusSecundumVoluntatemGenerantis      : Prop
  aequalisNumerusMariumEtFeminarum       : Prop

  -- Question 100: Original righteousness and non-confirmation (`I.q100.a1`–`a2`)
  generatSimileSecundumSpeciem           : Prop
  accidentiaSpecieiTransmittuntur        : Prop
  accidentiaIndividualiaSemperTransm     : Prop
  iustitiaOriginalisAccidensSpeciei      : Prop
  causataExPrincipiisSpeciei             : Prop
  donumDivinitusDatumTotiNaturae         : Prop
  oppositaSuntUniusGeneris               : Prop
  peccatumOriginalePeccatumNaturae       : Prop
  pueriNatiCumIustitiaOriginali          : Prop
  pueriNatiCumGratiaGratumFaciente       : Prop
  radixIustitiaeSubiectioPerGratiam      : Prop
  gratiaNaturalisPerSemen                : Prop
  gratiaCollataCumAnimaRationali         : Prop
  animaExTraduce                         : Prop
  executioActusIustitiaeStatimInInfante  : Prop
  habitusIustitiaeInInfante              : Prop
  pueriNatiConfirmatiInIustitia          : Prop
  prolesPlusPerfectionisQuamParentes     : Prop
  parentesGenerantesConfirmati           : Prop
  confirmatioExVisioneDeiPerEssentiam    : Prop
  nihilAmaturNisiSubRationeBoni          : Prop
  cessaretVitaAnimalisEtGeneratio        : Prop
  privilegiumSpecialePossibile           : Prop
  necessitasPeccandiIrremediabilis       : Prop
  liberumArbitriumVertibileAnteEtPost    : U → Prop

  -- Question 101: Condition of offspring as to knowledge and use of reason (`I.q101.a1`–`a2`)
  animaNaturaliterTabulaRasa             : Prop
  scientiaAcquiriturPerSensus            : Prop
  animaUniturCorporiPropterOperationem   : Prop
  pueriNatiInScientiaPerfecti            : Prop
  scientiaAcquisitaAbsqueDifficultate    : Prop
  adamScientiaAccidensIndividuale        : Prop
  ignorantiaInPueris                     : Prop
  nescientiaInPueris                     : Prop
  plenaScientiaPrincipiorumIuris         : Prop
  ususRationisDependetExSensitivis       : Prop
  viresSensitivaeInOrganisCorporalibus   : Prop
  ususRationisQual                       : QualifiedPred U RespectusUsusRationis
  perfectiorUsusRationisQuamNunc         : Prop
  aggravatioExCorruptibiliCorpore        : Prop

  -- Question 102: Earthly paradise as man's abode (`I.q102.a1`–`a4`)
  veritasHistoriaeFundamentum            : Prop
  paradisusHabetSensum                   : SensusParadisi → Prop
  paradisusSitusInOriente                : Prop
  lignumVitaeMaterialeEtSpirituale       : Prop
  incorruptibilitasExDispositioneCorporis : Prop
  visAnimaePraeservansACorruptione       : Prop
  remediumContraCorruptionemInteriorem   : Prop
  remediumContraCorruptionemExteriorem   : Prop
  paradisusConveniensProStatuImmortal    : Prop
  caelumEmpyreumNaturaleAngelis          : Prop
  caelumEmpyreumHominiRationeBeatitud    : Prop
  locusNaturalisSubstantiaeSpirituali    : Prop
  animaliaIrrationaliaHabitabantParad    : Prop
  paradisusFrustraPostPeccatum           : Prop
  sensusOperandiParadisiHolds            : SensusOperandiParadisi → Prop
  operatioIucundaSineLabore              : Prop
  custodiaContraInvasores                : Prop
  paradisusOrdinaturAdBonumHominis       : Prop
  homoOrdinaturAdBonumParadisi           : Prop
  incorruptioExSupernaturaliDono         : Prop
  incorruptioExNaturaHumana              : Prop
  utGratiaeDeiImputaretur                : Prop
  homoFactusExtraParadisum               : Prop
  homoPosteaPositusInParadiso            : Prop
  transferendusInCaelumPostVitamAnim     : Prop
  mulierInParadisoPropterDignitatemSuam  : Prop
  mulierInParadisoPropterDignitatemPrinc : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five isolated Scholastic/Aristotelian/Patristic bridge premises (`IP-0981`..`IP-0985`) are active. -/
def ImplicitPremisesActive (M : I_Q98_Q102_DeHomineState) : Prop :=
  M.ip.ip_0981_teleologia_naturae_et_generatio_ordinata ∧
  M.ip.ip_0982_regula_auctoritatis_et_ordo_generationis_sensibilis ∧
  M.ip.ip_0983_similitudo_speciei_et_transmissio_iustitiae_originalis ∧
  M.ip.ip_0984_aequalitas_causae_et_impeccabilitas_solius_visionis ∧
  M.ip.ip_0985_fundamentum_historicum_et_gratuitas_immortalitatis

/-- Many-to-many *Disputatio* soundness across all 12 articles, explicitly encoding non-bijective
`I.q100.a1`, `I.q102.a3`, and `I.q102.a4`. -/
def DisputatioWellFormed (M : I_Q98_Q102_DeHomineState) : Prop :=
  (∀ a : ArticulusCluster,
    M.disputatioCounts a = ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)) ∧
  (∀ a : ArticulusCluster, ∀ e : ArcusResponsionis,
    M.hasDisputatioEdge a e ↔ e ∈ (disputatioOf a).edges) ∧
  (∀ a : ArticulusCluster, ∀ n : NodusDisputationis,
    M.hasDirectRespNode a n ↔ n ∈ (disputatioOf a).directResp) ∧
  -- Non-bijective `I.q100.a1`: 3 OBJ, 1 SC, 2 RES, DirectResp: OBJ_3
  M.graph_I_q100_a1 = disputatioOf .I_q100_a1 ∧
  M.target_q100_a1 = disputatioTarget_I_q100_a1 ∧
  M.directResp_q100_a1_satisfies .obj3 ∧
  -- Non-bijective `I.q102.a3`: 3 OBJ, 1 SC, 0 RES, DirectResp: OBJ_1, OBJ_2, OBJ_3
  M.graph_I_q102_a3 = disputatioOf .I_q102_a3 ∧
  M.target_q102_a3 = disputatioTarget_I_q102_a3 ∧
  M.directResp_q102_a3_satisfies .obj1 ∧
  M.directResp_q102_a3_satisfies .obj2 ∧
  M.directResp_q102_a3_satisfies .obj3 ∧
  -- Non-bijective `I.q102.a4`: 3 OBJ, 1 SC, 2 RES (RES_2->OBJ_3), DirectResp: OBJ_2
  M.graph_I_q102_a4 = disputatioOf .I_q102_a4 ∧
  M.target_q102_a4 = disputatioTarget_I_q102_a4 ∧
  M.directResp_q102_a4_satisfies .obj2

/-- Core Thomistic doctrine for Question 98: generation and coition in the state of innocence (`I.q98.a1`–`a2`). -/
def CoreQ98_Generatio (M : I_Q98_Q102_DeHomineState) : Prop :=
  M.onto.gradus M.homoInInnocentia = GradusEntis.substantiaCompositaRationalis ∧
  M.animaNaturaliterIncorruptibilis ∧
  M.corpusNaturaliterCorruptibile ∧
  M.corpusPraeservabilePerAnimam ∧
  M.bonumSpecieiPerSeIntentum ∧
  M.individuumPerSeIntentum ∧
  M.generatioInInnocentia ∧
  M.generatioExParteCorporis ∧
  M.multiplicatioIndividuorumPerSeIntenta ∧
  ¬ M.peccatumNecessariumAdMultiplicationem ∧
  M.communitasPossessionisAbsqueDiscordia ∧
  ¬ M.multiplicatioSineCoituUtAngeli ∧
  M.quodEstNaturaleNonTolliturPerPeccatum ∧
  M.generatioPerCoitumInInnocentia ∧
  M.vitaAnimalisAntePeccatum ∧
  M.mensSpiritualisUtAngelus ∧
  M.corpusSpiritualePostResurrectionem ∧
  M.virtusActivaInMare ∧
  M.virtusPassivaInFemina ∧
  ¬ M.deformitasImmoderataeConcupiscentiae ∧
  M.inferioresViresSubiectaeRationi ∧
  ¬ M.minorDelectatioSensibilis ∧
  M.delectatioRegulataPerRationem ∧
  M.integritasVirginalisSalva ∧
  M.partusSineDolore

/-- Core Thomistic doctrine for Question 99: bodily strength and sex diversity of offspring (`I.q99.a1`–`a2`). -/
def CoreQ99_ConditioCorporis (M : I_Q98_Q102_DeHomineState) : Prop :=
  M.supernaturaliaSolaFideTenentur ∧
  M.sequiNaturamPraeterAuctoritatem ∧
  M.generatumPrimoImperfectum ∧
  M.divinaVirtutePossibilePerfectaVirtus ∧
  M.modalis.possibile M.divinaVirtutePossibilePerfectaVirtus ∧
  M.perfectaSubiectioCorporisAdAnimam ∧
  ¬ M.membrumRepugnatOrdinataeVoluntati ∧
  ¬ M.virtusCorporeaeQual.simpliciter M.infansInInnocentia ∧
  ¬ M.virtusCorporeaeQual.secundumQuid .adQuoslibetActus M.infansInInnocentia ∧
  M.virtusCorporeaeQual.secundumQuid .adActusPueritiaeConvenientes M.infansInInnocentia ∧
  M.defectusPuerilisExGeneratione ∧
  ¬ M.defectusSenilisAdCorruptionem ∧
  M.complementumHumanaeNaturae ∧
  M.diversitasSexusAdPerfectionemNaturae ∧
  M.uterqueSexusGeneratus ∧
  M.praeterIntentionem .naturaParticularis ∧
  ¬ M.praeterIntentionem .naturaUniversalis ∧
  ¬ M.feminaExDefectuVirtutisAutMateriae ∧
  M.sexusSecundumVoluntatemGenerantis ∧
  M.aequalisNumerusMariumEtFeminarum

/-- Core Thomistic doctrine for Question 100: original righteousness and non-confirmation (`I.q100.a1`–`a2`). -/
def CoreQ100_Iustitia (M : I_Q98_Q102_DeHomineState) : Prop :=
  M.generatSimileSecundumSpeciem ∧
  M.accidentiaSpecieiTransmittuntur ∧
  ¬ M.accidentiaIndividualiaSemperTransm ∧
  M.iustitiaOriginalisAccidensSpeciei ∧
  ¬ M.causataExPrincipiisSpeciei ∧
  M.donumDivinitusDatumTotiNaturae ∧
  M.oppositaSuntUniusGeneris ∧
  M.peccatumOriginalePeccatumNaturae ∧
  M.pueriNatiCumIustitiaOriginali ∧
  M.pueriNatiCumGratiaGratumFaciente ∧
  M.radixIustitiaeSubiectioPerGratiam ∧
  ¬ M.gratiaNaturalisPerSemen ∧
  M.gratiaCollataCumAnimaRationali ∧
  ¬ M.animaExTraduce ∧
  ¬ M.executioActusIustitiaeStatimInInfante ∧
  M.habitusIustitiaeInInfante ∧
  M.statusParentum = StatusViae.inVia ∧
  M.statusBeatorum = StatusViae.comprehensorBeatus ∧
  ¬ M.pueriNatiConfirmatiInIustitia ∧
  ¬ M.prolesPlusPerfectionisQuamParentes ∧
  ¬ M.parentesGenerantesConfirmati ∧
  M.confirmatioExVisioneDeiPerEssentiam ∧
  M.nihilAmaturNisiSubRationeBoni ∧
  M.cessaretVitaAnimalisEtGeneratio ∧
  M.privilegiumSpecialePossibile ∧
  ¬ M.necessitasPeccandiIrremediabilis ∧
  M.liberumArbitriumVertibileAnteEtPost M.homoInInnocentia ∧
  ¬ M.liberumArbitriumVertibileAnteEtPost M.angelus

/-- Core Thomistic doctrine for Question 101: infant knowledge and use of reason (`I.q101.a1`–`a2`). -/
def CoreQ101_Scientia (M : I_Q98_Q102_DeHomineState) : Prop :=
  M.animaNaturaliterTabulaRasa ∧
  M.scientiaAcquiriturPerSensus ∧
  M.animaUniturCorporiPropterOperationem ∧
  ¬ M.pueriNatiInScientiaPerfecti ∧
  M.scientiaAcquisitaAbsqueDifficultate ∧
  M.adamScientiaAccidensIndividuale ∧
  ¬ M.ignorantiaInPueris ∧
  M.nescientiaInPueris ∧
  M.plenaScientiaPrincipiorumIuris ∧
  M.ususRationisDependetExSensitivis ∧
  M.viresSensitivaeInOrganisCorporalibus ∧
  ¬ M.ususRationisQual.simpliciter M.infansInInnocentia ∧
  ¬ M.ususRationisQual.secundumQuid .perfectusAetateAdulta M.infansInInnocentia ∧
  M.ususRationisQual.secundumQuid .conveniensStatuiInnocentiae M.infansInInnocentia ∧
  M.perfectiorUsusRationisQuamNunc ∧
  ¬ M.aggravatioExCorruptibiliCorpore

/-- Core Thomistic doctrine for Question 102: earthly paradise (`I.q102.a1`–`a4`). -/
def CoreQ102_Paradisus (M : I_Q98_Q102_DeHomineState) : Prop :=
  M.veritasHistoriaeFundamentum ∧
  M.paradisusHabetSensum .historicusCorporalis ∧
  M.paradisusHabetSensum .spiritualisExpositivus ∧
  M.paradisusSitusInOriente ∧
  M.lignumVitaeMaterialeEtSpirituale ∧
  ¬ M.incorruptibilitasExDispositioneCorporis ∧
  M.visAnimaePraeservansACorruptione ∧
  M.remediumContraCorruptionemInteriorem ∧
  M.remediumContraCorruptionemExteriorem ∧
  M.paradisusConveniensProStatuImmortal ∧
  M.modalis.conveniens M.paradisusConveniensProStatuImmortal ∧
  ¬ M.modalis.necessariumAbsolute M.paradisusConveniensProStatuImmortal ∧
  M.caelumEmpyreumNaturaleAngelis ∧
  M.caelumEmpyreumHominiRationeBeatitud ∧
  ¬ M.locusNaturalisSubstantiaeSpirituali ∧
  ¬ M.animaliaIrrationaliaHabitabantParad ∧
  ¬ M.paradisusFrustraPostPeccatum ∧
  M.sensusOperandiParadisiHolds .deusOperaturIustificandoEtCustodit ∧
  M.sensusOperandiParadisiHolds .homoOperaturIucundeEtCustoditNeAmittat ∧
  M.operatioIucundaSineLabore ∧
  ¬ M.custodiaContraInvasores ∧
  M.paradisusOrdinaturAdBonumHominis ∧
  ¬ M.homoOrdinaturAdBonumParadisi ∧
  M.incorruptioExSupernaturaliDono ∧
  ¬ M.incorruptioExNaturaHumana ∧
  M.utGratiaeDeiImputaretur ∧
  M.homoFactusExtraParadisum ∧
  M.homoPosteaPositusInParadiso ∧
  M.transferendusInCaelumPostVitamAnim ∧
  ¬ M.mulierInParadisoPropterDignitatemSuam ∧
  M.mulierInParadisoPropterDignitatemPrinc

/-- Restrictive block-level *Respondeo* hypothesis conjoining explicit `IP-0981`..`IP-0985`,
many-to-many *Disputatio* soundness (including non-bijective `I.q100.a1`, `I.q102.a3`, `I.q102.a4`),
and all core doctrinal propositions of `ST I, qq. 98-102`. -/
def RespondeoBody (M : I_Q98_Q102_DeHomineState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ98_Generatio M ∧
  CoreQ99_ConditioCorporis M ∧
  CoreQ100_Iustitia M ∧
  CoreQ101_Scientia M ∧
  CoreQ102_Paradisus M

/-! ## Adjudicated Article Theorems (`I.q98.a1` .. `I.q102.a4`, 12 Articles) -/

/--
@provenance st_id="I.q98.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Esse", "PerSe", "Intentio"]
@english_summary "In the state of innocence there would have been generation for the multiplication of the human race: man stands midway between corruptible and incorruptible creatures (IP-0981), so generation befits his naturally corruptible (though soul-preserved) body while multiplication of immortal souls is per se intended by the Creator, with rightly ordered wills using possessions in common without strife."
-/
theorem thm_I_q98_a1 (M : I_Q98_Q102_DeHomineState) (hB : RespondeoBody M) :
    M.onto.gradus M.homoInInnocentia = GradusEntis.substantiaCompositaRationalis ∧
    M.onto.gradus M.homoInInnocentia ≠ GradusEntis.substantiaSeparataAngelus ∧
    M.onto.gradus M.homoInInnocentia ≠ GradusEntis.substantiaCorporeaBruta ∧
    M.animaNaturaliterIncorruptibilis ∧
    M.corpusNaturaliterCorruptibile ∧
    M.corpusPraeservabilePerAnimam ∧
    M.bonumSpecieiPerSeIntentum ∧
    M.individuumPerSeIntentum ∧
    M.generatioInInnocentia ∧
    M.generatioExParteCorporis ∧
    M.multiplicatioIndividuorumPerSeIntenta ∧
    ¬ M.peccatumNecessariumAdMultiplicationem ∧
    M.communitasPossessionisAbsqueDiscordia ∧
    M.ip.ip_0981_teleologia_naturae_et_generatio_ordinata ∧
    M.hasDisputatioEdge .I_q98_a1 ⟨1, .obj 1, .refutedPremise⟩ ∧
    M.hasDisputatioEdge .I_q98_a1 ⟨3, .obj 3, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, hQ98, _, _, _, _⟩ := hB
  obtain ⟨hGrad, hAnim, hCorp, hPraes, hSpec, hInd, hGen, hExCorp, hMult, hNoPecc, hComm, _⟩ := hQ98
  have ⟨hNeAng, hNeBrut⟩ := M.ip.bridge_IP_0981_gradus_hominis_medius hIP.1 M.onto M.homoInInnocentia hGrad
  have hEdge1 := (hDisp.2.1 .I_q98_a1 ⟨1, .obj 1, .refutedPremise⟩).2 (by simp [disputatioOf])
  have hEdge3 := (hDisp.2.1 .I_q98_a1 ⟨3, .obj 3, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hGrad, hNeAng, hNeBrut, hAnim, hCorp, hPraes, hSpec, hInd,
    hGen, hExCorp, hMult, hNoPecc, hComm, hIP.1, hEdge1, hEdge3⟩

/--
@provenance st_id="I.q98.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Virtus", "Natura"]
@english_summary "Refuting Gregory of Nyssa, generation in innocence would have occurred by coition: sin neither confers nor removes what is natural to man (IP-0981). Living an animal bodily life, human generation requires the active male and passive female virtus ordered by nature, yet free from immoderate concupiscence because lower powers were wholly subject to reason, leaving sensible delight regulated and virginal integrity intact."
-/
theorem thm_I_q98_a2 (M : I_Q98_Q102_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.multiplicatioSineCoituUtAngeli ∧
    M.quodEstNaturaleNonTolliturPerPeccatum ∧
    M.generatioPerCoitumInInnocentia ∧
    M.vitaAnimalisAntePeccatum ∧
    M.mensSpiritualisUtAngelus ∧
    M.corpusSpiritualePostResurrectionem ∧
    M.virtusActivaInMare ∧
    M.virtusPassivaInFemina ∧
    ¬ M.deformitasImmoderataeConcupiscentiae ∧
    M.inferioresViresSubiectaeRationi ∧
    ¬ M.minorDelectatioSensibilis ∧
    M.delectatioRegulataPerRationem ∧
    M.integritasVirginalisSalva ∧
    M.partusSineDolore ∧
    M.ip.ip_0981_teleologia_naturae_et_generatio_ordinata ∧
    M.disputatioCounts .I_q98_a2 = (4, 2, 4) := by
  obtain ⟨hIP, hDisp, hQ98, _, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _,
          hNoAng, hNat, hCoit, hAnim, hMens, hRes, hMas, hFem,
          hNoDef, hSubj, hNoMin, hReg, hVirg, hPart⟩ := hQ98
  have hCnt := hDisp.1 .I_q98_a2
  exact ⟨hNoAng, hNat, hCoit, hAnim, hMens, hRes, hMas, hFem,
    hNoDef, hSubj, hNoMin, hReg, hVirg, hPart, hIP.1, by simpa [disputatioOf] using hCnt⟩

/--
@provenance st_id="I.q99.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "Simpliciter", "SecundumQuid", "Possibile"]
@english_summary "Because truths above nature rest on divine authority alone, absent revelation we follow nature's order (IP-0982): every generated being proceeds from imperfect to perfect, so newborn infants in innocence lacked full bodily strength simpliciter for every act, yet through original rectitude (body subject to soul) possessed strength secundum quid for acts befitting infancy without senile corruption."
-/
theorem thm_I_q99_a1 (M : I_Q98_Q102_DeHomineState) (hB : RespondeoBody M) :
    M.supernaturaliaSolaFideTenentur ∧
    M.sequiNaturamPraeterAuctoritatem ∧
    M.generatumPrimoImperfectum ∧
    M.modalis.possibile M.divinaVirtutePossibilePerfectaVirtus ∧
    M.perfectaSubiectioCorporisAdAnimam ∧
    ¬ M.membrumRepugnatOrdinataeVoluntati ∧
    ¬ M.virtusCorporeaeQual.simpliciter M.infansInInnocentia ∧
    ¬ M.virtusCorporeaeQual.secundumQuid .adQuoslibetActus M.infansInInnocentia ∧
    M.virtusCorporeaeQual.secundumQuid .adActusPueritiaeConvenientes M.infansInInnocentia ∧
    M.defectusPuerilisExGeneratione ∧
    ¬ M.defectusSenilisAdCorruptionem ∧
    M.ip.ip_0982_regula_auctoritatis_et_ordo_generationis_sensibilis ∧
    M.hasDisputatioEdge .I_q99_a1 ⟨4, .obj 4, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, hQ99, _, _, _⟩ := hB
  obtain ⟨hFid, hSeq, hImp, _, hPoss, hSubj, hNoRep, hNotSimp, hNotAll, hSecInf, hPuer, hNoSen, _⟩ := hQ99
  have hDist := M.ip.bridge_IP_0982_perfectio_secundum_aetatem hIP.2.1
    M.virtusCorporeaeQual M.infansInInnocentia .adActusPueritiaeConvenientes hNotSimp hSecInf
  have hEdge4 := (hDisp.2.1 .I_q99_a1 ⟨4, .obj 4, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hFid, hSeq, hImp, hPoss, hSubj, hNoRep, hDist.1, hNotAll, hDist.2,
    hPuer, hNoSen, hIP.2.1, hEdge4⟩

/--
@provenance st_id="I.q99.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Intentio", "PerSe"]
@english_summary "Nothing belonging to the completeness of human nature would have been lacking in innocence: just as diverse grades perfect the universe, diversity of sex belongs to the perfection of human nature (IP-0981). Thus both males and females would have been born in equal numbers; woman is outside particular nature's intention only, never outside universal nature or from defect of active force."
-/
theorem thm_I_q99_a2 (M : I_Q98_Q102_DeHomineState) (hB : RespondeoBody M) :
    M.complementumHumanaeNaturae ∧
    M.diversitasSexusAdPerfectionemNaturae ∧
    M.uterqueSexusGeneratus ∧
    M.praeterIntentionem .naturaParticularis ∧
    ¬ M.praeterIntentionem .naturaUniversalis ∧
    ¬ M.feminaExDefectuVirtutisAutMateriae ∧
    M.sexusSecundumVoluntatemGenerantis ∧
    M.aequalisNumerusMariumEtFeminarum ∧
    M.ip.ip_0981_teleologia_naturae_et_generatio_ordinata ∧
    M.hasDisputatioEdge .I_q99_a2 ⟨1, .obj 1, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, hQ99, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _,
          hComp, hDiv, hUt, hPart, hUniv, hNoDef, hVol, hAeq⟩ := hQ99
  have hEdge1 := (hDisp.2.1 .I_q99_a2 ⟨1, .obj 1, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hComp, hDiv, hUt, hPart, hUniv, hNoDef, hVol, hAeq, hIP.1, hEdge1⟩

/--
@provenance st_id="I.q100.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Accidens", "Iustitia", "Esse"]
@english_summary "Man naturally begets a specific likeness, transmitting accidents pertaining to the specific nature rather than individual accidents (IP-0983). Because opposites belong to the same genus and original sin is a transmitted sin of nature, children in innocence would have been born with original righteousness and sanctifying grace—not transfused seminally, but infused by God concurrently with the rational soul. Explicit non-bijective Disputatio (2 RES, DirectResp:OBJ_3)."
-/
theorem thm_I_q100_a1 (M : I_Q98_Q102_DeHomineState) (hB : RespondeoBody M) :
    M.generatSimileSecundumSpeciem ∧
    M.accidentiaSpecieiTransmittuntur ∧
    ¬ M.accidentiaIndividualiaSemperTransm ∧
    M.iustitiaOriginalisAccidensSpeciei ∧
    ¬ M.causataExPrincipiisSpeciei ∧
    M.donumDivinitusDatumTotiNaturae ∧
    M.oppositaSuntUniusGeneris ∧
    M.peccatumOriginalePeccatumNaturae ∧
    M.pueriNatiCumIustitiaOriginali ∧
    M.pueriNatiCumGratiaGratumFaciente ∧
    M.radixIustitiaeSubiectioPerGratiam ∧
    ¬ M.gratiaNaturalisPerSemen ∧
    M.gratiaCollataCumAnimaRationali ∧
    ¬ M.animaExTraduce ∧
    ¬ M.executioActusIustitiaeStatimInInfante ∧
    M.habitusIustitiaeInInfante ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.ip.ip_0983_similitudo_speciei_et_transmissio_iustitiae_originalis ∧
    -- Explicit non-bijective Disputatio properties (`I.q100.a1`)
    M.graph_I_q100_a1.bijective = false ∧
    ¬ Function.Surjective M.target_q100_a1 ∧
    M.hasDirectRespNode .I_q100_a1 (.obj 3) ∧
    M.directResp_q100_a1_satisfies .obj3 := by
  obtain ⟨hIP, hDisp, _, _, hQ100, _, _⟩ := hB
  obtain ⟨hSim, hSpecTr, hNoInd, hAccSp, hNotPrinc, hDonum, hOpp, hPeccNat,
          hNatiIust, hNatiGrat, hRad, hNotSem, hColl, hNoTrad, hNoExec, hHab, _⟩ := hQ100
  have hCausal := (M.ip.bridge_IP_0983_accidens_naturae_speciei hIP.2.2.1).1
  obtain ⟨_, _, hDirNode, hG100, hT100, hS100, _⟩ := hDisp
  have hNonBij := disputatio_non_bijective_witnesses
  have hNotSurj : ¬ Function.Surjective M.target_q100_a1 := by
    simpa [hT100] using hNonBij.1
  have hBijFalse : M.graph_I_q100_a1.bijective = false := by
    rw [hG100]; exact hNonBij.2.2.2.1
  have hNode3 := (hDirNode .I_q100_a1 (.obj 3)).2 (by simp [disputatioOf])
  exact ⟨hSim, hSpecTr, hNoInd, hAccSp, hNotPrinc, hDonum, hOpp, hPeccNat,
    hNatiIust, hNatiGrat, hRad, hNotSem, hColl, hNoTrad, hNoExec, hHab,
    hCausal, hIP.2.2.1, hBijFalse, hNotSurj, hNode3, hS100⟩

/--
@provenance st_id="I.q100.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Iustitia", "Essentia", "Possibile"]
@english_summary "Children in innocence would not have been born confirmed in righteousness: offspring at birth cannot exceed parental perfection, and parents while begetting remain in via rather than beatified (IP-0984). Under the general law confirmation comes solely from the beatific vision of God's essence—which spiritualizes body and soul and ends animal generation—while unlike angels, human free-will remains changeable both before and after choice."
-/
theorem thm_I_q100_a2 (M : I_Q98_Q102_DeHomineState) (hB : RespondeoBody M) :
    M.statusParentum = StatusViae.inVia ∧
    M.statusBeatorum = StatusViae.comprehensorBeatus ∧
    M.statusParentum ≠ M.statusBeatorum ∧
    ¬ M.pueriNatiConfirmatiInIustitia ∧
    ¬ M.prolesPlusPerfectionisQuamParentes ∧
    ¬ M.parentesGenerantesConfirmati ∧
    M.confirmatioExVisioneDeiPerEssentiam ∧
    M.nihilAmaturNisiSubRationeBoni ∧
    M.cessaretVitaAnimalisEtGeneratio ∧
    M.privilegiumSpecialePossibile ∧
    ¬ M.necessitasPeccandiIrremediabilis ∧
    M.liberumArbitriumVertibileAnteEtPost M.homoInInnocentia ∧
    ¬ M.liberumArbitriumVertibileAnteEtPost M.angelus ∧
    M.ip.ip_0984_aequalitas_causae_et_impeccabilitas_solius_visionis ∧
    M.hasDisputatioEdge .I_q100_a2 ⟨4, .obj 4, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, hQ100, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
          hStPar, hStBeat, hNoConf, hNoPlus, hNoParConf, hVis, hSubBoni,
          hCess, hPriv, hNoIrrem, hVertH, hNotVertA⟩ := hQ100
  have hStatusNe : StatusViae.inVia ≠ StatusViae.comprehensorBeatus :=
    (M.ip.bridge_IP_0984_via_vs_comprehensor hIP.2.2.2.1).1
  have hParNeBeat : M.statusParentum ≠ M.statusBeatorum := by
    rw [hStPar, hStBeat]; exact hStatusNe
  have hEdge4 := (hDisp.2.1 .I_q100_a2 ⟨4, .obj 4, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hStPar, hStBeat, hParNeBeat, hNoConf, hNoPlus, hNoParConf, hVis, hSubBoni,
    hCess, hPriv, hNoIrrem, hVertH, hNotVertA, hIP.2.2.2.1, hEdge4⟩

/--
@provenance st_id="I.q101.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Accidens", "Iustitia"]
@english_summary "Following the ordinary course of nature where revelation is silent (IP-0982), the human soul is naturally a blank tablet acquiring knowledge through the senses, so children in innocence would not have been born with perfect knowledge—Adam's fullness being an individual accident (IP-0983)—but would have acquired knowledge effortlessly without culpable ignorance, possessing only blameless nescience alongside universal principles of right."
-/
theorem thm_I_q101_a1 (M : I_Q98_Q102_DeHomineState) (hB : RespondeoBody M) :
    M.animaNaturaliterTabulaRasa ∧
    M.scientiaAcquiriturPerSensus ∧
    M.animaUniturCorporiPropterOperationem ∧
    ¬ M.pueriNatiInScientiaPerfecti ∧
    M.scientiaAcquisitaAbsqueDifficultate ∧
    M.adamScientiaAccidensIndividuale ∧
    ¬ M.ignorantiaInPueris ∧
    M.nescientiaInPueris ∧
    M.plenaScientiaPrincipiorumIuris ∧
    M.ip.ip_0982_regula_auctoritatis_et_ordo_generationis_sensibilis ∧
    M.ip.ip_0983_similitudo_speciei_et_transmissio_iustitiae_originalis ∧
    M.hasDisputatioEdge .I_q101_a1 ⟨2, .obj 2, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, hQ101, _⟩ := hB
  obtain ⟨hTab, hSens, hUn, hNoPerf, hAcq, hAdam, hNoIgn, hNesc, hPrinc, _⟩ := hQ101
  have hEdge2 := (hDisp.2.1 .I_q101_a1 ⟨2, .obj 2, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hTab, hSens, hUn, hNoPerf, hAcq, hAdam, hNoIgn, hNesc, hPrinc,
    hIP.2.1, hIP.2.2.1, hEdge2⟩

/--
@provenance st_id="I.q101.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Because the use of reason depends on sensitive powers seated in corporeal organs and generated nature proceeds from imperfect to perfect (IP-0982), infants in innocence lacked the adult perfection of reason simpliciter, yet enjoyed a more perfect use of reason secundum quid than now in matters suited to their state, unburdened by bodily corruption."
-/
theorem thm_I_q101_a2 (M : I_Q98_Q102_DeHomineState) (hB : RespondeoBody M) :
    M.ususRationisDependetExSensitivis ∧
    M.viresSensitivaeInOrganisCorporalibus ∧
    ¬ M.ususRationisQual.simpliciter M.infansInInnocentia ∧
    ¬ M.ususRationisQual.secundumQuid .perfectusAetateAdulta M.infansInInnocentia ∧
    M.ususRationisQual.secundumQuid .conveniensStatuiInnocentiae M.infansInInnocentia ∧
    M.perfectiorUsusRationisQuamNunc ∧
    ¬ M.aggravatioExCorruptibiliCorpore ∧
    M.ip.ip_0982_regula_auctoritatis_et_ordo_generationis_sensibilis ∧
    M.disputatioCounts .I_q101_a2 = (2, 1, 2) := by
  obtain ⟨hIP, hDisp, _, _, _, hQ101, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _,
          hDep, hOrg, hNotSimp, hNotAdult, hSecConv, hPerfQuam, hNoAggr⟩ := hQ101
  have hDist := M.ip.bridge_IP_0982_perfectio_secundum_aetatem hIP.2.1
    M.ususRationisQual M.infansInInnocentia .conveniensStatuiInnocentiae hNotSimp hSecConv
  have hCnt := hDisp.1 .I_q101_a2
  exact ⟨hDep, hOrg, hDist.1, hNotAdult, hDist.2, hPerfQuam, hNoAggr, hIP.2.1,
    by simpa [disputatioOf] using hCnt⟩

/--
@provenance st_id="I.q102.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Simpliciter", "SecundumQuid"]
@english_summary "Whenever Scripture narrates events historically, literal historical truth is the foundation upon which spiritual expositions rest (IP-0985). Thus earthly paradise was a real corporeal place situated fittingly in the east—as well as bearing spiritual signification—with material trees of life and of knowledge also carrying spiritual meaning."
-/
theorem thm_I_q102_a1 (M : I_Q98_Q102_DeHomineState) (hB : RespondeoBody M) :
    M.veritasHistoriaeFundamentum ∧
    M.paradisusHabetSensum .historicusCorporalis ∧
    M.paradisusHabetSensum .spiritualisExpositivus ∧
    M.paradisusSitusInOriente ∧
    M.lignumVitaeMaterialeEtSpirituale ∧
    M.ip.ip_0985_fundamentum_historicum_et_gratuitas_immortalitatis ∧
    M.hasDisputatioEdge .I_q102_a1 ⟨5, .obj 5, .distinguishedSecundumQuid⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ102⟩ := hB
  obtain ⟨hHist, hCorp, hSpir, hOr, hLig, _⟩ := hQ102
  have hEdge5 := (hDisp.2.1 .I_q102_a1 ⟨5, .obj 5, .distinguishedSecundumQuid⟩).2 (by simp [disputatioOf])
  exact ⟨hHist, hCorp, hSpir, hOr, hLig, hIP.2.2.2.2, hEdge5⟩

/--
@provenance st_id="I.q102.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Possibile", "Esse"]
@english_summary "Man was incorruptible not by bodily disposition but by a power in the soul preserving the body; paradise was fitting (conveniens, though not absolutely necessary, IP-0985) as man's abode for primitive immortality by supplying food against internal decay and an equable atmosphere against external decay, whereas the empyrean heaven fits angels naturally and man only in final beatitude."
-/
theorem thm_I_q102_a2 (M : I_Q98_Q102_DeHomineState) (hB : RespondeoBody M) :
    ¬ M.incorruptibilitasExDispositioneCorporis ∧
    M.visAnimaePraeservansACorruptione ∧
    M.remediumContraCorruptionemInteriorem ∧
    M.remediumContraCorruptionemExteriorem ∧
    M.paradisusConveniensProStatuImmortal ∧
    M.modalis.conveniens M.paradisusConveniensProStatuImmortal ∧
    M.modalis.possibile M.paradisusConveniensProStatuImmortal ∧
    ¬ M.modalis.necessariumAbsolute M.paradisusConveniensProStatuImmortal ∧
    M.caelumEmpyreumNaturaleAngelis ∧
    M.caelumEmpyreumHominiRationeBeatitud ∧
    ¬ M.locusNaturalisSubstantiaeSpirituali ∧
    ¬ M.animaliaIrrationaliaHabitabantParad ∧
    ¬ M.paradisusFrustraPostPeccatum ∧
    M.ip.ip_0985_fundamentum_historicum_et_gratuitas_immortalitatis ∧
    M.hasDisputatioEdge .I_q102_a2 ⟨4, .obj 4, .refutedPremise⟩ := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ102⟩ := hB
  obtain ⟨_, _, _, _, _, hNoDisp, hVis, hInt, hExt, hParConv, hModConv, hNotNec,
          hEmpAng, hEmpHom, hNoLocNat, hNoIrr, hNoFrust, _⟩ := hQ102
  have hModPoss := M.modalis.conv_impl_poss M.paradisusConveniensProStatuImmortal hModConv
  have hEdge4 := (hDisp.2.1 .I_q102_a2 ⟨4, .obj 4, .refutedPremise⟩).2 (by simp [disputatioOf])
  exact ⟨hNoDisp, hVis, hInt, hExt, hParConv, hModConv, hModPoss, hNotNec,
    hEmpAng, hEmpHom, hNoLocNat, hNoIrr, hNoFrust, hIP.2.2.2.2, hEdge4⟩

/--
@provenance st_id="I.q102.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "Conveniens"]
@english_summary "Following Augustine's twofold sense, man was placed in paradise both that God might work in man by justifying and keeping him from evil, and that man might pleasantly dress paradise without toil and keep it for himself lest he lose it by sin (not against violent invaders); thus paradise is ordered to man's good and not conversely (IP-0985). Explicit non-bijective Disputatio (0 RES, DirectResp:OBJ_1,OBJ_2,OBJ_3)."
-/
theorem thm_I_q102_a3 (M : I_Q98_Q102_DeHomineState) (hB : RespondeoBody M) :
    M.sensusOperandiParadisiHolds .deusOperaturIustificandoEtCustodit ∧
    M.sensusOperandiParadisiHolds .homoOperaturIucundeEtCustoditNeAmittat ∧
    M.operatioIucundaSineLabore ∧
    ¬ M.custodiaContraInvasores ∧
    M.paradisusOrdinaturAdBonumHominis ∧
    ¬ M.homoOrdinaturAdBonumParadisi ∧
    M.ip.ip_0985_fundamentum_historicum_et_gratuitas_immortalitatis ∧
    -- Explicit non-bijective Disputatio properties (`I.q102.a3`: 0 RES, all 3 OBJ via DirectResp)
    M.graph_I_q102_a3.bijective = false ∧
    M.graph_I_q102_a3.numRes = 0 ∧
    ¬ Function.Surjective M.target_q102_a3 ∧
    M.hasDirectRespNode .I_q102_a3 (.obj 1) ∧
    M.hasDirectRespNode .I_q102_a3 (.obj 2) ∧
    M.hasDirectRespNode .I_q102_a3 (.obj 3) ∧
    M.directResp_q102_a3_satisfies .obj1 ∧
    M.directResp_q102_a3_satisfies .obj2 ∧
    M.directResp_q102_a3_satisfies .obj3 := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ102⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
          hS1, hS2, hIuc, hNoInv, hParBon, hNotHomBon, _⟩ := hQ102
  obtain ⟨_, _, hDirNode, _, _, _, hG102_3, hT102_3, hS102_3_1, hS102_3_2, hS102_3_3, _⟩ := hDisp
  have hNonBij := disputatio_non_bijective_witnesses
  have hBijFalse : M.graph_I_q102_a3.bijective = false := by
    rw [hG102_3]; exact hNonBij.2.2.2.2.1
  have hNumResZero : M.graph_I_q102_a3.numRes = 0 := by
    rw [hG102_3]; rfl
  have hNotSurj : ¬ Function.Surjective M.target_q102_a3 := by
    simpa [hT102_3] using hNonBij.2.1
  have hNode1 := (hDirNode .I_q102_a3 (.obj 1)).2 (by simp [disputatioOf])
  have hNode2 := (hDirNode .I_q102_a3 (.obj 2)).2 (by simp [disputatioOf])
  have hNode3 := (hDirNode .I_q102_a3 (.obj 3)).2 (by simp [disputatioOf])
  exact ⟨hS1, hS2, hIuc, hNoInv, hParBon, hNotHomBon, hIP.2.2.2.2,
    hBijFalse, hNumResZero, hNotSurj, hNode1, hNode2, hNode3,
    hS102_3_1, hS102_3_2, hS102_3_3⟩

/--
@provenance st_id="I.q102.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Conveniens"]
@english_summary "Because primitive incorruptibility belonged to man by supernatural gift rather than nature, God formed man outside paradise and afterwards placed him there so immortality might be attributed to divine grace prior to heavenly translation (IP-0985), whereas woman was formed inside paradise from the dignity of her principle (Adam). Explicit non-bijective Disputatio (2 RES: RES_1->OBJ_1, RES_2->OBJ_3; DirectResp:OBJ_2)."
-/
theorem thm_I_q102_a4 (M : I_Q98_Q102_DeHomineState) (hB : RespondeoBody M) :
    M.incorruptioExSupernaturaliDono ∧
    ¬ M.incorruptioExNaturaHumana ∧
    M.utGratiaeDeiImputaretur ∧
    M.homoFactusExtraParadisum ∧
    M.homoPosteaPositusInParadiso ∧
    M.transferendusInCaelumPostVitamAnim ∧
    ¬ M.mulierInParadisoPropterDignitatemSuam ∧
    M.mulierInParadisoPropterDignitatemPrinc ∧
    M.ip.ip_0985_fundamentum_historicum_et_gratuitas_immortalitatis ∧
    -- Explicit non-bijective Disputatio properties (`I.q102.a4`: `RES_2->OBJ_3`, `DirectResp:OBJ_2`)
    M.graph_I_q102_a4.bijective = false ∧
    ¬ Function.Surjective M.target_q102_a4 ∧
    M.target_q102_a4 .res2 = .obj3 ∧
    M.hasDisputatioEdge .I_q102_a4 ⟨2, .obj 3, .refutedPremise⟩ ∧
    M.hasDirectRespNode .I_q102_a4 (.obj 2) ∧
    M.directResp_q102_a4_satisfies .obj2 := by
  obtain ⟨hIP, hDisp, _, _, _, _, hQ102⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
          hSupDon, hNotNat, hImpGrat, hExtPar, hPostPar, hTransf, hNoMulSuam, hMulPrinc⟩ := hQ102
  obtain ⟨_, hEdge, hDirNode, _, _, _, _, _, _, _, _, hG102_4, hT102_4, hS102_4⟩ := hDisp
  have hNonBij := disputatio_non_bijective_witnesses
  have hBijFalse : M.graph_I_q102_a4.bijective = false := by
    rw [hG102_4]; exact hNonBij.2.2.2.2.2.1
  have hNotSurj : ¬ Function.Surjective M.target_q102_a4 := by
    simpa [hT102_4] using hNonBij.2.2.1
  have hRes2Obj3 : M.target_q102_a4 .res2 = .obj3 := by
    rw [hT102_4]; rfl
  have hEdge2 := (hEdge .I_q102_a4 ⟨2, .obj 3, .refutedPremise⟩).2 (by simp [disputatioOf])
  have hNode2 := (hDirNode .I_q102_a4 (.obj 2)).2 (by simp [disputatioOf])
  exact ⟨hSupDon, hNotNat, hImpGrat, hExtPar, hPostPar, hTransf, hNoMulSuam, hMulPrinc,
    hIP.2.2.2.2, hBijFalse, hNotSurj, hRes2Obj3, hEdge2, hNode2, hS102_4⟩

/-- Physics-invariance witness confirming that the core anthropological and paradisal doctrines of
`ST I, qq. 98-102` stand whether 13th-century elemental/celestial hypotheses (`IP-PHYS-0981`) hold under
`AristotelianPtolemaicCosmology` or fail under `ModernDetachedCosmology`. -/
theorem thm_I_q98_q102_phys_invariant (M : I_Q98_Q102_DeHomineState) (hB : RespondeoBody M) :
    (M.generatioInInnocentia ∧
     M.uterqueSexusGeneratus ∧
     M.pueriNatiCumIustitiaOriginali ∧
     ¬ M.pueriNatiConfirmatiInIustitia ∧
     ¬ M.pueriNatiInScientiaPerfecti ∧
     M.veritasHistoriaeFundamentum ∧
     M.homoFactusExtraParadisum) ∧
    @PhysicalCosmologyPremisesI_Q98_Q102_DeHomine.ip_phys_0981_cosmologia_elementalis_et_caelestis
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q98_Q102_DeHomine.ip_phys_0981_cosmologia_elementalis_et_caelestis
      ModernDetachedCosmology detachedPhysIP := by
  obtain ⟨_, _, hQ98, hQ99, hQ100, hQ101, hQ102⟩ := hB
  obtain ⟨_, _, _, _, _, _, hGen, _⟩ := hQ98
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hUt, _⟩ := hQ99
  obtain ⟨_, _, _, _, _, _, _, _, hIust, _, _, _, _, _, _, _, _, _, hNoConf, _⟩ := hQ100
  obtain ⟨_, _, _, hNoSci, _⟩ := hQ101
  obtain ⟨hHist, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hExtPar, _⟩ := hQ102
  exact ⟨⟨hGen, hUt, hIust, hNoConf, hNoSci, hHist, hExtPar⟩,
    ip_phys_0981_cosmology_sensitive.1, ip_phys_0981_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.I_Q98_Q102_DeHomine
