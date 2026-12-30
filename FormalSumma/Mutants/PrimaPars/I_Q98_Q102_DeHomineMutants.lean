import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q98_Q102_DeHomine

/-!
@provenance st_id="I.q98.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "PerSe", "Intentio", "Virtus", "Accidens", "Iustitia", "Simpliciter", "SecundumQuid", "Conveniens"]
@english_summary "Adversarial falsification suite for FormalSumma.Adjudicated.I_Q98_Q102_DeHomine (ST I, qq. 98-102). Independently defines six historical counter-positions and scholastic objection mutants (Gregory of Nyssa's angelic multiplication, Aristotelian defect-view of woman, traducianism and seminal grace, innate confirmation of infants, infant innatism/adult reason, and purely allegorical paradise), proving each both refuted by RespondeoBody and counterfeit-satisfiable."
-/

namespace FormalSumma.Mutants.I_Q98_Q102_DeHomineMutants

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q98_Q102_DeHomine
open FormalSumma.Models
open FormalSumma.Adjudicated.I_Q98_Q102_DeHomine

private def mutantModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

/-- Independent baseline `I_Q98_Q102_DeHomineState` grounded in `Ω₀` (`petrusViator`, `paulusViator`,
`omega0Ontologia`) used solely to construct counterfeit witnesses without importing the Model module. -/
private def counterBaseState : I_Q98_Q102_DeHomineState where
  ip := defaultIP
  U := EntitasUniversi
  onto := omega0Ontologia
  modalis := mutantModalis
  homoInInnocentia := EntitasUniversi.homo petrusViator
  infansInInnocentia := EntitasUniversi.homo paulusViator
  parensInInnocentia := EntitasUniversi.homo petrusViator
  angelus := EntitasUniversi.angelusMichael
  statusParentum := petrusViator.statusViae
  statusBeatorum := StatusViae.comprehensorBeatus
  hasDisputatioEdge := fun a e => e ∈ (disputatioOf a).edges
  hasDirectRespNode := fun a n => n ∈ (disputatioOf a).directResp
  disputatioCounts := fun a =>
    ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)
  graph_I_q100_a1 := disputatioOf .I_q100_a1
  target_q100_a1 := disputatioTarget_I_q100_a1
  directResp_q100_a1_satisfies := fun o => o = .obj3
  graph_I_q102_a3 := disputatioOf .I_q102_a3
  target_q102_a3 := disputatioTarget_I_q102_a3
  directResp_q102_a3_satisfies := fun _ => True
  graph_I_q102_a4 := disputatioOf .I_q102_a4
  target_q102_a4 := disputatioTarget_I_q102_a4
  directResp_q102_a4_satisfies := fun o => o = .obj2
  animaNaturaliterIncorruptibilis := True
  corpusNaturaliterCorruptibile := True
  corpusPraeservabilePerAnimam := True
  bonumSpecieiPerSeIntentum := True
  individuumPerSeIntentum := True
  generatioInInnocentia := True
  generatioExParteCorporis := True
  multiplicatioIndividuorumPerSeIntenta := True
  peccatumNecessariumAdMultiplicationem := False
  communitasPossessionisAbsqueDiscordia := True
  multiplicatioSineCoituUtAngeli := False
  quodEstNaturaleNonTolliturPerPeccatum := True
  generatioPerCoitumInInnocentia := True
  vitaAnimalisAntePeccatum := True
  mensSpiritualisUtAngelus := True
  corpusSpiritualePostResurrectionem := True
  virtusActivaInMare := True
  virtusPassivaInFemina := True
  deformitasImmoderataeConcupiscentiae := False
  inferioresViresSubiectaeRationi := True
  minorDelectatioSensibilis := False
  delectatioRegulataPerRationem := True
  integritasVirginalisSalva := True
  partusSineDolore := True
  supernaturaliaSolaFideTenentur := True
  sequiNaturamPraeterAuctoritatem := True
  generatumPrimoImperfectum := True
  divinaVirtutePossibilePerfectaVirtus := True
  perfectaSubiectioCorporisAdAnimam := True
  membrumRepugnatOrdinataeVoluntati := False
  virtusCorporeaeQual :=
    { simpliciter := fun _ => False
      secundumQuid := fun r x =>
        x = EntitasUniversi.homo paulusViator ∧ r = .adActusPueritiaeConvenientes }
  defectusPuerilisExGeneratione := True
  defectusSenilisAdCorruptionem := False
  complementumHumanaeNaturae := True
  diversitasSexusAdPerfectionemNaturae := True
  uterqueSexusGeneratus := True
  praeterIntentionem := fun o => o = .naturaParticularis
  feminaExDefectuVirtutisAutMateriae := False
  sexusSecundumVoluntatemGenerantis := True
  aequalisNumerusMariumEtFeminarum := True
  generatSimileSecundumSpeciem := True
  accidentiaSpecieiTransmittuntur := True
  accidentiaIndividualiaSemperTransm := False
  iustitiaOriginalisAccidensSpeciei := True
  causataExPrincipiisSpeciei := False
  donumDivinitusDatumTotiNaturae := True
  oppositaSuntUniusGeneris := True
  peccatumOriginalePeccatumNaturae := True
  pueriNatiCumIustitiaOriginali := True
  pueriNatiCumGratiaGratumFaciente := True
  radixIustitiaeSubiectioPerGratiam := True
  gratiaNaturalisPerSemen := False
  gratiaCollataCumAnimaRationali := True
  animaExTraduce := False
  executioActusIustitiaeStatimInInfante := False
  habitusIustitiaeInInfante := True
  pueriNatiConfirmatiInIustitia := False
  prolesPlusPerfectionisQuamParentes := False
  parentesGenerantesConfirmati := False
  confirmatioExVisioneDeiPerEssentiam := True
  nihilAmaturNisiSubRationeBoni := True
  cessaretVitaAnimalisEtGeneratio := True
  privilegiumSpecialePossibile := True
  necessitasPeccandiIrremediabilis := False
  liberumArbitriumVertibileAnteEtPost := fun x => x ≠ EntitasUniversi.angelusMichael
  animaNaturaliterTabulaRasa := True
  scientiaAcquiriturPerSensus := True
  animaUniturCorporiPropterOperationem := True
  pueriNatiInScientiaPerfecti := False
  scientiaAcquisitaAbsqueDifficultate := True
  adamScientiaAccidensIndividuale := True
  ignorantiaInPueris := False
  nescientiaInPueris := True
  plenaScientiaPrincipiorumIuris := True
  ususRationisDependetExSensitivis := True
  viresSensitivaeInOrganisCorporalibus := True
  ususRationisQual :=
    { simpliciter := fun _ => False
      secundumQuid := fun r x =>
        x = EntitasUniversi.homo paulusViator ∧ r = .conveniensStatuiInnocentiae }
  perfectiorUsusRationisQuamNunc := True
  aggravatioExCorruptibiliCorpore := False
  veritasHistoriaeFundamentum := True
  paradisusHabetSensum := fun _ => True
  paradisusSitusInOriente := True
  lignumVitaeMaterialeEtSpirituale := True
  incorruptibilitasExDispositioneCorporis := False
  visAnimaePraeservansACorruptione := True
  remediumContraCorruptionemInteriorem := True
  remediumContraCorruptionemExteriorem := True
  paradisusConveniensProStatuImmortal := True
  caelumEmpyreumNaturaleAngelis := True
  caelumEmpyreumHominiRationeBeatitud := True
  locusNaturalisSubstantiaeSpirituali := False
  animaliaIrrationaliaHabitabantParad := False
  paradisusFrustraPostPeccatum := False
  sensusOperandiParadisiHolds := fun _ => True
  operatioIucundaSineLabore := True
  custodiaContraInvasores := False
  paradisusOrdinaturAdBonumHominis := True
  homoOrdinaturAdBonumParadisi := False
  incorruptioExSupernaturaliDono := True
  incorruptioExNaturaHumana := False
  utGratiaeDeiImputaretur := True
  homoFactusExtraParadisum := True
  homoPosteaPositusInParadiso := True
  transferendusInCaelumPostVitamAnim := True
  mulierInParadisoPropterDignitatemSuam := False
  mulierInParadisoPropterDignitatemPrinc := True

/-! ## Mutant 1: Gregory of Nyssa — Angelic Multiplication Without Coition (`I.q98.a2`) -/

/-- Counter-position (`I.q98.a2`, Gregory of Nyssa): in the state of innocence, humanity would have
multiplied spiritually without coition like the angels, rather than through bodily generation. -/
def MUT_I_q98_a2_AngelicMultiplicationSineCoitu (M : I_Q98_Q102_DeHomineState) : Prop :=
  M.multiplicatioSineCoituUtAngeli ∧ ¬ M.generatioPerCoitumInInnocentia

theorem MUT_I_q98_a2_AngelicMultiplicationSineCoitu_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q98_a2_AngelicMultiplicationSineCoitu M := by
  intro M hB hMut
  obtain ⟨_, _, hQ98, _, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, hNoAng, _⟩ := hQ98
  exact hNoAng hMut.1

theorem MUT_I_q98_a2_AngelicMultiplicationSineCoitu_counterfeit_sat :
    ∃ M_counter, MUT_I_q98_a2_AngelicMultiplicationSineCoitu M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_Q98_Q102_DeHomineState :=
    { counterBaseState with
      multiplicatioSineCoituUtAngeli := True
      generatioPerCoitumInInnocentia := False }
  refine ⟨M_counter, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact MUT_I_q98_a2_AngelicMultiplicationSineCoitu_refuted M_counter hB ⟨trivial, id⟩

/-! ## Mutant 2: Objection — Woman Outside Universal Nature's Intention (`I.q99.a2`) -/

/-- Objection mutant (`I.q99.a2`, obj. 1): woman is outside the intention of universal nature and
arises solely from a defect of the active generative power or of matter. -/
def OBJ_I_q99_a2_FeminaPraeterIntentionemUniversalis (M : I_Q98_Q102_DeHomineState) : Prop :=
  M.praeterIntentionem .naturaUniversalis ∧ M.feminaExDefectuVirtutisAutMateriae

theorem OBJ_I_q99_a2_FeminaPraeterIntentionemUniversalis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_q99_a2_FeminaPraeterIntentionemUniversalis M := by
  intro M hB hMut
  obtain ⟨_, _, _, hQ99, _, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNotUniv, _⟩ := hQ99
  exact hNotUniv hMut.1

theorem OBJ_I_q99_a2_FeminaPraeterIntentionemUniversalis_counterfeit_sat :
    ∃ M_counter, OBJ_I_q99_a2_FeminaPraeterIntentionemUniversalis M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_Q98_Q102_DeHomineState :=
    { counterBaseState with
      praeterIntentionem := fun o => o = .naturaUniversalis
      feminaExDefectuVirtutisAutMateriae := True }
  refine ⟨M_counter, ⟨rfl, trivial⟩, ?_⟩
  intro hB
  exact OBJ_I_q99_a2_FeminaPraeterIntentionemUniversalis_refuted M_counter hB ⟨rfl, trivial⟩

/-! ## Mutant 3: Traducianism & Natural Seminal Transmission of Grace (`I.q100.a1`) -/

/-- Counter-position (`I.q100.a1`, obj. 2 / traducianism): the rational soul is transmitted
*ex traduce* from parents and sanctifying grace is passed naturally through bodily semen. -/
def MUT_I_q100_a1_TraducianismAndSeminalGrace (M : I_Q98_Q102_DeHomineState) : Prop :=
  M.animaExTraduce ∧ M.gratiaNaturalisPerSemen

theorem MUT_I_q100_a1_TraducianismAndSeminalGrace_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q100_a1_TraducianismAndSeminalGrace M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, hQ100, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hNoTrad, _⟩ := hQ100
  exact hNoTrad hMut.1

theorem MUT_I_q100_a1_TraducianismAndSeminalGrace_counterfeit_sat :
    ∃ M_counter, MUT_I_q100_a1_TraducianismAndSeminalGrace M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_Q98_Q102_DeHomineState :=
    { counterBaseState with
      animaExTraduce := True
      gratiaNaturalisPerSemen := True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact MUT_I_q100_a1_TraducianismAndSeminalGrace_refuted M_counter hB ⟨trivial, trivial⟩

/-! ## Mutant 4: Objection — Children Born Confirmed in Righteousness (`I.q100.a2`) -/

/-- Objection mutant (`I.q100.a2`, obj. 1–4): children in the state of innocence would have been
born confirmed in righteousness, possessing greater perfection than their *in via* parents. -/
def OBJ_I_q100_a2_PueriNatiConfirmati (M : I_Q98_Q102_DeHomineState) : Prop :=
  M.pueriNatiConfirmatiInIustitia ∧ M.prolesPlusPerfectionisQuamParentes

theorem OBJ_I_q100_a2_PueriNatiConfirmati_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_q100_a2_PueriNatiConfirmati M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, hQ100, _, _⟩ := hB
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNoConf, _⟩ := hQ100
  exact hNoConf hMut.1

theorem OBJ_I_q100_a2_PueriNatiConfirmati_counterfeit_sat :
    ∃ M_counter, OBJ_I_q100_a2_PueriNatiConfirmati M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_Q98_Q102_DeHomineState :=
    { counterBaseState with
      pueriNatiConfirmatiInIustitia := True
      prolesPlusPerfectionisQuamParentes := True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact OBJ_I_q100_a2_PueriNatiConfirmati_refuted M_counter hB ⟨trivial, trivial⟩

/-! ## Mutant 5: Infant Innatism & Unqualified Adult Use of Reason (`I.q101.a1`–`a2`) -/

/-- Counter-position (`I.q101.a1`–`a2`): infants in innocence would have been born with perfect
actual knowledge and full unqualified adult use of reason *simpliciter*. -/
def MUT_I_q101_a1_InfantInnatismAndAdultReason (M : I_Q98_Q102_DeHomineState) : Prop :=
  M.pueriNatiInScientiaPerfecti ∧ M.ususRationisQual.simpliciter M.infansInInnocentia

theorem MUT_I_q101_a1_InfantInnatismAndAdultReason_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q101_a1_InfantInnatismAndAdultReason M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, _, hQ101, _⟩ := hB
  obtain ⟨_, _, _, hNoPerf, _⟩ := hQ101
  exact hNoPerf hMut.1

theorem MUT_I_q101_a1_InfantInnatismAndAdultReason_counterfeit_sat :
    ∃ M_counter, MUT_I_q101_a1_InfantInnatismAndAdultReason M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_Q98_Q102_DeHomineState :=
    { counterBaseState with
      pueriNatiInScientiaPerfecti := True
      ususRationisQual :=
        { simpliciter := fun _ => True
          secundumQuid := fun r x =>
            x = EntitasUniversi.homo paulusViator ∧ r = .conveniensStatuiInnocentiae } }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact MUT_I_q101_a1_InfantInnatismAndAdultReason_refuted M_counter hB ⟨trivial, trivial⟩

/-! ## Mutant 6: Purely Allegorical Paradise & Natural Immortality (`I.q102.a1`, `I.q102.a4`) -/

/-- Counter-position (`I.q102.a1` / `I.q102.a4`): Scripture's account of earthly paradise lacks
literal historical foundation, and man's primitive incorruptibility belonged to human nature rather
than a supernatural gift. -/
def MUT_I_q102_a1_AllegoricalOnlyAndNaturalImmortality (M : I_Q98_Q102_DeHomineState) : Prop :=
  ¬ M.veritasHistoriaeFundamentum ∧ M.incorruptioExNaturaHumana

theorem MUT_I_q102_a1_AllegoricalOnlyAndNaturalImmortality_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q102_a1_AllegoricalOnlyAndNaturalImmortality M := by
  intro M hB hMut
  obtain ⟨_, _, _, _, _, _, hQ102⟩ := hB
  obtain ⟨hHist, _⟩ := hQ102
  exact hMut.1 hHist

theorem MUT_I_q102_a1_AllegoricalOnlyAndNaturalImmortality_counterfeit_sat :
    ∃ M_counter, MUT_I_q102_a1_AllegoricalOnlyAndNaturalImmortality M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_Q98_Q102_DeHomineState :=
    { counterBaseState with
      veritasHistoriaeFundamentum := False
      incorruptioExNaturaHumana := True }
  refine ⟨M_counter, ⟨id, trivial⟩, ?_⟩
  intro hB
  exact MUT_I_q102_a1_AllegoricalOnlyAndNaturalImmortality_refuted M_counter hB ⟨id, trivial⟩

end FormalSumma.Mutants.I_Q98_Q102_DeHomineMutants
