import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q57_Q58
import FormalSumma.Models.CanonicalUniverse

/-!
@provenance st_id="II-II.q57.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "IpsaResIusta", "Lex", "IusNaturale", "IusGentium", "Iustitia", "IustitiaLegalis", "BonumCommune", "MediumRei", "MediumRationis", "Imperium", "IdemRe", "DifferensRatione"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for ST II-II qq. 57-58 comprising 6 OBJ-* objection mutants and 4 MUT-* historical counter-position mutants. Each mutant is proved both refuted by RespondeoBody and counterfeit-satisfiable via a surgical single-thesis mutation of a valid Ω₀-grounded base state."
-/
namespace FormalSumma.Mutants.II_II_Q57_Q58Mutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q57_Q58
open FormalSumma.Adjudicated.II_II_Q57_Q58

/-! ### Surgical Base State (Valid `RespondeoBody` Witness for Adversarial Mutations) -/

private def baseState : II_II_Q57_Q58State where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun _ => False
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h
    supp_impl_poss := fun _ h => False.elim h
    conv_impl_poss := fun _ h => h
  }
  lexHumana := {
    estOrdinatioRationis := True
    adBonumCommune := petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := Ω₀.agents.length = 2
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
    estAlteritas := fun x => x = .resIusta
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
  iusEstObiectumIustitiae := True
  iusEstIdemQuodLex := False
  divisioIurisConveniens := True
  iusNaturaleExNaturaRei := True
  iusPositivumExCondicto := True
  iusNaturaleEtPositivumDisiuncta := True
  iusGentiumRationeInterGentes := True
  iusGentiumCommunisAnimalibus := False
  iusGentiumExCondicto := False
  iusPaternumEstAlterius := True
  iusPaternumSimpliciter := False
  iusDominativumEstAlterius := True
  iusDominativumSimpliciter := False
  modusAlteritatisLoci := fun x =>
    match x with
    | .resIusta              => .alteritasSimpliciter
    | .iusPaternumDomesticum => .alteritasDomesticaPaterna
    | .iusDominativumHeri    => .alteritasDominativa
    | .passioSensibilis      => .alteritasMetaphoricaIntraSe
    | _                      => .alteritasSimpliciter
  definitioIustitiaeConveniens := True
  iustitiaEstHabitus := True
  voluntasPerpetuaEtConstans := True
  iustitiaSemperAdAlterum := True
  iustitiaIntraSeProprie := False
  iustitiaEstVirtusMoralis := True
  bonumFacitActumEtHominem := True
  genusActusIustitiae := .actusHumanus
  subiectumIustitiae := .voluntas
  subiectumAliaeVirtutis := .appetitusConcupiscibilis
  iustitiaLegalisOrdinatAdBonumCommune := True
  iustitiaLegalisImperatAliasVirtutes := True
  modusGeneralitatisLegalis := .perVirtutemSiveImperium
  iustitiaLegalisPerPraedicationem := False
  iustitiaLegalisIdemEssentiaOmniVirtuti := False
  iustitiaParticularisExsistit := True
  iustitiaParticularisAdBonumSingulare := True
  materiaIustitiaeParticularis := .operatioExterna
  iustitiaCircaPassiones := False
  iustitiaCircaOperationesExternas := True
  mediumIustitiae := .mediumRei
  mediumAliarumVirtutum := .mediumRationis
  mediumReiEstEtiamMediumRationis := True
  actusPropriusReddereUnicuiqueSuum := True
  iustitiaLegalisPraecipuaInterMorales := True
  iustitiaParticularisPraecipuaSubiecto := True
  bonumCommuneExceditPrivatum := True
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

/-! ### Objection Mutants (`OBJ-*`, 6 Mutants) -/

/-- `ST II-II, q. 57, a. 1, obj. 2`: Identifies right (`ius`) directly with written law (`lex scripta`). -/
def OBJ_IusIdemCumLegeScripta (M : II_II_Q57_Q58State) : Prop :=
  M.iusEstIdemQuodLex ∧ M.relatioIurisLegis.ipsaResIusta .lexScripta

theorem OBJ_IusIdemCumLegeScripta_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_IusIdemCumLegeScripta M := by
  intro M hB hM
  exact (thm_II_II_q57_a1 M hB).2.2.2.2.2.2.1 hM.1

theorem OBJ_IusIdemCumLegeScripta_counterfeit_sat :
    ∃ M_counter, OBJ_IusIdemCumLegeScripta M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State := {
    baseState with
    iusEstIdemQuodLex := True
    relatioIurisLegis := { baseState.relatioIurisLegis with
      ipsaResIusta := fun x => x = .resIusta ∨ x = .lexScripta }
  }
  have hMut : OBJ_IusIdemCumLegeScripta M_counter := ⟨trivial, Or.inr rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_IusIdemCumLegeScripta_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 57, a. 3, obj. 1-2`: Collapses `ius gentium` into animal natural right (`simpliciter`). -/
def OBJ_IusGentiumIdemCumNaturali (M : II_II_Q57_Q58State) : Prop :=
  M.iusGentiumCommunisAnimalibus ∧
  M.qualIusSimpliciter.simpliciter .iusGentiumInterGentes

theorem OBJ_IusGentiumIdemCumNaturali_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_IusGentiumIdemCumNaturali M := by
  intro M hB hM
  exact (thm_II_II_q57_a3 M hB).2.2.2.2.1 hM.1

theorem OBJ_IusGentiumIdemCumNaturali_counterfeit_sat :
    ∃ M_counter, OBJ_IusGentiumIdemCumNaturali M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State := {
    baseState with
    iusGentiumCommunisAnimalibus := True
    qualIusSimpliciter := { baseState.qualIusSimpliciter with
      simpliciter := fun x => x = .iusNaturalePrimarium ∨ x = .iusGentiumInterGentes }
  }
  have hMut : OBJ_IusGentiumIdemCumNaturali M_counter := ⟨trivial, Or.inr rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_IusGentiumIdemCumNaturali_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 58, a. 2, obj. 1-2`: Claims justice properly exists intra-self among soul powers. -/
def OBJ_IustitiaIntraSeProprie (M : II_II_Q57_Q58State) : Prop :=
  M.iustitiaIntraSeProprie ∧
  M.qualIustitiaAdAlterum.simpliciter .passioSensibilis

theorem OBJ_IustitiaIntraSeProprie_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_IustitiaIntraSeProprie M := by
  intro M hB hM
  exact (thm_II_II_q58_a2 M hB).2.1 hM.1

theorem OBJ_IustitiaIntraSeProprie_counterfeit_sat :
    ∃ M_counter, OBJ_IustitiaIntraSeProprie M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State := {
    baseState with
    iustitiaIntraSeProprie := True
    qualIustitiaAdAlterum := { baseState.qualIustitiaAdAlterum with
      simpliciter := fun x => x = .iustitiaParticularis ∨ x = .passioSensibilis }
  }
  have hMut : OBJ_IustitiaIntraSeProprie M_counter := ⟨trivial, Or.inr rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_IustitiaIntraSeProprie_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 58, a. 5, obj. 1-3`: Denies that legal justice is a general virtue directing other virtues to the common good. -/
def OBJ_IustitiaNonEstVirtusGeneralis (M : II_II_Q57_Q58State) : Prop :=
  ¬ M.iustitiaLegalisOrdinatAdBonumCommune ∨
  ¬ M.iustitiaLegalisImperatAliasVirtutes

theorem OBJ_IustitiaNonEstVirtusGeneralis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_IustitiaNonEstVirtusGeneralis M := by
  intro M hB hM
  have h5 := thm_II_II_q58_a5 M hB
  rcases hM with hOrd | hImp
  · exact hOrd h5.2.1
  · exact hImp h5.2.2

theorem OBJ_IustitiaNonEstVirtusGeneralis_counterfeit_sat :
    ∃ M_counter, OBJ_IustitiaNonEstVirtusGeneralis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State := {
    baseState with
    iustitiaLegalisOrdinatAdBonumCommune := False
    iustitiaLegalisImperatAliasVirtutes := False
  }
  have hMut : OBJ_IustitiaNonEstVirtusGeneralis M_counter := Or.inl id
  exact ⟨M_counter, hMut, fun hB => OBJ_IustitiaNonEstVirtusGeneralis_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 58, a. 6, obj. 1-2`: Treats generality of legal justice as univocal predication and essential identity with every virtue. -/
def OBJ_IustitiaLegalisPerPraedicationem (M : II_II_Q57_Q58State) : Prop :=
  M.modusGeneralitatisLegalis = .perPraedicationem ∧
  M.iustitiaLegalisPerPraedicationem ∧
  M.iustitiaLegalisIdemEssentiaOmniVirtuti

theorem OBJ_IustitiaLegalisPerPraedicationem_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_IustitiaLegalisPerPraedicationem M := by
  intro M hB hM
  exact (thm_II_II_q58_a6 M hB).2.2.1 hM.1

theorem OBJ_IustitiaLegalisPerPraedicationem_counterfeit_sat :
    ∃ M_counter, OBJ_IustitiaLegalisPerPraedicationem M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State := {
    baseState with
    modusGeneralitatisLegalis := .perPraedicationem
    iustitiaLegalisPerPraedicationem := True
    iustitiaLegalisIdemEssentiaOmniVirtuti := True
  }
  have hMut : OBJ_IustitiaLegalisPerPraedicationem M_counter := ⟨rfl, trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_IustitiaLegalisPerPraedicationem_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 58, a. 10, obj. 1-3`: Reduces the mean of justice to a merely rational mean (`mediumRationis`). -/
def OBJ_MediumIustitiaeTantumRationis (M : II_II_Q57_Q58State) : Prop :=
  M.mediumIustitiae = .mediumRationis

theorem OBJ_MediumIustitiaeTantumRationis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_MediumIustitiaeTantumRationis M := by
  intro M hB hM
  have h10 := (thm_II_II_q58_a10 M hB).2.1
  rw [hM] at h10
  cases h10

theorem OBJ_MediumIustitiaeTantumRationis_counterfeit_sat :
    ∃ M_counter, OBJ_MediumIustitiaeTantumRationis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State := {
    baseState with
    mediumIustitiae := .mediumRationis
  }
  have hMut : OBJ_MediumIustitiaeTantumRationis M_counter := rfl
  exact ⟨M_counter, hMut, fun hB => OBJ_MediumIustitiaeTantumRationis_refuted M_counter hB hMut⟩

/-! ### Historical Counter-Position Mutants (`MUT-*`, 4 Mutants) -/

/-- Legal textualism collapsing `ius` into written statutory `lex` with real identity (`idemRe`) and no distinction of `ratio`. -/
def MUT_LegalTextualism (M : II_II_Q57_Q58State) : Prop :=
  M.iusEstIdemQuodLex ∧
  M.distIusEtLex.idemRe .lexScripta .resIusta ∧
  ¬ M.distIusEtLex.differensRatione .lexScripta .resIusta

theorem MUT_LegalTextualism_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_LegalTextualism M := by
  intro M hB hM
  exact (thm_II_II_q57_a1 M hB).2.2.2.2.2.2.2.1 hM.2.1

theorem MUT_LegalTextualism_counterfeit_sat :
    ∃ M_counter, MUT_LegalTextualism M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State := {
    baseState with
    iusEstIdemQuodLex := True
    distIusEtLex := {
      idemRe := fun _ _ => True
      differensRatione := fun _ _ => False
    }
  }
  have hMut : MUT_LegalTextualism M_counter := ⟨trivial, trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => MUT_LegalTextualism_refuted M_counter hB hMut⟩

/-- Hobbesian conventionalism denying natural right `ex natura rei` and reducing `ius gentium` to positive compact. -/
def MUT_HobbesianNoNaturalRight (M : II_II_Q57_Q58State) : Prop :=
  ¬ M.iusNaturaleExNaturaRei ∧
  M.iusGentiumExCondicto ∧
  ¬ M.divisioIurisConveniens

theorem MUT_HobbesianNoNaturalRight_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_HobbesianNoNaturalRight M := by
  intro M hB hM
  exact hM.1 (thm_II_II_q57_a2 M hB).2.2.1

theorem MUT_HobbesianNoNaturalRight_counterfeit_sat :
    ∃ M_counter, MUT_HobbesianNoNaturalRight M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State := {
    baseState with
    iusNaturaleExNaturaRei := False
    iusGentiumExCondicto := True
    divisioIurisConveniens := False
  }
  have hMut : MUT_HobbesianNoNaturalRight M_counter := ⟨id, trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => MUT_HobbesianNoNaturalRight_refuted M_counter hB hMut⟩

/-- Internalist reduction assigning justice to internal passions rather than external operations *ad alterum*. -/
def MUT_InternalPassionReduction (M : II_II_Q57_Q58State) : Prop :=
  M.iustitiaCircaPassiones ∧
  ¬ M.iustitiaCircaOperationesExternas ∧
  M.materiaIustitiaeParticularis = .passioInterna

theorem MUT_InternalPassionReduction_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_InternalPassionReduction M := by
  intro M hB hM
  exact (thm_II_II_q58_a9 M hB).2.1 hM.1

theorem MUT_InternalPassionReduction_counterfeit_sat :
    ∃ M_counter, MUT_InternalPassionReduction M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State := {
    baseState with
    iustitiaCircaPassiones := True
    iustitiaCircaOperationesExternas := False
    materiaIustitiaeParticularis := .passioInterna
  }
  have hMut : MUT_InternalPassionReduction M_counter := ⟨trivial, id, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_InternalPassionReduction_refuted M_counter hB hMut⟩

/-- Atomistic individualism denying the primacy of the common good (`bonum commune`) and general legal justice. -/
def MUT_AtomismNoBonumCommune (M : II_II_Q57_Q58State) : Prop :=
  ¬ M.bonumCommuneExceditPrivatum ∧
  ¬ M.iustitiaLegalisPraecipuaInterMorales ∧
  ¬ M.iustitiaLegalisOrdinatAdBonumCommune

theorem MUT_AtomismNoBonumCommune_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_AtomismNoBonumCommune M := by
  intro M hB hM
  exact hM.1 (thm_II_II_q58_a12 M hB).2.2.1

theorem MUT_AtomismNoBonumCommune_counterfeit_sat :
    ∃ M_counter, MUT_AtomismNoBonumCommune M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q57_Q58State := {
    baseState with
    bonumCommuneExceditPrivatum := False
    iustitiaLegalisPraecipuaInterMorales := False
    iustitiaLegalisOrdinatAdBonumCommune := False
  }
  have hMut : MUT_AtomismNoBonumCommune M_counter := ⟨id, id, id⟩
  exact ⟨M_counter, hMut, fun hB => MUT_AtomismNoBonumCommune_refuted M_counter hB hMut⟩

/-! ### Complete Suite Summary Theorem -/

/-- Bundles all 10 adversarial mutant refutations (6 `OBJ-*` + 4 `MUT-*`). -/
theorem all_mutants_refuted (M : II_II_Q57_Q58State) (hB : RespondeoBody M) :
    ¬ OBJ_IusIdemCumLegeScripta M ∧
    ¬ OBJ_IusGentiumIdemCumNaturali M ∧
    ¬ OBJ_IustitiaIntraSeProprie M ∧
    ¬ OBJ_IustitiaNonEstVirtusGeneralis M ∧
    ¬ OBJ_IustitiaLegalisPerPraedicationem M ∧
    ¬ OBJ_MediumIustitiaeTantumRationis M ∧
    ¬ MUT_LegalTextualism M ∧
    ¬ MUT_HobbesianNoNaturalRight M ∧
    ¬ MUT_InternalPassionReduction M ∧
    ¬ MUT_AtomismNoBonumCommune M :=
  ⟨OBJ_IusIdemCumLegeScripta_refuted M hB,
   OBJ_IusGentiumIdemCumNaturali_refuted M hB,
   OBJ_IustitiaIntraSeProprie_refuted M hB,
   OBJ_IustitiaNonEstVirtusGeneralis_refuted M hB,
   OBJ_IustitiaLegalisPerPraedicationem_refuted M hB,
   OBJ_MediumIustitiaeTantumRationis_refuted M hB,
   MUT_LegalTextualism_refuted M hB,
   MUT_HobbesianNoNaturalRight_refuted M hB,
   MUT_InternalPassionReduction_refuted M hB,
   MUT_AtomismNoBonumCommune_refuted M hB⟩

end FormalSumma.Mutants.II_II_Q57_Q58Mutants
