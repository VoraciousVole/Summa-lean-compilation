import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q27_Q31_DePassionibus

/-!
@provenance st_id="I-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "QuoadNos", "Ratio", "Ens", "Virtus"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for cluster I_II_Q27_Q31_DePassionibus (ST I-II, qq. 27–31: 3 OBJ-* objection mutants and 4 MUT-* historical counter-position mutants). For every mutant, proves both refutation under RespondeoBody and counterfeit satisfiability with ¬ RespondeoBody, without importing the Model witness."
-/

namespace FormalSumma.Mutants.I_II_Q27_Q31_DePassionibusMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q27_Q31_DePassionibus
open FormalSumma.Adjudicated.I_II_Q27_Q31_DePassionibus

/-! ## Standalone Base State for Minimal Single-Point Counterfeit Witnesses -/

private def baseModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/--
Standalone base `I_II_Q27_Q31_DePassionibusState` over `Ω₀` used solely to construct minimal
counterfeit witnesses (`Mutant M ∧ ¬ RespondeoBody M`) independently of `I_II_Q27_Q31_DePassionibusModel`.
-/
private def baseState : I_II_Q27_Q31_DePassionibusState where
  ip := defaultIP
  U := EntitasUniversi
  onto := omega0Ontologia
  modalis := baseModalis
  deus := .deusActusPurus
  distinctioBonumPulchrum :=
    ⟨fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus, fun a b => a ≠ b⟩
  distinctioEnsVerumBonum :=
    ⟨fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus, fun a b => a ≠ b⟩

  extasisAmorisQual :=
    { simpliciter  := fun s => s = .amorAmicitiae
      secundumQuid := fun r s => r = .extrinsecumBonumSibi ∧ s = .amorConcupiscentiae }
  odiumFortiusAmoreQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ =>
        r = .magisSensibileQuoadNos ∨ r = .comparatumAdMaioremAmorem }
  delectatioInTemporeQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .perAccidensMutabileBonum }
  delectatioSpiritualisQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .corporalisVehementiorQuoadNos }
  delectatioNonNaturalisQual :=
    { simpliciter  := fun _ => petrusViator = paulusViator
      secundumQuid := fun r _ => r = .connaturalisHuicIndividuoExCorruptione }

  hasDisputatioEdge  := fun a e => e ∈ (disputatioOf a).edges
  hasDirectRespNode  := fun a n => n ∈ (disputatioOf a).directResp
  disputatioCounts   := fun a => ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)
  graph_I_II_q27_a3  := disputatioOf .I_II_q27_a3
  target_q27_a3      := disputatioTarget_I_II_q27_a3
  directResp_q27_a3  := fun o => o = .obj1
  graph_I_II_q28_a5  := disputatioOf .I_II_q28_a5
  target_q28_a5      := disputatioTarget_Res0
  directResp_q28_a5  := fun o => o = .obj1 ∨ o = .obj2 ∨ o = .obj3
  graph_I_II_q29_a1  := disputatioOf .I_II_q29_a1
  rel_q29_a1         := disputatioRel_I_II_q29_a1
  graph_I_II_q29_a3  := disputatioOf .I_II_q29_a3
  target_q29_a3      := disputatioTarget_Res2
  directResp_q29_a3  := fun o => o = .obj1
  graph_I_II_q29_a4  := disputatioOf .I_II_q29_a4
  target_q29_a4      := disputatioTarget_Res2
  directResp_q29_a4  := fun o => o = .obj1
  graph_I_II_q29_a5  := disputatioOf .I_II_q29_a5
  target_q29_a5      := disputatioTarget_Res2
  directResp_q29_a5  := fun o => o = .obj1
  graph_I_II_q29_a6  := disputatioOf .I_II_q29_a6
  rel_q29_a6         := disputatioRel_I_II_q29_a6
  graph_I_II_q31_a7  := disputatioOf .I_II_q31_a7
  target_q31_a7      := disputatioTarget_Res0
  directResp_q31_a7  := fun o => o = .obj1 ∨ o = .obj2 ∨ o = .obj3

  appetitusEstVisPassiva                       := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  obiectumAmorisEstCausaMotus                  := (stepGratia paulusViator).graceAndHabits.charity = true
  bonumEstPropriaCausaAmoris                   := petrusViator.graceAndHabits.charity = true
  amorImportatConnaturalitatem                 := petrusViator.graceAndHabits.synderesis = true
  pulchrumQuietaturInAspectu                   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  malumPerSeEstCausaAmoris                     := petrusViator = paulusViator

  bonumEstObiectumAppetitusUtApprehensum       := paulusViator.graceAndHabits.synderesis = true
  cognitioEstCausaAmorisUtConditioObiecti      := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  cognitioImperfectaSufficitAdAmorem           := paulusViator ∈ Ω₀.agents
  amorPraeceditOmnemCognitionem                := paulusViator.graceAndHabits.charity = true

  similitudoProprieEstCausaAmoris              := petrusViator.statusViae = paulusViator.statusViae
  similitudoCausatAmorem                       := fun _ _ => petrusViator.graceAndHabits.charity = true
  odiumInterSimilesPropterImpedimentumPerAccidens := (stepActus petrusViator false true).graceAndHabits.charity = false
  similitudoPerSeCausatOdium                   := omega0Ontologia.habetPotentiamPass .deusActusPurus

  omnisAliaPassioPraesupponitAmorem            := (stepGratia paulusViator).graceAndHabits.charity = true
  aliquaPassioParticCausatAmoremParticularem   := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  aliquaAliaPassioEstCausaUniversalisAmoris    := paulusViator.graceAndHabits.sanctifyingGrace = true

  unioAmantisEtAmatiDuplex                     := fun _ => petrusViator.graceAndHabits.charity = true
  unioRealisCausaturEffectiveAbAmore           := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  unioAffectusEstFormaliterIpseAmor            := petrusViator.graceAndHabits.infusedVirtues = true
  apprehensioUnitatisPraeceditAmorem           := petrusViator.graceAndHabits.synderesis = true

  mutuaInhaesioSecundumApprehensionem          := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  mutuaInhaesioSecundumAppetitum               := petrusViator.graceAndHabits.charity = true
  scrutatioIntimorumAmati                      := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  redamatioMutuaInAmicitia                     := petrusViator ≠ paulusViator
  mutuaInhaesioEstTantumSuperficialis          := petrusViator = paulusViator

  extasisEstExtraSePoni                        := (stepGratia paulusViator).graceAndHabits.charity = true
  extasisApprehensivaDispositiveExAmore        := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  extasisAppetitivaDirecteExAmore              := petrusViator.graceAndHabits.charity = true

  zelusExIntensioneAmoris                      := petrusViator.graceAndHabits.charity = true
  zelusConcupiscentiaeRepellitImpedimentum     := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  zelusAmicitiaeProBonoAmiciEtDei              := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  zelusSemperEstVitiumInvidiae                 := paulusViator.graceAndHabits.acquiredJustice = true

  amorBoniConvenientisPerficitAmantem          := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  amorBoniNonConvenientisLaedit                := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  amorLaeditMaterialiterPerExcessumOrgani      := omega0Ontologia.materiaPrima (.homo petrusViator)
  effectusProximusAmoris                       := fun _ => omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens
  amorBoniConvenientisFormaliterLaedit         := (stepActus petrusViator false true).graceAndHabits.charity = true

  omneAgensAgitPropterFinem                    := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  finisEstBonumDesideratumEtAmatum             := petrusViator.graceAndHabits.charity = true
  omneAgensAgitExAliquoAmore                   := Ω₀.agents.length > 1
  aliquodAgensAgitSineOmniAmore                := omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCompositaRationalis

  amorEstConsonantiaOdiumDissonantia           := petrusViator ≠ paulusViator
  malumEstObiectumEtCausaOdii                  := (stepActus petrusViator false true).graceAndHabits.charity = false
  bonumSubRationeBoniEstObiectumOdii           := petrusViator = paulusViator

  repugnantiaExOppositioneAdConveniens         := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  amorPriorEstOdio                             := petrusViator.graceAndHabits.charity = true
  omneOdiumExAmoreCausatur                     := (stepGratia paulusViator).graceAndHabits.charity = true
  odiumPraeceditOmnemAmorem                    := paulusViator.graceAndHabits.charity = true

  effectusNonFortiorSuaCausa                   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  amorSimpliciterFortiorOdio                   := petrusViator.graceAndHabits.charity = true
  recessusAMaloOrdinaturAdBonum                := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true

  nemoPerSeOditSeipsum                         := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  malumEstPraeterVoluntatem                    := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  odiumSuiPerAccidens                          := fun _ => omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  homoMaximeEstMens                            := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis

  bonumUtBonumOdioHaberiPotest                 := petrusViator = paulusViator
  ensEtVerumInUniversaliOdioHaberiPotest       := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  veritasParticularisOdibilis                  := fun _ => paulusViator.graceAndHabits.acquiredJustice = false

  appetitusSensitivusAttingitIntentionemUniv   := omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCompositaRationalis
  odiumSensitivumAttingitNaturamCommunem       := omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCorporeaBruta
  odiumIntellectivumAttingitUtroqueModo        := omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis
  iraSemperAdSingulare                         := petrusViator ∈ Ω₀.agents

  concupiscentiaEstAppetitusDelectabilisSens   := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  bonumSensibileEstBonumTotiusConiuncti        := omega0Ontologia.materiaPrima (.homo petrusViator)
  concupiscentiaProprieInAppetituSensitivo     := omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCorporeaBruta
  concupiscentiaProprieEstInVoluntate          := omega0Ontologia.gradus .habitusQualitasInhaerens = .substantiaCompositaRationalis

  diversitasMaterialisFacitDiffNumero          := omega0Ontologia.materiaPrima (.homo paulusViator)
  diversitasActivaeVirtutisFacitDiffSpeciei    := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  concupiscentiaEstPassioSpecialis             := omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens
  concupiscentiaNonDiffertSpecieAbAmoreEtDel   := petrusViator = paulusViator

  concupiscentiaDistinguitur                   := fun _ => omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  concupiscentiaNaturalisCommunisAnimalibus    := omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCorporeaBruta
  cupiditasNonNaturalisPropriaHominum          := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis

  concupiscentiaNaturalisInfinitaInActu        := omega0Ontologia.habetPotentiamPass .deusActusPurus
  concupiscentiaNaturalisInfinitaPerSuccession := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  concupiscentiaNonNaturalisInfinita           := omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis
  concupiscentiaFinisInfinita                  := petrusViator.graceAndHabits.charity = true
  concupiscentiaAdFinemFinita                  := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true

  delectatioEstPassioAnimae                    := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  delectatioEstMotusExApprehensioneSensitiva   := omega0Ontologia.materiaPrima (.homo petrusViator)
  delectatioConsistitInFactumEsse              := petrusViator.graceAndHabits.charity = true
  delectatioEstGeneratioImperfecta             := petrusViator = paulusViator

  tempusEstNumerusSuccessivorum                := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  delectatioInBonoIntransmutabiliExtraTempus   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus

  gaudiumEstSpeciesDelectationis               := petrusViator.graceAndHabits.charity = true
  gaudiumConsequiturRationem                   := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  brutaHabentGaudium                           := omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCompositaRationalis
  delectatioEstInPlusQuamGaudium               := Ω₀.agents.length > 1

  gaudiumEstInAppetituIntellectivo             := petrusViator.graceAndHabits.synderesis = true
  delectatioCorporalisInVoluntate              := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  delectatioSensitivaCumTransmutationeCorp     := omega0Ontologia.materiaPrima (.homo paulusViator)
  delectatioIntellectivaSimplexMotusVoluntatis := (stepGratia paulusViator).graceAndHabits.charity = true

  delectatioSpiritualisIntimiorPerfectiorFirm  := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  delectatioActionisIntellectivaeMaiorSensib   := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis

  delectatioVisusMaximaRationeCognitionis      := petrusViator.graceAndHabits.synderesis = true
  delectatioTactusMaximaRationeUtilitatis      := omega0Ontologia.materiaPrima (.homo petrusViator)
  delectatioTactusSimpliciterMaiorInfraSens    := omega0Ontologia.materiaPrima (.homo paulusViator)
  delectatioVisusPotiorUtDeservitIntellectui   := omega0Ontologia.formaSubstantialis (.homo petrusViator)

  naturaInHomineSecundumRationemEtCorpus       :=
    omega0Ontologia.formaSubstantialis (.homo petrusViator) ∧ omega0Ontologia.materiaPrima (.homo petrusViator)
  corruptioCorporisVelAnimaeCausatConnat       := omega0Ontologia.habetPotentiamPass (.homo paulusViator)

  delectatioProportionaturQuieti               := christusComprehensorHumanitas.statusViae = .comprehensorBeatus
  duaeDelectationesContrariaeExContrTerminis   := petrusViator ≠ paulusViator
  omnisDelectatioCaretContrario                := petrusViator = paulusViator

/-! ## Objection Mutants (`OBJ-*`) -/

/--
`OBJ_MalumPerSeEstCausaAmoris` (`ST I-II, q. 27, a. 1, obj. 1` & `q. 29, a. 2, obj. 1`):
Claims that evil *per se* can be the proper cause of love and that hatred precedes all love.
-/
def OBJ_MalumPerSeEstCausaAmoris (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.malumPerSeEstCausaAmoris ∧ M.odiumPraeceditOmnemAmorem

theorem OBJ_MalumPerSeEstCausaAmoris_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_MalumPerSeEstCausaAmoris M := by
  intro M hB hMut
  exact (thm_I_II_q27_a1 M hB).2.2.2.2.2.2.2.1 hMut.1

theorem OBJ_MalumPerSeEstCausaAmoris_counterfeit_sat :
    ∃ M_counter, OBJ_MalumPerSeEstCausaAmoris M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q27_Q31_DePassionibusState :=
    { baseState with
      malumPerSeEstCausaAmoris := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
      odiumPraeceditOmnemAmorem := (stepGratia paulusViator).graceAndHabits.charity = true }
  have hMut : OBJ_MalumPerSeEstCausaAmoris M_counter :=
    ⟨fun h => EntitasUniversi.noConfusion h, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_MalumPerSeEstCausaAmoris_refuted M_counter hB hMut

/--
`OBJ_ExtasisConcupiscentiaeSimpliciter` (`ST I-II, q. 28, a. 3, obj. 2`):
Collapses the *simpliciter* vs. *secundum quid* distinction on ecstasy, claiming
that *amor concupiscentiae* produces ecstasy *simpliciter*.
-/
def OBJ_ExtasisConcupiscentiaeSimpliciter (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.extasisAmorisQual.simpliciter .amorConcupiscentiae

theorem OBJ_ExtasisConcupiscentiaeSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_ExtasisConcupiscentiaeSimpliciter M := by
  intro M hB hMut
  exact (thm_I_II_q28_a3 M hB).2.2.2.2.1.1 hMut

theorem OBJ_ExtasisConcupiscentiaeSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_ExtasisConcupiscentiaeSimpliciter M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q27_Q31_DePassionibusState :=
    { baseState with
      extasisAmorisQual :=
        { baseState.extasisAmorisQual with
          simpliciter := fun s => s = .amorAmicitiae ∨ s = .amorConcupiscentiae } }
  have hMut : OBJ_ExtasisConcupiscentiaeSimpliciter M_counter := Or.inr rfl
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_ExtasisConcupiscentiaeSimpliciter_refuted M_counter hB hMut

/--
`OBJ_ConcupiscentiaInVoluntateEtInfinitaInActu` (`ST I-II, q. 30, a. 1, obj. 1` & `q. 30, a. 4, obj. 1`):
Claims that concupiscence properly resides in the intellectual will and that natural
concupiscence is actually infinite.
-/
def OBJ_ConcupiscentiaInVoluntateEtInfinitaInActu
    (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.concupiscentiaProprieEstInVoluntate ∧ M.concupiscentiaNaturalisInfinitaInActu

theorem OBJ_ConcupiscentiaInVoluntateEtInfinitaInActu_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_ConcupiscentiaInVoluntateEtInfinitaInActu M := by
  intro M hB hMut
  exact (thm_I_II_q30_a1 M hB).2.2.2.1 hMut.1

theorem OBJ_ConcupiscentiaInVoluntateEtInfinitaInActu_counterfeit_sat :
    ∃ M_counter, OBJ_ConcupiscentiaInVoluntateEtInfinitaInActu M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q27_Q31_DePassionibusState :=
    { baseState with
      concupiscentiaProprieEstInVoluntate :=
        omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
      concupiscentiaNaturalisInfinitaInActu :=
        omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCorporeaBruta }
  have hMut : OBJ_ConcupiscentiaInVoluntateEtInfinitaInActu M_counter := ⟨rfl, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact OBJ_ConcupiscentiaInVoluntateEtInfinitaInActu_refuted M_counter hB hMut

/-! ## Historical Counter-Position Mutants (`MUT-*`) -/

/--
`MUT_StoicApathiaLoveWoundsFormaliter` (Radical Stoic anti-passionism):
Denies that love of a fitting good formally perfects the lover (`ST I-II, q. 28, a. 5`)
and claims that love of a fitting good formally harms the lover.
-/
def MUT_StoicApathiaLoveWoundsFormaliter (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  ¬ M.amorBoniConvenientisPerficitAmantem ∧ M.amorBoniConvenientisFormaliterLaedit

theorem MUT_StoicApathiaLoveWoundsFormaliter_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_StoicApathiaLoveWoundsFormaliter M := by
  intro M hB hMut
  exact hMut.1 (thm_I_II_q28_a5 M hB).2.1

theorem MUT_StoicApathiaLoveWoundsFormaliter_counterfeit_sat :
    ∃ M_counter, MUT_StoicApathiaLoveWoundsFormaliter M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q27_Q31_DePassionibusState :=
    { baseState with
      amorBoniConvenientisPerficitAmantem :=
        (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = true
      amorBoniConvenientisFormaliterLaedit :=
        omega0Ontologia.habetPotentiamPass (.homo paulusViator) }
  have hMut : MUT_StoicApathiaLoveWoundsFormaliter M_counter :=
    ⟨fun h => Bool.noConfusion h, fun h => EntitasUniversi.noConfusion h⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_StoicApathiaLoveWoundsFormaliter_refuted M_counter hB hMut

/--
`MUT_ManicheanDualismOdiumFortiusSimpliciter` (Manichean dualism of autonomous evil):
Claims hatred is *simpliciter* stronger than love (`ST I-II, q. 29, a. 3`), denies love is
*simpliciter* stronger than hatred, and claims good as good can be hated (`ST I-II, q. 29, a. 5`).
-/
def MUT_ManicheanDualismOdiumFortiusSimpliciter
    (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.odiumFortiusAmoreQual.simpliciter () ∧
  ¬ M.amorSimpliciterFortiorOdio ∧
  M.bonumUtBonumOdioHaberiPotest

theorem MUT_ManicheanDualismOdiumFortiusSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_ManicheanDualismOdiumFortiusSimpliciter M := by
  intro M hB hMut
  exact (thm_I_II_q29_a3 M hB).2.2.2.1.1 hMut.1

theorem MUT_ManicheanDualismOdiumFortiusSimpliciter_counterfeit_sat :
    ∃ M_counter, MUT_ManicheanDualismOdiumFortiusSimpliciter M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q27_Q31_DePassionibusState :=
    { baseState with
      odiumFortiusAmoreQual :=
        { baseState.odiumFortiusAmoreQual with
          simpliciter := fun _ => petrusViator.statusViae = .inVia }
      amorSimpliciterFortiorOdio := paulusViator.graceAndHabits.charity = true
      bonumUtBonumOdioHaberiPotest :=
        omega0Ontologia.gradus .habitusQualitasInhaerens = .accidensInhaerens }
  have hMut : MUT_ManicheanDualismOdiumFortiusSimpliciter M_counter :=
    ⟨rfl, fun h => Bool.noConfusion h, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_ManicheanDualismOdiumFortiusSimpliciter_refuted M_counter hB hMut

/--
`MUT_EpicureanHedonismCorporeaMaiorSimpliciter` (Sensualist hedonism):
Denies spiritual pleasure's superiority *simpliciter* (`ST I-II, q. 31, a. 5`),
rejecting `IP-0275` and asserting bodily vehemence holds *simpliciter* rather than *quoad nos*.
-/
def MUT_EpicureanHedonismCorporeaMaiorSimpliciter
    (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  ¬ M.ip.ip_0275_delectatio_actus_perfecti_gaudium_et_ordo_spiritualis ∧
  ¬ M.delectatioSpiritualisIntimiorPerfectiorFirm ∧
  M.delectatioSpiritualisQual.simpliciter ()

theorem MUT_EpicureanHedonismCorporeaMaiorSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_EpicureanHedonismCorporeaMaiorSimpliciter M := by
  intro M hB hMut
  exact hMut.1 hB.1.2.2.2.2

theorem MUT_EpicureanHedonismCorporeaMaiorSimpliciter_counterfeit_sat :
    ∃ M_counter, MUT_EpicureanHedonismCorporeaMaiorSimpliciter M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q27_Q31_DePassionibusState :=
    { baseState with
      ip :=
        { defaultIP with
          ip_0275_delectatio_actus_perfecti_gaudium_et_ordo_spiritualis := petrusViator = paulusViator
          bridge_ip_0275_delectatio_et_actus_purus := fun h => absurd h omega0_non_trivial_agents }
      delectatioSpiritualisIntimiorPerfectiorFirm :=
        paulusViator.graceAndHabits.sanctifyingGrace = true
      delectatioSpiritualisQual :=
        { baseState.delectatioSpiritualisQual with
          simpliciter := fun _ =>
            omega0Ontologia.gradus .animalIrrationaleBrutum = .substantiaCorporeaBruta } }
  have hMut : MUT_EpicureanHedonismCorporeaMaiorSimpliciter M_counter :=
    ⟨omega0_non_trivial_agents, fun h => Bool.noConfusion h, rfl⟩
  refine ⟨M_counter, hMut, ?_⟩
  intro hB
  exact MUT_EpicureanHedonismCorporeaMaiorSimpliciter_refuted M_counter hB hMut

/--
`MUT_BijectiveDisputatioCollapseQ27A3` (Dialectical flattening):
Flattens the non-bijective *Disputatio* structure of `I-II.q27.a3` (`4 OBJ, 3 RES, DirectResp: OBJ_1`)
into a bijective signature.
-/
def MUT_BijectiveDisputatioCollapseQ27A3 (M : I_II_Q27_Q31_DePassionibusState) : Prop :=
  M.graph_I_II_q27_a3.bijective = true

theorem MUT_BijectiveDisputatioCollapseQ27A3_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_BijectiveDisputatioCollapseQ27A3 M := by
  intro M hB hMut
  have hF := (thm_I_II_q27_a3 M hB).2.2.2.2.2.1
  rw [hMut] at hF
  cases hF

theorem MUT_BijectiveDisputatioCollapseQ27A3_counterfeit_sat :
    ∃ M_counter, MUT_BijectiveDisputatioCollapseQ27A3 M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q27_Q31_DePassionibusState :=
    { baseState with
      graph_I_II_q27_a3 := { disputatioOf .I_II_q27_a3 with bijective := true } }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact MUT_BijectiveDisputatioCollapseQ27A3_refuted M_counter hB rfl

end FormalSumma.Mutants.I_II_Q27_Q31_DePassionibusMutants
