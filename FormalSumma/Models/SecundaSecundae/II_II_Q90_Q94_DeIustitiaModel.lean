import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q90_Q94_DeIustitia

/-!
@provenance st_id="II-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Iuramentum", "Laus", "Cantus", "Superstitio", "CultusDivinus", "Idololatria", "Latria", "ActusHumanus", "GradusEntis", "ActusPurus", "MediumRationis", "Conveniens", "Virtus", "Vitium"]
@english_summary "Constructive canonical Ω₀ model witness for ST II-II qq. 90-94 (De Iustitia: adjuration, divine praise and song, superstition, undue worship of the true God, and idolatry), proving RespondeoBody satisfiability and domain non-triviality (|D| > 1) without axioms."
-/
namespace FormalSumma.Models.II_II_Q90_Q94_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.Adjudicated.II_II_Q90_Q94_DeIustitia

/-- Canonical Thomistic product-state universe `Ω₀` instantiating the model witness. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Distinctness theorem certifying `|D| > 1` in `witnessUniverse` (`Ω₀`):
`petrusViator` and `paulusViator` are distinct rational agents in `Ω₀.agents`,
and `omega0Ontologia` distinguishes `ActusPurus` from created substances.
-/
theorem witnessUniverse_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    1 < witnessUniverse.agents.length ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator) := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
  · decide
  · decide

/--
@provenance st_id="II-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Laus", "Cantus", "Superstitio", "CultusDivinus", "Idololatria", "Latria", "GradusEntis"]
@english_summary "Constructive witness state for II_II_Q90_Q94_DeIustitiaState grounded in Ω₀, petrusViator, paulusViator, and omega0Ontologia."
-/
def witnessState : II_II_Q90_Q94_DeIustitiaState where
  ip := FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia.defaultIP
  ordoModalis := omega0OrdoModalis
  actusAdiurantis := .actusHumanus
  qualAdiuratioIrrationalis := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = ratio_RelataAdMoventem ∧ x = .adiuratioCreaturaeIrrationalis
  }
  distEssentiaEtEffectusDei := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  statusLaudisDei := {
    quoadSe := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    quoadNos := petrusViator = paulusViator
  }
  mediumReligionis := .mediumRationis
  causalitasSuperstitionis := .perSe
  qualExcessusCultus := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun r x =>
      r = ratio_ExQuantitateProportionis ∧ x = .excessusProportionisInCultu
  }
  lexCultusDivini := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune := 1 < witnessUniverse.agents.length
    aCuraCommunitatis := petrusViator.ecclesialBonds.jurisdiction = true
    promulgatio := petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
    praecipit := fun x => x = .lausVocalisEtCordis
  }
  derivatioLegisCultus := .determinatio
  gradusSoliDeoDebitus := omega0Ontologia.gradus .deusActusPurus
  analogiaLatriaeUtActus := .univocum
  analogiaLatriaeUtVirtus := .aequivocum
  qualGravitasIdololatriae := {
    simpliciter := fun x => x = .idololatriaUtGravisPeccatum
    secundumQuid := fun r x =>
      r = ratio_ExPartePeccantis ∧ x = .idololatriaUtGravisPeccatum
  }
  adiuratioHominisPerDeprecationemLicita :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents ∧ petrusViator ≠ paulusViator
  adiuratioSubditiPerNecessitatemLicita :=
    petrusViator.ecclesialBonds.jurisdiction = true ∧ paulusViator.ecclesialBonds.jurisdiction = false
  adiuratioNonSubditiPerNecessitatemIllicita := paulusViator.ecclesialBonds.jurisdiction = false
  omnisAdiuratioHominisIllicita := petrusViator = paulusViator
  adiuratioDaemonumPerCompulsionemLicita := petrusViator.characters.orders = some .presbyter
  adiuratioDaemonumPerDeprecationemIllicita := petrusViator.graceAndHabits.synderesis = true
  adiuratioDaemonumPerDeprecationemLicita := petrusViator = paulusViator
  adiuratioIrrationalisInSeVana := omega0Ontologia.habetPotentiamPass .panisSubstantia
  adiuratioIrrationalisAdMoventemLicita := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  adiuratioIrrationalisInSeEfficax := petrusViator = paulusViator
  lausVocalisPropterUtilitatemLaudantium :=
    petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia
  lausCordisExcitaturPerLaudemOris := petrusViator.graceAndHabits.charity = true
  lausOrisInformatDeumIgnorantem := petrusViator = paulusViator
  cantusInLaudeDeiEstConveniens := witnessUniverse.agents.length = 2
  cantusDisponitAffectumAdDevotionem := paulusViator.statusViae = .inVia
  cantusEstNecessariusAbsoluteProOmnibus := petrusViator = paulusViator
  superstitioEstVitiumReligioniContrarium := petrusViator.graceAndHabits.infusedVirtues = true
  superstitioExceditSecundumProportionem := petrusViator ≠ paulusViator
  superstitioEstVitiumPerDefectumTantum := petrusViator = paulusViator
  superstitioHabetPluresSpecies := 1 < witnessUniverse.agents.length
  speciesSuperstitionisDistinctae := fun _ => petrusViator ≠ paulusViator
  superstitioEstSpeciesUnicaIndivisibilis := petrusViator = paulusViator
  cultusDeiVeriPotestHaberePerniciosum := paulusViator.graceAndHabits.sanctifyingGrace = false
  observatioFigurarumVeterumNuncFalsa := witnessUniverse.eucharistia = true
  cultusDeiVeriNumquamPotestEsseFalsus := petrusViator = paulusViator
  excessusAbsolutusInCultuDeiImpossibilis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  superfluumSecundumRegulamEtFinemPossibile := paulusViator.statusViae = .inVia
  superfluumAbsolutumInCultuDeiEstPossibile := petrusViator = paulusViator
  idololatriaEstSpeciesSuperstitionis := paulusViator.graceAndHabits.charity = false
  latriaUtActusUnivocaUtVirtusAequivoca := AnalogiaEntis.univocum ≠ AnalogiaEntis.aequivocum
  idololatriaEstActusVeracisReligionis := petrusViator = paulusViator
  idololatriaEstPeccatum := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  latriaSoliDeoIncreatoEstIncommunicabilis :=
    ∀ e : EntitasUniversi, omega0Ontologia.esseIdemCumEssentia e → omega0Ontologia.gradus e = .actusPurusDeus
  simulatioExternaIdololatriaeEstInnocens := petrusViator = paulusViator
  idololatriaExPartePeccatiEstGravissima := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  exPartePeccantisAliudPotestEsseGravius := paulusViator.statusViae = .inVia
  idololatriaEstSemperLevePeccatumVeniale := petrusViator = paulusViator
  causaDispositivaIdololatriaeExParteHominis := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  causaCompletivaExParteDaemonum := petrusViator ≠ paulusViator
  triplexCausaDispositivaHumana := fun _ => petrusViator.statusViae = .inVia
  causaIdololatriaeNullaExParteHominis := petrusViator = paulusViator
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
@provenance st_id="II-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Adiuratio", "Laus", "Superstitio", "CultusDivinus", "Idololatria"]
@english_summary "Constructive proof that the Ω₀-grounded witnessState satisfies RespondeoBody for all 13 articles of ST II-II qq. 90-94."
-/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨⟨FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia.defaultIP_0901_holds,
           FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia.defaultIP_0902_holds,
           FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia.defaultIP_0903_holds,
           FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia.defaultIP_0904_holds,
           FormalSumma.ImplicitPremises.II_II_Q90_Q94_DeIustitia.defaultIP_0905_holds⟩, ?_⟩
  simp [body_q90, body_q91, body_q92, body_q93, body_q94, body_disputatio,
        witnessState, witnessUniverse, Ω₀, estLexVera,
        omega0OrdoModalis, omega0Ontologia, gradusOf, stepActus,
        petrusViator, paulusViator,
        disputatio_q90_a1, disputatio_q90_a2, disputatio_q90_a3,
        disputatio_q91_a1, disputatio_q91_a2,
        disputatio_q92_a1, disputatio_q92_a2,
        disputatio_q93_a1, disputatio_q93_a2,
        disputatio_q94_a1, disputatio_q94_a2, disputatio_q94_a3, disputatio_q94_a4,
        id_II_II_q90_a1, id_II_II_q90_a2, id_II_II_q90_a3,
        id_II_II_q91_a1, id_II_II_q91_a2,
        id_II_II_q92_a1, id_II_II_q92_a2,
        id_II_II_q93_a1, id_II_II_q93_a2,
        id_II_II_q94_a1, id_II_II_q94_a2, id_II_II_q94_a3, id_II_II_q94_a4,
        ratio_RelataAdMoventem, ratio_ExQuantitateProportionis, ratio_ExPartePeccantis]

end FormalSumma.Models.II_II_Q90_Q94_DeIustitiaModel
