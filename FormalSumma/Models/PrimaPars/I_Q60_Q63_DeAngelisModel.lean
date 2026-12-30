import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q60_Q63_DeAngelis

/-!
@provenance st_id="I.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Natura", "Essentia", "Esse", "ActusPurus", "Beatitudo", "Gratia", "UltimusFinis", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Constructive CanonicalUniverse (Ω₀) witness model satisfying RespondeoBody for Summa Theologiae Prima Pars, qq. 60-63 (I_Q60_Q63_DeAngelis), grounded in omega0Ontologia, petrusViator, and paulusViator with explicit non-triviality (|D| > 1) and non-bijective Disputatio coverage."
-/

namespace FormalSumma.Models.I_Q60_Q63_DeAngelisModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q60_Q63_DeAngelis
open FormalSumma.Adjudicated.I_Q60_Q63_DeAngelis

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity linking `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Canonical `CanonicalThomisticUniverse` (`Ω₀`) and `EntitasUniversi` witness satisfy `|D| > 1`,
separating `petrusViator` from `paulusViator` as well as `deusActusPurus` from `angelusMichael`.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.angelusMichael ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator := by
  refine ⟨omega0_non_trivial_agents, by decide, ?_, ?_⟩
  · intro h
    cases h
  · intro h
    injection h with hEq
    exact omega0_non_trivial_agents hEq

/-- Canonical modal order instance used by `witnessState`. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/-- Constructive `I_Q60_Q63_DeAngelisState` witness grounded in `Ω₀` / `omega0Ontologia`. -/
def witnessState : I_Q60_Q63_DeAngelisState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := witnessOrdoModalis
  deus := .deusActusPurus
  angelusViator := .angelusMichael
  angelusBeatus := .angelusMichael
  angelusLapsus := .angelusMichael
  dilectioAlteriSicutSeipsum :=
    ⟨fun _ => False, fun r x => x = .angelusMichael ∧ r = .unitatemSpecieiNaturalis⟩
  beatitudoInCreatione :=
    ⟨fun _ => False, fun r x => x = .angelusMichael ∧ r = .perfectioNaturalis⟩
  appetitusDeitatis :=
    ⟨fun _ => False, fun r x => x = .angelusMichael ∧ r = .perSimilitudinemInordinatam⟩
  hasObjection := fun a o => o.toNat ≤ (disputatioOf a).objectionCount
  hasSedContra := fun a s => s.toNat ≤ (disputatioOf a).sedContraCount
  hasReply := fun a r => r.toNat ≤ (disputatioOf a).replyCount
  replyResolves := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  -- Question 60: De dilectione angelorum (aa. 1-5)
  dilectioNaturalisInAngelis := True
  priusSalvaturInPosteriori := True
  naturaPriorIntellectu := True
  inclinatioNaturalisInVoluntate := True
  inclinatioSecundumModumNaturae := True
  dilectioElectivaInAngelis := True
  dilectioNaturalisPrincipiumElectivae := True
  finisInVoluntateUtPrincipiumInIntellectu := True
  cognitioDiscursivaInAngelis := False
  dilectioElectivaImportatImperfectionem := False
  angelusDiligitSeDilectioneNaturali := True
  angelusDiligitSeDilectioneElectiva := True
  amorAmicitiaeAdBonumSubsistens := True
  amorConcupiscentiaeAdBonumInhaerens := True
  angelusDiligitAliumDilectioneNaturali := True
  quilibetDiligitUnumSibiNaturaliter := True
  unitioSecundumSpeciemFundatDilectionem := True
  aequalitasIntensitatisErgaAliumEtSe := False
  angelusNaturaliterDiligitDeumPlusQuamSe := True
  parsNaturaliterExponitSeProToto := True
  deusBonumUniversaleCuiusCreaturaEstPars := True
  caritasDestruitDilectionemNaturalem := False
  dilectioNaturalisPerversaSineCaritate := False
  -- Question 61: De creatione angelorum (aa. 1-4)
  angelusHabetCausamSuiEsse := True
  angeliADeoCreatiSunt := True
  solusDeusEstSuumEsse := True
  inAngelisDiffertEssentiaEtEsse := True
  angeliEntiaPerParticipationem := True
  angeliHabentCausamFormalemVelMaterialem := False
  angelusAbAeterno := False
  solusDeusAbAeterno := True
  creatioExNihiloPostNonEsse := True
  angeliCreatiAnteCorporea := False
  angeliSimulCumCorporeaCreati := True
  angeliEtCorporeaUnumUniversumConstituunt := True
  nullaParsPerfectaSeparataAToto := True
  angeliInSupremoCorporeCreati := True
  spiritualesCreaturaeCorporaliPraesident := True
  angeliLocaliterCircumscriptiInCaelo := False
  -- Question 62: De perfectione angelorum in esse gratiae et gloriae (aa. 1-9)
  duplexPerfectioIntellectualisNaturae := True
  angeliCreatiInBeatitudineNaturali := True
  angeliCreatiInBeatitudineSupernaturali := False
  angelusIndiguitGratiaAdConversionem := True
  visioEssentiaeDivinaeSuperNaturam := True
  voluntasInclinariPotestSuperNaturamExSe := False
  angeliCreatiInGratiaGratumFaciente := True
  gratiaUtSemenGloriaSicutRationesSeminales := True
  angelusMeruitBeatitudinem := True
  soliDeoBeatitudoEstNaturalis := True
  beatitudoUltimaMeritoriaPerGratiam := True
  meritumEtFruitioSimulInEodemActu := False
  angelusStatimPostUnumActumBeatus := True
  gratiaPerficitNaturamSecundumModumEius := True
  angelusAcquiritPerfectionemPerDiscursum := False
  gratiaEtGloriaSecundumGradumNaturalium := True
  gradusNaturaeOrdinatiAdGradusGloria := True
  passioSensitivaRetardatAngelum := False
  cognitioEtDilectioNaturalisRemanetInBeatis := True
  naturaSalvaturInBeatitudine := True
  gloriaDestruitNaturam := False
  angelusBeatusPotestPeccare := False
  beatiVidentDeumPerEssentiam := True
  essentiaDeiEstIpsaEssentiaBonitatis := True
  necessitasVoluntatisAdBonumInCommuni := True
  angeliBeatiProficiuntInBeatitudine := False
  intentioMotorisAdFinemDeterminatum := True
  angelusComprehenditDeumInfinite := False
  gaudiumAccidentaleAugeriPotest := True
  -- Question 63: De malitia angelorum quantum ad culpam (aa. 1-9)
  malumCulpaeInAngeloEssePotest := True
  peccareEstDeclinareARectitudineActus := True
  solaVoluntasDivinaEstSuaRegula := True
  voluntasCreataPotestNonAttendereAdRegulam := True
  errorVelIgnorantiaPraeceditPrimumPeccatum := False
  impeccabilitasExConditioneNaturae := False
  solaSuperbiaEtInvidiaSecundumAffectum := True
  primumPeccatumAngeliEstSuperbia := True
  secundumReatumOmniaPeccataInDaemonibus := True
  voluptatesCorporalesInAngelis := False
  diabolusPeccavitAppetendoEsseUtDeus := True
  appetitusEsseUtDeusPerAequiparantiam := False
  appetitusBeatitudinisExVirtutePropria := True
  appetitusDominiiSuperAlios := True
  aliquiDaemonesNaturaliterMali := False
  omneEnsNaturaliterTenditInBonum := True
  naturaIntellectualisTenditInBonumUniversale := True
  daemonesMaliPerPropriamVoluntatem := True
  diabolusMalusInPrimoInstantiCreationis := False
  motusLiberiArbitriiAngeliInstantaneus := True
  operatioInPrimoInstantiACausaNaturamDante := True
  moraInterCreationemEtLapsum := False
  diabolusPeccavitStatimPostPrimumInstans := True
  actusMeritoriusInPrimoInstanti := False
  supremusInterCadentesSimpliciterSummus := True
  motivumSuperbiaeEstExcellentia := True
  peccatumAngeliExPronitateNaturae := False
  peccatumPrimiAngeliCausaAliisInducens := True
  peccatumPrimiAngeliCausaCogens := False
  consentientesInCulpaSubdunturInPoena := True
  pluresAngeliPermanseruntQuamPeccaverunt := True
  totCecideruntQuotRemanserunt := False
  peccatumContraInclinationemNaturalemRarius := True

/-- Confirms `witnessState` uses `omega0Ontologia` from `CanonicalUniverse`. -/
theorem witnessState_grounded_in_omega0 :
    witnessState.ontologia = omega0Ontologia := rfl

/-- Confirms `witnessState` satisfies the full `RespondeoBody` of `I_Q60_Q63_DeAngelis`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_Q60_Q63_DeAngelis.RespondeoBody witnessState := by
  refine ⟨defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro a o hO
      dsimp only [witnessState] at hO ⊢
      cases a <;> cases o <;>
        simp [disputatioOf, ObjectionTag.toNat] at hO <;>
        first
        | exact Or.inr (by decide)
        | exact Or.inl ⟨.res1, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res1, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res2, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res2, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res3, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res3, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res4, .refutedPremise, by decide, by decide⟩
        | exact Or.inl ⟨.res4, .distinguishedSecundumQuid, by decide, by decide⟩
        | exact Or.inl ⟨.res5, .refutedPremise, by decide, by decide⟩
    · intro _ _ _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · intro _ _; exact Iff.rfl
    · dsimp only [witnessState]
      exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide, by decide⟩
    · dsimp only [witnessState]
      exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide, by decide⟩
    · dsimp only [witnessState]
      exact ⟨by decide, by decide, by decide, by decide, by decide, by decide,
        by decide, by decide, by decide, by decide, by decide, by decide⟩
  · -- CoreQ60_DeDilectioneAngelorum
    exact ⟨⟨rfl, trivial, trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, id, id⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, id, (fun h => by cases h), ⟨rfl, rfl⟩⟩,
      ⟨trivial, trivial, trivial, id, id⟩⟩
  · -- CoreQ61_DeCreationeAngelorum
    refine ⟨⟨rfl, ?_, trivial, trivial, trivial, trivial, trivial, id⟩,
      ⟨id, trivial, trivial⟩,
      ⟨id, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, id⟩⟩
    intro h
    cases h
  · -- CoreQ62_DePerfectioneAngelorum
    exact ⟨⟨trivial, trivial, id, (fun h => by cases h), ⟨rfl, rfl⟩⟩,
      ⟨trivial, trivial, id⟩,
      ⟨trivial, trivial⟩,
      ⟨trivial, trivial, trivial, id⟩,
      ⟨trivial, trivial, id⟩,
      ⟨trivial, trivial, id⟩,
      ⟨trivial, trivial, id⟩,
      ⟨rfl, id, trivial, trivial, trivial⟩,
      ⟨id, trivial, id, trivial⟩⟩
  · -- CoreQ63_DeMalitiaAngelorum
    exact ⟨⟨trivial, trivial, trivial, trivial, id, id⟩,
      ⟨trivial, trivial, trivial, id⟩,
      ⟨rfl, trivial, id, trivial, trivial, (fun h => by cases h), ⟨rfl, rfl⟩⟩,
      ⟨id, trivial, trivial, trivial⟩,
      ⟨id, trivial, trivial⟩,
      ⟨id, trivial, id⟩,
      ⟨trivial, trivial, id⟩,
      ⟨trivial, id, trivial⟩,
      ⟨trivial, id, trivial⟩⟩

end FormalSumma.Models.I_Q60_Q63_DeAngelisModel
