import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q13_Q14_DeDeoUno

/-!
@provenance st_id="I.q13.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnalogiaEntis", "Ratio", "RelatioRealis", "ActusPurus", "Motus", "Contingens", "Simpliciter", "SecundumQuid", "Essentia", "Substantia"]
@english_summary "Adversarial objection and historical counter-position mutants for ST I, qq. 13-14 (I_Q13_Q14_DeDeoUno), each proven both refuted by RespondeoBody and counterfeit-satisfiable independently of the canonical witness model."
-/

namespace FormalSumma.Mutants.I_Q13_Q14_DeDeoUnoMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q13_Q14_DeDeoUno
open FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno

/-! ## Shared Minimal Counterfeit Carrier (Independent of `I_Q13_Q14_DeDeoUnoModel`) -/

private def fatalistOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

private def nonFatalistOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Minimal `Ω₀`-grounded carrier template used to construct counterfeit models per mutant. -/
private def counterBase : I_Q13_Q14_DeDeoUnoState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := nonFatalistOrdoModalis
  deus := .deusActusPurus
  Nomen := Bool
  Conceptus := Bool
  Enuntiabile := Bool
  Tempus := Bool
  essentiaDei := ⟨.deusActusPurus⟩
  esseDei := ⟨.deusActusPurus⟩
  naturaDivina := ⟨.deusActusPurus⟩
  suppositumDei := ⟨.deusActusPurus⟩
  distinctioDeus := ⟨fun _ _ => False, fun _ _ => False⟩
  nomenDeus := true
  nomenQuiEst := false
  hasObjection := fun _ _ => False
  hasSedContra := fun _ _ => False
  hasReply := fun _ _ => False
  replyResolvesTarget := fun _ _ _ _ => False
  directRespondeoResolves := fun _ _ => False
  nominabilisANobis := ⟨fun _ => False, fun _ _ => False⟩
  nomenNominat := fun _ _ => False
  nominatExCreaturis := fun _ _ => False
  comprehenditEssentiam := fun _ _ => False
  resSignificata := fun _ _ => False
  estPerfectioPura := fun b => b = true
  significatSubstantialiter := fun _ _ => False
  estTantumCausale := fun _ => False
  estTantumNegativum := fun _ => False
  repraesentatAdaequate := fun _ _ => False
  modusSignificandi := fun _ _ => False
  includitImperfectionem := fun _ => False
  praedicaturProprie := ⟨fun _ => False, fun _ _ => False⟩
  diciturProprie := fun _ _ => False
  diciturMetaphorice := fun _ _ => False
  conceptusNominis := fun b => b
  ratioNominis := fun b => ⟨if b then "n1" else "n2"⟩
  synonyma := fun _ _ => False
  estCreatura := fun x => x = .homo petrusViator
  analogiaNominis := fun _ => .analogiaAttributionis
  ordoAdUnum := fun _ _ _ => False
  praedicaturPerPriusDe := fun _ _ _ => False
  implicatRelationemCreatura := fun _ _ => False
  diciturExTempore := fun _ _ => False
  relatioRealisIn := fun _ _ => False
  relatioRationisIn := fun _ _ => False
  mutaturIn := fun _ _ => False
  imponiturAbOperatione := fun _ => False
  significatNaturam := fun _ _ => False
  naturaEstIncommunicabilis := fun _ => False
  communicabile := ⟨fun _ => False, fun _ _ => False⟩
  ratioDeusInclusaIn := fun _ => False
  analogiaAcceptioDeus := fun _ => .analogiaAttributionis
  significatIpsumEsse := fun _ => False
  determinatModumEssendi := fun _ => False
  universaleIndeterminatum := fun _ => False
  consignificatPraesens := fun _ => False
  maximePropriumNomenDei := fun _ => False
  propositioAffirmativa := fun _ => False
  estDeDeo := fun _ => False
  subiectumSupponit := fun _ _ => False
  praedicatumEnuntiabilis := fun _ _ => False
  veraDeDeo := fun _ => False
  compositioInIntellectu := fun _ => False
  compositioInRe := fun _ => False
  immaterialis := fun _ => False
  scientiaStatus := ⟨fun _ => False, fun _ _ => False⟩
  inGraduPerfectissimo := fun _ => False
  intelligit := fun _ _ => False
  intellectus := fun _ => true
  cognitioMediumDei := ⟨.deusActusPurus, true⟩
  virtusCognoscitivaInfinita := fun _ => False
  virtusCognoscendiAdaequat := fun _ _ => False
  comprehendit := fun _ _ => False
  intelligereUtEns := fun x => x
  estActusImmanens := fun _ => False
  intelligereEstSubstantia := fun _ => False
  potentiaActiva := fun _ _ => False
  ratioPropriaIn := fun _ _ => False
  cognitioPropria := fun _ _ => False
  scientiaDiscursiva := fun _ => False
  perMotumSuccessivum := fun _ => False
  cognoscitSimulInUno := fun _ => False
  voluntasConiuncta := fun _ => False
  causaRerumPerScientiam := fun _ _ => False
  statusTemporalis := fun _ => .praesens
  existitInActu := fun _ => False
  possibileInPotentiaDei := fun _ => False
  scientiaVisionis := fun _ _ => False
  scientiaSimplicisIntell := fun _ _ => False
  scientiaApprobationis := fun _ _ => False
  estMalum := fun _ => False
  estPrivatioBoni := fun _ => False
  habetPropriamRationemInDeo := fun _ => False
  bonumOppositum := fun _ _ => False
  scitPerOppositum := fun _ _ => False
  estSingulare := fun _ => False
  scitSingulariter := fun _ _ => False
  estInfinitumMultitudine := fun _ => False
  scitInfinita := fun _ => False
  futurumContingens := fun _ => False
  praesensInAeternitate := fun _ _ => False
  scitInfallibiliter := fun _ _ => False
  eventus := fun _ => False
  contingens := fun _ => False
  scitEnuntiabile := fun _ _ => False
  componendoEtDividendo := fun _ => False
  scientiaVariabilis := ⟨fun _ => False, fun _ _ => False⟩
  resScitaMutabilis := fun _ _ => False
  scientiaSpeculativa := ⟨fun _ => False, fun _ _ => False⟩
  scientiaPractica := ⟨fun _ => False, fun _ _ => False⟩
  habetScientiamGenus := fun _ _ _ => False
  estFaciendumABeo := fun _ _ => False
  potestFieriABeo := fun _ _ => False
  numquamFiet := fun _ => False

/-! ## Mutant 1: `OBJ_I_q13_a5_univocum` (Univocal Predication of Divine Names) -/

/-- Objection / Scotistic counter-position: a pure-perfection name is predicated univocally of God and a creature (`ST I, q. 13, a. 5, obj. 1-2`). -/
def OBJ_I_q13_a5_univocum (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ∃ (n : M.Nomen) (c : M.U),
    M.estPerfectioPura n ∧
    M.estCreatura c ∧
    M.analogiaNominis n = AnalogiaEntis.univocum

theorem OBJ_I_q13_a5_univocum_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno.RespondeoBody M →
      ¬ OBJ_I_q13_a5_univocum M := by
  intro M hB hMut
  obtain ⟨hNoUniv, _, _⟩ := thm_I_q13_a5 M hB
  obtain ⟨n, c, hPerf, hCr, hUniv⟩ := hMut
  exact (hNoUniv n c hPerf hCr).1 hUniv

theorem OBJ_I_q13_a5_univocum_counterfeit_sat :
    ∃ M_counter, OBJ_I_q13_a5_univocum M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q13_Q14_DeDeoUnoState :=
    { counterBase with analogiaNominis := fun _ => .univocum }
  have hMut : OBJ_I_q13_a5_univocum M_counter :=
    ⟨true, .homo petrusViator, rfl, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_I_q13_a5_univocum_refuted M_counter hB hMut⟩

/-! ## Mutant 2: `MUT_Maimonides_tantum_negativum` (Purely Negative Theology) -/

/-- Historical counter-position (Maimonides, `ST I, q. 13, a. 2`): every pure-perfection divine name signifies only negatively. -/
def MUT_Maimonides_tantum_negativum (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ∀ n : M.Nomen, M.estPerfectioPura n → M.estTantumNegativum n

theorem MUT_Maimonides_tantum_negativum_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno.RespondeoBody M →
      ¬ MUT_Maimonides_tantum_negativum M := by
  intro M hB hMut
  obtain ⟨hCore, _⟩ := thm_I_q13_a2 M hB
  obtain ⟨n, hPerf, _, _, _, _, hNotNeg, _⟩ := hCore.1
  exact hNotNeg (hMut n hPerf)

theorem MUT_Maimonides_tantum_negativum_counterfeit_sat :
    ∃ M_counter, MUT_Maimonides_tantum_negativum M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q13_Q14_DeDeoUnoState :=
    { counterBase with estTantumNegativum := fun _ => True }
  have hMut : MUT_Maimonides_tantum_negativum M_counter := fun _ _ => trivial
  exact ⟨M_counter, hMut, fun hB => MUT_Maimonides_tantum_negativum_refuted M_counter hB hMut⟩

/-! ## Mutant 3: `MUT_Eunomius_synonyma` (Synonymy of Substantial Divine Names) -/

/-- Objection / historical counter-position (`ST I, q. 13, a. 4, obj. 1-2`): all names signifying the divine substance are synonymous. -/
def MUT_Eunomius_synonyma (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ∀ n₁ n₂ : M.Nomen,
    M.significatSubstantialiter n₁ M.deus →
    M.significatSubstantialiter n₂ M.deus →
    M.synonyma n₁ n₂

theorem MUT_Eunomius_synonyma_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno.RespondeoBody M →
      ¬ MUT_Eunomius_synonyma M := by
  intro M hB hMut
  obtain ⟨⟨n₁, n₂, hS1, hS2, _, _, _, hNotSyn⟩, _, _⟩ := thm_I_q13_a4 M hB
  exact hNotSyn (hMut n₁ n₂ hS1 hS2)

theorem MUT_Eunomius_synonyma_counterfeit_sat :
    ∃ M_counter, MUT_Eunomius_synonyma M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q13_Q14_DeDeoUnoState :=
    { counterBase with synonyma := fun _ _ => True }
  have hMut : MUT_Eunomius_synonyma M_counter := fun _ _ _ _ => trivial
  exact ⟨M_counter, hMut, fun hB => MUT_Eunomius_synonyma_refuted M_counter hB hMut⟩

/-! ## Mutant 4: `OBJ_I_q13_a7_relatio_realis_in_Deo` (Real Relation from God to Creatures) -/

/-- Objection counter-position (`ST I, q. 13, a. 7, obj. 1-6`): God bears a real relation to every creature. -/
def OBJ_I_q13_a7_relatio_realis_in_Deo (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ∀ c : M.U, M.estCreatura c → M.relatioRealisIn M.deus c

theorem OBJ_I_q13_a7_relatio_realis_in_Deo_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno.RespondeoBody M →
      ¬ OBJ_I_q13_a7_relatio_realis_in_Deo M := by
  intro M hB hMut
  obtain ⟨_, hCore, _⟩ := thm_I_q13_a7 M hB
  obtain ⟨_, c, _, hCr, _, _, _, _, _, hNotReal, _⟩ := hCore
  exact hNotReal (hMut c hCr)

theorem OBJ_I_q13_a7_relatio_realis_in_Deo_counterfeit_sat :
    ∃ M_counter, OBJ_I_q13_a7_relatio_realis_in_Deo M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q13_Q14_DeDeoUnoState :=
    { counterBase with relatioRealisIn := fun _ _ => True }
  have hMut : OBJ_I_q13_a7_relatio_realis_in_Deo M_counter := fun _ _ => trivial
  exact ⟨M_counter, hMut,
    fun hB => OBJ_I_q13_a7_relatio_realis_in_Deo_refuted M_counter hB hMut⟩

/-! ## Mutant 5: `OBJ_I_q14_a7_discursiva` (Discursive Divine Knowledge) -/

/-- Objection counter-position (`ST I, q. 14, a. 7, obj. 1-3`): God's knowledge is discursive. -/
def OBJ_I_q14_a7_discursiva (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  M.scientiaDiscursiva M.deus

theorem OBJ_I_q14_a7_discursiva_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno.RespondeoBody M →
      ¬ OBJ_I_q14_a7_discursiva M := by
  intro M hB hMut
  obtain ⟨hCore, _⟩ := thm_I_q14_a7 M hB
  exact hCore.1 hMut

theorem OBJ_I_q14_a7_discursiva_counterfeit_sat :
    ∃ M_counter, OBJ_I_q14_a7_discursiva M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q13_Q14_DeDeoUnoState :=
    { counterBase with scientiaDiscursiva := fun _ => True }
  have hMut : OBJ_I_q14_a7_discursiva M_counter := trivial
  exact ⟨M_counter, hMut, fun hB => OBJ_I_q14_a7_discursiva_refuted M_counter hB hMut⟩

/-! ## Mutant 6: `OBJ_I_q14_a13_necessitas_absoluta` (Fatalist Collapse of Foreknowledge) -/

/-- Objection / fatalist counter-position (`ST I, q. 14, a. 13, obj. 2`): a future contingent known by God occurs with absolute necessity. -/
def OBJ_I_q14_a13_necessitas_absoluta (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ∃ x : M.U, M.futurumContingens x ∧ M.ordoModalis.necessariumAbsolute (M.eventus x)

theorem OBJ_I_q14_a13_necessitas_absoluta_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno.RespondeoBody M →
      ¬ OBJ_I_q14_a13_necessitas_absoluta M := by
  intro M hB hMut
  obtain ⟨hMod, _⟩ := thm_I_q14_a13 M hB
  obtain ⟨x, hFut, hAbs⟩ := hMut
  exact (hMod x hFut).2.2.2.2.1 hAbs

theorem OBJ_I_q14_a13_necessitas_absoluta_counterfeit_sat :
    ∃ M_counter, OBJ_I_q14_a13_necessitas_absoluta M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q13_Q14_DeDeoUnoState :=
    { counterBase with
      ordoModalis := fatalistOrdoModalis
      futurumContingens := fun x => x = .homo paulusViator
      eventus := fun x => x = .homo paulusViator }
  have hMut : OBJ_I_q14_a13_necessitas_absoluta M_counter :=
    ⟨.homo paulusViator, rfl, rfl⟩
  exact ⟨M_counter, hMut,
    fun hB => OBJ_I_q14_a13_necessitas_absoluta_refuted M_counter hB hMut⟩

/-! ## Mutant 7: `MUT_I_q13_a10_res2_targets_obj2` (False Bijective Flattening of Non-Bijective `I.q13.a10`) -/

/-- Structural *Disputatio* mutant erasing the non-bijective reply map of `I.q13.a10` by routing `RES_2` to `OBJ_2` rather than qualifying `SC_1`. -/
def MUT_I_q13_a10_res2_targets_obj2 (M : I_Q13_Q14_DeDeoUnoState) : Prop :=
  ∃ m : ResolutionMode, M.replyResolvesTarget .I_q13_a10 .res2 (.obj .obj2) m

theorem MUT_I_q13_a10_res2_targets_obj2_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno.RespondeoBody M →
      ¬ MUT_I_q13_a10_res2_targets_obj2 M := by
  intro M hB hMut
  obtain ⟨_, _, _, hDisp⟩ := thm_I_q13_a10 M hB
  obtain ⟨m, hRes⟩ := hMut
  exact hDisp.2.2.2.2.2.2.2.2.2.2 .res2 m hRes

theorem MUT_I_q13_a10_res2_targets_obj2_counterfeit_sat :
    ∃ M_counter, MUT_I_q13_a10_res2_targets_obj2 M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q13_Q14_DeDeoUno.RespondeoBody M_counter := by
  let M_counter : I_Q13_Q14_DeDeoUnoState :=
    { counterBase with replyResolvesTarget := fun _ _ _ _ => True }
  have hMut : MUT_I_q13_a10_res2_targets_obj2 M_counter := ⟨.refutedPremise, trivial⟩
  exact ⟨M_counter, hMut,
    fun hB => MUT_I_q13_a10_res2_targets_obj2_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.I_Q13_Q14_DeDeoUnoMutants
