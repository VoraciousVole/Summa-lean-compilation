import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q41_Q45_DeCaritate

/-!
@provenance st_id="II-II.q41.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Rixa", "Seditio", "Scandalum", "Praeceptum", "Sapientia", "Pax", "BonumCommune", "PeccatumMortale", "Simpliciter", "SecundumQuid", "StatusViae"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for ST II-II qq. 41-45 comprising 6 OBJ-* objection mutants and 4 MUT-* historical counter-position mutants. Each mutant is proved both refuted by RespondeoBody and counterfeit-satisfiable via a surgical mutation of a valid base state without importing the Model module."
-/
namespace FormalSumma.Mutants.II_II_Q41_Q45_DeCaritateMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q41_Q45_DeCaritate
open FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate

/-! ### Surgical Base State (Valid `RespondeoBody` Witness for Adversarial Mutations) -/

private def baseState : II_II_Q41_Q45_DeCaritateState where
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
  lexCivilis := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun a => a = .defensioBoniCommunis
  }
  qualDefensioRixae := {
    simpliciter := fun x => x = .invasorIniustus
    secundumQuid := fun r x =>
      r = ratio_RepellendiIniuriam ∧ x = .defensioModerata
  }
  qualSeditioContraTyrannum := {
    simpliciter := fun x => x = .seditioCivica
    secundumQuid := fun r x =>
      r = ratio_InordinataPerturbatio ∧ x = .perturbatioTyrannidis
  }
  qualImpletioPraecepti := {
    simpliciter := fun s => s = .comprehensorBeatus
    secundumQuid := fun r s =>
      r = ratio_ImpletioInVia ∧ s = .inVia
  }
  distSeditioEtSchisma := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distSapientiaEtCaritas := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  causalitasIraeInRixa := .perSe
  causalitasGloriaInRixa := .perAccidens
  causalitasScandaliPerSe := .perSe
  subiectumSapientiae := .intellectus
  causaSapientiaeInVoluntate := .voluntas
  statusImpletionisPerfectae := .comprehensorBeatus
  genusDefensionisPublicae := .actusHumanus
  rixaEstContradictioInFactis := True
  rixaSemperImportatPeccatum := True
  rixaInInvasoreIniustoMortale := True
  defensioModerataSinePeccato := True
  defensioCumLeviExcessuVeniale := True
  defensioObfirmataAdOccidendumMortale := True
  auctoritasPublicaNonRixatur := True
  rixaProprieFiliaIrae := True
  rixaIntenditLaesionemScientiEtRepugnanti := True
  rixaPropriusEffectusOdii := False
  rixaDirecteFiliaInanisGloriae := False
  concupiscentiaRadixRemotaIrae := True
  seditioEstSpecialePeccatum := True
  seditioInterPartesUniusMultitudinis := True
  seditioIncluditPraeparationemAdPugnam := True
  seditioOpponiturUnitatiEtPaciMultitudinis := True
  seditioExGenereEstPeccatumMortale := True
  seditioOpponiturIustitiaeEtBonoCommuni := True
  defensoresBoniCommunisNonSuntSeditiosi := True
  perturbatioTyrannidisEstSeditioSimpliciter := False
  tyrannusMagisEstSeditiosus := True
  scandalumEstDictumVelFactumMinusRectum := True
  scandalumPraebetOccasionemRuinae := True
  cogitatioOccultaEstScandalum := False
  minusRectumIncluditSpeciemMali := True
  occasioSignificatCausamImperfectam := True
  scandalumPassivumSemperPeccatumInPatiente := True
  passivumSinePeccatoAgentisPossibile := True
  scandalumActivumSemperPeccatumInAgente := True
  activumSinePeccatoAlteriusPossibile := True
  necessitasScandaliEstAbsoluta := False
  scandalumPassivumEstSpecialePeccatum := False
  scandalumActivumPerAccidensEstSpeciale := False
  scandalumActivumPerSeEstSpecialePeccatum := True
  scandalumActivumOpponiturCorrectioni := True
  scandalumPassivumVenialeVelMortale := True
  scandalumActivumPerAccidensVenialeVelMortale := True
  scandalumActivumPerSeMortaleInGravi := True
  scandalumActivumPerSeVenialePossibile := True
  scandalumSemperEstPeccatumMortale := False
  scandalumPassivumProprieInPerfectis := False
  perfectiFirmiterInhaerentDeo := True
  appropinquatioAdScandalumVenialis := True
  scandalumActivumProprieInPerfectis := False
  perfectiOrdinantActusSecundumRationem := True
  venialiaPerfectorumLeviaSineScandalo := True
  nihilCumScandaloActivoFaciendum := True
  spiritualiaNecessariaNonDimittenda := True
  spiritualiaDimittendaPropterMalitiam := False
  spiritualiaDifferendaPropterPusillos := True
  temporaliaCommissaAliisNonDimittenda := True
  temporaliaPropriaDimittendaPropterPusillos := True
  temporaliaDimittendaPropterMalitiam := False
  praeceptumImportatRationemDebiti := True
  finisVitaeSpiritualisEstCaritas := True
  maximeDandaSuntPraeceptaDeCaritate := True
  praeceptumCaritatisRepugnatLibertati := False
  praeceptaDecalogiOrdinanturAdCaritatem := True
  dilectioDeiEstFinisDilectionisProximi := True
  duoPraeceptaCaritatisExpliciteDanda := True
  unumPraeceptumSineAlteroSufficit := False
  duoPraeceptaCaritatisSufficiunt := True
  dilectioSuiEtCorporisOrdinaturPerDeumEtProximum := True
  praeceptaNegativaEtAliiActusIncludunturVirtute := True
  totalitasDilectionisDeiCaditSubPraecepto := True
  modusPropriaeVirtutisInPraecepto := True
  habitualisTotalitasInViaNonTolliturVeniali := True
  quattuorPrincipiaAdDeumOrdinata := True
  corSignificatVoluntatemUtPrincipium := True
  impletioPerfectaInPatria := True
  impletioPerfectaInVia := False
  impletioImperfectaPossibilisInVia := True
  praeceptumProximiIndicatRationemEtModum := True
  diligereProximumAequaliterSibi := False
  diligereProximumSimiliterSibi := True
  ordoCaritatisPertinetAdRationemVirtutis := True
  ordoCaritatisCaditSubPraecepto := True
  sapientiaEstDonumSpiritusSancti := True
  sapiensSimpliciterIudicatPerDeum := True
  sapientiaDonumPraesupponitFidem := True
  sapientiaIudicatPerConnaturalitatem := True
  sapientiaEssentiaInIntellectu := True
  sapientiaCausaInVoluntatePerCaritatem := True
  sapientiaEstSpeculativaEtPractica := True
  sapientiaEstSpeculativaTantum := False
  superiorRatioConspicitEtConsulit := True
  sapientiaDonumPraesupponitCaritatem := True
  sapientiaDonumCumPeccatoMortali := False
  sapientiaAcquisitaCumPeccatoMortali := True
  sapientiaNecessariaAdSalutemInOmnibusGratiamHabentibus := True
  altiorGradusSapientiaeCommunisOmnibus := False
  habitusSineActuInAmentibusEtPueris := True
  septimaBeatitudoRespondetSapientiae := True
  paxEstTranquillitasOrdinisPerSapientiam := True
  filiatioDeiPerSapientiamGenitam := True
  numObiectiones := fun aid =>
    match aid.stId with
    | "II-II.q41.a2" => 5
    | "II-II.q43.a1" => 5
    | "II-II.q43.a7" => 5
    | "II-II.q43.a8" => 5
    | "II-II.q44.a2" => 4
    | _ => 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    match aid.stId with
    | "II-II.q41.a2" => 5
    | "II-II.q43.a1" => 5
    | "II-II.q43.a7" => 5
    | "II-II.q43.a8" => 4
    | "II-II.q44.a2" => 4
    | "II-II.q43.a4" => 0
    | "II-II.q44.a5" => 0
    | "II-II.q44.a7" => 0
    | "II-II.q45.a2" => 2
    | _ => 3
  resolvit := fun aid res obj mode =>
    match aid.stId with
    | "II-II.q41.a1" =>
      (res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
      (res = 2 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
      (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)
    | "II-II.q41.a2" => res = obj ∧ 1 ≤ res ∧ res ≤ 5 ∧ mode = .refutedPremise
    | "II-II.q42.a1" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q42.a2" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q43.a1" =>
      (res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
      (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
      (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨
      (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid) ∨
      (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise)
    | "II-II.q43.a2" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q43.a3" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q43.a4" => False
    | "II-II.q43.a5" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q43.a6" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q43.a7" =>
      ((res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 5) ∧ obj = res ∧ mode = .refutedPremise) ∨
      (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid)
    | "II-II.q43.a8" => obj = res + 1 ∧ 1 ≤ res ∧ res ≤ 4 ∧ mode = .refutedPremise
    | "II-II.q44.a1" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q44.a2" => res = obj ∧ 1 ≤ res ∧ res ≤ 4 ∧ mode = .refutedPremise
    | "II-II.q44.a3" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q44.a4" =>
      ((res = 1 ∨ res = 3) ∧ obj = res ∧ mode = .refutedPremise) ∨
      (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid)
    | "II-II.q44.a5" => False
    | "II-II.q44.a6" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q44.a7" => False
    | "II-II.q44.a8" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q45.a1" =>
      (res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
      ((res = 2 ∨ res = 3) ∧ obj = res ∧ mode = .refutedPremise)
    | "II-II.q45.a2" =>
      (res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
      (res = 2 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid)
    | "II-II.q45.a3" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q45.a4" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q45.a5" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | "II-II.q45.a6" => res = obj ∧ 1 ≤ res ∧ res ≤ 3 ∧ mode = .refutedPremise
    | _ => False
  resolvitSedContra := fun _ _ _ _ => False
  directeResponsus := fun aid obj =>
    match aid.stId with
    | "II-II.q41.a1" => obj = 2
    | "II-II.q43.a4" => obj = 1 ∨ obj = 2 ∨ obj = 3
    | "II-II.q43.a8" => obj = 1
    | "II-II.q44.a5" => obj = 1 ∨ obj = 2 ∨ obj = 3
    | "II-II.q44.a7" => obj = 1 ∨ obj = 2 ∨ obj = 3
    | "II-II.q45.a2" => obj = 2
    | _ => False
  estArticulusNonBijectivus := fun aid =>
    aid.stId = "II-II.q41.a1" ∨
    aid.stId = "II-II.q43.a4" ∨
    aid.stId = "II-II.q43.a8" ∨
    aid.stId = "II-II.q44.a5" ∨
    aid.stId = "II-II.q44.a7" ∨
    aid.stId = "II-II.q45.a2"

/-! ### Objection Mutants (`OBJ-*`, 6 Mutants) -/

/-- `ST II-II, q. 41, a. 1, obj. 1-3`: Denies that strife always imports sin and classifies moderate self-defense as strife `simpliciter`. -/
def OBJ_DefensioEstRixa (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  ¬ M.rixaSemperImportatPeccatum ∧ M.qualDefensioRixae.simpliciter .defensioModerata

theorem OBJ_DefensioEstRixa_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M →
      ¬ OBJ_DefensioEstRixa M := by
  intro M hB hM
  exact hM.1 (thm_II_II_q41_a1 M hB).2.2.1

theorem OBJ_DefensioEstRixa_counterfeit_sat :
    ∃ M_counter, OBJ_DefensioEstRixa M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q41_Q45_DeCaritateState := {
    baseState with
    rixaSemperImportatPeccatum := False
    qualDefensioRixae := {
      baseState.qualDefensioRixae with
      simpliciter := fun x => x = .defensioModerata
    }
  }
  have hMut : OBJ_DefensioEstRixa M_counter := ⟨id, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_DefensioEstRixa_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 41, a. 2, obj. 1-3`: Makes strife the proper effect of hatred and directly a daughter of vainglory rather than anger. -/
def OBJ_RixaExOdioNonIra (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.rixaPropriusEffectusOdii ∧
  M.rixaDirecteFiliaInanisGloriae ∧
  ¬ M.rixaProprieFiliaIrae

theorem OBJ_RixaExOdioNonIra_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M →
      ¬ OBJ_RixaExOdioNonIra M := by
  intro M hB hM
  exact (thm_II_II_q41_a2 M hB).2.2.2.1 hM.1

theorem OBJ_RixaExOdioNonIra_counterfeit_sat :
    ∃ M_counter, OBJ_RixaExOdioNonIra M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q41_Q45_DeCaritateState := {
    baseState with
    rixaPropriusEffectusOdii := True
    rixaDirecteFiliaInanisGloriae := True
    rixaProprieFiliaIrae := False
  }
  have hMut : OBJ_RixaExOdioNonIra M_counter := ⟨trivial, trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_RixaExOdioNonIra_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 42, a. 2, obj. 3`: Claims disturbing a tyrannical regime is `simpliciter` sedition and denies the tyrant is more seditious. -/
def OBJ_ResistereTyrannoEstSeditio (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.perturbatioTyrannidisEstSeditioSimpliciter ∧
  M.qualSeditioContraTyrannum.simpliciter .perturbatioTyrannidis ∧
  ¬ M.tyrannusMagisEstSeditiosus

theorem OBJ_ResistereTyrannoEstSeditio_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M →
      ¬ OBJ_ResistereTyrannoEstSeditio M := by
  intro M hB hM
  exact (thm_II_II_q42_a2 M hB).2.2.2.2.1 hM.1

theorem OBJ_ResistereTyrannoEstSeditio_counterfeit_sat :
    ∃ M_counter, OBJ_ResistereTyrannoEstSeditio M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q41_Q45_DeCaritateState := {
    baseState with
    perturbatioTyrannidisEstSeditioSimpliciter := True
    qualSeditioContraTyrannum := {
      baseState.qualSeditioContraTyrannum with
      simpliciter := fun x => x = .perturbatioTyrannidis
    }
    tyrannusMagisEstSeditiosus := False
  }
  have hMut : OBJ_ResistereTyrannoEstSeditio M_counter := ⟨trivial, rfl, id⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_ResistereTyrannoEstSeditio_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 43, a. 4, obj. 1-3`: Asserts that scandal is always a mortal sin and cannot be venial. -/
def OBJ_ScandalumSemperMortale (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.scandalumSemperEstPeccatumMortale ∧ ¬ M.scandalumActivumPerSeVenialePossibile

theorem OBJ_ScandalumSemperMortale_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M →
      ¬ OBJ_ScandalumSemperMortale M := by
  intro M hB hM
  exact (thm_II_II_q43_a4 M hB).2.2.2.2.1 hM.1

theorem OBJ_ScandalumSemperMortale_counterfeit_sat :
    ∃ M_counter, OBJ_ScandalumSemperMortale M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q41_Q45_DeCaritateState := {
    baseState with
    scandalumSemperEstPeccatumMortale := True
    scandalumActivumPerSeVenialePossibile := False
  }
  have hMut : OBJ_ScandalumSemperMortale M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_ScandalumSemperMortale_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 44, a. 6, obj. 1-3`: Claims total perfection of charity's precept is fulfilled `simpliciter` in this life (`in via`). -/
def OBJ_ImpletioPerfectaInVia (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.impletioPerfectaInVia ∧ M.qualImpletioPraecepti.simpliciter .inVia

theorem OBJ_ImpletioPerfectaInVia_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M →
      ¬ OBJ_ImpletioPerfectaInVia M := by
  intro M hB hM
  exact (thm_II_II_q44_a6 M hB).2.2.1 hM.1

theorem OBJ_ImpletioPerfectaInVia_counterfeit_sat :
    ∃ M_counter, OBJ_ImpletioPerfectaInVia M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q41_Q45_DeCaritateState := {
    baseState with
    impletioPerfectaInVia := True
    qualImpletioPraecepti := {
      baseState.qualImpletioPraecepti with
      simpliciter := fun s => s = .inVia
    }
  }
  have hMut : OBJ_ImpletioPerfectaInVia M_counter := ⟨trivial, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_ImpletioPerfectaInVia_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 45, a. 4, obj. 1-3`: Claims the infused gift of wisdom can coexist with mortal sin without charity. -/
def OBJ_SapientiaCumPeccatoMortali (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.sapientiaDonumCumPeccatoMortali ∧ ¬ M.sapientiaDonumPraesupponitCaritatem

theorem OBJ_SapientiaCumPeccatoMortali_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M →
      ¬ OBJ_SapientiaCumPeccatoMortali M := by
  intro M hB hM
  exact (thm_II_II_q45_a4 M hB).2.2.1 hM.1

theorem OBJ_SapientiaCumPeccatoMortali_counterfeit_sat :
    ∃ M_counter, OBJ_SapientiaCumPeccatoMortali M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q41_Q45_DeCaritateState := {
    baseState with
    sapientiaDonumCumPeccatoMortali := True
    sapientiaDonumPraesupponitCaritatem := False
  }
  have hMut : OBJ_SapientiaCumPeccatoMortali M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_SapientiaCumPeccatoMortali_refuted M_counter hB hMut⟩

/-! ### Historical Counter-Position Mutants (`MUT-*`, 4 Mutants) -/

/-- Internalist/fatalist distortion (`q. 43, a. 1-2`): treats hidden interior thoughts as scandal and makes scandals absolutely necessary. -/
def MUT_CogitatioOccultaEtNecessitasScandali (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.cogitatioOccultaEstScandalum ∧ M.necessitasScandaliEstAbsoluta

theorem MUT_CogitatioOccultaEtNecessitasScandali_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M →
      ¬ MUT_CogitatioOccultaEtNecessitasScandali M := by
  intro M hB hM
  exact (thm_II_II_q43_a1 M hB).2.2.2.1 hM.1

theorem MUT_CogitatioOccultaEtNecessitasScandali_counterfeit_sat :
    ∃ M_counter, MUT_CogitatioOccultaEtNecessitasScandali M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q41_Q45_DeCaritateState := {
    baseState with
    cogitatioOccultaEstScandalum := True
    necessitasScandaliEstAbsoluta := True
  }
  have hMut : MUT_CogitatioOccultaEtNecessitasScandali M_counter := ⟨trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => MUT_CogitatioOccultaEtNecessitasScandali_refuted M_counter hB hMut⟩

/-- Pharisaic appeasement counter-position (`q. 43, a. 7-8`): surrenders spiritual and temporal goods because of malicious scandal. -/
def MUT_DimittereBonaPropterMalitiam (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.spiritualiaDimittendaPropterMalitiam ∧ M.temporaliaDimittendaPropterMalitiam

theorem MUT_DimittereBonaPropterMalitiam_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M →
      ¬ MUT_DimittereBonaPropterMalitiam M := by
  intro M hB hM
  exact (thm_II_II_q43_a7 M hB).2.2.2.1 hM.1

theorem MUT_DimittereBonaPropterMalitiam_counterfeit_sat :
    ∃ M_counter, MUT_DimittereBonaPropterMalitiam M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q41_Q45_DeCaritateState := {
    baseState with
    spiritualiaDimittendaPropterMalitiam := True
    temporaliaDimittendaPropterMalitiam := True
  }
  have hMut : MUT_DimittereBonaPropterMalitiam M_counter := ⟨trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => MUT_DimittereBonaPropterMalitiam_refuted M_counter hB hMut⟩

/-- Antinomian counter-position (`q. 44, a. 1-2`): claims charity's precept is repugnant to liberty and one precept suffices alone. -/
def MUT_PraeceptumContraLibertatem (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.praeceptumCaritatisRepugnatLibertati ∧ M.unumPraeceptumSineAlteroSufficit

theorem MUT_PraeceptumContraLibertatem_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M →
      ¬ MUT_PraeceptumContraLibertatem M := by
  intro M hB hM
  exact (thm_II_II_q44_a1 M hB).2.2.2.2.1 hM.1

theorem MUT_PraeceptumContraLibertatem_counterfeit_sat :
    ∃ M_counter, MUT_PraeceptumContraLibertatem M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q41_Q45_DeCaritateState := {
    baseState with
    praeceptumCaritatisRepugnatLibertati := True
    unumPraeceptumSineAlteroSufficit := True
  }
  have hMut : MUT_PraeceptumContraLibertatem M_counter := ⟨trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => MUT_PraeceptumContraLibertatem_refuted M_counter hB hMut⟩

/-- Intellectualist reduction (`q. 45, aa. 2-3`): reduces the gift of wisdom to speculative-only knowledge and collapses intellect with will `in re`. -/
def MUT_SapientiaSpeculativaTantum (M : II_II_Q41_Q45_DeCaritateState) : Prop :=
  M.sapientiaEstSpeculativaTantum ∧ M.distSapientiaEtCaritas.idemRe .intellectus .voluntas

theorem MUT_SapientiaSpeculativaTantum_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M →
      ¬ MUT_SapientiaSpeculativaTantum M := by
  intro M hB hM
  exact (thm_II_II_q45_a3 M hB).2.1 hM.1

theorem MUT_SapientiaSpeculativaTantum_counterfeit_sat :
    ∃ M_counter, MUT_SapientiaSpeculativaTantum M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q41_Q45_DeCaritateState := {
    baseState with
    sapientiaEstSpeculativaTantum := True
    distSapientiaEtCaritas := {
      baseState.distSapientiaEtCaritas with
      idemRe := fun _ _ => True
    }
  }
  have hMut : MUT_SapientiaSpeculativaTantum M_counter := ⟨trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => MUT_SapientiaSpeculativaTantum_refuted M_counter hB hMut⟩

/-! ### Complete Suite Summary Theorem -/

/-- Bundles all 10 adversarial mutant refutations (6 `OBJ-*` + 4 `MUT-*`). -/
theorem all_mutants_refuted
    (M : II_II_Q41_Q45_DeCaritateState)
    (hB : FormalSumma.Adjudicated.II_II_Q41_Q45_DeCaritate.RespondeoBody M) :
    ¬ OBJ_DefensioEstRixa M ∧
    ¬ OBJ_RixaExOdioNonIra M ∧
    ¬ OBJ_ResistereTyrannoEstSeditio M ∧
    ¬ OBJ_ScandalumSemperMortale M ∧
    ¬ OBJ_ImpletioPerfectaInVia M ∧
    ¬ OBJ_SapientiaCumPeccatoMortali M ∧
    ¬ MUT_CogitatioOccultaEtNecessitasScandali M ∧
    ¬ MUT_DimittereBonaPropterMalitiam M ∧
    ¬ MUT_PraeceptumContraLibertatem M ∧
    ¬ MUT_SapientiaSpeculativaTantum M :=
  ⟨OBJ_DefensioEstRixa_refuted M hB,
   OBJ_RixaExOdioNonIra_refuted M hB,
   OBJ_ResistereTyrannoEstSeditio_refuted M hB,
   OBJ_ScandalumSemperMortale_refuted M hB,
   OBJ_ImpletioPerfectaInVia_refuted M hB,
   OBJ_SapientiaCumPeccatoMortali_refuted M hB,
   MUT_CogitatioOccultaEtNecessitasScandali_refuted M hB,
   MUT_DimittereBonaPropterMalitiam_refuted M hB,
   MUT_PraeceptumContraLibertatem_refuted M hB,
   MUT_SapientiaSpeculativaTantum_refuted M hB⟩

end FormalSumma.Mutants.II_II_Q41_Q45_DeCaritateMutants
