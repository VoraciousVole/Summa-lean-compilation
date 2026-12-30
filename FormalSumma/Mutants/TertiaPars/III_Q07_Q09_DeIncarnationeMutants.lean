import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q07_Q09_DeIncarnatione

/-!
@provenance st_id="III.q7.a1" locus="videtur_quod" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Virtus", "VirtusTheologica", "Habitus", "IdemRe", "DifferensRatione", "PerSe", "PerAccidens", "Ratio", "Essentia"]
@english_summary "Independent Adversarial Verifier and Mutant Suite for III_Q07_Q09_DeIncarnatione: defines 7 distinct objection and historical counter-position mutants across ST III, qq. 7-9 without importing the Model module, proving both refutation under RespondeoBody and counterfeit satisfiability over Ω₀."
-/

namespace FormalSumma.Mutants.III_Q07_Q09_DeIncarnationeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q07_Q09_DeIncarnatione
open FormalSumma.Adjudicated.III_Q07_Q09_DeIncarnatione

/-- Local `OrdoModalis` anchor for counterfactual state construction inside the Mutants module. -/
def baseOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h.1
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Local baseline `III_Q07_Q09_DeIncarnationeState` over `Ω₀` (`petrusViator`, `paulusViator`,
`omega0Ontologia`) from which individual counterfeit mutants are constructed by field perturbation. -/
def baseCounterfactualState : III_Q07_Q09_DeIncarnationeState where
  ip          := defaultIP
  U           := EntitasUniversi
  ontologia   := omega0Ontologia
  ordoModalis := baseOrdoModalis

  animaChristi            := EntitasUniversi.homo petrusViator
  verbumDivinum           := EntitasUniversi.deusActusPurus
  naturaHumanaChristi     := EntitasUniversi.homo petrusViator
  gratiaHabitualisChristi := EntitasUniversi.albedoInhaerens
  gratiaUnionisChristi    := EntitasUniversi.deusActusPurus
  gratiaCapitisChristi    := EntitasUniversi.albedoInhaerens
  ecclesia                := EntitasUniversi.homo paulusViator
  ministerEcclesiae       := EntitasUniversi.homo paulusViator
  diabolus                := EntitasUniversi.angelusMichael
  antichristus            := EntitasUniversi.panisSubstantia
  angelus                 := EntitasUniversi.angelusMichael
  scientiaDivina          := EntitasUniversi.deusActusPurus
  scientiaBeata           := EntitasUniversi.speciesEucharisticaSineSubiecto
  scientiaInfusa          := EntitasUniversi.albedoInhaerens
  scientiaAcquisita       := EntitasUniversi.panisSubstantia

  esseGratiae            := ⟨EntitasUniversi.albedoInhaerens⟩
  essentiaAnimae         := ⟨EntitasUniversi.homo petrusViator⟩
  naturaHumana           := ⟨EntitasUniversi.homo petrusViator⟩
  suppositumVerbi        := ⟨EntitasUniversi.deusActusPurus⟩
  ratioGratiaeHabitualis := ⟨"gratiaHabitualis"⟩
  ratioGratiaeCapitis    := ⟨"gratiaCapitis"⟩
  distinctioGratiae      := { idemRe := fun _ _ => True, differensRatione := fun a b => a ≠ b }
  mediumBeatificum       := ⟨⟨"essentiaDivina"⟩, ⟨"lumenGloria"⟩⟩
  mediumInfusum          := ⟨⟨"resNaturales"⟩, ⟨"speciesInfusa"⟩⟩
  mediumAcquisitum       := ⟨⟨"resSensibiles"⟩, ⟨"speciesAbstracta"⟩⟩

  predVirtus            := { simpliciter := fun _ => False, secundumQuid := fun r x => r = RespectusChristi.quoadVirtutesSineImperfectione ∧ x = EntitasUniversi.homo petrusViator }
  predTimor             := { simpliciter := fun _ => False, secundumQuid := fun r x => r = RespectusChristi.quoadTimoremFilialem ∧ x = EntitasUniversi.homo petrusViator }
  predProphetia         := { simpliciter := fun _ => False, secundumQuid := fun r x => r = RespectusChristi.quoadStatusViatorisPassibilis ∧ x = EntitasUniversi.homo petrusViator }
  predPlenitudo         := { simpliciter := fun _ => False, secundumQuid := fun r x => r = RespectusChristi.quoadEffectusGratiaeUniversales ∧ x = EntitasUniversi.homo petrusViator }
  predInfinitas         := { simpliciter := fun _ => False, secundumQuid := fun r x => r = RespectusChristi.quoadRationemGratiae ∧ x = EntitasUniversi.albedoInhaerens }
  predAugmentum         := { simpliciter := fun _ => False, secundumQuid := fun r x => r = RespectusChristi.quoadManifestationemOperum ∧ x = EntitasUniversi.albedoInhaerens }
  predCaputEcclesiae    := { simpliciter := fun _ => False, secundumQuid := fun r x => r = RespectusChristi.quoadInfluxumInteriorem ∧ x = EntitasUniversi.homo paulusViator }
  predCaputOmnium       := { simpliciter := fun _ => False, secundumQuid := fun r x => r = RespectusChristi.quoadGradusMembrorum ∧ x = EntitasUniversi.homo paulusViator }
  predGratiaCapitis     := { simpliciter := fun _ => False, secundumQuid := fun r x => r = RespectusChristi.quoadEssentiamEtRationem ∧ x = EntitasUniversi.albedoInhaerens }
  predScientiaBeata     := { simpliciter := fun _ => False, secundumQuid := fun r x => r = RespectusChristi.quoadComprehensionemCreatam ∧ x = EntitasUniversi.speciesEucharisticaSineSubiecto }
  predScientiaInfusa    := { simpliciter := fun _ => False, secundumQuid := fun r x => r = RespectusChristi.quoadSpeciesInfusas ∧ x = EntitasUniversi.albedoInhaerens }
  predScientiaAcquisita := { simpliciter := fun _ => False, secundumQuid := fun r x => r = RespectusChristi.quoadModumAcquirendiSineIgnorantia ∧ x = EntitasUniversi.panisSubstantia }

  gratiaHabitualisInAnima                    := fun x => x = EntitasUniversi.homo petrusViator
  conveniensGratiaHabitualis                 := True
  proximitasAdFontemGratiae                  := fun x => x = EntitasUniversi.homo petrusViator
  operatioNobilissimaAnimae                  := fun x => x = EntitasUniversi.homo petrusViator
  redundantiaInAlios                         := fun x => x = EntitasUniversi.homo petrusViator
  virtusInChristo                            := fun v => match v with
    | .virtusMoralis | .virtusIntellectualis | .caritas => True
    | _ => False
  statusAnimaeChristi                        := fun s => s = StatusViae.comprehensorBeatus
  visioEssentiaeDivinae                      := fun x => x = EntitasUniversi.homo petrusViator
  donaSpiritusSanctiInChristo                := True
  donumTimorisFilialis                       := True
  donumTimorisServilis                       := False
  gratiaeGratisDataeInChristo                := True
  prophetiaInChristoUtPerfectionis           := True
  prophetiaCumAenigmate                      := False
  plenitudoGratiaeIntensive                  := True
  plenitudoGratiaeExtensive                  := True
  plenitudoPropriaChristoExParteGratiae      := True
  plenitudoParticipataExParteHabentis        := fun x => x = EntitasUniversi.homo paulusViator
  gratiaUnionisInfinita                      := True
  gratiaHabitualisInfinitaSecundumRationem   := True
  gratiaHabitualisInfinitaSecundumEsseNaturae := False
  gratiaHabitualisPotestAugeri               := False
  manifestatioGratiaeInOperibusCrescit       := True
  unioPriorNaturaQuamGratiaHabitualis        := True
  unioPriorTemporeQuamGratiaHabitualis       := False

  estCaputEcclesiae                     := fun x => x = EntitasUniversi.homo paulusViator
  caputPerOrdinemPerfectionemInfluxum   := fun x => x = EntitasUniversi.homo paulusViator
  caputQuantumAdAnimas                  := fun x => x = EntitasUniversi.homo paulusViator
  caputQuantumAdCorpora                 := fun x => x = EntitasUniversi.homo paulusViator
  caputOmniumHominumSecundumGradus      := fun x g => x = EntitasUniversi.homo paulusViator ∧ g ≠ GradusMembri.damnatusSeparatus
  membrumInActuVelPotentia              := fun g => g ≠ GradusMembri.damnatusSeparatus
  caputAngelorum                        := fun x => x = EntitasUniversi.angelusMichael
  ecclesiaUnaExHominibusEtAngelis       := True
  influxusInteriorGratiae               := fun x => x = EntitasUniversi.albedoInhaerens
  gubernatioExteriorMinisterialis       := fun x => x = EntitasUniversi.homo paulusViator
  caputMalorumPerSuggestionemExteriorem := fun x => x = EntitasUniversi.angelusMichael
  caputMalorumPerInfluxumInteriorem     := fun _ => False
  caputMalorumPerSimilitudinemMalitiae  := fun x => x = EntitasUniversi.panisSubstantia
  caputOmniumMalorumOmniTempore         := fun _ => False

  habetScientiamCreatam                  := fun x => x = EntitasUniversi.homo petrusViator
  habetScientiamDivinam                  := fun x => x = EntitasUniversi.deusActusPurus
  intellectusHumanusFrustra              := False
  habetScientiamBeatam                   := fun x => x = EntitasUniversi.homo petrusViator
  reductioIntellectusAdActum             := True
  habetScientiamInfusam                  := fun x => x = EntitasUniversi.homo petrusViator
  perfectioIntellectusPossibilis         := True
  habetScientiamAcquisitam               := fun x => x = EntitasUniversi.homo petrusViator
  intellectusAgensAbstractioAPhantasmate := True
  ignorantiaAnteAcquisitionem            := False

  obiectioHold  := fun _ _ => False
  sedContraHold := fun _ j => j = 1
  respondeoHold := fun _ => True
  responsioHold := fun _ _ => True
  nexusResolvit := fun _ => True

/-! ### 1. Objection Mutant (`III.q7.a1`): Denial of Habitual Grace in Christ's Soul -/

/-- Objection (`ST III, q. 7, a. 1, obj. 1-3`): Christ's human soul needed no created habitual grace
because of the hypostatic union to the Word. -/
def OBJ_III_q7_a1_nulla_gratia_habitualis (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  ¬ M.gratiaHabitualisInAnima M.animaChristi

theorem OBJ_III_q7_a1_nulla_gratia_habitualis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q7_a1_nulla_gratia_habitualis M := by
  intro M hB hMut
  exact hMut (thm_III_q7_a1 M hB).2.1

theorem OBJ_III_q7_a1_nulla_gratia_habitualis_counterfeit_sat :
    ∃ M_counter, OBJ_III_q7_a1_nulla_gratia_habitualis M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterfactualState with gratiaHabitualisInAnima := fun _ => False }, id, ?_⟩
  intro hB
  exact (thm_III_q7_a1 _ hB).2.1

/-! ### 2. Objection Mutant (`III.q7.a3`): Attribution of Theological Faith to Christ -/

/-- Objection (`ST III, q. 7, a. 3, obj. 1-3`): Christ possessed the theological virtue of faith
despite enjoying the beatific vision from conception. -/
def OBJ_III_q7_a3_christus_habuit_fidem (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.virtusInChristo VirtusChristologica.fides

theorem OBJ_III_q7_a3_christus_habuit_fidem_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q7_a3_christus_habuit_fidem M := by
  intro M hB hMut
  exact (thm_III_q7_a3 M hB).2.1 hMut

theorem OBJ_III_q7_a3_christus_habuit_fidem_counterfeit_sat :
    ∃ M_counter, OBJ_III_q7_a3_christus_habuit_fidem M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterfactualState with virtusInChristo := fun _ => True }, trivial, ?_⟩
  intro hB
  exact (thm_III_q7_a3 _ hB).2.1 trivial

/-! ### 3. Counter-Position Mutant (`III.q7.a12`): Intrinsic Increase of Christ's Habitual Grace -/

/-- Counter-position (`ST III, q. 7, a. 12, obj. 1-3`): Christ's habitual grace could increase
intrinsically in habit rather than solely in outward manifestation of works. -/
def MUT_q7_a12_gratia_christi_potest_augeri (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.gratiaHabitualisPotestAugeri

theorem MUT_q7_a12_gratia_christi_potest_augeri_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q7_a12_gratia_christi_potest_augeri M := by
  intro M hB hMut
  exact (thm_III_q7_a12 M hB).2.1 hMut

theorem MUT_q7_a12_gratia_christi_potest_augeri_counterfeit_sat :
    ∃ M_counter, MUT_q7_a12_gratia_christi_potest_augeri M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterfactualState with gratiaHabitualisPotestAugeri := True }, trivial, ?_⟩
  intro hB
  exact (thm_III_q7_a12 _ hB).2.1 trivial

/-! ### 4. Counter-Position Mutant (`III.q8.a5`): Real Separation of Personal and Capital Grace -/

/-- Counter-position (`ST III, q. 8, a. 5, obj. 1-3`): Christ's capital grace as Head of the Church
is really distinct from (not `idemRe` with) His personal habitual grace. -/
def MUT_q8_a5_gratia_capitis_non_idem_re (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  ¬ M.distinctioGratiae.idemRe M.ratioGratiaeHabitualis M.ratioGratiaeCapitis

theorem MUT_q8_a5_gratia_capitis_non_idem_re_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q8_a5_gratia_capitis_non_idem_re M := by
  intro M hB hMut
  exact hMut (thm_III_q8_a5 M hB).2.1

theorem MUT_q8_a5_gratia_capitis_non_idem_re_counterfeit_sat :
    ∃ M_counter, MUT_q8_a5_gratia_capitis_non_idem_re M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterfactualState with
            distinctioGratiae := { idemRe := fun _ _ => False, differensRatione := fun a b => a ≠ b } },
          id, ?_⟩
  intro hB
  exact (thm_III_q8_a5 _ hB).2.1

/-! ### 5. Objection Mutant (`III.q8.a6`): Ministerial Interior Influx of Grace -/

/-- Objection (`ST III, q. 8, a. 6, obj. 1-3`): Ecclesiastical ministers exercise interior influx
of grace as proper heads of the Church rather than exterior ministerial governance. -/
def OBJ_III_q8_a6_minister_influit_interius (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.influxusInteriorGratiae M.ministerEcclesiae

theorem OBJ_III_q8_a6_minister_influit_interius_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q8_a6_minister_influit_interius M := by
  intro M hB hMut
  exact (thm_III_q8_a6 M hB).2.2.1 hMut

theorem OBJ_III_q8_a6_minister_influit_interius_counterfeit_sat :
    ∃ M_counter, OBJ_III_q8_a6_minister_influit_interius M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterfactualState with influxusInteriorGratiae := fun _ => True }, trivial, ?_⟩
  intro hB
  exact (thm_III_q8_a6 _ hB).2.2.1 trivial

/-! ### 6. Objection Mutant (`III.q9.a1`): Apollinarian-Leaning Denial of Created Knowledge -/

/-- Objection (`ST III, q. 9, a. 1, obj. 1-3`): Christ possessed only uncreated Divine knowledge
and no created human knowledge. -/
def OBJ_III_q9_a1_sola_scientia_divina (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  ¬ M.habetScientiamCreatam M.animaChristi

theorem OBJ_III_q9_a1_sola_scientia_divina_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q9_a1_sola_scientia_divina M := by
  intro M hB hMut
  exact hMut (thm_III_q9_a1 M hB).2.2.1

theorem OBJ_III_q9_a1_sola_scientia_divina_counterfeit_sat :
    ∃ M_counter, OBJ_III_q9_a1_sola_scientia_divina M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterfactualState with habetScientiamCreatam := fun _ => False }, id, ?_⟩
  intro hB
  exact (thm_III_q9_a1 _ hB).2.2.1

/-! ### 7. Counter-Position Mutant (`III.q9.a4`): Prior Ignorance in Christ's Acquired Knowledge -/

/-- Counter-position (`ST III, q. 9, a. 4, obj. 1-3` / Agnoetae): Christ's acquired experimental
knowledge presupposed prior ignorance in His human intellect. -/
def MUT_q9_a4_ignorantia_in_acquisitione (M : III_Q07_Q09_DeIncarnationeState) : Prop :=
  M.ignorantiaAnteAcquisitionem

theorem MUT_q9_a4_ignorantia_in_acquisitione_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q9_a4_ignorantia_in_acquisitione M := by
  intro M hB hMut
  exact (thm_III_q9_a4 M hB).2.2.2.1 hMut

theorem MUT_q9_a4_ignorantia_in_acquisitione_counterfeit_sat :
    ∃ M_counter, MUT_q9_a4_ignorantia_in_acquisitione M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterfactualState with ignorantiaAnteAcquisitionem := True }, trivial, ?_⟩
  intro hB
  exact (thm_III_q9_a4 _ hB).2.2.2.1 trivial

end FormalSumma.Mutants.III_Q07_Q09_DeIncarnationeMutants
