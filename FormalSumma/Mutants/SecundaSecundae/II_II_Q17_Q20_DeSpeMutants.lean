import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q17_Q20_DeSpe

/-!
@provenance st_id="II-II.q17.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusTheologica", "Beatitudo", "CausaEfficiens", "Simpliciter", "SecundumQuid", "QuoadNos", "StatusViae", "SpeciesTimoris", "IdemRe", "DifferensRatione"]
@english_summary "Adversarial counterfeit-satisfiable mutant suite for ST II-II qq. 17-20 comprising 4 OBJ-* objection mutants and 3 MUT-* historical counter-position mutants. Each mutant is proved both universally refuted by RespondeoBody and counterfeit-satisfiable via a surgical mutation of a valid Ω₀-grounded base state."
-/
namespace FormalSumma.Mutants.II_II_Q17_Q20_DeSpeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q17_Q20_DeSpe
open FormalSumma.Adjudicated.II_II_Q17_Q20_DeSpe

/-! ### Surgical Base State (Valid `RespondeoBody` Carrier for Adversarial Mutations) -/

private def baseState : II_II_Q17_Q20_DeSpeState where
  ip := defaultIP
  ontologia := {
    gradus := fun _ => omega0Ontologia.gradus .deusActusPurus
    esseIdemCumEssentia := fun _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    habetPotentiamPass := fun _ => omega0Ontologia.habetPotentiamPass .deusActusPurus
    materiaPrima := fun _ => omega0Ontologia.materiaPrima .deusActusPurus
    formaSubstantialis := fun _ => omega0Ontologia.formaSubstantialis .deusActusPurus
    aptitudoAdSubiectum := fun _ => omega0Ontologia.aptitudoAdSubiectum .deusActusPurus
    inhaerentiaActualis := fun _ => omega0Ontologia.inhaerentiaActualis .deusActusPurus
    actusPurus_simplicitas := fun _ _ => omega0Ontologia.actusPurus_simplicitas .deusActusPurus rfl
    accidens_aptitudo := fun _ h => omega0Ontologia.accidens_aptitudo .deusActusPurus h
    inhaerens_actualis := fun _ h => omega0Ontologia.inhaerens_actualis .deusActusPurus h
    species_sine_subiecto := fun _ h => omega0Ontologia.species_sine_subiecto .deusActusPurus h
  }
  deusUnit := ()
  deusEstActusPurus := rfl
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun _ => False
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h
    supp_impl_poss := fun _ h => False.elim h
    conv_impl_poss := fun _ h => h
  }
  distInitialisFilialis := {
    idemRe := fun a b =>
      (a = .timorFilialis ∧ b = .timorInitialis) ∨
      (a = .timorInitialis ∧ b = .timorFilialis) ∨ a = b
    differensRatione := fun a b => a ≠ b
  }
  qualSpesInHomine := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .utAgensSecundariumInstrumentale
  }
  qualTimorServilisBonum := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .secundumSubstantiamPoenae
  }
  qualTimorServilisCumCaritate := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .secundumSubstantiamPoenae
  }
  qualDesperatioMaxima := {
    simpliciter := fun _ => False
    secundumQuid := fun r _ => r = .secundumQuidQuoadNosPericulum
  }
  disputatioEdge := fun aid src dst rel =>
    (aid = ⟨"II-II.q17.a3"⟩ ∧ rel = .directRespondeo ∧ src = .respondeo ∧
      (dst = .obj1 ∨ dst = .obj2 ∨ dst = .obj3)) ∨
    (aid = ⟨"II-II.q17.a4"⟩ ∧ rel = .directRespondeo ∧ src = .respondeo ∧
      (dst = .obj1 ∨ dst = .obj2 ∨ dst = .obj3)) ∨
    (aid = ⟨"II-II.q17.a5"⟩ ∧
      ((src = .res1 ∧ dst = .obj1 ∧ rel = .refutedPremise) ∨
       (src = .res2 ∧ dst = .obj2 ∧ rel = .distinguishedSecundumQuid) ∨
       (src = .res3 ∧ dst = .obj3 ∧ rel = .refutedPremise) ∨
       (src = .res4 ∧ dst = .obj4 ∧ rel = .refutedPremise))) ∨
    (aid = ⟨"II-II.q18.a2"⟩ ∧
      ((src = .res1 ∧ dst = .obj1 ∧ rel = .refutedPremise) ∨
       (src = .res2 ∧ dst = .obj2 ∧ rel = .distinguishedSecundumQuid) ∨
       (src = .res3 ∧ dst = .obj3 ∧ rel = .refutedPremise) ∨
       (src = .res4 ∧ dst = .obj4 ∧ rel = .refutedPremise))) ∨
    (aid = ⟨"II-II.q19.a2"⟩ ∧ rel = .refutedPremise ∧
      ((src = .res1 ∧ dst = .obj1) ∨ (src = .res2 ∧ dst = .obj2) ∨
       (src = .res3 ∧ dst = .obj3) ∨ (src = .res4 ∧ dst = .obj4) ∨
       (src = .res5 ∧ dst = .obj5))) ∨
    (aid = ⟨"II-II.q19.a6"⟩ ∧
      ((src = .res1 ∧ dst = .obj1 ∧ rel = .refutedPremise) ∨
       (src = .respondeo ∧ dst = .obj2 ∧ rel = .directRespondeo) ∨
       (src = .respondeo ∧ dst = .obj3 ∧ rel = .directRespondeo))) ∨
    (aid = ⟨"II-II.q19.a7"⟩ ∧
      ((src = .res1 ∧ dst = .obj1 ∧ rel = .refutedPremise) ∨
       (src = .res2 ∧ dst = .obj2 ∧ rel = .refutedPremise) ∨
       (src = .res3 ∧ dst = .obj3 ∧ rel = .distinguishedSecundumQuid))) ∨
    (aid = ⟨"II-II.q19.a8"⟩ ∧
      ((src = .res1 ∧ dst = .obj1 ∧ rel = .distinguishedSecundumQuid) ∨
       (src = .res2 ∧ dst = .obj2 ∧ rel = .refutedPremise) ∨
       (src = .res3 ∧ dst = .obj3 ∧ rel = .refutedPremise))) ∨
    (aid = ⟨"II-II.q19.a9"⟩ ∧
      ((src = .res1 ∧ dst = .obj1 ∧ rel = .refutedPremise) ∨
       (src = .res2 ∧ dst = .obj2 ∧ rel = .refutedPremise) ∨
       (src = .res3 ∧ dst = .obj3 ∧ rel = .refutedPremise) ∨
       (src = .res4 ∧ dst = .obj4 ∧ rel = .refutedPremise) ∨
       (src = .respondeo ∧ dst = .obj5 ∧ rel = .directRespondeo))) ∨
    (aid = ⟨"II-II.q19.a12"⟩ ∧ rel = .refutedPremise ∧
      ((src = .res1 ∧ dst = .obj1) ∨ (src = .res2 ∧ dst = .obj2) ∨
       (src = .res3 ∧ dst = .obj3) ∨ (src = .res4 ∧ dst = .obj4))) ∨
    (aid = ⟨"II-II.q20.a2"⟩ ∧
      ((src = .res1 ∧ dst = .obj1 ∧ rel = .refutedPremise) ∨
       (src = .res2 ∧ dst = .obj2 ∧ rel = .refutedPremise) ∨
       (src = .respondeo ∧ dst = .obj3 ∧ rel = .directRespondeo))) ∨
    (aid = ⟨"II-II.q20.a3"⟩ ∧ rel = .directRespondeo ∧ src = .respondeo ∧
      (dst = .obj1 ∨ dst = .obj2 ∨ dst = .obj3)) ∨
    (aid = ⟨"II-II.q20.a4"⟩ ∧
      ((src = .respondeo ∧ dst = .obj1 ∧ rel = .directRespondeo) ∨
       (src = .res1 ∧ dst = .obj2 ∧ rel = .refutedPremise) ∨
       (src = .res2 ∧ dst = .obj3 ∧ rel = .refutedPremise))) ∨
    (rel = .refutedPremise ∧
      ((src = .res1 ∧ dst = .obj1) ∨ (src = .res2 ∧ dst = .obj2) ∨ (src = .res3 ∧ dst = .obj3)))
  spesEstVirtus := True
  spesAttingitDeumUtRegulam := True
  habitusSpeiPureExGratia := True
  beatitudoAeternaObiectumProprium := True
  aliaBonaSperanturSecundario := True
  spesAlteriusBeatitudinisAbsolute := False
  spesAlteriusExUnioneAmoris := True
  spesInHomineUtCausaPrimaLicita := False
  spesInHomineUtInstrumentoLicita := True
  causaAuxiliiModusSpei := .perSe
  spesEstVirtusTheologica := True
  spesEstVirtusMoralis := False
  spesHabetMediumPerSe := False
  spesDistinctaAFideEtCaritate := True
  ratioObiectiVirtutis := fun v =>
    match v with
    | .fides   => ⟨"principium cognoscendi veritatem"⟩
    | .spes    => ⟨"principium perfectionis bonitatis et auxilii"⟩
    | .caritas => ⟨"Deus propter seipsum"⟩
  fidesPraeceditSpemSimpliciter := True
  spesPraeceditFidemSimpliciter := False
  spesPraeceditCaritatem := fun o => o = .ordoGenerationisEtMateriae
  caritasPraeceditSpem := fun o => o = .ordoPerfectionisEtFormae
  subiectumSpei := .voluntas
  spesEstPassioSensibilis := False
  spesInStatusViae := fun s => s = petrusViator.statusViae
  inBeatisFruitioNonSpes := True
  damnatiScientesImpossibilitatem := True
  certitudoSpeiInViatoribus := fun m => m = .participativeInAppetitu
  defectusContingitExParteSubiecti := True
  deusTimeturUtObiectumMalum := False
  deusTimeturUtPrincipiumPoenaeVelSeparationis := True
  divisioTimorisConveniens := True
  timorMundanusSemperMalus := True
  timorServilisSubstantialiterBonus := True
  servilitasTimorisEstMala := True
  timorServilisIdemSubstantiaFiliali := False
  timorServilisDistinctusSpecieAFiliali := True
  timorServilisRemanetCumCaritate := fun Q =>
    ¬ Q.simpliciter () ∧ Q.secundumQuid .secundumSubstantiamPoenae ()
  timorInitiumSapientiae := fun m => m ≠ .secundumEssentiamFidei
  timorInitialisIdemReFiliali := True
  timorInitialisDiffertPerfectione := True
  timorEstDonumSpiritusSancti := fun s => s = .timorFilialis
  timorFilialisCrescitCumCaritate := True
  timorServilisMinuiturCumCaritate := True
  timorManetInPatria := fun s st => s = .timorFilialis ∧ st = .comprehensorBeatus
  reverentiaInPatriaSineSolicitudine := True
  paupertasSpiritusRespondetTimori := True
  fructusModestiaeEtContinentiae := True
  desperatioEstPeccatum := fun st => st = paulusViator.statusViae
  desperatioConformisOpinioniFalsae := True
  desperatioSineInfidelitatePossibilis := True
  infidelitasIntellectusDesperatioAppetitus := True
  infidelitasEtOdiumDeiGravioraSimpliciter := True
  desperatioPericulosiorQuoadNos := True
  desperatioOriturExAcedia := True
  desperatioOriturEtiamExLuxuria := True

/-! ### Objection Mutants (`OBJ-*`, 4 Mutants) -/

/-- `ST II-II, q. 17, a. 4, obj. 1-3`: Claims it is lawful *simpliciter* to place hope in a human being as first efficient cause of beatitude. -/
def OBJ_SpesInHomineSimpliciter (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  M.spesInHomineUtCausaPrimaLicita ∧ M.qualSpesInHomine.simpliciter ()

theorem OBJ_SpesInHomineSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_SpesInHomineSimpliciter M := by
  intro M hB hM
  exact (thm_II_II_q17_a4 M hB).2.2.1 hM.1

theorem OBJ_SpesInHomineSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_SpesInHomineSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q17_Q20_DeSpeState := {
    baseState with
    spesInHomineUtCausaPrimaLicita := True
    qualSpesInHomine := { baseState.qualSpesInHomine with simpliciter := fun _ => True }
  }
  have hMut : OBJ_SpesInHomineSimpliciter M_counter := ⟨trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_SpesInHomineSimpliciter_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 17, a. 5, obj. 1-4`: Treats hope as a moral virtue possessing a mean *per se* rather than a theological virtue. -/
def OBJ_SpesEstVirtusMoralis (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  M.spesEstVirtusMoralis ∧ M.spesHabetMediumPerSe ∧ ¬ M.spesEstVirtusTheologica

theorem OBJ_SpesEstVirtusMoralis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_SpesEstVirtusMoralis M := by
  intro M hB hM
  exact (thm_II_II_q17_a5 M hB).2.1 hM.1

theorem OBJ_SpesEstVirtusMoralis_counterfeit_sat :
    ∃ M_counter, OBJ_SpesEstVirtusMoralis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q17_Q20_DeSpeState := {
    baseState with
    spesEstVirtusMoralis := True
    spesHabetMediumPerSe := True
    spesEstVirtusTheologica := False
  }
  have hMut : OBJ_SpesEstVirtusMoralis M_counter := ⟨trivial, trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_SpesEstVirtusMoralis_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 18, a. 1, obj. 1-3`: Locates theological hope in the lower sensitive irascible appetite as a sensible passion. -/
def OBJ_SpesInAppetituSensibili (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  M.subiectumSpei = .appetitusIrascibilis ∧ M.spesEstPassioSensibilis

theorem OBJ_SpesInAppetituSensibili_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_SpesInAppetituSensibili M := by
  intro M hB hM
  have h1 := (thm_II_II_q18_a1 M hB).1
  rw [hM.1] at h1
  cases h1

theorem OBJ_SpesInAppetituSensibili_counterfeit_sat :
    ∃ M_counter, OBJ_SpesInAppetituSensibili M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q17_Q20_DeSpeState := {
    baseState with
    subiectumSpei := .appetitusIrascibilis
    spesEstPassioSensibilis := True
  }
  have hMut : OBJ_SpesInAppetituSensibili M_counter := ⟨rfl, trivial⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_SpesInAppetituSensibili_refuted M_counter hB hMut⟩

/-- `ST II-II, q. 19, a. 5, obj. 1-3`: Collapses servile fear into substantial identity with filial fear. -/
def OBJ_TimorServilisIdemCumFiliali (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  M.timorServilisIdemSubstantiaFiliali ∧ ¬ M.timorServilisDistinctusSpecieAFiliali

theorem OBJ_TimorServilisIdemCumFiliali_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_TimorServilisIdemCumFiliali M := by
  intro M hB hM
  exact (thm_II_II_q19_a5 M hB).1 hM.1

theorem OBJ_TimorServilisIdemCumFiliali_counterfeit_sat :
    ∃ M_counter, OBJ_TimorServilisIdemCumFiliali M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q17_Q20_DeSpeState := {
    baseState with
    timorServilisIdemSubstantiaFiliali := True
    timorServilisDistinctusSpecieAFiliali := False
  }
  have hMut : OBJ_TimorServilisIdemCumFiliali M_counter := ⟨trivial, id⟩
  exact ⟨M_counter, hMut, fun hB => OBJ_TimorServilisIdemCumFiliali_refuted M_counter hB hMut⟩

/-! ### Historical Counter-Position Mutants (`MUT-*`, 3 Mutants) -/

/-- Eschatological persistence error (`ST II-II, q. 18, aa. 2-3`): Claims theological hope remains both in the blessed (`comprehensorBeatus`) and in the damned (`damnatus`). -/
def MUT_EschatologicalHopePersistence (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  M.spesInStatusViae .comprehensorBeatus ∧ M.spesInStatusViae .damnatus

theorem MUT_EschatologicalHopePersistence_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_EschatologicalHopePersistence M := by
  intro M hB hM
  exact (thm_II_II_q18_a2 M hB).2.1 hM.1

theorem MUT_EschatologicalHopePersistence_counterfeit_sat :
    ∃ M_counter, MUT_EschatologicalHopePersistence M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q17_Q20_DeSpeState := {
    baseState with
    spesInStatusViae := fun _ => True
  }
  have hMut : MUT_EschatologicalHopePersistence M_counter := ⟨trivial, trivial⟩
  exact ⟨M_counter, hMut, fun hB => MUT_EschatologicalHopePersistence_refuted M_counter hB hMut⟩

/-- Quietist rejection of servile fear (`ST II-II, q. 19, aa. 4, 6`): Denies that servile fear is substantially good *secundum quid* and denies its substance remains with charity. -/
def MUT_QuietistServileFearRejection (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  ¬ M.timorServilisSubstantialiterBonus ∧
  ¬ M.qualTimorServilisCumCaritate.secundumQuid .secundumSubstantiamPoenae ()

theorem MUT_QuietistServileFearRejection_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_QuietistServileFearRejection M := by
  intro M hB hM
  exact hM.1 (thm_II_II_q19_a4 M hB).1

theorem MUT_QuietistServileFearRejection_counterfeit_sat :
    ∃ M_counter, MUT_QuietistServileFearRejection M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q17_Q20_DeSpeState := {
    baseState with
    timorServilisSubstantialiterBonus := False
    qualTimorServilisCumCaritate := { baseState.qualTimorServilisCumCaritate with
      secundumQuid := fun _ _ => False }
  }
  have hMut : MUT_QuietistServileFearRejection M_counter := ⟨id, id⟩
  exact ⟨M_counter, hMut, fun hB => MUT_QuietistServileFearRejection_refuted M_counter hB hMut⟩

/-- Intellectualist collapse of despair into heresy (`ST II-II, q. 20, aa. 2-3`): Claims despair is impossible without unbelief (*infidelitas*) and is *simpliciter* the gravest sin by species of object. -/
def MUT_DespairEntailsUnbeliefAndMaxGravity (M : II_II_Q17_Q20_DeSpeState) : Prop :=
  ¬ M.desperatioSineInfidelitatePossibilis ∧
  M.qualDesperatioMaxima.simpliciter () ∧
  M.qualDesperatioMaxima.secundumQuid .simpliciterExSpecieObiecti ()

theorem MUT_DespairEntailsUnbeliefAndMaxGravity_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_DespairEntailsUnbeliefAndMaxGravity M := by
  intro M hB hM
  exact hM.1 (thm_II_II_q20_a2 M hB).1

theorem MUT_DespairEntailsUnbeliefAndMaxGravity_counterfeit_sat :
    ∃ M_counter, MUT_DespairEntailsUnbeliefAndMaxGravity M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q17_Q20_DeSpeState := {
    baseState with
    desperatioSineInfidelitatePossibilis := False
    qualDesperatioMaxima := {
      simpliciter := fun _ => True
      secundumQuid := fun r _ => r = .simpliciterExSpecieObiecti
    }
  }
  have hMut : MUT_DespairEntailsUnbeliefAndMaxGravity M_counter := ⟨id, trivial, rfl⟩
  exact ⟨M_counter, hMut, fun hB => MUT_DespairEntailsUnbeliefAndMaxGravity_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.II_II_Q17_Q20_DeSpeMutants
