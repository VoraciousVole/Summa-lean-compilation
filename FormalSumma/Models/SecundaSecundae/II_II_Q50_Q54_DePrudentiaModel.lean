import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q50_Q54_DePrudentia

/-!
@provenance st_id="II-II.q50.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Imperium", "Persona", "Esse", "Natura", "BonumCommune", "ActusHumanus", "Consilium", "Virtus", "Habitus", "Essentia", "Motus", "Beatitudo", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid", "Vitium", "Circumstantia", "Lex", "StatusViae", "Conveniens"]
@english_summary "Constructive model witness for ST II-II qq. 50-54 (De Prudentia) grounded in the canonical Thomistic universe Ω₀ (petrusViator, paulusViator, omega0Ontologia), proving RespondeoBody witnessState and non-trivial domain cardinality |D| > 1."
-/
namespace FormalSumma.Models.II_II_Q50_Q54_DePrudentiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q50_Q54_DePrudentia
open FormalSumma.Adjudicated.II_II_Q50_Q54_DePrudentia

/-- Canonical Thomistic universe instantiating the prudence cluster model. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional tie binding `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
The rational-agent domain `D` in `witnessUniverse` (`Ω₀`) has cardinality strictly greater
than 1 (`|D| > 1`), evidenced by distinct agents `petrusViator ≠ paulusViator` both residing in
`witnessUniverse.agents` alongside distinct ontological grades in `omega0Ontologia`.
-/
theorem witness_domain_nontrivial :
    petrusViator ≠ paulusViator ∧
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator) := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, ?_, ?_⟩ <;> decide

/-- Constructive `II_II_Q50_Q54_DePrudentiaState` witness grounded in `Ω₀`, `petrusViator`,
`paulusViator`, and `omega0Ontologia`. -/
def witnessState : II_II_Q50_Q54_DePrudentiaState where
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
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune := witnessUniverse.agents.length > 1
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := paulusViator ∈ witnessUniverse.agents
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
    secundumQuid := fun r x => r = ratio_GeneralisQuoadErrorem ∧ x = ratio_Prudentia
  }
  qualNegligentiaMortale := {
    simpliciter := fun _ => False
    secundumQuid := fun m x => m = .perAccidens ∧ x = ratio_NegligentiaLevis
  }

  -- Quaestio 50: Subjective parts of prudence grounded in Ω₀ community and ontology
  regnativaEstSpeciesPrudentiae := petrusViator.ecclesialBonds.jurisdiction = true
  regnativaPerfectissimaPerImperium := petrusViator.graceAndHabits.synderesis = true
  regnativaAdBonumCommuneCivitatis :=
    witnessUniverse.agents.length > 1 ∧ petrusViator ≠ paulusViator
  politicaEstParsPrudentiae := paulusViator ∈ witnessUniverse.agents
  subditusMoveturCumLiberoArbitrio :=
    paulusViator.graceAndHabits.synderesis = true ∧
    omega0Ontologia.formaSubstantialis (.homo paulusViator)
  subditusUtInstrumentumInanimatum :=
    omega0Ontologia.gradus (.homo paulusViator) = .substantiaCorporeaBruta
  oeconomicaEstParsPrudentiae := petrusViator ∈ witnessUniverse.agents
  domusEstMediaInterIndividuumEtCivitatem :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  speciesPrudentiaeDiversificanturPerFinem := fun _ => witnessUniverse.agents.length > 1
  militarisEstParsPrudentiae := witnessUniverse.agents.length = 2
  militarisEstPuraArsSinePrudentia :=
    omega0Ontologia.gradus (.homo petrusViator) = .accidensInhaerens
  militarisOrdinaturAdTutelamBoniCommunis :=
    petrusViator ∈ witnessUniverse.agents ∧ petrusViator ≠ paulusViator

  -- Quaestio 51: Potential parts of prudence (euboulia, synesis, gnome)
  eubouliaEstVirtus := petrusViator.graceAndHabits.acquiredJustice = true
  beneConsiliariEstActusHumanusBonus :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  genusActusEubouliae := .actusHumanus
  eubouliaEstSpecialisVirtusDistincta := petrusViator.graceAndHabits.infusedVirtues = true
  actusPrincipalisPrudentiae := .praecipere
  actusPropriusEubouliae := .consiliari
  synesisEstSpecialisVirtus := petrusViator.graceAndHabits.synderesis = true
  actusPropriusSynesis := .iudicare
  synesisIudicatSecundumLegemCommunem := witnessUniverse.agents.length > 1
  synesisIdemQuodEuboulia :=
    ActusRationisPracticae.iudicare = ActusRationisPracticae.consiliari
  gnomeEstSpecialisVirtus := paulusViator.graceAndHabits.synderesis = true
  gnomeIudicatSecundumAltioraPrincipia :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  derivatioSynesis := .conclusioExPrincipiis
  derivatioGnomeSupraLegem := .determinatio
  gnomeIdemQuodSynesis :=
    DerivatioLegis.determinatio = DerivatioLegis.conclusioExPrincipiis

  -- Quaestio 52: The Gift of Counsel grounded in finite passive potency vs Actus Purus
  consiliumEstInterSeptemDona := petrusViator.graceAndHabits.infusedVirtues = true
  ratioHumanaIndigetMotioneDivina :=
    omega0Ontologia.habetPotentiamPass (.homo petrusViator) ∧
    ¬ omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  donumConsiliiRespondetPrudentiae := petrusViator.graceAndHabits.charity = true
  inferiusMovensPerficiturASuperiori :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus ∧
    omega0Ontologia.gradus (.homo petrusViator) ≠ .actusPurusDeus
  donumConsiliiManetInPatriaEssentia := petrusViator.statusViae = .inVia
  inquisitioDubiaCessatInPatria := StatusViae.inVia ≠ StatusViae.comprehensorBeatus
  quintaBeatitudoMisericordesRespondetConsilio := petrusViator.graceAndHabits.charity = true
  misericordiaEstUtilisAdBeatitudinem := petrusViator.graceAndHabits.sanctifyingGrace = true

  -- Quaestio 53: Imprudence and its descending species
  imprudentiaEstPeccatumUtPrivatio := paulusViator.graceAndHabits.sanctifyingGrace = false
  imprudentiaEstPeccatumUtPuraNegatio := petrusViator = paulusViator
  imprudentiaUtContrarietasEstPeccatum := paulusViator.graceAndHabits.charity = false
  imprudentiaEstSpecialePeccatum := paulusViator.graceAndHabits.acquiredJustice = false
  imprudentiaGeneraleSimpliciter := StatusViae.inVia = StatusViae.comprehensorBeatus
  praecipitatioEstPeccatumSubImprudentia := paulusViator.statusViae = .inVia
  praecipitatioOmittitOrdinemConsilii := paulusViator.graceAndHabits.infusedVirtues = false
  inconsideratioEstSpecialePeccatum := paulusViator.characters.confirmation = false
  inconsideratioNegligitCircumstantias := paulusViator.ecclesialBonds.vows = false
  inconstantiaEstVitiumSubImprudentia := paulusViator.ecclesialBonds.jurisdiction = false
  inconstantiaDeficitInImperioRationis := paulusViator.personId = 2
  inconstantiaOrigineExAppetituCompleturInRatione :=
    omega0Ontologia.formaSubstantialis (.homo paulusViator)
  vitiumOppositumActuiPrudentiae := fun v =>
    match v with
    | .praecipitatio => .consiliari
    | .inconsideratio => .iudicare
    | .inconstantia => .praecipere
  praedictaVitiaOriturExLuxuria := paulusViator.ecclesialBonds.matrimony = true
  delectatioVenereaCorrumpitAestimationem :=
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)

  -- Quaestio 54: Negligence and moral gravity
  negligentiaEstSpecialePeccatum := paulusViator.characters.baptism = true
  negligentiaEstDefectusDebitaeSollicitudinis :=
    paulusViator.graceAndHabits.sanctifyingGrace = false
  negligentiaOpponiturPrudentiae := petrusViator.graceAndHabits.synderesis = true
  sollicitudoPertinetAdImperiumPrudentiae := petrusViator.characters.baptism = true
  negligentiaOpponiturSoliFortitudini := paulusViator.personId = petrusViator.personId
  negligentiaPotestEssePeccatumMortale := paulusViator.graceAndHabits.charity = false
  negligentiaCircaNecessariaEstMortale := paulusViator.graceAndHabits.sanctifyingGrace = false
  negligentiaSemperEstPeccatumMortale :=
    CausalitasModus.perAccidens = CausalitasModus.perSe

  -- Many-to-many Disputatio resolution graph (including non-bijective II-II.q53.a5)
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

/-- Proof that `witnessState` (grounded in `Ω₀`, `petrusViator`, `paulusViator`, and
`omega0Ontologia`) satisfies the full `RespondeoBody` across all 21 articles of `ST II-II qq. 50-54`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q50_Q54_DePrudentia.RespondeoBody witnessState := by
  refine ⟨⟨defaultIP_0501_holds, defaultIP_0502_holds, defaultIP_0503_holds,
           defaultIP_0504_holds, defaultIP_0505_holds⟩, ?_⟩
  simp [RespondeoBodyQ50, RespondeoBodyQ51, RespondeoBodyQ52, RespondeoBodyQ53, RespondeoBodyQ54,
        clause_q50_a1, clause_q50_a2, clause_q50_a3, clause_q50_a4,
        clause_q51_a1, clause_q51_a2, clause_q51_a3, clause_q51_a4,
        clause_q52_a1, clause_q52_a2, clause_q52_a3, clause_q52_a4,
        clause_q53_a1, clause_q53_a2, clause_q53_a3, clause_q53_a4, clause_q53_a5, clause_q53_a6,
        clause_q54_a1, clause_q54_a2, clause_q54_a3,
        disputatio_3obj_refuted, disputatio_3obj_r1_dist, disputatio_3obj_r2_dist,
        disputatio_4obj_refuted, disputatio_q53_a5_non_bij,
        witnessState, witnessUniverse, Ω₀, petrusViator, paulusViator, omega0Ontologia, gradusOf,
        estLexVera,
        ratio_Prudentia, ratio_Regnativa, ratio_Politica,
        ratio_SecundumEssentiam, ratio_SecundumInquisitionem,
        ratio_GeneralisQuoadErrorem, ratio_NegligentiaLevis,
        id_II_II_q50_a1, id_II_II_q50_a2, id_II_II_q50_a3, id_II_II_q50_a4,
        id_II_II_q51_a1, id_II_II_q51_a2, id_II_II_q51_a3, id_II_II_q51_a4,
        id_II_II_q52_a1, id_II_II_q52_a2, id_II_II_q52_a3, id_II_II_q52_a4,
        id_II_II_q53_a1, id_II_II_q53_a2, id_II_II_q53_a3, id_II_II_q53_a4,
        id_II_II_q53_a5, id_II_II_q53_a6,
        id_II_II_q54_a1, id_II_II_q54_a2, id_II_II_q54_a3]

end FormalSumma.Models.II_II_Q50_Q54_DePrudentiaModel
