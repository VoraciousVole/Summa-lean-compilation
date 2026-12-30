import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q60_Q63_DeAngelis

/-!
@provenance st_id="I.q60.a1" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Natura", "Essentia", "Esse", "Beatitudo", "Gratia", "Simpliciter", "SecundumQuid"]
@english_summary "Independent adversarial mutants (objections and historical counter-positions) for ST I, qq. 60-63 (I_Q60_Q63_DeAngelis). Each mutant is proved strictly refuted by RespondeoBody and counterfeit-satisfiable by a concrete modified I_Q60_Q63_DeAngelisState grounded in CanonicalUniverse (Ω₀)."
-/

namespace FormalSumma.Mutants.I_Q60_Q63_DeAngelisMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q60_Q63_DeAngelis
open FormalSumma.Adjudicated.I_Q60_Q63_DeAngelis

/-- Local modal baseline for constructing counterfeit states without importing the Model module. -/
private def counterfeitOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/-- Local baseline state grounded in `omega0Ontologia` used to construct counterfeit models. -/
private def baseCounterfeitState : I_Q60_Q63_DeAngelisState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := counterfeitOrdoModalis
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

/-! ## Mutant 1 (`OBJ_I_q60_a5_SelfLoveAboveGod`): Objection Mutant Against `I.q60.a5` -/

/--
@provenance st_id="I.q60.a5" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
Objection position claiming an angel by nature loves himself more than God and that natural love without charity is perverse.
-/
def OBJ_I_q60_a5_SelfLoveAboveGod (M : I_Q60_Q63_DeAngelisState) : Prop :=
  ¬ M.angelusNaturaliterDiligitDeumPlusQuamSe ∧
  M.dilectioNaturalisPerversaSineCaritate

theorem OBJ_I_q60_a5_SelfLoveAboveGod_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_q60_a5_SelfLoveAboveGod M := by
  intro M hB hMut
  exact hMut.1 (thm_I_q60_a5 M hB).1

theorem OBJ_I_q60_a5_SelfLoveAboveGod_counterfeit_sat :
    ∃ M_counter, OBJ_I_q60_a5_SelfLoveAboveGod M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q60_Q63_DeAngelisState :=
    { baseCounterfeitState with
      angelusNaturaliterDiligitDeumPlusQuamSe := False
      dilectioNaturalisPerversaSineCaritate := True }
  refine ⟨M_counter, ⟨id, trivial⟩, ?_⟩
  intro hB
  exact (thm_I_q60_a5 M_counter hB).1

/-! ## Mutant 2 (`MUT_I_q61_a2_AngelsCoeternalWithGod`): Historical Counter-Position Against `I.q61.a2` -/

/--
@provenance st_id="I.q61.a2" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
Avicennian / eternal-emanation counter-position asserting angels existed from eternity rather than being created ex nihilo after non-being.
-/
def MUT_I_q61_a2_AngelsCoeternalWithGod (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.angelusAbAeterno ∧
  ¬ M.creatioExNihiloPostNonEsse

theorem MUT_I_q61_a2_AngelsCoeternalWithGod_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q61_a2_AngelsCoeternalWithGod M := by
  intro M hB hMut
  exact (thm_I_q61_a2 M hB).1 hMut.1

theorem MUT_I_q61_a2_AngelsCoeternalWithGod_counterfeit_sat :
    ∃ M_counter, MUT_I_q61_a2_AngelsCoeternalWithGod M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q60_Q63_DeAngelisState :=
    { baseCounterfeitState with
      angelusAbAeterno := True
      creatioExNihiloPostNonEsse := False }
  refine ⟨M_counter, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact (thm_I_q61_a2 M_counter hB).1 trivial

/-! ## Mutant 3 (`MUT_I_q62_a1_CreatedInSupernaturalBeatitude`): Historical Counter-Position Against `I.q62.a1` -/

/--
@provenance st_id="I.q62.a1" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
Counter-position asserting angels were created from the beginning in consummated supernatural beatitude simpliciter.
-/
def MUT_I_q62_a1_CreatedInSupernaturalBeatitude (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.angeliCreatiInBeatitudineSupernaturali ∧
  M.beatitudoInCreatione.simpliciter M.angelusViator

theorem MUT_I_q62_a1_CreatedInSupernaturalBeatitude_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q62_a1_CreatedInSupernaturalBeatitude M := by
  intro M hB hMut
  exact (thm_I_q62_a1 M hB).2.2.1 hMut.1

theorem MUT_I_q62_a1_CreatedInSupernaturalBeatitude_counterfeit_sat :
    ∃ M_counter, MUT_I_q62_a1_CreatedInSupernaturalBeatitude M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q60_Q63_DeAngelisState :=
    { baseCounterfeitState with
      angeliCreatiInBeatitudineSupernaturali := True
      beatitudoInCreatione :=
        ⟨fun _ => True, fun r x => x = .angelusMichael ∧ r = .perfectioNaturalis⟩ }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_I_q62_a1 M_counter hB).2.2.1 trivial

/-! ## Mutant 4 (`OBJ_I_q62_a8_BeatifiedAngelsCanSin`): Objection Mutant Against `I.q62.a8` -/

/--
@provenance st_id="I.q62.a8" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
Origenist / objection counter-position asserting that even beatified angels beholding God's essence retain the capacity to sin.
-/
def OBJ_I_q62_a8_BeatifiedAngelsCanSin (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.angelusBeatusPotestPeccare

theorem OBJ_I_q62_a8_BeatifiedAngelsCanSin_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_q62_a8_BeatifiedAngelsCanSin M := by
  intro M hB hMut
  exact (thm_I_q62_a8 M hB).2.1 hMut

theorem OBJ_I_q62_a8_BeatifiedAngelsCanSin_counterfeit_sat :
    ∃ M_counter, OBJ_I_q62_a8_BeatifiedAngelsCanSin M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q60_Q63_DeAngelisState :=
    { baseCounterfeitState with
      angelusBeatusPotestPeccare := True }
  refine ⟨M_counter, trivial, ?_⟩
  intro hB
  exact (thm_I_q62_a8 M_counter hB).2.1 trivial

/-! ## Mutant 5 (`MUT_I_q63_a4_ManicheanNaturallyEvilDemons`): Historical Counter-Position Against `I.q63.a4` -/

/--
@provenance st_id="I.q63.a4" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
Manichean dualist counter-position asserting that some demons are evil by nature rather than by their own free will.
-/
def MUT_I_q63_a4_ManicheanNaturallyEvilDemons (M : I_Q60_Q63_DeAngelisState) : Prop :=
  M.aliquiDaemonesNaturaliterMali ∧
  ¬ M.daemonesMaliPerPropriamVoluntatem

theorem MUT_I_q63_a4_ManicheanNaturallyEvilDemons_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q63_a4_ManicheanNaturallyEvilDemons M := by
  intro M hB hMut
  exact (thm_I_q63_a4 M hB).1 hMut.1

theorem MUT_I_q63_a4_ManicheanNaturallyEvilDemons_counterfeit_sat :
    ∃ M_counter, MUT_I_q63_a4_ManicheanNaturallyEvilDemons M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q60_Q63_DeAngelisState :=
    { baseCounterfeitState with
      aliquiDaemonesNaturaliterMali := True
      daemonesMaliPerPropriamVoluntatem := False }
  refine ⟨M_counter, ⟨trivial, id⟩, ?_⟩
  intro hB
  exact (thm_I_q63_a4 M_counter hB).1 trivial

end FormalSumma.Mutants.I_Q60_Q63_DeAngelisMutants
