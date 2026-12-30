import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q22_Q26_DePassionibus

/-!
@provenance st_id="I-II.q22.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Ratio", "Virtus", "AnalogiaEntis", "Natura"]
@english_summary "Adversarial mutant suite for cluster I_II_Q22_Q26_DePassionibus (ST I-II, qq. 22-26). Defines five historical/objection mutants (Platonist soul-subject, anger-contrary, Stoic apathia, natural-genus morality, and amor concupiscentiae as simpliciter) independently of the Model module, proving both refutation under RespondeoBody and counterfeit satisfiability."
-/

namespace FormalSumma.Mutants.I_II_Q22_Q26_DePassionibusMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q22_Q26_DePassionibus
open FormalSumma.Adjudicated.I_II_Q22_Q26_DePassionibus

/-- Local baseline modal structure grounded in `Ω₀` for constructing single-field counterfeit witnesses. -/
private def baselineModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ petrusViator.personId = 1 ∧ False
  necessariumExSuppositione := fun p => p ∧ petrusViator.statusViae = .inVia
  conveniens                := fun p => p ∧ Ω₀.eucharistia = true
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h.2.2
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h.1

/-- Local baseline *Disputatio* edge predicate for constructing single-field counterfeit witnesses. -/
private def baselineDisputatio (_ : ArticulusId) (_ _ : LocusDisputationis)
    (_ : DisputatioRelatio) : Prop :=
  petrusViator.statusViae = .inVia

/-- Local baseline carrier state grounded in `Ω₀` from which single-field mutant flips are formed. -/
private def baselineCarrier : I_II_Q22_Q26_DePassionibusState where
  ip := defaultIP
  modalis := baselineModalis
  disputatioEdge := baselineDisputatio
  patiTripliciter := fun _ => petrusViator.statusViae = .inVia
  passioRequiritTransmutationemCorporis := omega0Ontologia.materiaPrima (.homo petrusViator)
  passioInSubjecto :=
    { simpliciter := fun s => match s with
        | .coniunctumPerSe | .parsAppetitivaSensitiva =>
            omega0Ontologia.materiaPrima (.homo petrusViator)
        | _ => False
      secundumQuid := fun _ _ => petrusViator.statusViae = .inVia }
  passioPerCausalitatemAnimae := fun c => c = .perAccidens
  trahiAdAgensInAppetitu := petrusViator.statusViae = .inVia
  apprehensioTrahitRemAdCognoscentem := paulusViator.statusViae = .inVia
  passioMagisProprieInAppetitivaQuamApprehensiva := petrusViator ≠ paulusViator
  appetitusSensitivusHabetOrganumCorporale := omega0Ontologia.materiaPrima (.homo petrusViator)
  voluntasSineOrganoCorporali :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  passioProprieInAppetituSensitivo := Ω₀.agents.length = 2
  passionesDifferuntSecundumObiectumActivum := Ω₀.eucharistia = true
  obiectumPropriumPotentiae := fun p o =>
    (p = .concupiscibilis ∧ o = .bonumEtMalumSimpliciter) ∨
    (p = .irascibilis ∧ o = .bonumEtMalumArduum)
  passionesConcupiscibilisDiversaeAbIrascibili := petrusViator ≠ paulusViator
  passioEstQuidamMotus := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  contrarietasInConcupiscibili := fun s => s = .secundumContrariaObiecta
  contrarietasInIrascibili := fun _ => paulusViator.statusViae = .inVia
  habetContrariumPassio := fun p => p ≠ .ira
  iraCausaturExMaloPraesentiArduo := petrusViator.personId = 1
  oppositumIraeEstCessatioMotusNonPassio := paulusViator.personId = 2
  passionesSecundumMotumTriplicem := fun _ _ _ => petrusViator.statusViae = .inVia
  passionesEiusdemPotentiaeSpecieDiversaeNonContrariae := Ω₀.agents.length = 2
  bonumEtMalumMoraleInPassionibus :=
    { simpliciter := fun _ => False
      secundumQuid := fun m _ => m = .secundumQuodImperataeARatione }
  subdunturImperioRationisEtVoluntatis := petrusViator.graceAndHabits.synderesis = true
  imperiumRationisPoliticumNonDespoticum := paulusViator.graceAndHabits.synderesis = true
  omnisPassioMalaStoicaSententia := petrusViator = paulusViator
  sententiaPeripateticaModeratioRationis := petrusViator.graceAndHabits.acquiredJustice = true
  passioModerataPertinetAdVirtutem := petrusViator.graceAndHabits.infusedVirtues = true
  passioAugmentatBonitatemActus := fun r => r ≠ .antecedens
  passioDiminuitBonitatemVelLaudabilitatem := fun r => r = .antecedens
  passioObscuratIudiciumRationis := fun r => r = .antecedens
  passioBonaVelMalaExSpecie := fun g => g = .genusMoris
  verecundiaEtMisericordiaBonaExSpecieMoris := petrusViator.graceAndHabits.charity = true
  invidiaMalaExSpecieMoris := petrusViator ≠ paulusViator
  passionesConcupiscibilisPriorSimpliciterIrascibilibus :=
    petrusViator.personId < paulusViator.personId
  irascibilesPraeordinanturAdConcupiscibiles := petrusViator.statusViae = .inVia
  prioritasConcupiscibilium := fun _ => petrusViator.statusViae = .inVia
  bonumPriusMaloNaturaliter :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  amorPrimaPassioConcupiscibilis := fun o => o = .ordineGenerationisEtExecutionis
  gaudiumPriusInOrdineIntentionis := petrusViator.graceAndHabits.charity = true
  spesPrimaPassioIrascibilis := paulusViator.statusViae = .inVia
  accessusPriorRecessuInIrascibili := petrusViator ≠ paulusViator
  quattuorPrincipalesPassiones := fun p =>
    p = .gaudium ∨ p = .tristitia ∨ p = .spes ∨ p = .timor
  completivaFinisInPrincipales := fun p => p = .gaudium ∨ p = .tristitia
  inchoativaMotusInPrincipales := fun p => p = .spes ∨ p = .timor
  amorPertinetAdAppetitum := petrusViator.graceAndHabits.charity = true
  amorInConcupiscibili := petrusViator.statusViae = .inVia
  amorDistinctusPerGradus :=
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia
  amorEstComplacentiaBoni := petrusViator.graceAndHabits.sanctifyingGrace = true
  amorEstPassioProprieInAppetituSensitivo := omega0Ontologia.materiaPrima (.homo petrusViator)
  amorCoaptatioPrecedensMotumDesiderii := petrusViator ≠ paulusViator
  quattuorNominaDistinctaRatione :=
    { idemRe := fun _ _ => petrusViator.statusViae = .inVia
      differensRatione := fun x y => x ≠ y }
  amorCommuniorDilectione := Ω₀.agents.length = 2
  dilectioPraesupponitElectionem := petrusViator.ecclesialBonds.vows = true
  caritasAdditPerfectionemSuperAmorem := petrusViator.graceAndHabits.charity = true
  amicitiaHabetModumHabitus := petrusViator.graceAndHabits.acquiredJustice = true
  amareEstVelleAlicuiBonum := paulusViator.graceAndHabits.synderesis = true
  amorDividiturPerAmicitiamEtConcupiscentiam := petrusViator ≠ paulusViator
  analogiaDivisionisAmoris :=
    { simpliciter := fun d => d = .amorAmicitiae
      secundumQuid := fun a d =>
        a = .analogiaAttributionis ∧ d = .amorConcupiscentiae }

/-! ## Mutant 1: `OBJ_AnimaPerSeSubiectumPassionis` (`ST I-II, q. 22, a. 1`) -/

/--
Objection / Platonist dualist mutant (`ST I-II, q. 22, a. 1`, Objs. 1-3):
asserts that passion belongs `simpliciter` to the soul alone (`animaPerAccidens`)
and `perSe` by the soul's causality rather than only `perAccidens` via the composite.
-/
def OBJ_AnimaPerSeSubiectumPassionis (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  M.passioInSubjecto.simpliciter .animaPerAccidens ∧
  M.passioPerCausalitatemAnimae .perSe

theorem OBJ_AnimaPerSeSubiectumPassionis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_AnimaPerSeSubiectumPassionis M := by
  intro M hB hMut
  have hQ22a1 := thm_I_II_q22_a1 M hB
  exact hQ22a1.2.2.2.1.1 hMut.1

theorem OBJ_AnimaPerSeSubiectumPassionis_counterfeit_sat :
    ∃ M_counter, OBJ_AnimaPerSeSubiectumPassionis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q22_Q26_DePassionibusState :=
    { baselineCarrier with
      passioInSubjecto :=
        { baselineCarrier.passioInSubjecto with
          simpliciter := fun _ => petrusViator.statusViae = .inVia }
      passioPerCausalitatemAnimae := fun _ => petrusViator.statusViae = .inVia }
  refine ⟨M_counter, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  have hQ22a1 := thm_I_II_q22_a1 M_counter hB
  exact hQ22a1.2.2.2.1.1 rfl

/-! ## Mutant 2: `OBJ_IraHabetContrarium` (`ST I-II, q. 23, a. 3`) -/

/--
Objection mutant (`ST I-II, q. 23, a. 3`, Objs. 1-3):
denies the uniqueness of *ira* by asserting that anger (*ira*) has a contrary passion.
-/
def OBJ_IraHabetContrarium (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  M.habetContrariumPassio .ira

theorem OBJ_IraHabetContrarium_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_IraHabetContrarium M := by
  intro M hB hMut
  have hQ23a3 := thm_I_II_q23_a3 M hB
  exact hQ23a3.1 hMut

theorem OBJ_IraHabetContrarium_counterfeit_sat :
    ∃ M_counter, OBJ_IraHabetContrarium M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q22_Q26_DePassionibusState :=
    { baselineCarrier with
      habetContrariumPassio := fun _ => petrusViator.statusViae = .inVia }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_I_II_q23_a3 M_counter hB).1 rfl

/-! ## Mutant 3: `MUT_StoicaApathiaOmnisPassioMala` (`ST I-II, q. 24, a. 2`) -/

/--
Historical Stoic counter-position (`ST I-II, q. 24, a. 2`, Sed Contra / Respondeo):
collapses sensitive appetite into erratic reason and holds every passion to be morally evil.
-/
def MUT_StoicaApathiaOmnisPassioMala (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  M.omnisPassioMalaStoicaSententia

theorem MUT_StoicaApathiaOmnisPassioMala_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_StoicaApathiaOmnisPassioMala M := by
  intro M hB hMut
  have hQ24a2 := thm_I_II_q24_a2 M hB
  exact hQ24a2.1 hMut

theorem MUT_StoicaApathiaOmnisPassioMala_counterfeit_sat :
    ∃ M_counter, MUT_StoicaApathiaOmnisPassioMala M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q22_Q26_DePassionibusState :=
    { baselineCarrier with
      omnisPassioMalaStoicaSententia := petrusViator.statusViae = .inVia }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_I_II_q24_a2 M_counter hB).1 rfl

/-! ## Mutant 4: `OBJ_PassioExSpecieNaturaeBonaVelMala` (`ST I-II, q. 24, a. 4`) -/

/--
Objection mutant (`ST I-II, q. 24, a. 4`, Obj. 1):
conflates natural species with moral species by asserting passions are good or evil *ex specie*
in *genus naturae*.
-/
def OBJ_PassioExSpecieNaturaeBonaVelMala (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  M.passioBonaVelMalaExSpecie .genusNaturae

theorem OBJ_PassioExSpecieNaturaeBonaVelMala_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_PassioExSpecieNaturaeBonaVelMala M := by
  intro M hB hMut
  have hQ24a4 := thm_I_II_q24_a4 M hB
  exact hQ24a4.1 hMut

theorem OBJ_PassioExSpecieNaturaeBonaVelMala_counterfeit_sat :
    ∃ M_counter, OBJ_PassioExSpecieNaturaeBonaVelMala M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q22_Q26_DePassionibusState :=
    { baselineCarrier with
      passioBonaVelMalaExSpecie := fun _ => petrusViator.statusViae = .inVia }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_I_II_q24_a4 M_counter hB).1 rfl

/-! ## Mutant 5: `MUT_AmorConcupiscentiaeSimpliciter` (`ST I-II, q. 26, a. 4`) -/

/--
Historical reductionist / egoist counter-position (`ST I-II, q. 26, a. 4`, Objs. 1-3):
flattens the analogical division of love by claiming *amor concupiscentiae* is love `simpliciter`
rather than merely `secundumQuid` (`analogiaAttributionis`).
-/
def MUT_AmorConcupiscentiaeSimpliciter (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  M.analogiaDivisionisAmoris.simpliciter .amorConcupiscentiae

theorem MUT_AmorConcupiscentiaeSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_AmorConcupiscentiaeSimpliciter M := by
  intro M hB hMut
  have hQ26a4 := thm_I_II_q26_a4 M hB
  exact hQ26a4.2.2.2.1.1 hMut

theorem MUT_AmorConcupiscentiaeSimpliciter_counterfeit_sat :
    ∃ M_counter, MUT_AmorConcupiscentiaeSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q22_Q26_DePassionibusState :=
    { baselineCarrier with
      analogiaDivisionisAmoris :=
        { baselineCarrier.analogiaDivisionisAmoris with
          simpliciter := fun _ => petrusViator.statusViae = .inVia } }
  refine ⟨M_counter, rfl, ?_⟩
  intro hB
  exact (thm_I_II_q26_a4 M_counter hB).2.2.2.1.1 rfl

end FormalSumma.Mutants.I_II_Q22_Q26_DePassionibusMutants
