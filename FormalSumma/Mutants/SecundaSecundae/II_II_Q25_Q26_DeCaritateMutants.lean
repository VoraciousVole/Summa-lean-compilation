import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q25_Q26_DeCaritate

/-!
@provenance st_id="II-II.q25.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amicitia", "AmorConcupiscentiae", "Beatitudo", "Ratio", "Natura", "Habitus", "StatusViae", "Simpliciter", "SecundumQuid", "BonumCommune"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for ST II-II qq. 25-26 comprising 6 OBJ-* objection mutants and 4 MUT-* historical counter-position mutants. Each mutant is proved both refuted by RespondeoBody and counterfeit-satisfiable via a surgical mutation of a valid Ω₀-grounded base state without importing the Model module."
-/
namespace FormalSumma.Mutants.II_II_Q25_Q26_DeCaritateMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q25_Q26_DeCaritate
open FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate

/-! ### Surgical Base State (Valid `RespondeoBody` Witness for Adversarial Mutations) -/

private def omega0Pos : Prop :=
  petrusViator.statusViae = .inVia ∧ petrusViator ≠ paulusViator

private def omega0Neg : Prop :=
  petrusViator = paulusViator

private def baseState : II_II_Q25_Q26_DeCaritateState where
  ip := defaultIP
  ordoModalis := omega0OrdoModalis
  distHabitusDeiEtProximi := {
    idemRe := fun a b => (a = .deusIpse ∧ b = .proximusIustus) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  distNaturaEtCulpa := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualCaritasIrrationalium := {
    simpliciter := fun x => x = .deusIpse ∨ x = .proximusIustus
    secundumQuid := fun r x => r = ratio_ExConcupiscentia ∧ x = .creaturaIrrationalis
  }
  qualAmorSuiPeccatorum := {
    simpliciter := fun x => x = .proximusIustus
    secundumQuid := fun r x => r = ratio_SecundumSensibilemNaturam ∧ x = .proximusPeccator
  }
  qualPraecedentiaSanguinis := {
    simpliciter := fun x => x = .pater ∨ x = .mater ∨ x = .filius
    secundumQuid := fun r x => r = ratio_SecundumAliamNecessitudinem ∧ x = .proximusIustus
  }
  statusLoci := fun x =>
    match x with
    | .angelusBeatus => .comprehensorBeatus
    | .daemonDamnatus => .damnatus
    | _ => .inVia
  modusAmorisLoci := fun x =>
    match x with
    | .habitusCaritatis => .amorConcupiscentiae
    | .creaturaIrrationalis => .amorConcupiscentiae
    | .corpusProprium => .amorConcupiscentiae
    | _ => .amorAmicitiae
  causalitasPaterna := .perSe
  caritasExtenditAdProximum := omega0Pos
  solusDeusSineProximoDiligendus := omega0Neg
  ratioDiligendiProximumEstDeus := omega0Pos
  unusHabitusCaritatisDeiEtProximi := omega0Pos
  caritasEstExCaritateDiligenda := omega0Pos
  caritasDiligiturAmoreAmicitiae := omega0Neg
  caritasDiligiturUtBonumQuoDiligimus := omega0Pos
  irrationalesDiligunturAmoreAmicitiae := omega0Neg
  irrationalesDiligunturAdHonoremDei := omega0Pos
  homoDebetSeipsumDiligereExCaritate := omega0Pos
  unitasCumSeipsoPriorUnioneCumAltero := omega0Pos
  corpusPropriumSecundumNaturamDiligendum := omega0Pos
  corruptioCulpaeInCorporeDiligenda := omega0Neg
  peccatoresDiligendiSecundumNaturam := omega0Pos
  peccatoresDiligendiSecundumCulpam := omega0Neg
  peccatoresSeipsosDiliguntSimpliciter := omega0Neg
  peccatoresSeipsosDiliguntSecundumQuid := omega0Pos
  inimiciDiligendiInCommuniEtPraeparatione := omega0Pos
  inimiciDiligendiInquantumInimici := omega0Neg
  signaCommuniaInimicisNonSubtrahenda := omega0Pos
  signaSpecialiaSemperNecessariaAdSalutem := omega0Neg
  signaSpecialiaInNecessitateDebita := omega0Pos
  angeliExCaritateDiligendi := omega0Pos
  angeliSociiBeatitudinis := omega0Pos
  daemonesExCaritateDiligendi := omega0Neg
  obstinatioDaemonumExcluditBeatitudinem := omega0Pos
  enumeratioQuattuorDiligendorumConveniens := omega0Pos
  quattuorDiligendaSuntDeusIpseEtProximusEtCorpus := omega0Pos
  estOrdoInCaritate := omega0Pos
  ordoSecundumRelationemAdPrincipium := omega0Pos
  deusDiligendusPlusQuamProximus := omega0Pos
  proximusPerParticipationemBeatitudinis := omega0Pos
  deusDiligendusPlusQuamSeipsum := omega0Pos
  parsAmatTotumPlusQuamSeipsam := omega0Pos
  seipsumPlusQuamProximumQuoadSpiritualia := omega0Pos
  licetPeccareProProximo := omega0Neg
  proximusDiligendusPlusQuamCorpus := omega0Pos
  corpusDiligendumPlusQuamProximum := omega0Neg
  unusProximusDiligendusPlusQuamAlter := omega0Pos
  omnesProximiAequaliterDiligendiAffectu := omega0Neg
  melioriOptandumMaiusBonumExObiecto := omega0Pos
  coniunctusDiligiturIntensiusExDiligente := omega0Pos
  meliorSemperIntensiusDiligitur := omega0Neg
  consanguineiSimpliciterMagisDiligendi := omega0Pos
  aliaeNecessitudinesInSuoGenere := omega0Pos
  paterMagisDiligendusUtPrincipium := omega0Pos
  filiusDiligiturIntensiusUtOpusProprium := omega0Pos
  paterPlusPerSeSecundumRationemPrincipii := omega0Pos
  materPlusSecundumAffectumLaboris := omega0Pos
  parentesMagisUtPrincipiumEtReverentia := omega0Pos
  uxorMagisSecundumConiunctionemIntensius := omega0Pos
  benefactorMagisExDebitoGratitudinis := omega0Pos
  benefactorDiligitBeneficiatumIntensius := omega0Pos
  ordoCaritatisManetInPatria := omega0Pos
  ordoCaritatisCessatInPatria := omega0Neg
  numObiectiones := fun aid =>
    if aid = id_II_II_q25_a6 then 5 else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q25_a6 then 5
    else if aid = id_II_II_q26_a11 then 4
    else if aid = id_II_II_q25_a4 ∨ aid = id_II_II_q26_a10 then 2
    else if aid = id_II_II_q25_a9 then 0
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q25_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a10 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a11 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q25_a12 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q26_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q26_a9 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a10 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a11 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 1 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 1 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q26_a12 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q26_a13 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  resolvitSedContra := fun aid res sc mode =>
    aid = id_II_II_q26_a11 ∧ res = 4 ∧ sc = 1 ∧ mode = .qualifiedSedContra
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q25_a4 ∧ obj = 2) ∨
    (aid = id_II_II_q25_a9 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q26_a10 ∧ obj = 3)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q25_a3 ∨ aid = id_II_II_q25_a4 ∨ aid = id_II_II_q25_a9 ∨
    aid = id_II_II_q26_a10 ∨ aid = id_II_II_q26_a11

/-! ### Objection Mutants (`OBJ-*`, 6 Mutants) -/

/-- `ST II-II, q. 25, a. 1, obj. 1-3`: Restricts charity to God alone, excluding love of neighbor. -/
def OBJ_SolusDeusSineProximo (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.solusDeusSineProximoDiligendus ∧ ¬ M.caritasExtenditAdProximum

theorem OBJ_SolusDeusSineProximo_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M →
      ¬ OBJ_SolusDeusSineProximo M := by
  intro M hB hM
  exact (thm_II_II_q25_a1 M hB).2.2.1 hM.1

theorem OBJ_SolusDeusSineProximo_counterfeit_sat :
    ∃ M_counter, OBJ_SolusDeusSineProximo M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q25_Q26_DeCaritateState := {
    baseState with
    solusDeusSineProximoDiligendus := petrusViator.statusViae = .inVia
    caritasExtenditAdProximum := petrusViator = paulusViator
  }
  have hMut : OBJ_SolusDeusSineProximo M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_SolusDeusSineProximo_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 25, a. 2, obj. 1-3`: Treats the habit of charity as loved with `amorAmicitiae` rather than `amorConcupiscentiae`. -/
def OBJ_CaritasAmoreAmicitiae (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.caritasDiligiturAmoreAmicitiae ∧
  M.modusAmorisLoci .habitusCaritatis = .amorAmicitiae

theorem OBJ_CaritasAmoreAmicitiae_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M →
      ¬ OBJ_CaritasAmoreAmicitiae M := by
  intro M hB hM
  exact (thm_II_II_q25_a2 M hB).2.1 hM.1

theorem OBJ_CaritasAmoreAmicitiae_counterfeit_sat :
    ∃ M_counter, OBJ_CaritasAmoreAmicitiae M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q25_Q26_DeCaritateState := {
    baseState with
    caritasDiligiturAmoreAmicitiae := petrusViator.statusViae = .inVia
    modusAmorisLoci := fun _ => .amorAmicitiae
  }
  have hMut : OBJ_CaritasAmoreAmicitiae M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_CaritasAmoreAmicitiae_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 25, a. 3, obj. 1-3`: Extends `amorAmicitiae` simpliciter to irrational creatures. -/
def OBJ_IrrationalesAmoreAmicitiae (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.irrationalesDiligunturAmoreAmicitiae ∧
  M.qualCaritasIrrationalium.simpliciter .creaturaIrrationalis

theorem OBJ_IrrationalesAmoreAmicitiae_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M →
      ¬ OBJ_IrrationalesAmoreAmicitiae M := by
  intro M hB hM
  exact (thm_II_II_q25_a3 M hB).2.1 hM.1

theorem OBJ_IrrationalesAmoreAmicitiae_counterfeit_sat :
    ∃ M_counter, OBJ_IrrationalesAmoreAmicitiae M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q25_Q26_DeCaritateState := {
    baseState with
    irrationalesDiligunturAmoreAmicitiae := petrusViator.statusViae = .inVia
    qualCaritasIrrationalium := {
      baseState.qualCaritasIrrationalium with
      simpliciter := fun x => x = .creaturaIrrationalis
    }
  }
  have hMut : OBJ_IrrationalesAmoreAmicitiae M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_IrrationalesAmoreAmicitiae_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 25, a. 11, obj. 1-3`: Asserts that demons are to be loved out of charity. -/
def OBJ_DaemonesExCaritateDiligendi (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.daemonesExCaritateDiligendi

theorem OBJ_DaemonesExCaritateDiligendi_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M →
      ¬ OBJ_DaemonesExCaritateDiligendi M := by
  intro M hB hM
  exact (thm_II_II_q25_a11 M hB).2.1 hM

theorem OBJ_DaemonesExCaritateDiligendi_counterfeit_sat :
    ∃ M_counter, OBJ_DaemonesExCaritateDiligendi M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q25_Q26_DeCaritateState := {
    baseState with
    daemonesExCaritateDiligendi := petrusViator.statusViae = .inVia
  }
  have hMut : OBJ_DaemonesExCaritateDiligendi M_counter := rfl
  exact ⟨M_counter, hMut, fun hB => OBJ_DaemonesExCaritateDiligendi_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 26, a. 6, obj. 1-3`: Claims all neighbors must be loved equally in interior affection. -/
def OBJ_OmnesProximiAequaliterDiligendi (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.omnesProximiAequaliterDiligendiAffectu ∧
  ¬ M.unusProximusDiligendusPlusQuamAlter

theorem OBJ_OmnesProximiAequaliterDiligendi_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M →
      ¬ OBJ_OmnesProximiAequaliterDiligendi M := by
  intro M hB hM
  exact (thm_II_II_q26_a6 M hB).2.2 hM.1

theorem OBJ_OmnesProximiAequaliterDiligendi_counterfeit_sat :
    ∃ M_counter, OBJ_OmnesProximiAequaliterDiligendi M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q25_Q26_DeCaritateState := {
    baseState with
    omnesProximiAequaliterDiligendiAffectu := petrusViator.statusViae = .inVia
    unusProximusDiligendusPlusQuamAlter := petrusViator = paulusViator
  }
  have hMut : OBJ_OmnesProximiAequaliterDiligendi M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_OmnesProximiAequaliterDiligendi_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 26, a. 13, obj. 1-3`: Claims the order of charity ceases in heaven (`in patria`). -/
def OBJ_OrdoCaritatisCessatInPatria (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.ordoCaritatisCessatInPatria ∧ ¬ M.ordoCaritatisManetInPatria

theorem OBJ_OrdoCaritatisCessatInPatria_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M →
      ¬ OBJ_OrdoCaritatisCessatInPatria M := by
  intro M hB hM
  exact (thm_II_II_q26_a13 M hB).2.2 hM.1

theorem OBJ_OrdoCaritatisCessatInPatria_counterfeit_sat :
    ∃ M_counter, OBJ_OrdoCaritatisCessatInPatria M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q25_Q26_DeCaritateState := {
    baseState with
    ordoCaritatisCessatInPatria := petrusViator.statusViae = .inVia
    ordoCaritatisManetInPatria := petrusViator = paulusViator
  }
  have hMut : OBJ_OrdoCaritatisCessatInPatria M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_OrdoCaritatisCessatInPatria_refuted M_counter hB hMut⟩

/-! ### Historical Counter-Position Mutants (`MUT-*`, 4 Mutants) -/

/-- Quietist denial of ordered self-love out of charity (`q. 25, a. 4-5`) combined with loving bodily corruption. -/
def MUT_QuietistSelfHatred (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  ¬ M.homoDebetSeipsumDiligereExCaritate ∧ M.corruptioCulpaeInCorporeDiligenda

theorem MUT_QuietistSelfHatred_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M →
      ¬ MUT_QuietistSelfHatred M := by
  intro M hB hM
  exact hM.1 (thm_II_II_q25_a4 M hB).2.1

theorem MUT_QuietistSelfHatred_counterfeit_sat :
    ∃ M_counter, MUT_QuietistSelfHatred M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q25_Q26_DeCaritateState := {
    baseState with
    homoDebetSeipsumDiligereExCaritate := petrusViator = paulusViator
    corruptioCulpaeInCorporeDiligenda := petrusViator.statusViae = .inVia
  }
  have hMut : MUT_QuietistSelfHatred M_counter := ⟨omega0_non_trivial_agents, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_QuietistSelfHatred_refuted M_counter hB hMut⟩

/-- Collapsing nature and guilt in sinners (`q. 25, a. 6`): loving their guilt or refusing to love their nature. -/
def MUT_SinnerCulpaOverNature (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.peccatoresDiligendiSecundumCulpam ∧ ¬ M.peccatoresDiligendiSecundumNaturam

theorem MUT_SinnerCulpaOverNature_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M →
      ¬ MUT_SinnerCulpaOverNature M := by
  intro M hB hM
  exact (thm_II_II_q25_a6 M hB).2.2.1 hM.1

theorem MUT_SinnerCulpaOverNature_counterfeit_sat :
    ∃ M_counter, MUT_SinnerCulpaOverNature M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q25_Q26_DeCaritateState := {
    baseState with
    peccatoresDiligendiSecundumCulpam := petrusViator.statusViae = .inVia
    peccatoresDiligendiSecundumNaturam := petrusViator = paulusViator
  }
  have hMut : MUT_SinnerCulpaOverNature M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_SinnerCulpaOverNature_refuted M_counter hB hMut⟩

/-- Pure-altruism counter-position permitting sin for a neighbor's sake (`q. 26, a. 4`). -/
def MUT_AltruisticSelfNegation (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  M.licetPeccareProProximo ∧ ¬ M.seipsumPlusQuamProximumQuoadSpiritualia

theorem MUT_AltruisticSelfNegation_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M →
      ¬ MUT_AltruisticSelfNegation M := by
  intro M hB hM
  exact (thm_II_II_q26_a4 M hB).2.2 hM.1

theorem MUT_AltruisticSelfNegation_counterfeit_sat :
    ∃ M_counter, MUT_AltruisticSelfNegation M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q25_Q26_DeCaritateState := {
    baseState with
    licetPeccareProProximo := petrusViator.statusViae = .inVia
    seipsumPlusQuamProximumQuoadSpiritualia := petrusViator = paulusViator
  }
  have hMut : MUT_AltruisticSelfNegation M_counter := ⟨rfl, omega0_non_trivial_agents⟩
  exact ⟨M_counter, hMut, fun hB => MUT_AltruisticSelfNegation_refuted M_counter hB hMut⟩

/-- Disorderly charity counter-position denying any order in charity (`q. 26, a. 1`) and prioritizing one's own body over neighbor (`q. 26, a. 5`). -/
def MUT_NoOrderInCaritate (M : II_II_Q25_Q26_DeCaritateState) : Prop :=
  ¬ M.estOrdoInCaritate ∧ M.corpusDiligendumPlusQuamProximum

theorem MUT_NoOrderInCaritate_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M →
      ¬ MUT_NoOrderInCaritate M := by
  intro M hB hM
  exact hM.1 (thm_II_II_q26_a1 M hB).2.1

theorem MUT_NoOrderInCaritate_counterfeit_sat :
    ∃ M_counter, MUT_NoOrderInCaritate M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M_counter := by
  let M_counter : II_II_Q25_Q26_DeCaritateState := {
    baseState with
    estOrdoInCaritate := petrusViator = paulusViator
    corpusDiligendumPlusQuamProximum := petrusViator.statusViae = .inVia
  }
  have hMut : MUT_NoOrderInCaritate M_counter := ⟨omega0_non_trivial_agents, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_NoOrderInCaritate_refuted M_counter hB hMut⟩

/-! ### Complete Suite Summary Theorem -/

/-- Bundles all 10 adversarial mutant refutations (6 `OBJ-*` + 4 `MUT-*`). -/
theorem all_mutants_refuted
    (M : II_II_Q25_Q26_DeCaritateState)
    (hB : FormalSumma.Adjudicated.II_II_Q25_Q26_DeCaritate.RespondeoBody M) :
    ¬ OBJ_SolusDeusSineProximo M ∧
    ¬ OBJ_CaritasAmoreAmicitiae M ∧
    ¬ OBJ_IrrationalesAmoreAmicitiae M ∧
    ¬ OBJ_DaemonesExCaritateDiligendi M ∧
    ¬ OBJ_OmnesProximiAequaliterDiligendi M ∧
    ¬ OBJ_OrdoCaritatisCessatInPatria M ∧
    ¬ MUT_QuietistSelfHatred M ∧
    ¬ MUT_SinnerCulpaOverNature M ∧
    ¬ MUT_AltruisticSelfNegation M ∧
    ¬ MUT_NoOrderInCaritate M :=
  ⟨OBJ_SolusDeusSineProximo_refuted M hB,
   OBJ_CaritasAmoreAmicitiae_refuted M hB,
   OBJ_IrrationalesAmoreAmicitiae_refuted M hB,
   OBJ_DaemonesExCaritateDiligendi_refuted M hB,
   OBJ_OmnesProximiAequaliterDiligendi_refuted M hB,
   OBJ_OrdoCaritatisCessatInPatria_refuted M hB,
   MUT_QuietistSelfHatred_refuted M hB,
   MUT_SinnerCulpaOverNature_refuted M hB,
   MUT_AltruisticSelfNegation_refuted M hB,
   MUT_NoOrderInCaritate_refuted M hB⟩

end FormalSumma.Mutants.II_II_Q25_Q26_DeCaritateMutants
