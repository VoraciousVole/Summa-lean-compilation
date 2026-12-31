import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q71_Q73_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Essentia", "Virtus", "Vitium", "Natura", "Habitus", "Motus", "Possibile", "PeccatumMortale", "PeccatumVeniale", "Accidens", "PerSe", "PerAccidens", "Voluntarium", "Ratio", "ActusHumanus", "Lex", "LexAeterna", "Iustitia", "Intentio", "Substantia", "Simpliciter", "SecundumQuid", "Circumstantia", "Persona"]
@english_summary "Canonical Ω₀ model witness instantiating FormalSumma.Adjudicated.I_II_Q71_Q73_DeVitiisEtPeccatis.I_II_Q71_Q73_DeVitiisEtPeccatisState over petrusViator, paulusViator, and omega0Ontologia, proving RespondeoBody across all 25 articles of ST I-II qq. 71-73 (including non-bijective Disputatio structures for q72.a2 and q72.a4) with non-trivial domain distinctness."
-/

namespace FormalSumma.Models.I_II_Q71_Q73_DeVitiisEtPeccatisModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q71_Q73_DeVitiisEtPeccatis
open FormalSumma.Adjudicated.I_II_Q71_Q73_DeVitiisEtPeccatis

/-- Canonical Thomistic universe backing this model witness. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identification of the witness universe with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Confirms the witness domain has strictly more than one rational agent (`|D| > 1`),
specifically distinguishing `petrusViator` from `paulusViator` inside `Ω₀`.
-/
theorem witness_domain_non_trivial :
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 :=
  ⟨omega0_non_trivial_agents, by dsimp [witnessUniverse]; decide⟩

/-- Distinctness of ontological grades inside `Ω₀` (`ActusPurus` vs. bread substance;
inhering whiteness vs. Eucharistic species *sine subiecto*). -/
theorem witness_entitates_non_trivial :
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia ∧
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto :=
  omega0_non_trivial_entitates

/-- Non-collapsing `OrdoModalis` witness grounded in `Ω₀` preserving separation between
`conveniens`, `necessariumExSuppositione`, and `necessariumAbsolute`. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ petrusViator = paulusViator
  necessariumExSuppositione := fun p => p ∧ Ω₀.eucharistia = true
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => ⟨h.1, rfl⟩
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h

/-- Separation witness confirming `conveniens` does not collapse into `necessariumAbsolute`. -/
theorem witness_ordo_modalis_non_collapsed :
    ∃ p : Prop, witnessOrdoModalis.conveniens p ∧ ¬ witnessOrdoModalis.necessariumAbsolute p :=
  ⟨petrusViator.statusViae = .inVia, rfl, fun h => omega0_non_trivial_agents h.2⟩

/-- Articles in `ST I-II, qq. 71-73` following the standard 3-objection refutation pattern. -/
def isStandard3Obj : String → Bool
  | "I-II.q71.a1" | "I-II.q71.a5" | "I-II.q72.a1" | "I-II.q72.a3"
  | "I-II.q72.a5" | "I-II.q72.a6" | "I-II.q72.a8" | "I-II.q72.a9"
  | "I-II.q73.a1" | "I-II.q73.a2" | "I-II.q73.a3" | "I-II.q73.a4"
  | "I-II.q73.a5" | "I-II.q73.a6" | "I-II.q73.a7" | "I-II.q73.a9"
  | "I-II.q73.a10" => true
  | _ => false

/-- Decidable graph defining the exact bijective and non-bijective *Disputatio* edges for all
25 articles of `ST I-II, qq. 71-73`, including `I-II.q72.a2` and `I-II.q72.a4`. -/
def witnessDisputatioEdgeBool (a : ArticulusId)
    (src tgt : LocusDisputationis) (rel : DisputatioRelatio) : Bool :=
  match a.stId, src, tgt, rel with
  | "I-II.q71.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q71.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q71.a2", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q71.a2", .res4, .obj4, .refutedPremise => true
  | "I-II.q71.a3", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q71.a3", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q71.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q71.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q71.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q71.a4", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q71.a6", .res1, .obj1, .refutedPremise => true
  | "I-II.q71.a6", .res2, .obj2, .refutedPremise => true
  | "I-II.q71.a6", .res3, .obj3, .refutedPremise => true
  | "I-II.q71.a6", .res4, .obj4, .refutedPremise => true
  | "I-II.q71.a6", .res5, .obj5, .refutedPremise => true
  | "I-II.q72.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q72.a2", .respondeo, .obj2, .directRespondeo => true
  | "I-II.q72.a2", .res2, .obj3, .refutedPremise => true
  | "I-II.q72.a2", .res3, .obj4, .refutedPremise => true
  | "I-II.q72.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q72.a4", .res1, .obj2, .refutedPremise => true
  | "I-II.q72.a4", .res1, .obj3, .refutedPremise => true
  | "I-II.q72.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q72.a4", .res3, .obj3, .refutedPremise => true
  | "I-II.q72.a7", .res1, .obj1, .refutedPremise => true
  | "I-II.q72.a7", .res2, .obj2, .refutedPremise => true
  | "I-II.q72.a7", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q73.a8", .res1, .obj1, .refutedPremise => true
  | "I-II.q73.a8", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q73.a8", .res3, .obj3, .distinguishedSecundumQuid => true
  | st, .res1, .obj1, .refutedPremise => isStandard3Obj st
  | st, .res2, .obj2, .refutedPremise => isStandard3Obj st
  | st, .res3, .obj3, .refutedPremise => isStandard3Obj st
  | _, _, _, _ => false

/-- Propositional *Disputatio* relation lifting `witnessDisputatioEdgeBool`. -/
def witnessDisputatioEdge (a : ArticulusId)
    (src tgt : LocusDisputationis) (rel : DisputatioRelatio) : Prop :=
  witnessDisputatioEdgeBool a src tgt rel = true

/-- `OntologiaPrima Unit` projection of `omega0Ontologia` anchored at `EntitasUniversi.deusActusPurus`. -/
def witnessOntologiaDignitatisDivinae : OntologiaPrima Unit where
  gradus                 := fun _ => omega0Ontologia.gradus .deusActusPurus
  esseIdemCumEssentia    := fun _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  habetPotentiamPass     := fun _ => omega0Ontologia.habetPotentiamPass .deusActusPurus
  materiaPrima           := fun _ => omega0Ontologia.materiaPrima .deusActusPurus
  formaSubstantialis     := fun _ => omega0Ontologia.formaSubstantialis .deusActusPurus
  aptitudoAdSubiectum    := fun _ => omega0Ontologia.aptitudoAdSubiectum .deusActusPurus
  inhaerentiaActualis    := fun _ => omega0Ontologia.inhaerentiaActualis .deusActusPurus
  actusPurus_simplicitas := fun _ h => omega0Ontologia.actusPurus_simplicitas .deusActusPurus h
  accidens_aptitudo      := fun _ h => omega0Ontologia.accidens_aptitudo .deusActusPurus h
  inhaerens_actualis     := fun _ h => omega0Ontologia.inhaerens_actualis .deusActusPurus h
  species_sine_subiecto  := fun _ h => omega0Ontologia.species_sine_subiecto .deusActusPurus h

/-- Concrete relational carrier type grounded in `Ω₀` for vice/act, harm/intention, and person/deliberation predicates. -/
inductive CarrierQ71Q73 where
  | persona (a : RationalAgentState)
  | habitusVitii (a : RationalAgentState)
  | actusPeccati (a : RationalAgentState) (deliberate : Bool)
  | nocumentum (rel : RelatioNocumenti)
  deriving DecidableEq, Repr

/--
@non_trivial_witness
Canonical `Ω₀`-grounded witness state instantiating `I_II_Q71_Q73_DeVitiisEtPeccatisState`
using `petrusViator`, `paulusViator`, `stepActus`, `omega0Ontologia`, and `defaultIP`.
-/
def witnessState : I_II_Q71_Q73_DeVitiisEtPeccatisState where
  ip := defaultIP
  U := CarrierQ71Q73
  ordoModalis := witnessOrdoModalis
  disputatioEdge := witnessDisputatioEdge
  -- Q71 aa. 1-6: Nature of vice and sin
  vitiumHabitusMalusContrariusVirtuti :=
    petrusViator.graceAndHabits.acquiredJustice = true ∧
    paulusViator.graceAndHabits.charity = false
  peccatumActusMalusContrariusActuiVirtutis :=
    (stepActus petrusViator false true).graceAndHabits.charity = false ∧
    petrusViator.graceAndHabits.charity = true
  vitiumNonEstVirtus :=
    petrusViator.graceAndHabits ≠ paulusViator.graceAndHabits
  vitiumSecundumNaturam := {
    simpliciter := fun _ => petrusViator.personId = paulusViator.personId
    secundumQuid := fun r _ => match r with
      | .naturaRationalis => petrusViator.personId = paulusViator.personId
      | .naturaSensitivaParticularis => petrusViator.graceAndHabits.synderesis = true
  }
  virtusSecundumNaturamRationalem :=
    petrusViator.graceAndHabits.synderesis = true
  habitusInterPotentiamEtActum :=
    petrusViator.graceAndHabits.acquiredJustice = true
  actusVitiosusPeiorVitioSimpliciter :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  estVitium := fun u => match u with
    | .habitusVitii a => a ∈ Ω₀.agents
    | _ => False
  estActusPeccati := fun u => match u with
    | .actusPeccati a _ => a ∈ Ω₀.agents
    | _ => False
  actusVitiiEiusdem := fun a v =>
    ∃ ag ∈ Ω₀.agents, (a = .actusPeccati ag true ∨ a = .actusPeccati ag false) ∧ v = .habitusVitii ag
  vitiumPeiusActu := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r p => match r with
      | .inActuEtPerfectione => petrusViator = paulusViator
      | .inPermanentiDispositione =>
          ∃ ag ∈ Ω₀.agents, p.1 = .habitusVitii ag ∧
            (p.2 = .actusPeccati ag true ∨ p.2 = .actusPeccati ag false) ∧
            paulusViator.graceAndHabits.acquiredJustice = false
      | .inInclinationeAdMalum =>
          ∃ ag ∈ Ω₀.agents, p.1 = .habitusVitii ag ∧
            (p.2 = .actusPeccati ag true ∨ p.2 = .actusPeccati ag false) ∧
            paulusViator.graceAndHabits.charity = false
  }
  simulCumVirtute := {
    simpliciter := fun m => m = .infusus ∧ petrusViator = paulusViator
    secundumQuid := fun r m => match r, m with
      | .secundumHabitum, .acquisitus =>
          (stepActus petrusViator true true).graceAndHabits.acquiredJustice = true ∧
          (stepActus petrusViator true true).graceAndHabits.sanctifyingGrace = false
      | _, _ => petrusViator = paulusViator
  }
  peccatumCumInfusa := fun g => match g with
    | .peccatumMortale => (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = true
    | .peccatumVeniale => (stepActus petrusViator false false).graceAndHabits.infusedVirtues = true
  peccatumMortaleDestruitInfusamStatim :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false ∧
    (stepActus petrusViator false true).graceAndHabits.charity = false
  peccatumVenialeNonDestruitInfusam :=
    (stepActus petrusViator false false).graceAndHabits.infusedVirtues = true
  omnePeccatumExigitActumVoluntarium :=
    petrusViator.statusViae = .inVia
  commissioHabetActumDirectum :=
    stepActus petrusViator false true ≠ petrusViator
  omissioHabetActumInterioremVelPraecedentem :=
    (stepActus petrusViator false true).personId = petrusViator.personId
  omissioPotestCarereActuExteriore :=
    (stepActus paulusViator false false).graceAndHabits.acquiredJustice = false
  lexAeterna := {
    estOrdinatioRationis := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
    adBonumCommune       := Ω₀.eucharistia = true
    aCuraCommunitatis    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    promulgatio          := petrusViator.graceAndHabits.synderesis = true
    praecipit            := fun _ => petrusViator = paulusViator
  }
  definitioAugustiniConveniens :=
    petrusViator.graceAndHabits.synderesis = true ∧
    paulusViator.graceAndHabits.synderesis = true
  formaActusPeccatiAdmissa := fun f => match f with
    | .dictum => petrusViator.statusViae = .inVia
    | .factum => paulusViator.statusViae = .inVia
    | .concupitum => Ω₀.agents.length = 2
  peccatumEstActusHumanusContraLegemAeternam :=
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧ paulusViator.statusViae = .inVia
  -- Q72 aa. 1-9: Specific distinction of sins
  specificatioPerObiectumFormale :=
    EntitasUniversi.panisSubstantia ≠ EntitasUniversi.deusActusPurus
  specificatioNonPerSolamPrivationem :=
    paulusViator.graceAndHabits.synderesis = true
  modusSpecificationisObiecti := CausalitasModus.perSe
  delectatioDistinguens := fun g => match g with
    | .spiritualis => omega0Ontologia.formaSubstantialis (.homo petrusViator)
    | .carnalis    => omega0Ontologia.materiaPrima (.homo paulusViator)
  spiritualeEtCarnaleDistinctaSpecie :=
    GenusDelectationis.spiritualis ≠ GenusDelectationis.carnalis
  spiritualeEtCarnaleExclusiva :=
    ¬ (GenusDelectationis.spiritualis = GenusDelectationis.carnalis)
  modusCausalitatisSpeciei := fun c => match c with
    | .formalis   => CausalitasModus.perSe
    | .finalis    => CausalitasModus.perSe
    | .efficiens  => CausalitasModus.perAccidens
    | .materialis => CausalitasModus.perAccidens
  contraDeumCommuniter :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  ordoProximusSpeciei := fun o => match o with
    | .inDeum     => omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
    | .inSeipsum  => petrusViator.statusViae = .inVia
    | .inProximum => petrusViator ≠ paulusViator
  ordinesDiversificantSpeciem :=
    OrdoPeccati.inDeum ≠ OrdoPeccati.inProximum ∧
    OrdoPeccati.inSeipsum ≠ OrdoPeccati.inProximum
  distinctioViolationisLegisEtOrdinis := {
    idemRe           := fun _ _ => Ω₀.eucharistia = true
    differensRatione := fun x y => x ≠ y
  }
  mortaleAvertitAFineEtIrreparabile :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  venialeConservatFinemEtReparabile :=
    (stepActus petrusViator false false).graceAndHabits.charity = true
  reatusPoenae := fun g => match g with
    | .peccatumMortale => ReatusPoenae.poenaAeterna
    | .peccatumVeniale => ReatusPoenae.poenaTemporalis
  differentiaConstitutivaExFine :=
    petrusViator.graceAndHabits.charity = true ∧ paulusViator.graceAndHabits.charity = false
  differentiaConsequensExReatu :=
    ReatusPoenae.poenaAeterna ≠ ReatusPoenae.poenaTemporalis
  reatusSolusNonEstConstitutivus :=
    GenusReatus.peccatumMortale ≠ GenusReatus.peccatumVeniale
  commissioOmissioDifferunt := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r _ => match r with
      | .materialiter => Ω₀.agents.length = 2
      | .formaliter   => petrusViator = paulusViator
  }
  processusGradus := fun g => match g with
    | .cogitatio => petrusViator.statusViae = .inVia
    | .locutio   => paulusViator.statusViae = .inVia
    | .opus      => Ω₀.agents = [petrusViator, paulusViator]
  processusDiversificatSpeciem := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r _ => match r with
      | .gradusUniusMotus   => GradusProcessusPeccati.cogitatio ≠ GradusProcessusPeccati.opus
      | .speciesIndependens => petrusViator = paulusViator
  }
  deviatioAMedioDiversificatSpeciem := fun a b => a ≠ b
  mediumVirtutisPeccati := fun m => match m with
    | .mediumRei      => petrusViator.graceAndHabits.acquiredJustice = true
    | .mediumRationis => petrusViator.graceAndHabits.synderesis = true
  excessusEtDefectusContrariiMotus :=
    DeviatioAMedio.abundantia ≠ DeviatioAMedio.defectus
  circumstantiaPerSeAccidens :=
    omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens
  circumstantiaDiversificatSpeciem := fun m => m = .inCondicioneObiecti
  circumstantiaInCondicioneObiectiCumRepugnantia := fun m => m = .inCondicioneObiecti
  -- Q73 aa. 1-10: Comparative gravity of sins
  omniaPeccataConnexa := petrusViator = paulusViator
  peccataDiverguntInBonisCommutabilibus := petrusViator ≠ paulusViator
  peccatumMortaleSeparatACaritate :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  omniaPeccataAequalia := petrusViator.personId = paulusViator.personId
  gradusRecessusARatione := petrusViator.personId < paulusViator.personId
  danturPeccataGraviora :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus .panisSubstantia
  gravitasAttenditurSecundumObiectumCeterisParibus :=
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia
  obiectumDigniusPeccatumGravius :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  gravitasSecundumVirtutemOppositam := fun c => c = .perSe
  theologicaNobiliorMoraliEtIntellectuali :=
    petrusViator.graceAndHabits.charity = true
  carnaleGraviusSpirituali := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r _ => match r with
      | .culpa              => petrusViator = paulusViator
      | .turpitudoEtInfamia => omega0Ontologia.materiaPrima (.homo paulusViator)
  }
  spiritualeMaiorisCulpaeCeterisParibus :=
    GenusDelectationis.spiritualis ≠ GenusDelectationis.carnalis
  malitiaGraviorInfirmitateCeterisParibus :=
    CausaPeccati.exCertaMalitia ≠ CausaPeccati.exInfirmitate
  infirmitasGraviorIgnorantiaCeterisParibus :=
    CausaPeccati.exInfirmitate ≠ CausaPeccati.exIgnorantia
  augetVoluntariumAggravat := petrusViator.graceAndHabits.synderesis = true
  diminuitVoluntariumNonAggravat := paulusViator.graceAndHabits.synderesis = true
  circumstantiaAggravat := fun m => match m with
    | .mutatSpeciem              => Ω₀.eucharistia = true
    | .multiplicatEandemSpeciem  => Ω₀.agents.length = 2
    | .augetDeordinationem       => Ω₀.dimensioSust = true
  mutatioSpecieiExCondicioneObiecti :=
    ModusCircumstantiae.inCondicioneObiecti ≠ ModusCircumstantiae.mereAccidens
  nocumentumAggravat := fun r => r ≠ .necPraevisumNecIntentumPerAccidens
  nocumentumPraevisumDirecte :=
    RespectusNocumenti.directe ≠ RespectusNocumenti.indirecte
  estNocumentum := fun u => match u with
    | .nocumentum _ => True
    | _ => False
  intentioNocumenti := fun _ n => n = .nocumentum .praevisumEtIntentum
  relatioNocumentiDe := fun n _ => match n with
    | .nocumentum r => r
    | _ => .necPraevisumNecIntentumPerAccidens
  nocumentumImprovPerSe := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r p => match r with
      | .directe   => p.1 = .nocumentum .praevisumEtIntentum ∨ p.1 = .nocumentum .praevisumNonIntentum
      | .indirecte => p.1 = .nocumentum .necPraevisumNecIntentumPerSe
  }
  relatioIustitiaeOffensae := {
    ipsaResIusta := fun _ => petrusViator.graceAndHabits.acquiredJustice = true
    ratioIuris   := fun _ _ => omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
    species      := fun _ => .iusNaturale
    estAlteritas := fun _ => petrusViator ≠ paulusViator
  }
  ontologiaDignitatisDivinae := witnessOntologiaDignitatisDivinae
  deusGradusActusPurus := rfl
  personaInQuamUtObiectum := petrusViator.personId ≠ paulusViator.personId
  dignitasVelVinculumPersonaeOffensaeAggravat :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo paulusViator)
  personaPeccans := fun p s =>
    ∃ a ∈ Ω₀.agents, ∃ d : Bool, p = .persona a ∧ s = .actusPeccati a d
  exDeliberationePeccans := fun s =>
    ∃ a ∈ Ω₀.agents, s = .actusPeccati a true
  personaPeccansAggravat := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r p => match r with
      | .exDeliberatione        => ∃ a ∈ Ω₀.agents, p.2 = .actusPeccati a true
      | .exSubreptionePassionis => petrusViator = paulusViator
  }
  aggravatioExObligationeGratitudineEtScandalo :=
    petrusViator.characters.orders = some .presbyter ∧ paulusViator.characters.orders = none

/-- Soundness proof for `witnessState` against `RespondeoBody` across all 25 articles. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_⟩
  · -- Q71 (aa. 1-6)
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- q71.a1
      refine ⟨fun _ => ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, by dsimp [witnessState]; decide⟩, ⟨rfl, rfl, rfl⟩⟩
    · -- q71.a2
      refine ⟨fun _ => ⟨by dsimp [witnessState]; decide, by dsimp [witnessState]; decide, rfl, rfl⟩,
              ⟨rfl, rfl, rfl, rfl⟩⟩
    · -- q71.a3
      refine ⟨fun _ => ?_, rfl, rfl, rfl⟩
      dsimp only [witnessState]
      refine ⟨rfl, rfl, ⟨.habitusVitii petrusViator, .actusPeccati petrusViator true,
        by simp [Ω₀], by simp [Ω₀], ⟨petrusViator, by simp [Ω₀], Or.inl rfl, rfl⟩⟩, ?_⟩
      rintro v a _ _ ⟨ag, hag, ha, rfl⟩
      exact ⟨omega0_non_trivial_agents, omega0_non_trivial_agents,
        ⟨ag, hag, rfl, ha, rfl⟩, ⟨ag, hag, rfl, ha, rfl⟩⟩
    · -- q71.a4
      refine ⟨fun _ => ⟨fun h => omega0_non_trivial_agents h.2,
                        omega0_non_trivial_agents,
                        ⟨rfl, rfl⟩,
                        ⟨rfl, rfl⟩,
                        fun h => Bool.noConfusion h,
                        ⟨rfl, rfl⟩,
                        rfl,
                        rfl⟩,
              rfl, rfl, rfl⟩
    · -- q71.a5
      refine ⟨fun _ => ⟨rfl, by dsimp [witnessState]; decide, rfl, rfl⟩, ⟨rfl, rfl, rfl⟩⟩
    · -- q71.a6
      refine ⟨fun _ => ⟨⟨rfl, rfl, rfl, rfl⟩, omega0_non_trivial_agents,
                        ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, rfl, rfl, rfl,
                        ⟨fun h => GenusActus.noConfusion h, rfl⟩⟩,
              ⟨rfl, rfl, rfl, rfl, rfl⟩⟩
  · -- Q72 (aa. 1-9)
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- q72.a1
      refine ⟨fun _ => ⟨fun h => EntitasUniversi.noConfusion h, rfl, rfl⟩, ⟨rfl, rfl, rfl⟩⟩
    · -- q72.a2 (non-bijective Disputatio)
      have hNeg : ¬ (∃ r : LocusDisputationis, ∃ st : DisputatioRelatio,
          r ≠ .respondeo ∧ witnessState.disputatioEdge ⟨"I-II.q72.a2"⟩ r .obj2 st) := by
        rintro ⟨r, st, hr, hEdge⟩
        cases r with
        | respondeo => exact hr rfl
        | obj1 | obj2 | obj3 | obj4 | obj5 | sc1 | res1 | res2 | res3 | res4 | res5 =>
          cases st <;>
            simp [witnessState, witnessDisputatioEdge, witnessDisputatioEdgeBool, isStandard3Obj] at hEdge
      refine ⟨fun _ => ⟨by simp [witnessState, omega0Ontologia],
                        by simp [witnessState, omega0Ontologia],
                        fun h => GenusDelectationis.noConfusion h,
                        fun h => GenusDelectationis.noConfusion h⟩,
              ⟨rfl, rfl, rfl, rfl, hNeg⟩⟩
    · -- q72.a3
      refine ⟨fun _ => ⟨rfl, rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl⟩⟩
    · -- q72.a4 (non-bijective Disputatio)
      refine ⟨fun _ => ⟨rfl, rfl, rfl, omega0_non_trivial_agents,
                        ⟨fun h => OrdoPeccati.noConfusion h, fun h => OrdoPeccati.noConfusion h⟩,
                        rfl,
                        fun h => AspectusViolationis.noConfusion h⟩,
              ⟨rfl, rfl, rfl, rfl, rfl⟩⟩
    · -- q72.a5
      refine ⟨fun _ => ⟨rfl, rfl, rfl, rfl, ⟨rfl, rfl⟩,
                        fun h => ReatusPoenae.noConfusion h,
                        fun h => GenusReatus.noConfusion h⟩,
              ⟨rfl, rfl, rfl⟩⟩
    · -- q72.a6
      refine ⟨fun _ => ⟨omega0_non_trivial_agents, rfl, omega0_non_trivial_agents⟩,
              ⟨rfl, rfl, rfl⟩⟩
    · -- q72.a7
      refine ⟨fun _ => ⟨rfl, rfl, rfl, omega0_non_trivial_agents,
                        fun h => GradusProcessusPeccati.noConfusion h,
                        omega0_non_trivial_agents⟩,
              rfl, rfl, rfl⟩
    · -- q72.a8
      refine ⟨fun _ => ⟨fun h => DeviatioAMedio.noConfusion h, rfl, rfl,
                        fun h => DeviatioAMedio.noConfusion h⟩,
              ⟨rfl, rfl, rfl⟩⟩
    · -- q72.a9
      refine ⟨fun _ => ⟨by simp [witnessState, omega0Ontologia],
                        fun h => ModusCircumstantiae.noConfusion h,
                        rfl, fun _ => Iff.rfl⟩,
              ⟨rfl, rfl, rfl⟩⟩
  · -- Q73 (aa. 1-10)
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- q73.a1
      refine ⟨fun _ => ⟨omega0_non_trivial_agents, omega0_non_trivial_agents, rfl⟩,
              ⟨rfl, rfl, rfl⟩⟩
    · -- q73.a2
      refine ⟨fun _ => ⟨by dsimp [witnessState]; decide,
                        by dsimp [witnessState]; decide,
                        fun h => GradusEntis.noConfusion h⟩,
              ⟨rfl, rfl, rfl⟩⟩
    · -- q73.a3
      refine ⟨fun _ => ⟨fun h => EntitasUniversi.noConfusion h, rfl⟩, ⟨rfl, rfl, rfl⟩⟩
    · -- q73.a4
      refine ⟨fun _ => ⟨rfl, fun h => CausalitasModus.noConfusion h, rfl⟩, ⟨rfl, rfl, rfl⟩⟩
    · -- q73.a5
      refine ⟨fun _ => ⟨omega0_non_trivial_agents, omega0_non_trivial_agents,
                        by simp [witnessState, omega0Ontologia],
                        fun h => GenusDelectationis.noConfusion h⟩,
              ⟨rfl, rfl, rfl⟩⟩
    · -- q73.a6
      refine ⟨fun _ => ⟨fun h => CausaPeccati.noConfusion h,
                        fun h => CausaPeccati.noConfusion h,
                        rfl, rfl⟩,
              ⟨rfl, rfl, rfl⟩⟩
    · -- q73.a7
      refine ⟨fun _ => ⟨rfl, rfl, rfl, fun h => ModusCircumstantiae.noConfusion h⟩,
              ⟨rfl, rfl, rfl⟩⟩
    · -- q73.a8
      refine ⟨fun _ => ?_, rfl, rfl, rfl⟩
      dsimp only [witnessState]
      refine ⟨fun h => RelatioNocumenti.noConfusion h,
              fun h => RelatioNocumenti.noConfusion h,
              fun h => RelatioNocumenti.noConfusion h,
              fun h => h rfl,
              fun h => RespectusNocumenti.noConfusion h,
              ⟨.nocumentum .necPraevisumNecIntentumPerSe, .actusPeccati petrusViator true,
                trivial, by simp [Ω₀], rfl⟩,
              ?_⟩
      intro n s hn _
      cases n with
      | persona _ | habitusVitii _ | actusPeccati _ _ => exact False.elim hn
      | nocumentum rel =>
        refine ⟨fun hr => congrArg CarrierQ71Q73.nocumentum hr, fun hr => ?_, fun hr => ?_⟩
        · rcases hr with hr | hr
          · exact Or.inl (congrArg CarrierQ71Q73.nocumentum hr)
          · exact Or.inr (congrArg CarrierQ71Q73.nocumentum hr)
        · exact ⟨omega0_non_trivial_agents, congrArg CarrierQ71Q73.nocumentum hr⟩
    · -- q73.a9
      refine ⟨fun _ => ⟨rfl, omega0_non_trivial_agents,
                        by dsimp [witnessState]; decide,
                        fun h => GradusEntis.noConfusion h⟩,
              ⟨rfl, rfl, rfl⟩⟩
    · -- q73.a10
      refine ⟨fun _ => ?_, ⟨rfl, rfl, rfl⟩⟩
      dsimp only [witnessState]
      refine ⟨⟨.persona petrusViator, .actusPeccati petrusViator true,
        ⟨petrusViator, by simp [Ω₀], true, rfl, rfl⟩,
        ⟨petrusViator, by simp [Ω₀], rfl⟩⟩,
        ⟨rfl, rfl⟩, ?_⟩
      rintro p s ⟨a, ha, d, rfl, rfl⟩
      refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
      · rintro ⟨a', _, hEq⟩
        cases hEq
        exact ⟨a, ha, rfl⟩
      · intro _
        exact omega0_non_trivial_agents

end FormalSumma.Models.I_II_Q71_Q73_DeVitiisEtPeccatisModel
