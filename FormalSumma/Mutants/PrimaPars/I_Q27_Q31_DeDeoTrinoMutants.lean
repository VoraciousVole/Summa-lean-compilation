import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q27_Q31_DeDeoTrino

/-!
@provenance st_id="I.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["ProcessioDivina", "GeneratioDivina", "Spiratio", "RelatioRealis", "RelatioSubsistens", "RelatioOppositionis", "Paternitas", "Filiatio", "EssentiaDivina", "PersonaDivina", "Persona", "Hypostasis", "Suppositum", "Substantia", "Natura", "Ratio", "Accidens", "Simpliciter"]
@english_summary "Independent adversarial objection and historical heresy mutants for ST I, qq. 27-31 (I_Q27_Q31_DeDeoTrino), proving both refutation under RespondeoBody and counterfeit satisfiability without importing the model file."
-/

namespace FormalSumma.Mutants.I_Q27_Q31_DeDeoTrinoMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q27_Q31_DeDeoTrino
open FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino

/-- Local carrier for surgical single-field counterfeit witnesses (independent of any model file). -/
private inductive CounterEntitas where
  | universi (e : EntitasUniversi)
  | relatioDivina (r : RelatioRealis)
  | personaDivina (p : PersonaDivina)
  deriving DecidableEq, Repr

/-- Local `OntologiaPrima` delegating `universi` entities to `omega0Ontologia`. -/
private def counterOntologia : OntologiaPrima CounterEntitas where
  gradus
    | .universi e      => omega0Ontologia.gradus e
    | .relatioDivina _ => GradusEntis.actusPurusDeus
    | .personaDivina _ => GradusEntis.actusPurusDeus
  esseIdemCumEssentia
    | .universi e      => omega0Ontologia.esseIdemCumEssentia e
    | .relatioDivina _ => True
    | .personaDivina _ => True
  habetPotentiamPass
    | .universi e      => omega0Ontologia.habetPotentiamPass e
    | .relatioDivina _ => False
    | .personaDivina _ => False
  materiaPrima
    | .universi e      => omega0Ontologia.materiaPrima e
    | .relatioDivina _ => False
    | .personaDivina _ => False
  formaSubstantialis
    | .universi e      => omega0Ontologia.formaSubstantialis e
    | .relatioDivina _ => False
    | .personaDivina _ => False
  aptitudoAdSubiectum
    | .universi e      => omega0Ontologia.aptitudoAdSubiectum e
    | .relatioDivina _ => False
    | .personaDivina _ => False
  inhaerentiaActualis
    | .universi e      => omega0Ontologia.inhaerentiaActualis e
    | .relatioDivina _ => False
    | .personaDivina _ => False
  actusPurus_simplicitas := by
    intro x hx
    cases x with
    | universi e      => exact omega0Ontologia.actusPurus_simplicitas e hx
    | relatioDivina _ => exact ⟨trivial, id, id⟩
    | personaDivina _ => exact ⟨trivial, id, id⟩
  accidens_aptitudo := by
    intro x hx
    cases x with
    | universi e      => exact omega0Ontologia.accidens_aptitudo e hx
    | relatioDivina _ => cases hx with
      | inl h => cases h
      | inr h => cases h
    | personaDivina _ => cases hx with
      | inl h => cases h
      | inr h => cases h
  inhaerens_actualis := by
    intro x hx
    cases x with
    | universi e      => exact omega0Ontologia.inhaerens_actualis e hx
    | relatioDivina _ => cases hx
    | personaDivina _ => cases hx
  species_sine_subiecto := by
    intro x hx
    cases x with
    | universi e      => exact omega0Ontologia.species_sine_subiecto e hx
    | relatioDivina _ => cases hx
    | personaDivina _ => cases hx

private def counterModalitas : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun _ => False
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => False.elim h
  conv_impl_poss            := fun _ h => h

private def counterSystema : SystemaTrinitarium (Essentia CounterEntitas) where
  essentiaUnica    := ⟨.universi .deusActusPurus⟩
  essentiaPersonae := fun _ => ⟨.universi .deusActusPurus⟩
  idemReCumEssentia := fun _ => rfl
  relatioConstitutiva
    | .pater           => .paternitas
    | .filius          => .filiatio
    | .spiritusSanctus => .spiratioPassiva
  distinctioOppositione := by
    intro p q hpq
    cases p <;> cases q <;> first | exact absurd rfl hpq | decide

private def counterDistEssentiaRel : DistinctioReEtRatione CounterEntitas where
  idemRe x y :=
    match x, y with
    | .universi .deusActusPurus, .universi .deusActusPurus => True
    | .relatioDivina _, .universi .deusActusPurus          => True
    | .personaDivina _, .universi .deusActusPurus          => True
    | .relatioDivina r1, .relatioDivina r2                 => relatioOppositionis r1 r2 = false
    | .personaDivina p1, .personaDivina p2                 => p1 = p2
    | _, _                                                 => False
  differensRatione x y := x ≠ y

private def counterDistMetaTermini : DistinctioReEtRatione TerminusPersonalisMeta where
  idemRe           := fun _ _ => True
  differensRatione := fun t1 t2 => t1 ≠ t2

private def counterSubstantia : CounterEntitas → Prop
  | .universi .albedoInhaerens                => False
  | .universi .speciesEucharisticaSineSubiecto => False
  | _                                         => True

private def counterRationis : CounterEntitas → Prop
  | .universi .deusActusPurus => True
  | .universi .angelusMichael => True
  | .universi (.homo _)       => True
  | .relatioDivina _          => True
  | .personaDivina _          => True
  | _                         => False

private def counterAccidens : CounterEntitas → Prop
  | .universi .albedoInhaerens                => True
  | .universi .speciesEucharisticaSineSubiecto => True
  | _                                         => False

/-- Baseline record mutated one field at a time to produce counterfeit witnesses. -/
private def counterfeitBase : FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.I_Q27_Q31_DeDeoTrinoState where
  ip                        := defaultIP
  U                         := CounterEntitas
  ontologia                 := counterOntologia
  modalitas                 := counterModalitas
  trinitas                  := counterSystema
  esseDivinum               := ⟨.universi .deusActusPurus⟩
  quidditasDivina           := ⟨.universi .deusActusPurus⟩
  naturaDivina              := ⟨.universi .deusActusPurus⟩
  suppositumPersonae        := fun p => ⟨.personaDivina p⟩
  distEssentiaRel           := counterDistEssentiaRel
  distMetaTermini           := counterDistMetaTermini
  essentiaObj               := .universi .deusActusPurus
  relatioObj                := fun r => .relatioDivina r
  personaObj                := fun p => .personaDivina p
  estAccidensInhaer         := counterAccidens
  estSubsistensPerSe        := counterSubstantia
  estIncommunicabile        := counterSubstantia
  estNaturaeRationis        := counterRationis
  ratioNomen                := fun _ => ⟨"ratio"⟩
  hasDisputatioEdge         := fun a e => e ∈ (disputatioOf a).edges
  hasDirectRespNode         := fun a n => n ∈ (disputatioOf a).directResp
  disputatioCounts          := fun a => ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)
  graph_I_q28_a4            := disputatio_I_q28_a4
  graph_I_q29_a2            := disputatio_I_q29_a2
  graph_I_q31_a4            := disputatio_I_q31_a4
  processioValida           := fun _ m => m = .adIntraImmanens
  processioExActione        := fun p a => actioDeProcessione p = a
  processioModusTermini
    | .generatioVerbi, .similitudoNaturae => True
    | .spiratioAmoris, .inclinatioAmoris  => True
    | _, _                                => False
  estGeneratio              := fun p => p = .generatioVerbi
  estSpiratio               := fun p => p = .spiratioAmoris
  estNomenProcessionis      := fun _ => True
  inEademNaturaProc         := fun _ => True
  relatioRealisInDeo        := fun _ => True
  relatioRationisInCreato   := fun _ => False
  relatioAdExtraCreaturae
    | .universi .deusActusPurus => False
    | .relatioDivina _          => False
    | .personaDivina _          => False
    | _                         => True
  relatioFundamentum        := fun _ f => f = .actioEtPassio
  relatioExProcessione
    | .paternitas, .generatioVerbi      => True
    | .filiatio, .generatioVerbi        => True
    | .spiratioActiva, .spiratioAmoris  => True
    | .spiratioPassiva, .spiratioAmoris => True
    | _, _                              => False
  relatioIdemReInterSe      := fun r1 r2 => relatioOppositionis r1 r2 = false
  relatioDistinctaRealiter  := fun r1 r2 => relatioOppositionis r1 r2 = true
  relatioConstituitPersonam := fun r => estRelatioPersonalis r = true
  numerusRelationum         := 4
  estPersonaDefinita x :=
    counterSubstantia x ∧
    counterSubstantia x ∧
    counterSubstantia x ∧
    counterRationis x ∧
    ¬ counterAccidens x
  estSubstantiaIndividua    := counterSubstantia
  estPersonaInDivinis       := fun _ => True
  estMaximePerfectum
    | .universi .deusActusPurus => True
    | .relatioDivina _          => True
    | .personaDivina _          => True
    | _                         => False
  secundumDiscursum
    | .universi (.homo _) => True
    | _                   => False
  modusPraedPersonaDeus     := AnalogiaEntis.analogiaAttributionis
  personaSignificat
    | .inRecto, .hypostasis  => True
    | .inObliquo, .essentia  => True
    | _, _                   => False
  personaSignificatRel      := fun m => m = .inRecto
  significatUtSuppositum    := fun t => t = .persona ∨ t = .hypostasis
  significatUtFormam        := fun t => t = .essentia ∨ t = .subsistentia
  distinguunturInCreatis    := fun t1 t2 => t1 ≠ t2
  numPersonarumExacteTres   := True
  numerusPersonarum         := 3
  distinctaPersona          := fun p q => p ≠ q
  numeralePonitRealiter     := fun n => n ≠ .quantitasDiscreta
  numeraleEstAccidensQuant  := fun _ => False
  terminiNumeralesNegatio   := True
  communitasPersonae        := fun m => m = .communisRationeVaga
  estTrinitasInDeo          := True
  alietasInterPersonas      := fun p q m => p ≠ q ∧ m = .aliusSuppositum
  exclusivaEssentia := {
    simpliciter  := fun _ => False
    secundumQuid := fun r p => r = .excluditCreaturas ∧ p = (.essentialis, .syncategorematicus)
  }
  exclusivaPersona := {
    simpliciter  := fun _ => False
    secundumQuid := fun r p => r = .excluditAliumAPersona ∧ p = (.personalis, .syncategorematicus)
  }
  exclusivaPersonaliter := fun s g r =>
    s = .syncategorematicus ∧ g = .notionalis ∧ r = .excluditAliumAPersona

/-! ### Mutant 1: Transient Outward Procession (`ST I, q. 27, a. 1, obj. 1-2`) -/

def OBJ_I_q27_a1_ProcessioAdExtra
    (M : FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.I_Q27_Q31_DeDeoTrinoState) : Prop :=
  M.processioValida .generatioVerbi .adExtraTransiens

theorem OBJ_I_q27_a1_ProcessioAdExtra_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M →
      ¬ OBJ_I_q27_a1_ProcessioAdExtra M := by
  intro M hBody hMut
  exact (thm_I_q27_a1 M hBody).2.1 .generatioVerbi hMut

theorem OBJ_I_q27_a1_ProcessioAdExtra_counterfeit_sat :
    ∃ M_counter, OBJ_I_q27_a1_ProcessioAdExtra M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M_counter := by
  let M_counter : I_Q27_Q31_DeDeoTrinoState :=
    { counterfeitBase with processioValida := fun _ _ => True }
  have hMut : OBJ_I_q27_a1_ProcessioAdExtra M_counter := trivial
  exact ⟨M_counter, hMut, fun hBody => OBJ_I_q27_a1_ProcessioAdExtra_refuted M_counter hBody hMut⟩

/-! ### Mutant 2: Confusing Spiration of Love with Generation (`ST I, q. 27, a. 4`) -/

def MUT_I_q27_a4_SpiratioEstGeneratio
    (M : FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.I_Q27_Q31_DeDeoTrinoState) : Prop :=
  M.estGeneratio .spiratioAmoris

theorem MUT_I_q27_a4_SpiratioEstGeneratio_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M →
      ¬ MUT_I_q27_a4_SpiratioEstGeneratio M := by
  intro M hBody hMut
  exact (thm_I_q27_a4 M hBody).1 hMut

theorem MUT_I_q27_a4_SpiratioEstGeneratio_counterfeit_sat :
    ∃ M_counter, MUT_I_q27_a4_SpiratioEstGeneratio M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M_counter := by
  let M_counter : I_Q27_Q31_DeDeoTrinoState :=
    { counterfeitBase with estGeneratio := fun _ => True }
  have hMut : MUT_I_q27_a4_SpiratioEstGeneratio M_counter := trivial
  exact ⟨M_counter, hMut, fun hBody => MUT_I_q27_a4_SpiratioEstGeneratio_refuted M_counter hBody hMut⟩

/-! ### Mutant 3: Gilbert de la Porree — Relation Externally Affixed (`ST I, q. 28, a. 2`) -/

def MUT_I_q28_a2_GilbertPorree_RelatioNonIdemEssentiae
    (M : FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.I_Q27_Q31_DeDeoTrinoState) : Prop :=
  ∃ r : RelatioRealis, ¬ M.distEssentiaRel.idemRe (M.relatioObj r) M.essentiaObj

theorem MUT_I_q28_a2_GilbertPorree_RelatioNonIdemEssentiae_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M →
      ¬ MUT_I_q28_a2_GilbertPorree_RelatioNonIdemEssentiae M := by
  intro M hBody hMut
  rcases hMut with ⟨r, hr⟩
  exact hr ((thm_I_q28_a2 M hBody).1 r).1

theorem MUT_I_q28_a2_GilbertPorree_RelatioNonIdemEssentiae_counterfeit_sat :
    ∃ M_counter, MUT_I_q28_a2_GilbertPorree_RelatioNonIdemEssentiae M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M_counter := by
  let M_counter : I_Q27_Q31_DeDeoTrinoState :=
    { counterfeitBase with
      distEssentiaRel := {
        idemRe           := fun _ _ => False
        differensRatione := fun x y => x ≠ y
      } }
  have hMut : MUT_I_q28_a2_GilbertPorree_RelatioNonIdemEssentiae M_counter :=
    ⟨.paternitas, id⟩
  exact ⟨M_counter, hMut,
         fun hBody => MUT_I_q28_a2_GilbertPorree_RelatioNonIdemEssentiae_refuted M_counter hBody hMut⟩

/-! ### Mutant 4: Sabellian Modalism — No Real Distinction of Opposed Relations (`ST I, q. 28, a. 3`) -/

def MUT_I_q28_a3_Sabellianismus_NullaDistinctioRealis
    (M : FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.I_Q27_Q31_DeDeoTrinoState) : Prop :=
  M.relatioIdemReInterSe .paternitas .filiatio

theorem MUT_I_q28_a3_Sabellianismus_NullaDistinctioRealis_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M →
      ¬ MUT_I_q28_a3_Sabellianismus_NullaDistinctioRealis M := by
  intro M hBody hMut
  exact (thm_I_q28_a3 M hBody).2.1.2 hMut

theorem MUT_I_q28_a3_Sabellianismus_NullaDistinctioRealis_counterfeit_sat :
    ∃ M_counter, MUT_I_q28_a3_Sabellianismus_NullaDistinctioRealis M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M_counter := by
  let M_counter : I_Q27_Q31_DeDeoTrinoState :=
    { counterfeitBase with relatioIdemReInterSe := fun _ _ => True }
  have hMut : MUT_I_q28_a3_Sabellianismus_NullaDistinctioRealis M_counter := trivial
  exact ⟨M_counter, hMut,
         fun hBody => MUT_I_q28_a3_Sabellianismus_NullaDistinctioRealis_refuted M_counter hBody hMut⟩

/-! ### Mutant 5: Univocal Predication of Persona of God (`ST I, q. 29, a. 3`) -/

def OBJ_I_q29_a3_PersonaUnivocaDeDeo
    (M : FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.I_Q27_Q31_DeDeoTrinoState) : Prop :=
  M.modusPraedPersonaDeus = AnalogiaEntis.univocum

theorem OBJ_I_q29_a3_PersonaUnivocaDeDeo_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M →
      ¬ OBJ_I_q29_a3_PersonaUnivocaDeDeo M := by
  intro M hBody hMut
  exact (thm_I_q29_a3 M hBody).2.2.2.1 hMut

theorem OBJ_I_q29_a3_PersonaUnivocaDeDeo_counterfeit_sat :
    ∃ M_counter, OBJ_I_q29_a3_PersonaUnivocaDeDeo M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M_counter := by
  let M_counter : I_Q27_Q31_DeDeoTrinoState :=
    { counterfeitBase with modusPraedPersonaDeus := AnalogiaEntis.univocum }
  have hMut : OBJ_I_q29_a3_PersonaUnivocaDeDeo M_counter := rfl
  exact ⟨M_counter, hMut,
         fun hBody => OBJ_I_q29_a3_PersonaUnivocaDeDeo_refuted M_counter hBody hMut⟩

/-! ### Mutant 6: Quaternity — Active Spiration Treated as Fourth Person (`ST I, q. 30, a. 2`) -/

def MUT_I_q30_a2_Quaternitas_SpiratioActivaPersonalis
    (M : FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.I_Q27_Q31_DeDeoTrinoState) : Prop :=
  M.relatioConstituitPersonam .spiratioActiva ∧ M.numerusPersonarum = 4

theorem MUT_I_q30_a2_Quaternitas_SpiratioActivaPersonalis_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M →
      ¬ MUT_I_q30_a2_Quaternitas_SpiratioActivaPersonalis M := by
  intro M hBody hMut
  exact (thm_I_q30_a2 M hBody).2.2.2.2.2.1 hMut.1

theorem MUT_I_q30_a2_Quaternitas_SpiratioActivaPersonalis_counterfeit_sat :
    ∃ M_counter, MUT_I_q30_a2_Quaternitas_SpiratioActivaPersonalis M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M_counter := by
  let M_counter : I_Q27_Q31_DeDeoTrinoState :=
    { counterfeitBase with
      relatioConstituitPersonam := fun _ => True
      numerusPersonarum         := 4 }
  have hMut : MUT_I_q30_a2_Quaternitas_SpiratioActivaPersonalis M_counter := ⟨trivial, rfl⟩
  exact ⟨M_counter, hMut,
         fun hBody => MUT_I_q30_a2_Quaternitas_SpiratioActivaPersonalis_refuted M_counter hBody hMut⟩

/-! ### Mutant 7: Arianism — Son as Aliud in Essence from Father (`ST I, q. 31, a. 2`) -/

def MUT_I_q31_a2_Arianismus_FiliusAliudEssentia
    (M : FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.I_Q27_Q31_DeDeoTrinoState) : Prop :=
  M.alietasInterPersonas .filius .pater .aliudEssentia

theorem MUT_I_q31_a2_Arianismus_FiliusAliudEssentia_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M →
      ¬ MUT_I_q31_a2_Arianismus_FiliusAliudEssentia M := by
  intro M hBody hMut
  exact (thm_I_q31_a2 M hBody).2.1 hMut

theorem MUT_I_q31_a2_Arianismus_FiliusAliudEssentia_counterfeit_sat :
    ∃ M_counter, MUT_I_q31_a2_Arianismus_FiliusAliudEssentia M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M_counter := by
  let M_counter : I_Q27_Q31_DeDeoTrinoState :=
    { counterfeitBase with
      alietasInterPersonas := fun p q m => p ≠ q ∧ (m = .aliusSuppositum ∨ m = .aliudEssentia) }
  have hMut : MUT_I_q31_a2_Arianismus_FiliusAliudEssentia M_counter := ⟨by decide, Or.inr rfl⟩
  exact ⟨M_counter, hMut,
         fun hBody => MUT_I_q31_a2_Arianismus_FiliusAliudEssentia_refuted M_counter hBody hMut⟩

/-! ### Mutant 8: Invalid Exclusive Predication Excluding Other Persons (`ST I, q. 31, a. 3`) -/

def OBJ_I_q31_a3_SolusCumEssentialiExcluditPersonas
    (M : FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.I_Q27_Q31_DeDeoTrinoState) : Prop :=
  M.exclusivaEssentia.secundumQuid .excluditAliasPersonas (.essentialis, .syncategorematicus)

theorem OBJ_I_q31_a3_SolusCumEssentialiExcluditPersonas_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M →
      ¬ OBJ_I_q31_a3_SolusCumEssentialiExcluditPersonas M := by
  intro M hBody hMut
  exact (thm_I_q31_a3 M hBody).2.2.2 hMut

theorem OBJ_I_q31_a3_SolusCumEssentialiExcluditPersonas_counterfeit_sat :
    ∃ M_counter, OBJ_I_q31_a3_SolusCumEssentialiExcluditPersonas M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M_counter := by
  let M_counter : I_Q27_Q31_DeDeoTrinoState :=
    { counterfeitBase with
      exclusivaEssentia := {
        simpliciter  := fun _ => False
        secundumQuid := fun _ p => p = (.essentialis, .syncategorematicus)
      } }
  have hMut : OBJ_I_q31_a3_SolusCumEssentialiExcluditPersonas M_counter := rfl
  exact ⟨M_counter, hMut,
         fun hBody => OBJ_I_q31_a3_SolusCumEssentialiExcluditPersonas_refuted M_counter hBody hMut⟩

/-! ### Mutant 9: Flattened Bijective Disputatio for Non-Bijective `I.q28.a4` -/

def OBJ_I_q28_a4_DisputatioBijectiva
    (M : FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.I_Q27_Q31_DeDeoTrinoState) : Prop :=
  M.graph_I_q28_a4.bijective = true

theorem OBJ_I_q28_a4_DisputatioBijectiva_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M →
      ¬ OBJ_I_q28_a4_DisputatioBijectiva M := by
  intro M hBody hMut
  have hFalse : M.graph_I_q28_a4.bijective = false := (thm_I_q28_a4 M hBody).2.2.2.2.2.2.2.2.2.2.1
  unfold OBJ_I_q28_a4_DisputatioBijectiva at hMut
  rw [hFalse] at hMut
  cases hMut

theorem OBJ_I_q28_a4_DisputatioBijectiva_counterfeit_sat :
    ∃ M_counter, OBJ_I_q28_a4_DisputatioBijectiva M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q27_Q31_DeDeoTrino.RespondeoBody M_counter := by
  let M_counter : I_Q27_Q31_DeDeoTrinoState :=
    { counterfeitBase with
      graph_I_q28_a4 := { disputatio_I_q28_a4 with bijective := true } }
  have hMut : OBJ_I_q28_a4_DisputatioBijectiva M_counter := rfl
  exact ⟨M_counter, hMut,
         fun hBody => OBJ_I_q28_a4_DisputatioBijectiva_refuted M_counter hBody hMut⟩

end FormalSumma.Mutants.I_Q27_Q31_DeDeoTrinoMutants
