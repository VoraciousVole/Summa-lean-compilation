import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q27_Q31_DePassionibus

/-!
@provenance st_id="I-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "SecundumSe", "QuoadNos", "Ratio", "Ens", "Esse", "Substantia", "Accidens", "Natura", "Virtus", "Intentio", "Fruitio", "Possibile"]
@english_summary "Canonical non-trivial Ω₀ model witness for cluster I_II_Q27_Q31_DePassionibus (ST I-II, qq. 27–31, 28 articles on love, hatred, concupiscence, and delight), instantiating I_II_Q27_Q31_DePassionibusState over Ω₀, omega0Ontologia, petrusViator, and paulusViator, and proving RespondeoBody witnessState cleanly with zero unproven placeholders."
-/

namespace FormalSumma.Models.I_II_Q27_Q31_DePassionibusModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q27_Q31_DePassionibus
open FormalSumma.Adjudicated.I_II_Q27_Q31_DePassionibus

/-! ## Canonical Ω₀ Grounding Definitions -/

/-- Canonical model universe anchored directly to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
Three-tier Thomistic modality anchored over `Ω₀`:
separates absolute necessity (`False` for contingent creaturely passions) from
suppositional necessity, fittingness (`conveniens`), and possibility.
-/
def omega0Modalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Conceptual vs. real distinction for *bonum* and *pulchrum* grounded in God's simple essence. -/
def distinctioBonumPulchrumOmega0 : DistinctioReEtRatione Ratio where
  idemRe := fun a b =>
    (a.nomen = "bonum" ∧ b.nomen = "pulchrum" ∧
      omega0Ontologia.esseIdemCumEssentia .deusActusPurus) ∨ a = b
  differensRatione := fun a b => a.nomen ≠ b.nomen

/-- Conceptual vs. real distinction for *ens*, *verum*, and *bonum* grounded in `omega0Ontologia`. -/
def distinctioEnsVerumBonumOmega0 : DistinctioReEtRatione Ratio where
  idemRe := fun a b =>
    ((a.nomen = "ens" ∨ a.nomen = "verum") ∧ b.nomen = "bonum" ∧
      omega0Ontologia.esseIdemCumEssentia .deusActusPurus) ∨ a = b
  differensRatione := fun a b => a.nomen ≠ b.nomen

/--
Adjudicated `I_II_Q27_Q31_DePassionibusState` instantiated directly over `Ω₀`,
`omega0Ontologia`, `.deusActusPurus`, `petrusViator` (with `charity = true`),
and `paulusViator` (in via with `charity = false`).
-/
def witnessState : I_II_Q27_Q31_DePassionibusState where
  ip := defaultIP
  U := EntitasUniversi
  onto := omega0Ontologia
  modalis := omega0Modalis
  deus := .deusActusPurus
  distinctioBonumPulchrum := distinctioBonumPulchrumOmega0
  distinctioEnsVerumBonum := distinctioEnsVerumBonumOmega0

  -- QualifiedPred operators (Kernel `simpliciter` vs. `secundumQuid`)
  extasisAmorisQual :=
    { simpliciter  := fun s => s = .amorAmicitiae ∧ petrusViator ∈ Ω₀.agents
      secundumQuid := fun r s => r = .extrinsecumBonumSibi ∧ s = .amorConcupiscentiae }
  odiumFortiusAmoreQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ =>
        (r = .magisSensibileQuoadNos ∨ r = .comparatumAdMaioremAmorem) ∧
        omega0Ontologia.habetPotentiamPass (.homo paulusViator) }
  delectatioInTemporeQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ =>
        r = .perAccidensMutabileBonum ∧
        omega0Ontologia.habetPotentiamPass (.homo petrusViator) }
  delectatioSpiritualisQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ =>
        r = .corporalisVehementiorQuoadNos ∧
        omega0Ontologia.habetPotentiamPass (.homo paulusViator) }
  delectatioNonNaturalisQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r _ =>
        r = .connaturalisHuicIndividuoExCorruptione ∧
        omega0Ontologia.habetPotentiamPass (.homo paulusViator) }

  -- Many-to-many *Disputatio* interface (preserving all 8 `[NON-BIJ]` articles)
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

  -- Question 27: De causa amoris (`I-II.q27.a1`–`a4`)
  appetitusEstVisPassiva                       := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  obiectumAmorisEstCausaMotus                  := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  bonumEstPropriaCausaAmoris                   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  amorImportatConnaturalitatem                 := ∀ a ∈ Ω₀.agents, a.statusViae = .inVia
  pulchrumQuietaturInAspectu                   := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  malumPerSeEstCausaAmoris                     := petrusViator = paulusViator

  bonumEstObiectumAppetitusUtApprehensum       := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  cognitioEstCausaAmorisUtConditioObiecti      := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  cognitioImperfectaSufficitAdAmorem           := ∃ a ∈ Ω₀.agents, a.statusViae = .inVia
  amorPraeceditOmnemCognitionem                := paulusViator.graceAndHabits.charity = true

  similitudoProprieEstCausaAmoris              := petrusViator.statusViae = paulusViator.statusViae
  similitudoCausatAmorem                       := fun m s =>
    (m = .actualisFormae ∧ s = .amorAmicitiae ∧ petrusViator.statusViae = paulusViator.statusViae) ∨
    (m = .potentialisAdActum ∧ s = .amorConcupiscentiae ∧ omega0Ontologia.habetPotentiamPass (.homo paulusViator))
  odiumInterSimilesPropterImpedimentumPerAccidens := petrusViator ≠ paulusViator
  similitudoPerSeCausatOdium                   := petrusViator = paulusViator

  omnisAliaPassioPraesupponitAmorem            := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  aliquaPassioParticCausatAmoremParticularem   := ∃ a ∈ Ω₀.agents, a.statusViae = .inVia
  aliquaAliaPassioEstCausaUniversalisAmoris    := omega0Ontologia.habetPotentiamPass .deusActusPurus

  -- Question 28: De effectibus amoris (`I-II.q28.a1`–`a6`)
  unioAmantisEtAmatiDuplex                     := fun m =>
    (m = .unioRealis ∨ m = .unioAffectus) ∧ petrusViator ∈ Ω₀.agents
  unioRealisCausaturEffectiveAbAmore           := petrusViator ∈ Ω₀.agents
  unioAffectusEstFormaliterIpseAmor            := petrusViator.graceAndHabits.charity = true
  apprehensioUnitatisPraeceditAmorem           := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true

  mutuaInhaesioSecundumApprehensionem          := petrusViator ∈ Ω₀.agents
  mutuaInhaesioSecundumAppetitum               := petrusViator.graceAndHabits.charity = true
  scrutatioIntimorumAmati                      := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  redamatioMutuaInAmicitia                     := petrusViator ≠ paulusViator
  mutuaInhaesioEstTantumSuperficialis          := paulusViator.graceAndHabits.charity = true

  extasisEstExtraSePoni                        := petrusViator ∈ Ω₀.agents
  extasisApprehensivaDispositiveExAmore        := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  extasisAppetitivaDirecteExAmore              := petrusViator.graceAndHabits.charity = true

  zelusExIntensioneAmoris                      := petrusViator.graceAndHabits.charity = true
  zelusConcupiscentiaeRepellitImpedimentum     := petrusViator ≠ paulusViator
  zelusAmicitiaeProBonoAmiciEtDei              := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  zelusSemperEstVitiumInvidiae                 := petrusViator = paulusViator

  amorBoniConvenientisPerficitAmantem          := petrusViator.graceAndHabits.sanctifyingGrace = true
  amorBoniNonConvenientisLaedit                := paulusViator.graceAndHabits.charity = false
  amorLaeditMaterialiterPerExcessumOrgani      := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  effectusProximusAmoris                       := fun _ => petrusViator ∈ Ω₀.agents
  amorBoniConvenientisFormaliterLaedit         := omega0Ontologia.habetPotentiamPass .deusActusPurus

  omneAgensAgitPropterFinem                    := ∀ a ∈ Ω₀.agents, a.statusViae = .inVia
  finisEstBonumDesideratumEtAmatum             := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  omneAgensAgitExAliquoAmore                   := ∀ a ∈ Ω₀.agents, a.statusViae = .inVia
  aliquodAgensAgitSineOmniAmore                := petrusViator = paulusViator

  -- Question 29: De odio (`I-II.q29.a1`–`a6`)
  amorEstConsonantiaOdiumDissonantia           := petrusViator ≠ paulusViator
  malumEstObiectumEtCausaOdii                  := paulusViator.graceAndHabits.charity = false
  bonumSubRationeBoniEstObiectumOdii           := paulusViator.graceAndHabits.charity = true

  repugnantiaExOppositioneAdConveniens         := petrusViator ≠ paulusViator
  amorPriorEstOdio                             := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  omneOdiumExAmoreCausatur                     := petrusViator ∈ Ω₀.agents
  odiumPraeceditOmnemAmorem                    := omega0Ontologia.habetPotentiamPass .deusActusPurus

  effectusNonFortiorSuaCausa                   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  amorSimpliciterFortiorOdio                   := petrusViator.graceAndHabits.charity = true
  recessusAMaloOrdinaturAdBonum                := ∀ a ∈ Ω₀.agents, a.statusViae = .inVia

  nemoPerSeOditSeipsum                         := ∀ a ∈ Ω₀.agents, a.statusViae = .inVia
  malumEstPraeterVoluntatem                    := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  odiumSuiPerAccidens                          := fun m =>
    (m = .bonumSecundumQuidMalumSimpliciter ∨ m = .aestimatioNaturaeSensitivaeProMente) ∧
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  homoMaximeEstMens                            :=
    ∀ a ∈ Ω₀.agents, omega0Ontologia.gradus (.homo a) = .substantiaCompositaRationalis

  bonumUtBonumOdioHaberiPotest                 := petrusViator = paulusViator
  ensEtVerumInUniversaliOdioHaberiPotest       := omega0Ontologia.habetPotentiamPass .deusActusPurus
  veritasParticularisOdibilis                  := fun _ =>
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)

  appetitusSensitivusAttingitIntentionemUniv   := paulusViator.graceAndHabits.charity = true
  odiumSensitivumAttingitNaturamCommunem       :=
    omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  odiumIntellectivumAttingitUtroqueModo        :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  iraSemperAdSingulare                         := petrusViator ≠ paulusViator

  -- Question 30: De concupiscentia (`I-II.q30.a1`–`a4`)
  concupiscentiaEstAppetitusDelectabilisSens   := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  bonumSensibileEstBonumTotiusConiuncti        :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  concupiscentiaProprieInAppetituSensitivo     := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  concupiscentiaProprieEstInVoluntate          := omega0Ontologia.habetPotentiamPass .deusActusPurus

  diversitasMaterialisFacitDiffNumero          := petrusViator ≠ paulusViator
  diversitasActivaeVirtutisFacitDiffSpeciei    :=
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta
  concupiscentiaEstPassioSpecialis             := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  concupiscentiaNonDiffertSpecieAbAmoreEtDel   := petrusViator = paulusViator

  concupiscentiaDistinguitur                   := fun m =>
    (m = .naturalis ∨ m = .nonNaturalisCupiditas) ∧
    omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  concupiscentiaNaturalisCommunisAnimalibus    :=
    omega0Ontologia.materiaPrima (.homo petrusViator) ∧
    omega0Ontologia.materiaPrima .panisSubstantia
  cupiditasNonNaturalisPropriaHominum          :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis

  concupiscentiaNaturalisInfinitaInActu        := omega0Ontologia.habetPotentiamPass .deusActusPurus
  concupiscentiaNaturalisInfinitaPerSuccession := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  concupiscentiaNonNaturalisInfinita           :=
    omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis
  concupiscentiaFinisInfinita                  := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  concupiscentiaAdFinemFinita                  := ∃ a ∈ Ω₀.agents, a.statusViae = .inVia

  -- Question 31: De delectatione (`I-II.q31.a1`–`a8`)
  delectatioEstPassioAnimae                    := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  delectatioEstMotusExApprehensioneSensitiva   := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  delectatioConsistitInFactumEsse              := petrusViator ∈ Ω₀.agents
  delectatioEstGeneratioImperfecta             := petrusViator = paulusViator

  tempusEstNumerusSuccessivorum                := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  delectatioInBonoIntransmutabiliExtraTempus   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus

  gaudiumEstSpeciesDelectationis               :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  gaudiumConsequiturRationem                   := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  brutaHabentGaudium                           := omega0Ontologia.materiaPrima .deusActusPurus
  delectatioEstInPlusQuamGaudium               :=
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta

  gaudiumEstInAppetituIntellectivo             :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  delectatioCorporalisInVoluntate              := petrusViator = paulusViator
  delectatioSensitivaCumTransmutationeCorp     := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  delectatioIntellectivaSimplexMotusVoluntatis := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true

  delectatioSpiritualisIntimiorPerfectiorFirm  := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  delectatioActionisIntellectivaeMaiorSensib   :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis

  delectatioVisusMaximaRationeCognitionis      := ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true
  delectatioTactusMaximaRationeUtilitatis      := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  delectatioTactusSimpliciterMaiorInfraSens    := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  delectatioVisusPotiorUtDeservitIntellectui   :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis

  naturaInHomineSecundumRationemEtCorpus       :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis ∧
    omega0Ontologia.materiaPrima (.homo petrusViator)
  corruptioCorporisVelAnimaeCausatConnat       := paulusViator.graceAndHabits.charity = false

  delectatioProportionaturQuieti               := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  duaeDelectationesContrariaeExContrTerminis   := petrusViator ≠ paulusViator
  omnisDelectatioCaretContrario                := omega0Ontologia.habetPotentiamPass .deusActusPurus

/-! ## `@non_trivial_witness`: Domain Cardinality `|D| > 1` and Asymmetry -/

/--
@non_trivial_witness
Proves that the carrier domain over `witnessUniverse = Ω₀` contains strictly more than one
rational agent (`petrusViator ≠ paulusViator`, `|Ω₀.agents| = 2 > 1`), distinct ontological
grades (`deusActusPurus` vs. `homo petrusViator` vs. `panisSubstantia`), and moral-habitual
asymmetry (`petrusViator.graceAndHabits.charity = true`, `paulusViator.graceAndHabits.charity = false`).
-/
theorem witness_agents_distinct : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

theorem witness_domain_card_gt_one :
    ∃ a b : RationalAgentState, a ∈ witnessUniverse.agents ∧ b ∈ witnessUniverse.agents ∧ a ≠ b :=
  ⟨petrusViator, paulusViator, by decide, by decide, omega0_non_trivial_agents⟩

theorem witness_entities_distinct :
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator := by
  decide

theorem witness_charity_asymmetry :
    petrusViator.graceAndHabits.charity = true ∧
    paulusViator.graceAndHabits.charity = false := by
  decide

/-! ## Helper Lemmas over `Ω₀` -/

private theorem omega0_petrus_mem : petrusViator ∈ Ω₀.agents :=
  List.mem_cons_self

private theorem omega0_exists_inVia : ∃ a ∈ Ω₀.agents, a.statusViae = .inVia :=
  ⟨petrusViator, omega0_petrus_mem, rfl⟩

private theorem omega0_all_inVia : ∀ a ∈ Ω₀.agents, a.statusViae = .inVia := by
  intro a ha
  simp [Ω₀] at ha
  rcases ha with rfl | rfl <;> rfl

private theorem omega0_all_synderesis : ∀ a ∈ Ω₀.agents, a.graceAndHabits.synderesis = true := by
  intro a ha
  simp [Ω₀] at ha
  rcases ha with rfl | rfl <;> rfl

private theorem omega0_all_rational_gradus :
    ∀ a ∈ Ω₀.agents, omega0Ontologia.gradus (.homo a) = .substantiaCompositaRationalis := by
  intro _ _
  rfl

private theorem omega0_petrus_passive :
    omega0Ontologia.habetPotentiamPass (.homo petrusViator) := by
  intro h
  cases h

private theorem omega0_paulus_passive :
    omega0Ontologia.habetPotentiamPass (.homo paulusViator) := by
  intro h
  cases h

private theorem omega0_deus_not_passive :
    ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus :=
  fun h => h rfl

private theorem omega0_paulus_not_charity :
    ¬ (paulusViator.graceAndHabits.charity = true) := by
  decide

/-! ## Main Satisfaction Theorem: `RespondeoBody witnessState` -/

/--
@provenance st_id="I-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Fruitio"]
@english_summary "Proves that the canonical Ω₀-grounded state `witnessState` satisfies the entire 28-article `RespondeoBody` conjunction of cluster `I_II_Q27_Q31_DePassionibus`."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_II_Q27_Q31_DePassionibus.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_⟩
  -- DisputatioWellFormed
  · refine ⟨fun _ => rfl, fun _ _ => Iff.rfl, fun _ _ => Iff.rfl,
      rfl, rfl, rfl,
      rfl, rfl, Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl),
      rfl, rfl,
      rfl, rfl, rfl,
      rfl, rfl, rfl,
      rfl, rfl, rfl,
      rfl, rfl,
      rfl, rfl, Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl)⟩
  -- CoreQ27_DeCausaAmoris
  · refine ⟨?_, ?_, ?_, ?_⟩
    -- q27.a1
    · exact ⟨omega0_petrus_passive, rfl, rfl, omega0_all_inVia, rfl,
        Or.inl ⟨rfl, rfl, rfl⟩, (by dsimp [witnessState, distinctioBonumPulchrumOmega0]; decide),
        omega0_non_trivial_agents⟩
    -- q27.a2
    · exact ⟨omega0_all_synderesis, omega0_all_synderesis, omega0_exists_inVia,
        omega0_paulus_not_charity⟩
    -- q27.a3
    · exact ⟨rfl, Or.inl ⟨rfl, rfl, rfl⟩, Or.inr ⟨rfl, rfl, omega0_paulus_passive⟩,
        omega0_non_trivial_agents, omega0_non_trivial_agents⟩
    -- q27.a4
    · exact ⟨rfl, omega0_exists_inVia, omega0_deus_not_passive⟩
  -- CoreQ28_DeEffectibusAmoris
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    -- q28.a1
    · exact ⟨⟨Or.inl rfl, omega0_petrus_mem⟩, ⟨Or.inr rfl, omega0_petrus_mem⟩,
        omega0_petrus_mem, rfl, omega0_all_synderesis⟩
    -- q28.a2
    · exact ⟨omega0_petrus_mem, rfl, omega0_all_synderesis,
        omega0_non_trivial_agents, omega0_paulus_not_charity⟩
    -- q28.a3
    · exact ⟨omega0_petrus_mem, omega0_all_synderesis, rfl,
        ⟨rfl, omega0_petrus_mem⟩, (fun h => by cases h.1), ⟨rfl, rfl⟩⟩
    -- q28.a4
    · exact ⟨rfl, omega0_non_trivial_agents, rfl, omega0_non_trivial_agents⟩
    -- q28.a5
    · exact ⟨rfl, rfl, rfl, omega0_paulus_passive, fun _ => omega0_petrus_mem,
        omega0_deus_not_passive⟩
    -- q28.a6
    · exact ⟨omega0_all_inVia, rfl, omega0_all_inVia, omega0_non_trivial_agents⟩
  -- CoreQ29_DeOdio
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    -- q29.a1
    · exact ⟨omega0_non_trivial_agents, rfl, omega0_paulus_not_charity⟩
    -- q29.a2
    · exact ⟨omega0_non_trivial_agents, rfl, omega0_petrus_mem, omega0_deus_not_passive⟩
    -- q29.a3
    · exact ⟨rfl, rfl, omega0_all_inVia, id,
        ⟨Or.inl rfl, omega0_paulus_passive⟩, ⟨Or.inr rfl, omega0_paulus_passive⟩⟩
    -- q29.a4
    · exact ⟨omega0_all_inVia, omega0_all_synderesis, omega0_all_rational_gradus,
        ⟨Or.inl rfl, omega0_paulus_passive⟩, ⟨Or.inr rfl, omega0_paulus_passive⟩⟩
    -- q29.a5
    · exact ⟨Or.inl ⟨Or.inl rfl, rfl, rfl⟩,
        (by dsimp [witnessState, distinctioEnsVerumBonumOmega0]; decide),
        Or.inl ⟨Or.inr rfl, rfl, rfl⟩,
        (by dsimp [witnessState, distinctioEnsVerumBonumOmega0]; decide),
        omega0_non_trivial_agents, omega0_deus_not_passive,
        fun _ => omega0_paulus_passive⟩
    -- q29.a6
    · exact ⟨omega0_paulus_not_charity, rfl, rfl, omega0_non_trivial_agents⟩
  -- CoreQ30_DeConcupiscentia
  · refine ⟨?_, ?_, ?_, ?_⟩
    -- q30.a1
    · exact ⟨omega0_petrus_passive, rfl, omega0_paulus_passive, omega0_deus_not_passive⟩
    -- q30.a2
    · exact ⟨omega0_non_trivial_agents, (fun h => GradusEntis.noConfusion h), omega0_petrus_passive,
        omega0_non_trivial_agents⟩
    -- q30.a3
    · exact ⟨⟨Or.inl rfl, omega0_petrus_passive⟩, ⟨Or.inr rfl, omega0_petrus_passive⟩,
        ⟨trivial, trivial⟩, rfl⟩
    -- q30.a4
    · exact ⟨omega0_deus_not_passive, omega0_petrus_passive, rfl, rfl, omega0_exists_inVia⟩
  -- CoreQ31_DeDelectatione
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    -- q31.a1
    · exact ⟨omega0_petrus_passive, omega0_paulus_passive, omega0_petrus_mem,
        omega0_non_trivial_agents⟩
    -- q31.a2
    · exact ⟨rfl, omega0_petrus_passive, rfl, id, ⟨rfl, omega0_petrus_passive⟩⟩
    -- q31.a3
    · exact ⟨rfl, omega0_all_synderesis, id, (fun h => GradusEntis.noConfusion h)⟩
    -- q31.a4
    · exact ⟨rfl, omega0_non_trivial_agents, omega0_paulus_passive, omega0_all_synderesis⟩
    -- q31.a5
    · exact ⟨rfl, rfl, id, ⟨rfl, omega0_paulus_passive⟩⟩
    -- q31.a6
    · exact ⟨omega0_all_synderesis, omega0_petrus_passive, omega0_paulus_passive, rfl⟩
    -- q31.a7
    · exact ⟨⟨rfl, trivial⟩, rfl, id, ⟨rfl, omega0_paulus_passive⟩⟩
    -- q31.a8
    · exact ⟨rfl, omega0_non_trivial_agents, omega0_deus_not_passive⟩

/-- Aggregate certificate invoking `thm_cluster_all_28` over `witnessState`. -/
theorem witness_satisfies_all_28 :
    witnessState.bonumEstPropriaCausaAmoris ∧
    witnessState.amorSimpliciterFortiorOdio ∧
    witnessState.delectatioSpiritualisIntimiorPerfectiorFirm :=
  let h := thm_cluster_all_28 witnessState witness_satisfies_body
  ⟨h.1, h.2.2.2.2.2.2.2.2.2.2.2.2.1.1, h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

end FormalSumma.Models.I_II_Q27_Q31_DePassionibusModel
