import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q68_Q70_DeBaptismoEtConfirmatione

/-!
@provenance st_id="III.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Intentio", "Gratia", "Virtus", "Habitus", "IusNaturale", "CharacterSacramentalis", "Simpliciter", "SecundumQuid"]
@english_summary "Independent adversarial mutant suite (6 OBJ_/MUT_ counter-positions) for III_Q68_Q70_DeBaptismoEtConfirmatione (ST III, qq. 68-70), proving both refutation by RespondeoBody and counterfeit satisfiability without importing the canonical Model file."
-/

namespace FormalSumma.Mutants.III_Q68_Q70_DeBaptismoEtConfirmationeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q68_Q70_DeBaptismoEtConfirmatione
open FormalSumma.Adjudicated.III_Q68_Q70_DeBaptismoEtConfirmatione

/-- Local baseline modal structure independent of the Model file, used solely to build counterfeit
carrier states for `*_counterfeit_sat` witnesses. -/
private def counterfeitOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p ∧ Ω₀.eucharistia = true
  conveniens                := fun p => p ∧ Ω₀.dimensioSust = true
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h.1

/-- Local neutral carrier state grounded in `Ω₀` (intentionally NOT claimed to satisfy
`RespondeoBody`) from which each mutant flips its targeted field to exhibit a counterfeit model. -/
private def counterfeitBase : III_Q68_Q70_DeBaptismoEtConfirmationeState where
  ip := suspendedIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := counterfeitOrdoModalis
  triplexBaptismus := ⟨⟨"signum"⟩, ⟨"character"⟩, ⟨"gratia"⟩⟩
  peccator   := .homo paulusViator
  parvulus   := .homo paulusViator
  amens      := .homo paulusViator
  baptizatus := .homo petrusViator
  fictus     := .homo paulusViator
  causaInstrumentalBapt := ModusCausalitatisSacramentalis.causaPrincipalis
  iusCustodiaeParentum  := SpeciesIuris.iusPositivum
  statusBaptizatiInVia  := StatusViae.damnatus
  predMedicinaPeccatoris    := ⟨fun _ => False, fun _ _ => False⟩
  predIntentioParvuli       := ⟨fun _ => False, fun _ _ => False⟩
  predFidesEtConscParvuli   := ⟨fun _ => False, fun _ _ => False⟩
  predAmentiaEtBruta        := ⟨fun _ => False, fun _ _ => False⟩
  predRemotioPoenae         := ⟨fun _ => False, fun _ _ => False⟩
  predAequalitasEffectus    := ⟨fun _ => False, fun _ _ => False⟩
  predInduereChristum       := ⟨fun _ => False, fun _ _ => False⟩
  predConcursusReviviscent  := ⟨fun _ => False, fun _ _ => False⟩
  omnesTenenturAdBaptismum                       := False
  salusSineChristoPossibilis                     := False
  sacramentumBaptismiSemperAnteChristumNecess    := False
  fidesInChristumSemperNecessaria                := False
  parentesBaptizatiTransfunduntOriginale         := False
  sanctificatiInUteroAccipiuntCharacterem        := False
  salusSineBaptismoReEtVotoPossibilis            := False
  salusPerGenusBaptismiPossibilis                := fun _ => False
  deusAlligavitVirtutemSacramentisVisibilibus    := False
  martyriumContinetPlenamVirtutemBaptismi        := False
  baptismusFlaminisSemperTollitOmnemPoenam       := False
  baptismusParvulorumDifferendus                 := False
  baptismusAdultorumRegulatimDifferendus         := False
  periculumMortisVelPlenaInstructioTollitMoram   := False
  differreUltraTempusStatutumSineCausaPeccatum   := False
  baptismusImpeditPeccataFuturaPerGratiam        := False
  baptizandiSunt                                 := fun _ => False
  voluntasPeccandiImpeditUnionemCumChristo       := False
  signumSacramentaleFalsumInPermanente           := False
  characterInPermanenteDisponitAdGratiam         := False
  operaSatisfactoriaBaptizatisImponenda          := False
  passioChristiPleneSatisfecitProBaptizatis      := False
  exercitiaFaciliaProNoviterBaptizatisLicita     := False
  restitutioProximoBaptizatoIniungenda           := False
  confessioRequisitaAnteBaptismum                := fun _ => False
  baptismusEstIanuaSacramentorum                 := False
  confessioExDevotioneAudiendaAdInstructionem    := False
  intentioSuscipiendiRequiriturInAdulto          := False
  passioIustificationisEstViolenta               := False
  adultusSineIntentioneRebaptizandus             := False
  rectaFidesNecessariaAdGratiamBaptismi          := False
  rectaFidesNecessariaAdCharacteremBaptismi      := False
  sacramentumPerficiturVirtuteDei                := False
  licetConferreBaptismumPermanentiInInfidelitate := False
  pueriSuntBaptizandi                            := False
  pueriContrahuntPeccatumOriginale               := False
  pueriPossuntAccipereGratiamPerChristum         := False
  infidelitasParentumPostBaptismumNocetParvulo   := False
  pueriInfideliumCumUsuRationisPossuntSponte     := False
  pueriInfideliumSineUsuRationisInvitisParentib  := False
  puerSubCuraParentumSecundumIusNaturale         := False
  servitusCivilisTollitIusNaturale               := False
  puerInUteroExistensPotestBaptizari             := False
  contactioSensibilisAquaeInCorporeNecessaria    := False
  animaEtCorpusInfantisDistinctaAMatre           := False
  licetOccidereMatremUtBaptizeturPuer            := False
  parsEgressaInPericuloMortisBaptizanda          := False
  amentesBaptizandiSecundumStatum                := fun _ => False
  desideriumPraecedensInSanitateDeterminat       := False
  dormientesOrdinarieBaptizandi                  := False
  omniaPeccataOriginaliaEtActualiaTolluntur      := False
  passioChristiEstUniversaleRemedium             := False
  baptismusRemittitPeccataFutura                 := False
  baptizatusLiberaturAbOmniReatuPoenaeCoramDeo   := False
  aquaSignificatAblutionemEtRefrigerationem      := False
  baptismusTollitPoenamForiHumani                := False
  baptismusAufertPoenalitatesVitaePraesStatim    := False
  baptismusAuferetPoenalitatesInResurrectione    := False
  conformatioChristoPatientiAnteGloriamConven    := False
  gratiaEtVirtutesConferunturPerBaptismum        := False
  iamHabensGratiamPerVotumAccipitPlenitudinem    := False
  concupiscentiaRemanensTollitHabitumVirtutis    := False
  incorporatioChristoEstEffectusBaptismi         := False
  illuminatioSpiritualisEstEffectusBaptismi      := False
  fecunditasBonorumOperumEstEffectusBaptismi     := False
  fecunditasSignificatGenerationemActivamAliorum := False
  parvuliRecipiuntGratiamEtVirtutesInBaptismo    := False
  parvuliHabentVirtutesQuoadHabitumNonActum      := False
  parvuliSuscipiuntSolumCharacteremSineGratia    := False
  intentioCarnalisOfferentiumImpeditGratiam      := False
  baptismusAperitIanuamRegniCaelestis            := False
  baptismusApplicatVirtutemPassionisChristi      := False
  baptizatiAntePassionemStatimIntraverunt        := False
  characterSacramentalisAequalisInOmnibus        := False
  gratiaInParvulisAequalis                       := False
  gratiaInAdultisSecundumDispositionem           := False
  diversitasCapacitatisNaturalisDiversificatGrat := False
  fictioImpeditEffectumGratiae                   := False
  fictioImpeditImpressionemCharacteris           := False
  peccatumVenialeInducitFictionem                := False
  recedenteFictioneBaptismusConsequiturEffectum  := False
  baptismusImpeditusEstOpusMortuumIrrevocabile   := False
  baptismusReviviscensTollitPeccataPosteaCommissa := False
  circumcisioPraeparatoriaEtFigurativaBaptismi   := False
  nubemEtMareFueruntSacramenta                   := False
  baptismusIoannisSuperfluusPropterCircumcis     := False
  circumcisioConvenientiModoInstitutaInAbraham   := False
  statimPostPeccatumPrimiHominisDebuitInstitui   := False
  circumcisioDebuitDariOmnibusGentibus           := False
  circumcisioMaribusTantumConveniens             := False
  ritusCircumcisionisConveniens                  := False
  circumcisioInMembroGenerationisConveniens      := False
  cultellusPetrinusDeNecessitateSacramenti       := False
  octavusDiesDeNecessitatePraeceptiNonValidit    := False
  circumcisioConferebatGratiamIustificantem      := False
  circumcisioExOpereOperatoUtBaptismus           := False
  circumcisioImprimebatCharacterem               := False
  circumcisioStatimAperiebatIanuamCaeli          := False
  circumcisioAdultisRemittebatOmnemPoenam        := False
  obiectioHold  := fun _ _ => petrusViator ≠ paulusViator
  sedContraHold := fun _ _ => False
  respondeoHold := fun _ => False
  responsioHold := fun _ _ => False
  nexusResolvit := fun _ => False

/-! ### Mutant 1: Salvation Without Baptism in Reality or Desire (`ST III, q. 68, a. 2`) -/

/-- Counter-position claiming a person can be saved without Baptism either in reality (`re`)
or in desire (`voto`), denying universal necessity of means. -/
def MUT_Pelagian_SalusSineBaptismo (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.salusSineBaptismoReEtVotoPossibilis

theorem MUT_Pelagian_SalusSineBaptismo_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Pelagian_SalusSineBaptismo M := by
  intro M hB hMut
  exact (thm_III_q68_a2 M hB).2.1 hMut

theorem MUT_Pelagian_SalusSineBaptismo_counterfeit_sat :
    ∃ M_counter, MUT_Pelagian_SalusSineBaptismo M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q68_Q70_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with salusSineBaptismoReEtVotoPossibilis := Ω₀.eucharistia = true }
  have hSat : MUT_Pelagian_SalusSineBaptismo M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => MUT_Pelagian_SalusSineBaptismo_refuted M_counter hB hSat⟩

/-! ### Mutant 2: Forced Baptism of Unbelievers' Children (`ST III, q. 68, a. 10`) -/

/-- Objection counter-position (`III.q68.a10`) claiming children of unbelievers lacking the use
of reason should be baptized against their parents' will, overriding *ius naturale*. -/
def OBJ_Baptismus_InvitisParentibus (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.pueriInfideliumSineUsuRationisInvitisParentib

theorem OBJ_Baptismus_InvitisParentibus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Baptismus_InvitisParentibus M := by
  intro M hB hMut
  exact (thm_III_q68_a10 M hB).2.2.1 hMut

theorem OBJ_Baptismus_InvitisParentibus_counterfeit_sat :
    ∃ M_counter, OBJ_Baptismus_InvitisParentibus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q68_Q70_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with pueriInfideliumSineUsuRationisInvitisParentib := Ω₀.dimensioSust = true }
  have hSat : OBJ_Baptismus_InvitisParentibus M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => OBJ_Baptismus_InvitisParentibus_refuted M_counter hB hSat⟩

/-! ### Mutant 3: Violent Justification Without Adult Intention (`ST III, q. 68, a. 7`) -/

/-- Counter-position claiming adult Baptism requires no voluntary intention to receive the
sacrament, treating justification as a violent passive motion. -/
def MUT_ViolentJustification_NoAdultIntention (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  ¬ M.intentioSuscipiendiRequiriturInAdulto ∧ M.passioIustificationisEstViolenta

theorem MUT_ViolentJustification_NoAdultIntention_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_ViolentJustification_NoAdultIntention M := by
  intro M hB hMut
  exact hMut.1 (thm_III_q68_a7 M hB).2.1

theorem MUT_ViolentJustification_NoAdultIntention_counterfeit_sat :
    ∃ M_counter, MUT_ViolentJustification_NoAdultIntention M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q68_Q70_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with
      intentioSuscipiendiRequiriturInAdulto := petrusViator = paulusViator
      passioIustificationisEstViolenta := Ω₀.eucharistia = true }
  have hSat : MUT_ViolentJustification_NoAdultIntention M_counter := ⟨omega0_non_trivial_agents, rfl⟩
  exact ⟨M_counter, hSat, fun hB => MUT_ViolentJustification_NoAdultIntention_refuted M_counter hB hSat⟩

/-! ### Mutant 4: Infants Receiving Character Only Without Grace (`ST III, q. 69, a. 6`) -/

/-- Objection counter-position (`III.q69.a6`) claiming baptized infants receive only the
sacramental character without sanctifying grace and infused virtues. -/
def OBJ_Parvuli_SolumCharacterSineGratia (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.parvuliSuscipiuntSolumCharacteremSineGratia

theorem OBJ_Parvuli_SolumCharacterSineGratia_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Parvuli_SolumCharacterSineGratia M := by
  intro M hB hMut
  exact (thm_III_q69_a6 M hB).2.2.2.1 hMut

theorem OBJ_Parvuli_SolumCharacterSineGratia_counterfeit_sat :
    ∃ M_counter, OBJ_Parvuli_SolumCharacterSineGratia M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q68_Q70_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with parvuliSuscipiuntSolumCharacteremSineGratia := petrusViator ≠ paulusViator }
  have hSat : OBJ_Parvuli_SolumCharacterSineGratia M_counter := omega0_non_trivial_agents
  exact ⟨M_counter, hSat, fun hB => OBJ_Parvuli_SolumCharacterSineGratia_refuted M_counter hB hSat⟩

/-! ### Mutant 5: Insincerity (*Fictio*) Blocking the Character Irrevocably (`ST III, q. 69, aa. 9-10`) -/

/-- Counter-position holding that insincerity (*fictio*) prevents the sacramental character itself
and renders Baptism an irrevocably dead work incapable of reviviscence. -/
def MUT_Fictio_ImpeditCharacterem (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.fictioImpeditImpressionemCharacteris ∧ M.baptismusImpeditusEstOpusMortuumIrrevocabile

theorem MUT_Fictio_ImpeditCharacterem_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Fictio_ImpeditCharacterem M := by
  intro M hB hMut
  exact (thm_III_q69_a9 M hB).2.2.1 hMut.1

theorem MUT_Fictio_ImpeditCharacterem_counterfeit_sat :
    ∃ M_counter, MUT_Fictio_ImpeditCharacterem M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q68_Q70_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with
      fictioImpeditImpressionemCharacteris := petrusViator.characters.baptism = true
      baptismusImpeditusEstOpusMortuumIrrevocabile := paulusViator.characters.baptism = true }
  have hSat : MUT_Fictio_ImpeditCharacterem M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hSat, fun hB => MUT_Fictio_ImpeditCharacterem_refuted M_counter hB hSat⟩

/-! ### Mutant 6: Circumcision Conferring Grace *Ex Opere Operato* (`ST III, q. 70, a. 4`) -/

/-- Objection counter-position (`III.q70.a4`) claiming Old Law circumcision conferred grace
*ex opere operato* identically with Baptism and imprinted a sacramental character. -/
def OBJ_Circumcisio_ExOpereOperato (M : III_Q68_Q70_DeBaptismoEtConfirmationeState) : Prop :=
  M.circumcisioExOpereOperatoUtBaptismus ∧ M.circumcisioImprimebatCharacterem

theorem OBJ_Circumcisio_ExOpereOperato_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Circumcisio_ExOpereOperato M := by
  intro M hB hMut
  exact (thm_III_q70_a4 M hB).2.2.1 hMut.1

theorem OBJ_Circumcisio_ExOpereOperato_counterfeit_sat :
    ∃ M_counter, OBJ_Circumcisio_ExOpereOperato M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q68_Q70_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with
      circumcisioExOpereOperatoUtBaptismus := Ω₀.eucharistia = true
      circumcisioImprimebatCharacterem := Ω₀.dimensioSust = true }
  have hSat : OBJ_Circumcisio_ExOpereOperato M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hSat, fun hB => OBJ_Circumcisio_ExOpereOperato_refuted M_counter hB hSat⟩

end FormalSumma.Mutants.III_Q68_Q70_DeBaptismoEtConfirmationeMutants
