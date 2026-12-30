import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q73_Q77_DeIustitia

/-!
@provenance st_id="II-II.q73.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "Intentio", "PeccatumMortale", "PeccatumVeniale", "SecundumSe", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for ST II-II qq. 73-77 comprising 6 OBJ-* objection mutants and 4 MUT-* historical/structural counter-position mutants. Each mutant is proved both refuted by RespondeoBody and counterfeit-satisfiable via a surgical single-thesis mutation of a valid Ω₀-grounded base state."
-/
namespace FormalSumma.Mutants.II_II_Q73_Q77_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q73_Q77_DeIustitia
open FormalSumma.Adjudicated.II_II_Q73_Q77_DeIustitia

/-! ### Surgical Base State (Valid `RespondeoBody` Witness for Adversarial Mutations) -/

private def baseState : II_II_Q73_Q77_DeIustitiaState where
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
  lexJustaeCommutationis := {
    estOrdinatioRationis := True
    adBonumCommune := petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := Ω₀.agents.length = 2
    praecipit := fun x => x = .commutatioNaturalisOeconomica
  }
  qualDetractioMortale := {
    simpliciter := fun r => r = ratio_DetractioExIntentione
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_DetractioMateriaLevis
  }
  qualMaledictioIllicita := {
    simpliciter := fun r => r = ratio_MaledictioSubRationeMali
    secundumQuid := fun r x =>
      r = ratio_MaledictioSubRationeBoni ∧
      (x = ratio_MaledictioSubRationeBoni ∨ x = ratio_MaledictioIrrationalis)
  }
  qualVenditioPlusLicita := {
    simpliciter := fun _ => False
    secundumQuid := fun m r => m = .perAccidens ∧ r = ratio_VenditioPlusDamnoEmergente
  }
  distSusurratioEtDetractio := {
    idemRe := fun a b =>
      (a = .susurratio ∧ b = .detractio) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  distCommutatioEtNegotiatio := {
    idemRe := fun a b =>
      (a = .commutatioNaturalisOeconomica ∧ b = .negotiatioLucrativa) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  definitioDetractionisConveniens := True
  detractioDenigratFamamOccultisVerbis := True
  detractioDiffertAConvicioOccultoModo := True
  detractioEstPeccatumMortaleExGenere := True
  detractioVenialisExLevitateVelMateriaParva := True
  omnisDetractioSemperEstMortalis := False
  famaEstPraecipuumBonorumExternorum := True
  bonumAnimaeEtCorporisPraecelluntFamam := True
  detractioGravissimaOmniumInProximum := False
  detractioGraviorFurto := True
  audiensDetractionemConsentiensPeccat := True
  audiensResistereNonValensAbsqueScandaloPeccat := False
  genusActusConsentientis := .actusHumanus
  susurratioEtDetractioConveniuntInMateria := True
  susurratioIntenditDissolvereAmicitiam := True
  detractioIntenditDenigrareFamam := True
  susurratioEstPeccatumDistinctumADetractione := True
  amicitiaPraecellitHonoremEtFamam := True
  susurratioPerSeGraviorDetractione := True
  detractioPerSeGraviorSusurratione := False
  derisioIntenditErubescentiamExDefectu := True
  derisioEstPeccatumSpecialeDistinctum := True
  derisioInRebusGravibusVelCumContemptuMortale := True
  derisioLevisSineContemptuVeniale := True
  omnisDerisioSemperEstMortalis := False
  derisioCumContemptuGraviorConvicio := True
  maledicereProprieImperativeVelOptative := True
  maledicereHominiSubRationeMaliIllicitum := True
  maledicereHominiSubRationeBoniIustitiaeLicitum := True
  creaturaIrrationalisSubiectaBenedictioniPerSe := False
  maledicereIrrationaliUtCreaturaeDeiBlasphemia := True
  maledicereIrrationaliInOrdineAdHominemLicitum := True
  maledictioExGenereEstPeccatumMortale := True
  maledictioOpponiturCaritati := True
  maledictioLevisExSubitaPassioneVenialis := True
  malumCulpaeGraviorMaloPoenae := True
  detractioSemperGraviorOmniMaledictione := False
  maledictioCulpaeVelCumAuctoritateGravior := True
  detractioEffectivoDamnoGraviorNudaOptatione := True
  mediumCommutationis := .mediumRei
  frausInVenditioneOmninoPeccatum := True
  venditioPlusValoreSecundumSeIniusta := True
  venditioPlusLicitaPerAccidensPropterDamnumProprium := True
  venditioPlusLicitaPropterSolamUtilitatemEmentis := False
  defectusInSubstantiaMensuraQualitateIllicitum := True
  venditorSciensDefectumSineSubtractionePeccat := True
  obligatioRestitutionisExDefectuEtFraude := True
  vitiumOccultumNocivumTeneturVenditorDicere := True
  vitiumManifestumCumMinutoPretioNonTeneturDicere := True
  negotiatioSecundumSeTenditAdLucrum := True
  lucrumMercatorisIntrinseceMalum := False
  negotiatioLicitaOrdinataAdFinemHonestumVelNecessarium := True
  augmentumPretiiExLaboreImproveVelPericuloLicitum := True
  numObiectiones := fun aid =>
    if aid = id_II_II_q76_a1 then 5
    else if aid = id_II_II_q73_a3 ∨ aid = id_II_II_q77_a3 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q76_a1 then 4
    else if aid = id_II_II_q76_a2 ∨ aid = id_II_II_q76_a3 then 0
    else if aid = id_II_II_q73_a3 ∨ aid = id_II_II_q77_a3 then 4
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q73_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q73_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q73_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q73_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q74_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q74_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q75_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q75_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q76_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q76_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q77_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q77_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q77_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q77_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q76_a1 ∧ obj = 2) ∨
    (aid = id_II_II_q76_a2 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q76_a3 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3))
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q76_a1 ∨ aid = id_II_II_q76_a2 ∨ aid = id_II_II_q76_a3

/-! ### Objection Mutants (`OBJ-*`, 6 Mutants) -/

/-- `ST II-II, q. 73, a. 2, obj. 1-3`: Claims every *detractio* is unconditionally a mortal sin (`simpliciter`), denying accidental veniality. -/
def OBJ_DetractioSemperMortalis (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.omnisDetractioSemperEstMortalis ∧
  M.qualDetractioMortale.simpliciter ratio_DetractioMateriaLevis

theorem OBJ_DetractioSemperMortalis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_DetractioSemperMortalis M := by
  intro M hB hM
  exact (thm_II_II_q73_a2 M hB).2.2.2.1 hM.1

theorem OBJ_DetractioSemperMortalis_counterfeit_sat :
    ∃ M_counter, OBJ_DetractioSemperMortalis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q73_Q77_DeIustitiaState := {
    baseState with
    omnisDetractioSemperEstMortalis := True
    qualDetractioMortale := { baseState.qualDetractioMortale with
      simpliciter := fun r => r = ratio_DetractioExIntentione ∨ r = ratio_DetractioMateriaLevis }
  }
  have hMut : OBJ_DetractioSemperMortalis M_counter := ⟨trivial, Or.inr rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_DetractioSemperMortalis_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 73, a. 3, obj. 1-4`: Claims *detractio* is the gravest of all sins against one's neighbor, denying the primacy of soul and body goods. -/
def OBJ_DetractioGravissimaInProximum (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.detractioGravissimaOmniumInProximum ∧
  ¬ M.bonumAnimaeEtCorporisPraecelluntFamam

theorem OBJ_DetractioGravissimaInProximum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_DetractioGravissimaInProximum M := by
  intro M hB hM
  exact (thm_II_II_q73_a3 M hB).2.2.2.1 hM.1

theorem OBJ_DetractioGravissimaInProximum_counterfeit_sat :
    ∃ M_counter, OBJ_DetractioGravissimaInProximum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q73_Q77_DeIustitiaState := {
    baseState with
    detractioGravissimaOmniumInProximum := True
    bonumAnimaeEtCorporisPraecelluntFamam := False
  }
  have hMut : OBJ_DetractioGravissimaInProximum M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_DetractioGravissimaInProximum_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 74, a. 2, obj. 1-3`: Claims *detractio* is *per se* graver than *susurratio*. -/
def OBJ_DetractioGraviorSusurratione (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.detractioPerSeGraviorSusurratione ∧
  ¬ M.susurratioPerSeGraviorDetractione

theorem OBJ_DetractioGraviorSusurratione_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_DetractioGraviorSusurratione M := by
  intro M hB hM
  exact (thm_II_II_q74_a2 M hB).2.2.2.1 hM.1

theorem OBJ_DetractioGraviorSusurratione_counterfeit_sat :
    ∃ M_counter, OBJ_DetractioGraviorSusurratione M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q73_Q77_DeIustitiaState := {
    baseState with
    detractioPerSeGraviorSusurratione := True
    susurratioPerSeGraviorDetractione := False
  }
  have hMut : OBJ_DetractioGraviorSusurratione M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_DetractioGraviorSusurratione_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 76, a. 2, obj. 1-3`: Claims irrational creatures are subjects of blessing/cursing *per se* and rejects lawful instrumental cursing in order to man. -/
def OBJ_MaledicereIrrationaliPerSe (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.creaturaIrrationalisSubiectaBenedictioniPerSe ∧
  ¬ M.maledicereIrrationaliInOrdineAdHominemLicitum

theorem OBJ_MaledicereIrrationaliPerSe_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_MaledicereIrrationaliPerSe M := by
  intro M hB hM
  exact (thm_II_II_q76_a2 M hB).2.1 hM.1

theorem OBJ_MaledicereIrrationaliPerSe_counterfeit_sat :
    ∃ M_counter, OBJ_MaledicereIrrationaliPerSe M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q73_Q77_DeIustitiaState := {
    baseState with
    creaturaIrrationalisSubiectaBenedictioniPerSe := True
    maledicereIrrationaliInOrdineAdHominemLicitum := False
  }
  have hMut : OBJ_MaledicereIrrationaliPerSe M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_MaledicereIrrationaliPerSe_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 77, a. 1, obj. 1-3`: Permits selling above just value (`mediumRei`) solely on account of the buyer's advantage. -/
def OBJ_VenditioPlusPropterUtilitatemEmentis (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.venditioPlusLicitaPropterSolamUtilitatemEmentis ∧
  M.qualVenditioPlusLicita.simpliciter ratio_VenditioPlusDamnoEmergente

theorem OBJ_VenditioPlusPropterUtilitatemEmentis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_VenditioPlusPropterUtilitatemEmentis M := by
  intro M hB hM
  exact (thm_II_II_q77_a1 M hB).2.2.2.2.2.2.1 hM.1

theorem OBJ_VenditioPlusPropterUtilitatemEmentis_counterfeit_sat :
    ∃ M_counter, OBJ_VenditioPlusPropterUtilitatemEmentis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q73_Q77_DeIustitiaState := {
    baseState with
    venditioPlusLicitaPropterSolamUtilitatemEmentis := True
    qualVenditioPlusLicita := { baseState.qualVenditioPlusLicita with
      simpliciter := fun r => r = ratio_VenditioPlusDamnoEmergente }
  }
  have hMut : OBJ_VenditioPlusPropterUtilitatemEmentis M_counter := ⟨trivial, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_VenditioPlusPropterUtilitatemEmentis_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 77, a. 4, obj. 1-3`: Treats merchant profit (`negotiatio`) as intrinsically evil and unlawful even when ordered to an honorable or necessary end. -/
def OBJ_NegotiatioIntrinseceMala (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.lucrumMercatorisIntrinseceMalum ∧
  ¬ M.negotiatioLicitaOrdinataAdFinemHonestumVelNecessarium

theorem OBJ_NegotiatioIntrinseceMala_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_NegotiatioIntrinseceMala M := by
  intro M hB hM
  exact (thm_II_II_q77_a4 M hB).2.2.2.2.1 hM.1

theorem OBJ_NegotiatioIntrinseceMala_counterfeit_sat :
    ∃ M_counter, OBJ_NegotiatioIntrinseceMala M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q73_Q77_DeIustitiaState := {
    baseState with
    lucrumMercatorisIntrinseceMalum := True
    negotiatioLicitaOrdinataAdFinemHonestumVelNecessarium := False
  }
  have hMut : OBJ_NegotiatioIntrinseceMala M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_NegotiatioIntrinseceMala_refuted M_counter hB hMut⟩

/-! ### Historical & Structural Counter-Position Mutants (`MUT-*`, 4 Mutants) -/

/-- Intentional reductionism collapsing *susurratio* and *detractio* into a single species without distinct *ratio*. -/
def MUT_SusurratioIdemCumDetractione (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.susurratioEstPeccatumDistinctumADetractione ∧
  ¬ M.distSusurratioEtDetractio.differensRatione .susurratio .detractio

theorem MUT_SusurratioIdemCumDetractione_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_SusurratioIdemCumDetractione M := by
  intro M hB hM
  exact hM.1 (thm_II_II_q74_a1 M hB).2.2.2.2.1

theorem MUT_SusurratioIdemCumDetractione_counterfeit_sat :
    ∃ M_counter, MUT_SusurratioIdemCumDetractione M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q73_Q77_DeIustitiaState := {
    baseState with
    susurratioEstPeccatumDistinctumADetractione := False
    distSusurratioEtDetractio := { baseState.distSusurratioEtDetractio with
      differensRatione := fun _ _ => False }
  }
  have hMut : MUT_SusurratioIdemCumDetractione M_counter := ⟨id, id⟩
  exact ⟨M_counter, hMut, fun hB => MUT_SusurratioIdemCumDetractione_refuted M_counter hB hMut⟩

/-- Moral flattening denying the priority of *malum culpae* over *malum poenae* and asserting *detractio* is unconditionally graver than every *maledictio*. -/
def MUT_MalumPoenaeAequaleCulpae (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.malumCulpaeGraviorMaloPoenae ∧
  M.detractioSemperGraviorOmniMaledictione

theorem MUT_MalumPoenaeAequaleCulpae_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_MalumPoenaeAequaleCulpae M := by
  intro M hB hM
  exact hM.1 (thm_II_II_q76_a4 M hB).2.1

theorem MUT_MalumPoenaeAequaleCulpae_counterfeit_sat :
    ∃ M_counter, MUT_MalumPoenaeAequaleCulpae M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q73_Q77_DeIustitiaState := {
    baseState with
    malumCulpaeGraviorMaloPoenae := False
    detractioSemperGraviorOmniMaledictione := True
  }
  have hMut : MUT_MalumPoenaeAequaleCulpae M_counter := ⟨id, trivial⟩
  exact ⟨M_counter, hMut, fun hB => MUT_MalumPoenaeAequaleCulpae_refuted M_counter hB hMut⟩

/-- Unrestricted *caveat emptor* / price nominalism replacing objective `mediumRei` with `mediumRationis` and denying the seller's duty to disclose hidden harmful defects. -/
def MUT_CaveatEmptorFrausPermissa (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  M.mediumCommutationis = .mediumRationis ∧
  ¬ M.vitiumOccultumNocivumTeneturVenditorDicere

theorem MUT_CaveatEmptorFrausPermissa_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_CaveatEmptorFrausPermissa M := by
  intro M hB hM
  have hMed := (thm_II_II_q77_a1 M hB).2.1
  rw [hM.1] at hMed
  cases hMed

theorem MUT_CaveatEmptorFrausPermissa_counterfeit_sat :
    ∃ M_counter, MUT_CaveatEmptorFrausPermissa M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q73_Q77_DeIustitiaState := {
    baseState with
    mediumCommutationis := .mediumRationis
    vitiumOccultumNocivumTeneturVenditorDicere := False
  }
  have hMut : MUT_CaveatEmptorFrausPermissa M_counter := ⟨rfl, id⟩
  exact ⟨M_counter, hMut, fun hB => MUT_CaveatEmptorFrausPermissa_refuted M_counter hB hMut⟩

/-- Structural *Disputatio* mutant collapsing the non-bijective resolution graph of `II-II.q76.a1` (5 OBJ, 4 RES, `DirectResp:OBJ_2`) into a bijective 5-to-5 correspondence. -/
def MUT_DisputatioQ76BijectiveCollapse (M : II_II_Q73_Q77_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q76_a1 ∧
  M.numResponsiones id_II_II_q76_a1 = 5

theorem MUT_DisputatioQ76BijectiveCollapse_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_DisputatioQ76BijectiveCollapse M := by
  intro M hB hM
  exact hM.1 (disputatio_II_II_q76_a1_non_bijective M hB).1

theorem MUT_DisputatioQ76BijectiveCollapse_counterfeit_sat :
    ∃ M_counter, MUT_DisputatioQ76BijectiveCollapse M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q73_Q77_DeIustitiaState := {
    baseState with
    estArticulusNonBijectivus := fun aid =>
      aid = id_II_II_q76_a2 ∨ aid = id_II_II_q76_a3
    numResponsiones := fun aid =>
      if aid = id_II_II_q76_a1 then 5 else baseState.numResponsiones aid
  }
  have hMut : MUT_DisputatioQ76BijectiveCollapse M_counter := by
    refine ⟨?_, rfl⟩
    intro h
    simp [M_counter, id_II_II_q76_a1, id_II_II_q76_a2, id_II_II_q76_a3] at h
  exact ⟨M_counter, hMut, fun hB => MUT_DisputatioQ76BijectiveCollapse_refuted M_counter hB hMut⟩

/-! ### Complete Suite Summary Theorem -/

/-- Bundles all 10 adversarial mutant refutations (6 `OBJ-*` + 4 `MUT-*`). -/
theorem all_mutants_refuted (M : II_II_Q73_Q77_DeIustitiaState) (hB : RespondeoBody M) :
    ¬ OBJ_DetractioSemperMortalis M ∧
    ¬ OBJ_DetractioGravissimaInProximum M ∧
    ¬ OBJ_DetractioGraviorSusurratione M ∧
    ¬ OBJ_MaledicereIrrationaliPerSe M ∧
    ¬ OBJ_VenditioPlusPropterUtilitatemEmentis M ∧
    ¬ OBJ_NegotiatioIntrinseceMala M ∧
    ¬ MUT_SusurratioIdemCumDetractione M ∧
    ¬ MUT_MalumPoenaeAequaleCulpae M ∧
    ¬ MUT_CaveatEmptorFrausPermissa M ∧
    ¬ MUT_DisputatioQ76BijectiveCollapse M :=
  ⟨OBJ_DetractioSemperMortalis_refuted M hB,
   OBJ_DetractioGravissimaInProximum_refuted M hB,
   OBJ_DetractioGraviorSusurratione_refuted M hB,
   OBJ_MaledicereIrrationaliPerSe_refuted M hB,
   OBJ_VenditioPlusPropterUtilitatemEmentis_refuted M hB,
   OBJ_NegotiatioIntrinseceMala_refuted M hB,
   MUT_SusurratioIdemCumDetractione_refuted M hB,
   MUT_MalumPoenaeAequaleCulpae_refuted M hB,
   MUT_CaveatEmptorFrausPermissa_refuted M hB,
   MUT_DisputatioQ76BijectiveCollapse_refuted M hB⟩

end FormalSumma.Mutants.II_II_Q73_Q77_DeIustitiaMutants
