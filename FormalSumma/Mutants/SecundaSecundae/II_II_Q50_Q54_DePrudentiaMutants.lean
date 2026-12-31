import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q50_Q54_DePrudentia

/-!
@provenance st_id="II-II.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Imperium", "BonumCommune", "Consilium", "Virtus", "Habitus", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "Vitium", "StatusViae"]
@english_summary "Adversarial objection and historical counter-position mutants for ST II-II qq. 50-54 (De Prudentia), proving each mutant is both refuted by RespondeoBody and independently satisfiable by a counterfeit state without importing the Model module."
-/
namespace FormalSumma.Mutants.II_II_Q50_Q54_DePrudentiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q50_Q54_DePrudentia
open FormalSumma.Adjudicated.II_II_Q50_Q54_DePrudentia

/-- Self-contained baseline state grounded in `Ω₀` used purely to construct counterfeit mutant
states without importing `II_II_Q50_Q54_DePrudentiaModel`. -/
private def baseCounterState : II_II_Q50_Q54_DePrudentiaState where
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
  lexCommunis := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun a => a = .praecipere
  }
  distRegnativaPolitica := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualConsiliumInPatria := {
    simpliciter := fun s => s = .inVia
    secundumQuid := fun r s => r = ratio_SecundumEssentiam ∧ s = .comprehensorBeatus
  }
  qualImprudentiaGenerale := {
    simpliciter := fun _ => False
    secundumQuid := fun r x => r = ratio_GeneralisQuoadErrorem ∧ x = .vitiumImprudentiae
  }
  qualNegligentiaMortale := {
    simpliciter := fun _ => False
    secundumQuid := fun m x => m = .perAccidens ∧ x = ratio_NegligentiaLevis
  }
  regnativaEstSpeciesPrudentiae := True
  regnativaPerfectissimaPerImperium := True
  regnativaAdBonumCommuneCivitatis := Ω₀.agents.length > 1
  politicaEstParsPrudentiae := True
  subditusMoveturCumLiberoArbitrio := True
  subditusUtInstrumentumInanimatum := False
  oeconomicaEstParsPrudentiae := True
  domusEstMediaInterIndividuumEtCivitatem := True
  speciesPrudentiaeDiversificanturPerFinem := fun _ => True
  militarisEstParsPrudentiae := True
  militarisEstPuraArsSinePrudentia := False
  militarisOrdinaturAdTutelamBoniCommunis := True
  eubouliaEstVirtus := True
  beneConsiliariEstActusHumanusBonus := True
  genusActusEubouliae := .actusHumanus
  eubouliaEstSpecialisVirtusDistincta := True
  actusPrincipalisPrudentiae := .praecipere
  actusPropriusEubouliae := .consiliari
  synesisEstSpecialisVirtus := True
  actusPropriusSynesis := .iudicare
  synesisIudicatSecundumLegemCommunem := True
  synesisIdemQuodEuboulia := False
  gnomeEstSpecialisVirtus := True
  gnomeIudicatSecundumAltioraPrincipia := True
  derivatioSynesis := .conclusioExPrincipiis
  derivatioGnomeSupraLegem := .determinatio
  gnomeIdemQuodSynesis := False
  consiliumEstInterSeptemDona := True
  ratioHumanaIndigetMotioneDivina := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  donumConsiliiRespondetPrudentiae := True
  inferiusMovensPerficiturASuperiori := True
  donumConsiliiManetInPatriaEssentia := True
  inquisitioDubiaCessatInPatria := True
  quintaBeatitudoMisericordesRespondetConsilio := True
  misericordiaEstUtilisAdBeatitudinem := True
  imprudentiaEstPeccatumUtPrivatio := True
  imprudentiaEstPeccatumUtPuraNegatio := False
  imprudentiaUtContrarietasEstPeccatum := True
  imprudentiaEstSpecialePeccatum := True
  imprudentiaGeneraleSimpliciter := False
  praecipitatioEstPeccatumSubImprudentia := True
  praecipitatioOmittitOrdinemConsilii := True
  inconsideratioEstSpecialePeccatum := True
  inconsideratioNegligitCircumstantias := True
  inconstantiaEstVitiumSubImprudentia := True
  inconstantiaDeficitInImperioRationis := True
  inconstantiaOrigineExAppetituCompleturInRatione := True
  vitiumOppositumActuiPrudentiae := fun v =>
    match v with
    | .praecipitatio => .consiliari
    | .inconsideratio => .iudicare
    | .inconstantia => .praecipere
  praedictaVitiaOriturExLuxuria := True
  delectatioVenereaCorrumpitAestimationem := True
  negligentiaEstSpecialePeccatum := True
  negligentiaEstDefectusDebitaeSollicitudinis := True
  negligentiaOpponiturPrudentiae := True
  sollicitudoPertinetAdImperiumPrudentiae := True
  negligentiaOpponiturSoliFortitudini := False
  negligentiaPotestEssePeccatumMortale := True
  negligentiaCircaNecessariaEstMortale := True
  negligentiaSemperEstPeccatumMortale := False
  numObiectiones := fun aid =>
    if aid = id_II_II_q54_a2 then 4 else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q54_a2 then 4 else 3
  resolvit := fun aid res obj mode =>
    if aid = id_II_II_q51_a3 ∨ aid = id_II_II_q54_a3 then
      (res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
      (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
      (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)
    else if aid = id_II_II_q53_a3 then
      (res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
      (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
      (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)
    else if aid = id_II_II_q53_a5 then
      mode = .refutedPremise ∧
      ((res = 1 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
       (res = 2 ∧ obj = 2) ∨
       (res = 3 ∧ obj = 3))
    else if aid = id_II_II_q54_a2 then
      mode = .refutedPremise ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3 ∨ res = 4)
    else
      mode = .refutedPremise ∧ res = obj ∧ (res = 1 ∨ res = 2 ∨ res = 3)
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q53_a5

/-! ### Mutant 1: `OBJ_q50_a2_subditus_instrumentum` -/

/-- `ST II-II, q. 50, a. 2` objection thesis: subjects lack political prudence because they are
moved by the ruler's command like an inanimate instrument (`subditusUtInstrumentumInanimatum`). -/
def OBJ_q50_a2_subditus_instrumentum (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.subditusUtInstrumentumInanimatum ∧ ¬ M.politicaEstParsPrudentiae

theorem OBJ_q50_a2_subditus_instrumentum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q50_a2_subditus_instrumentum M := by
  intro M hB hMut
  have hThm := thm_II_II_q50_a2 M hB
  exact hThm.2.2.2.1 hMut.1

theorem OBJ_q50_a2_subditus_instrumentum_counterfeit_sat :
    ∃ M_counter, OBJ_q50_a2_subditus_instrumentum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q50_Q54_DePrudentiaState :=
    { baseCounterState with
      subditusUtInstrumentumInanimatum := True
      politicaEstParsPrudentiae := False }
  refine ⟨M_counter, ⟨trivial, fun h => h⟩, ?_⟩
  intro hB
  exact OBJ_q50_a2_subditus_instrumentum_refuted M_counter hB ⟨trivial, fun h => h⟩

/-! ### Mutant 2: `OBJ_q50_a4_militaris_pura_ars` -/

/-- `ST II-II, q. 50, a. 4` objection thesis: military strategy is merely an executive craft
(*ars*) rather than a species of prudence (`militarisEstPuraArsSinePrudentia`). -/
def OBJ_q50_a4_militaris_pura_ars (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.militarisEstPuraArsSinePrudentia ∧ ¬ M.militarisEstParsPrudentiae

theorem OBJ_q50_a4_militaris_pura_ars_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q50_a4_militaris_pura_ars M := by
  intro M hB hMut
  have hThm := thm_II_II_q50_a4 M hB
  exact hThm.2.1 hMut.1

theorem OBJ_q50_a4_militaris_pura_ars_counterfeit_sat :
    ∃ M_counter, OBJ_q50_a4_militaris_pura_ars M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q50_Q54_DePrudentiaState :=
    { baseCounterState with
      militarisEstPuraArsSinePrudentia := True
      militarisEstParsPrudentiae := False }
  refine ⟨M_counter, ⟨trivial, fun h => h⟩, ?_⟩
  intro hB
  exact OBJ_q50_a4_militaris_pura_ars_refuted M_counter hB ⟨trivial, fun h => h⟩

/-! ### Mutant 3: `MUT_q51_monism_potential_parts` -/

/-- Historical intellectualist monism (`ST II-II, q. 51, aa. 2-4` counter-position): collapsing
the annexed virtues *euboulia*, *synesis*, and *gnome* into one undifferentiated habit. -/
def MUT_q51_monism_potential_parts (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.synesisIdemQuodEuboulia ∧ M.gnomeIdemQuodSynesis

theorem MUT_q51_monism_potential_parts_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q51_monism_potential_parts M := by
  intro M hB hMut
  have hThm := thm_II_II_q51_a3 M hB
  exact hThm.2.2.2.1 hMut.1

theorem MUT_q51_monism_potential_parts_counterfeit_sat :
    ∃ M_counter, MUT_q51_monism_potential_parts M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q50_Q54_DePrudentiaState :=
    { baseCounterState with
      synesisIdemQuodEuboulia := True
      gnomeIdemQuodSynesis := True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact MUT_q51_monism_potential_parts_refuted M_counter hB ⟨trivial, trivial⟩

/-! ### Mutant 4: `OBJ_q52_a3_consilium_cessat_patria` -/

/-- `ST II-II, q. 52, a. 3` objection thesis: denying that the Gift of Counsel endures in
heaven even as to its essence (`¬ donumConsiliiManetInPatriaEssentia`) or asserting its
simpliciter persistence with discursive inquiry. -/
def OBJ_q52_a3_consilium_cessat_patria (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  ¬ M.donumConsiliiManetInPatriaEssentia ∧
  M.qualConsiliumInPatria.simpliciter .comprehensorBeatus

theorem OBJ_q52_a3_consilium_cessat_patria_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q52_a3_consilium_cessat_patria M := by
  intro M hB hMut
  have hThm := thm_II_II_q52_a3 M hB
  exact hMut.1 hThm.2.1

theorem OBJ_q52_a3_consilium_cessat_patria_counterfeit_sat :
    ∃ M_counter, OBJ_q52_a3_consilium_cessat_patria M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q50_Q54_DePrudentiaState :=
    { baseCounterState with
      donumConsiliiManetInPatriaEssentia := False
      qualConsiliumInPatria := {
        simpliciter := fun s => s = .comprehensorBeatus
        secundumQuid := fun r s => r = ratio_SecundumEssentiam ∧ s = .comprehensorBeatus
      } }
  refine ⟨M_counter, ⟨fun h => h, rfl⟩, ?_⟩
  intro hB
  exact OBJ_q52_a3_consilium_cessat_patria_refuted M_counter hB ⟨fun h => h, rfl⟩

/-! ### Mutant 5: `OBJ_q53_a1_imprudentia_pura_negatio` -/

/-- `ST II-II, q. 53, a. 1` objection thesis: reducing imprudence to a mere negation without
culpable privation (`imprudentiaEstPeccatumUtPuraNegatio`). -/
def OBJ_q53_a1_imprudentia_pura_negatio (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.imprudentiaEstPeccatumUtPuraNegatio ∧ ¬ M.imprudentiaEstPeccatumUtPrivatio

theorem OBJ_q53_a1_imprudentia_pura_negatio_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q53_a1_imprudentia_pura_negatio M := by
  intro M hB hMut
  have hThm := thm_II_II_q53_a1 M hB
  exact hThm.2.2.2.1 hMut.1

theorem OBJ_q53_a1_imprudentia_pura_negatio_counterfeit_sat :
    ∃ M_counter, OBJ_q53_a1_imprudentia_pura_negatio M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q50_Q54_DePrudentiaState :=
    { baseCounterState with
      imprudentiaEstPeccatumUtPuraNegatio := True
      imprudentiaEstPeccatumUtPrivatio := False }
  refine ⟨M_counter, ⟨trivial, fun h => h⟩, ?_⟩
  intro hB
  exact OBJ_q53_a1_imprudentia_pura_negatio_refuted M_counter hB ⟨trivial, fun h => h⟩

/-! ### Mutant 6: `MUT_q54_a3_negligentia_semper_mortalis` -/

/-- Historical rigorist counter-position (`ST II-II, q. 54, a. 3` objection): claiming every
negligence is always a mortal sin *simpliciter* (`negligentiaSemperEstPeccatumMortale`). -/
def MUT_q54_a3_negligentia_semper_mortalis (M : II_II_Q50_Q54_DePrudentiaState) : Prop :=
  M.negligentiaSemperEstPeccatumMortale ∧
  M.qualNegligentiaMortale.simpliciter ratio_NegligentiaLevis

theorem MUT_q54_a3_negligentia_semper_mortalis_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q54_a3_negligentia_semper_mortalis M := by
  intro M hB hMut
  have hThm := thm_II_II_q54_a3 M hB
  exact hThm.2.2.2.1 hMut.1

theorem MUT_q54_a3_negligentia_semper_mortalis_counterfeit_sat :
    ∃ M_counter, MUT_q54_a3_negligentia_semper_mortalis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q50_Q54_DePrudentiaState :=
    { baseCounterState with
      negligentiaSemperEstPeccatumMortale := True
      qualNegligentiaMortale := {
        simpliciter := fun _ => True
        secundumQuid := fun m x => m = .perAccidens ∧ x = ratio_NegligentiaLevis
      } }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact MUT_q54_a3_negligentia_semper_mortalis_refuted M_counter hB ⟨trivial, trivial⟩

end FormalSumma.Mutants.II_II_Q50_Q54_DePrudentiaMutants
