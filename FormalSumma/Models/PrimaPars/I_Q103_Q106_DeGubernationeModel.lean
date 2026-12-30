import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q103_Q106_DeGubernatione

/-!
@provenance st_id="I.q103.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Essentia", "PerSe", "PerAccidens", "Virtus", "Motus", "Simpliciter", "SecundumQuid", "PotentiaActiva", "PotentiaPassiva", "UltimusFinis", "BonumCommune", "ActusPrimus", "ActusSecundus", "Substantia", "Gratia", "Possibile"]
@english_summary "Independent Model Prover for ST I, qq. 103-106 (I_Q103_Q106_DeGubernatione). Grounded in the canonical Thomistic universe Ω₀ (CanonicalThomisticUniverse) with distinct rational agents petrusViator ≠ paulusViator and omega0Ontologia, constructing witnessState and proving RespondeoBody witnessState."
-/

namespace FormalSumma.Models.I_Q103_Q106_DeGubernationeModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q103_Q106_DeGubernatione
open FormalSumma.Adjudicated.I_Q103_Q106_DeGubernatione

/-- Witness universe anchored in the canonical orthogonal Thomistic universe `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity linking `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Three-tier Thomistic modality instance separating `conveniens` and `necessariumExSuppositione`
from `necessariumAbsolute` (`I.q104.a3`–`a4`). -/
def witnessModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Genuine divine law (`estLexVera`) ordering rational creatures to the common good (`I.q103.a5`). -/
def witnessLexDivina : Lex Bool where
  estOrdinatioRationis := True
  adBonumCommune       := True
  aCuraCommunitatis    := True
  promulgatio          := True
  praecipit            := fun _ => True

/-- Canonical `I_Q103_Q106_DeGubernationeState` witness grounded in `Ω₀`, `petrusViator`,
`paulusViator`, and `omega0Ontologia`. -/
def witnessState : I_Q103_Q106_DeGubernationeState where
  ip := defaultIP

  -- Kernel backbones grounded in Ω₀ / omega0Ontologia
  U                  := EntitasUniversi
  onto               := omega0Ontologia
  modalis            := witnessModalis
  Actus              := Bool
  lexDivina          := witnessLexDivina
  Obiectum           := EntitasUniversi
  Species            := EntitasUniversi
  illuminatioMedium  := ⟨EntitasUniversi.deusActusPurus, EntitasUniversi.angelusMichael⟩
  deus               := EntitasUniversi.deusActusPurus
  creaturaRationalis := EntitasUniversi.homo petrusViator
  creaturaMaterialis := EntitasUniversi.panisSubstantia
  angelusSuperior    := EntitasUniversi.angelusMichael
  angelusInferior    := EntitasUniversi.angelusMichael
  effectusContingens := EntitasUniversi.homo paulusViator

  -- Many-to-many Disputatio interface (retaining non-bijective I.q103.a4 and I.q105.a8)
  hasDisputatioEdge            := fun a e => e ∈ (disputatioOf a).edges
  hasDirectRespNode            := fun a n => n ∈ (disputatioOf a).directResp
  disputatioCounts             := fun a =>
    ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)
  graph_I_q103_a4              := disputatioOf .I_q103_a4
  target_q103_a4               := disputatioTarget_I_q103_a4
  directResp_q103_a4_satisfies := fun o => o = .obj3
  graph_I_q105_a8              := disputatioOf .I_q105_a8
  target_q105_a8               := disputatioTarget_I_q105_a8
  directResp_q105_a8_satisfies := fun _ => True

  -- Question 103: Government of things in general (I.q103.a1-a8)
  mundusRegiturFortuito                      := False
  mundusGubernaturAbAliquo                   := True
  inNaturaSemperAutInPluriumBonum            := True
  ordoCertusSignumGubernationis              := True
  bonitasDivinaProduxitEtPerducitAdFinem     := True
  resNaturalesDirectaeUtSagitta              := True
  stabileEtMotusIndigentGubernatione         := True
  necessitasNaturalisImpressioDeiNonViolenta := True
  finisRespondetPrincipio                    := True
  principiumRerumExtrinsecumDeus             := True
  finisGubernationisExtraMundum              := True
  bonumUniversalePerEssentiamDeus            := True
  bonumCreatumPerParticipationem             := True
  finisUtHabitusEtRepraesentatus             := True
  ordoUniversiFinisProximusNonUltimus        := True
  mundusGubernaturAbUno                      := True
  gubernatioOptimaAbUno                      := True
  unitasPertinetAdRationemBoni               := True
  intentioGubernantisPaxEtUnitas             := True
  perSeUnumMeliorCausaUnitatisQuamMulti      := True
  difformitasMotuumExDiversitateMobilium     := True
  contrariaConveniuntInFiniUltimo            := True
  essentialiterBonoNullaAdditio              := True
  effectusGubernationisSecundumModum         := fun _ => True
  effectusUnusExParteFinisAssimilatio        := True
  conservatioRerumInBono                     := True
  motioRerumAdBonum                          := True
  effectusInParticulariInnumerabiles         := True
  ordoUniversiIncluditConservationemEtMotionem := True
  omniaSubdunturDivinaeGubernationi          := True
  deusCausaUniversalisTotiusEntis            := True
  nihilNonOrdinatumInDivinamBonitatem        := True
  inferioraCorruptibiliaEtHumanaSubduntur    := True
  casualiaSubOrdineSuperiori                 := True
  irrationaliaAgunturNonAguntPerSe           := True
  creaturaRationalisRegiturEtGubernatSeipsam := True
  deusImmediateGubernatQuantumAdRationem     := True
  deusMediateGubernatQuantumAdExecutionem    := True
  creaturaeCausaeBonitatisInAliis            := True
  providentiaNonDivisaUtPlato                := True
  mediatioExDignitateNonExDefectu            := True
  praeterOrdinemQual                         :=
    ⟨fun _ => False, fun r _ => r = .ordoParticularisSecundaeCausae⟩
  causaImpediensReduciturAdPrimamCausam      := True
  nihilTotaliterMalum                        := True
  casualeEtContingensRespectuCausaeProximae  := True
  resistentiaOrdiniQual                      :=
    ⟨fun _ => False, fun r _ => r = .ordoParticularisSecundaeCausae⟩
  omneAgensTenditInBonum                     := True
  omnisInclinatioImpressioPrimiMoventis      := True
  peccatorContranititurParticulariBono       := True
  resContrariaeImpugnantOrdinemParticularem  := True

  -- Question 104: Conservation and annihilation (I.q104.a1-a4)
  creaturaeIndigentConservationePerSe        := True
  conservatioIndirectaOmnibusNecessaria      := False
  causaFiendiVsCausaEssendi                  := True
  creaturaAdDeumUtAerAdSolem                 := True
  potentiaAdNonEsseMagisInDeoSubtrahente     := True
  incommunicabileCreaturaeSubsistereSineDeo  := True
  conservatioContinuatioActionisSineMotu     := True
  deusConservatQuasdamMediantibusCausis      := True
  deusPrincipalisConservatorOmnium           := True
  creaturaNonPotestConservareSeipsam         := True
  creaturaConservatFormamSineNovaMutatione   := True
  deusProduxitResExLiberaVoluntate           := True
  deusAgitExNecessitateNaturae               := False
  deusPotestAnnihilare                       := True
  annihilatioPerCessationemInfluxusNonActionem := True
  annihilatioSineDetrimentoDivinaeBonitatis  := True
  aliquidAnnihilatur                         := False
  creaturaeImmaterialesSinePotentiaAdNonEsse := True
  creaturaeMaterialesManentSecundumMateriam  := True
  annihilatioNonManifestatGratiam            := True
  conservatioPerpetuaCreaturarum             := True
  duratioInfinitaExInfinitaVirtuteDei        := True
  formaeEtAccidentiaManentInPotentiaMateriae := True

  -- Question 105: Change of creatures by God and miracles (I.q105.a1-a8)
  deusImmediateMovetMateriamAdFormam                 := True
  potentiaPassivaSubVirtuteActiva                    := True
  assimilatioPerVirtualemContinentiam                := True
  angeliImprimuntFormasPerSeSineSeminibus            := False
  deusCognoscitRationesPropriasOmniumFormarum        := True
  deusOrdinansCausasSecundasPotestSineIpsas          := True
  deusImmediateMovetQuodcumqueCorpus                 := True
  motusCorporisConsequiturAutTenditAdFormam          := True
  tactusVirtualisSineTactuCorporali                  := True
  deusMovetUtDesideratumEtNotumASeipso               := True
  potentiaInfinitaNonInMagnitudineMovetInTempore     := True
  deusImmediateMovetIntellectumCreatum               := True
  deusDatVirtutemIntelligendi                        := True
  deusImprimitSpeciesIntelligibiles                  := True
  operatioIntellectualisADeoUtPrimaCausa             := True
  movetIntellectumSineVisioneEssentiaePerSimilitudines := True
  deusMovetVoluntatemUtObiectumEtInterius            := True
  solusDeusBonumUniversale                           := True
  solusDeusCausatVirtutemVolendi                     := True
  motioDivinaNonCogitVoluntatem                      := True
  moveriExSeNonRepugnatMoveriADeo                    := True
  ratioMeritiEtDemeritiSalva                         := True
  deusOperaturInOmniOperante                         := True
  occasionalismusImpossibilis                        := True
  creaturaeHabentPropriamOperationem                 := True
  deusOperaturTripliciterFinisAgensForma             := True
  unaActioAPrimoEtSecundoAgente                      := True
  deusPotestContraOrdinemPrimaeCausae                := False
  deusPotestPraeterOrdinemCausarumSecundarum         := True
  miraculumEstContraNaturam                          := False
  deusMutaturFaciendoMiracula                        := False
  miraculumCausaSimpliciterOccultaOmnibus            := True
  creatioEtIustificatioProprieMiracula               := False
  miraculumExceditFacultatemEtConsuetudinemNaturae   := True
  scientiaApostolorumManifestaInEffectibus           := True
  miraculumDiciturComparatumAdNaturamNonAdDeum       := True
  gradusMiraculorumDistincti                         := fun _ => True

  -- Question 106: Angelic enlightenment and hierarchy (I.q106.a1-a4)
  unusAngelusIlluminatAlium                          := True
  illuminatioFortificandoVirtutemIntellectivam       := True
  illuminatioProponendoVeritatemParticulatam         := True
  omnesAngeliVidentEssentiamDei                      := True
  superiorAngelusCognoscitPluraInDeo                 := True
  angelusTraditLumenNaturaeGratiaeVelGloria          := False
  angelusMovetVoluntatemExPartePotentiae             := False
  angelusSufficienterMovetUtObiectum                 := False
  angelusInclinatVoluntatemPerModumSuadentis         := True
  purgatioAngelicaADefectuNescientiae                := True
  inferiorAngelusIlluminatSuperiorem                 := False
  semperInferioresASuperioribusIlluminantur          := True
  ordoSpiritualiumNunquamPraetermittitur             := True
  ecclesiasticaHierarchiaImperfecteImitaturCaelestem := True
  voluntasAngeliRegulataLegeDivina                   := True
  bonumEstDiffusivumSui                              := True
  superiorImpartitOmniaQuaePercipitQuantumPossibile  := True
  inferiusRecipitNonItaExcellenter                   := True
  inferioresPenitusIgnoraveruntIncarnationem         := False
  semperNovaUsqueAdIudiciumRevelantur                := True

/-- Complete model verification: `witnessState` satisfies `RespondeoBody`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact defaultIP_all_hold
  · refine ⟨fun _ => rfl, fun _ _ => Iff.rfl, fun _ _ => Iff.rfl,
      rfl, rfl, rfl, rfl, rfl, trivial, trivial⟩
  · refine ⟨rfl, rfl, rfl, rfl, rfl, ⟨trivial, trivial, trivial, trivial⟩⟩
  · exact ⟨⟨id, trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩⟩
  · exact ⟨⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial, trivial⟩,
      ⟨id, rfl, trivial, trivial, trivial⟩,
      ⟨id, rfl, trivial, trivial, trivial, trivial⟩⟩
  · exact ⟨⟨trivial, id, trivial, trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, id, trivial, trivial, id, trivial, trivial⟩,
      ⟨id, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩⟩
  · exact ⟨⟨trivial, trivial, trivial, id, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩⟩
  · exact ⟨⟨trivial, trivial, trivial, trivial, trivial⟩,
      ⟨id, trivial, id, id⟩,
      ⟨trivial, id, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial⟩⟩
  · exact ⟨⟨trivial, trivial, trivial, trivial, trivial, id⟩,
      ⟨id, id, trivial, trivial⟩,
      ⟨id, trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, id, trivial⟩⟩

/--
@non_trivial_witness
Domain non-triviality (`|D| > 1`) for `witnessUniverse` (`Ω₀`) and `witnessState`:
`petrusViator ≠ paulusViator`, `witnessUniverse.agents.length > 1`, and the rational and
contingent entities instantiated in `witnessState` are distinct, as are `deus` and
`creaturaMaterialis`.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    witnessState.creaturaRationalis ≠ witnessState.effectusContingens ∧
    witnessState.deus ≠ witnessState.creaturaMaterialis := by
  refine ⟨omega0_non_trivial_agents, by decide, ?_, ?_⟩
  · intro h
    injection h with hEq
    exact omega0_non_trivial_agents hEq
  · intro h
    cases h

end FormalSumma.Models.I_Q103_Q106_DeGubernationeModel
