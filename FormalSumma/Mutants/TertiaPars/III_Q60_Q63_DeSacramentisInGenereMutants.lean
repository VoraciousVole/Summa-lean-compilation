import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q60_Q63_DeSacramentisInGenere

/-!
@provenance st_id="III.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Signum", "CausaInstrumentalis", "CausaPrincipalis", "Virtus", "Gratia", "CharacterSacramentalis", "AnalogiaEntis"]
@english_summary "Phase 5B.1 D3_FIRST_ORDER_DEEP independent adversarial mutant suite (8 dual-proven OBJ_/MUT_ counter-positions) for III_Q60_Q63_DeSacramentisInGenere (ST III, qq. 60-63), proving both refutation by RespondeoBody and counterfeit satisfiability via 100% structural first-order countermodels over a standalone Ω₀-grounded carrier with zero *Model imports and zero bare-Prop flips."
-/

namespace FormalSumma.Mutants.III_Q60_Q63_DeSacramentisInGenereMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q60_Q63_DeSacramentisInGenere
open FormalSumma.Adjudicated.III_Q60_Q63_DeSacramentisInGenere

/-! ## Standalone First-Order Countermodel Carrier (`ZERO` `*Model` Imports) -/

/-- Minimal standalone sacramental countermodel carrier grounded in `EntitasUniversi` (`Ω₀`). -/
inductive MutantCarrier where
  | ent (e : EntitasUniversi)
  | sacNovum (sp : SpeciesSacramentiNovaeLegis)
  | sacFormaCorrupta
  | sacVetus
  | verbaFormae
  | gratiaRes
  | characterSigillum
  | passioChristiNode
  deriving DecidableEq, Repr

private def toEnt : MutantCarrier → EntitasUniversi
  | .ent e   => e
  | .sacNovum _ | .sacFormaCorrupta | .sacVetus => .panisSubstantia
  | _        => .habitusQualitasInhaerens

private def baseOntologia : OntologiaPrima MutantCarrier where
  gradus              := fun x => omega0Ontologia.gradus (toEnt x)
  esseIdemCumEssentia := fun x => omega0Ontologia.esseIdemCumEssentia (toEnt x)
  habetPotentiamPass  := fun x => omega0Ontologia.habetPotentiamPass (toEnt x)
  materiaPrima        := fun x => omega0Ontologia.materiaPrima (toEnt x)
  formaSubstantialis  := fun x => omega0Ontologia.formaSubstantialis (toEnt x)
  aptitudoAdSubiectum := fun x => omega0Ontologia.aptitudoAdSubiectum (toEnt x)
  inhaerentiaActualis := fun x => omega0Ontologia.inhaerentiaActualis (toEnt x)
  actusPurus_simplicitas := fun x hx => omega0Ontologia.actusPurus_simplicitas (toEnt x) hx
  accidens_aptitudo      := fun x hx => omega0Ontologia.accidens_aptitudo (toEnt x) hx
  inhaerens_actualis     := fun x hx => omega0Ontologia.inhaerens_actualis (toEnt x) hx
  species_sine_subiecto  := fun x hx => omega0Ontologia.species_sine_subiecto (toEnt x) hx

private def isNovum : MutantCarrier → Prop
  | .sacNovum _ => True
  | _           => False

/-- Standalone baseline state grounded in `Ω₀` (`christusComprehensorHumanitas`, `petrusViator`, `paulusViator`). -/
private def counterfeitBase : III_Q60_Q63_DeSacramentisInGenereState MutantCarrier where
  ip                       := defaultIP
  ontologia                := baseOntologia
  ordoModalis              := omega0OrdoModalis
  modusDenominationisSigni := .analogiaAttributionis
  numObjections            := canonNumObjections
  numSedContra             := canonNumSedContra
  numResolutions           := canonNumResolutions
  disputatioEdge           := canonDisputatioEdge

  deus             := .ent .deusActusPurus
  humanitasChristi := .ent (.homo christusComprehensorHumanitas)
  passioChristi    := .passioChristiNode

  estSacramentumNovaeLegis   := isNovum
  estSacramentumVeterisLegis := fun u => u = .sacVetus
  speciesSacramenti := fun u =>
    match u with | .sacNovum sp => some sp | _ => none
  estSignum                  := fun u => isNovum u ∨ u = .sacVetus
  estSignumReiSacrae         := fun u => isNovum u ∨ u = .sacVetus
  sanctificatHominem         := fun u => isNovum u ∨ u = .sacVetus
  significatTripliciter      := fun u _ => isNovum u ∨ u = .sacVetus
  estResSensibilis           := fun u => isNovum u ∨ u = .sacVetus ∨ u = .ent .panisSubstantia
  cognitioHumanaPerSensibilia := fun u => isNovum u
  sensibilitasQualificata    :=
    { simpliciter  := isNovum
      secundumQuid := fun r u => r = .resSpiritualisSignificata ∧ u = .gratiaRes }
  triplexStructura := fun _ =>
    { sacramentumTantum := .ent .panisSubstantia
      resEtSacramentum  := .characterSigillum
      resTantum         := .gratiaRes }
  habetMateriamDeterminatam := fun s m => isNovum s ∧ m = .ent .panisSubstantia
  instituiturADeoMateria    := isNovum
  sufficitArbitriumHumanum  := fun _ => False
  habetFormamVerborum       := fun s f => isNovum s ∧ f = .verbaFormae
  determinatUtFormaMateriam := fun f m => f = .verbaFormae ∧ m = .ent .panisSubstantia
  habetVerbaDeterminata     := isNovum
  instituiturADeoForma      := isNovum
  variatioFormaeVerborum := fun s e =>
    match e with
    | .corrumpitSensumDebitum => .sacFormaCorrupta
    | .servatSensumDebitum    => s
  estSacramentumValidum          := isNovum
  estMutatioIllicitaSineEcclesia := fun _ e => e = .servatSensumDebitum

  adSalutemNecessarium         := fun st => st ≠ .antePeccatum
  remediumContraPeccatum       := fun st => st ≠ .antePeccatum
  confertGratiamExOpereOperato := fun st => st = .postAdventumChristi
  protestaturFidemInChristum   := fun st => st ≠ .antePeccatum
  integritasSineDefectuPeccati := fun st => st = .antePeccatum
  necessitasAnteChristumQual   :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r st =>
        r = .protestatioFideiInChristumVenturum ∧ st = .postPeccatumAnteChristum }
  numerusRituumDispensationis := fun st =>
    match st with | .antePeccatum => 0 | .postPeccatumAnteChristum => 10 | .postAdventumChristi => 7
  gradusPerfectionisSigni := fun st =>
    match st with | .antePeccatum => 0 | .postPeccatumAnteChristum => 1 | .postAdventumChristi => 2

  causatGratiamModo := fun u m =>
    match m with
    | .causaPrincipalis    => u = .ent .deusActusPurus
    | .causaInstrumentalis => isNovum u
  causalitasGratiaeQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r u => r = .causaInstrumentalisGratiae ∧ isNovum u }
  additAuxiliumSpecialeAdFinem := fun s sp => s = .sacNovum sp
  continetGratiamModo := fun s m => isNovum s ∧ m ≠ .tanquamInVaseLocaliter
  habetVirtutemInstrumentalem := isNovum
  estVirtusFluensIncompleta   := isNovum
  estCausaSineQuaNonTantum    := fun _ => False
  genusInstrumentiOf := fun u =>
    if u = .ent (.homo christusComprehensorHumanitas) then some .coniunctumHumanitasChristi
    else match u with
      | .sacNovum _ => some .separatumSacramentum
      | _           => none
  derivaturVirtusA := fun x y =>
    (x = .ent (.homo christusComprehensorHumanitas) ∧ y = .passioChristiNode) ∨
    (isNovum x ∧ y = .ent (.homo christusComprehensorHumanitas))
  modusCausalitatisRitus := fun u =>
    match u with | .sacNovum _ => .perSe | _ => .perAccidens
  iustificatioExFidePassioniChristi := fun u => u = .sacVetus

  imprimitCharacterem := fun s =>
    s = .sacNovum .baptismus ∨ s = .sacNovum .confirmatio ∨ s = .sacNovum .ordo
  deputatAdCultumDivinum := isNovum
  characterSacramenti := fun _ => some .characterSigillum
  estCharacter := fun c => c = .characterSigillum
  characterQualificatus :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r c => r = .deputatioAdCultumDivinum ∧ c = .characterSigillum }
  genusCharacterisOf := fun _ => .potentiaSpiritualisInstrumentalis
  configuratSacerdotioChristi := fun c h =>
    c = .characterSigillum ∧ h = .ent (.homo christusComprehensorHumanitas)
  sacerdotiumQualificatum :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r c => r = .participatioSacerdotiiChristi ∧ c = .characterSigillum }
  estGratiaSanctificans := fun g => g = .gratiaRes
  subiectumInAnima := fun u =>
    if u = .gratiaRes then .essentiaAnimae else .potentiaIntellectiva
  distinctioGratiaeEtCharacteris :=
    { idemRe          := fun x y => x = y
      differensRatione := fun x y => x ≠ y }
  estSacerdotiumAeternum  := fun h => h = .ent (.homo christusComprehensorHumanitas)
  estCharacterIndelebilis := fun c => c = .characterSigillum
  deleturPerPeccatum      := fun _ => False
  deleturPerMortem        := fun _ => False
  permanetInStatu         := fun c _ => c = .characterSigillum
  gradusOrdinisCharacteris := fun _ => some .presbyter

/-! ## Mutant 1: Occasionalist *Causa Sine Qua Non* Denying Instrumental Power (`ST III, q. 62, a. 4`) -/

def MUT_Occasionalism_CausaSineQuaNon {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  ∃ s : U, M.estSacramentumNovaeLegis s ∧ M.estCausaSineQuaNonTantum s

theorem MUT_Occasionalism_CausaSineQuaNon_refuted :
    ∀ {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U),
      RespondeoBody M → ¬ MUT_Occasionalism_CausaSineQuaNon M := by
  intro U M hB ⟨s, hs, hSQN⟩
  exact ((thm_III_q62_a4 M hB).1 s hs).2.2.1 hSQN

theorem MUT_Occasionalism_CausaSineQuaNon_counterfeit_sat :
    ∃ (U : Type) (M_counter : III_Q60_Q63_DeSacramentisInGenereState U),
      MUT_Occasionalism_CausaSineQuaNon M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q60_Q63_DeSacramentisInGenereState MutantCarrier :=
    { counterfeitBase with
      estCausaSineQuaNonTantum := fun s => isNovum s ∧ Ω₀.eucharistia = true }
  have hSat : MUT_Occasionalism_CausaSineQuaNon M_counter :=
    ⟨.sacNovum .baptismus, trivial, ⟨trivial, rfl⟩⟩
  exact ⟨MutantCarrier, M_counter, hSat,
    fun hB => MUT_Occasionalism_CausaSineQuaNon_refuted M_counter hB hSat⟩

/-! ## Mutant 2: Old Law *Ex Opere Operato* Instrumental Efficacy (`ST III, q. 61, a. 3`; `q. 62, a. 6`) -/

def MUT_ExOpereOperato_OldLaw {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  M.confertGratiamExOpereOperato .postPeccatumAnteChristum ∧
  ∃ v : U, M.estSacramentumVeterisLegis v ∧ M.causatGratiamModo v .causaInstrumentalis

theorem MUT_ExOpereOperato_OldLaw_refuted :
    ∀ {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U),
      RespondeoBody M → ¬ MUT_ExOpereOperato_OldLaw M := by
  intro U M hB hMut
  exact (thm_III_q61_a3 M hB).2.2.1 hMut.1

theorem MUT_ExOpereOperato_OldLaw_counterfeit_sat :
    ∃ (U : Type) (M_counter : III_Q60_Q63_DeSacramentisInGenereState U),
      MUT_ExOpereOperato_OldLaw M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q60_Q63_DeSacramentisInGenereState MutantCarrier :=
    { counterfeitBase with
      confertGratiamExOpereOperato := fun st => st ≠ .antePeccatum
      causatGratiamModo := fun u m =>
        m = .causaInstrumentalis ∧ (isNovum u ∨ u = .sacVetus) }
  have hSat : MUT_ExOpereOperato_OldLaw M_counter :=
    ⟨(fun h => nomatch h), ⟨.sacVetus, rfl, ⟨rfl, Or.inr rfl⟩⟩⟩
  exact ⟨MutantCarrier, M_counter, hSat,
    fun hB => MUT_ExOpereOperato_OldLaw_refuted M_counter hB hSat⟩

/-! ## Mutant 3: Donatist / Amissible Character Deleted by Mortal Sin (`ST III, q. 63, a. 5`) -/

def MUT_Donatist_CharacterAmissibilis {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  ∃ c : U, M.estCharacter c ∧ (M.deleturPerPeccatum c ∨ ¬ M.permanetInStatu c .damnatus)

theorem MUT_Donatist_CharacterAmissibilis_refuted :
    ∀ {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U),
      RespondeoBody M → ¬ MUT_Donatist_CharacterAmissibilis M := by
  intro U M hB ⟨c, hc, hDel⟩
  have hThm := (thm_III_q63_a5 M hB).2.1 c hc
  rcases hDel with hPec | hNDamn
  · exact hThm.2.1 hPec
  · exact hNDamn hThm.2.2.2.2.2

theorem MUT_Donatist_CharacterAmissibilis_counterfeit_sat :
    ∃ (U : Type) (M_counter : III_Q60_Q63_DeSacramentisInGenereState U),
      MUT_Donatist_CharacterAmissibilis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q60_Q63_DeSacramentisInGenereState MutantCarrier :=
    { counterfeitBase with
      deleturPerPeccatum := fun c => c = .characterSigillum ∧ petrusViator ≠ paulusViator
      permanetInStatu    := fun c st => c = .characterSigillum ∧ st ≠ .damnatus }
  have hSat : MUT_Donatist_CharacterAmissibilis M_counter :=
    ⟨.characterSigillum, rfl, Or.inl ⟨rfl, omega0_non_trivial_agents⟩⟩
  exact ⟨MutantCarrier, M_counter, hSat,
    fun hB => MUT_Donatist_CharacterAmissibilis_refuted M_counter hB hSat⟩

/-! ## Mutant 4: Physicalist Container Theory (`tanquamInVaseLocaliter`, `ST III, q. 62, a. 3`) -/

def MUT_Container_GraceLocaliterInVase {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  ∃ s : U, M.estSacramentumNovaeLegis s ∧ M.continetGratiamModo s .tanquamInVaseLocaliter

theorem MUT_Container_GraceLocaliterInVase_refuted :
    ∀ {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U),
      RespondeoBody M → ¬ MUT_Container_GraceLocaliterInVase M := by
  intro U M hB ⟨s, hs, hVas⟩
  exact ((thm_III_q62_a3 M hB).1 s hs).2.2 hVas

theorem MUT_Container_GraceLocaliterInVase_counterfeit_sat :
    ∃ (U : Type) (M_counter : III_Q60_Q63_DeSacramentisInGenereState U),
      MUT_Container_GraceLocaliterInVase M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q60_Q63_DeSacramentisInGenereState MutantCarrier :=
    { counterfeitBase with
      continetGratiamModo := fun s m => isNovum s ∧ m = .tanquamInVaseLocaliter }
  have hSat : MUT_Container_GraceLocaliterInVase M_counter :=
    ⟨.sacNovum .baptismus, trivial, ⟨trivial, rfl⟩⟩
  exact ⟨MutantCarrier, M_counter, hSat,
    fun hB => MUT_Container_GraceLocaliterInVase_refuted M_counter hB hSat⟩

/-! ## Mutant 5: Created Principal Cause of Grace (`ST III, q. 62, a. 1`) -/

def OBJ_Q62A1_CreaturaCausaPrincipalisGratiae {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  ∃ s : U, M.estSacramentumNovaeLegis s ∧ M.causatGratiamModo s .causaPrincipalis

theorem OBJ_Q62A1_CreaturaCausaPrincipalisGratiae_refuted :
    ∀ {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U),
      RespondeoBody M → ¬ OBJ_Q62A1_CreaturaCausaPrincipalisGratiae M := by
  intro U M hB ⟨s, hs, hPrinc⟩
  exact ((thm_III_q62_a1 M hB).2.2.1 s hs).2.1 hPrinc

theorem OBJ_Q62A1_CreaturaCausaPrincipalisGratiae_counterfeit_sat :
    ∃ (U : Type) (M_counter : III_Q60_Q63_DeSacramentisInGenereState U),
      OBJ_Q62A1_CreaturaCausaPrincipalisGratiae M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q60_Q63_DeSacramentisInGenereState MutantCarrier :=
    { counterfeitBase with
      causatGratiamModo := fun u m => isNovum u ∧ m = .causaPrincipalis }
  have hSat : OBJ_Q62A1_CreaturaCausaPrincipalisGratiae M_counter :=
    ⟨.sacNovum .eucharistia, trivial, ⟨trivial, rfl⟩⟩
  exact ⟨MutantCarrier, M_counter, hSat,
    fun hB => OBJ_Q62A1_CreaturaCausaPrincipalisGratiae_refuted M_counter hB hSat⟩

/-! ## Mutant 6: Character Classified as `Habitus` in `EssentiaAnimae` (`ST III, q. 63, aa. 2, 4`) -/

def OBJ_Q63A2_CharacterEstHabitusInEssentia {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  ∃ c : U, M.estCharacter c ∧
    M.genusCharacterisOf c = .habitus ∧
    M.subiectumInAnima c = .essentiaAnimae

theorem OBJ_Q63A2_CharacterEstHabitusInEssentia_refuted :
    ∀ {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U),
      RespondeoBody M → ¬ OBJ_Q63A2_CharacterEstHabitusInEssentia M := by
  intro U M hB ⟨c, hc, hHab, _⟩
  exact ((thm_III_q63_a2 M hB).1 c hc).2.1 hHab

theorem OBJ_Q63A2_CharacterEstHabitusInEssentia_counterfeit_sat :
    ∃ (U : Type) (M_counter : III_Q60_Q63_DeSacramentisInGenereState U),
      OBJ_Q63A2_CharacterEstHabitusInEssentia M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q60_Q63_DeSacramentisInGenereState MutantCarrier :=
    { counterfeitBase with
      genusCharacterisOf := fun _ => .habitus
      subiectumInAnima   := fun _ => .essentiaAnimae }
  have hSat : OBJ_Q63A2_CharacterEstHabitusInEssentia M_counter :=
    ⟨.characterSigillum, rfl, rfl, rfl⟩
  exact ⟨MutantCarrier, M_counter, hSat,
    fun hB => OBJ_Q63A2_CharacterEstHabitusInEssentia_refuted M_counter hB hSat⟩

/-! ## Mutant 7: Human Arbitrariness & Sense-Corrupting Verbal Form Valid (`ST III, q. 60, aa. 5, 8`) -/

def OBJ_Q60A8_ArbitriumEtFormaCorruptaValida {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  ∃ s : U, M.estSacramentumNovaeLegis s ∧
    M.sufficitArbitriumHumanum s ∧
    M.estSacramentumValidum (M.variatioFormaeVerborum s .corrumpitSensumDebitum)

theorem OBJ_Q60A8_ArbitriumEtFormaCorruptaValida_refuted :
    ∀ {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U),
      RespondeoBody M → ¬ OBJ_Q60A8_ArbitriumEtFormaCorruptaValida M := by
  intro U M hB ⟨s, hs, hArb, _⟩
  exact ((thm_III_q60_a5 M hB).1 s hs).2.2 hArb

theorem OBJ_Q60A8_ArbitriumEtFormaCorruptaValida_counterfeit_sat :
    ∃ (U : Type) (M_counter : III_Q60_Q63_DeSacramentisInGenereState U),
      OBJ_Q60A8_ArbitriumEtFormaCorruptaValida M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q60_Q63_DeSacramentisInGenereState MutantCarrier :=
    { counterfeitBase with
      sufficitArbitriumHumanum := fun s => isNovum s ∧ Ω₀.dimensioSust = true
      estSacramentumValidum    := fun u => isNovum u ∨ u = .sacFormaCorrupta }
  have hSat : OBJ_Q60A8_ArbitriumEtFormaCorruptaValida M_counter :=
    ⟨.sacNovum .baptismus, trivial, ⟨trivial, rfl⟩, Or.inr rfl⟩
  exact ⟨MutantCarrier, M_counter, hSat,
    fun hB => OBJ_Q60A8_ArbitriumEtFormaCorruptaValida_refuted M_counter hB hSat⟩

/-! ## Mutant 8: Eucharist Imprinting a Sacramental Character (`ST III, q. 63, a. 6`) -/

def OBJ_Q63A6_CharacterInEucharistia {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U) : Prop :=
  ∃ s : U, M.estSacramentumNovaeLegis s ∧
    M.speciesSacramenti s = some .eucharistia ∧
    M.imprimitCharacterem s

theorem OBJ_Q63A6_CharacterInEucharistia_refuted :
    ∀ {U : Type} (M : III_Q60_Q63_DeSacramentisInGenereState U),
      RespondeoBody M → ¬ OBJ_Q63A6_CharacterInEucharistia M := by
  intro U M hB ⟨s, hs, hSp, hImp⟩
  exact (thm_III_q63_a6 M hB).2.2.2.1 s hs hSp hImp

theorem OBJ_Q63A6_CharacterInEucharistia_counterfeit_sat :
    ∃ (U : Type) (M_counter : III_Q60_Q63_DeSacramentisInGenereState U),
      OBJ_Q63A6_CharacterInEucharistia M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q60_Q63_DeSacramentisInGenereState MutantCarrier :=
    { counterfeitBase with
      imprimitCharacterem := fun s => isNovum s ∧ petrusViator.characters.baptism = true }
  have hSat : OBJ_Q63A6_CharacterInEucharistia M_counter :=
    ⟨.sacNovum .eucharistia, trivial, rfl, ⟨trivial, rfl⟩⟩
  exact ⟨MutantCarrier, M_counter, hSat,
    fun hB => OBJ_Q63A6_CharacterInEucharistia_refuted M_counter hB hSat⟩

end FormalSumma.Mutants.III_Q60_Q63_DeSacramentisInGenereMutants
