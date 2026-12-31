import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q71_Q73_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Virtus", "Natura", "PeccatumMortale", "PeccatumVeniale", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Ratio", "Iustitia"]
@english_summary "Adversarial objection and historical counter-position mutants for ST I-II qq. 71-73 (I_II_Q71_Q73_DeVitiisEtPeccatis), independently refuting each mutant against RespondeoBody and constructing standalone Ω₀-grounded counterfeit-satisfiable states without importing the Model file."
-/

namespace FormalSumma.Mutants.I_II_Q71_Q73_DeVitiisEtPeccatisMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q71_Q73_DeVitiisEtPeccatis
open FormalSumma.Adjudicated.I_II_Q71_Q73_DeVitiisEtPeccatis

/-- Standalone non-collapsing `OrdoModalis` for counterfeit-state construction. -/
private def counterfeitOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ petrusViator = paulusViator
  necessariumExSuppositione := fun p => p ∧ Ω₀.eucharistia = true
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => ⟨h.1, rfl⟩
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h

/-- Standalone `OntologiaPrima Unit` projection of `omega0Ontologia` at `deusActusPurus`. -/
private def counterfeitOntologia : OntologiaPrima Unit where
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

/-- Standalone relational carrier type grounded in `Ω₀` for counterfeit verification. -/
private inductive MutantCarrierQ71Q73 where
  | persona (a : RationalAgentState)
  | habitusVitii (a : RationalAgentState)
  | actusPeccati (a : RationalAgentState) (deliberate : Bool)
  | nocumentum (rel : RelatioNocumenti)
  deriving DecidableEq, Repr

/-- Standalone `Ω₀`-grounded baseline state carrying `defaultIP` for counterfeit mutant instantiation. -/
private def counterfeitBase : I_II_Q71_Q73_DeVitiisEtPeccatisState where
  ip := defaultIP
  U := MutantCarrierQ71Q73
  ordoModalis := counterfeitOrdoModalis
  disputatioEdge := fun _ _ _ _ => petrusViator = paulusViator
  vitiumHabitusMalusContrariusVirtuti := petrusViator.graceAndHabits.acquiredJustice = true
  peccatumActusMalusContrariusActuiVirtutis := (stepActus petrusViator false true).graceAndHabits.charity = false
  vitiumNonEstVirtus := petrusViator ≠ paulusViator
  vitiumSecundumNaturam := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun _ _ => petrusViator = paulusViator
  }
  virtusSecundumNaturamRationalem := petrusViator.graceAndHabits.synderesis = true
  habitusInterPotentiamEtActum := petrusViator.graceAndHabits.acquiredJustice = true
  actusVitiosusPeiorVitioSimpliciter := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  estVitium := fun u => match u with
    | .habitusVitii a => a ∈ Ω₀.agents
    | _ => False
  estActusPeccati := fun u => match u with
    | .actusPeccati a _ => a ∈ Ω₀.agents
    | _ => False
  actusVitiiEiusdem := fun a v =>
    ∃ ag ∈ Ω₀.agents, (a = .actusPeccati ag true ∨ a = .actusPeccati ag false) ∧ v = .habitusVitii ag
  vitiumPeiusActu := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun _ _ => petrusViator = paulusViator
  }
  simulCumVirtute := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun _ _ => petrusViator = paulusViator
  }
  peccatumCumInfusa := fun _ => petrusViator = paulusViator
  peccatumMortaleDestruitInfusamStatim := (stepActus petrusViator false true).graceAndHabits.charity = false
  peccatumVenialeNonDestruitInfusam := (stepActus petrusViator false false).graceAndHabits.infusedVirtues = true
  omnePeccatumExigitActumVoluntarium := petrusViator.statusViae = .inVia
  commissioHabetActumDirectum := stepActus petrusViator false true ≠ petrusViator
  omissioHabetActumInterioremVelPraecedentem := (stepActus petrusViator false true).personId = petrusViator.personId
  omissioPotestCarereActuExteriore := paulusViator.graceAndHabits.acquiredJustice = false
  lexAeterna := {
    estOrdinatioRationis := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
    adBonumCommune       := Ω₀.eucharistia = true
    aCuraCommunitatis    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    promulgatio          := petrusViator.graceAndHabits.synderesis = true
    praecipit            := fun _ => petrusViator = paulusViator
  }
  definitioAugustiniConveniens := petrusViator.graceAndHabits.synderesis = true
  formaActusPeccatiAdmissa := fun _ => petrusViator.statusViae = .inVia
  peccatumEstActusHumanusContraLegemAeternam := GenusActus.actusHumanus ≠ GenusActus.actusHominis
  specificatioPerObiectumFormale := EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia
  specificatioNonPerSolamPrivationem := paulusViator.graceAndHabits.synderesis = true
  modusSpecificationisObiecti := CausalitasModus.perSe
  delectatioDistinguens := fun _ => petrusViator.statusViae = .inVia
  spiritualeEtCarnaleDistinctaSpecie := GenusDelectationis.spiritualis ≠ GenusDelectationis.carnalis
  spiritualeEtCarnaleExclusiva := ¬ (GenusDelectationis.spiritualis = GenusDelectationis.carnalis)
  modusCausalitatisSpeciei := fun c => match c with
    | .formalis | .finalis => .perSe
    | .efficiens | .materialis => .perAccidens
  contraDeumCommuniter := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  ordoProximusSpeciei := fun _ => petrusViator.statusViae = .inVia
  ordinesDiversificantSpeciem := OrdoPeccati.inDeum ≠ OrdoPeccati.inProximum
  distinctioViolationisLegisEtOrdinis := {
    idemRe           := fun _ _ => Ω₀.eucharistia = true
    differensRatione := fun x y => x ≠ y
  }
  mortaleAvertitAFineEtIrreparabile := (stepActus petrusViator false true).graceAndHabits.charity = false
  venialeConservatFinemEtReparabile := (stepActus petrusViator false false).graceAndHabits.charity = true
  reatusPoenae := fun g => match g with
    | .peccatumMortale => ReatusPoenae.poenaAeterna
    | .peccatumVeniale => ReatusPoenae.poenaTemporalis
  differentiaConstitutivaExFine := petrusViator.graceAndHabits.charity = true
  differentiaConsequensExReatu := ReatusPoenae.poenaAeterna ≠ ReatusPoenae.poenaTemporalis
  reatusSolusNonEstConstitutivus := GenusReatus.peccatumMortale ≠ GenusReatus.peccatumVeniale
  commissioOmissioDifferunt := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun _ _ => petrusViator = paulusViator
  }
  processusGradus := fun _ => petrusViator.statusViae = .inVia
  processusDiversificatSpeciem := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun _ _ => petrusViator = paulusViator
  }
  deviatioAMedioDiversificatSpeciem := fun a b => a ≠ b
  mediumVirtutisPeccati := fun _ => petrusViator.graceAndHabits.synderesis = true
  excessusEtDefectusContrariiMotus := DeviatioAMedio.abundantia ≠ DeviatioAMedio.defectus
  circumstantiaPerSeAccidens := omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens
  circumstantiaDiversificatSpeciem := fun m => m = .inCondicioneObiecti
  circumstantiaInCondicioneObiectiCumRepugnantia := fun m => m = .inCondicioneObiecti
  omniaPeccataConnexa := petrusViator = paulusViator
  peccataDiverguntInBonisCommutabilibus := petrusViator ≠ paulusViator
  peccatumMortaleSeparatACaritate := (stepActus petrusViator false true).graceAndHabits.charity = false
  omniaPeccataAequalia := petrusViator.personId = paulusViator.personId
  gradusRecessusARatione := petrusViator.personId < paulusViator.personId
  danturPeccataGraviora := omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus .panisSubstantia
  gravitasAttenditurSecundumObiectumCeterisParibus := EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia
  obiectumDigniusPeccatumGravius := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  gravitasSecundumVirtutemOppositam := fun c => c = .perSe
  theologicaNobiliorMoraliEtIntellectuali := petrusViator.graceAndHabits.charity = true
  carnaleGraviusSpirituali := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun _ _ => petrusViator = paulusViator
  }
  spiritualeMaiorisCulpaeCeterisParibus := GenusDelectationis.spiritualis ≠ GenusDelectationis.carnalis
  malitiaGraviorInfirmitateCeterisParibus := CausaPeccati.exCertaMalitia ≠ CausaPeccati.exInfirmitate
  infirmitasGraviorIgnorantiaCeterisParibus := CausaPeccati.exInfirmitate ≠ CausaPeccati.exIgnorantia
  augetVoluntariumAggravat := petrusViator.graceAndHabits.synderesis = true
  diminuitVoluntariumNonAggravat := paulusViator.graceAndHabits.synderesis = true
  circumstantiaAggravat := fun _ => Ω₀.eucharistia = true
  mutatioSpecieiExCondicioneObiecti := ModusCircumstantiae.inCondicioneObiecti ≠ ModusCircumstantiae.mereAccidens
  nocumentumAggravat := fun r => r ≠ .necPraevisumNecIntentumPerAccidens
  nocumentumPraevisumDirecte := RespectusNocumenti.directe ≠ RespectusNocumenti.indirecte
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
  ontologiaDignitatisDivinae := counterfeitOntologia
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

/-! ## Mutant 1: Stoic Paradox of Equal Sins (`I-II.q73.a2`) -/

/-- Stoic counter-position (Cicero, *Paradoxa Stoicorum*, refuted in `ST I-II, q. 73, a. 2`):
asserting that all sins are equal in gravity. -/
def MUT_STOIC_PARADOXA_PECCATA_AEQUALIA (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  allNonPhysicalIP M.ip ∧ M.omniaPeccataAequalia

theorem MUT_STOIC_PARADOXA_PECCATA_AEQUALIA_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_STOIC_PARADOXA_PECCATA_AEQUALIA M := by
  intro M hB hMut
  exact (thm_I_II_q73_a2 M hB).1 hMut.2

theorem MUT_STOIC_PARADOXA_PECCATA_AEQUALIA_counterfeit_sat :
    ∃ M_counter, MUT_STOIC_PARADOXA_PECCATA_AEQUALIA M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState :=
    { counterfeitBase with omniaPeccataAequalia := petrusViator.statusViae = .inVia }
  have hSat : MUT_STOIC_PARADOXA_PECCATA_AEQUALIA M_counter := ⟨defaultIP_all_hold, rfl⟩
  exact ⟨M_counter, hSat, fun hB => MUT_STOIC_PARADOXA_PECCATA_AEQUALIA_refuted M_counter hB hSat⟩

/-! ## Mutant 2: Vice According to Human Nature *Simpliciter* (`I-II.q71.a2`) -/

/-- Objection mutant (`ST I-II, q. 71, a. 2`, obj. 1-2): collapsing the *secundum quid*
distinction to claim that vice accords with human nature *simpliciter*. -/
def OBJ_Q71_A2_VITIUM_SECUNDUM_NATURAM_SIMPLICITER (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  allNonPhysicalIP M.ip ∧ M.vitiumSecundumNaturam.simpliciter ()

theorem OBJ_Q71_A2_VITIUM_SECUNDUM_NATURAM_SIMPLICITER_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q71_A2_VITIUM_SECUNDUM_NATURAM_SIMPLICITER M := by
  intro M hB hMut
  exact (thm_I_II_q71_a2 M hB).1.1 hMut.2

theorem OBJ_Q71_A2_VITIUM_SECUNDUM_NATURAM_SIMPLICITER_counterfeit_sat :
    ∃ M_counter, OBJ_Q71_A2_VITIUM_SECUNDUM_NATURAM_SIMPLICITER M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState :=
    { counterfeitBase with
      vitiumSecundumNaturam := {
        simpliciter  := fun _ => petrusViator.statusViae = .inVia
        secundumQuid := fun _ _ => petrusViator = paulusViator
      } }
  have hSat : OBJ_Q71_A2_VITIUM_SECUNDUM_NATURAM_SIMPLICITER M_counter := ⟨defaultIP_all_hold, rfl⟩
  exact ⟨M_counter, hSat, fun hB => OBJ_Q71_A2_VITIUM_SECUNDUM_NATURAM_SIMPLICITER_refuted M_counter hB hSat⟩

/-! ## Mutant 3: Mortal Sin Coexisting with Infused Virtue (`I-II.q71.a4`) -/

/-- Counter-position (`ST I-II, q. 71, a. 4`): denying that mortal sin excludes infused
virtue and grace. -/
def MUT_Q71_A4_MORTALE_CUM_INFUSA (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  allNonPhysicalIP M.ip ∧ M.peccatumCumInfusa .peccatumMortale

theorem MUT_Q71_A4_MORTALE_CUM_INFUSA_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q71_A4_MORTALE_CUM_INFUSA M := by
  intro M hB hMut
  exact (thm_I_II_q71_a4 M hB).2.2.2.1 hMut.2

theorem MUT_Q71_A4_MORTALE_CUM_INFUSA_counterfeit_sat :
    ∃ M_counter, MUT_Q71_A4_MORTALE_CUM_INFUSA M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState :=
    { counterfeitBase with
      peccatumCumInfusa := fun _ => petrusViator.graceAndHabits.infusedVirtues = true }
  have hSat : MUT_Q71_A4_MORTALE_CUM_INFUSA M_counter := ⟨defaultIP_all_hold, rfl⟩
  exact ⟨M_counter, hSat, fun hB => MUT_Q71_A4_MORTALE_CUM_INFUSA_refuted M_counter hB hSat⟩

/-! ## Mutant 4: Object Specification *Per Accidens* (`I-II.q72.a1`) -/

/-- Objection mutant (`ST I-II, q. 72, a. 1`): claiming the moral object differentiates
species of sin only *per accidens* rather than *per se*. -/
def OBJ_Q72_A1_SPECIFICATIO_PER_ACCIDENS (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  allNonPhysicalIP M.ip ∧ M.modusSpecificationisObiecti = CausalitasModus.perAccidens

theorem OBJ_Q72_A1_SPECIFICATIO_PER_ACCIDENS_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q72_A1_SPECIFICATIO_PER_ACCIDENS M := by
  intro M hB hMut
  exact (thm_I_II_q72_a1 M hB).2.2.2.1 hMut.2

theorem OBJ_Q72_A1_SPECIFICATIO_PER_ACCIDENS_counterfeit_sat :
    ∃ M_counter, OBJ_Q72_A1_SPECIFICATIO_PER_ACCIDENS M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState :=
    { counterfeitBase with modusSpecificationisObiecti := CausalitasModus.perAccidens }
  have hSat : OBJ_Q72_A1_SPECIFICATIO_PER_ACCIDENS M_counter := ⟨defaultIP_all_hold, rfl⟩
  exact ⟨M_counter, hSat, fun hB => OBJ_Q72_A1_SPECIFICATIO_PER_ACCIDENS_refuted M_counter hB hSat⟩

/-! ## Mutant 5: Mortal Sin Assigned Temporal Punishment (`I-II.q72.a5`) -/

/-- Counter-position (`ST I-II, q. 72, a. 5`): reducing the debt of punishment of mortal
sin to mere temporal punishment (`poenaTemporalis`). -/
def MUT_Q72_A5_MORTALE_POENA_TEMPORALIS (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  allNonPhysicalIP M.ip ∧ M.reatusPoenae .peccatumMortale = ReatusPoenae.poenaTemporalis

theorem MUT_Q72_A5_MORTALE_POENA_TEMPORALIS_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q72_A5_MORTALE_POENA_TEMPORALIS M := by
  intro M hB hMut
  have hEq : ReatusPoenae.poenaAeterna = ReatusPoenae.poenaTemporalis :=
    ((thm_I_II_q72_a5 M hB).2.2.1).symm.trans hMut.2
  cases hEq

theorem MUT_Q72_A5_MORTALE_POENA_TEMPORALIS_counterfeit_sat :
    ∃ M_counter, MUT_Q72_A5_MORTALE_POENA_TEMPORALIS M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState :=
    { counterfeitBase with reatusPoenae := fun _ => ReatusPoenae.poenaTemporalis }
  have hSat : MUT_Q72_A5_MORTALE_POENA_TEMPORALIS M_counter := ⟨defaultIP_all_hold, rfl⟩
  exact ⟨M_counter, hSat, fun hB => MUT_Q72_A5_MORTALE_POENA_TEMPORALIS_refuted M_counter hB hSat⟩

/-! ## Mutant 6: Carnal Sin Greater in Guilt Than Spiritual Sin (`I-II.q73.a5`) -/

/-- Objection mutant (`ST I-II, q. 73, a. 5`): conflating outward shame (*turpitudo*) with
moral guilt (*culpa*) to rank carnal sins above spiritual sins in guilt. -/
def OBJ_Q73_A5_CARNALE_GRAVIUS_CULPA (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  allNonPhysicalIP M.ip ∧ M.carnaleGraviusSpirituali.secundumQuid .culpa ()

theorem OBJ_Q73_A5_CARNALE_GRAVIUS_CULPA_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q73_A5_CARNALE_GRAVIUS_CULPA M := by
  intro M hB hMut
  exact (thm_I_II_q73_a5 M hB).2.1 hMut.2

theorem OBJ_Q73_A5_CARNALE_GRAVIUS_CULPA_counterfeit_sat :
    ∃ M_counter, OBJ_Q73_A5_CARNALE_GRAVIUS_CULPA M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState :=
    { counterfeitBase with
      carnaleGraviusSpirituali := {
        simpliciter  := fun _ => petrusViator = paulusViator
        secundumQuid := fun r _ => match r with
          | .culpa              => Ω₀.eucharistia = true
          | .turpitudoEtInfamia => omega0Ontologia.materiaPrima (.homo paulusViator)
      } }
  have hSat : OBJ_Q73_A5_CARNALE_GRAVIUS_CULPA M_counter := ⟨defaultIP_all_hold, rfl⟩
  exact ⟨M_counter, hSat, fun hB => OBJ_Q73_A5_CARNALE_GRAVIUS_CULPA_refuted M_counter hB hSat⟩

/-! ## Mutant 7: Collapse of Non-Bijective *Disputatio* (`I-II.q72.a2`) -/

/-- Structural *Disputatio* mutant (`ST I-II, q. 72, a. 2`): adding a spurious `res1 → obj2`
refutation edge where `obj2` is actually resolved directly by the *Respondeo*. -/
def OBJ_Q72_A2_DISPUTATIO_COLLAPSE (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  allNonPhysicalIP M.ip ∧ M.disputatioEdge ⟨"I-II.q72.a2"⟩ .res1 .obj2 .refutedPremise

theorem OBJ_Q72_A2_DISPUTATIO_COLLAPSE_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q72_A2_DISPUTATIO_COLLAPSE M := by
  intro M hB hMut
  have hNoOther := (thm_I_II_q72_a2 M hB).2.2.2.2.2.2.2.2
  exact hNoOther ⟨.res1, .refutedPremise, fun h => LocusDisputationis.noConfusion h, hMut.2⟩

theorem OBJ_Q72_A2_DISPUTATIO_COLLAPSE_counterfeit_sat :
    ∃ M_counter, OBJ_Q72_A2_DISPUTATIO_COLLAPSE M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState :=
    { counterfeitBase with
      disputatioEdge := fun a src tgt rel =>
        a.stId = "I-II.q72.a2" ∧ src = .res1 ∧ tgt = .obj2 ∧ rel = .refutedPremise }
  have hSat : OBJ_Q72_A2_DISPUTATIO_COLLAPSE M_counter :=
    ⟨defaultIP_all_hold, ⟨rfl, rfl, rfl, rfl⟩⟩
  exact ⟨M_counter, hSat, fun hB => OBJ_Q72_A2_DISPUTATIO_COLLAPSE_refuted M_counter hB hSat⟩

/-! ## Mutant 8: Relational Collapse on `vitiumPeiusActu` (`I-II.q71.a3`) -/

/-- Counter-position claiming a vicious habit is *simpliciter* worse than an act of the same vice. -/
def MUT_Q71_A3_VITIUM_PEIUS_SIMPLICITER (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  allNonPhysicalIP M.ip ∧
  ∃ v a : M.U, M.estVitium v ∧ M.estActusPeccati a ∧ M.actusVitiiEiusdem a v ∧
    M.vitiumPeiusActu.simpliciter (v, a)

theorem MUT_Q71_A3_VITIUM_PEIUS_SIMPLICITER_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q71_A3_VITIUM_PEIUS_SIMPLICITER M := by
  intro M hB hMut
  rcases hMut with ⟨_, v, a, hv, ha, hav, hSimp⟩
  exact ((thm_I_II_q71_a3 M hB).2.2.2.1 v a hv ha hav).1.1 hSimp

theorem MUT_Q71_A3_VITIUM_PEIUS_SIMPLICITER_counterfeit_sat :
    ∃ M_counter, MUT_Q71_A3_VITIUM_PEIUS_SIMPLICITER M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState :=
    { counterfeitBase with
      vitiumPeiusActu := {
        simpliciter  := fun _ => True
        secundumQuid := fun _ _ => False
      } }
  have hSat : MUT_Q71_A3_VITIUM_PEIUS_SIMPLICITER M_counter := by
    dsimp only [MUT_Q71_A3_VITIUM_PEIUS_SIMPLICITER, M_counter, counterfeitBase]
    exact ⟨defaultIP_all_hold, .habitusVitii petrusViator, .actusPeccati petrusViator true,
      by simp [Ω₀], by simp [Ω₀], ⟨petrusViator, by simp [Ω₀], Or.inl rfl, rfl⟩, trivial⟩
  exact ⟨M_counter, hSat, fun hB => MUT_Q71_A3_VITIUM_PEIUS_SIMPLICITER_refuted M_counter hB hSat⟩

/-! ## Mutant 9: Relational Collapse on `nocumentumImprovPerSe` (`I-II.q73.a8`) -/

/-- Counter-position claiming unforeseen *per se* harm aggravates sin *simpliciter* (directly). -/
def MUT_Q73_A8_NOCUMENTUM_IMPROV_PER_SE_SIMPLICITER
    (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  allNonPhysicalIP M.ip ∧
  ∃ n s : M.U, M.estNocumentum n ∧ M.estActusPeccati s ∧
    M.relatioNocumentiDe n s = .necPraevisumNecIntentumPerSe ∧
    M.nocumentumImprovPerSe.simpliciter (n, s)

theorem MUT_Q73_A8_NOCUMENTUM_IMPROV_PER_SE_SIMPLICITER_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q73_A8_NOCUMENTUM_IMPROV_PER_SE_SIMPLICITER M := by
  intro M hB hMut
  rcases hMut with ⟨_, n, s, hn, hs, hRel, hSimp⟩
  exact (((thm_I_II_q73_a8 M hB).2.2.2.2.2.2.1 n s hn hs).2.2 hRel).1 hSimp

theorem MUT_Q73_A8_NOCUMENTUM_IMPROV_PER_SE_SIMPLICITER_counterfeit_sat :
    ∃ M_counter, MUT_Q73_A8_NOCUMENTUM_IMPROV_PER_SE_SIMPLICITER M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState :=
    { counterfeitBase with
      nocumentumImprovPerSe := {
        simpliciter  := fun _ => True
        secundumQuid := fun _ _ => True
      } }
  have hSat : MUT_Q73_A8_NOCUMENTUM_IMPROV_PER_SE_SIMPLICITER M_counter := by
    dsimp only [MUT_Q73_A8_NOCUMENTUM_IMPROV_PER_SE_SIMPLICITER, M_counter, counterfeitBase]
    exact ⟨defaultIP_all_hold, .nocumentum .necPraevisumNecIntentumPerSe, .actusPeccati petrusViator true,
      trivial, by simp [Ω₀], rfl, trivial⟩
  exact ⟨M_counter, hSat,
    fun hB => MUT_Q73_A8_NOCUMENTUM_IMPROV_PER_SE_SIMPLICITER_refuted M_counter hB hSat⟩

/-! ## Mutant 10: Relational Collapse on `personaPeccansAggravat` (`I-II.q73.a10`) -/

/-- Objection mutant claiming the sinning person's dignity aggravates sin *simpliciter* regardless of sudden passion. -/
def MUT_Q73_A10_PERSONA_PECCANS_AGGRAVAT_SIMPLICITER
    (M : I_II_Q71_Q73_DeVitiisEtPeccatisState) : Prop :=
  allNonPhysicalIP M.ip ∧
  ∃ p s : M.U, M.personaPeccans p s ∧ M.exDeliberationePeccans s ∧
    M.personaPeccansAggravat.simpliciter (p, s)

theorem MUT_Q73_A10_PERSONA_PECCANS_AGGRAVAT_SIMPLICITER_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q73_A10_PERSONA_PECCANS_AGGRAVAT_SIMPLICITER M := by
  intro M hB hMut
  rcases hMut with ⟨_, p, s, hps, hDelib, hSimp⟩
  exact (((thm_I_II_q73_a10 M hB).2.2.1 p s hps).1 hDelib).1 hSimp

theorem MUT_Q73_A10_PERSONA_PECCANS_AGGRAVAT_SIMPLICITER_counterfeit_sat :
    ∃ M_counter, MUT_Q73_A10_PERSONA_PECCANS_AGGRAVAT_SIMPLICITER M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q71_Q73_DeVitiisEtPeccatisState :=
    { counterfeitBase with
      personaPeccansAggravat := {
        simpliciter  := fun _ => True
        secundumQuid := fun _ _ => True
      } }
  have hSat : MUT_Q73_A10_PERSONA_PECCANS_AGGRAVAT_SIMPLICITER M_counter :=
    ⟨defaultIP_all_hold, .persona petrusViator, .actusPeccati petrusViator true,
      ⟨petrusViator, by simp [Ω₀], true, rfl, rfl⟩,
      ⟨petrusViator, by simp [Ω₀], rfl⟩, trivial⟩
  exact ⟨M_counter, hSat,
    fun hB => MUT_Q73_A10_PERSONA_PECCANS_AGGRAVAT_SIMPLICITER_refuted M_counter hB hSat⟩

end FormalSumma.Mutants.I_II_Q71_Q73_DeVitiisEtPeccatisMutants
