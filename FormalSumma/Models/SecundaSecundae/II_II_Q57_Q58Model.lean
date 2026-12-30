import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q57_Q58

/-!
@provenance st_id="II-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "IusNaturale", "IusPositivum", "IusGentium", "IusPaternum", "IusDominativum", "Iustitia", "IustitiaLegalis", "IustitiaParticularis", "BonumCommune", "Habitus", "Virtus", "Voluntas", "MediumRei", "MediumRationis", "Imperium", "GradusEntis", "ActusPurus"]
@english_summary "Adversarial model witness instantiating the adjudicated ST II-II qq. 57-58 state (II_II_Q57_Q58State) directly over the canonical Thomistic universe Ω₀ (CanonicalThomisticUniverse), linking rational agents (petrusViator, paulusViator), omega0Ontologia, and all 16 Disputatio graphs with constructive satisfiability and non-triviality proofs."
-/
namespace FormalSumma.Models.II_II_Q57_Q58Model

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q57_Q58
open FormalSumma.Adjudicated.II_II_Q57_Q58

/-! ### Direct Unification with Canonical Universe `Ω₀` -/

/-- Canonical universe slot unified definitionally with `FormalSumma.Models.Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Rational-agent entity for Peter embedded into `EntitasUniversi`. -/
def petrusEntity : EntitasUniversi := .homo petrusViator

/-- Rational-agent entity for Paul embedded into `EntitasUniversi`. -/
def paulusEntity : EntitasUniversi := .homo paulusViator

/-- External corporeal good entity (bread substance) serving as material referent of exchange. -/
def panisEntity : EntitasUniversi := .panisSubstantia

/-- Definitional unification between this model's universe and `Ω₀`. -/
theorem witness_unifies_omega0 : witnessUniverse = Ω₀ := rfl

/-- Definitional unification between this model's agent list and `Ω₀.agents`. -/
theorem witness_agents_eq_omega0 : witnessUniverse.agents = [petrusViator, paulusViator] := rfl

/-- Definitional agent identity proofs for Peter and Paul inside `Ω₀`. -/
theorem witness_petrus_personId : petrusViator.personId = 1 := rfl
theorem witness_paulus_personId : paulusViator.personId = 2 := rfl

/-- Definitional `omega0Ontologia` grade proofs grounding rational agents and external goods. -/
theorem witness_petrus_gradus :
    omega0Ontologia.gradus petrusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_paulus_gradus :
    omega0Ontologia.gradus paulusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_panis_gradus :
    omega0Ontologia.gradus panisEntity = GradusEntis.substantiaCorporeaBruta := rfl

theorem witness_deus_gradus :
    omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus := rfl

/-- Moral act step growing Paul's acquired justice while preserving his identity in `Ω₀`. -/
def paulusAfterJustAct : RationalAgentState :=
  stepActus paulusViator true false

theorem witness_stepActus_preserves_paulus_id :
    paulusAfterJustAct.personId = paulusViator.personId := rfl

theorem witness_stepActus_preserves_paulus_characters :
    paulusAfterJustAct.characters = paulusViator.characters := rfl

/-! ### Explicit Implicit Premises (`IP-301` .. `IP-305`) Grounded over `Ω₀` -/

/--
@provenance st_id="II-II.q57.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusNaturale", "IusGentium", "IusPositivum", "BonumCommune", "Virtus", "MediumRei"]
@english_summary "Non-vacuous ImplicitPremisesII_II_Q57_Q58 witness coupling IP-301..IP-305 directly to Ω₀ agents, omega0Ontologia grades, and Kernel distinctions."
-/
def omega0IP : ImplicitPremisesII_II_Q57_Q58 where
  ip_301_ulpian_animal_nature_vs_human_reason :=
    SpeciesIuris.iusGentium ≠ SpeciesIuris.iusNaturale ∧
    SpeciesIuris.iusGentium ≠ SpeciesIuris.iusPositivum ∧
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    omega0Ontologia.gradus paulusEntity = .substantiaCompositaRationalis
  ip_302_aristotelian_part_whole_polis :=
    petrusViator.personId ≠ paulusViator.personId ∧
    witnessUniverse.agents.length > 1 ∧
    (∀ (l : Lex SpeciesIuris), estLexVera l → l.adBonumCommune)
  ip_303_faculty_psychology_will_rectification :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    petrusViator.graceAndHabits.acquiredJustice = true ∧
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  ip_304_causal_vs_predicative_generality :=
    ∃ (D : DistinctioReEtRatione SpeciesIuris),
      D.idemRe .iusNaturale .iusNaturale ∧
      D.differensRatione .iusNaturale .iusGentium
  ip_305_objective_real_mean_commensuration :=
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta

theorem omega0IP_301_holds : omega0IP.ip_301_ulpian_animal_nature_vs_human_reason := by
  refine ⟨by decide, by decide, rfl, rfl⟩

theorem omega0IP_302_holds : omega0IP.ip_302_aristotelian_part_whole_polis := by
  refine ⟨by decide, by decide, ?_⟩
  intro _ hl
  exact hl.2.1

theorem omega0IP_303_holds : omega0IP.ip_303_faculty_psychology_will_rectification := by
  refine ⟨by decide, rfl, rfl⟩

theorem omega0IP_304_holds : omega0IP.ip_304_causal_vs_predicative_generality := by
  refine ⟨⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

theorem omega0IP_305_holds : omega0IP.ip_305_objective_real_mean_commensuration := by
  refine ⟨by decide, rfl⟩

/-! ### Canonical `II_II_Q57_Q58State` Witness Instantiated over `Ω₀` -/

/--
@provenance st_id="II-II.q57.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "Iustitia", "BonumCommune", "Habitus", "Virtus", "Voluntas", "MediumRei", "Imperium", "Essentia"]
@english_summary "Constructive witness state for ST II-II qq. 57-58 instantiated directly over Ω₀, linking alteritas ad alterum to petrusViator ≠ paulusViator, justice habits to HabitLedger transitions, legal authority to BondLedger.jurisdiction, and real commensuration to omega0Ontologia."
-/
def witnessState : II_II_Q57_Q58State where
  ip := omega0IP
  ordoModalis := {
    necessariumAbsolute := fun p => p ∧ omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h.1
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  lexHumana := {
    estOrdinatioRationis := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
    adBonumCommune :=
      petrusViator.statusViae = .inVia ∧
      paulusViator.statusViae = .inVia ∧
      petrusViator.personId ≠ paulusViator.personId
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := witnessUniverse.agents.length = 2
    praecipit := fun x => x = .resIusta
  }
  relatioIurisLegis := {
    ipsaResIusta := fun x => x = .resIusta
    ratioIuris := fun l r => l.adBonumCommune ∧ r = .resIusta
    species := fun x =>
      match x with
      | .iusNaturalePrimarium  => .iusNaturale
      | .iusPositivumCivile    => .iusPositivum
      | .iusGentiumInterGentes => .iusGentium
      | .iusPaternumDomesticum => .iusPaternum
      | .iusDominativumHeri    => .iusDominativum
      | _                      => .iusNaturale
    estAlteritas := fun x => x = .resIusta ∧ petrusViator.personId ≠ paulusViator.personId
  }
  distIusEtLex := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distLegalisEtVirtute := {
    idemRe := fun a b => (a = .iustitiaLegalis ∧ b = .virtusAliaMoralis) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  qualIusSimpliciter := {
    simpliciter := fun x => x = .iusNaturalePrimarium
    secundumQuid := fun r x =>
      (r = ratio_ExNaturaRei ∧ x = .iusGentiumInterGentes) ∨
      (r = ratio_Paterna ∧ x = .iusPaternumDomesticum) ∨
      (r = ratio_Dominativa ∧ x = .iusDominativumHeri)
  }
  qualIustitiaAdAlterum := {
    simpliciter := fun x => x = .iustitiaParticularis ∨ x = .iustitiaLegalis
    secundumQuid := fun r x => r = ratio_Metaphorice ∧ x = .passioSensibilis
  }
  qualGeneraleVirtus := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      (r = ratio_SecundumHabitum ∧ x = .iustitiaParticularis) ∨
      (r = ratio_QuoadMateriam ∧ x = .iustitiaParticularis) ∨
      (r = ratio_PerVirtutem ∧ x = .iustitiaLegalis)
  }
  -- Quaestio 57 (De Iure) grounded in Ω₀
  iusEstObiectumIustitiae :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  iusEstIdemQuodLex := LocusIuris.resIusta = LocusIuris.lexScripta
  divisioIurisConveniens :=
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta
  iusNaturaleExNaturaRei :=
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis
  iusPositivumExCondicto := petrusViator.ecclesialBonds.jurisdiction = true
  iusNaturaleEtPositivumDisiuncta := SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum
  iusGentiumRationeInterGentes :=
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    omega0Ontologia.gradus paulusEntity = .substantiaCompositaRationalis
  iusGentiumCommunisAnimalibus :=
    omega0Ontologia.gradus petrusEntity = .substantiaCorporeaBruta
  iusGentiumExCondicto := paulusViator.ecclesialBonds.jurisdiction = true
  iusPaternumEstAlterius := petrusViator.personId ≠ paulusViator.personId
  iusPaternumSimpliciter :=
    GenusAlteritatis.alteritasDomesticaPaterna = GenusAlteritatis.alteritasSimpliciter
  iusDominativumEstAlterius := petrusViator.personId ≠ paulusViator.personId
  iusDominativumSimpliciter :=
    GenusAlteritatis.alteritasDominativa = GenusAlteritatis.alteritasSimpliciter
  modusAlteritatisLoci := fun x =>
    match x with
    | .resIusta              => .alteritasSimpliciter
    | .iusPaternumDomesticum => .alteritasDomesticaPaterna
    | .iusDominativumHeri    => .alteritasDominativa
    | .passioSensibilis      => .alteritasMetaphoricaIntraSe
    | _                      => .alteritasSimpliciter
  -- Quaestio 58 (De Iustitia) grounded in Ω₀
  definitioIustitiaeConveniens :=
    petrusViator.graceAndHabits.acquiredJustice = true ∧
    petrusViator.graceAndHabits.synderesis = true
  iustitiaEstHabitus := petrusViator.graceAndHabits.acquiredJustice = true
  voluntasPerpetuaEtConstans := petrusViator.graceAndHabits.synderesis = true
  iustitiaSemperAdAlterum := petrusViator.personId ≠ paulusViator.personId
  iustitiaIntraSeProprie := petrusViator.personId = paulusViator.personId
  iustitiaEstVirtusMoralis := paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  bonumFacitActumEtHominem :=
    paulusAfterJustAct.personId = paulusViator.personId ∧
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true
  genusActusIustitiae := .actusHumanus
  subiectumIustitiae := .voluntas
  subiectumAliaeVirtutis := .appetitusConcupiscibilis
  iustitiaLegalisOrdinatAdBonumCommune :=
    petrusViator.ecclesialBonds.jurisdiction = true ∧
    ∀ a ∈ witnessUniverse.agents, a.statusViae = .inVia
  iustitiaLegalisImperatAliasVirtutes :=
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    petrusViator.ecclesialBonds.jurisdiction = true
  modusGeneralitatisLegalis := .perVirtutemSiveImperium
  iustitiaLegalisPerPraedicationem :=
    GenusGeneralitatis.perVirtutemSiveImperium = GenusGeneralitatis.perPraedicationem
  iustitiaLegalisIdemEssentiaOmniVirtuti :=
    LocusIuris.iustitiaLegalis = LocusIuris.virtusAliaMoralis
  iustitiaParticularisExsistit := petrusViator ≠ paulusViator
  iustitiaParticularisAdBonumSingulare :=
    paulusViator ∈ witnessUniverse.agents ∧ paulusViator.personId = 2
  materiaIustitiaeParticularis := .operatioExterna
  iustitiaCircaPassiones := MateriaIustitiae.operatioExterna = MateriaIustitiae.passioInterna
  iustitiaCircaOperationesExternas :=
    omega0Ontologia.gradus panisEntity = .substantiaCorporeaBruta ∧
    omega0Ontologia.formaSubstantialis panisEntity
  mediumIustitiae := .mediumRei
  mediumAliarumVirtutum := .mediumRationis
  mediumReiEstEtiamMediumRationis :=
    omega0Ontologia.formaSubstantialis petrusEntity ∧
    omega0Ontologia.formaSubstantialis panisEntity
  actusPropriusReddereUnicuiqueSuum :=
    paulusAfterJustAct.graceAndHabits.acquiredJustice = true ∧
    petrusViator.personId ≠ paulusViator.personId
  iustitiaLegalisPraecipuaInterMorales :=
    petrusViator.ecclesialBonds.jurisdiction = true ∧
    witnessUniverse.agents.length > 1
  iustitiaParticularisPraecipuaSubiecto :=
    PotentiaSubiecti.voluntas ≠ PotentiaSubiecti.appetitusConcupiscibilis
  bonumCommuneExceditPrivatum := witnessUniverse.agents.length > 1
  -- All 16 Disputatio topologies
  numObiectiones := fun aid =>
    if aid = id_II_II_q58_a1 then 6
    else if aid = id_II_II_q58_a2 ∨ aid = id_II_II_q58_a6 then 4
    else 3
  numSedContra := fun aid =>
    if aid = id_II_II_q58_a1 then 0 else 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q58_a1 then 6
    else if aid = id_II_II_q57_a3 ∨ aid = id_II_II_q58_a11 then 2
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q57_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q57_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q57_a3 ∧ ((res = 1 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q57_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q58_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨ (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 1 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q58_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a9 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a10 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a11 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q58_a12 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q57_a3 ∧ obj = 1) ∨
    (aid = id_II_II_q58_a2 ∧ obj = 2) ∨
    (aid = id_II_II_q58_a11 ∧ obj = 2)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q57_a3 ∨ aid = id_II_II_q58_a2 ∨
    aid = id_II_II_q58_a6 ∨ aid = id_II_II_q58_a11

/-! ### Main Model-Satisfaction Proof -/

/--
@provenance st_id="II-II.q58.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "Iustitia", "BonumCommune", "MediumRei", "Habitus", "Voluntas"]
@english_summary "Constructive proof that witnessState instantiated directly over Ω₀ satisfies the full adjudicated RespondeoBody for ST II-II qq. 57-58."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q57_Q58.RespondeoBody witnessState := by
  refine ⟨omega0IP_301_holds, omega0IP_302_holds, omega0IP_303_holds,
          omega0IP_304_holds, omega0IP_305_holds, ?_⟩
  simp [witnessState, witnessUniverse, Ω₀,
        petrusViator, paulusViator, paulusAfterJustAct, stepActus,
        petrusEntity, paulusEntity, panisEntity,
        omega0Ontologia, gradusOf, estLexVera,
        disputatio_q57_a1, disputatio_q57_a2, disputatio_q57_a3, disputatio_q57_a4,
        disputatio_q58_a1, disputatio_q58_a2, disputatio_q58_a3, disputatio_q58_a4,
        disputatio_q58_a5, disputatio_q58_a6, disputatio_q58_a7, disputatio_q58_a8,
        disputatio_q58_a9, disputatio_q58_a10, disputatio_q58_a11, disputatio_q58_a12,
        id_II_II_q57_a1, id_II_II_q57_a2, id_II_II_q57_a3, id_II_II_q57_a4,
        id_II_II_q58_a1, id_II_II_q58_a2, id_II_II_q58_a3, id_II_II_q58_a4,
        id_II_II_q58_a5, id_II_II_q58_a6, id_II_II_q58_a7, id_II_II_q58_a8,
        id_II_II_q58_a9, id_II_II_q58_a10, id_II_II_q58_a11, id_II_II_q58_a12,
        ratio_ExNaturaRei, ratio_Paterna, ratio_Dominativa,
        ratio_SecundumHabitum, ratio_Metaphorice, ratio_PerVirtutem,
        ratio_PerEssentiam, ratio_QuoadMateriam]

/-! ### Non-Triviality Witnesses (`|D| > 1`) -/

/--
@non_trivial_witness
Proves that the model domain over `Ω₀` is strictly non-trivial (`|D| > 1`):
`petrusViator` and `paulusViator` are distinct rational agents with distinct `personId`s,
`witnessUniverse.agents.length > 1`, `petrusEntity` and `paulusEntity` are distinct
`EntitasUniversi` inhabitants, and `stepActus` genuinely modifies Paul's `HabitLedger`.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    petrusEntity ≠ paulusEntity ∧
    paulusAfterJustAct ≠ paulusViator ∧
    LocusIuris.resIusta ≠ LocusIuris.lexScripta ∧
    LocusIuris.iustitiaLegalis ≠ LocusIuris.iustitiaParticularis := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Distinctness of ontological grades separating `deusActusPurus`, rational agents, and corporeal goods. -/
theorem witness_non_trivial_grades :
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus petrusEntity ∧
    omega0Ontologia.gradus petrusEntity ≠ omega0Ontologia.gradus panisEntity := by
  decide

end FormalSumma.Models.II_II_Q57_Q58Model
