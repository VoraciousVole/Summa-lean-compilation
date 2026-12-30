import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q23_Q26_DeDeoUno

/-!
@provenance st_id="I.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Praedestinatio", "Reprobatio", "LiberVitae", "PotentiaActiva", "Omnipotentia", "Possibile", "Beatitudo", "EssentiaDivina", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial counterfeit-satisfiability and refutation suite for ST I, qq. 23-26 (I_Q23_Q26_DeDeoUno): formalizes six OBJ-* and MUT-* counter-positions across predestination, the book of life, divine omnipotence, and divine beatitude, proving each is refuted by RespondeoBody while remaining independently satisfiable."
-/

namespace FormalSumma.Mutants.I_Q23_Q26_DeDeoUnoMutants

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q23_Q26_DeDeoUno
open FormalSumma.Models
open FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno

/-- Local modal order used to construct independent counterfeit states without importing the Model file. -/
private def counterfeitOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Local baseline state grounded in `Ω₀` (`omega0Ontologia`, `petrusViator`, `paulusViator`) for mutant perturbation. -/
private def baseCounterfeitState : I_Q23_Q26_DeDeoUnoState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := counterfeitOrdoModalis
  deus := EntitasUniversi.deusActusPurus
  electusPraedestinatus := EntitasUniversi.homo petrusViator
  iustusExSolaGratia := EntitasUniversi.homo paulusViator
  distinctioInDeo := ⟨fun _ _ => True, fun a b => a ≠ b⟩
  ordinatioAdVitamAeternam :=
    ⟨fun x => x = EntitasUniversi.homo petrusViator,
     fun r x => x = EntitasUniversi.homo paulusViator ∧ r = .secundumGratiamPraesentem⟩
  bonitasCreaturae :=
    ⟨fun _ => False, fun r _ => r = .bonitasAccidentalis⟩
  hasObjection := fun a o =>
    match a, o with
    | .I_q24_a1, .obj1 => True
    | .I_q24_a1, .obj2 => True
    | .I_q24_a1, .obj3 => True
    | .I_q24_a2, .obj1 => True
    | .I_q24_a2, .obj2 => True
    | .I_q24_a2, .obj3 => True
    | _, _ => False
  hasSedContra := fun a s =>
    match a, s with
    | .I_q24_a1, .sc1 => True
    | .I_q24_a2, .sc1 => True
    | _, _ => False
  hasReply := fun a r =>
    match a, r with
    | .I_q24_a1, .res4 => False
    | .I_q24_a1, _ => True
    | .I_q24_a2, .res1 => True
    | .I_q24_a2, .res2 => True
    | .I_q24_a2, _ => False
    | _, _ => True
  replyResolves := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  praedestinatioDeoConveniens := True
  omniaProvidentiaeSubiacent := True
  finisDuplexCreaturae := True
  vitaAeternaExceditNaturam := True
  rationalisCreaturaTransmittitur := True
  praedestinatioRatioTransmissionis := True
  praedestinatioParsProvidentiae := True
  praedestinatioEtiamAngelorum := True
  praedestinatioPonitAliquidInPraedest := False
  praedestinatioInPraedestinanteTantum := True
  praedestinatioActioImmanens := True
  executioPassiveInPraedestinatis := True
  deusAliquosReprobat := True
  reprobatioParsProvidentiae := True
  reprobatioNonSolaPraescientia := True
  reprobatioPermittitCulpamEtInfertPoenam := True
  reprobatioEstCausaCulpae := False
  reprobatioCausaDerelictionisEtPoenae := True
  reprobatioImponitNecessitatemAbsolutam := False
  praedestinatioPraesupponitElectionem := True
  electioPraesupponitDilectionem := True
  voluntasDeiCausatBonumInRe := True
  inNobisElectioPraeceditDilectionem := True
  omnesPraedestinatiElectiEtDilecti := True
  voluntasAntecedensSalvatOmnes := True
  meritaCausaActusPraedestinantis := False
  effectusInCommuniHabetCausamExNobis := False
  preparatioAdGratiamSubPraedestinatione := True
  causaPrimaEtSecundaNonDividuntEffectum := True
  inParticulariUnusEffectusRatioAlterius := True
  ratioPraedestinationisDivinaBonitas := True
  praedestinatioInfallibilisEtCerta := True
  praedestinatioImponitNecessitatem := False
  praedestinatioTollitLiberumArbitrium := False
  praedestinatioContingenterPerProximas := True
  numerusPraedestinatorumCertusFormaliter := True
  numerusPraedestinatorumCertusMaterialiter := True
  numerusCertusPerPraefinitionem := True
  numerusCertusExSolaCognitione := False
  numerusNecAugeriNecMinui := True
  numerusPraesentisIustitiaeMutabilis := True
  soliDeoCognitusNumerusElectorum := True
  praedestinatioIuvaturInPraeordinatione := False
  praedestinatioIuvaturInEffectu := True
  providentiaSubtrahitCausasSecundas := False
  precesOrdinationeSubditae := True
  liberVitaeMetaphoriceInDeo := True
  liberVitaeConscriptioPraedestinatorum := True
  liberVitaeImportatNotitiamPraedest := True
  daturLiberMortisOppositus := False
  liberVitaeProprieRespicitVitamGloriae := True
  liberVitaeRespicitVitamNaturae := False
  liberVitaeRespicitVitamDivinamNaturalem := False
  vitaGratiaeOrdinaturAdGloriam := True
  liberVitaeSimpliciterProSolaGratia := False
  deletioNonSolumSecundumOpinionem := True
  praedestinatusDeleaturDeLibroVitae := False
  ordinatusExSolaGratiaDeleatur := True
  peccatumMortaleTollitGratiam := True
  mutabilitasInDeiPraescientia := False
  mutabilitasExParteReiScitae := True
  potentiaActivaSummeInDeo := True
  potentiaActivaFundaturInActu := True
  potentiaPrincipiumEffectusInDeo := True
  esseDeiInfinitumNonReceptum := True
  potentiaDeiInfinita := True
  infinitasMaterialisInDeo := False
  deusAgensNonUnivocum := True
  deusOmnipotens := True
  possibileAbsoluteSubditurOmnipotentiae := True
  omnipotentiaRestrictaAdPossibileCreatum := False
  definitioCircularisOmnipotentiae := False
  nonContradictoriumEstPossibileAbsolute := True
  contradictoriumSubditurOmnipotentiae := False
  defectusPotentiaeDivinaeInContradict := False
  deusPotestPeccare := False
  deusPotestFacerePraeteritumNonFuisse := False
  praeteritumNonFuisseImplicatContradict := True
  resuscitareMortuumPossibileDivinitus := True
  deusAgitExNecessitateNaturae := False
  sapientiaDivinaLimitataAdHuncOrdinem := False
  bonitasDivinaExceditCreaturas := True
  deusSimpliciterPotestAliaFacere := True
  potestDePotentiaAbsolutaAlia := True
  potestDePotentiaOrdinataContraOrdinem := False
  potestFacereIdemMeliusEssentialiter := False
  potestFacereIdemMeliusAccidentaliter := True
  potestFacereAliudMeliusSimpliciter := True
  potestAgereExMaioriSapientia := False
  beatitudoMaximeDeoCompetit := True
  beatitudoBonumPerfectumIntellectualis := True
  deusPerfectusEtIntelligens := True
  beatitudoDeiPerCompositionem := False
  praemiumAcciditBeatitudini := True
  intelligereEstPerfectissimaOperatio := True
  beatitudoDeoSecundumIntellectum := True
  beatitudoSecundumRationemEssentiae := False
  beatitudoInIntellectuPriorVoluntate := True
  deusSolusBeatitudoUtObiectum := True
  beatitudoInCreaturisQuidCreatumUtActus := True
  beatitudoInDeoIncreataEtiamUtActus := True
  finisCuiusDeusEtFinisQuoCreatura := True
  omnisBeatitudoDesiderabilisInDeo := True
  contemplatioSuiEtOmniumInDeo := True
  gubernatioTotiusUniversiInDeo := True
  praeexistuntBonaBoethianaEminenter := True
  falsitasBeatitudinisInDeo := False
  bonaCorporaliaInDeoSpiritualiter := True

/-! ## Mutant 1: `OBJ_I_q23_a5_MeritaCausaPraedestinationis` -/

/-- Pelagian/Semi-Pelagian objection (`I.q23.a5`): foreknown merits cause the act and total effect of predestination. -/
def OBJ_I_q23_a5_MeritaCausaPraedestinationis (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.meritaCausaActusPraedestinantis ∧ M.effectusInCommuniHabetCausamExNobis

theorem OBJ_I_q23_a5_MeritaCausaPraedestinationis_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno.RespondeoBody M →
      ¬ OBJ_I_q23_a5_MeritaCausaPraedestinationis M := by
  intro M hB hMut
  exact hB.2.2.1.2.2.2.2.1.1 hMut.1

theorem OBJ_I_q23_a5_MeritaCausaPraedestinationis_counterfeit_sat :
    ∃ M_counter, OBJ_I_q23_a5_MeritaCausaPraedestinationis M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q23_Q26_DeDeoUnoState :=
    { baseCounterfeitState with
      meritaCausaActusPraedestinantis := True
      effectusInCommuniHabetCausamExNobis := True }
  have hMut : OBJ_I_q23_a5_MeritaCausaPraedestinationis M_counter :=
    ⟨trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_I_q23_a5_MeritaCausaPraedestinationis_refuted M_counter hB hMut⟩

/-! ## Mutant 2: `OBJ_I_q23_a6_PraedestinatioNecessitatemImponit` -/

/-- Fatalist objection (`I.q23.a6`): predestination imposes absolute necessity and destroys free will. -/
def OBJ_I_q23_a6_PraedestinatioNecessitatemImponit (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.praedestinatioImponitNecessitatem ∧ M.praedestinatioTollitLiberumArbitrium

theorem OBJ_I_q23_a6_PraedestinatioNecessitatemImponit_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno.RespondeoBody M →
      ¬ OBJ_I_q23_a6_PraedestinatioNecessitatemImponit M := by
  intro M hB hMut
  exact hB.2.2.1.2.2.2.2.2.1.2.1 hMut.1

theorem OBJ_I_q23_a6_PraedestinatioNecessitatemImponit_counterfeit_sat :
    ∃ M_counter, OBJ_I_q23_a6_PraedestinatioNecessitatemImponit M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q23_Q26_DeDeoUnoState :=
    { baseCounterfeitState with
      praedestinatioImponitNecessitatem := True
      praedestinatioTollitLiberumArbitrium := True }
  have hMut : OBJ_I_q23_a6_PraedestinatioNecessitatemImponit M_counter := ⟨trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_I_q23_a6_PraedestinatioNecessitatemImponit_refuted M_counter hB hMut⟩

/-! ## Mutant 3: `OBJ_I_q24_a3_PraedestinatusDeleaturSimpliciter` -/

/-- Objection (`I.q24.a3`): a predestined soul can be blotted out simpliciter with mutability in divine foreknowledge. -/
def OBJ_I_q24_a3_PraedestinatusDeleaturSimpliciter (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.praedestinatusDeleaturDeLibroVitae ∧ M.mutabilitasInDeiPraescientia

theorem OBJ_I_q24_a3_PraedestinatusDeleaturSimpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno.RespondeoBody M →
      ¬ OBJ_I_q24_a3_PraedestinatusDeleaturSimpliciter M := by
  intro M hB hMut
  exact hB.2.2.2.1.2.2.2.2.2.2.2.2.1 hMut.1

theorem OBJ_I_q24_a3_PraedestinatusDeleaturSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_I_q24_a3_PraedestinatusDeleaturSimpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q23_Q26_DeDeoUnoState :=
    { baseCounterfeitState with
      praedestinatusDeleaturDeLibroVitae := True
      mutabilitasInDeiPraescientia := True }
  have hMut : OBJ_I_q24_a3_PraedestinatusDeleaturSimpliciter M_counter := ⟨trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_I_q24_a3_PraedestinatusDeleaturSimpliciter_refuted M_counter hB hMut⟩

/-! ## Mutant 4: `MUT_I_q25_a4_PotentiaContraPraeteritum` -/

/-- Historical counter-position (hyper-voluntarism, `I.q25.a4`): God can make the past not to have been and even contradictories fall under omnipotence. -/
def MUT_I_q25_a4_PotentiaContraPraeteritum (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.deusPotestFacerePraeteritumNonFuisse ∧ M.contradictoriumSubditurOmnipotentiae

theorem MUT_I_q25_a4_PotentiaContraPraeteritum_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno.RespondeoBody M →
      ¬ MUT_I_q25_a4_PotentiaContraPraeteritum M := by
  intro M hB hMut
  exact hB.2.2.2.2.1.2.2.2.1.1 hMut.1

theorem MUT_I_q25_a4_PotentiaContraPraeteritum_counterfeit_sat :
    ∃ M_counter, MUT_I_q25_a4_PotentiaContraPraeteritum M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q23_Q26_DeDeoUnoState :=
    { baseCounterfeitState with
      deusPotestFacerePraeteritumNonFuisse := True
      contradictoriumSubditurOmnipotentiae := True }
  have hMut : MUT_I_q25_a4_PotentiaContraPraeteritum M_counter := ⟨trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => MUT_I_q25_a4_PotentiaContraPraeteritum_refuted M_counter hB hMut⟩

/-! ## Mutant 5: `MUT_I_q25_a5_NecessitasNaturaeAbelard` -/

/-- Historical counter-position (Abelardian necessitarianism, `I.q25.a5`): God acts by necessity of nature and cannot do other than the present order. -/
def MUT_I_q25_a5_NecessitasNaturaeAbelard (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.deusAgitExNecessitateNaturae ∧ M.sapientiaDivinaLimitataAdHuncOrdinem

theorem MUT_I_q25_a5_NecessitasNaturaeAbelard_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno.RespondeoBody M →
      ¬ MUT_I_q25_a5_NecessitasNaturaeAbelard M := by
  intro M hB hMut
  exact hB.2.2.2.2.1.2.2.2.2.1.1 hMut.1

theorem MUT_I_q25_a5_NecessitasNaturaeAbelard_counterfeit_sat :
    ∃ M_counter, MUT_I_q25_a5_NecessitasNaturaeAbelard M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q23_Q26_DeDeoUnoState :=
    { baseCounterfeitState with
      deusAgitExNecessitateNaturae := True
      sapientiaDivinaLimitataAdHuncOrdinem := True }
  have hMut : MUT_I_q25_a5_NecessitasNaturaeAbelard M_counter := ⟨trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => MUT_I_q25_a5_NecessitasNaturaeAbelard_refuted M_counter hB hMut⟩

/-! ## Mutant 6: `OBJ_I_q26_a2_BeatitudoPerEssentiamNonIntellectum` -/

/-- Objection (`I.q26.a2`): beatitude pertains to God according to essence rather than intellect, and by composition. -/
def OBJ_I_q26_a2_BeatitudoPerEssentiamNonIntellectum (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.beatitudoSecundumRationemEssentiae ∧ M.beatitudoDeiPerCompositionem

theorem OBJ_I_q26_a2_BeatitudoPerEssentiamNonIntellectum_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno.RespondeoBody M →
      ¬ OBJ_I_q26_a2_BeatitudoPerEssentiamNonIntellectum M := by
  intro M hB hMut
  exact hB.2.2.2.2.2.2.1.2.2.1 hMut.1

theorem OBJ_I_q26_a2_BeatitudoPerEssentiamNonIntellectum_counterfeit_sat :
    ∃ M_counter, OBJ_I_q26_a2_BeatitudoPerEssentiamNonIntellectum M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q23_Q26_DeDeoUnoState :=
    { baseCounterfeitState with
      beatitudoSecundumRationemEssentiae := True
      beatitudoDeiPerCompositionem := True }
  have hMut : OBJ_I_q26_a2_BeatitudoPerEssentiamNonIntellectum M_counter := ⟨trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_I_q26_a2_BeatitudoPerEssentiamNonIntellectum_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.I_Q23_Q26_DeDeoUnoMutants
