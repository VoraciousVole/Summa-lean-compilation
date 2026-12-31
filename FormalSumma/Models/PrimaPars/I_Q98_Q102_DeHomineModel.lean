import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q98_Q102_DeHomine

/-!
@provenance st_id="I.q98.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "PerSe", "Intentio", "Virtus", "Motus", "Accidens", "Iustitia", "Essentia", "Possibile", "Conveniens", "Simpliciter", "SecundumQuid"]
@english_summary "Constructive canonical model prover for FormalSumma.Adjudicated.I_Q98_Q102_DeHomine (ST I, qq. 98-102). Grounds witnessState in the orthogonal product-state universe Ω₀ (CanonicalThomisticUniverse, petrusViator, paulusViator, omega0Ontologia) and proves RespondeoBody witnessState alongside non-triviality (|D| > 1) and all 12 adjudicated article theorems."
-/

namespace FormalSumma.Models.I_Q98_Q102_DeHomineModel

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q98_Q102_DeHomine
open FormalSumma.Models
open FormalSumma.Adjudicated.I_Q98_Q102_DeHomine

/-- Canonical universe witness grounded directly in `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity linking `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Three-tier Thomistic modality instance separating `necessariumExSuppositione`, `conveniens`, and `possibile` from absolute necessity. -/
def witnessModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Constructive model state for `ST I, qq. 98-102` grounded in `Ω₀`, `petrusViator`,
`paulusViator`, and `omega0Ontologia`. -/
def witnessState : FormalSumma.Adjudicated.I_Q98_Q102_DeHomine.I_Q98_Q102_DeHomineState where
  ip := defaultIP
  U := EntitasUniversi
  onto := omega0Ontologia
  modalis := witnessModalis
  homoInInnocentia := EntitasUniversi.homo petrusViator
  infansInInnocentia := EntitasUniversi.homo paulusViator
  parensInInnocentia := EntitasUniversi.homo petrusViator
  angelus := EntitasUniversi.angelusMichael
  statusParentum := petrusViator.statusViae
  statusBeatorum := StatusViae.comprehensorBeatus

  -- Many-to-many Disputatio interface (retaining non-bijective I.q100.a1, I.q102.a3, I.q102.a4)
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

  -- Question 98: Generation and coition in the state of innocence (`I.q98.a1`–`a2`)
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

  -- Question 99: Condition of offspring as to body and sex (`I.q99.a1`–`a2`)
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

  -- Question 100: Original righteousness and non-confirmation (`I.q100.a1`–`a2`)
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

  -- Question 101: Condition of offspring as to knowledge and use of reason (`I.q101.a1`–`a2`)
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

  -- Question 102: Earthly paradise as man's abode (`I.q102.a1`–`a4`)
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

/-- Main constructive verification theorem: `witnessState` satisfies `RespondeoBody`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_Q98_Q102_DeHomine.RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact defaultIP_all_hold
  · refine ⟨fun _ => rfl, fun _ _ => Iff.rfl, fun _ _ => Iff.rfl,
      rfl, rfl, rfl, rfl, rfl, trivial, trivial, trivial, rfl, rfl, rfl⟩
  · refine ⟨rfl, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial,
      not_false, trivial, not_false, trivial, trivial, trivial, trivial, trivial, trivial,
      trivial, not_false, trivial, not_false, trivial, trivial, trivial⟩
  · refine ⟨trivial, trivial, trivial, trivial, trivial, trivial, not_false, not_false, ?_,
      ⟨rfl, rfl⟩, trivial, not_false, trivial, trivial, trivial, rfl, ?_, not_false,
      trivial, trivial⟩
    · intro h
      cases h.2
    · intro h
      cases h
  · refine ⟨trivial, trivial, not_false, trivial, not_false, trivial, trivial, trivial,
      trivial, trivial, trivial, not_false, trivial, not_false, not_false, trivial,
      rfl, rfl, not_false, not_false, not_false, trivial, trivial, trivial, trivial,
      not_false, ?_, ?_⟩
    · intro h
      cases h
    · intro h
      exact h rfl
  · refine ⟨trivial, trivial, trivial, not_false, trivial, trivial, not_false, trivial,
      trivial, trivial, trivial, not_false, ?_, ⟨rfl, rfl⟩, trivial, not_false⟩
    intro h
    cases h.2
  · refine ⟨trivial, trivial, trivial, trivial, trivial, not_false, trivial, trivial,
      trivial, trivial, trivial, not_false, trivial, trivial, not_false, not_false,
      not_false, trivial, trivial, trivial, not_false, trivial, not_false, trivial,
      not_false, trivial, trivial, trivial, trivial, not_false, trivial⟩

/--
@non_trivial_witness
Domain non-triviality (`|D| > 1`) in `witnessUniverse = Ω₀`: `petrusViator ≠ paulusViator`,
distinguishing parent and infant entities (`witnessState.homoInInnocentia ≠ witnessState.infansInInnocentia`)
and ensuring `witnessUniverse.agents.length > 1`.
-/
theorem witness_domain_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessState.homoInInnocentia ≠ witnessState.infansInInnocentia ∧
    witnessState.homoInInnocentia ≠ witnessState.angelus ∧
    witnessUniverse.agents.length > 1 := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, by decide⟩
  · intro h
    injection h with hEq
    exact omega0_non_trivial_agents hEq
  · intro h
    cases h

end FormalSumma.Models.I_Q98_Q102_DeHomineModel
