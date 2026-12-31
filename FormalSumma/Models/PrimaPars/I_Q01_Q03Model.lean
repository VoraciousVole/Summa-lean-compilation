import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q01_Q03

/-!
@provenance st_id="I.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SacraDoctrina", "Subalternatio", "Habitus", "Ratio", "Esse", "Essentia", "Quidditas", "Natura", "Suppositum", "Beatitudo", "ActusPurus", "AnalogiaEntis", "GradusEntis", "QuoadSe", "QuoadNos", "PerSeNotum", "DemonstratioQuia", "SpeciesSacramentalis"]
@english_summary "Non-trivial model witness for ST I, qq. 1-3 (I_Q01_Q03_SacraDoctrinaEsseEtSimplicitas) instantiated directly over the canonical Thomistic universe Ω₀ (CanonicalThomisticUniverse, omega0Ontologia, EntitasUniversi, petrusViator, paulusViator), proving RespondeoBody witnessState and distinctness (|D| > 1) with zero sorry/axiom/native_decide."
-/

namespace FormalSumma.Models.I_Q01_Q03Model

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q01_Q03
open FormalSumma.Adjudicated.I_Q01_Q03

/-! ## Non-Trivial Auxiliary Witness Carriers -/

/-- Distinct sciences instantiating the `Scientia` domain of `I_Q01_Q03State`. -/
inductive ScientiaWitness where
  | scientiaDei
  | sacraDoctrina
  | philosophiaNaturalis
  | metaphysica
  deriving DecidableEq, Repr

/-- Distinct scriptural expressions instantiating `VerbumScripturae` (`I.q1.a9`–`a.10`). -/
inductive VerbumWitness where
  | inPrincipio
  | lexVetusFigura
  | brachiumDomini
  deriving DecidableEq, Repr

/-- Distinct signified realities instantiating `ResSignificata` (`I.q1.a10`). -/
inductive ResWitness where
  | creatio
  | christus
  | virtusDivina
  deriving DecidableEq, Repr

/-! ## Canonical Universe & Ontologia Witness -/

/-- The canonical universe bound by this model witness is definitionally `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Canonical `SacraDoctrina` instance distinguishing God's higher science from human sacred doctrine. -/
def witnessSacraDoctrina : SacraDoctrina ScientiaWitness where
  scientiaSuperna    := .scientiaDei
  scientiaSubalterna := .sacraDoctrina
  revelatioDivina    := fun s => s = .sacraDoctrina ∨ s = .scientiaDei
  subalternatio      := True

/-- Canonical non-collapsing Thomistic modal order imported from `Ω₀` (`omega0OrdoModalis`). -/
def witnessOrdoModalis : OrdoModalis := omega0OrdoModalis

/--
@non_trivial_witness
Instantiation of `FormalSumma.Adjudicated.I_Q01_Q03.I_Q01_Q03State` directly over `Ω₀`:
- Carrier `U := EntitasUniversi` (populating all six `GradusEntis` grades, including `deusActusPurus`,
  `angelusMichael`, `homo petrusViator`, `homo paulusViator`, `panisSubstantia`, `albedoInhaerens`,
  and `speciesEucharisticaSineSubiecto`).
- Ontology `ontologia := omega0Ontologia` (reused verbatim without modification).
- Multi-element `ScientiaWitness`, `GenusAuctoritatis`, `VerbumWitness`, and `ResWitness` carriers.
- Packet-faithful `hasObjection`, `hasSedContra`, `hasReply`, `replyResolvesObjection`, and
  `directRespondeoResolves` predicates matching `disputatioOf` across all 21 articles.
-/
def witnessState : I_Q01_Q03State where
  ip                              := defaultIP
  U                               := EntitasUniversi
  ontologia                       := omega0Ontologia
  ordoModalis                     := witnessOrdoModalis
  Scientia                        := ScientiaWitness
  Auctoritas                      := GenusAuctoritatis
  VerbumScripturae                := VerbumWitness
  ResSignificata                  := ResWitness
  deus                            := .deusActusPurus
  sacraDoctrina                   := witnessSacraDoctrina
  philosophiaNaturalis            := .philosophiaNaturalis
  essentiaDei                     := ⟨.deusActusPurus⟩
  esseDei                         := ⟨.deusActusPurus⟩
  quidditasDei                    := ⟨.deusActusPurus⟩
  naturaDei                       := ⟨.deusActusPurus⟩
  suppositumDei                   := ⟨.deusActusPurus⟩
  distinctioDei                   := {
    idemRe           := fun x y => x = y
    differensRatione := fun x y =>
      match x, y with
      | .deusActusPurus, .deusActusPurus => True
      | _, _ => False
  }
  hasObjection                    := fun a o =>
    o ∈ (disputatioOf a).directRespObjs ∨
    ∃ r m, (r, o, m) ∈ (disputatioOf a).replyMappings
  hasSedContra                    := fun a s =>
    match a, s with
    | .I_q3_a8, .sc1 => True
    | .I_q3_a8, .sc2 => True
    | _, .sc1        => True
    | _, .sc2        => False
  hasReply                        := fun a r =>
    ∃ o m, (r, o, m) ∈ (disputatioOf a).replyMappings
  replyResolvesObjection          := fun a r o m =>
    (r, o, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves         := fun a o =>
    o ∈ (disputatioOf a).directRespObjs
  -- Question 1: Sacra Doctrina
  praeterPhilosophiamNecessaria   := True
  salusHumana                     := True
  beatitudoSupernaturalis         := True
  exceditRationemNaturalem        := True
  veritatesRationalesRevelatae    := True
  estScientia                     := fun _ => True
  habitusScientiae                := fun s => s ≠ .scientiaDei
  scientiaQualificata             := {
    simpliciter  := fun s => s = .sacraDoctrina ∨ s = .scientiaDei
    secundumQuid := fun r s => s = .sacraDoctrina ∨ (r = .speculativa ∧ s = .metaphysica)
  }
  ratioFormalis                   := fun
    | .scientiaDei          => ⟨"divinitusRevelabile"⟩
    | .sacraDoctrina        => ⟨"divinitusRevelabile"⟩
    | .philosophiaNaturalis => ⟨"ensMobile"⟩
    | .metaphysica          => ⟨"ensInQuantumEns"⟩
  ratioDivinitusRevelabilis       := ⟨"divinitusRevelabile"⟩
  estUnaScientia                  := True
  estSpeculativa                  := True
  estPractica                     := True
  magisSpeculativaQuamPractica    := True
  nobiliorAliisScientiis          := fun s => s = .philosophiaNaturalis ∨ s = .metaphysica
  aliaeScientiaeAncillae          := fun s => s = .philosophiaNaturalis ∨ s = .metaphysica
  nobilitasScientiae              := fun
    | .philosophiaNaturalis => 1
    | .metaphysica          => 2
    | .sacraDoctrina        => 3
    | .scientiaDei          => 4
  estSapientiaSimpliciter         := True
  virtusIntellectualis            := fun s => s ≠ .scientiaDei
  iudicatEtOrdinatAlias           := fun s => s = .philosophiaNaturalis ∨ s = .metaphysica
  subiectumScientiae              := fun
    | .scientiaDei          => .deusActusPurus
    | .sacraDoctrina        => .deusActusPurus
    | .philosophiaNaturalis => .panisSubstantia
    | .metaphysica          => .angelusMichael
  subRationeDei                   := fun x => x = .deusActusPurus
  argumentaturExPrincipiis        := True
  argumentaturAdPrincipia         := False
  genusAuctoritatis               := id
  certitudoAuctoritatis           := fun
    | .scripturaCanonica   => .proprieExNecessitate
    | .doctoresEcclesiae   => .proprieProbabiliter
    | .philosophiNaturales => .extrinsecumProbabiliter
  gratiaPerficitNaturam           := True
  adSecundumReparatum_I_q1_a8     := True
  utiturMetaphoris                := True
  propterInfirmitatemIntellectus  := True
  auctorScripturaeDeus            := True
  sensusPresent                   := fun s w =>
    match s, w with
    | .litteralis, _                  => True
    | .allegoricus, .lexVetusFigura   => True
    | .moralis, .brachiumDomini       => True
    | .anagogicus, .inPrincipio       => True
    | _, _                            => False
  significatioPerVerba            := fun w r =>
    match w, r with
    | .inPrincipio, .creatio       => True
    | .lexVetusFigura, .christus   => True
    | .brachiumDomini, .virtusDivina => True
    | _, _                         => False
  sensusSpiritFundInLitt          := fun s w =>
    estSensusSpiritualis s ∧ (match s, w with
      | .allegoricus, .lexVetusFigura => True
      | .moralis, .brachiumDomini     => True
      | .anagogicus, .inPrincipio     => True
      | _, _                          => False)
  argumentumExSoloLitterali       := True
  nullaConfusioExPluriSensu       := True
  lexVetusFiguraNovae             := True
  -- Question 2: An Deus Sit
  deumEsse                        := True
  deumEssePerSeNotum              := ⟨True, False⟩
  essentiaDeiNotaQuoadNos         := False
  demonstratioDeumEsse            := fun
    | .propterQuid => False
    | .quia        => True
  demonstratioQuiaValida          := True
  effectusNotiorQuoadNos          := True
  causalitasVia                   := fun _ => .perSe
  viaProbat                       := fun _ => True
  regressusInfinitusPerSe         := fun _ => False
  viaDucitAdActumPurum            := fun _ x => x = .deusActusPurus
  motusExigitPrimumMotorem        := True
  causaEfficiensPrima             := True
  possibileExigitNecessarium      := True
  gradusPerfectionisMaxime        := True
  gubernatioOrdinator             := True
  malumPermittiturPropterBonum    := True
  -- Question 3: De Dei Simplicitate
  compositioIn                    := fun x m =>
    match x, m with
    | .deusActusPurus, _ => False
    | .angelusMichael, .essentiaEtEsse => True
    | .angelusMichael, .genusEtDifferentia => True
    | .angelusMichael, .subiectumEtAccidens => True
    | .homo _, _ => True
    | .panisSubstantia, _ => True
    | .albedoInhaerens, .cumAliis => True
    | .speciesEucharisticaSineSubiecto, .essentiaEtEsse => True
    | _, _ => False
  estCorpus                       := fun
    | .homo _ | .panisSubstantia => True
    | _ => False
  habetQuantitatem                := fun
    | .homo _ | .panisSubstantia | .albedoInhaerens | .speciesEucharisticaSineSubiecto => True
    | _ => False
  estInPotentia                   := fun x => x ≠ .deusActusPurus
  estNobilissimumEns              := fun x => x = .deusActusPurus
  compositusMateriaForma          := fun
    | .homo _ | .panisSubstantia => True
    | _ => False
  formaPerSeSubsistens            := fun
    | .deusActusPurus | .angelusMichael => True
    | _ => False
  idemCumSuaEssentia              := fun x => x = .deusActusPurus
  esseIdemCumEssentiaDei          := fun x => x = .deusActusPurus
  estEssePerEssentiam             := fun x => x = .deusActusPurus
  estEssePerParticipationem       := fun x => x ≠ .deusActusPurus
  inCreaturaEsseDiffEssentia      := fun x => x ≠ .deusActusPurus
  estInGenereProper               := fun
    | .angelusMichael | .homo _ | .panisSubstantia => True
    | _ => False
  estInGenerePerReductionem       := fun
    | .albedoInhaerens | .speciesEucharisticaSineSubiecto => True
    | _ => False
  analogiaDeiEtCreaturae          := .analogiaProportionalitatis
  habetAccidens                   := fun
    | .angelusMichael | .homo _ | .panisSubstantia => True
    | _ => False
  estOmninoSimplex                := fun x => x = .deusActusPurus
  partesPrioresToto               := fun
    | .homo _ | .panisSubstantia => True
    | _ => False
  intratCompositionemAliorum      := fun
    | .panisSubstantia | .albedoInhaerens => True
    | _ => False
  errorRefutatus                  := fun _ => True
  causaEfficiensNonMaterialis     := fun x => x = .deusActusPurus
  virtusInfinitaDei               := fun x => x = .deusActusPurus

/-! ## Direct `rfl` Unifications with `Ω₀` -/

/-- Definitional unification tying `witnessUniverse` directly to `Ω₀`. -/
theorem witness_unifies_omega0 : witnessUniverse = Ω₀ := rfl

/-- Definitional unification tying `witnessState.ontologia` directly to `omega0Ontologia`. -/
theorem witness_ontologia_unifies_omega0 : witnessState.ontologia = omega0Ontologia := rfl

/-- Definitional unification tying `witnessState.deus` to `EntitasUniversi.deusActusPurus`. -/
theorem witness_deus_unifies_omega0 : witnessState.deus = EntitasUniversi.deusActusPurus := rfl

/-- Definitional verification of `gradusOf` across representative `Ω₀` entities. -/
theorem witness_gradusOf_unifies_omega0 :
    witnessState.ontologia.gradus .deusActusPurus = GradusEntis.actusPurusDeus ∧
    witnessState.ontologia.gradus .angelusMichael = GradusEntis.substantiaSeparataAngelus ∧
    witnessState.ontologia.gradus (.homo petrusViator) = GradusEntis.substantiaCompositaRationalis ∧
    witnessState.ontologia.gradus (.homo paulusViator) = GradusEntis.substantiaCompositaRationalis ∧
    witnessState.ontologia.gradus .panisSubstantia = GradusEntis.substantiaCorporeaBruta ∧
    witnessState.ontologia.gradus .albedoInhaerens = GradusEntis.accidensInhaerens ∧
    witnessState.ontologia.gradus .speciesEucharisticaSineSubiecto =
      GradusEntis.speciesSacramentalisSineSubiecto :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Definitional verification of the canonical agent identities in `Ω₀`. -/
theorem witness_agents_personIds_rfl :
    petrusViator.personId = 1 ∧
    paulusViator.personId = 2 ∧
    witnessUniverse.agents = [petrusViator, paulusViator] :=
  ⟨rfl, rfl, rfl⟩

/-! ## Non-Triviality (`|D| > 1`) Theorems -/

/--
@non_trivial_witness
Proves `|agents| > 1` and distinctness of canonical rational agents in `Ω₀` (`petrusViator ≠ paulusViator`).
-/
theorem witness_non_trivial_agents :
    petrusViator ≠ paulusViator ∧
    1 < witnessUniverse.agents.length :=
  ⟨omega0_non_trivial_agents, by decide⟩

/--
@non_trivial_witness
Proves `|U| > 1` over `EntitasUniversi` and distinctness of God, angels, human viatores, bread, and accidents.
-/
theorem witness_non_trivial_entities :
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.angelusMichael ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.homo petrusViator ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator ∧
    EntitasUniversi.panisSubstantia ≠ EntitasUniversi.speciesEucharisticaSineSubiecto := by
  decide

/--
@non_trivial_witness
Proves `|Scientia| > 1` (distinguishing sacred doctrine from natural philosophy and God's own science).
-/
theorem witness_non_trivial_scientia :
    witnessState.philosophiaNaturalis ≠ witnessState.sacraDoctrina.scientiaSubalterna ∧
    witnessState.sacraDoctrina.scientiaSubalterna ≠ witnessState.sacraDoctrina.scientiaSuperna := by
  dsimp [witnessState, witnessSacraDoctrina]
  decide

/-! ## Main Model-Satisfaction Proof -/

/-- `witnessState` (instantiated directly over `Ω₀`) satisfies the full `RespondeoBody` of `I_Q01_Q03`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_Q01_Q03.RespondeoBody witnessState := by
  refine ⟨defaultIP_conjunction, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro a o hO
      rcases hO with hDir | ⟨r, m, hMap⟩
      · exact Or.inr hDir
      · exact Or.inl ⟨r, m, ⟨o, m, hMap⟩, hMap⟩
    · intro _ _ _ _ h; exact h
    · exact ⟨Or.inl (by decide), Or.inl (by decide), trivial,
        by rintro r ⟨o, m, h⟩; cases r <;> simp [disputatioOf] at h,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
    · exact ⟨Or.inr ⟨.res1, .refutedPremise, by decide⟩,
        Or.inr ⟨.res2, .refutedPremise, by decide⟩,
        trivial,
        ⟨.obj1, .refutedPremise, by decide⟩,
        ⟨.obj2, .refutedPremise, by decide⟩,
        by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
    · exact ⟨trivial, trivial⟩
    · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
        (dsimp [witnessState]; decide)
  · -- CoreQ1_SacraDoctrina
    refine ⟨trivial, trivial, trivial, trivial, trivial, trivial,
      trivial, by dsimp [witnessState, witnessSacraDoctrina]; decide, trivial, Or.inl rfl, Or.inl rfl,
      trivial, rfl, by decide,
      trivial, trivial, trivial, Or.inl rfl, Or.inl rfl,
      Or.inl rfl, Or.inl rfl, by decide, Or.inl rfl, Or.inl rfl,
      trivial, by dsimp [witnessState, witnessSacraDoctrina]; decide, Or.inl rfl, Or.inl rfl,
      rfl, rfl,
      trivial, id, trivial, trivial, rfl, rfl, rfl,
      trivial, trivial, trivial,
      trivial, trivial, trivial, trivial,
      ?_, ?_⟩
    · intro w _
      cases w with
      | inPrincipio   => exact ⟨.creatio, trivial⟩
      | lexVetusFigura => exact ⟨.christus, trivial⟩
      | brachiumDomini => exact ⟨.virtusDivina, trivial⟩
    · intro s w hSp hPres
      exact ⟨hSp, by cases s <;> cases w <;> simp [estSensusSpiritualis, witnessState] at hSp hPres ⊢⟩
  · -- CoreQ2_AnDeusSit
    refine ⟨trivial, id, id, id, trivial, trivial, trivial,
      trivial, rfl, trivial, trivial, trivial, trivial, trivial, trivial,
      fun _ => ⟨rfl, id, trivial, rfl⟩⟩
  · -- CoreQ3_Simplicitas
    refine ⟨id, id, (fun h => h rfl), rfl, id, trivial, rfl, rfl, rfl, rfl, rfl, rfl,
      rfl, rfl, rfl, rfl, (fun h => h rfl), ?_,
      id, id, Or.inr rfl, id, rfl, id, (fun _ h => h),
      id, rfl, rfl, fun _ => trivial⟩
    intro c hc
    cases c with
    | deusActusPurus => exact False.elim (hc rfl)
    | angelusMichael => exact ⟨by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
    | homo _ => exact ⟨(by intro h; cases h), (by intro h; cases h)⟩
    | panisSubstantia => exact ⟨by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
    | corpusNaturaleLapideum => exact ⟨by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
    | animalIrrationaleBrutum => exact ⟨by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
    | albedoInhaerens => exact ⟨by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
    | habitusQualitasInhaerens => exact ⟨by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩
    | speciesEucharisticaSineSubiecto =>
      exact ⟨by dsimp [witnessState]; decide, by dsimp [witnessState]; decide⟩

/-- Concrete downstream check: applying `thm_I_q3_a4` to `Ω₀` separates God from angels, humans, and Eucharistic species. -/
theorem omega0_creatures_participated_esse :
    (witnessState.inCreaturaEsseDiffEssentia .angelusMichael ∧
     witnessState.estEssePerParticipationem .angelusMichael) ∧
    (witnessState.inCreaturaEsseDiffEssentia (.homo petrusViator) ∧
     witnessState.estEssePerParticipationem (.homo petrusViator)) ∧
    (witnessState.inCreaturaEsseDiffEssentia (.homo paulusViator) ∧
     witnessState.estEssePerParticipationem (.homo paulusViator)) ∧
    (witnessState.inCreaturaEsseDiffEssentia .speciesEucharisticaSineSubiecto ∧
     witnessState.estEssePerParticipationem .speciesEucharisticaSineSubiecto) := by
  have hCreat := (thm_I_q3_a4 witnessState witness_satisfies_body).2.2.2.2.2.2.2.2.1
  exact ⟨hCreat .angelusMichael (by decide),
    hCreat (.homo petrusViator) (by decide),
    hCreat (.homo paulusViator) (by decide),
    hCreat .speciesEucharisticaSineSubiecto (by decide)⟩

end FormalSumma.Models.I_Q01_Q03Model
