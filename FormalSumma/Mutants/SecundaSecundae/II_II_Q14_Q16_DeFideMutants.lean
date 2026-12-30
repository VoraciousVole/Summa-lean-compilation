import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q14_Q16_DeFide

/-!
@provenance st_id="II-II.q14.a1" locus="obiectiones" authorship=ADVERSARIAL_VERIFIER register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PersonaDivina", "EssentiaDivina", "Habitus", "StatusViae", "InVia", "Simpliciter", "SecundumQuid", "ActusHumanus", "ActusHominis", "QuodIntelligitur", "QuoIntelligitur", "Lex", "LexVetus"]
@english_summary "Adversarial objection and historical counter-position mutants for ST II-II qq. 14-16, dual-proving refutation under RespondeoBody and counterfeit satisfiability without importing the Model witness."
-/
namespace FormalSumma.Mutants.II_II_Q14_Q16_DeFideMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q14_Q16_DeFide
open FormalSumma.Adjudicated.II_II_Q14_Q16_DeFide

/-- Independent baseline state grounded in `Ω₀` (`petrusViator` / `paulusViator`) for constructing counterfeit mutant witnesses without importing the Model module. -/
def counterfeitBaseState : II_II_Q14_Q16_DeFideState where
  ip := defaultIP
  ordoModalis :=
    { necessariumAbsolute := fun _ => False
      necessariumExSuppositione := fun P => P
      conveniens := fun P => P
      possibile := fun P => P
      abs_impl_supp := fun _ h => False.elim h
      supp_impl_poss := fun _ h => h
      conv_impl_poss := fun _ h => h }
  systemaTrinitarium :=
    { essentiaUnica := .essentiaDivina
      essentiaPersonae := fun _ => .essentiaDivina
      idemReCumEssentia := fun _ => rfl
      relatioConstitutiva := fun
        | .pater => .paternitas
        | .filius => .filiatio
        | .spiritusSanctus => .spiratioPassiva
      distinctioOppositione := by
        intro p q hpq
        cases p <;> cases q <;> simp_all <;> decide }
  qualMalitia :=
    { simpliciter := fun l => l = .malitiaExContemptuDonorum
      secundumQuid := fun r l => r = ratio_ExHabitu ∧ l = .malitiaExHabitu }
  qualIrremissibile :=
    { simpliciter := fun l => l = .impoenitentiaFinalis
      secundumQuid := fun r l =>
        (r = ratio_SecundumNaturamMorbi ∧ l = .malitiaExContemptuDonorum) ∨
        (r = ratio_QuoadPoenam ∧ l = .blasphemiaVerboInSpiritum) }
  qualCulpaVisionis :=
    { simpliciter := fun l => l = .caecitasMentisCulpa
      secundumQuid := fun r l =>
        (r = ratio_SecundumPoena ∧ l = .caecitasMentisPoena) ∨
        (r = ratio_ExDefectuOrganico ∧ l = .impedimentumOrganicumAmentiae) }
  distBlasphemiaEtMalitia := { idemRe := fun a b => a = b, differensRatione := fun a b => a ≠ b }
  cognitioHebetudo := { quodIntelligitur := .essentiaObiecti, quoIntelligitur := .mediumSigniEtEffectus }
  lexVetus :=
    { estOrdinatioRationis := petrusViator.ecclesialBonds.jurisdiction = true
      adBonumCommune := Ω₀.eucharistia = true
      aCuraCommunitatis := petrusViator.personId ≠ paulusViator.personId
      promulgatio := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
      praecipit := fun l =>
        l = .articuliFideiSubordinati ∨
        l = .praeceptumDocendiEtDiscendi ∨
        l = .praeceptumMeditandi ∨
        l = .signumMemorialeSensibile }
  lexNova :=
    { estOrdinatioRationis := Ω₀.dimensioSust = true
      adBonumCommune := petrusViator.graceAndHabits.charity = true
      aCuraCommunitatis := paulusViator.graceAndHabits.synderesis = true
      promulgatio := petrusViator.characters.baptism = true
      praecipit := fun l => l ≠ .caecitasMentisCulpa }

  blasphemiaTripliciterAccipitur := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  bonitasAppropriaturSpirituiSancto := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  peccatumExMalitiaOpponiturBonitati := petrusViator.personId ≠ paulusViator.personId
  malitiaExHabituEstGeneralePeccatum := paulusViator.graceAndHabits.acquiredJustice = false
  malitiaExContemptuEstPeccatumInSpiritum := paulusViator.graceAndHabits.sanctifyingGrace = false

  sexSpeciesConvenienterAssignantur := Ω₀.agents.length > 1
  desperatioEtPraesumptioCircaIudicium := petrusViator.statusViae = .inVia
  impugnatioVeritatisEtInvidentiaCircaDona := petrusViator.graceAndHabits.infusedVirtues = true
  impoenitentiaEtObstinatioCircaPeccatum := paulusViator.statusViae = .inVia
  speciesCompletae := fun _ => petrusViator ≠ paulusViator

  impoenitentiaFinalisIrremissibilisSimpliciter := (stepMors paulusViator .damnatus).statusViae = .damnatus
  blasphemiaIrremissibilisQuoadPoenam := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  malitiaExContemptuIrremissibilisSecundumMorbum := (stepActus paulusViator false true).graceAndHabits.charity = false
  divinaMisericordiaPotestSanareExParteMedici := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  statusViaePeccatorisInVia := paulusViator.statusViae

  malitiaExHabituPraesupponitActusPraecedentes := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  malitiaExContemptuPossibilisAPrincipio := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  contemptusAPrincipioVixAcciditInPerfectis := petrusViator.graceAndHabits.charity = true

  caecitasMentisEstPrivatioPrincipiiVisionis := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  lumenRationisNaturalisNunquamTollitur := petrusViator.graceAndHabits.synderesis = true
  subtractioGratiaeEstPoenaNonCulpa := (stepActus petrusViator false true).characters = petrusViator.characters
  aversioVoluntariaMentisEstCulpa := petrusViator.personId = 1
  impedimentumOrganicumNonEstCulpa := omega0Ontologia.materiaPrima (.homo paulusViator)
  genusActusAversionisMentis := .actusHumanus
  genusActusAmentiaeOrganicae := .actusHominis

  hebetudoSensusOpponiturAcuitatiPenetrandi := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  caecitasMentisPrivatTotaliterVisum := omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis
  hebetudoSensusDistinctaACaecitateMentis := LocusDeFide.hebetudoSensus ≠ LocusDeFide.caecitasMentisCulpa
  utraqueOpponiturDonoIntellectus := petrusViator ∈ Ω₀.agents

  perfectioIntellectusExigitAbstractionem := omega0Ontologia.gradus .angelusMichael = .substantiaSeparataAngelus
  delectatioTactusFixatIntentionem := omega0Ontologia.inhaerentiaActualis .albedoInhaerens
  luxuriaCausatPraecipueCaecitatemMentis := LocusDeFide.luxuria ≠ LocusDeFide.gula
  gulaCausatPraecipueHebetudinemSensus := LocusDeFide.gula ≠ LocusDeFide.luxuria
  abstinentiaEtCastitasDisponuntAdSapientiam := petrusViator.ecclesialBonds.vows = true
  modusCausalitatisDelectationisCircaMentem := .perSe

  lexPraesupponitSubiectionemRecipientis := petrusViator.ecclesialBonds.jurisdiction = true
  primaSubiectioDeoEstPerFidem := omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  fidesPraeambulaSupponiturAntePraecepta := LocusDeFide.fidesPraeambulaSubiectionis ≠ LocusDeFide.articuliFideiSubordinati
  articuliSubordinatiFideiPraecipiuntur := petrusViator.characters.baptism = true
  lexVetusTradiditPraeceptaFideiImplicite := paulusViator.characters.baptism = true

  praeceptaScientiaeConvenienterTradita := Ω₀.eucharistia = true
  acceptioScientiaePerDoctrinamEtDisciplinam := petrusViator.characters.orders = some .presbyter
  ususScientiaePerMeditationem := paulusViator.characters.orders = none
  conservatioScientiaePerSignaSensibilia := omega0Ontologia.gradus .speciesEucharisticaSineSubiecto = .speciesSacramentalisSineSubiecto
  modusDerivationisSignorumMemorialium := .determinatio

  numObiectiones := fun aid =>
    if aid = id_II_II_q14_a2 then 4
    else if aid = id_II_II_q16_a1 then 5
    else if aid = id_II_II_q16_a2 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q14_a2 then 4
    else if aid = id_II_II_q15_a2 then 0
    else if aid = id_II_II_q16_a1 then 5
    else if aid = id_II_II_q16_a2 then 4
    else 3
  resolvit := fun aid r o m =>
    if aid = id_II_II_q15_a1 ∧ r = 3 ∧ o = 3 then m = .distinguishedSecundumQuid
    else aid ≠ id_II_II_q15_a2 ∧ r = o ∧ m = .refutedPremise
  directeResponsus := fun aid o =>
    aid = id_II_II_q15_a2 ∧ (o = 1 ∨ o = 2 ∨ o = 3)
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q15_a2

/-! ### Mutant 1 (`II-II.q14.a1`): Collapsing Habitual Malice into Sin Against the Holy Ghost *Simpliciter* -/

/-- Objection mutant (`ST II-II, q. 14, a. 1, obj. 3`): asserts that sinning from an acquired vicious habit (`malitiaExHabitu`) is *simpliciter* a sin against the Holy Ghost. -/
def OBJ_q14_a1_MalitiaExHabituSimpliciter (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.qualMalitia.simpliciter .malitiaExHabitu

theorem OBJ_q14_a1_MalitiaExHabituSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q14_a1_MalitiaExHabituSimpliciter M := by
  intro M hB hMut
  exact hB.2.1.2.2.2.2.2.2.1 hMut

theorem OBJ_q14_a1_MalitiaExHabituSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_q14_a1_MalitiaExHabituSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q14_Q16_DeFideState :=
    { counterfeitBaseState with
      qualMalitia :=
        { simpliciter := fun l => l = .malitiaExContemptuDonorum ∨ l = .malitiaExHabitu
          secundumQuid := fun r l => r = ratio_ExHabitu ∧ l = .malitiaExHabitu } }
  have hMut : OBJ_q14_a1_MalitiaExHabituSimpliciter M_counter := Or.inr rfl
  exact ⟨M_counter, hMut, fun hB => OBJ_q14_a1_MalitiaExHabituSimpliciter_refuted M_counter hB hMut⟩

/-! ### Mutant 2 (`II-II.q14.a3`): Rigorist Irremissibility *Simpliciter* & *Ex Parte Medici* -/

/-- Historical counter-position / objection mutant (`ST II-II, q. 14, a. 3, obj. 1-2` / Novatian rigorism): asserts that contemptuous sin against the Holy Ghost is *simpliciter* unpardonable and incurable even *ex parte medici*. -/
def MUT_q14_a3_RigorismusIrremissibilis (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.qualIrremissibile.simpliciter .malitiaExContemptuDonorum ∧
  M.qualIrremissibile.secundumQuid ratio_ExParteMedici .malitiaExContemptuDonorum

theorem MUT_q14_a3_RigorismusIrremissibilis_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q14_a3_RigorismusIrremissibilis M := by
  intro M hB hMut
  exact hB.2.2.2.1.2.2.2.2.2.2.1 hMut.1

theorem MUT_q14_a3_RigorismusIrremissibilis_counterfeit_sat :
    ∃ M_counter, MUT_q14_a3_RigorismusIrremissibilis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q14_Q16_DeFideState :=
    { counterfeitBaseState with
      qualIrremissibile :=
        { simpliciter := fun l => l = .impoenitentiaFinalis ∨ l = .malitiaExContemptuDonorum
          secundumQuid := fun _ l => l = .malitiaExContemptuDonorum } }
  have hMut : MUT_q14_a3_RigorismusIrremissibilis M_counter := ⟨Or.inr rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_q14_a3_RigorismusIrremissibilis_refuted M_counter hB hMut⟩

/-! ### Mutant 3 (`II-II.q15.a1`): Conflating Penal Grace-Withdrawal & Organic Impairment with Culpable Sin -/

/-- Objection mutant (`ST II-II, q. 15, a. 1, obj. 1 & 3`): asserts that penal blindness (`caecitasMentisPoena`) is culpable *simpliciter* and organic madness (`amentia organica`) is a deliberate `actusHumanus`. -/
def OBJ_q15_a1_PoenaEtAmentiaSuntCulpae (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.qualCulpaVisionis.simpliciter .caecitasMentisPoena ∧
  M.genusActusAmentiaeOrganicae = .actusHumanus

theorem OBJ_q15_a1_PoenaEtAmentiaSuntCulpae_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q15_a1_PoenaEtAmentiaSuntCulpae M := by
  intro M hB hMut
  exact hB.2.2.2.2.2.1.2.2.2.2.2.2.2.2.1 hMut.1

theorem OBJ_q15_a1_PoenaEtAmentiaSuntCulpae_counterfeit_sat :
    ∃ M_counter, OBJ_q15_a1_PoenaEtAmentiaSuntCulpae M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q14_Q16_DeFideState :=
    { counterfeitBaseState with
      qualCulpaVisionis :=
        { simpliciter := fun l => l = .caecitasMentisCulpa ∨ l = .caecitasMentisPoena
          secundumQuid := fun _ _ => False }
      genusActusAmentiaeOrganicae := .actusHumanus }
  have hMut : OBJ_q15_a1_PoenaEtAmentiaSuntCulpae M_counter := ⟨Or.inr rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_q15_a1_PoenaEtAmentiaSuntCulpae_refuted M_counter hB hMut⟩

/-! ### Mutant 4 (`II-II.q15.a2`): Forced Bijective *Disputatio* Collapse on `II-II.q15.a2` -/

/-- Structural/doctrinal mutant: forces `II-II.q15.a2` into a bijective 3-response topology (`numResponsiones id_II_II_q15_a2 = 3`) instead of the non-bijective `0` `Respondeo ad` replies. -/
def MUT_q15_a2_BijectiveCollapse (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.numResponsiones id_II_II_q15_a2 = 3

theorem MUT_q15_a2_BijectiveCollapse_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q15_a2_BijectiveCollapse M := by
  intro M hB hMut
  have hZero : M.numResponsiones id_II_II_q15_a2 = 0 :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1.2.2.2.1
  dsimp [MUT_q15_a2_BijectiveCollapse] at hMut
  rw [hZero] at hMut
  cases hMut

theorem MUT_q15_a2_BijectiveCollapse_counterfeit_sat :
    ∃ M_counter, MUT_q15_a2_BijectiveCollapse M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q14_Q16_DeFideState :=
    { counterfeitBaseState with
      numResponsiones := fun aid =>
        if aid = id_II_II_q14_a2 then 4
        else if aid = id_II_II_q16_a1 then 5
        else if aid = id_II_II_q16_a2 then 4
        else 3 }
  have hMut : MUT_q15_a2_BijectiveCollapse M_counter := by
    simp [M_counter, MUT_q15_a2_BijectiveCollapse, id_II_II_q14_a2, id_II_II_q15_a2, id_II_II_q16_a1, id_II_II_q16_a2]
  exact ⟨M_counter, hMut, fun hB => MUT_q15_a2_BijectiveCollapse_refuted M_counter hB hMut⟩

/-! ### Mutant 5 (`II-II.q16.a1`): Commanding Foundational Preambular Faith by Positive Legal Precept -/

/-- Objection mutant (`ST II-II, q. 16, a. 1, obj. 1`): asserts that `LexVetus` directly commands foundational faith (`fidesPraeambulaSubiectionis`), inverting the legal presupposition of primary subjection. -/
def OBJ_q16_a1_FidesPraeambulaPraecipitur (M : II_II_Q14_Q16_DeFideState) : Prop :=
  M.lexVetus.praecipit .fidesPraeambulaSubiectionis

theorem OBJ_q16_a1_FidesPraeambulaPraecipitur_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q16_a1_FidesPraeambulaPraecipitur M := by
  intro M hB hMut
  exact hB.2.2.2.2.2.2.2.2.1.2.2.2.2.2.2.2.2 hMut

theorem OBJ_q16_a1_FidesPraeambulaPraecipitur_counterfeit_sat :
    ∃ M_counter, OBJ_q16_a1_FidesPraeambulaPraecipitur M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q14_Q16_DeFideState :=
    { counterfeitBaseState with
      lexVetus :=
        { counterfeitBaseState.lexVetus with
          praecipit := fun l => l = .fidesPraeambulaSubiectionis ∨ l = .articuliFideiSubordinati } }
  have hMut : OBJ_q16_a1_FidesPraeambulaPraecipitur M_counter := Or.inl rfl
  exact ⟨M_counter, hMut, fun hB => OBJ_q16_a1_FidesPraeambulaPraecipitur_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.II_II_Q14_Q16_DeFideMutants
