import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q71_Q72_DeBaptismoEtConfirmatione

/-!
@provenance st_id="III.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Exorcismus", "Signum", "Gratia", "CausaPrincipalis", "CausaInstrumentalis", "Confirmatio", "Baptismus", "Episcopus", "Presbyter", "Simpliciter"]
@english_summary "Independent adversarial mutant suite (6 OBJ_/MUT_ counter-positions) for III_Q71_Q72_DeBaptismoEtConfirmatione (ST III, qq. 71-72), proving both refutation by RespondeoBody and counterfeit satisfiability without importing the canonical Model file."
-/

namespace FormalSumma.Mutants.III_Q71_Q72_DeBaptismoEtConfirmationeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q71_Q72_DeBaptismoEtConfirmatione
open FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione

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
private def counterfeitBase : III_Q71_Q72_DeBaptismoEtConfirmationeState where
  ip := suspendedIP
  ordoModalis := counterfeitOrdoModalis
  distinctioGratiae := ⟨fun _ _ => False, fun _ _ => False⟩
  modusExorcismiCausalis := CausalitasModus.perAccidens
  analogiaSacramentalium := AnalogiaEntis.univocum

  baptismusEstSacramentumFidei       := False
  catechismusPraecedereDebet         := False
  fidesExAudituAdultorum             := False
  ecclesiaSuppletVicariamFidem       := fun _ => False

  exorcismusPraecedereDebet          := False
  opusSapiensPriusRemovetObex        := False
  exorcismusComprimitDaemonem        := False
  exorcismusDispensabilisInCasu      := False

  exorcismusNonEstSignumTantum       := False
  exorcismusEfficitRemotionem        := fun _ => False
  genusExorcismi                     := GenusSacramentalisActus.signumNudumTantum
  exorcismusConfertGratiamPrincip    := False

  catechizareEtExorcizareSacerdotis  := False
  ministerUtInstrumentumSecundarium  := fun _ => False
  ministriInferioresSubSacerdote     := False

  confirmatioEstVerumSacramentum     := False
  distinctaAGenerationePerAugment    := False
  confirmatioConfertRoburSpiritus    := False
  necessitasConfirmationisQual       := ⟨fun _ => False, fun _ _ => False⟩

  chrismaEstConveniensMateria        := False
  chrismaComponiturEx                := fun _ => False
  materiaConfirmationisQual          := ⟨fun _ => False, fun _ _ => False⟩

  consecratioChrismatisNecessaria    := False
  christusNonUsusUnctioneVisibili    := False
  chrismaRequiritFormamInstrumenti   := False
  consecratioChrismatisQual          := ⟨fun _ => False, fun _ _ => False⟩

  formaConfirmationisConveniens      := False
  formaExprimit                      := fun _ => False
  verbaFormaeSpecificant             := False

  confirmatioImprimitCharacterem     := False
  characterPotentiaAdPugnam          := False
  characterConfirmationisIndeleb     := False

  characterPraesupponitBaptismum     := False
  augmentumPraesupponitGen           := False
  potestasDeiNonAlligaturSacr        := False
  validitasConfirmationisSubiecti    := fun _ => False

  confirmatioConfertGratiam          := False
  missioSpiritusSemperCumGratia      := False
  additSpecialemGratiamRoboris       := False

  confirmatioDandaOmnibusBapt        := False
  competitSubiecto                   := fun _ => False
  animaIndifferensAetatiEtSexui      := False

  confirmatioDandaInFronte           := False
  fronsSedesPudorisEtTimoris         := False
  locusUnctionisQual                 := ⟨fun _ => False, fun _ _ => False⟩

  confirmandusIndigetPatrino         := False
  patrinusIpseConfirmatusDebet       := False
  sustentatioUtTironisInMilitia      := False

  confirmatioPerSolosEpiscoposOrd    := False
  ultimaConsummatioSupremaeArti      := False
  ministerConfirmationisOrdo         := fun _ => False
  dispensatioPapalisQual             := ⟨fun _ => False, fun _ _ => False⟩

  ritusConfirmationisConveniens      := False
  praesentiaChristiPromissa          := False
  elementumRitusServatur             := fun _ => False

  respondeoHold := fun _ => False
  sedContraHold := fun _ _ => False
  responsioHold := fun _ _ => False
  obiectioHold  := fun _ _ => petrusViator ≠ paulusViator
  nexusResolvit := fun _ => False

/-! ### Mutant 1: Exorcism as a Mere Empty Sign (`ST III, q. 71, a. 3`) -/

/-- Objection counter-position (`III.q71.a3`) reducing baptismal catechism and exorcism to a
mere empty sign (`signum nudum tantum`) lacking real dispositional efficacy. -/
def OBJ_Exorcismus_SignumNudum (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.genusExorcismi = GenusSacramentalisActus.signumNudumTantum

theorem OBJ_Exorcismus_SignumNudum_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione.RespondeoBody M →
      ¬ OBJ_Exorcismus_SignumNudum M := by
  intro M hB hMut
  have hThm := thm_III_q71_a3 M hB
  exact hThm.2.2.2.2.1 hMut

theorem OBJ_Exorcismus_SignumNudum_counterfeit_sat :
    ∃ M_counter, OBJ_Exorcismus_SignumNudum M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione.RespondeoBody M_counter := by
  let M_counter : III_Q71_Q72_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with genusExorcismi := GenusSacramentalisActus.signumNudumTantum }
  have hSat : OBJ_Exorcismus_SignumNudum M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => OBJ_Exorcismus_SignumNudum_refuted M_counter hB hSat⟩

/-! ### Mutant 2: Exorcism Conferring Principal Sanctifying Grace (`ST III, q. 71, a. 3`) -/

/-- Objection counter-position (`III.q71.a3`) conflating preparatory sacramentals with principal
sacraments by claiming exorcism confers sanctifying grace directly. -/
def OBJ_Exorcismus_ConfertGratiamPrincip (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.exorcismusConfertGratiamPrincip

theorem OBJ_Exorcismus_ConfertGratiamPrincip_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione.RespondeoBody M →
      ¬ OBJ_Exorcismus_ConfertGratiamPrincip M := by
  intro M hB hMut
  have hThm := thm_III_q71_a3 M hB
  exact hThm.2.2.2.2.2.2.1 hMut

theorem OBJ_Exorcismus_ConfertGratiamPrincip_counterfeit_sat :
    ∃ M_counter, OBJ_Exorcismus_ConfertGratiamPrincip M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione.RespondeoBody M_counter := by
  let M_counter : III_Q71_Q72_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with exorcismusConfertGratiamPrincip := Ω₀.eucharistia = true }
  have hSat : OBJ_Exorcismus_ConfertGratiamPrincip M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => OBJ_Exorcismus_ConfertGratiamPrincip_refuted M_counter hB hSat⟩

/-! ### Mutant 3: Inferior Ministers as Principal Causes (`ST III, q. 71, a. 4`) -/

/-- Objection counter-position (`III.q71.a4`) treating inferior ministers in catechizing and
exorcizing as principal causes rather than secondary instrumental agents under the priest. -/
def OBJ_MinisterInferior_CausaPrincipalis (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.ministerUtInstrumentumSecundarium ModusCausalitatisSacramentalis.causaPrincipalis

theorem OBJ_MinisterInferior_CausaPrincipalis_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione.RespondeoBody M →
      ¬ OBJ_MinisterInferior_CausaPrincipalis M := by
  intro M hB hMut
  have hThm := thm_III_q71_a4 M hB
  exact hThm.2.2.1 hMut

theorem OBJ_MinisterInferior_CausaPrincipalis_counterfeit_sat :
    ∃ M_counter, OBJ_MinisterInferior_CausaPrincipalis M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione.RespondeoBody M_counter := by
  let M_counter : III_Q71_Q72_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with
      ministerUtInstrumentumSecundarium := fun m => m = ModusCausalitatisSacramentalis.causaPrincipalis }
  have hSat : OBJ_MinisterInferior_CausaPrincipalis M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => OBJ_MinisterInferior_CausaPrincipalis_refuted M_counter hB hSat⟩

/-! ### Mutant 4: Confirmation Necessary *Simpliciter* for Salvation (`ST III, q. 72, a. 1`) -/

/-- Objection counter-position (`III.q72.a1`) collapsing Confirmation's necessity *ad perfectionem
salutis* into absolute necessity *simpliciter* without qualification. -/
def OBJ_Confirmatio_NecessariaSimpliciter (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.necessitasConfirmationisQual.simpliciter RespectusSacramentalis.necessitasConfirmationis

theorem OBJ_Confirmatio_NecessariaSimpliciter_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione.RespondeoBody M →
      ¬ OBJ_Confirmatio_NecessariaSimpliciter M := by
  intro M hB hMut
  have hThm := thm_III_q72_a1 M hB
  exact hThm.2.2.2.1.1 hMut

theorem OBJ_Confirmatio_NecessariaSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_Confirmatio_NecessariaSimpliciter M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione.RespondeoBody M_counter := by
  let M_counter : III_Q71_Q72_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with
      necessitasConfirmationisQual := {
        simpliciter  := fun r => r = RespectusSacramentalis.necessitasConfirmationis
        secundumQuid := fun _ _ => False
      } }
  have hSat : OBJ_Confirmatio_NecessariaSimpliciter M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => OBJ_Confirmatio_NecessariaSimpliciter_refuted M_counter hB hSat⟩

/-! ### Mutant 5: Valid Confirmation Without Prior Baptism (`ST III, q. 72, a. 6`) -/

/-- Counter-position (`III.q72.a6`) claiming Confirmation can be validly conferred upon an
unbaptized subject, severing spiritual growth (*augmentum*) from prior spiritual birth (*generatio*). -/
def MUT_Confirmatio_SineBaptismo (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.validitasConfirmationisSubiecti SubiectumConfirmationis.nonBaptizatus

theorem MUT_Confirmatio_SineBaptismo_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione.RespondeoBody M →
      ¬ MUT_Confirmatio_SineBaptismo M := by
  intro M hB hMut
  have hThm := thm_III_q72_a6 M hB
  exact hThm.2.2.2.2.2.1 hMut

theorem MUT_Confirmatio_SineBaptismo_counterfeit_sat :
    ∃ M_counter, MUT_Confirmatio_SineBaptismo M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione.RespondeoBody M_counter := by
  let M_counter : III_Q71_Q72_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with
      validitasConfirmationisSubiecti := fun s => s = SubiectumConfirmationis.nonBaptizatus }
  have hSat : MUT_Confirmatio_SineBaptismo M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => MUT_Confirmatio_SineBaptismo_refuted M_counter hB hSat⟩

/-! ### Mutant 6: Presbyters as Ordinary Ministers of Confirmation (`ST III, q. 72, a. 11`) -/

/-- Historical counter-position (`III.q72.a11`) attributing ordinary Confirmation ministry to
simple presbyters, erasing the hierarchical reservation of *ultima consummatio* to bishops. -/
def MUT_Presbyter_MinisterOrdinarius (M : III_Q71_Q72_DeBaptismoEtConfirmationeState) : Prop :=
  M.ministerConfirmationisOrdo OrdoSacramentalis.presbyter

theorem MUT_Presbyter_MinisterOrdinarius_refuted :
    ∀ M, FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione.RespondeoBody M →
      ¬ MUT_Presbyter_MinisterOrdinarius M := by
  intro M hB hMut
  have hThm := thm_III_q72_a11 M hB
  exact hThm.2.2.2.1 hMut

theorem MUT_Presbyter_MinisterOrdinarius_counterfeit_sat :
    ∃ M_counter, MUT_Presbyter_MinisterOrdinarius M_counter ∧
      ¬ FormalSumma.Adjudicated.III_Q71_Q72_DeBaptismoEtConfirmatione.RespondeoBody M_counter := by
  let M_counter : III_Q71_Q72_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with
      ministerConfirmationisOrdo := fun o => o = OrdoSacramentalis.presbyter }
  have hSat : MUT_Presbyter_MinisterOrdinarius M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => MUT_Presbyter_MinisterOrdinarius_refuted M_counter hB hSat⟩

end FormalSumma.Mutants.III_Q71_Q72_DeBaptismoEtConfirmationeMutants
