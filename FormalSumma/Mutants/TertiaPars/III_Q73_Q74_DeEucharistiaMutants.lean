import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q73_Q74_DeEucharistia

/-!
@provenance st_id="III.q73.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Simpliciter", "SecundumQuid", "CorpusChristiVerum", "SanguisChristi", "Conveniens"]
@english_summary "Adversarial mutant verification suite for ST III, qq. 73-74 (De Eucharistia) proving both refutation under RespondeoBody and counterfeit satisfiability for six distinct OBJ_* and MUT_* counter-positions without importing the Model file."
-/

namespace FormalSumma.Mutants.III_Q73_Q74_DeEucharistiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q73_Q74_DeEucharistia
open FormalSumma.Adjudicated.III_Q73_Q74_DeEucharistia

/-- Local baseline `OrdoModalis` for counterfeit-satisfiability constructions. -/
private def baseOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Modal ordering collapsing `necessariumAbsolute` onto `necessariumExSuppositione` for rigorist mutants. -/
private def collapsedOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Local baseline carrier state grounded in `Ω₀` and `omega0Ontologia` for mutant falsification. -/
private def baseCounterState : III_Q73_Q74_DeEucharistiaState where
  ip                     := defaultIP
  U                      := EntitasUniversi
  ontologia              := omega0Ontologia
  ordoModalis            := baseOrdoModalis
  distinctioConceptualis := { idemRe := fun _ _ => True, differensRatione := fun a b => a ≠ b }
  triplexEucharistia     := ⟨⟨"species"⟩, ⟨"corpusChristi"⟩, ⟨"unitasEcclesiae"⟩⟩
  statusPanis            := ⟨True, False, Ω₀.eucharistia = true, False, True, Ω₀.dimensioSust = true, True⟩
  statusVini             := ⟨True, False, Ω₀.eucharistia = true, False, True, Ω₀.dimensioSust = true, True⟩
  eucharistia            := .speciesEucharisticaSineSubiecto
  baptismus              := .homo petrusViator
  confirmatio            := .homo paulusViator
  aquaAdmixta            := .albedoInhaerens
  naturaPanisTriticei    := ⟨.panisSubstantia⟩
  esseSacramenti         := ⟨.speciesEucharisticaSineSubiecto⟩
  ratioEucharistiae      := ⟨"sacramentum"⟩
  predPerfectioSacramenti := { simpliciter := fun _ => False, secundumQuid := fun _ _ => True }
  predEfficaciaSpecierum  := { simpliciter := fun _ => False, secundumQuid := fun _ _ => True }
  predPerfectioInCons     := { simpliciter := fun _ => True,  secundumQuid := fun _ _ => True }
  predUnitasSacramenti    := { simpliciter := fun _ => True,  secundumQuid := fun _ _ => True }
  predNecessitasRitus     := { simpliciter := fun _ => False, secundumQuid := fun _ _ => True }
  predNecessitasAquae     := { simpliciter := fun g => g = .vinumDeVite, secundumQuid := fun _ _ => True }
  eucharistiaEstSacramentum              := True
  ordinaturAdAlimentumSpirituale         := True
  vitaSpiritualisConformaturCorporali    := True
  perficiturInConsecrationeMateriae      := True
  perficiturInUsuMateriae                := False
  continetChristumSacrumAbsolute         := True
  speciesOperanturVirtuteCorporisChristi := True
  speciesOperanturExSe                   := False
  resEtSacramentumInMateria              := True
  resTantumInSuscipiente                 := True
  eucharistiaUnumFormaliterEtPerfective  := True
  eucharistiaPluraMaterialiter           := True
  eucharistiaPluraFormaliter             := False
  refectioExCiboEtPotu                   := True
  resSacramentiNecessariaAdSalutem         := True
  potestHaberiInVotoAnteReceptionem        := True
  baptismusPrincipiumVitaeSpiritualis      := True
  eucharistiaConsummatioEtFinis            := True
  parvuliBaptizatiOrdinanturAdEucharistiam := True
  parvuliNonBaptizatiHabentBaptismumInVoto := False
  necessariaEodemModoAcBaptismus           := False
  habetTriplicemSignificationem          := True
  nomenSignificat                        := fun _ _ => True
  eademResDiversaeRationes               := fun _ _ => True
  institutaInCenaNovissima               := True
  institutioConvenientissima             := True
  successitAgnoPaschali                  := True
  memorialePassionisInFuturum            := True
  ordoIntentionisPraecedit               := True
  potuitInstituiAnteIncarnationem        := False
  figuraPraecipuaStrati                  := fun _ _ => True
  agnusPaschalisRepraesentatOmniaTria    := True
  agnusPaschalisEstPraecipuaFigura       := True
  figuraConfertVeritatemGratiae          := fun _ => False
  panisEtVinumPropriaMateria                := True
  institutumSubSpeciePanisEtVini            := True
  significatSeparationemCorporisEtSanguinis := True
  significatUnitatemEcclesiaeExMultis       := True
  materiaExCaseoVelSanguineVelAquaSola      := False
  requiriturDeterminataQuantitasMateriae := False
  ordinaturAdUsumFideliumAbsolute        := True
  numerusFideliumDeterminatus            := False
  intentioPravaTollitConsecrationem      := False
  panisValidus := fun g =>
    match g with
    | .triticeusAzymus | .triticeusFermentatus => True
    | _ => False
  admixtioModicaMutatSpeciem             := False
  corruptioTotalisTollitValorem          := True
  azymumNecessariumAdValoremSacramenti   := False
  necessitasPraeceptiRitusEcclesiae      := True
  consuetudoAzymorumRationabilior        := True
  consuetudoGraecorumRationabilis        := True
  vinumValidum := fun g =>
    match g with
    | .vinumDeVite | .mustum => True
    | _ => False
  mustumProhibitumExtraNecessitatem      := True
  aquaAdmiscendaVinoExPraecepto          := True
  significatUnionemPopuliCumChristo      := True
  significatFluxumExLatereChristi        := True
  admixtioAquaeDeNecessitateSacramenti   := False
  aquaInFarinaNecessariaAdPanem          := True
  aquaApponendaInModicaQuantitate           := True
  aquaApponendaInMagnaQuantitate            := False
  aquaConvertiturInVinumEtVinumInSanguinem  := True
  excessusAquaeCorrumpitSpeciem             := True
  aquaApponendaInIpsaCelebratione           := True
  obiectioHold  := fun _ _ => False
  sedContraHold := fun _ j => j = 1
  respondeoHold := fun _ => True
  responsioHold := fun a _ => a ≠ id_III_q73_a6
  nexusResolvit := fun _ => False

/-! ### Mutant 1 (`OBJ_Q73_A1_PerfectioInUsu`): Use-Actualism Objection (`III.q73.a1`) -/

/-- Objection mutant claiming Eucharistic perfection occurs only in *use* rather than consecration,
and that the species act *ex se* (`III.q73.a1`, `OBJ_1`/`OBJ_2`/`OBJ_3`). -/
def OBJ_Q73_A1_PerfectioInUsu (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.perficiturInUsuMateriae ∧
  ¬ M.perficiturInConsecrationeMateriae ∧
  M.speciesOperanturExSe ∧
  M.predPerfectioSacramenti.simpliciter M.eucharistia

theorem OBJ_Q73_A1_PerfectioInUsu_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q73_A1_PerfectioInUsu M := by
  intro M hB hM
  rcases hB with ⟨_, _, h73_1, _⟩
  rcases h73_1 with ⟨_, _, _, hCons, _⟩
  exact hM.2.1 hCons

theorem OBJ_Q73_A1_PerfectioInUsu_counterfeit_sat :
    ∃ M_counter, OBJ_Q73_A1_PerfectioInUsu M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : III_Q73_Q74_DeEucharistiaState :=
    { baseCounterState with
      perficiturInUsuMateriae := True
      perficiturInConsecrationeMateriae := False
      speciesOperanturExSe := True
      predPerfectioSacramenti := { simpliciter := fun _ => True, secundumQuid := fun _ _ => False } }
  have hSat : OBJ_Q73_A1_PerfectioInUsu Mc := ⟨trivial, id, trivial, trivial⟩
  exact ⟨Mc, hSat, fun hB => OBJ_Q73_A1_PerfectioInUsu_refuted Mc hB hSat⟩

/-! ### Mutant 2 (`OBJ_Q73_A2_PluralitasFormalis`): Two-Sacraments Objection (`III.q73.a2`) -/

/-- Objection mutant claiming the two material species make the Eucharist formally two distinct
sacraments rather than one sacrament *formaliter et perfective* (`III.q73.a2`, `OBJ_1`–`OBJ_3`). -/
def OBJ_Q73_A2_PluralitasFormalis (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.eucharistiaPluraFormaliter ∧
  ¬ M.eucharistiaUnumFormaliterEtPerfective ∧
  ¬ M.predUnitasSacramenti.simpliciter M.eucharistia

theorem OBJ_Q73_A2_PluralitasFormalis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q73_A2_PluralitasFormalis M := by
  intro M hB hM
  rcases hB with ⟨_, _, _, h73_2, _⟩
  rcases h73_2 with ⟨hUn, _⟩
  exact hM.2.1 hUn

theorem OBJ_Q73_A2_PluralitasFormalis_counterfeit_sat :
    ∃ M_counter, OBJ_Q73_A2_PluralitasFormalis M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : III_Q73_Q74_DeEucharistiaState :=
    { baseCounterState with
      eucharistiaPluraFormaliter := True
      eucharistiaUnumFormaliterEtPerfective := False
      predUnitasSacramenti := { simpliciter := fun _ => False, secundumQuid := fun _ _ => True } }
  have hSat : OBJ_Q73_A2_PluralitasFormalis Mc := ⟨trivial, id, id⟩
  exact ⟨Mc, hSat, fun hB => OBJ_Q73_A2_PluralitasFormalis_refuted Mc hB hSat⟩

/-! ### Mutant 3 (`MUT_Q73_A3_NecessitasAbsolutaUtBaptismus`): Rigorist Necessity (`III.q73.a3`) -/

/-- Historical counter-position claiming the Eucharist is necessary in the same absolute mode as
Baptism, denying sufficiency *in voto* prior to actual reception (`III.q73.a3`). -/
def MUT_Q73_A3_NecessitasAbsolutaUtBaptismus (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.necessariaEodemModoAcBaptismus ∧
  ¬ M.potestHaberiInVotoAnteReceptionem ∧
  M.ordoModalis.necessariumAbsolute M.necessariaEodemModoAcBaptismus

theorem MUT_Q73_A3_NecessitasAbsolutaUtBaptismus_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q73_A3_NecessitasAbsolutaUtBaptismus M := by
  intro M hB hM
  rcases hB with ⟨_, _, _, _, h73_3, _⟩
  rcases h73_3 with ⟨_, hVoto, _⟩
  exact hM.2.1 hVoto

theorem MUT_Q73_A3_NecessitasAbsolutaUtBaptismus_counterfeit_sat :
    ∃ M_counter, MUT_Q73_A3_NecessitasAbsolutaUtBaptismus M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : III_Q73_Q74_DeEucharistiaState :=
    { baseCounterState with
      ordoModalis := collapsedOrdoModalis
      necessariaEodemModoAcBaptismus := True
      potestHaberiInVotoAnteReceptionem := False }
  have hSat : MUT_Q73_A3_NecessitasAbsolutaUtBaptismus Mc := ⟨trivial, id, trivial⟩
  exact ⟨Mc, hSat, fun hB => MUT_Q73_A3_NecessitasAbsolutaUtBaptismus_refuted Mc hB hSat⟩

/-! ### Mutant 4 (`MUT_Q74_A4_AzymitaNecessitas`): Azymite Rigorism (`III.q74.a4`) -/

/-- Historical Azymite counter-position claiming unleavened bread is required *simpliciter* for
sacramental validity and denying validity of leavened wheaten bread (`III.q74.a3`–`a4`). -/
def MUT_Q74_A4_AzymitaNecessitas (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.azymumNecessariumAdValoremSacramenti ∧
  ¬ M.panisValidus GenusPanis.triticeusFermentatus ∧
  M.predNecessitasRitus.simpliciter GenusPanis.triticeusAzymus ∧
  ¬ M.consuetudoGraecorumRationabilis

theorem MUT_Q74_A4_AzymitaNecessitas_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q74_A4_AzymitaNecessitas M := by
  intro M hB hM
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, h74_4, _⟩
  rcases h74_4 with ⟨hNotAz, _⟩
  exact hNotAz hM.1

theorem MUT_Q74_A4_AzymitaNecessitas_counterfeit_sat :
    ∃ M_counter, MUT_Q74_A4_AzymitaNecessitas M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : III_Q73_Q74_DeEucharistiaState :=
    { baseCounterState with
      azymumNecessariumAdValoremSacramenti := True
      panisValidus := fun g => g = .triticeusAzymus
      predNecessitasRitus := { simpliciter := fun _ => True, secundumQuid := fun _ _ => True }
      consuetudoGraecorumRationabilis := False }
  have hSat : MUT_Q74_A4_AzymitaNecessitas Mc := by
    refine ⟨trivial, ?_, trivial, id⟩
    intro h
    cases h
  exact ⟨Mc, hSat, fun hB => MUT_Q74_A4_AzymitaNecessitas_refuted Mc hB hSat⟩

/-! ### Mutant 5 (`MUT_Q74_A7_AdmixtioAquaeEssentialis`): Essential Water Rigorism (`III.q74.a7`) -/

/-- Counter-position claiming the mingling of water with wine is essential *de necessitate
sacramenti* (*simpliciter*) rather than preceptive (*secundum quid*) (`III.q74.a7`). -/
def MUT_Q74_A7_AdmixtioAquaeEssentialis (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.admixtioAquaeDeNecessitateSacramenti ∧
  M.predNecessitasAquae.simpliciter GenusLiquoris.aquaNaturalis

theorem MUT_Q74_A7_AdmixtioAquaeEssentialis_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q74_A7_AdmixtioAquaeEssentialis M := by
  intro M hB hM
  rcases hB with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, h74_7, _⟩
  rcases h74_7 with ⟨hNotNec, _⟩
  exact hNotNec hM.1

theorem MUT_Q74_A7_AdmixtioAquaeEssentialis_counterfeit_sat :
    ∃ M_counter, MUT_Q74_A7_AdmixtioAquaeEssentialis M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : III_Q73_Q74_DeEucharistiaState :=
    { baseCounterState with
      admixtioAquaeDeNecessitateSacramenti := True
      predNecessitasAquae := { simpliciter := fun _ => True, secundumQuid := fun _ _ => True } }
  have hSat : MUT_Q74_A7_AdmixtioAquaeEssentialis Mc := ⟨trivial, trivial⟩
  exact ⟨Mc, hSat, fun hB => MUT_Q74_A7_AdmixtioAquaeEssentialis_refuted Mc hB hSat⟩

/-! ### Mutant 6 (`OBJ_Q73_A6_DisputatioBiectiva`): Non-Bijective Disputatio Falsification (`III.q73.a6`) -/

/-- Structural mutant erroneously forcing a bijective `Ad 1` reply node onto `III.q73.a6`
(which in the Summa has 0 explicit `Ad n` replies, absorbing all objections in `Respondeo`). -/
def OBJ_Q73_A6_DisputatioBiectiva (M : III_Q73_Q74_DeEucharistiaState) : Prop :=
  M.responsioHold id_III_q73_a6 1 ∧
  M.nexusResolvit ⟨id_III_q73_a6, .obj 1, some 1, ModusResolutionis.refutedPremise⟩

theorem OBJ_Q73_A6_DisputatioBiectiva_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q73_A6_DisputatioBiectiva M := by
  intro M hB hM
  rcases hB with ⟨_, _, _, _, _, _, _, h73_6, _⟩
  rcases h73_6 with ⟨_, _, _, _, _, _, _, _, hNoRes, _⟩
  exact hNoRes 1 hM.1

theorem OBJ_Q73_A6_DisputatioBiectiva_counterfeit_sat :
    ∃ M_counter, OBJ_Q73_A6_DisputatioBiectiva M_counter ∧ ¬ RespondeoBody M_counter := by
  let Mc : III_Q73_Q74_DeEucharistiaState :=
    { baseCounterState with
      responsioHold := fun _ _ => True
      nexusResolvit := fun n =>
        n = ⟨id_III_q73_a6, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ }
  have hSat : OBJ_Q73_A6_DisputatioBiectiva Mc := ⟨trivial, rfl⟩
  exact ⟨Mc, hSat, fun hB => OBJ_Q73_A6_DisputatioBiectiva_refuted Mc hB hSat⟩

end FormalSumma.Mutants.III_Q73_Q74_DeEucharistiaMutants
