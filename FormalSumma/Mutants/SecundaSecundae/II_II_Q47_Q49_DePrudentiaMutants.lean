import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q47_Q49_DePrudentia

/-!
@provenance st_id="II-II.q47.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "Voluntas", "Finis", "SpeciesPrudentiae", "Peccator", "Sollicitudo", "Conveniens", "NecessariumAbsolute", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial objection and historical counter-position mutants for ST II-II qq. 47-49 (De Prudentia), each proved both refuted by RespondeoBody and counterfeit-satisfiable independently of the canonical model module."
-/
namespace FormalSumma.Mutants.II_II_Q47_Q49_DePrudentiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q47_Q49_DePrudentia
open FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia

/-- Local modal order over `Ω₀` used to construct counterfeit-satisfiable mutant states
without importing the canonical model file. -/
private def baseOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ ∀ x : EntitasUniversi, omega0Ontologia.esseIdemCumEssentia x
  necessariumExSuppositione := fun p => p ∧ petrusViator.graceAndHabits.synderesis = true
  conveniens                := fun p => p ∧ petrusViator.statusViae = StatusViae.inVia
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => ⟨h.1, rfl⟩
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h.1

/-- Local modal order collapsing fittingness (`conveniens`) into absolute necessity. -/
private def collapsedOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Bijective counterfeit Disputatio map for `II-II.q47.a6` that forces a numbered `ad`
reply onto objection 2 instead of answering it directly in the *respondeo*. -/
private def bijectiveDisputatioA6 : List DisputatioLink :=
  [ { articulus := ArticulusId.mk "II-II.q47.a6"
      obiectio  := 1
      responsio := some 1
      modus     := ModusResolutionis.refutedPremise }
  , { articulus := ArticulusId.mk "II-II.q47.a6"
      obiectio  := 2
      responsio := some 2
      modus     := ModusResolutionis.refutedPremise }
  , { articulus := ArticulusId.mk "II-II.q47.a6"
      obiectio  := 3
      responsio := some 3
      modus     := ModusResolutionis.refutedPremise }
  ]

/-- Local baseline state grounded in `Ω₀` for mutating individual doctrinal fields. -/
private def baseState : II_II_Q47_Q49_DePrudentiaState where
  ordoModalis := baseOrdoModalis
  ip          := defaultIP
  principiaPrimaPractica := {
    quoadSe  := petrusViator.graceAndHabits.synderesis = true
    quoadNos := paulusViator.graceAndHabits.synderesis = true
  }
  distinctioSpeciei := {
    idemRe           := fun _ _ => petrusViator.statusViae = paulusViator.statusViae
    differensRatione := fun a b => a ≠ b
  }
  inFacultate := {
    simpliciter  := fun f => f = PotentiaAnimae.ratioPractica
    secundumQuid := fun r f =>
      (r = RespectusPrudentiae.quoadMotumVoluntatis ∧ f = PotentiaAnimae.voluntas) ∨
      (r = RespectusPrudentiae.quoadPrincipiaUniversalia ∧ f = PotentiaAnimae.intellectusSpeculativus)
  }
  praestituitFinem := {
    simpliciter  := fun p => p = PrincipiumRegiminis.synderesis
    secundumQuid := fun r p =>
      r = RespectusPrudentiae.quoadEaQuaeSuntAdFinem ∧ p = PrincipiumRegiminis.prudentia
  }
  sollicitudoPertinet := {
    simpliciter  := fun m => m = ModusSollicitudinis.rectaVigilantia
    secundumQuid := fun r m =>
      r = RespectusPrudentiae.quoadSollicitudinemRectam ∧ m = ModusSollicitudinis.rectaVigilantia
  }
  statusMoralis := {
    simpliciter  := fun s => s = StatusMoralisPrudentiae.habensGratiam
    secundumQuid := fun r s =>
      (r = RespectusPrudentiae.quoadFinemParticularem ∧ s = StatusMoralisPrudentiae.peccator) ∨
      (r = RespectusPrudentiae.quoadStatumGratiae ∧ s = StatusMoralisPrudentiae.habensGratiam) ∨
      (r = RespectusPrudentiae.quoadAptitudinemNaturalem ∧ s = StatusMoralisPrudentiae.homoSecundumNaturam)
  }
  disputatioA6                        := disputatio_II_II_q47_a6
  disputatioA7                        := disputatio_II_II_q47_a7
  disputatioQ48A1                     := disputatio_II_II_q48_a1
  praesupponitRectitudinemAppetitus   := petrusViator.graceAndHabits.acquiredJustice = true
  ordinatActumHumanum                 := GenusActus.actusHumanus ≠ GenusActus.actusHominis
  formalObjectIsRectaRatioAgibilium   := ratioPrudentiae ≠ ratioFactibilis
  cognoscitUniversalia                := petrusViator.graceAndHabits.synderesis = true
  cognoscitSingularia                 := omega0Ontologia.materiaPrima (EntitasUniversi.homo petrusViator)
  dirigitContingentiaAgibilia         := petrusViator.statusViae = StatusViae.inVia
  utiturVisCogitativa                 := omega0Ontologia.formaSubstantialis (EntitasUniversi.homo petrusViator)
  estHabitusOperativus                := (stepActus petrusViator true false).personId = petrusViator.personId
  estVirtus                           := petrusViator.graceAndHabits.acquiredJustice = true
  facitBonumHabentemEtOpus            := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  confertRectumUsum                   := petrusViator.graceAndHabits.charity = true
  arsConfertSolamFacultatem           := ratioFactibilis ≠ ratioPrudentiae
  arsNonConfertRectumUsum             := paulusViator.graceAndHabits.charity = false
  estVirtusSpecialis                  := ratioPrudentiae ≠ ratioVirtutisMoralis
  estVirtusIntellectualis             := PotentiaAnimae.ratioPractica ≠ PotentiaAnimae.appetitusSensitivus
  nonEstArsNecScientia                := ratioPrudentiae ≠ ratioSpeculabilis
  distinctaAVirtutibusMoralibus       := ratioPrudentiae ≠ ratioVirtutisMoralis
  prudentiaDisponitEaQuaeSuntAdFinem  := PrincipiumRegiminis.prudentia ≠ PrincipiumRegiminis.synderesis
  constituitMediumRationis            := MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei
  moralisVirtusConformaturRationi     := petrusViator.graceAndHabits.acquiredJustice = true
  mediumRationisQualificatumImperio   := ActusPrudentiae.praeceptum ≠ ActusPrudentiae.consilium
  habetConsilium                      := ActusPrudentiae.consilium = ActusPrudentiae.consilium
  habetIudicium                       := ActusPrudentiae.iudicium = ActusPrudentiae.iudicium
  habetPraeceptum                     := ActusPrudentiae.praeceptum = ActusPrudentiae.praeceptum
  praeceptumEstActusPrincipalis       := ActusPrudentiae.praeceptum ≠ ActusPrudentiae.consilium
  consiliumNonEstPrincipalis          := ActusPrudentiae.consilium ≠ ActusPrudentiae.praeceptum
  iudiciumNonEstPrincipalis           := ActusPrudentiae.iudicium ≠ ActusPrudentiae.praeceptum
  vigilantiaAdExecutionem             := ModusSollicitudinis.rectaVigilantia ≠ ModusSollicitudinis.inordinataAnxietas
  extenditurAdRegimenMultitudinis     := petrusViator.ecclesialBonds.jurisdiction = true
  qualificataQuoadRegimenMultitudinis := petrusViator ≠ paulusViator
  bonumPropriumOrdinaturAdCommune     := SpeciesPrudentiae.monastica ≠ SpeciesPrudentiae.regnativa
  monasticaAdBonumProprium            := SpeciesPrudentiae.monastica ≠ SpeciesPrudentiae.oeconomica
  oeconomicaAdBonumDomesticum         := paulusViator.ecclesialBonds.matrimony = true
  regnativaAdBonumCommune             := petrusViator.ecclesialBonds.jurisdiction = true
  eademSpecie                         := fun a b => a = b
  eademSpecieImplIdemBonumFormale     := SpeciesPrudentiae.monastica ≠ SpeciesPrudentiae.regnativa
  prudentiaRegnativaInPrincipibus     := petrusViator.ecclesialBonds.jurisdiction = true
  prudentiaPoliticaInSubditis         := paulusViator.statusViae = StatusViae.inVia
  subditiParticipativeObediuntRatione := paulusViator.graceAndHabits.synderesis = true
  peccatorNonHabetVeramPerfectam      := paulusViator.graceAndHabits.sanctifyingGrace = false
  peccatorPotestHabereFalsam          := paulusViator.graceAndHabits.charity = false
  peccatorPotestHabereImperfectam     := paulusViator.graceAndHabits.synderesis = true
  perfectaExcluditVitiumContraFinem   := GradusVeritatisPrudentiae.prudentiaVeraPerfecta ≠
                                         GradusVeritatisPrudentiae.prudentiaFalsa
  gratiamHabensHabetCaritatem         := petrusViator.graceAndHabits.charity = true
  gratiamHabensHabetInfusam           := petrusViator.graceAndHabits.infusedVirtues = true
  gratiamHabensPotestCarereExpedita   := (stepGratia paulusViator).graceAndHabits.acquiredJustice = false
  acquisitaExDoctrinaEtExperientia    := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  nonPerditurPerSePerOblivionem       := CausalitasModus.perSe ≠ CausalitasModus.perAccidens
  conservaturPerRectitudinemAppetitus := petrusViator.graceAndHabits.acquiredJustice = true
  impediturPerAccidensPerOblivionem   := CausalitasModus.perAccidens ≠ CausalitasModus.perSe
  corrumpiturPerSePerPassiones        := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  assignatioTripartitaConvenit        := GenusPartisVirtutis.integralis ≠ GenusPartisVirtutis.subiectiva
  habetGenusIntegralis                := GenusPartisVirtutis.integralis ≠ GenusPartisVirtutis.potentialis
  habetGenusSubiectiva                := GenusPartisVirtutis.subiectiva ≠ GenusPartisVirtutis.integralis
  habetGenusPotentialis               := GenusPartisVirtutis.potentialis ≠ GenusPartisVirtutis.subiectiva
  parsSubiectivaMonastica             := SpeciesPrudentiae.monastica = SpeciesPrudentiae.monastica
  parsSubiectivaOeconomica            := SpeciesPrudentiae.oeconomica = SpeciesPrudentiae.oeconomica
  parsSubiectivaRegnativa             := SpeciesPrudentiae.regnativa = SpeciesPrudentiae.regnativa
  parsSubiectivaPolitica              := SpeciesPrudentiae.politica = SpeciesPrudentiae.politica
  parsSubiectivaMilitaris             := SpeciesPrudentiae.militaris = SpeciesPrudentiae.militaris
  parsPotentialisEubulia              := ParsPotentialisPrudentiae.eubulia ≠ ParsPotentialisPrudentiae.synesis
  parsPotentialisSynesis              := ParsPotentialisPrudentiae.synesis ≠ ParsPotentialisPrudentiae.gnome
  parsPotentialisGnome                := ParsPotentialisPrudentiae.gnome ≠ ParsPotentialisPrudentiae.eubulia
  parsIntegralisMemoria               := ParsIntegralisPrudentiae.memoria = ParsIntegralisPrudentiae.memoria
  memoriaExPraeteritisContingentia    := (stepActus petrusViator false false).personId = petrusViator.personId
  parsIntegralisIntellectus           := ParsIntegralisPrudentiae.intellectus = ParsIntegralisPrudentiae.intellectus
  intellectusNonEstPotentiaNuda       := ParsIntegralisPrudentiae.intellectus ≠ ParsIntegralisPrudentiae.ratio
  intellectusRectaAestimatioFinis     := petrusViator.graceAndHabits.synderesis = true
  intellectusSecundumQuidFinium       := RespectusPrudentiae.quoadIntellectumFinium =
                                         RespectusPrudentiae.quoadIntellectumFinium
  parsIntegralisDocilitas             := ParsIntegralisPrudentiae.docilitas = ParsIntegralisPrudentiae.docilitas
  docilitasDiscitAbExpertis           := ParsIntegralisPrudentiae.docilitas ≠ ParsIntegralisPrudentiae.solertia
  parsIntegralisSolertia              := ParsIntegralisPrudentiae.solertia = ParsIntegralisPrudentiae.solertia
  solertiaInventioPrompta             := ParsIntegralisPrudentiae.solertia ≠ ParsIntegralisPrudentiae.docilitas
  parsIntegralisRatio                 := ParsIntegralisPrudentiae.ratio = ParsIntegralisPrudentiae.ratio
  ratioNonEstPotentiaNuda             := ParsIntegralisPrudentiae.ratio ≠ ParsIntegralisPrudentiae.intellectus
  ratioBonusUsusInConsilio            := ActusPrudentiae.consilium ≠ ActusPrudentiae.iudicium
  parsIntegralisProvidentia           := ParsIntegralisPrudentiae.providentia = ParsIntegralisPrudentiae.providentia
  providentiaOrdinatAdFuturumFinem    := (stepMors petrusViator StatusViae.comprehensorBeatus).statusViae =
                                         StatusViae.comprehensorBeatus
  providentiaEstParsPrincipalis       := ParsIntegralisPrudentiae.providentia ≠ ParsIntegralisPrudentiae.memoria
  providentiaNonEstDivina             := EntitasUniversi.homo petrusViator ≠ EntitasUniversi.deusActusPurus
  providentiaSecundumQuidContingens   := RespectusPrudentiae.quoadProvidentiamContingens =
                                         RespectusPrudentiae.quoadProvidentiamContingens
  parsIntegralisCircumspectio         := ParsIntegralisPrudentiae.circumspectio = ParsIntegralisPrudentiae.circumspectio
  circumspectioAttenditCircumstantias := RespectusPrudentiae.quoadCircumstantias =
                                         RespectusPrudentiae.quoadCircumstantias
  circumspectioBonumConvenitFini      := omega0Ontologia.gradus (EntitasUniversi.homo petrusViator) =
                                         GradusEntis.substantiaCompositaRationalis
  circumspectioSecundumQuid           := ParsIntegralisPrudentiae.circumspectio ≠ ParsIntegralisPrudentiae.cautio
  parsIntegralisCautio                := ParsIntegralisPrudentiae.cautio = ParsIntegralisPrudentiae.cautio
  cautioDiscernitMalumLatens          := (stepActus petrusViator false true).characters = petrusViator.characters
  cautioEvitatImpedimenta             := ParsIntegralisPrudentiae.cautio ≠ ParsIntegralisPrudentiae.providentia

/-! ### Mutant 1: `II-II.q47.a1` Objection 1 (Prudence in the Will) -/

/-- Objection mutant (`II-II.q47.a1`, Obj. 1): places prudence *simpliciter* in the will. -/
def OBJ_Q47_A1_PrudentiaInVoluntate (M : II_II_Q47_Q49_DePrudentiaState) : Prop :=
  M.inFacultate.simpliciter PotentiaAnimae.voluntas

theorem OBJ_Q47_A1_PrudentiaInVoluntate_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia.RespondeoBody M →
      ¬ OBJ_Q47_A1_PrudentiaInVoluntate M := by
  intro M hB hM
  exact (thm_II_II_q47_a1 M hB).2.1 hM

theorem OBJ_Q47_A1_PrudentiaInVoluntate_counterfeit_sat :
    ∃ M_counter, OBJ_Q47_A1_PrudentiaInVoluntate M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia.RespondeoBody M_counter := by
  let M_counter : II_II_Q47_Q49_DePrudentiaState :=
    { baseState with
      inFacultate := { baseState.inFacultate with
        simpliciter := fun f => f = PotentiaAnimae.voluntas } }
  have hM : OBJ_Q47_A1_PrudentiaInVoluntate M_counter := rfl
  exact ⟨M_counter, hM, fun hB => OBJ_Q47_A1_PrudentiaInVoluntate_refuted M_counter hB hM⟩

/-! ### Mutant 2: `II-II.q47.a6` Objection (Prudence Appoints the Moral End *Simpliciter*) -/

/-- Objection mutant (`II-II.q47.a6`): claims prudence appoints the end *simpliciter* to moral virtues. -/
def OBJ_Q47_A6_PrudentiaPraestituitFinem (M : II_II_Q47_Q49_DePrudentiaState) : Prop :=
  M.praestituitFinem.simpliciter PrincipiumRegiminis.prudentia

theorem OBJ_Q47_A6_PrudentiaPraestituitFinem_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia.RespondeoBody M →
      ¬ OBJ_Q47_A6_PrudentiaPraestituitFinem M := by
  intro M hB hM
  exact (thm_II_II_q47_a6 M hB).1 hM

theorem OBJ_Q47_A6_PrudentiaPraestituitFinem_counterfeit_sat :
    ∃ M_counter, OBJ_Q47_A6_PrudentiaPraestituitFinem M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia.RespondeoBody M_counter := by
  let M_counter : II_II_Q47_Q49_DePrudentiaState :=
    { baseState with
      praestituitFinem := { baseState.praestituitFinem with
        simpliciter := fun p => p = PrincipiumRegiminis.prudentia } }
  have hM : OBJ_Q47_A6_PrudentiaPraestituitFinem M_counter := rfl
  exact ⟨M_counter, hM, fun hB => OBJ_Q47_A6_PrudentiaPraestituitFinem_refuted M_counter hB hM⟩

/-! ### Mutant 3: `II-II.q47.a11` Objection (Collapse of Private and Civic Prudence) -/

/-- Objection mutant (`II-II.q47.a11`): collapses `monastica` and `regnativa` into the same species. -/
def OBJ_Q47_A11_MonasticaEademSpecieRegnativa (M : II_II_Q47_Q49_DePrudentiaState) : Prop :=
  M.eademSpecie SpeciesPrudentiae.monastica SpeciesPrudentiae.regnativa

theorem OBJ_Q47_A11_MonasticaEademSpecieRegnativa_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia.RespondeoBody M →
      ¬ OBJ_Q47_A11_MonasticaEademSpecieRegnativa M := by
  intro M hB hM
  exact (thm_II_II_q47_a11 M hB).2.2.2.2.1 hM

theorem OBJ_Q47_A11_MonasticaEademSpecieRegnativa_counterfeit_sat :
    ∃ M_counter, OBJ_Q47_A11_MonasticaEademSpecieRegnativa M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia.RespondeoBody M_counter := by
  let M_counter : II_II_Q47_Q49_DePrudentiaState :=
    { baseState with
      eademSpecie := fun _ _ => petrusViator.statusViae = paulusViator.statusViae }
  have hM : OBJ_Q47_A11_MonasticaEademSpecieRegnativa M_counter := rfl
  exact ⟨M_counter, hM, fun hB => OBJ_Q47_A11_MonasticaEademSpecieRegnativa_refuted M_counter hB hM⟩

/-! ### Mutant 4: `II-II.q47.a13` Objection (Sinner Possesses True Prudence *Simpliciter*) -/

/-- Objection mutant (`II-II.q47.a13`): claims sinners possess true and perfect prudence *simpliciter*. -/
def OBJ_Q47_A13_PeccatorHabetPrudentiamSimpliciter (M : II_II_Q47_Q49_DePrudentiaState) : Prop :=
  M.statusMoralis.simpliciter StatusMoralisPrudentiae.peccator

theorem OBJ_Q47_A13_PeccatorHabetPrudentiamSimpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia.RespondeoBody M →
      ¬ OBJ_Q47_A13_PeccatorHabetPrudentiamSimpliciter M := by
  intro M hB hM
  exact (thm_II_II_q47_a13 M hB).2.1 hM

theorem OBJ_Q47_A13_PeccatorHabetPrudentiamSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_Q47_A13_PeccatorHabetPrudentiamSimpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia.RespondeoBody M_counter := by
  let M_counter : II_II_Q47_Q49_DePrudentiaState :=
    { baseState with
      statusMoralis := { baseState.statusMoralis with
        simpliciter := fun _ => paulusViator.graceAndHabits.synderesis = true } }
  have hM : OBJ_Q47_A13_PeccatorHabetPrudentiamSimpliciter M_counter := rfl
  exact ⟨M_counter, hM, fun hB => OBJ_Q47_A13_PeccatorHabetPrudentiamSimpliciter_refuted M_counter hB hM⟩

/-! ### Mutant 5: Structural Disputatio Counter-Position (Bijective `II-II.q47.a6`) -/

/-- Counter-position mutant (`II-II.q47.a6`): forces a bijection between objections and numbered
replies instead of preserving direct *respondeo* resolution of `OBJ_2`. -/
def MUT_BijectiveDisputatioA6 (M : II_II_Q47_Q49_DePrudentiaState) : Prop :=
  numResponsiones M.disputatioA6 = M.disputatioA6.length

theorem MUT_BijectiveDisputatioA6_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia.RespondeoBody M →
      ¬ MUT_BijectiveDisputatioA6 M := by
  intro M hB hM
  have hLt : numResponsiones M.disputatioA6 < M.disputatioA6.length :=
    (thm_II_II_q47_a6 M hB).2.2.2.2.2.2.2.1
  exact Nat.ne_of_lt hLt hM

theorem MUT_BijectiveDisputatioA6_counterfeit_sat :
    ∃ M_counter, MUT_BijectiveDisputatioA6 M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia.RespondeoBody M_counter := by
  let M_counter : II_II_Q47_Q49_DePrudentiaState :=
    { baseState with disputatioA6 := bijectiveDisputatioA6 }
  have hM : MUT_BijectiveDisputatioA6 M_counter := rfl
  exact ⟨M_counter, hM, fun hB => MUT_BijectiveDisputatioA6_refuted M_counter hB hM⟩

/-! ### Mutant 6: Historical Modal Collapse (`II-II.q48.a1` Tripartite Division as Absolute Necessity) -/

/-- Counter-position mutant (`II-II.q48.a1`): collapses fittingness (*ex convenientia*) of the
tripartite division of parts of prudence into absolute metaphysical necessity. -/
def MUT_AssignatioTripartitaNecessaria (M : II_II_Q47_Q49_DePrudentiaState) : Prop :=
  M.ordoModalis.necessariumAbsolute M.assignatioTripartitaConvenit

theorem MUT_AssignatioTripartitaNecessaria_refuted :
    ∀ M, FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia.RespondeoBody M →
      ¬ MUT_AssignatioTripartitaNecessaria M := by
  intro M hB hM
  exact (thm_II_II_q48_a1 M hB).1.2.1 hM

theorem MUT_AssignatioTripartitaNecessaria_counterfeit_sat :
    ∃ M_counter, MUT_AssignatioTripartitaNecessaria M_counter ∧
      ¬ FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia.RespondeoBody M_counter := by
  let M_counter : II_II_Q47_Q49_DePrudentiaState :=
    { baseState with ordoModalis := collapsedOrdoModalis }
  have hM : MUT_AssignatioTripartitaNecessaria M_counter := by
    dsimp [MUT_AssignatioTripartitaNecessaria, M_counter, baseState, collapsedOrdoModalis]
    decide
  exact ⟨M_counter, hM, fun hB => MUT_AssignatioTripartitaNecessaria_refuted M_counter hB hM⟩

end FormalSumma.Mutants.II_II_Q47_Q49_DePrudentiaMutants
