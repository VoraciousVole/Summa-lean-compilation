import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q47_Q49_DePrudentia

/-!
@provenance st_id="II-II.q47.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Voluntas", "Finis", "SpeciesPrudentiae", "Peccator", "Sollicitudo", "Conveniens", "NecessariumAbsolute", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial objection and historical counter-position mutants for ST II-II qq. 47-49 (De Prudentia), grounded in Ω₀ (omega0OrdoModalis, omega0Ontologia) without importing the Model module, each dual-proven refuted by RespondeoBody and counterfeit-satisfiable."
-/
namespace FormalSumma.Mutants.II_II_Q47_Q49_DePrudentiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q47_Q49_DePrudentia
open FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia

/-- Local modal order collapsing fittingness (`conveniens`) into absolute necessity. -/
private def collapsedOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Local baseline state over `EntitasUniversi` grounded in `Ω₀` and `omega0OrdoModalis`
    without importing `II_II_Q47_Q49_DePrudentiaModel`. -/
private def baseState : II_II_Q47_Q49_DePrudentiaState EntitasUniversi where
  ordoModalis := omega0OrdoModalis
  ip          := defaultIP
  principiaPrimaPractica := {
    quoadSe  := petrusViator.graceAndHabits.synderesis = true
    quoadNos := paulusViator.graceAndHabits.synderesis = true
  }

  numObjections    := canonNumObjections
  numSedContra     := canonNumSedContra
  directRespondeo  := canonDirectRespondeo
  disputatioEdge   := canonDisputatioEdge
  disputatioA6Map  := mappatioA6
  disputatioA7Map  := mappatioA7
  disputatioQ48Map := disputatio_q48_a1

  inFacultate := {
    simpliciter  := fun f => f = .ratioPractica
    secundumQuid := fun r f =>
      (r = .quoadMotumVoluntatis ∧ f = .voluntas) ∨
      (r = .quoadPrincipiaUniversalia ∧ f = .ratioSpeculativa)
  }
  estPrudentia                      := fun x => x = .habitusQualitasInhaerens
  praesupponitRectitudinemAppetitus := fun x => x = .habitusQualitasInhaerens
  ratioRectaeRationisAgibilium      := ratioRectaeRationisAgibiliumCanonical
  ratioObiecti                      := fun x =>
    if x == .habitusQualitasInhaerens then ratioRectaeRationisAgibiliumCanonical else ratioFactibilis
  ordinatGenusActus                 := fun x g => x = .habitusQualitasInhaerens ∧ g = .actusHumanus
  cognoscitAmbitum                  := fun x _ => x = .habitusQualitasInhaerens
  utiturSensuInterno                := fun x f => x = .habitusQualitasInhaerens ∧ f = .visCogitativa

  estVirtusMoralis                  := fun x => x = .albedoInhaerens
  estArsFactibilium                 := fun x => x = .panisSubstantia
  estHabitusOperativus              := fun _ => petrusViator.statusViae = .inVia
  confertRectumUsum                 := fun x => x = .habitusQualitasInhaerens
  estVirtusIntellectualisSpecialis  := fun x => x = .habitusQualitasInhaerens

  estSynderesis                     := fun x => x = .angelusMichael
  praestituitFinemMoralibus         := fun s _ => s = .angelusMichael
  disponitEaQuaeSuntAdFinem         := fun p _ => p = .habitusQualitasInhaerens
  constituitMedium                  := fun p _ m => p = .habitusQualitasInhaerens ∧ m = .mediumRationis
  ordinatAdConformitatemRationis    := fun p _ => p = .habitusQualitasInhaerens
  qualificatioPrudentiae := {
    simpliciter  := fun x => x = .homo petrusViator
    secundumQuid := fun _ _ => petrusViator.statusViae = .inVia
  }

  elicitaActus                 := fun p _ => p = .habitusQualitasInhaerens
  estActusPrincipalis          := fun a => a == .praeceptum
  includitSollicitudinemRectam := fun p => p = .habitusQualitasInhaerens
  vigilantiaAdExecutionem      := fun p => p = .habitusQualitasInhaerens
  estSollicitudo := {
    simpliciter  := fun p => p = .habitusQualitasInhaerens
    secundumQuid := fun r x =>
      (r = .quoadSollicitudinemRectam ∧ x = .habitusQualitasInhaerens) ∨
      (r = .quoadSollicitudinemInordinatam ∧ x = .corpusNaturaleLapideum)
  }
  pertinetAdPrudentiam := fun p => p = .habitusQualitasInhaerens

  finisSpeciei := fun s =>
    match s with
    | .monastica  => .bonumProprium
    | .oeconomica => .bonumDomesticum
    | .regnativa  => .bonumCommuneCivitatis
    | .politica   => .bonumCommuneCivitatis
    | .militaris  => .bonumMilitareDefensionis
  eademSpecie := fun a b => a = b
  distinctioSpeciei := {
    idemRe           := fun _ _ => petrusViator.statusViae = paulusViator.statusViae
    differensRatione := fun a b => a ≠ b
  }
  estPrinceps            := fun x => x = .homo petrusViator
  estSubditus            := fun x => x = .homo paulusViator
  habetSpeciemPrudentiae := fun _ _ => petrusViator.statusViae = .inVia

  estPeccator          := fun x => x = .homo paulusViator
  habetGradumVeritatis := fun x g => x = .homo paulusViator ∧ g ≠ .prudentiaVeraPerfecta
  habetGratiam         := fun x => x = .homo petrusViator
  habetCaritatem       := fun x => x = .homo petrusViator
  connexaCumCaritate   := fun x => x = .homo petrusViator
  habetPrudentiamInfusam := {
    simpliciter  := fun x => x = .homo petrusViator
    secundumQuid := fun r x => r = .quoadStatumGratiae ∧ x = .homo petrusViator
  }
  origoPrudentiaeAcquisitae := fun _ => .acquisitaPerDoctrinamEtExperientiam

  habetOblivionem                     := fun c => c = .corpusNaturaleLapideum
  habetPassionemCorruptricem          := fun c => c = .animalIrrationaleBrutum
  perditurPer                         := fun m _ _ => m = .perAccidens
  impediturPer                        := fun m _ _ => m = .perAccidens
  corrumpiturPer                      := fun m _ _ => m = .perSe
  conservaturPerRectitudinemAppetitus := fun p => p = .habitusQualitasInhaerens

  habetGenusPartis             := fun _ _ => petrusViator.statusViae = .inVia
  assignatioIntegralis         := fun _ => petrusViator.statusViae = .inVia
  assignatioSubiectiva         := fun _ => Ω₀.agents.length > 1
  assignatioPotentialis        := fun _ => petrusViator.graceAndHabits.synderesis = true
  munusIntegrale               := canonMunusIntegrale
  estPotentiaAnimaeNuda        := fun _ => omega0Ontologia.habetPotentiamPass .deusActusPurus
  qualificatioIntegralis := {
    simpliciter  := fun _ => petrusViator.statusViae = .inVia
    secundumQuid := fun _ _ => petrusViator.statusViae = .inVia
  }
  estParsIntegralisPrincipalis := fun i => i = .providentia
  ordinatPraesentiaAdFutura    := fun i => i = .providentia
  estProvidentiaDivina         := fun x => x = .deusActusPurus

/-! ### Mutant 1: `II-II.q47.a1` Objection 1 (Prudence *Simpliciter* in the Will) -/

def OBJ_Q47_A1_PrudentiaInVoluntate {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) : Prop :=
  M.inFacultate.simpliciter .voluntas

theorem OBJ_Q47_A1_PrudentiaInVoluntate_refuted {U : Type} :
    ∀ (M : II_II_Q47_Q49_DePrudentiaState U), RespondeoBody M →
      ¬ OBJ_Q47_A1_PrudentiaInVoluntate M := by
  intro M hB hM
  exact (thm_II_II_q47_a1 M hB).2.1 hM

theorem OBJ_Q47_A1_PrudentiaInVoluntate_counterfeit_sat :
    ∃ (M_counter : II_II_Q47_Q49_DePrudentiaState EntitasUniversi),
      OBJ_Q47_A1_PrudentiaInVoluntate M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q47_Q49_DePrudentiaState EntitasUniversi :=
    { baseState with
      inFacultate := { baseState.inFacultate with simpliciter := fun f => f = .voluntas } }
  have hM : OBJ_Q47_A1_PrudentiaInVoluntate M_counter := rfl
  exact ⟨M_counter, hM, fun hB => OBJ_Q47_A1_PrudentiaInVoluntate_refuted M_counter hB hM⟩

/-! ### Mutant 2: `II-II.q47.a6` Objection (Prudence Appoints the Moral End) -/

def OBJ_Q47_A6_PrudentiaPraestituitFinem {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) : Prop :=
  ∃ p v, M.estPrudentia p ∧ M.estVirtusMoralis v ∧ M.praestituitFinemMoralibus p v

theorem OBJ_Q47_A6_PrudentiaPraestituitFinem_refuted {U : Type} :
    ∀ (M : II_II_Q47_Q49_DePrudentiaState U), RespondeoBody M →
      ¬ OBJ_Q47_A6_PrudentiaPraestituitFinem M := by
  intro M hB ⟨p, v, hp, hv, hFin⟩
  exact ((thm_II_II_q47_a6 M hB).2.1 p v hp hv).1 hFin

theorem OBJ_Q47_A6_PrudentiaPraestituitFinem_counterfeit_sat :
    ∃ (M_counter : II_II_Q47_Q49_DePrudentiaState EntitasUniversi),
      OBJ_Q47_A6_PrudentiaPraestituitFinem M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q47_Q49_DePrudentiaState EntitasUniversi :=
    { baseState with praestituitFinemMoralibus := fun p _ => p = .habitusQualitasInhaerens }
  have hM : OBJ_Q47_A6_PrudentiaPraestituitFinem M_counter :=
    ⟨.habitusQualitasInhaerens, .albedoInhaerens, rfl, rfl, rfl⟩
  exact ⟨M_counter, hM, fun hB => OBJ_Q47_A6_PrudentiaPraestituitFinem_refuted M_counter hB hM⟩

/-! ### Mutant 3: `II-II.q47.a6` Structural Counter-Position (Spurious Reply Mapped to `OBJ_2`) -/

def MUT_BijectiveDisputatioA6 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) : Prop :=
  (M.disputatioA6Map .res2).1 = .obj2

theorem MUT_BijectiveDisputatioA6_refuted {U : Type} :
    ∀ (M : II_II_Q47_Q49_DePrudentiaState U), RespondeoBody M →
      ¬ MUT_BijectiveDisputatioA6 M := by
  intro M hB hM
  exact (thm_II_II_q47_a6 M hB).2.2.2.2.1 .res2 hM

theorem MUT_BijectiveDisputatioA6_counterfeit_sat :
    ∃ (M_counter : II_II_Q47_Q49_DePrudentiaState EntitasUniversi),
      MUT_BijectiveDisputatioA6 M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q47_Q49_DePrudentiaState EntitasUniversi :=
    { baseState with
      disputatioA6Map := fun r =>
        match r with
        | .res1 => (.obj1, .refutedPremise)
        | .res2 => (.obj2, .refutedPremise) }
  have hM : MUT_BijectiveDisputatioA6 M_counter := rfl
  exact ⟨M_counter, hM, fun hB => MUT_BijectiveDisputatioA6_refuted M_counter hB hM⟩

/-! ### Mutant 4: `II-II.q47.a9` Objection (Disordered Anxiety Belongs to Prudence) -/

def OBJ_Q47_A9_AnxietasPertinetAdPrudentiam {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) : Prop :=
  ∀ x, M.estSollicitudo.secundumQuid .quoadSollicitudinemInordinatam x → M.pertinetAdPrudentiam x

theorem OBJ_Q47_A9_AnxietasPertinetAdPrudentiam_refuted {U : Type} :
    ∀ (M : II_II_Q47_Q49_DePrudentiaState U), RespondeoBody M →
      ¬ OBJ_Q47_A9_AnxietasPertinetAdPrudentiam M := by
  intro M hB hM
  rcases (thm_II_II_q47_a9 M hB).2.1 with ⟨x, hInord, hNotPert, _⟩
  exact hNotPert (hM x hInord)

theorem OBJ_Q47_A9_AnxietasPertinetAdPrudentiam_counterfeit_sat :
    ∃ (M_counter : II_II_Q47_Q49_DePrudentiaState EntitasUniversi),
      OBJ_Q47_A9_AnxietasPertinetAdPrudentiam M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q47_Q49_DePrudentiaState EntitasUniversi :=
    { baseState with pertinetAdPrudentiam := fun _ => petrusViator.statusViae = .inVia }
  have hM : OBJ_Q47_A9_AnxietasPertinetAdPrudentiam M_counter := fun _ _ => rfl
  exact ⟨M_counter, hM, fun hB => OBJ_Q47_A9_AnxietasPertinetAdPrudentiam_refuted M_counter hB hM⟩

/-! ### Mutant 5: `II-II.q47.a16` Objection (Forgetfulness Destroys Prudence *Per Se*) -/

def OBJ_Q47_A16_PerditurPerSePerOblivionem {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) : Prop :=
  ∃ p c, M.estPrudentia p ∧ M.habetOblivionem c ∧ M.perditurPer .perSe p c

theorem OBJ_Q47_A16_PerditurPerSePerOblivionem_refuted {U : Type} :
    ∀ (M : II_II_Q47_Q49_DePrudentiaState U), RespondeoBody M →
      ¬ OBJ_Q47_A16_PerditurPerSePerOblivionem M := by
  intro M hB ⟨p, c, hp, hObl, hPerd⟩
  exact (((thm_II_II_q47_a16 M hB).1 p hp).2.1 c hObl).1 hPerd

theorem OBJ_Q47_A16_PerditurPerSePerOblivionem_counterfeit_sat :
    ∃ (M_counter : II_II_Q47_Q49_DePrudentiaState EntitasUniversi),
      OBJ_Q47_A16_PerditurPerSePerOblivionem M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q47_Q49_DePrudentiaState EntitasUniversi :=
    { baseState with perditurPer := fun m _ _ => m = .perSe }
  have hM : OBJ_Q47_A16_PerditurPerSePerOblivionem M_counter :=
    ⟨.habitusQualitasInhaerens, .corpusNaturaleLapideum, rfl, rfl, rfl⟩
  exact ⟨M_counter, hM, fun hB => OBJ_Q47_A16_PerditurPerSePerOblivionem_refuted M_counter hB hM⟩

/-! ### Mutant 6: `II-II.q48.a1` Modal Collapse (Tripartite Division as Absolute Necessity) -/

def MUT_AssignatioTripartitaNecessaria {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) : Prop :=
  M.ordoModalis.necessariumAbsolute
    ((∀ i, M.assignatioIntegralis i) ∧ (∀ s, M.assignatioSubiectiva s) ∧ (∀ q, M.assignatioPotentialis q))

theorem MUT_AssignatioTripartitaNecessaria_refuted {U : Type} :
    ∀ (M : II_II_Q47_Q49_DePrudentiaState U), RespondeoBody M →
      ¬ MUT_AssignatioTripartitaNecessaria M := by
  intro M hB hM
  exact (thm_II_II_q48_a1 M hB).2.2.2.2.2.1 hM

theorem MUT_AssignatioTripartitaNecessaria_counterfeit_sat :
    ∃ (M_counter : II_II_Q47_Q49_DePrudentiaState EntitasUniversi),
      MUT_AssignatioTripartitaNecessaria M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q47_Q49_DePrudentiaState EntitasUniversi :=
    { baseState with ordoModalis := collapsedOrdoModalis }
  have hAgents : Ω₀.agents.length > 1 := by decide
  have hM : MUT_AssignatioTripartitaNecessaria M_counter :=
    ⟨fun _ => rfl, fun _ => hAgents, fun _ => rfl⟩
  exact ⟨M_counter, hM, fun hB => MUT_AssignatioTripartitaNecessaria_refuted M_counter hB hM⟩

end FormalSumma.Mutants.II_II_Q47_Q49_DePrudentiaMutants
