import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q23_Q26_DeDeoUno

/-!
@provenance st_id="I.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Praedestinatio", "Providentia", "Electio", "Reprobatio", "LiberVitae", "Gratia", "PeccatumMortale", "PotentiaActiva", "Omnipotentia", "Possibile", "EssentiaDivina", "Esse", "Beatitudo", "Ratio", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Constructive Thomistic model witness for ST I, qq. 23-26 (I_Q23_Q26_DeDeoUno) grounded in the canonical product-state universe Ω₀ (petrusViator, paulusViator, omega0Ontologia), certifying non-vacuous satisfiability of RespondeoBody with distinct rational agents (|D| > 1)."
-/

namespace FormalSumma.Models.I_Q23_Q26_DeDeoUnoModel

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q23_Q26_DeDeoUno
open FormalSumma.Models
open FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Witness universe equals `Ω₀` definitionally. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
`witnessUniverse` (`Ω₀`) has strictly more than one distinct rational agent (`|D| > 1`),
witnessed by `petrusViator ≠ paulusViator`, `homo petrusViator ≠ homo paulusViator`, and
`witnessUniverse.agents.length > 1`.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator ∧
    witnessUniverse.agents.length > 1 := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
  · intro h
    injection h with hEq
    exact omega0_non_trivial_agents hEq
  · dsimp [witnessUniverse, Ω₀]; decide

/-- Constructive modal order separating suppositional necessity and fittingness from absolute necessity. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Constructive witness state grounded in `Ω₀` (`omega0Ontologia`, `petrusViator`, `paulusViator`). -/
def witnessState : FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno.I_Q23_Q26_DeDeoUnoState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := witnessOrdoModalis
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

/--
@provenance st_id="I.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Praedestinatio", "Providentia", "LiberVitae", "Omnipotentia", "Beatitudo"]
@english_summary "Proof that witnessState grounded in Ω₀ satisfies the full RespondeoBody of I_Q23_Q26_DeDeoUno."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno.RespondeoBody witnessState := by
  refine ⟨defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro a o hO
      cases a <;> cases o <;> simp [witnessState, disputatioOf] at hO ⊢
    · intro _ _ _ _ h; exact h
    · intro _ _ h; exact h
    · exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, id,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
    · exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, id, id,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide,
        by dsimp [witnessState]; decide⟩
    · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (dsimp [witnessState]; decide)
  · -- CoreQ23_Praedestinatio
    exact ⟨⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩,
      ⟨id, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial, id, trivial, id⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩,
      ⟨id, id, trivial, trivial, trivial, trivial⟩,
      ⟨trivial, id, id, trivial, trivial, id⟩,
      ⟨trivial, trivial, trivial, id, trivial, trivial, trivial⟩,
      ⟨id, trivial, id, trivial⟩⟩
  · -- CoreQ24_LiberVitae
    refine ⟨⟨trivial, trivial, trivial, id⟩,
      ⟨trivial, id, id, trivial, id⟩,
      ⟨trivial, rfl, rfl, rfl, ?_, ⟨rfl, rfl⟩, id, trivial, trivial, id, trivial⟩⟩
    intro h
    exact witness_non_trivial_domain.2.1 h.symm
  · -- CoreQ25_PotentiaDei
    exact ⟨⟨rfl, trivial, trivial, trivial, trivial, by dsimp [witnessState]; decide⟩,
      ⟨trivial, trivial, id, trivial⟩,
      ⟨trivial, trivial, id, id, trivial, id, id, id⟩,
      ⟨id, trivial, trivial⟩,
      ⟨id, id, trivial, trivial, trivial, id⟩,
      ⟨id, trivial, trivial, id, id, rfl⟩⟩
  · -- CoreQ26_BeatitudoDei
    exact ⟨⟨trivial, trivial, trivial, id, trivial⟩,
      ⟨trivial, trivial, id, trivial, trivial, by dsimp [witnessState]; decide⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial, id, trivial⟩⟩

end FormalSumma.Models.I_Q23_Q26_DeDeoUnoModel
