import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q01_Q03_DeFide

/-!
@provenance st_id="II-II.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ObiectumFidei", "VeritasPrima", "RatioFormalis", "Enuntiabile", "Credere", "ArticulusFidei", "Symbolum", "SummusPontifex", "ConfessioFidei", "LexDivina", "Habitus", "Assensus", "StatusViae"]
@english_summary "Canonical witness model grounded in Ω₀ (petrusViator, paulusViator, omega0Ontologia) satisfying the full restrictive RespondeoBody of ST II-II, qq. 1–3 (De Fide) across all 22 articles and non-bijective Disputatio graphs."
-/
namespace FormalSumma.Models.II_II_Q01_Q03_DeFideModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q01_Q03_DeFide
open FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide

/-- Canonical Thomistic universe `Ω₀` anchoring the `De Fide` witness model. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identity between `witnessUniverse` and `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
`@non_trivial_witness`: `witnessUniverse` (`Ω₀`) carries at least two distinct
rational agents (`petrusViator ≠ paulusViator`, `|agents| > 1`) together with
distinct ontological grades (`actusPurusDeus ≠ substantiaCompositaRationalis`)
in `omega0Ontologia`.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    petrusViator ∈ witnessUniverse.agents ∧
    paulusViator ∈ witnessUniverse.agents ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator) := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, ?_, ?_⟩
  · simp [witnessUniverse, Ω₀]
  · simp [witnessUniverse, Ω₀]
  · decide
  · intro h
    cases h

/-- Canonical three-tier modal order separating suppositional necessity and fittingness from absolute necessity. -/
def canonicalOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Canonical divine law instance grounded in `Ω₀` satisfying all four conditions of `estLexVera`. -/
def canonicalLexDivina : Lex GenusPraecepti where
  estOrdinatioRationis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  adBonumCommune       := petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  aCuraCommunitatis    := petrusViator.characters.baptism = true ∧ paulusViator.characters.baptism = true
  promulgatio          := petrusViator.graceAndHabits.synderesis = true ∧ paulusViator.graceAndHabits.synderesis = true
  praecipit            := fun g => g = .negativum ∨ g = .affirmativum

/-- Explicit implicit-premise bundle (`IP-0011`..`IP-0015`) grounded in `Ω₀` and `omega0Ontologia`. -/
def canonicalImplicitPremises : ImplicitPremisesII_II_Q01_Q03_DeFide where
  ip_0011_cognitumPerModumCognoscentis                 := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  ip_0012_habitusPerRationemFormalem                   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  ip_0013_evidensNecessitatAssensum                    := petrusViator.statusViae = .inVia
  ip_0014_naturaSubordinataIndigetPerfectioneSuperiori := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  ip_0015_actusExteriorEtPraeceptumAffirmativum        := petrusViator.characters.baptism = true ∧ paulusViator.characters.baptism = true

/--
Concrete witness state for `ST II-II, qq. 1–3` (*De Fide*) grounded in `Ω₀`,
`petrusViator` (ordained *maior* in grace and charity), `paulusViator` (unordained
*minor* without sanctifying grace or charity), and `omega0Ontologia`.
-/
def witnessState : FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.II_II_Q01_Q03_DeFideState where
  ratioFidei           := ⟨"ratioFormalisVeritatisPrimaeRevelatae"⟩
  ordoModalis          := canonicalOrdoModalis
  lexDivina            := canonicalLexDivina
  statusArticulationis :=
    { quoadSe  := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      quoadNos := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator) }
  distinctioTriplexActus :=
    { idemRe           := fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      differensRatione := fun r₁ r₂ => r₁ ≠ r₂ }
  cognitioFidei :=
    { quodIntelligitur := .obiectumMateriale
      quoIntelligitur  := ⟨"ratioFormalisVeritatisPrimaeRevelatae"⟩ }
  ip                   := canonicalImplicitPremises
  disputatio_q1_a1     := disputatio_II_II_q1_a1
  disputatio_q2_a2     := disputatio_II_II_q2_a2
  -- q1.a1
  obiectumFormaleEstVeritasPrimaRevelata := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  obiectumMaterialeInOrdineAdDeum        := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  nihilSubFideNisiPerVeritatemPrimam     := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  -- q1.a2
  obiectumComplexumExParteRei               := omega0Ontologia.habetPotentiamPass .deusActusPurus
  resCreditaEstIncomplexa                   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  enuntiabileComplexumExParteCredentis      := omega0Ontologia.materiaPrima (.homo petrusViator)
  actusCredendiTerminaturAdRemNonEnuntiabile := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  -- q1.a3
  falsumSubestFideiPerSe     := omega0Ontologia.habetPotentiamPass .deusActusPurus
  veritasPrimaExcluditFalsum := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  falsumTantumPerAccidens    := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  opinioErroneaExtraFidem    := paulusViator.graceAndHabits.infusedVirtues = false
  -- q1.a4
  assensusFideiPerVoluntatemInVia    := petrusViator.statusViae = .inVia
  visumEtCreditumSimulEodemSubiecto  := petrusViator.statusViae = .comprehensorBeatus
  visioBeataExcluditFidem            := StatusViae.comprehensorBeatus ≠ StatusViae.inVia
  -- q1.a5
  scientiaExPrincipiisVisis           := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  perSeNotumDemonstrabileQuoadNos     := omega0Ontologia.habetPotentiamPass .deusActusPurus
  scitumEtCreditumSimulEodemSubiecto  := petrusViator = paulusViator
  scitumEtCreditumInDiversisSubiectis := petrusViator ≠ paulusViator
  -- q1.a6
  divisioInArticulos                               := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  distinctioArticulorumSecundumSe                  := omega0Ontologia.habetPotentiamPass .deusActusPurus
  distinctioArticulorumQuoadNosSpecialisDifficultas := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  -- q1.a7
  substantiaArticulorumInvarians          := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  creveruntArticuliQuantumAdSubstantiam   := petrusViator.personId = paulusViator.personId
  creveruntArticuliQuantumAdExplicationem := petrusViator.personId < paulusViator.personId
  contineturInPrimisPrincipiis            := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  explicatioArticulorum                   := fun
    | .antePeccatum            => 1
    | .postPeccatumAnteChristum => 7
    | .postGratiamRevelatam    => 14
  -- q1.a8
  articuliOrdinanturAdBeatitudinem     := petrusViator.statusViae = .inVia
  partitioDivinitasVelHumanitasChristi := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  numArticuliDivinitatis               := 7
  numArticuliHumanitatis               := 7
  numArticuliTotales                   := 14
  trinitasArticulusPersonam            := fun p => p = .pater ∨ p = .filius ∨ p = .spiritusSanctus
  -- q1.a9
  collectioInSymbolo          := witnessUniverse.agents.length > 1
  breveEtClarumCompendium     := petrusViator.characters.baptism = true
  regulaUnitatisContraErrores := paulusViator.characters.baptism = true
  servatSubstantiamFidei      := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  -- q1.a10
  summusPontifexHabetAuctoritatemUniversalem := petrusViator.characters.orders = some .presbyter
  potestasOrdinandiSymbolumSummiPontificis   := petrusViator.ecclesialBonds.jurisdiction = true
  novaEditioContraErroresServatSubstantiam   := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  -- q2.a1
  cogitatioActus := fun
    | .dubitatio | .suspicio | .opinio | .fides => petrusViator.statusViae = .inVia
    | _                                         => False
  assensusFirmusActus := fun
    | .intellectusPrincipiorum | .scientiaDemonstrativa | .visioBeata | .fides => petrusViator.statusViae = .inVia
    | _                                                                        => False
  motusAbObiectoViso := fun
    | .intellectusPrincipiorum | .scientiaDemonstrativa | .visioBeata => petrusViator.statusViae = .inVia
    | _                                                               => False
  credereMotusAbImperioVoluntatis := petrusViator.graceAndHabits.synderesis = true
  -- q2.a2
  unusActusUnusHabitusFidei        := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  credereDeoEstRatioFormalis       := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  credereDeumEstObiectumMateriale  := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  credereInDeumEstFinisVoluntatis  := petrusViator.graceAndHabits.charity = true
  -- q2.a3
  naturaHumanaSubordinataAdBeatitudinemSupernaturalem := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  participatioScientiaeDivinae                        := petrusViator.graceAndHabits.infusedVirtues = true
  credereSupraRationemNecessariumAdSalutem            := petrusViator.statusViae = .inVia
  -- q2.a4
  crederePraeambulaNecessariumAdSalutem  := paulusViator.statusViae = .inVia
  confertRationePraeambuli               := fun r => r = .citius ∨ r = .communius ∨ r = .certius
  relictumSoliRationiTriplexInconveniens := paulusViator.graceAndHabits.infusedVirtues = false
  -- q2.a5
  primaCredibiliaExpliciteNecessitateMedii           := petrusViator.characters.baptism = true
  secundariaCredibiliaExpliciteSimpliciter           := paulusViator.characters.orders = some .presbyter
  secundariaCredibiliaImpliciteInPraeparationeAnimi  := paulusViator.characters.baptism = true
  secundariaVirtuteInPrimisPrincipiis                := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  -- q2.a6
  omnesAequaliterTenenturExplicite    := petrusViator.characters.orders = paulusViator.characters.orders
  maioresHabentOfficiumDocendi        := petrusViator.characters.orders = some .presbyter
  minoresHabentOfficiumDocendi        := paulusViator.characters.orders = some .presbyter
  minoresSubordinanturInFideMaiorum   := paulusViator.characters.orders = none ∧ petrusViator.characters.orders = some .presbyter
  mensuraExplicationis                := fun
    | .maiorPraelatus => 14
    | .minorSimplex   => 7
  -- q2.a7
  fidesChristiNecessitateMediiSemper     := petrusViator.characters.baptism = true
  explicitaChristiPostGratiamProOmnibus  := petrusViator.characters.baptism = true ∧ paulusViator.characters.baptism = true
  explicitaChristiAnteChristum           := fun g => g = .maiorPraelatus
  implicitaChristiAnteChristumMinores    := paulusViator.characters.orders = none
  -- q2.a8
  trinitasImplicatPersonam                  := fun p => p = .pater ∨ p = .filius ∨ p = .spiritusSanctus
  explicitaChristiImplicatTrinitatem        := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  explicitaChristiSineTrinitate             := omega0Ontologia.habetPotentiamPass .deusActusPurus
  explicitaTrinitatisPostGratiamProOmnibus  := petrusViator.characters.baptism = true ∧ paulusViator.characters.baptism = true
  explicitaTrinitatisAnteChristum           := fun g => g = .maiorPraelatus
  implicitaTrinitatisAnteChristumMinores    := paulusViator.characters.orders = none
  -- q2.a9
  genusActusCredendi                             := GenusActus.actusHumanus
  actusCredendiEstIntellectusImperatusAVoluntate := petrusViator.graceAndHabits.synderesis = true
  fidesFormataCumGratiaEtLiberoMeritoria         := petrusViator.graceAndHabits.sanctifyingGrace = true ∧ petrusViator.graceAndHabits.charity = true
  fidesInformisMeritoria                         := paulusViator.graceAndHabits.charity = true
  actusSineLiberoArbitrioMeritorius              := omega0Ontologia.gradus .panisSubstantia = .substantiaCompositaRationalis
  -- q2.a10
  ratioDiminuitMeritum               := fun o => o = .praecedensAssensum
  ratioPraecedensCompellensDiminuit  := petrusViator.statusViae = .inVia
  refutatCredereSineRatione          := paulusViator.graceAndHabits.infusedVirtues = false
  ratioConsequensAugetMeritum        := petrusViator.graceAndHabits.charity = true
  ratioConsequensExAmoreVeritatis    := petrusViator.graceAndHabits.charity = true
  -- q3.a1
  confessioEstActusExterior              := petrusViator.ecclesialBonds.jurisdiction = true
  confessioEstActusInteriorCredere       := petrusViator.ecclesialBonds.matrimony = true
  confessioOrdinaturAdFinemFidei         := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  confessioEstActusFidei                 := petrusViator.characters.baptism = true
  confessioManifestatioVeritatisDivinae  := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  confessioElicitusVelImperatus          := petrusViator.characters.confirmation = true
  -- q3.a2
  praeceptumObligatSemper                          := fun g => g = .negativum ∨ g = .affirmativum
  praeceptumObligatAdSemper                        := fun g => g = .negativum
  negatioFideiCompatibilisCumSalute                := petrusViator.graceAndHabits.sanctifyingGrace = false
  confessioProLocoEtTemporeHonorisVelUtilitatis    := petrusViator.characters.confirmation = true

/-- Proof that the canonical `Ω₀` witness model satisfies the full `RespondeoBody` of `ST II-II, qq. 1–3`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody witnessState := by
  unfold FormalSumma.Adjudicated.II_II_Q01_Q03_DeFide.RespondeoBody
  have hDeo : omega0Ontologia.esseIdemCumEssentia .deusActusPurus := rfl
  have hNotPotDeo : ¬ omega0Ontologia.habetPotentiamPass .deusActusPurus := fun h => h rfl
  have hPotPet : omega0Ontologia.habetPotentiamPass (.homo petrusViator) := by intro h; cases h
  have hPotPau : omega0Ontologia.habetPotentiamPass (.homo paulusViator) := by intro h; cases h
  have hFormaPet : omega0Ontologia.formaSubstantialis (.homo petrusViator) := trivial
  have hMatPet : omega0Ontologia.materiaPrima (.homo petrusViator) := trivial
  have hGradDeo : omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus := rfl
  have hGradPanisNotRat : ¬ (omega0Ontologia.gradus .panisSubstantia = .substantiaCompositaRationalis) := by
    intro h; cases h
  have hNotDeoPet : ¬ omega0Ontologia.esseIdemCumEssentia (.homo petrusViator) := by intro h; cases h
  have hPetInVia : petrusViator.statusViae = .inVia := rfl
  have hPauInVia : paulusViator.statusViae = .inVia := rfl
  have hPetNotComp : ¬ (petrusViator.statusViae = .comprehensorBeatus) := by decide
  have hPetBap : petrusViator.characters.baptism = true := rfl
  have hPauBap : paulusViator.characters.baptism = true := rfl
  have hPetConf : petrusViator.characters.confirmation = true := rfl
  have hPetOrd : petrusViator.characters.orders = some .presbyter := rfl
  have hPauOrdNone : paulusViator.characters.orders = none := rfl
  have hPauNotOrd : ¬ (paulusViator.characters.orders = some .presbyter) := by decide
  have hOrdNeq : ¬ (petrusViator.characters.orders = paulusViator.characters.orders) := by decide
  have hPetGrace : petrusViator.graceAndHabits.sanctifyingGrace = true := rfl
  have hPetNotUngraced : ¬ (petrusViator.graceAndHabits.sanctifyingGrace = false) := by decide
  have hPetChar : petrusViator.graceAndHabits.charity = true := rfl
  have hPauNoChar : ¬ (paulusViator.graceAndHabits.charity = true) := by decide
  have hPetInf : petrusViator.graceAndHabits.infusedVirtues = true := rfl
  have hPauNoInf : paulusViator.graceAndHabits.infusedVirtues = false := rfl
  have hPetSyn : petrusViator.graceAndHabits.synderesis = true := rfl
  have hPauSyn : paulusViator.graceAndHabits.synderesis = true := rfl
  have hPetJur : petrusViator.ecclesialBonds.jurisdiction = true := rfl
  have hPetNoMat : ¬ (petrusViator.ecclesialBonds.matrimony = true) := by decide
  have hAgentsMem : petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents := by
    simp [witnessUniverse, Ω₀]
  have hAgentsLen : witnessUniverse.agents.length > 1 := by decide
  have hPetNePau : petrusViator ≠ paulusViator := omega0_non_trivial_agents
  have hNotPetEqPau : ¬ (petrusViator = paulusViator) := hPetNePau
  have hIdNeq : ¬ (petrusViator.personId = paulusViator.personId) := by decide
  have hIdLt : petrusViator.personId < paulusViator.personId := by decide
  have hTrin : ∀ p : PersonaDivina, p = .pater ∨ p = .filius ∨ p = .spiritusSanctus := by
    intro p; cases p
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr rfl)
  have hRat : ∀ r : RatioPraeambuli, r = .citius ∨ r = .communius ∨ r = .certius := by
    intro r; cases r
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr rfl)
  have hLexVera : estLexVera canonicalLexDivina :=
    ⟨hDeo, hAgentsMem, ⟨hPetBap, hPauBap⟩, ⟨hPetSyn, hPauSyn⟩⟩
  have hPraec : ∀ g : GenusPraecepti, g = .negativum ∨ g = .affirmativum := by
    intro g; cases g
    · exact Or.inl rfl
    · exact Or.inr rfl
  dsimp only [witnessState, canonicalOrdoModalis, canonicalImplicitPremises, canonicalLexDivina]
  refine ⟨hFormaPet, hDeo, hPetInVia, hPotPet, ⟨hPetBap, hPauBap⟩, rfl, rfl,
    -- q1.a1
    ⟨rfl, rfl, fun _ => hDeo⟩, hGradDeo, hDeo,
    -- q1.a2
    hNotPotDeo, hDeo, fun _ => ⟨hMatPet, hDeo⟩,
    -- q1.a3
    hNotPotDeo, hNotPotDeo, hDeo, hPotPau, hPauNoInf,
    -- q1.a4
    hPetInVia, hPetNotComp, hPetNotComp, by decide,
    -- q1.a5
    hFormaPet, hNotPotDeo, hNotPetEqPau, hNotPetEqPau, hPetNePau,
    -- q1.a6
    hFormaPet, hNotPotDeo, hPotPet, hDeo, hNotDeoPet,
    -- q1.a7
    hDeo, hIdNeq, hIdLt, hDeo, by decide, by decide, by decide,
    -- q1.a8
    hPetInVia, hDeo, rfl, rfl, rfl, ⟨rfl, rfl, rfl⟩, hTrin,
    -- q1.a9
    hAgentsLen, hPetBap, hPauBap, hDeo,
    -- q1.a10
    hPetOrd, fun _ => hPetJur, fun _ => hPetOrd, hDeo,
    -- q2.a1 (dubitatio, suspicio, opinio, intellectusPrincipiorum, scientiaDemonstrativa, visioBeata, fides, voluntas)
    hPetInVia, id, id,
    hPetInVia, id, id,
    hPetInVia, id, id,
    id, hPetInVia, hPetInVia,
    id, hPetInVia, hPetInVia,
    id, hPetInVia, hPetInVia,
    hPetInVia, hPetInVia, id,
    hPetSyn,
    -- q2.a2
    hDeo, fun _ _ => hDeo, fun _ _ hne => hne, hDeo, hGradDeo, hPetChar,
    -- q2.a3
    hPotPet, fun _ => hPetInf, hPetInVia, id,
    -- q2.a4
    hPauInVia, hRat, hPauNoInf,
    -- q2.a5
    hLexVera, hPetBap, hPauNotOrd, hPauBap, hDeo,
    -- q2.a6
    hOrdNeq, hPetOrd, hPauNotOrd, ⟨hPauOrdNone, hPetOrd⟩, by decide,
    -- q2.a7
    hPetBap, ⟨hPetBap, hPauBap⟩, rfl, by decide, hPauOrdNone,
    -- q2.a8
    hTrin, hDeo, hNotPotDeo, hNotPotDeo, ⟨hPetBap, hPauBap⟩, rfl, by decide, hPauOrdNone,
    -- q2.a9
    rfl, hPetSyn, ⟨hPetGrace, hPetChar⟩, hPauNoChar, hGradPanisNotRat,
    -- q2.a10
    rfl, by decide, hPetInVia, hPetChar, ⟨hPauNoInf, fun _ => rfl, hPetChar, fun _ => ⟨by decide, hPetChar⟩⟩,
    -- q3.a1
    hPetJur, hPetNoMat, hDeo, fun _ => hPetBap, hDeo, hPetConf,
    -- q3.a2
    hPraec, rfl, by decide, hPetNotUngraced, hPetNotUngraced, hPetConf, Or.inl rfl, Or.inr rfl⟩

end FormalSumma.Models.II_II_Q01_Q03_DeFideModel
