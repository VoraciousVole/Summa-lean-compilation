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

private def baseState : II_II_Q25_Q26_DeCaritateState where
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
  caritasExtenditAdProximum := True
  solusDeusSineProximoDiligendus := False
  ratioDiligendiProximumEstDeus := True
  unusHabitusCaritatisDeiEtProximi := True
  caritasEstExCaritateDiligenda := True
  caritasDiligiturAmoreAmicitiae := False
  caritasDiligiturUtBonumQuoDiligimus := True
  irrationalesDiligunturAmoreAmicitiae := False
  irrationalesDiligunturAdHonoremDei := True
  homoDebetSeipsumDiligereExCaritate := True
  unitasCumSeipsoPriorUnioneCumAltero := True
  corpusPropriumSecundumNaturamDiligendum := True
  corruptioCulpaeInCorporeDiligenda := False
  peccatoresDiligendiSecundumNaturam := True
  peccatoresDiligendiSecundumCulpam := False
  peccatoresSeipsosDiliguntSimpliciter := False
  peccatoresSeipsosDiliguntSecundumQuid := True
  inimiciDiligendiInCommuniEtPraeparatione := True
  inimiciDiligendiInquantumInimici := False
  signaCommuniaInimicisNonSubtrahenda := True
  signaSpecialiaSemperNecessariaAdSalutem := False
  signaSpecialiaInNecessitateDebita := True
  angeliExCaritateDiligendi := True
  angeliSociiBeatitudinis := True
  daemonesExCaritateDiligendi := False
  obstinatioDaemonumExcluditBeatitudinem := True
  enumeratioQuattuorDiligendorumConveniens := True
  quattuorDiligendaSuntDeusIpseEtProximusEtCorpus := True
  estOrdoInCaritate := True
  ordoSecundumRelationemAdPrincipium := True
  deusDiligendusPlusQuamProximus := True
  proximusPerParticipationemBeatitudinis := True
  deusDiligendusPlusQuamSeipsum := True
  parsAmatTotumPlusQuamSeipsam := True
  seipsumPlusQuamProximumQuoadSpiritualia := True
  licetPeccareProProximo := False
  proximusDiligendusPlusQuamCorpus := True
  corpusDiligendumPlusQuamProximum := False
  unusProximusDiligendusPlusQuamAlter := True
  omnesProximiAequaliterDiligendiAffectu := False
  melioriOptandumMaiusBonumExObiecto := True
  coniunctusDiligiturIntensiusExDiligente := True
  meliorSemperIntensiusDiligitur := False
  consanguineiSimpliciterMagisDiligendi := True
  aliaeNecessitudinesInSuoGenere := True
  paterMagisDiligendusUtPrincipium := True
  filiusDiligiturIntensiusUtOpusProprium := True
  paterPlusPerSeSecundumRationemPrincipii := True
  materPlusSecundumAffectumLaboris := True
  parentesMagisUtPrincipiumEtReverentia := True
  uxorMagisSecundumConiunctionemIntensius := True
  benefactorMagisExDebitoGratitudinis := True
  benefactorDiligitBeneficiatumIntensius := True
  ordoCaritatisManetInPatria := True
  ordoCaritatisCessatInPatria := False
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
    solusDeusSineProximoDiligendus := True
    caritasExtenditAdProximum := False
  }
  have hMut : OBJ_SolusDeusSineProximo M_counter := ⟨trivial, id⟩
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
    caritasDiligiturAmoreAmicitiae := True
    modusAmorisLoci := fun _ => .amorAmicitiae
  }
  have hMut : OBJ_CaritasAmoreAmicitiae M_counter := ⟨trivial, rfl⟩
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
    irrationalesDiligunturAmoreAmicitiae := True
    qualCaritasIrrationalium := {
      baseState.qualCaritasIrrationalium with
      simpliciter := fun x => x = .creaturaIrrationalis
    }
  }
  have hMut : OBJ_IrrationalesAmoreAmicitiae M_counter := ⟨trivial, rfl⟩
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
    daemonesExCaritateDiligendi := True
  }
  have hMut : OBJ_DaemonesExCaritateDiligendi M_counter := trivial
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
    omnesProximiAequaliterDiligendiAffectu := True
    unusProximusDiligendusPlusQuamAlter := False
  }
  have hMut : OBJ_OmnesProximiAequaliterDiligendi M_counter := ⟨trivial, id⟩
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
    ordoCaritatisCessatInPatria := True
    ordoCaritatisManetInPatria := False
  }
  have hMut : OBJ_OrdoCaritatisCessatInPatria M_counter := ⟨trivial, id⟩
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
    homoDebetSeipsumDiligereExCaritate := False
    corruptioCulpaeInCorporeDiligenda := True
  }
  have hMut : MUT_QuietistSelfHatred M_counter := ⟨id, trivial⟩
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
    peccatoresDiligendiSecundumCulpam := True
    peccatoresDiligendiSecundumNaturam := False
  }
  have hMut : MUT_SinnerCulpaOverNature M_counter := ⟨trivial, id⟩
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
    licetPeccareProProximo := True
    seipsumPlusQuamProximumQuoadSpiritualia := False
  }
  have hMut : MUT_AltruisticSelfNegation M_counter := ⟨trivial, id⟩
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
    estOrdoInCaritate := False
    corpusDiligendumPlusQuamProximum := True
  }
  have hMut : MUT_NoOrderInCaritate M_counter := ⟨id, trivial⟩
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
