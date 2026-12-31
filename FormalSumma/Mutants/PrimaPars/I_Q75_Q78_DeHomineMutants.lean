import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q75_Q78_DeHomine

/-!
@provenance st_id="I.q75.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "ActusPrimus", "FormaSubstantialis", "MateriaSignata", "Essentia", "Esse", "Accidens", "Virtus", "PerSe", "PerAccidens", "Intentio", "AnimaSeparata", "Habitus"]
@english_summary "Wave 5B.1 D3_FIRST_ORDER_DEEP structural mutant suite for ST I, qq. 75-78 (I_Q75_Q78_DeHomine), grounded directly in Ω₀ (omega0Ontologia, omega0OrdoModalis, petrusViator, paulusViator, animalIrrationaleBrutum, corpusNaturaleLapideum) with zero *Model import and zero single bare-Prop flips. All 10 dual-proven mutants construct genuine structural countermodels overriding OntologiaPrima, QualifiedPred, DistinctioReEtRatione, HabitusCorridorSpec, domain predicates/functions, and Option Disputatio maps."
-/

namespace FormalSumma.Mutants.I_Q75_Q78_DeHomineMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q75_Q78_DeHomine
open FormalSumma.Adjudicated.I_Q75_Q78_DeHomine

/-- Self-contained `Ω₀`-grounded carrier for structural countermodels (zero `*Model` import). -/
inductive MutantEntity where
  | base (e : EntitasUniversi)
  | anima (state : RationalAgentState)
  | corpus (state : RationalAgentState)
  | potentiaGen (g : GenusPotentiae)
  | potentiaCorr (f : FacultasCorridor)
  deriving DecidableEq, Repr

private def mutantOntologia : OntologiaPrima MutantEntity where
  gradus := fun x =>
    match x with
    | .base e => omega0Ontologia.gradus e
    | .anima _ => GradusEntis.substantiaCompositaRationalis
    | .corpus _ => GradusEntis.substantiaCompositaRationalis
    | .potentiaGen _ | .potentiaCorr _ => GradusEntis.accidensInhaerens
  esseIdemCumEssentia := fun x =>
    match x with
    | .base e => omega0Ontologia.esseIdemCumEssentia e
    | _ => False
  habetPotentiamPass := fun x =>
    match x with
    | .base e => omega0Ontologia.habetPotentiamPass e
    | _ => True
  materiaPrima := fun x =>
    match x with
    | .base e => omega0Ontologia.materiaPrima e
    | .corpus _ => True
    | _ => False
  formaSubstantialis := fun x =>
    match x with
    | .base e => omega0Ontologia.formaSubstantialis e
    | .anima _ => True
    | _ => False
  aptitudoAdSubiectum := fun x =>
    match x with
    | .base e => omega0Ontologia.aptitudoAdSubiectum e
    | .potentiaGen _ | .potentiaCorr _ => True
    | _ => False
  inhaerentiaActualis := fun x =>
    match x with
    | .base e => omega0Ontologia.inhaerentiaActualis e
    | .potentiaGen _ | .potentiaCorr _ => True
    | _ => False
  actusPurus_simplicitas := by
    intro x hx
    cases x with
    | base e => exact omega0Ontologia.actusPurus_simplicitas e hx
    | anima _ | corpus _ | potentiaGen _ | potentiaCorr _ => cases hx
  accidens_aptitudo := by
    intro x hx
    cases x with
    | base e => exact omega0Ontologia.accidens_aptitudo e hx
    | potentiaGen _ | potentiaCorr _ => trivial
    | anima _ | corpus _ =>
      cases hx with
      | inl h => cases h
      | inr h => cases h
  inhaerens_actualis := by
    intro x hx
    cases x with
    | base e => exact omega0Ontologia.inhaerens_actualis e hx
    | potentiaGen _ | potentiaCorr _ => trivial
    | anima _ | corpus _ => cases hx
  species_sine_subiecto := by
    intro x hx
    cases x with
    | base e => exact omega0Ontologia.species_sine_subiecto e hx
    | anima _ | corpus _ | potentiaGen _ | potentiaCorr _ => cases hx

/-- Structural universal-hylomorphism `OntologiaPrima` assigning `materiaPrima` to `.anima _`. -/
private def avicebronOntologia : OntologiaPrima MutantEntity where
  gradus := mutantOntologia.gradus
  esseIdemCumEssentia := mutantOntologia.esseIdemCumEssentia
  habetPotentiamPass := mutantOntologia.habetPotentiamPass
  materiaPrima := fun x =>
    match x with
    | .anima _ => True
    | _ => mutantOntologia.materiaPrima x
  formaSubstantialis := mutantOntologia.formaSubstantialis
  aptitudoAdSubiectum := mutantOntologia.aptitudoAdSubiectum
  inhaerentiaActualis := mutantOntologia.inhaerentiaActualis
  actusPurus_simplicitas := by
    intro x hx
    cases x with
    | base e => exact omega0Ontologia.actusPurus_simplicitas e hx
    | anima _ | corpus _ | potentiaGen _ | potentiaCorr _ => cases hx
  accidens_aptitudo := mutantOntologia.accidens_aptitudo
  inhaerens_actualis := mutantOntologia.inhaerens_actualis
  species_sine_subiecto := mutantOntologia.species_sine_subiecto

private def baseSubiectum : MutantEntity → SubiectumPotentiae
  | .potentiaGen .intellectivum
  | .potentiaCorr .intellectusSpeculativus
  | .potentiaCorr .ratioPractica
  | .potentiaCorr .voluntas => .animaSola
  | _ => .compositumAnimaEtCorpus

private def baseState : I_Q75_Q78_DeHomineState MutantEntity where
  ip := defaultIP
  onto := mutantOntologia
  modalis := omega0OrdoModalis
  distinctioAnimae := { idemRe := fun a b => a = b, differensRatione := fun a b => a ≠ b }
  qualificatioAnimae := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      match r, x with
      | .secundumCorpusVivum, .corpus _ => True
      | .quoadContactumVirtutis, .anima _ => True
      | .quoadSubsistentiam, .anima _ => True
      | .quoadPraeparationemMateriae, .corpus _ => True
      | .secundumEssentiam, .anima _ => True
      | .secundumPerfectionem, .anima _ => True
      | .secundumObiectumFormale, .potentiaGen .intellectivum => True
      | _, _ => False
  }
  notitiaQuidditatisAnimae := fun s =>
    match s with
    | .intellectivaHumana => { quoadSe := True, quoadNos := False }
    | _ => { quoadSe := True, quoadNos := True }
  numObjections   := canonNumObjections
  numSedContra    := canonNumSedContra
  numResponsiones := canonNumResponsiones
  disputatioEdge  := canonDisputatioEdge
  directRespondeo := canonDirectRespondeo
  deus                 := .base .deusActusPurus
  angelus              := .base .angelusMichael
  homo                 := .base (.homo petrusViator)
  homoAlter            := .base (.homo paulusViator)
  animaHumana          := .anima petrusViator
  animaHumanaAltera    := .anima paulusViator
  animaBruta           := .base .animalIrrationaleBrutum
  corpusHumanum        := .corpus petrusViator
  corpusHumanumAlterum := .corpus paulusViator
  corpusLapideum       := .base .corpusNaturaleLapideum
  accidensDispositio   := .base .albedoInhaerens
  potentiaGeneris      := .potentiaGen
  potentiaCorridor     := .potentiaCorr
  speciesAnimae := fun x =>
    match x with
    | .anima _ => some .intellectivaHumana
    | .base .animalIrrationaleBrutum => some .sensitivaBruta
    | _ => none
  principiumVitaePrimum := fun x =>
    match x with
    | .anima _ | .base .animalIrrationaleBrutum => True
    | _ => False
  estActusPrimusCorporis := fun a c =>
    match a, c with
    | .anima s1, .corpus s2 => s1 = s2
    | _, _ => False
  estCorpusDimensivum := fun x =>
    match x with
    | .corpus _ | .base .corpusNaturaleLapideum => True
    | _ => False
  operaturPerSeSineOrgano := fun x =>
    match x with
    | .anima _ => True
    | _ => False
  indigetOrganoCorporeoInOperando := fun x =>
    match x with
    | .base .animalIrrationaleBrutum => True
    | _ => False
  subsistensPerSe := fun x =>
    match x with
    | .anima _ | .base (.homo _) => True
    | _ => False
  habetEssePerSe := fun x =>
    match x with
    | .anima _ | .base (.homo _) => True
    | _ => False
  compositumExAnimaEtCorpore := fun h a c =>
    match h, a, c with
    | .base (.homo s1), .anima s2, .corpus s3 => s1 = s2 ∧ s2 = s3
    | _, _, _ => False
  sentitUtSuppositum := fun x =>
    match x with
    | .base (.homo _) => True
    | _ => False
  recipitFormasImmaterialiter := fun x =>
    match x with
    | .anima _ => True
    | _ => False
  habetContrariumFormale := fun _ => False
  corruptibilisSecundum := fun m x =>
    match m, x with
    | .perAccidens, .base .animalIrrationaleBrutum => True
    | _, _ => False
  unibilisCorporiNaturaliter := fun x =>
    match x with
    | .anima _ => True
    | _ => False
  formaSubstantialisCorporis := fun a c =>
    match a, c with
    | .anima s1, .corpus s2 => s1 = s2
    | _, _ => False
  intelligitPerAnimam := fun h a =>
    match h, a with
    | .base (.homo s1), .anima s2 => s1 = s2
    | _, _ => False
  individuataPerMateriamSignatam := fun a c =>
    match a, c with
    | .anima s1, .corpus s2 => s1 = s2
    | _, _ => False
  continetVirtualiterGradum := fun x g =>
    match x, g with
    | .anima _, .sensitivaBruta | .anima _, .vegetativa => True
    | _, _ => False
  aliaFormaSubstantialisPraeter := fun _ _ => False
  datEsseSimpliciterComposito := fun a h =>
    match a, h with
    | .anima s1, .base (.homo s2) => s1 = s2
    | _, _ => False
  temperamentumCorporisOptimum := fun _ => True
  proportioAdTactumEtIntellectum := fun _ => True
  unitaMedianteAlioCorpore := fun _ _ _ => False
  unitaMedianteAccidenteInEsse := fun _ _ _ => False
  dispositioPraeceditInGeneratione := fun _ _ => True
  potentiaFluitAbAnima := fun _ _ m => m = .resultantiaNaturalis
  adBeatitudinemRequiritPotentiam := fun h p =>
    match h, p with
    | .base (.homo _), .potentiaGen .intellectivum => True
    | .base (.homo _), .potentiaGen .appetitivum => True
    | _, _ => False
  ratioFormalisPotentiae := fun p =>
    match p with
    | .potentiaGen .intellectivum => ⟨"verum"⟩
    | .potentiaGen .appetitivum => ⟨"bonum"⟩
    | _ => ⟨"sensibile"⟩
  priorInOrdine := fun _ _ _ => True
  oriturSecundumNaturamEx := fun _ _ => True
  subiectumPotentiae := baseSubiectum
  permanentiaIn := fun st p =>
    match st with
    | .coniunctaCorpori => .actualiter
    | .animaSeparata =>
        match baseSubiectum p with
        | .animaSola => .actualiter
        | .compositumAnimaEtCorpus => .virtualiterInRadice
  habitusCorridorFacultatis := fun f x =>
    { subiectum := x
      facultas := f
      ratioFormalis := ⟨"ratioHabitus"⟩
      origo := .acquisitusPerActus
      medium := .mediumRationis
      habetCaritatem := false
      habetPrudentiam := false }
  genusPotentiaeOf := fun p =>
    match p with
    | .potentiaGen g => some g
    | _ => none
  habetPartemVegetativam := fun _ _ => True
  finisVegetativae := fun v =>
    match v with
    | .nutritiva => .conservatioEssendi
    | .augmentativa => .acquisitioQuantitatis
    | .generativa => .communicatioSpeciei
  superiorVegetativa := fun _ _ => True
  habetSensumExteriorem := fun _ _ => True
  immutatioOrgani := fun s =>
    match s with
    | .visus => .tantumSpiritualis
    | .auditus | .olfactus => .spiritualisCumNaturaliMedii
    | .gustus => .spiritualisCumNaturaliOrgani
    | .tactus => .naturalisImmutatioDuplex
  obiectumSensusDistinctum := fun s =>
    match s with
    | .visus => ⟨"color"⟩
    | .auditus => ⟨"sonus"⟩
    | .olfactus => ⟨"odor"⟩
    | .gustus => ⟨"sapor"⟩
    | .tactus => ⟨"tangibile"⟩
  habetSensumInteriorem := fun _ _ => True
  contentumSensibile := fun s =>
    match s with
    | .sensusCommunis | .phantasiaImaginatio => .formaSensata
    | .aestimativaCogitativa | .memorativa => .intentioInsensata
  functioSensitiva := fun s =>
    match s with
    | .sensusCommunis | .aestimativaCogitativa => .receptio
    | .phantasiaImaginatio | .memorativa => .retentio

/-! ### 1. `OBJ_q75a1_animaEstCorpus` (Corporealist Soul Thesis, `ST I, q. 75, a. 1`) -/

def OBJ_q75a1_animaEstCorpus {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  M.estCorpusDimensivum M.animaHumana ∧
  M.qualificatioAnimae.simpliciter M.animaHumana ∧
  M.qualificatioAnimae.secundumQuid .quoadContactumQuantitatis M.animaHumana

theorem OBJ_q75a1_animaEstCorpus_refuted :
    ∀ {U : Type} (M : I_Q75_Q78_DeHomineState U), RespondeoBody M → ¬ OBJ_q75a1_animaEstCorpus M := by
  intro U M hB hM
  exact (thm_I_q75_a1 M hB).2.2.2.2.1 hM.1

theorem OBJ_q75a1_animaEstCorpus_counterfeit_sat :
    ∃ M_counter : I_Q75_Q78_DeHomineState MutantEntity,
      OBJ_q75a1_animaEstCorpus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState MutantEntity := { baseState with
    estCorpusDimensivum := fun x =>
      match x with
      | .anima _ | .corpus _ => True
      | _ => False
    qualificatioAnimae := {
      simpliciter := fun x =>
        match x with
        | .anima _ => True
        | _ => False
      secundumQuid := fun r x => r = .quoadContactumQuantitatis ∧ x = .anima petrusViator
    }
  }
  have hSat : OBJ_q75a1_animaEstCorpus M_counter := ⟨trivial, trivial, ⟨rfl, rfl⟩⟩
  exact ⟨M_counter, hSat, fun hB => OBJ_q75a1_animaEstCorpus_refuted M_counter hB hSat⟩

/-! ### 2. `MUT_q75a3_animaBrutaSubsistens` (Subsistent Brute-Animal Soul, `ST I, q. 75, a. 3 & a. 6`) -/

def MUT_q75a3_animaBrutaSubsistens {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  M.operaturPerSeSineOrgano M.animaBruta ∧
  M.subsistensPerSe M.animaBruta ∧
  ¬ M.corruptibilisSecundum .perAccidens M.animaBruta

theorem MUT_q75a3_animaBrutaSubsistens_refuted :
    ∀ {U : Type} (M : I_Q75_Q78_DeHomineState U), RespondeoBody M → ¬ MUT_q75a3_animaBrutaSubsistens M := by
  intro U M hB hM
  exact (thm_I_q75_a3 M hB).2.2.2.1 hM.1

theorem MUT_q75a3_animaBrutaSubsistens_counterfeit_sat :
    ∃ M_counter : I_Q75_Q78_DeHomineState MutantEntity,
      MUT_q75a3_animaBrutaSubsistens M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState MutantEntity := { baseState with
    operaturPerSeSineOrgano := fun x =>
      match x with
      | .anima _ | .base .animalIrrationaleBrutum => True
      | _ => False
    subsistensPerSe := fun x =>
      match x with
      | .anima _ | .base .animalIrrationaleBrutum => True
      | _ => False
    corruptibilisSecundum := fun _ _ => False
  }
  have hSat : MUT_q75a3_animaBrutaSubsistens M_counter := ⟨trivial, trivial, id⟩
  exact ⟨M_counter, hSat, fun hB => MUT_q75a3_animaBrutaSubsistens_refuted M_counter hB hSat⟩

/-! ### 3. `MUT_plato_animaEstHomo` (Platonic Soul-Man Identity, `ST I, q. 75, a. 4`) -/

def MUT_plato_animaEstHomo {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  M.animaHumana = M.homo ∧ M.sentitUtSuppositum M.animaHumana

theorem MUT_plato_animaEstHomo_refuted :
    ∀ {U : Type} (M : I_Q75_Q78_DeHomineState U), RespondeoBody M → ¬ MUT_plato_animaEstHomo M := by
  intro U M hB hM
  exact (thm_I_q75_a4 M hB).1 hM.1

theorem MUT_plato_animaEstHomo_counterfeit_sat :
    ∃ M_counter : I_Q75_Q78_DeHomineState MutantEntity,
      MUT_plato_animaEstHomo M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState MutantEntity := { baseState with
    homo := .anima petrusViator
    sentitUtSuppositum := fun x => x = .anima petrusViator
  }
  have hSat : MUT_plato_animaEstHomo M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hSat, fun hB => MUT_plato_animaEstHomo_refuted M_counter hB hSat⟩

/-! ### 4. `MUT_avicebron_universalHylomorphism` (Matter-Form Composition in Soul, `ST I, q. 75, a. 5`) -/

def MUT_avicebron_universalHylomorphism {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  M.onto.materiaPrima M.animaHumana ∧ ¬ M.recipitFormasImmaterialiter M.animaHumana

theorem MUT_avicebron_universalHylomorphism_refuted :
    ∀ {U : Type} (M : I_Q75_Q78_DeHomineState U), RespondeoBody M → ¬ MUT_avicebron_universalHylomorphism M := by
  intro U M hB hM
  exact (thm_I_q75_a5 M hB).2.2.1 hM.1

theorem MUT_avicebron_universalHylomorphism_counterfeit_sat :
    ∃ M_counter : I_Q75_Q78_DeHomineState MutantEntity,
      MUT_avicebron_universalHylomorphism M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState MutantEntity := { baseState with
    onto := avicebronOntologia
    recipitFormasImmaterialiter := fun _ => False
  }
  have hSat : MUT_avicebron_universalHylomorphism M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hSat, fun hB => MUT_avicebron_universalHylomorphism_refuted M_counter hB hSat⟩

/-! ### 5. `MUT_mortalism_corruptibilis` (Mortalist Soul Thesis, `ST I, q. 75, a. 6`) -/

def MUT_mortalism_corruptibilis {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  M.corruptibilisSecundum .perSe M.animaHumana ∧ M.corruptibilisSecundum .perAccidens M.animaHumana

theorem MUT_mortalism_corruptibilis_refuted :
    ∀ {U : Type} (M : I_Q75_Q78_DeHomineState U), RespondeoBody M → ¬ MUT_mortalism_corruptibilis M := by
  intro U M hB hM
  exact (thm_I_q75_a6 M hB).2.2.2.1 hM.1

theorem MUT_mortalism_corruptibilis_counterfeit_sat :
    ∃ M_counter : I_Q75_Q78_DeHomineState MutantEntity,
      MUT_mortalism_corruptibilis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState MutantEntity := { baseState with
    corruptibilisSecundum := fun _ x =>
      match x with
      | .anima _ | .base .animalIrrationaleBrutum => True
      | _ => False
  }
  have hSat : MUT_mortalism_corruptibilis M_counter := ⟨trivial, trivial⟩
  exact ⟨M_counter, hSat, fun hB => MUT_mortalism_corruptibilis_refuted M_counter hB hSat⟩

/-! ### 6. `MUT_averroes_monopsychism` (Averroistic Numerical Unity of Intellect, `ST I, q. 76, a. 2`) -/

def MUT_averroes_monopsychism {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  M.animaHumana = M.animaHumanaAltera ∧
  M.individuataPerMateriamSignatam M.animaHumana M.corpusHumanumAlterum

theorem MUT_averroes_monopsychism_refuted :
    ∀ {U : Type} (M : I_Q75_Q78_DeHomineState U), RespondeoBody M → ¬ MUT_averroes_monopsychism M := by
  intro U M hB hM
  exact (thm_I_q76_a2 M hB).2.2.2.2.1 hM.1

theorem MUT_averroes_monopsychism_counterfeit_sat :
    ∃ M_counter : I_Q75_Q78_DeHomineState MutantEntity,
      MUT_averroes_monopsychism M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState MutantEntity := { baseState with
    animaHumanaAltera := .anima petrusViator
    individuataPerMateriamSignatam := fun a c =>
      match a, c with
      | .anima _, .corpus _ => True
      | _, _ => False
  }
  have hSat : MUT_averroes_monopsychism M_counter := ⟨rfl, trivial⟩
  exact ⟨M_counter, hSat, fun hB => MUT_averroes_monopsychism_refuted M_counter hB hSat⟩

/-! ### 7. `MUT_pluralitas_formarum` (Plurality of Substantial Forms, `ST I, q. 76, a. 4`) -/

def MUT_pluralitas_formarum {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  ∃ f : U, f ≠ M.animaHumana ∧ M.aliaFormaSubstantialisPraeter f M.homo

theorem MUT_pluralitas_formarum_refuted :
    ∀ {U : Type} (M : I_Q75_Q78_DeHomineState U), RespondeoBody M → ¬ MUT_pluralitas_formarum M := by
  intro U M hB ⟨f, _, hf⟩
  exact (thm_I_q76_a4 M hB).1 f hf

theorem MUT_pluralitas_formarum_counterfeit_sat :
    ∃ M_counter : I_Q75_Q78_DeHomineState MutantEntity,
      MUT_pluralitas_formarum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState MutantEntity := { baseState with
    aliaFormaSubstantialisPraeter := fun f h =>
      f = .corpus petrusViator ∧ h = .base (.homo petrusViator)
  }
  have hSat : MUT_pluralitas_formarum M_counter :=
    ⟨.corpus petrusViator, by decide, ⟨rfl, rfl⟩⟩
  exact ⟨M_counter, hSat, fun hB => MUT_pluralitas_formarum_refuted M_counter hB hSat⟩

/-! ### 8. `OBJ_q76a6_a7_unitaPerMedium` (Mediated Corporeal & Accidental Union, `ST I, q. 76, aa. 6-7` LA) -/

def OBJ_q76a6_a7_unitaPerMedium {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  M.unitaMedianteAlioCorpore M.animaHumana M.corpusLapideum M.corpusHumanum ∧
  M.unitaMedianteAccidenteInEsse M.animaHumana M.accidensDispositio M.corpusHumanum

theorem OBJ_q76a6_a7_unitaPerMedium_refuted :
    ∀ {U : Type} (M : I_Q75_Q78_DeHomineState U), RespondeoBody M → ¬ OBJ_q76a6_a7_unitaPerMedium M := by
  intro U M hB hM
  exact (thm_I_q76_a6 M hB).1 M.corpusLapideum hM.1

theorem OBJ_q76a6_a7_unitaPerMedium_counterfeit_sat :
    ∃ M_counter : I_Q75_Q78_DeHomineState MutantEntity,
      OBJ_q76a6_a7_unitaPerMedium M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState MutantEntity := { baseState with
    unitaMedianteAlioCorpore := fun a m c =>
      a = .anima petrusViator ∧ m = .base .corpusNaturaleLapideum ∧ c = .corpus petrusViator
    unitaMedianteAccidenteInEsse := fun a acc c =>
      a = .anima petrusViator ∧ acc = .base .albedoInhaerens ∧ c = .corpus petrusViator
  }
  have hSat : OBJ_q76a6_a7_unitaPerMedium M_counter := ⟨⟨rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl⟩⟩
  exact ⟨M_counter, hSat, fun hB => OBJ_q76a6_a7_unitaPerMedium_refuted M_counter hB hSat⟩

/-! ### 9. `MUT_q77a1_a8_essentiaPotentiaEtCorridorSubiectum` (`ST I, q. 77, aa. 1, 5, 8`) -/

def MUT_q77a1_a8_essentiaPotentiaEtCorridorSubiectum {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  M.distinctioAnimae.idemRe M.animaHumana (M.potentiaGeneris .intellectivum) ∧
  M.subiectumPotentiae (M.potentiaCorridor .irascibilis) = .animaSola ∧
  M.permanentiaIn .animaSeparata (M.potentiaCorridor .irascibilis) = .actualiter

theorem MUT_q77a1_a8_essentiaPotentiaEtCorridorSubiectum_refuted :
    ∀ {U : Type} (M : I_Q75_Q78_DeHomineState U), RespondeoBody M →
      ¬ MUT_q77a1_a8_essentiaPotentiaEtCorridorSubiectum M := by
  intro U M hB hM
  exact ((thm_I_q77_a1 M hB).1 .intellectivum).1 hM.1

theorem MUT_q77a1_a8_essentiaPotentiaEtCorridorSubiectum_counterfeit_sat :
    ∃ M_counter : I_Q75_Q78_DeHomineState MutantEntity,
      MUT_q77a1_a8_essentiaPotentiaEtCorridorSubiectum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState MutantEntity := { baseState with
    distinctioAnimae := { idemRe := fun _ _ => True, differensRatione := fun _ _ => False }
    subiectumPotentiae := fun _ => .animaSola
    permanentiaIn := fun _ _ => .actualiter
  }
  have hSat : MUT_q77a1_a8_essentiaPotentiaEtCorridorSubiectum M_counter := ⟨trivial, rfl, rfl⟩
  exact ⟨M_counter, hSat,
    fun hB => MUT_q77a1_a8_essentiaPotentiaEtCorridorSubiectum_refuted M_counter hB hSat⟩

/-! ### 10. `OBJ_q76a1_q78a3_nonBijectiveEtImmutatioCollapse` (`ST I, q. 76, a. 1` & `q. 78, a. 3`) -/

def OBJ_q76a1_q78a3_nonBijectiveEtImmutatioCollapse {U : Type} (M : I_Q75_Q78_DeHomineState U) : Prop :=
  M.disputatioEdge .I_q76_a1 2 2 = some .refutedPremise ∧
  M.immutatioOrgani .tactus = .tantumSpiritualis

theorem OBJ_q76a1_q78a3_nonBijectiveEtImmutatioCollapse_refuted :
    ∀ {U : Type} (M : I_Q75_Q78_DeHomineState U), RespondeoBody M →
      ¬ OBJ_q76a1_q78a3_nonBijectiveEtImmutatioCollapse M := by
  intro U M hB hM
  have hNone := (thm_I_q76_a1 M hB).2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have hEq := hNone.symm.trans hM.1
  cases hEq

theorem OBJ_q76a1_q78a3_nonBijectiveEtImmutatioCollapse_counterfeit_sat :
    ∃ M_counter : I_Q75_Q78_DeHomineState MutantEntity,
      OBJ_q76a1_q78a3_nonBijectiveEtImmutatioCollapse M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState MutantEntity := { baseState with
    disputatioEdge := fun a r o =>
      if a == .I_q76_a1 && r == 2 && o == 2 then some .refutedPremise
      else canonDisputatioEdge a r o
    immutatioOrgani := fun _ => .tantumSpiritualis
  }
  have hSat : OBJ_q76a1_q78a3_nonBijectiveEtImmutatioCollapse M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hSat,
    fun hB => OBJ_q76a1_q78a3_nonBijectiveEtImmutatioCollapse_refuted M_counter hB hSat⟩

end FormalSumma.Mutants.I_Q75_Q78_DeHomineMutants
