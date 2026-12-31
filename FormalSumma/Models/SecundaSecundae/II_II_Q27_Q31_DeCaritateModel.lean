import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q27_Q31_DeCaritate

/-!
@provenance st_id="II-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amare", "Amari", "Benevolentia", "UnioAffectuum", "Gaudium", "Tristitia", "Pax", "Concordia", "Misericordia", "Beneficentia", "Virtus", "Habitus", "StatusViae", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "MediumRationis"]
@english_summary "Canonical Ω₀ witness model for ST II-II qq. 27-31 (De Caritate), grounding II_II_Q27_Q31_DeCaritateState in Ω₀, petrusViator, paulusViator, and omega0Ontologia and proving RespondeoBody without axioms or sorry."
-/

namespace FormalSumma.Models.II_II_Q27_Q31_DeCaritateModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q27_Q31_DeCaritate
open FormalSumma.Adjudicated.II_II_Q27_Q31_DeCaritate

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitionally equates `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
@provenance st_id="II-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "StatusViae", "Substantia"]
@english_summary "Non-triviality witness certifying |D| > 1 in witnessUniverse (petrusViator ≠ paulusViator) and ontological distinction between God (Actus Purus) and rational viatores."
-/
theorem witnessUniverse_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator) := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, ?_, ?_⟩
  · simp [witnessUniverse, Ω₀]
  · simp [witnessUniverse, Ω₀]
  · simp [witnessUniverse, Ω₀]
  · decide

/--
@provenance st_id="II-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amare", "Gaudium", "Pax", "Misericordia", "Beneficentia"]
@english_summary "Constructive Ω₀-grounded witness state for II_II_Q27_Q31_DeCaritateState using petrusViator (viator in charity), paulusViator (distinct viator lacking sanctifying grace), witnessUniverse, and omega0Ontologia."
-/
def witnessState : II_II_Q27_Q31_DeCaritateState where
  ip := defaultIP
  actusCaritatisPrior := .amareActivum
  genusActusCaritatis := .actusHumanus
  causaPropterDeum := .causaFinalisEtFormalis
  modusAttingendiDeumVoluntate := .immediatePerVoluntatem
  modusAttingendiDeumIntellectu := .mediatePerSpeciesIntellectus
  distAmareEtBenevolentia := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualDiligereTotaliter := {
    simpliciter := fun _ => False
    secundumQuid := fun r x => r = ratio_QuoadTotumPosseAmantis ∧ x = .amorDei
  }
  qualModusInAmandoDeum := {
    simpliciter := fun _ => False
    secundumQuid := fun r x => r = ratio_ExParteDiligentis ∧ x = .amorDei
  }
  qualMeritumInimici := {
    simpliciter := fun x => x = .amorAmici
    secundumQuid := fun r x => r = ratio_PropterSuperationemArdoris ∧ x = .amorInimici
  }
  causalitasAmorisInimici := .perAccidens
  qualGaudiumCumTristitia := {
    simpliciter := fun _ => False
    secundumQuid := fun r x => r = ratio_InViaExDefectu ∧ x = .gaudiumSpirituale
  }
  qualPlenitudoGaudii := {
    simpliciter := fun _ => False
    secundumQuid := fun r x => r = ratio_ExParteSubiectiInPatria ∧ x = .gaudiumSpirituale
  }
  statusPatriae := (stepMors petrusViator .comprehensorBeatus).statusViae
  statusViaePraesens := petrusViator.statusViae
  distPaxEtConcordia := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualPaxOmnium := {
    simpliciter := fun _ => False
    secundumQuid := fun r x => r = ratio_PaxApparensEtImperfecta ∧ x = .paxInternaEtExterna
  }
  qualMaximaVirtutum := {
    simpliciter := fun x => x = .amorDei
    secundumQuid := fun r x => r = ratio_QuoadNosInOperibus ∧ x = .misericordiaVirtus
  }
  qualBeneficentiaOmnibus := {
    simpliciter := fun _ => False
    secundumQuid := fun r x => r = ratio_PraeparatioAnimi ∧ x = .beneficentiaActus
  }
  mediumBeneficentiae := .mediumRationis
  ordoModalis := omega0OrdoModalis
  amareMagisPropriumCaritatisQuamAmari := petrusViator.graceAndHabits.charity = true
  amariMagisPropriumCaritatisQuamAmare := paulusViator.graceAndHabits.charity = true
  virtusPerficiturPerPropriumActum := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  amareCaritatisIdemQuodSolaBenevolentia := petrusViator = paulusViator
  amareAdditUnionemAffectuumEtHabitualem := petrusViator ≠ paulusViator
  deusPropterSeipsumAmandus := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  deusAmandusPropterAliudUtFinisUltimus := omega0Ontologia.habetPotentiamPass .deusActusPurus
  mercesMaterialiterVelDispositiveMovet := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  deusInHacVitaImmediateAmariPotest :=
    petrusViator.statusViae = .inVia ∧ petrusViator.graceAndHabits.charity = true
  voluntasTenditImmediateInRemDei := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  intellectusInViaCognoscitMediate := paulusViator.statusViae = .inVia
  deusAmariPotestTotaliterQuoadAequalitatem := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  deusAmariPotestTotaliterQuoadObiectumEtPosse := petrusViator.graceAndHabits.sanctifyingGrace = true
  dilectioDeiHabetModumExParteObiecti := omega0Ontologia.habetPotentiamPass .deusActusPurus
  dilectioDeiSineModoExParteObiecti := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  dilectioDeiHabetModumExParteDiligentis := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  diligereInimicumMeliusSimpliciter := paulusViator.graceAndHabits.charity = true
  diligereAmicumMeliusSimpliciter := petrusViator.graceAndHabits.charity = true
  diligereInimicumManifestatArdoremSecundumQuid := (stepGratia paulusViator).graceAndHabits.charity = true
  diligereProximumMeliusQuamDeum := omega0Ontologia.esseIdemCumEssentia (.homo paulusViator)
  diligereDeumMeliusEtMeritoriusQuamProximum := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  dilectioDeiIncluditDilectionemProximi :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  gaudiumEstEffectusCaritatis := petrusViator.graceAndHabits.charity = true
  gaudiumExPraesentiaDeiAmati := witnessUniverse.eucharistia = true
  gaudiumCaritatisCompatiturTristitiamInVia := petrusViator.statusViae = .inVia
  gaudiumInPatriaCompatiturTristitiam :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = .inVia
  gaudiumPlenumExParteObiectiPossibile := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  gaudiumPlenumExParteSubiectiInPatria :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = .comprehensorBeatus
  gaudiumEstVirtusDistincta := paulusViator.graceAndHabits.infusedVirtues = true
  gaudiumEstActusProcedensACaritate := petrusViator.graceAndHabits.charity = true
  paxEstIdemAdaequateQuodConcordia := petrusViator = paulusViator
  paxIncluditConcordiamEtQuietemAppetitus := witnessUniverse.agents.length > 1
  omniaAppetuntPacem :=
    petrusViator.graceAndHabits.synderesis = true ∧ paulusViator.graceAndHabits.synderesis = true
  maliAppetuntVeramPacemSimpliciter := paulusViator.graceAndHabits.sanctifyingGrace = true
  paxEstPropriusEffectusCaritatis := petrusViator.graceAndHabits.charity = true
  iustitiaDisponitAdPacemPerAccidens := petrusViator.graceAndHabits.acquiredJustice = true
  paxEstVirtusSpecialis := paulusViator.graceAndHabits.acquiredJustice = true
  paxEstEffectusEtActusCaritatis := petrusViator.graceAndHabits.charity = true
  malumPoenaeInvoluntariumCausaMisericordiae :=
    omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  malumSolumBonumCausaMisericordiae :=
    omega0Ontologia.esseIdemCumEssentia (.homo paulusViator)
  unioAffectivaEtRealisRatioMiserendi :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  deusMisertusEstCumPassioneTristitiae := omega0Ontologia.habetPotentiamPass .deusActusPurus
  misericordiaRegulataRationeEstVirtus := petrusViator.graceAndHabits.infusedVirtues = true
  misericordiaEstPassioSineElectione := paulusViator.graceAndHabits.infusedVirtues = true
  misericordiaMaximaSimpliciterQuoadDeum := paulusViator.graceAndHabits.charity = true
  caritasMaximaSimpliciterSecundumSe := petrusViator.graceAndHabits.charity = true
  misericordiaMaximaQuoadNosInOperibus := witnessUniverse.agents.length = 2
  beneficentiaEstActusCaritatis := petrusViator.graceAndHabits.charity = true
  beneficentiaEstExSolaIustitiaDebiti := paulusViator.graceAndHabits.acquiredJustice = true
  omnibusBenefaciendumSecundumPraeparationem :=
    (stepGratia paulusViator).graceAndHabits.charity = true
  singulisInActuBenefaciendumSimpliciter := paulusViator.personId = petrusViator.personId
  magisConiunctisMagisBenefaciendumCeterisParibus :=
    petrusViator.personId < paulusViator.personId
  gratiaEtVirtusImitanturOrdinemNaturae :=
    (stepGratia paulusViator).graceAndHabits.synderesis = true
  beneficentiaEstVirtusSpecialis := paulusViator.graceAndHabits.infusedVirtues = true
  beneficentiaNonHabetNovamRationemObiecti := petrusViator.graceAndHabits.charity = true
  numObiectiones := fun aid =>
    if aid = id_II_II_q29_a2 ∨ aid = id_II_II_q30_a3 ∨ aid = id_II_II_q31_a3 then 4 else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q29_a2 ∨ aid = id_II_II_q30_a3 ∨ aid = id_II_II_q31_a3 then 4
    else if aid = id_II_II_q27_a7 ∨ aid = id_II_II_q29_a4 ∨ aid = id_II_II_q31_a4 then 2
    else if aid = id_II_II_q27_a5 then 0
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q27_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q28_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q28_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q28_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q28_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q29_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q29_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q29_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q29_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q30_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q30_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q30_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q30_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q31_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q31_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q31_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q31_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise)))
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q27_a5 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q27_a7 ∧ obj = 3) ∨
    (aid = id_II_II_q29_a4 ∧ obj = 2) ∨
    (aid = id_II_II_q31_a4 ∧ obj = 3)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q27_a5 ∨ aid = id_II_II_q27_a7 ∨
    aid = id_II_II_q29_a4 ∨ aid = id_II_II_q31_a4

/--
@provenance st_id="II-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Gaudium", "Pax", "Misericordia", "Beneficentia"]
@english_summary "Constructive proof that the Ω₀-grounded witnessState satisfies RespondeoBody across all 24 articles, IP-0271..IP-0275, and all Disputatio resolution graphs."
-/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨⟨defaultIP_0271_holds, defaultIP_0272_holds, defaultIP_0273_holds,
           defaultIP_0274_holds, defaultIP_0275_holds⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [body_q27, witnessState, witnessUniverse, Ω₀,
          omega0Ontologia, gradusOf, stepActus, stepGratia,
          petrusViator, paulusViator,
          ratio_QuoadTotumPosseAmantis, ratio_ExParteDiligentis,
          ratio_PropterSuperationemArdoris]
  · simp [body_q28, witnessState, witnessUniverse, Ω₀,
          omega0Ontologia, stepMors, petrusViator, paulusViator,
          ratio_InViaExDefectu, ratio_ExParteSubiectiInPatria]
  · simp [body_q29, witnessState, witnessUniverse, Ω₀,
          petrusViator, paulusViator, ratio_PaxApparensEtImperfecta]
  · simp [body_q30, witnessState, witnessUniverse, Ω₀,
          omega0Ontologia, petrusViator, paulusViator, ratio_QuoadNosInOperibus]
  · simp [body_q31, witnessState, witnessUniverse, Ω₀,
          omega0OrdoModalis, stepGratia, petrusViator, paulusViator, ratio_PraeparatioAnimi]
  · simp [body_disputatio, witnessState,
          disputatio_q27_a1, disputatio_q27_a2, disputatio_q27_a3, disputatio_q27_a4,
          disputatio_q27_a5, disputatio_q27_a6, disputatio_q27_a7, disputatio_q27_a8,
          disputatio_q28_a1, disputatio_q28_a2, disputatio_q28_a3, disputatio_q28_a4,
          disputatio_q29_a1, disputatio_q29_a2, disputatio_q29_a3, disputatio_q29_a4,
          disputatio_q30_a1, disputatio_q30_a2, disputatio_q30_a3, disputatio_q30_a4,
          disputatio_q31_a1, disputatio_q31_a2, disputatio_q31_a3, disputatio_q31_a4,
          id_II_II_q27_a1, id_II_II_q27_a2, id_II_II_q27_a3, id_II_II_q27_a4,
          id_II_II_q27_a5, id_II_II_q27_a6, id_II_II_q27_a7, id_II_II_q27_a8,
          id_II_II_q28_a1, id_II_II_q28_a2, id_II_II_q28_a3, id_II_II_q28_a4,
          id_II_II_q29_a1, id_II_II_q29_a2, id_II_II_q29_a3, id_II_II_q29_a4,
          id_II_II_q30_a1, id_II_II_q30_a2, id_II_II_q30_a3, id_II_II_q30_a4,
          id_II_II_q31_a1, id_II_II_q31_a2, id_II_II_q31_a3, id_II_II_q31_a4]

end FormalSumma.Models.II_II_Q27_Q31_DeCaritateModel
