import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q73_Q74_DeEucharistia

/-!
@provenance st_id="III.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CorpusChristiVerum", "SanguisChristi", "Simpliciter", "SecundumQuid", "PerSe", "Ratio"]
@english_summary "Canonical Thomistic model witness for ST III, qq. 73-74 (De Eucharistia, 14 articles) grounded in Ω₀ (CanonicalThomisticUniverse), petrusViator, paulusViator, and omega0Ontologia, proving RespondeoBody witnessState and non-triviality (|D| > 1)."
-/

namespace FormalSumma.Models.III_Q73_Q74_DeEucharistiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q73_Q74_DeEucharistia
open FormalSumma.Adjudicated.III_Q73_Q74_DeEucharistia

/-- Canonical Thomistic universe witness anchored to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional equality linking `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- `@non_trivial_witness`: Domain `Ω₀.agents` has cardinality `|D| > 1` (`petrusViator ≠ paulusViator`)
and distinct ontological grades in `EntitasUniversi`. -/
theorem witness_domain_non_trivial :
    witnessUniverse.agents.length > 1 ∧
    petrusViator ≠ paulusViator ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.speciesEucharisticaSineSubiecto := by
  refine ⟨by simp [witnessUniverse, Ω₀], omega0_non_trivial_agents, by decide⟩

/-- Canonical `OrdoModalis` separating `necessariumAbsolute`, `necessariumExSuppositione`, and `conveniens`. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Canonical `DistinctioReEtRatione` preserving real identity across distinct conceptual `rationes`. -/
def witnessDistinctio : DistinctioReEtRatione Ratio where
  idemRe           := fun _ _ => True
  differensRatione := fun a b => a ≠ b

/-- Tripartite Eucharistic structure (`sacramentum tantum`, `res et sacramentum`, `res tantum`). -/
def witnessTriplex : TriplexSacramentum Ratio Ratio Ratio where
  sacramentumTantum := ⟨"speciesPanisEtVini"⟩
  resEtSacramentum  := ⟨"corpusEtSanguisChristi"⟩
  resTantum         := ⟨"unitasCorporisMystici"⟩

/-- Canonical transubstantiation status grounded in `Ω₀` and `omega0Ontologia`. -/
def witnessStatusConsecrationis : StatusConsecrationis EntitasUniversi where
  substantiaPanisAnte      := EntitasUniversi.panisSubstantia = .panisSubstantia
  substantiaPanisPost      := False
  corpusChristiVerumPost   := witnessUniverse.eucharistia = true
  annihilatioPanis         := False
  accidentiaPanisRemanent  := omega0Ontologia.aptitudoAdSubiectum .speciesEucharisticaSineSubiecto
  dimensioQuantitativaSust := witnessUniverse.dimensioSust = true
  estConversioTotalis      := True

/-- Many-to-many *Disputatio* resolution relation matching all 14 articles including `III.q73.a6` (0 RES). -/
def witnessNexus : NexusDisputationis → Prop
  | ⟨a, .obj _, some _, .refutedPremise⟩          => a ≠ id_III_q73_a6
  | ⟨a, .obj _, some _, .distinguishedSecundumQuid⟩ => a ≠ id_III_q73_a6
  | ⟨a, .obj _, none, .absorbedInRespondeo⟩       => a = id_III_q73_a6
  | _                                               => False

/--
@non_trivial_witness
Canonical witness state for `ST III, qq. 73-74` grounded in `Ω₀`, `petrusViator`,
`paulusViator`, `omega0Ontologia`, and `defaultIP`.
-/
def witnessState : III_Q73_Q74_DeEucharistiaState where
  ip                     := defaultIP
  U                      := EntitasUniversi
  ontologia              := omega0Ontologia
  ordoModalis            := witnessOrdoModalis
  distinctioConceptualis := witnessDistinctio
  triplexEucharistia     := witnessTriplex
  statusPanis            := witnessStatusConsecrationis
  statusVini             := witnessStatusConsecrationis
  eucharistia            := .speciesEucharisticaSineSubiecto
  baptismus              := .homo petrusViator
  confirmatio            := .homo paulusViator
  aquaAdmixta            := .albedoInhaerens
  naturaPanisTriticei    := ⟨.panisSubstantia⟩
  esseSacramenti         := ⟨.speciesEucharisticaSineSubiecto⟩
  ratioEucharistiae      := ⟨"sacramentumCharitatis"⟩
  predPerfectioSacramenti :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        r = RespectusEucharisticus.quoadPerfectionemExAlimento ∧
        x = .speciesEucharisticaSineSubiecto }
  predEfficaciaSpecierum :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        r = RespectusEucharisticus.quoadVirtutemCorporisChristi ∧
        x = .speciesEucharisticaSineSubiecto }
  predPerfectioInCons :=
    { simpliciter  := fun _ => True
      secundumQuid := fun r x =>
        r = RespectusEucharisticus.quoadSacrumAbsoluteInConsecratione ∧
        x = .speciesEucharisticaSineSubiecto }
  predUnitasSacramenti :=
    { simpliciter  := fun x => x = .speciesEucharisticaSineSubiecto
      secundumQuid := fun r x =>
        r = RespectusEucharisticus.quoadPluralitatemMaterialem ∧
        x = .speciesEucharisticaSineSubiecto }
  predNecessitasRitus :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r g =>
        r = RespectusEucharisticus.quoadRitumEtCongruentiam ∧
        g = GenusPanis.triticeusAzymus }
  predNecessitasAquae :=
    { simpliciter  := fun g => g = GenusLiquoris.vinumDeVite
      secundumQuid := fun r g =>
        r = RespectusEucharisticus.quoadSignificationemEffectusPassionis ∧
        g = GenusLiquoris.aquaNaturalis }
  -- Q73.a1
  eucharistiaEstSacramentum              := witnessUniverse.eucharistia = true
  ordinaturAdAlimentumSpirituale         := True
  vitaSpiritualisConformaturCorporali    := True
  perficiturInConsecrationeMateriae      := True
  perficiturInUsuMateriae                := False
  continetChristumSacrumAbsolute         := True
  speciesOperanturVirtuteCorporisChristi := True
  speciesOperanturExSe                   := False
  resEtSacramentumInMateria              := True
  resTantumInSuscipiente                 := True
  -- Q73.a2
  eucharistiaUnumFormaliterEtPerfective  := True
  eucharistiaPluraMaterialiter           := True
  eucharistiaPluraFormaliter             := False
  refectioExCiboEtPotu                   := True
  -- Q73.a3
  resSacramentiNecessariaAdSalutem         := True
  potestHaberiInVotoAnteReceptionem        := True
  baptismusPrincipiumVitaeSpiritualis      := petrusViator.characters.baptism = true
  eucharistiaConsummatioEtFinis            := True
  parvuliBaptizatiOrdinanturAdEucharistiam := paulusViator.characters.baptism = true
  parvuliNonBaptizatiHabentBaptismumInVoto := False
  necessariaEodemModoAcBaptismus           := False
  -- Q73.a4
  habetTriplicemSignificationem := True
  nomenSignificat := fun n t =>
    match n, t with
    | .sacrificium, .praeteritumPassio        => True
    | .hostia,      .praeteritumPassio        => True
    | .communio,    .praesensUnitasEcclesiae  => True
    | .synaxis,     .praesensUnitasEcclesiae  => True
    | .viaticum,    .futurumFruitioDivina     => True
    | .eucharistia, .futurumFruitioDivina     => True
    | .metalepsis,  .futurumFruitioDivina     => True
    | _, _                                    => False
  eademResDiversaeRationes := fun a b => a ≠ b
  -- Q73.a5
  institutaInCenaNovissima         := True
  institutioConvenientissima       := True
  successitAgnoPaschali            := True
  memorialePassionisInFuturum      := True
  ordoIntentionisPraecedit         := True
  potuitInstituiAnteIncarnationem  := False
  -- Q73.a6
  figuraPraecipuaStrati := fun f r =>
    match f with
    | .oblatioMelchisedech   => r = witnessTriplex.sacramentumTantum
    | .sacrificiumExpiationis => r = witnessTriplex.resEtSacramentum
    | .manna                 => r = witnessTriplex.resTantum
    | .agnusPaschalis        => False
  agnusPaschalisRepraesentatOmniaTria := True
  agnusPaschalisEstPraecipuaFigura    := True
  figuraConfertVeritatemGratiae       := fun _ => False
  -- Q74.a1
  panisEtVinumPropriaMateria                := True
  institutumSubSpeciePanisEtVini            := True
  significatSeparationemCorporisEtSanguinis := True
  significatUnitatemEcclesiaeExMultis       := True
  materiaExCaseoVelSanguineVelAquaSola      := False
  -- Q74.a2
  requiriturDeterminataQuantitasMateriae := False
  ordinaturAdUsumFideliumAbsolute        := True
  numerusFideliumDeterminatus            := False
  intentioPravaTollitConsecrationem      := False
  -- Q74.a3
  panisValidus := fun g =>
    match g with
    | .triticeusAzymus      => True
    | .triticeusFermentatus => True
    | _                     => False
  admixtioModicaMutatSpeciem := False
  corruptioTotalisTollitValorem := True
  -- Q74.a4
  azymumNecessariumAdValoremSacramenti := False
  necessitasPraeceptiRitusEcclesiae    := True
  consuetudoAzymorumRationabilior      := True
  consuetudoGraecorumRationabilis      := True
  -- Q74.a5
  vinumValidum := fun g =>
    match g with
    | .vinumDeVite => True
    | .mustum      => True
    | _            => False
  mustumProhibitumExtraNecessitatem := True
  -- Q74.a6
  aquaAdmiscendaVinoExPraecepto      := True
  significatUnionemPopuliCumChristo  := True
  significatFluxumExLatereChristi    := True
  -- Q74.a7
  admixtioAquaeDeNecessitateSacramenti := False
  aquaInFarinaNecessariaAdPanem        := True
  -- Q74.a8
  aquaApponendaInModicaQuantitate           := True
  aquaApponendaInMagnaQuantitate            := False
  aquaConvertiturInVinumEtVinumInSanguinem  := True
  excessusAquaeCorrumpitSpeciem             := True
  aquaApponendaInIpsaCelebratione           := True
  -- Disputatio predicates
  obiectioHold  := fun _ _ => False
  sedContraHold := fun _ j => j = 1
  respondeoHold := fun _ => True
  responsioHold := fun a _ => a ≠ id_III_q73_a6
  nexusResolvit := witnessNexus

/-- Proof that `witnessState` satisfies `DisputatioSound`. -/
theorem witness_disputatio_sound : DisputatioSound witnessState := by
  refine ⟨?_, ?_, ?_⟩
  · intro a i j h
    exact ⟨h, id⟩
  · intro a i j h
    exact ⟨h, id⟩
  · intro a i _
    exact ⟨trivial, id⟩

/--
@provenance st_id="III.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Esse", "Simpliciter", "SecundumQuid", "CorpusChristiVerum"]
@english_summary "Constructive proof that witnessState (grounded in Ω₀) satisfies the full restrictive RespondeoBody for ST III, qq. 73-74."
-/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, witness_disputatio_sound, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- Body_III_q73_a1
    refine ⟨rfl, trivial, trivial, trivial, id, trivial, trivial, id, trivial, trivial,
            by simp [witnessState, witnessTriplex], by simp [witnessState, witnessTriplex],
            id, ⟨rfl, rfl⟩, id, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩,
            trivial, rfl,
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus]⟩
  · -- Body_III_q73_a2
    refine ⟨trivial, trivial, id, trivial, rfl, ⟨rfl, rfl⟩,
            trivial, rfl,
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus]⟩
  · -- Body_III_q73_a3
    refine ⟨trivial, trivial, rfl, trivial, rfl, id, id, trivial, id,
            trivial, rfl,
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus]⟩
  · -- Body_III_q73_a4
    refine ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial,
            by simp [witnessState], by simp [witnessState],
            trivial, by simp [witnessState, witnessTriplex, witnessDistinctio],
            trivial, rfl,
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus]⟩
  · -- Body_III_q73_a5
    refine ⟨trivial, trivial, trivial, trivial, trivial, trivial, id,
            trivial, rfl,
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus]⟩
  · -- Body_III_q73_a6
    refine ⟨rfl, rfl, rfl, trivial, trivial, id, trivial, rfl, ?_, ?_, rfl, rfl, rfl⟩
    · intro _ h
      exact h rfl
    · intro i j m h
      cases m <;> simp [witnessState, witnessNexus] at h
  · -- Body_III_q74_a1
    refine ⟨trivial, trivial, trivial, trivial, id,
            ⟨rfl, id, rfl, id, trivial, rfl, trivial⟩,
            ⟨rfl, id, rfl, id, trivial, rfl, trivial⟩,
            trivial, rfl,
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus]⟩
  · -- Body_III_q74_a2
    refine ⟨id, trivial, id, id, trivial, rfl,
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus]⟩
  · -- Body_III_q74_a3
    refine ⟨trivial, trivial, id, id, id, id, trivial,
            trivial, rfl,
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus]⟩
  · -- Body_III_q74_a4
    refine ⟨id, trivial, trivial, trivial, id, ⟨rfl, rfl⟩,
            trivial, rfl,
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus]⟩
  · -- Body_III_q74_a5
    refine ⟨trivial, trivial, trivial, id, id, id,
            trivial, rfl,
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus]⟩
  · -- Body_III_q74_a6
    refine ⟨trivial, trivial, trivial, trivial,
            trivial, rfl,
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus]⟩
  · -- Body_III_q74_a7
    refine ⟨id, trivial, by simp [witnessState], ⟨rfl, rfl⟩, rfl,
            trivial, rfl,
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus]⟩
  · -- Body_III_q74_a8
    refine ⟨trivial, id, trivial, trivial, trivial,
            trivial, rfl,
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus],
            by simp [witnessState, witnessNexus]⟩

end FormalSumma.Models.III_Q73_Q74_DeEucharistiaModel
