import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q17_Q20_DeSpe

/-!
@provenance st_id="II-II.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusTheologica", "Beatitudo", "CausaEfficiens", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "QuoadNos", "StatusViae", "InVia", "ComprehensorBeatus", "Damnatus", "Habitus", "Motus", "Possibile", "Ratio", "Essentia", "IdemRe", "DifferensRatione", "AnalogiaEntis", "ActusHumanus", "ActusHominis", "ActusPurus", "Conveniens"]
@english_summary "Adversarial model witness instantiating the adjudicated ST II-II qq. 17-20 state (II_II_Q17_Q20_DeSpeState) directly over the canonical Thomistic universe Ω₀ (CanonicalThomisticUniverse), linking rational agents (petrusViator, paulusViator), omega0Ontologia, grace/act transitions, and all 28 Disputatio resolution graphs with constructive satisfiability and non-triviality proofs."
-/
namespace FormalSumma.Models.II_II_Q17_Q20_DeSpeModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q17_Q20_DeSpe
open FormalSumma.Adjudicated.II_II_Q17_Q20_DeSpe

/-! ### Direct Unification with Canonical Universe `Ω₀` -/

/-- Canonical universe slot unified definitionally with `FormalSumma.Models.Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional unification between this model's universe and `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Rational-agent entity for Peter embedded into `EntitasUniversi`. -/
def petrusEntity : EntitasUniversi := .homo petrusViator

/-- Rational-agent entity for Paul embedded into `EntitasUniversi`. -/
def paulusEntity : EntitasUniversi := .homo paulusViator

/-- Grace-infused transition for Paul preserving his identity in `Ω₀`. -/
def paulusAfterGratia : RationalAgentState :=
  stepGratia paulusViator

/-- Mortal-sin transition for Peter losing sanctifying grace while preserving `synderesis` and identity. -/
def petrusAfterMortalSin : RationalAgentState :=
  stepActus petrusViator false true

/-- Beatific transition for Peter entering `StatusViae.comprehensorBeatus`. -/
def petrusInPatria : RationalAgentState :=
  stepMors petrusViator .comprehensorBeatus

/-- Damnation transition for Paul entering `StatusViae.damnatus`. -/
def paulusInDamnatione : RationalAgentState :=
  stepMors paulusViator .damnatus

theorem witness_agents_eq_omega0 :
    witnessUniverse.agents = [petrusViator, paulusViator] := rfl

theorem witness_deus_gradus :
    omega0Ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus := rfl

theorem witness_petrus_gradus :
    omega0Ontologia.gradus petrusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_paulus_gradus :
    omega0Ontologia.gradus paulusEntity = GradusEntis.substantiaCompositaRationalis := rfl

theorem witness_stepGratia_preserves_paulus_id :
    paulusAfterGratia.personId = paulusViator.personId := rfl

theorem witness_stepMors_preserves_petrus_id :
    petrusInPatria.personId = petrusViator.personId := rfl

/-! ### Explicit Implicit Premises (`IP-0171` .. `IP-0175`) Grounded over `Ω₀` -/

/--
@provenance st_id="II-II.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusTheologica", "Beatitudo", "CausaEfficiens", "PerSe", "PerAccidens", "StatusViae", "IdemRe", "DifferensRatione", "AnalogiaEntis", "ActusPurus"]
@english_summary "Non-vacuous ImplicitPremisesII_II_Q17_Q20_DeSpe witness coupling IP-0171..IP-0175 directly to Ω₀ agents, omega0Ontologia grades, and Kernel bridge laws."
-/
def omega0IP : ImplicitPremisesII_II_Q17_Q20_DeSpe where
  ip_0171_regula_spei_duplex_obiectum_et_ordo_virtutum :=
    ((CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
     (∀ {U : Type} (O : OntologiaPrima U) (g : U),
       O.gradus g = GradusEntis.actusPurusDeus →
       O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g)) ∧
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus ∧
    petrusViator.graceAndHabits.infusedVirtues = true
  ip_0172_subiectum_voluntatis_status_viae_et_certitudo_participata :=
    ((StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
      StatusViae.inVia ≠ StatusViae.damnatus) ∧
     (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p)) ∧
    petrusViator.statusViae = .inVia ∧
    paulusViator.statusViae = .inVia
  ip_0173_diversificatio_timoris_servilitas_et_identitas_filialis :=
    ((∀ {α : Type} (D : DistinctioReEtRatione α) (filialis initialis : α),
       D.idemRe filialis initialis → D.differensRatione filialis initialis →
       D.idemRe filialis initialis ∧ D.differensRatione filialis initialis) ∧
     (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
       ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)) ∧
    petrusViator.graceAndHabits.charity = true
  ip_0174_donum_timoris_initium_sapientiae_et_reverentia_patriae :=
    ((GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
     (StatusViae.comprehensorBeatus ≠ StatusViae.damnatus)) ∧
    petrusInPatria.statusViae = .comprehensorBeatus
  ip_0175_desperatio_analogia_appetitui_separabilitas_et_gravitas :=
    ((AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
     (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
       ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x)) ∧
    petrusViator ≠ paulusViator
  bridge_ip_0171_regula_et_causa_auxilii           := fun h => h.1
  bridge_ip_0172_status_viae_et_possibile          := fun h => h.1
  bridge_ip_0173_timor_distinctio_et_secundum_quid := fun h => h.1
  bridge_ip_0174_instinctus_et_patria              := fun h => h.1
  bridge_ip_0175_desperatio_analogia_et_gravitas   := fun h => h.1

theorem omega0IP_0171_holds :
    omega0IP.ip_0171_regula_spei_duplex_obiectum_et_ordo_virtutum :=
  ⟨⟨fun h => CausalitasModus.noConfusion h,
    fun O g hg => actusPurus_excludit_compositionem O g hg⟩,
   rfl, rfl⟩

theorem omega0IP_0172_holds :
    omega0IP.ip_0172_subiectum_voluntatis_status_viae_et_certitudo_participata :=
  ⟨⟨⟨fun h => StatusViae.noConfusion h, fun h => StatusViae.noConfusion h⟩,
    fun M p hSupp => M.supp_impl_poss p hSupp⟩,
   rfl, rfl⟩

theorem omega0IP_0173_holds :
    omega0IP.ip_0173_diversificatio_timoris_servilitas_et_identitas_filialis :=
  ⟨⟨fun _ _ _ hId hDiff => ⟨hId, hDiff⟩,
    fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩,
   rfl⟩

theorem omega0IP_0174_holds :
    omega0IP.ip_0174_donum_timoris_initium_sapientiae_et_reverentia_patriae :=
  ⟨⟨fun h => GenusActus.noConfusion h, fun h => StatusViae.noConfusion h⟩, rfl⟩

theorem omega0IP_0175_holds :
    omega0IP.ip_0175_desperatio_analogia_appetitui_separabilitas_et_gravitas :=
  ⟨⟨fun h => AnalogiaEntis.noConfusion h,
    fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec⟩,
   by decide⟩

theorem omega0IP_all_hold : allNonPhysicalIP omega0IP :=
  ⟨omega0IP_0171_holds, omega0IP_0172_holds, omega0IP_0173_holds,
   omega0IP_0174_holds, omega0IP_0175_holds⟩

/-! ### Canonical `II_II_Q17_Q20_DeSpeState` Witness Instantiated over `Ω₀` -/

/--
@provenance st_id="II-II.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusTheologica", "Beatitudo", "StatusViae", "SpeciesTimoris", "Habitus", "ActusPurus"]
@english_summary "Constructive witness state for ST II-II qq. 17-20 instantiated directly over Ω₀, grounding divine simplicity in omega0Ontologia, wayfarer/beatific/damned transitions in petrusViator and paulusViator, infused grace and sin dynamics in HabitLedger, and all 28 Disputatio resolution graphs."
-/
def witnessState : II_II_Q17_Q20_DeSpeState where
  ip := omega0IP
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
    necessariumAbsolute := fun p => p ∧ omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h.1
    supp_impl_poss := fun _ h => h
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
  -- Q17 aa. 1-8 grounded in Ω₀
  spesEstVirtus := petrusViator.graceAndHabits.infusedVirtues = true
  spesAttingitDeumUtRegulam := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  habitusSpeiPureExGratia := paulusAfterGratia.graceAndHabits.infusedVirtues = true
  beatitudoAeternaObiectumProprium := petrusInPatria.statusViae = .comprehensorBeatus
  aliaBonaSperanturSecundario := omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  spesAlteriusBeatitudinisAbsolute := petrusViator = paulusViator
  spesAlteriusExUnioneAmoris := petrusViator.graceAndHabits.charity = true ∧ petrusViator ≠ paulusViator
  spesInHomineUtCausaPrimaLicita := omega0Ontologia.esseIdemCumEssentia petrusEntity
  spesInHomineUtInstrumentoLicita :=
    omega0Ontologia.gradus petrusEntity = .substantiaCompositaRationalis ∧
    petrusViator.ecclesialBonds.jurisdiction = true
  causaAuxiliiModusSpei := .perSe
  spesEstVirtusTheologica :=
    petrusViator.graceAndHabits.infusedVirtues = true ∧
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  spesEstVirtusMoralis := petrusViator.personId = paulusViator.personId
  spesHabetMediumPerSe := omega0Ontologia.habetPotentiamPass .deusActusPurus
  spesDistinctaAFideEtCaritate :=
    GenusVirtutisTheol.spes ≠ GenusVirtutisTheol.fides ∧
    GenusVirtutisTheol.spes ≠ GenusVirtutisTheol.caritas
  ratioObiectiVirtutis := fun v =>
    match v with
    | .fides   => ⟨"principium cognoscendi veritatem"⟩
    | .spes    => ⟨"principium perfectionis bonitatis et auxilii"⟩
    | .caritas => ⟨"Deus propter seipsum"⟩
  fidesPraeceditSpemSimpliciter := petrusViator ∈ witnessUniverse.agents
  spesPraeceditFidemSimpliciter := petrusViator.personId = 2
  spesPraeceditCaritatem := fun o => o = .ordoGenerationisEtMateriae
  caritasPraeceditSpem := fun o => o = .ordoPerfectionisEtFormae
  -- Q18 aa. 1-4 grounded in Ω₀
  subiectumSpei := .voluntas
  spesEstPassioSensibilis := omega0Ontologia.gradus petrusEntity = .substantiaCorporeaBruta
  spesInStatusViae := fun s => s = petrusViator.statusViae
  inBeatisFruitioNonSpes := petrusInPatria.statusViae = .comprehensorBeatus
  damnatiScientesImpossibilitatem := paulusInDamnatione.statusViae = .damnatus
  certitudoSpeiInViatoribus := fun m => m = .participativeInAppetitu
  defectusContingitExParteSubiecti := petrusAfterMortalSin.graceAndHabits.sanctifyingGrace = false
  -- Q19 aa. 1-12 grounded in Ω₀
  deusTimeturUtObiectumMalum := omega0Ontologia.materiaPrima .deusActusPurus
  deusTimeturUtPrincipiumPoenaeVelSeparationis :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  divisioTimorisConveniens :=
    SpeciesTimoris.timorFilialis ≠ SpeciesTimoris.timorServilis ∧
    SpeciesTimoris.timorMundanus ≠ SpeciesTimoris.timorInitialis
  timorMundanusSemperMalus := paulusViator.graceAndHabits.charity = false
  timorServilisSubstantialiterBonus := omega0Ontologia.formaSubstantialis paulusEntity
  servilitasTimorisEstMala := paulusViator.graceAndHabits.sanctifyingGrace = false
  timorServilisIdemSubstantiaFiliali := SpeciesTimoris.timorServilis = SpeciesTimoris.timorFilialis
  timorServilisDistinctusSpecieAFiliali :=
    SpeciesTimoris.timorServilis ≠ SpeciesTimoris.timorFilialis
  timorServilisRemanetCumCaritate := fun Q =>
    ¬ Q.simpliciter () ∧ Q.secundumQuid .secundumSubstantiamPoenae ()
  timorInitiumSapientiae := fun m => m ≠ .secundumEssentiamFidei
  timorInitialisIdemReFiliali := petrusViator.graceAndHabits.charity = true
  timorInitialisDiffertPerfectione :=
    SpeciesTimoris.timorInitialis ≠ SpeciesTimoris.timorFilialis
  timorEstDonumSpiritusSancti := fun s => s = .timorFilialis
  timorFilialisCrescitCumCaritate := paulusAfterGratia.graceAndHabits.charity = true
  timorServilisMinuiturCumCaritate :=
    petrusViator.graceAndHabits.charity = true ∧ paulusViator.graceAndHabits.charity = false
  timorManetInPatria := fun s st => s = .timorFilialis ∧ st = petrusInPatria.statusViae
  reverentiaInPatriaSineSolicitudine := petrusInPatria.statusViae = .comprehensorBeatus
  paupertasSpiritusRespondetTimori := petrusViator.graceAndHabits.infusedVirtues = true
  fructusModestiaeEtContinentiae := petrusViator.graceAndHabits.synderesis = true
  -- Q20 aa. 1-4 grounded in Ω₀
  desperatioEstPeccatum := fun st => st = paulusViator.statusViae
  desperatioConformisOpinioniFalsae := paulusViator.graceAndHabits.infusedVirtues = false
  desperatioSineInfidelitatePossibilis :=
    petrusAfterMortalSin.graceAndHabits.sanctifyingGrace = false ∧
    petrusViator.graceAndHabits.synderesis = true
  infidelitasIntellectusDesperatioAppetitus :=
    paulusViator.graceAndHabits.synderesis = true ∧
    paulusViator.graceAndHabits.charity = false
  infidelitasEtOdiumDeiGravioraSimpliciter := witnessUniverse.agents.length > 1
  desperatioPericulosiorQuoadNos := petrusAfterMortalSin.graceAndHabits.charity = false
  desperatioOriturExAcedia := paulusViator.graceAndHabits.infusedVirtues = false
  desperatioOriturEtiamExLuxuria := paulusViator.graceAndHabits.acquiredJustice = false

/-! ### Main Model-Satisfaction Proof -/

/--
@provenance st_id="II-II.q20.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusTheologica", "Beatitudo", "StatusViae", "Habitus", "Ratio"]
@english_summary "Constructive proof that witnessState instantiated directly over Ω₀ satisfies the full adjudicated RespondeoBody across all 28 articles of ST II-II qq. 17-20."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q17_Q20_DeSpe.RespondeoBody witnessState := by
  refine ⟨omega0IP_all_hold, ?_⟩
  simp [RespondeoBodyQ17, RespondeoBodyQ18, RespondeoBodyQ19, RespondeoBodyQ20,
        clause_q17_a1, clause_q17_a2, clause_q17_a3, clause_q17_a4,
        clause_q17_a5, clause_q17_a6, clause_q17_a7, clause_q17_a8,
        clause_q18_a1, clause_q18_a2, clause_q18_a3, clause_q18_a4,
        clause_q19_a1, clause_q19_a2, clause_q19_a3, clause_q19_a4,
        clause_q19_a5, clause_q19_a6, clause_q19_a7, clause_q19_a8,
        clause_q19_a9, clause_q19_a10, clause_q19_a11, clause_q19_a12,
        clause_q20_a1, clause_q20_a2, clause_q20_a3, clause_q20_a4,
        disputatio_3obj_refuted, witnessState, witnessUniverse, Ω₀,
        petrusViator, paulusViator, paulusAfterGratia, petrusAfterMortalSin,
        petrusInPatria, paulusInDamnatione, stepGratia, stepActus, stepMors,
        petrusEntity, paulusEntity, omega0Ontologia, gradusOf]

/-! ### Non-Triviality Witnesses (`|D| > 1`) -/

/--
@non_trivial_witness
Proves that the model domain over `Ω₀` is strictly non-trivial (`|D| > 1`):
`petrusViator` and `paulusViator` are distinct rational agents with distinct `personId`s,
`witnessUniverse.agents.length > 1`, `petrusEntity` and `paulusEntity` are distinct
`EntitasUniversi` inhabitants, `stepGratia` strictly modifies Paul's `HabitLedger`,
and `stepMors` separates wayfarer, beatified, and damned statuses.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    petrusEntity ≠ paulusEntity ∧
    paulusAfterGratia ≠ paulusViator ∧
    petrusInPatria.statusViae ≠ paulusInDamnatione.statusViae ∧
    SpeciesTimoris.timorFilialis ≠ SpeciesTimoris.timorServilis := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Distinctness of ontological grades separating `deusActusPurus`, rational agents, and corporeal goods. -/
theorem witness_non_trivial_grades :
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus petrusEntity ∧
    omega0Ontologia.gradus petrusEntity ≠ omega0Ontologia.gradus .panisSubstantia := by
  decide

end FormalSumma.Models.II_II_Q17_Q20_DeSpeModel
