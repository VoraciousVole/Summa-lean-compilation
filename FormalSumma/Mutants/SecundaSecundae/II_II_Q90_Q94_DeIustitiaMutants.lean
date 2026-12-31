import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q90_Q94_DeIustitia

/-!
@provenance st_id="II-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Cantus", "Superstitio", "CultusDivinus", "Idololatria", "Latria", "MediumRei", "MediumRationis", "Simpliciter", "SecundumQuid"]
@english_summary "Adversarial mutant suite for ST II-II qq. 90-94 (De Iustitia), proving both refutation under RespondeoBody and counterfeit satisfiability for six objection and historical counter-position mutants without importing the Model witness module."
-/
namespace FormalSumma.Mutants.II_II_Q90_Q94_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia
open FormalSumma.Adjudicated.II_II_Q90_Q94_DeIustitia

private def omega0Pos : Prop :=
  petrusViator.statusViae = .inVia ∧ petrusViator ≠ paulusViator

private def omega0Neg : Prop :=
  petrusViator = paulusViator

/-- Self-contained `Ω₀`-grounded baseline state (no Model import) for counterfeit mutant construction. -/
private def baseCounterState : II_II_Q90_Q94_DeIustitiaState where
  ip := defaultIP
  ordoModalis := omega0OrdoModalis
  actusAdiurantis := .actusHumanus
  qualAdiuratioIrrationalis := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x =>
      r = ratio_RelataAdMoventem ∧ x = .adiuratioCreaturaeIrrationalis
  }
  distEssentiaEtEffectusDei := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  statusLaudisDei := {
    quoadSe := omega0Pos
    quoadNos := omega0Neg
  }
  mediumReligionis := .mediumRationis
  causalitasSuperstitionis := .perSe
  qualExcessusCultus := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x =>
      r = ratio_ExQuantitateProportionis ∧ x = .excessusProportionisInCultu
  }
  lexCultusDivini := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune := 1 < Ω₀.agents.length
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := paulusViator ∈ Ω₀.agents
    praecipit := fun x => x = .lausVocalisEtCordis
  }
  derivatioLegisCultus := .determinatio
  gradusSoliDeoDebitus := .actusPurusDeus
  analogiaLatriaeUtActus := .univocum
  analogiaLatriaeUtVirtus := .aequivocum
  qualGravitasIdololatriae := {
    simpliciter := fun x => x = .idololatriaUtGravisPeccatum
    secundumQuid := fun r x =>
      r = ratio_ExPartePeccantis ∧ x = .idololatriaUtGravisPeccatum
  }
  adiuratioHominisPerDeprecationemLicita := omega0Pos
  adiuratioSubditiPerNecessitatemLicita := omega0Pos
  adiuratioNonSubditiPerNecessitatemIllicita := omega0Pos
  omnisAdiuratioHominisIllicita := omega0Neg
  adiuratioDaemonumPerCompulsionemLicita := omega0Pos
  adiuratioDaemonumPerDeprecationemIllicita := omega0Pos
  adiuratioDaemonumPerDeprecationemLicita := omega0Neg
  adiuratioIrrationalisInSeVana := omega0Pos
  adiuratioIrrationalisAdMoventemLicita := omega0Pos
  adiuratioIrrationalisInSeEfficax := omega0Neg
  lausVocalisPropterUtilitatemLaudantium := omega0Pos
  lausCordisExcitaturPerLaudemOris := omega0Pos
  lausOrisInformatDeumIgnorantem := omega0Neg
  cantusInLaudeDeiEstConveniens := omega0Pos
  cantusDisponitAffectumAdDevotionem := omega0Pos
  cantusEstNecessariusAbsoluteProOmnibus := omega0Neg
  superstitioEstVitiumReligioniContrarium := omega0Pos
  superstitioExceditSecundumProportionem := omega0Pos
  superstitioEstVitiumPerDefectumTantum := omega0Neg
  superstitioHabetPluresSpecies := omega0Pos
  speciesSuperstitionisDistinctae := fun _ => omega0Pos
  superstitioEstSpeciesUnicaIndivisibilis := omega0Neg
  cultusDeiVeriPotestHaberePerniciosum := omega0Pos
  observatioFigurarumVeterumNuncFalsa := omega0Pos
  cultusDeiVeriNumquamPotestEsseFalsus := omega0Neg
  excessusAbsolutusInCultuDeiImpossibilis := omega0Pos
  superfluumSecundumRegulamEtFinemPossibile := omega0Pos
  superfluumAbsolutumInCultuDeiEstPossibile := omega0Neg
  idololatriaEstSpeciesSuperstitionis := omega0Pos
  latriaUtActusUnivocaUtVirtusAequivoca := omega0Pos
  idololatriaEstActusVeracisReligionis := omega0Neg
  idololatriaEstPeccatum := omega0Pos
  latriaSoliDeoIncreatoEstIncommunicabilis := omega0Pos
  simulatioExternaIdololatriaeEstInnocens := omega0Neg
  idololatriaExPartePeccatiEstGravissima := omega0Pos
  exPartePeccantisAliudPotestEsseGravius := omega0Pos
  idololatriaEstSemperLevePeccatumVeniale := omega0Neg
  causaDispositivaIdololatriaeExParteHominis := omega0Pos
  causaCompletivaExParteDaemonum := omega0Pos
  triplexCausaDispositivaHumana := fun _ => omega0Pos
  causaIdololatriaeNullaExParteHominis := omega0Neg
  numObiectiones := fun aid =>
    if aid = id_II_II_q91_a2 ∨ aid = id_II_II_q94_a3 then 5
    else if aid = id_II_II_q94_a1 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q91_a2 ∨ aid = id_II_II_q94_a3 then 5
    else if aid = id_II_II_q94_a1 then 4
    else if aid = id_II_II_q90_a3 then 0
    else if aid = id_II_II_q94_a2 then 2
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q90_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q90_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q91_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q91_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q92_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q92_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q93_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q93_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q94_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q94_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q94_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q94_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise)))
  directeResponsus := fun aid obj =>
    aid = id_II_II_q90_a3 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q90_a3 ∨ aid = id_II_II_q94_a2

/--
@provenance st_id="II-II.q90.a2" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio"]
@english_summary "Objection mutant claiming demons may lawfully be adjured per modum deprecationis."
-/
def OBJ_q90_a2_DemonicDeprecationLawful (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.adiuratioDaemonumPerDeprecationemLicita

theorem OBJ_q90_a2_DemonicDeprecationLawful_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q90_a2_DemonicDeprecationLawful M := by
  intro M hB hMut
  exact (thm_II_II_q90_a2 M hB).2.2.2 hMut

theorem OBJ_q90_a2_DemonicDeprecationLawful_counterfeit_sat :
    ∃ M_counter, OBJ_q90_a2_DemonicDeprecationLawful M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with adiuratioDaemonumPerDeprecationemLicita := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q90_a2 _ hB).2.2.2 rfl

/--
@provenance st_id="II-II.q91.a2" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Laus", "Cantus", "Conveniens"]
@english_summary "Objection mutant claiming sacred song is absolutely necessary for everyone rather than merely conveniens."
-/
def OBJ_q91_a2_SacredSongStrictlyNecessary (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.cantusEstNecessariusAbsoluteProOmnibus

theorem OBJ_q91_a2_SacredSongStrictlyNecessary_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q91_a2_SacredSongStrictlyNecessary M := by
  intro M hB hMut
  exact (thm_II_II_q91_a2 M hB).2.2.2.1 hMut

theorem OBJ_q91_a2_SacredSongStrictlyNecessary_counterfeit_sat :
    ∃ M_counter, OBJ_q91_a2_SacredSongStrictlyNecessary M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with cantusEstNecessariusAbsoluteProOmnibus := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q91_a2 _ hB).2.2.2.1 rfl

/--
@provenance st_id="II-II.q92.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Superstitio", "MediumRei", "MediumRationis", "Vitium"]
@english_summary "Historical counter-position mutant claiming superstition is a vice solely by defect and religion observes medium rei."
-/
def MUT_q92_a1_SuperstitionByDefectOnly (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.superstitioEstVitiumPerDefectumTantum ∧ M.mediumReligionis = .mediumRei

theorem MUT_q92_a1_SuperstitionByDefectOnly_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q92_a1_SuperstitionByDefectOnly M := by
  intro M hB hMut
  exact (thm_II_II_q92_a1 M hB).2.2.2.1 hMut.1

theorem MUT_q92_a1_SuperstitionByDefectOnly_counterfeit_sat :
    ∃ M_counter, MUT_q92_a1_SuperstitionByDefectOnly M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
              superstitioEstVitiumPerDefectumTantum := petrusViator.statusViae = .inVia
              mediumReligionis := .mediumRei }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q92_a1 _ hB).2.2.2.1 rfl

/--
@provenance st_id="II-II.q93.a2" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["CultusDivinus", "Superstitio"]
@english_summary "Objection mutant claiming an absolute excess of quantity is possible in the worship of the true God."
-/
def OBJ_q93_a2_AbsoluteExcessInWorshipPossible (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.superfluumAbsolutumInCultuDeiEstPossibile

theorem OBJ_q93_a2_AbsoluteExcessInWorshipPossible_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q93_a2_AbsoluteExcessInWorshipPossible M := by
  intro M hB hMut
  exact (thm_II_II_q93_a2 M hB).2.2.2.1 hMut

theorem OBJ_q93_a2_AbsoluteExcessInWorshipPossible_counterfeit_sat :
    ∃ M_counter, OBJ_q93_a2_AbsoluteExcessInWorshipPossible M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with superfluumAbsolutumInCultuDeiEstPossibile := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q93_a2 _ hB).2.2.2.1 rfl

/--
@provenance st_id="II-II.q94.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Idololatria", "Latria"]
@english_summary "Historical counter-position mutant (external conformism) claiming outward simulation of idolatry without internal assent is innocent."
-/
def MUT_q94_a2_ExternalIdolatrySimulationInnocent (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.simulatioExternaIdololatriaeEstInnocens

theorem MUT_q94_a2_ExternalIdolatrySimulationInnocent_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q94_a2_ExternalIdolatrySimulationInnocent M := by
  intro M hB hMut
  exact (thm_II_II_q94_a2 M hB).2.2.2.1 hMut

theorem MUT_q94_a2_ExternalIdolatrySimulationInnocent_counterfeit_sat :
    ∃ M_counter, MUT_q94_a2_ExternalIdolatrySimulationInnocent M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with simulatioExternaIdololatriaeEstInnocens := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q94_a2 _ hB).2.2.2.1 rfl

/--
@provenance st_id="II-II.q94.a3" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Idololatria", "Simpliciter", "SecundumQuid"]
@english_summary "Objection mutant claiming idolatry is always a slight venial sin rather than the gravest sin ex parte ipsius peccati."
-/
def OBJ_q94_a3_IdolatryAlwaysVenial (M : II_II_Q90_Q94_DeIustitiaState) : Prop :=
  M.idololatriaEstSemperLevePeccatumVeniale

theorem OBJ_q94_a3_IdolatryAlwaysVenial_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q94_a3_IdolatryAlwaysVenial M := by
  intro M hB hMut
  exact (thm_II_II_q94_a3 M hB).2.2.2.1 hMut

theorem OBJ_q94_a3_IdolatryAlwaysVenial_counterfeit_sat :
    ∃ M_counter, OBJ_q94_a3_IdolatryAlwaysVenial M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with idololatriaEstSemperLevePeccatumVeniale := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q94_a3 _ hB).2.2.2.1 rfl

end FormalSumma.Mutants.II_II_Q90_Q94_DeIustitiaMutants
