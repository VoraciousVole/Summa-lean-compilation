import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q93_Q97_DeHomine

/-!
@provenance st_id="I.q93.a1" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
@latin_terms ["ImagoDei", "Similitudo", "Vestigium", "Gratia", "Dominium", "BonumCommune", "Simpliciter", "SecundumQuid"]
@english_summary "Independent adversarial mutants (objections and historical counter-positions) for ST I, qq. 93-97 (I_Q93_Q97_DeHomine). Each mutant is proved strictly refuted by RespondeoBody and counterfeit-satisfiable by a concrete modified I_Q93_Q97_DeHomineState grounded in CanonicalUniverse (Ω₀)."
-/

namespace FormalSumma.Mutants.I_Q93_Q97_DeHomineMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q93_Q97_DeHomine
open FormalSumma.Adjudicated.I_Q93_Q97_DeHomine

/-- Local Trinitarian baseline for constructing counterfeit states without importing the Model module. -/
private def counterfeitTrinitas : SystemaTrinitarium Unit where
  essentiaUnica := ()
  essentiaPersonae := fun _ => ()
  idemReCumEssentia := fun _ => rfl
  relatioConstitutiva := fun
    | .pater => .paternitas
    | .filius => .filiatio
    | .spiritusSanctus => .spiratioPassiva
  distinctioOppositione := fun p q hpq => by
    cases p <;> cases q <;> simp_all

/-- Local modal baseline for constructing counterfeit states without importing the Model module. -/
private def counterfeitOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/-- Local governance law baseline for constructing counterfeit states. -/
private def counterfeitLexGovernance : Lex Unit where
  estOrdinatioRationis := True
  adBonumCommune := True
  aCuraCommunitatis := True
  promulgatio := True
  praecipit := fun _ => True

/-- Local beatified agent derived from `petrusViator` via `stepMors`. -/
private def counterfeitBeatusAgent : RationalAgentState :=
  stepMors petrusViator .comprehensorBeatus

/-- Local baseline state grounded in `omega0Ontologia` used to construct counterfeit models. -/
private def baseCounterfeitState :
    FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.I_Q93_Q97_DeHomineState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  E := Unit
  trinitas := counterfeitTrinitas
  ordoModalis := counterfeitOrdoModalis
  Actus := Unit
  lexGovernance := counterfeitLexGovernance
  deus := .deusActusPurus
  angelus := .angelusMichael
  homoInnocentia := .homo petrusViator
  homoIustus := .homo petrusViator
  homoBeatus := .homo counterfeitBeatusAgent
  homoPeccator := .homo paulusViator
  creaturaIrrationalis := .panisSubstantia
  hasObjection := fun a o =>
    match a, o with
    | .I_q93_a4, .obj1 => True | .I_q93_a4, .obj2 => True | .I_q93_a4, .obj3 => True | .I_q93_a4, _ => False
    | .I_q93_a5, .obj1 => True | .I_q93_a5, .obj2 => True | .I_q93_a5, .obj3 => True | .I_q93_a5, .obj4 => True | .I_q93_a5, _ => False
    | .I_q94_a2, .obj1 => True | .I_q94_a2, .obj2 => True | .I_q94_a2, .obj3 => True | .I_q94_a2, _ => False
    | .I_q96_a2, .obj1 => True | .I_q96_a2, .obj2 => True | .I_q96_a2, .obj3 => True | .I_q96_a2, _ => False
    | .I_q96_a4, .obj1 => True | .I_q96_a4, .obj2 => True | .I_q96_a4, .obj3 => True | .I_q96_a4, _ => False
    | .I_q97_a1, .obj1 => True | .I_q97_a1, .obj2 => True | .I_q97_a1, .obj3 => True | .I_q97_a1, .obj4 => True | .I_q97_a1, _ => False
    | .I_q97_a2, .obj1 => True | .I_q97_a2, .obj2 => True | .I_q97_a2, .obj3 => True | .I_q97_a2, .obj4 => True | .I_q97_a2, _ => False
    | .I_q97_a4, .obj1 => True | .I_q97_a4, .obj2 => True | .I_q97_a4, .obj3 => True | .I_q97_a4, _ => False
    | _, _ => True
  hasSedContra := fun a s =>
    match a, s with
    | .I_q97_a4, _ => True
    | _, .sc1 => True
    | _, .sc2 => False
  hasReply := fun a r =>
    match a, r with
    | .I_q93_a4, .res1 => True | .I_q93_a4, .res2 => True | .I_q93_a4, _ => False
    | .I_q93_a5, .res1 => True | .I_q93_a5, .res2 => True | .I_q93_a5, _ => False
    | .I_q94_a2, .res1 => True | .I_q94_a2, .res2 => True | .I_q94_a2, _ => False
    | .I_q96_a2, _ => False
    | .I_q96_a4, _ => False
    | .I_q97_a1, .res1 => True | .I_q97_a1, .res2 => True | .I_q97_a1, .res3 => True | .I_q97_a1, _ => False
    | .I_q97_a2, .res1 => True | .I_q97_a2, .res2 => True | .I_q97_a2, _ => False
    | .I_q97_a4, _ => False
    | _, _ => True
  replyResolvesTarget := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  estImagoDei := fun x => x = .angelusMichael ∨ ∃ s, x = .homo s
  estVestigiumDei := fun _ => True
  estSimilitudoDei := fun _ => True
  exemplarInfinitumExceditCopy := True
  imagoAdditOriginemExAlio := True
  imagoPerfectaExigitAequalitatem := True
  imagoInHomineEstAequalis := False
  imagoInHomineImperfectaAdDeum := True
  imagoRequiratSimilitudinemSpeciei := True
  similitudoInSolisGenericisSufficit := False
  gradusSimilitudinisCreaturae := fun
    | .panisSubstantia => .secundumEsse
    | .albedoInhaerens => .secundumEsse
    | _ => .secundumIntelligere
  imagoDeiProprieInCreaturaIntellectuali := fun x => x = .angelusMichael ∨ ∃ s, x = .homo s
  imagoDeiInIrrationali := False
  imagoDeiAngelusVsHomoQual :=
    ⟨fun x => x = .angelusMichael,
     fun r x => (r = .naturaIntellectualisPrincipaliter ∧ x = .angelusMichael) ∨
                (r = .accidentaliterCorporalia ∧ x = .homo petrusViator)⟩
  angelusMagisAdImaginemSimpliciter := True
  homoMagisAdImaginemAccidentaliter := True
  habetGradumImaginis := fun x g =>
    match x, g with
    | .homo s, .creationisAptitudoNaturalis => s = petrusViator ∨ s = paulusViator ∨ s = counterfeitBeatusAgent
    | .homo s, .recreationisGratia => s = petrusViator ∨ s = counterfeitBeatusAgent
    | .homo s, .similitudinisGloria => s = counterfeitBeatusAgent
    | _, _ => False
  omnisHomoHabetAptitudinemNaturalem := True
  imagoEstSecundumNaturamDivinam := fun x => x = .angelusMichael ∨ ∃ s, x = .homo s
  imagoEstSecundumTrinitatemPersonarum := fun x => x = .angelusMichael ∨ ∃ s, x = .homo s
  distinctioPersonarumSecundumOriginem := True
  imagoInHomineSecundumMentemTantum := fun x => x = .homo petrusViator
  vestigiumInPartibusInferioribus := fun x => x = .homo petrusViator
  imagoPrimoEtPrincipaliterInActibus := fun x => x = .homo petrusViator
  imagoSecundarioInPotentiisEtHabitibus := fun x => x = .homo petrusViator
  verbumCordisExNotitia := fun x => x = .homo petrusViator
  amorProcedensExVerbo := fun x => x = .homo petrusViator
  obiectumDiversificatSpeciemVerbiEtAmoris := True
  imagoAttingitDeumUtObiectum := fun x => x = .homo petrusViator
  imagoInConversioneAdSeTantumSineDeo := False
  similitudoDistinguiturAbImagine := True
  similitudoQual := ⟨fun _ => True, fun _ x => x = .homo petrusViator⟩
  viditDeumPerEssentiamInStatuOrdinario := fun _ => False
  visioEssentiaeImmutabiliterFigitInBono := True
  modusCognitionisDei := fun _ => .perEffectusIntelligibiles
  cognovitDeumClariusQuamNosNunc := fun x => x = .homo petrusViator
  impediturASensibilibus := fun _ => False
  viditAngelosPerEssentiam := fun _ => False
  animaConiunctaIntelligitPerPhantasmata := fun x => x = .homo petrusViator
  gradusMotusContemplationis := fun _ => True
  perfectumPraeceditImperfectumInNatura := True
  primusHomoInstitutusUtPrincipiumAliorum := True
  habuitScientiamOmniumNaturalium := fun x => x = .homo petrusViator
  habuitScientiamSupernaturalemNecessariam := fun x => x = .homo petrusViator
  habuitScientiamCogitationumEtContingentium := fun _ => False
  potuitDecipiQual := ⟨fun _ => False, fun _ _ => False⟩
  falsumEstMalumIntellectus := True
  intellectusCircaPropriumObiectumSemperVerus := True
  creatusInGratia := fun x => x = .homo petrusViator
  rectitudoPrimiStatusTriumSubiectionum := True
  ratioSubiectaDeoCausaInferiorum := True
  subiectioInferiorumExNaturaTantum := False
  habuitPassionemAnimae := fun x p =>
    x = .homo petrusViator ∧ (p = .amor ∨ p = .gaudium ∨ p = .desiderium ∨ p = .spes)
  passionesSequebanturIudiciumRationis := fun x => x = .homo petrusViator
  passionesPraeveniebantRationem := fun _ => False
  habuitVirtutemInHabitu := fun x _ => x = .homo petrusViator
  habuitVirtutemInActu := fun x s =>
    x = .homo petrusViator ∧ s ≠ .cumImperfectioneIncompatibili
  virtutesInnocentiaeQual :=
    ⟨fun _ => False,
     fun r x => r = .cumImperfectioneIncompatibili ∧ x = .homo petrusViator⟩
  operaInnocentiaeMagisMeritoria := fun m => m ≠ .exQuantitateOperisProportionali
  gratiaInnocentiaeCopiosiorSineObstaculo := True
  dominabaturAnimalibusOmnibus := fun x => x = .homo petrusViator
  imperfectumOrdinaturAdPerfectum := True
  prudentiaUniversalisHominisVsParticipata := True
  dominabaturAngelis := fun _ => False
  dominiumSuperCreaturasModus := fun x p m =>
    x = .homo petrusViator ∧
    ((p = .viresSensitivae ∧ m = .imperando) ∨
     (p = .viresNaturales ∧ m = .utendo) ∨
     (p = .corpusIpsum ∧ m = .utendo))
  homoContinetQuodammodoOmnia := True
  inaequalitasInInnocentia := fun _ => True
  omnesFuissentAequalesSimpliciter := False
  liberEstCausaSuiServusAdAlium := True
  analogiaDominii := .aequivocum
  dominiumServileInInnocentia := False
  dominiumDirectivumAdBonumCommune := True
  homoEstNaturaliterAnimalSociale := True
  incorruptibilitasInInnocentiaModus := fun m => m = .exParteCausaeEfficientis
  immortalisExGratiaAnimamConservante := fun x => x = .homo petrusViator
  corpusHominisExSeDissolubile := True
  passibilisInInnocentia := fun s => s = .passioCommuniterPerficiens
  impassibilisQual :=
    ⟨fun _ => False,
     fun r x => r = .passioProprieTransmutans ∧ x = .homo petrusViator⟩
  statusVitaeInInnocentia := .vitaAnimalisInnocentiae
  indigebatCibisInInnocentia := fun x => x = .homo petrusViator
  indigebitCibisPostResurrectionem := False
  animaOperaturPerVegetativamInInnocentia := fun x => x = .homo petrusViator
  lignumVitaeCausabatImmortalitatemQual :=
    ⟨fun _ => False,
     fun r x => r = .exParteCausaeEfficientis ∧ x = .homo petrusViator⟩
  lignumVitaePraeservabatADefectioneHumidi := True
  virtusLigniVitaeFinitaAdTempusDeterminatum := True

/-! ## Mutant 1 (`OBJ_I_q93_a2_IrrationalCreaturesImageOfGod`): Objection Mutant Against `I.q93.a2` -/

/--
@provenance st_id="I.q93.a2" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
Objection position claiming generic likeness suffices for an image and that irrational creatures bear the image of God.
-/
def OBJ_I_q93_a2_IrrationalCreaturesImageOfGod
    (M : FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.I_Q93_Q97_DeHomineState) : Prop :=
  M.imagoDeiInIrrationali ∧
  M.similitudoInSolisGenericisSufficit

theorem OBJ_I_q93_a2_IrrationalCreaturesImageOfGod_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.RespondeoBody M →
      ¬ OBJ_I_q93_a2_IrrationalCreaturesImageOfGod M := by
  intro M hB hMut
  exact (thm_I_q93_a2 M hB).2.2.2.2.2.2.2.1 hMut.1

theorem OBJ_I_q93_a2_IrrationalCreaturesImageOfGod_counterfeit_sat :
    ∃ M_counter, OBJ_I_q93_a2_IrrationalCreaturesImageOfGod M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.RespondeoBody M_counter := by
  let M_counter : FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.I_Q93_Q97_DeHomineState :=
    { baseCounterfeitState with
      imagoDeiInIrrationali := True
      similitudoInSolisGenericisSufficit := True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_I_q93_a2 M_counter hB).2.2.2.2.2.2.2.1 trivial

/-! ## Mutant 2 (`MUT_I_q94_a1_AdamSawGodByEssence`): Counter-Position Against `I.q94.a1` -/

/--
@provenance st_id="I.q94.a1" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
Counter-position claiming the first man in his ordinary state of innocence saw God directly through His Essence.
-/
def MUT_I_q94_a1_AdamSawGodByEssence
    (M : FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.I_Q93_Q97_DeHomineState) : Prop :=
  M.viditDeumPerEssentiamInStatuOrdinario M.homoInnocentia ∧
  M.modusCognitionisDei M.homoInnocentia = .perEssentiam

theorem MUT_I_q94_a1_AdamSawGodByEssence_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.RespondeoBody M →
      ¬ MUT_I_q94_a1_AdamSawGodByEssence M := by
  intro M hB hMut
  exact (thm_I_q94_a1 M hB).2.1 hMut.1

theorem MUT_I_q94_a1_AdamSawGodByEssence_counterfeit_sat :
    ∃ M_counter, MUT_I_q94_a1_AdamSawGodByEssence M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.RespondeoBody M_counter := by
  let M_counter : FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.I_Q93_Q97_DeHomineState :=
    { baseCounterfeitState with
      viditDeumPerEssentiamInStatuOrdinario := fun _ => True
      modusCognitionisDei := fun _ => .perEssentiam }
  refine ⟨M_counter, ⟨trivial, rfl⟩, ?_⟩
  intro hB
  exact (thm_I_q94_a1 M_counter hB).2.1 trivial

/-! ## Mutant 3 (`MUT_I_q95_a1_CreatedWithoutGrace`): Historical Counter-Position Against `I.q95.a1` -/

/--
@provenance st_id="I.q95.a1" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
Pelagian / pure-nature counter-position asserting the first man was not created in grace and that original rectitude proceeded from nature alone.
-/
def MUT_I_q95_a1_CreatedWithoutGrace
    (M : FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.I_Q93_Q97_DeHomineState) : Prop :=
  ¬ M.creatusInGratia M.homoInnocentia ∧
  M.subiectioInferiorumExNaturaTantum

theorem MUT_I_q95_a1_CreatedWithoutGrace_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.RespondeoBody M →
      ¬ MUT_I_q95_a1_CreatedWithoutGrace M := by
  intro M hB hMut
  exact hMut.1 (thm_I_q95_a1 M hB).1

theorem MUT_I_q95_a1_CreatedWithoutGrace_counterfeit_sat :
    ∃ M_counter, MUT_I_q95_a1_CreatedWithoutGrace M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.RespondeoBody M_counter := by
  let M_counter : FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.I_Q93_Q97_DeHomineState :=
    { baseCounterfeitState with
      creatusInGratia := fun _ => False
      subiectioInferiorumExNaturaTantum := True }
  refine ⟨M_counter, ⟨id, trivial⟩, ?_⟩
  intro hB
  exact (thm_I_q95_a1 M_counter hB).1

/-! ## Mutant 4 (`OBJ_I_q96_a4_ServileDominionInInnocence`): Objection Mutant Against `I.q96.a4` -/

/--
@provenance st_id="I.q96.a4" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
Objection position claiming dominium is univocal and that servile mastership would have existed even in the state of innocence.
-/
def OBJ_I_q96_a4_ServileDominionInInnocence
    (M : FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.I_Q93_Q97_DeHomineState) : Prop :=
  M.dominiumServileInInnocentia ∧
  M.analogiaDominii = .univocum

theorem OBJ_I_q96_a4_ServileDominionInInnocence_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.RespondeoBody M →
      ¬ OBJ_I_q96_a4_ServileDominionInInnocence M := by
  intro M hB hMut
  exact (thm_I_q96_a4 M hB).2.2.2.1 hMut.1

theorem OBJ_I_q96_a4_ServileDominionInInnocence_counterfeit_sat :
    ∃ M_counter, OBJ_I_q96_a4_ServileDominionInInnocence M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.RespondeoBody M_counter := by
  let M_counter : FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.I_Q93_Q97_DeHomineState :=
    { baseCounterfeitState with
      dominiumServileInInnocentia := True
      analogiaDominii := .univocum }
  refine ⟨M_counter, ⟨trivial, rfl⟩, ?_⟩
  intro hB
  exact (thm_I_q96_a4 M_counter hB).2.2.2.1 trivial

/-! ## Mutant 5 (`MUT_I_q97_a1_NaturalMaterialIncorruptibility`): Counter-Position Against `I.q97.a1` -/

/--
@provenance st_id="I.q97.a1" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
Counter-position asserting that Adam's body in innocence was naturally incorruptible ex parte materiae rather than preserved from intrinsic dissolubility by grace.
-/
def MUT_I_q97_a1_NaturalMaterialIncorruptibility
    (M : FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.I_Q93_Q97_DeHomineState) : Prop :=
  M.incorruptibilitasInInnocentiaModus .exParteMateriae ∧
  ¬ M.corpusHominisExSeDissolubile

theorem MUT_I_q97_a1_NaturalMaterialIncorruptibility_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.RespondeoBody M →
      ¬ MUT_I_q97_a1_NaturalMaterialIncorruptibility M := by
  intro M hB hMut
  exact (thm_I_q97_a1 M hB).2.2.2.1 hMut.1

theorem MUT_I_q97_a1_NaturalMaterialIncorruptibility_counterfeit_sat :
    ∃ M_counter, MUT_I_q97_a1_NaturalMaterialIncorruptibility M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.RespondeoBody M_counter := by
  let M_counter : FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.I_Q93_Q97_DeHomineState :=
    { baseCounterfeitState with
      incorruptibilitasInInnocentiaModus := fun m => m = .exParteMateriae
      corpusHominisExSeDissolubile := False }
  refine ⟨M_counter, ⟨rfl, id⟩, ?_⟩
  intro hB
  exact (thm_I_q97_a1 M_counter hB).2.2.2.1 rfl

end FormalSumma.Mutants.I_Q93_Q97_DeHomineMutants
