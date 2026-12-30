import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q60_Q63_DeSacramentisInGenere

/-!
@provenance st_id="III.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Signum", "CausaInstrumentalis", "CausaPrincipalis", "Virtus", "Gratia", "CharacterSacramentalis", "Indelebilis", "Eucharistia", "VeterisLegis", "ArbitriumHumanum"]
@english_summary "Independent adversarial mutant suite (6 OBJ_/MUT_ counter-positions) for III_Q60_Q63_DeSacramentisInGenere (ST III, qq. 60-63), proving both refutation by RespondeoBody and counterfeit satisfiability without importing the canonical Model file."
-/

namespace FormalSumma.Mutants.III_Q60_Q63_DeSacramentisInGenereMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q60_Q63_DeSacramentisInGenere
open FormalSumma.Adjudicated.III_Q60_Q63_DeSacramentisInGenere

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
private def counterfeitBase : III_Q60_Q63_DeSacramentisInGenereState where
  ip := suspendedIP
  ordoModalis := counterfeitOrdoModalis
  modusDenominationisSigni := AnalogiaEntis.univocum
  sacramentumEstInGenereSigni       := False
  signumReiSacraeSanctificans       := False
  nonOmneSignumReiSacraeSacramentum := False
  significatTripliciter             := fun _ => False
  estResSensibilis                  := False
  cognitioHumanaPerSensibilia       := False
  sensibilitasQualificata           := ⟨fun _ => False, fun _ _ => False⟩
  requiritRemSensibilemDeterminatam := False
  exInstitutioneDivinaMateria       := False
  arbitriumHumanumSufficit          := False
  verbaRequiruntur                  := False
  verbaSuntUtFormaMateriaDeterminat := False
  verbaDeterminata                  := False
  exInstitutioneDivinaForma         := False
  mutatioFormaeValida               := fun _ => False
  mutatioFormaeIllicitaSineEcclesia := fun _ => False
  adSalutemNecessarium              := fun _ => False
  remediumContraPeccatum            := fun _ => False
  confertGratiamExOpereOperato      := fun _ => False
  fidesInChristumProtestata         := fun _ => False
  statusAntePeccatumSineDefectu     := False
  necessitasAnteChristumQual        := ⟨fun _ => False, fun _ _ => False⟩
  sacramentaNovaeLegisPerfectiora   := False
  sacramentaNovaeLegisPauciora      := False
  sacramentaNovaeCausantGratiam     := False
  modusCausandiSacramentum          := fun _ => False
  deusSolusCausaPrincipalis         := False
  causalitasGratiaeQual             := ⟨fun _ => False, fun _ _ => False⟩
  gratiaSacramentalisAdditAuxilium  := False
  auxiliumAdFinemSacramenti         := False
  continetGratiam                   := fun _ => False
  habetVirtutemInstrumentalem       := False
  virtusEstFluensEtTransiens        := False
  causaSineQuaNonTantum             := False
  humanitasChristiConiunctum        := GenusInstrumenti.separatumSacramentum
  sacramentaNovaeSeparatum          := GenusInstrumenti.coniunctumHumanitasChristi
  virtusDerivaturAPassioneChristi   := False
  sacramentaVeterisCausantGratiam   := False
  sacramentaVeterisHabentVirtutem   := False
  veterisIustificatioExFide         := False
  veterisCausalitasModus            := CausalitasModus.perSe
  sacramentaImprimuntCharacterem    := False
  deputatioAdCultumDivinum          := False
  characterQualificatus             := ⟨fun _ => False, fun _ _ => False⟩
  genusCharacteris                  := GenusCharacteris.habitus
  estCharacterChristi               := False
  participatSacerdotiumChristi      := False
  sacerdotiumChristiAeternum        := False
  sacerdotiumQualificatum           := ⟨fun _ => False, fun _ _ => False⟩
  subiectumCharacteris              := SubiectumCharacteris.corpus
  subiectumGratiaeSanctificantis    := SubiectumCharacteris.corpus
  characterEstIndelebilis           := False
  characterAmissibilisPerPeccatum   := False
  characterDeleturPerMortem         := False
  permanetCharacter                 := fun _ => False
  imprimitCharacteremSpeciei        := fun _ => False
  respondeoHold := fun _ => False
  sedContraHold := fun _ _ => False
  responsioHold := fun _ _ => False
  obiectioHold  := fun _ _ => petrusViator ≠ paulusViator
  nexusResolvit := fun _ => False

/-! ### Mutant 1: Occasionalist `causa sine qua non` (`ST III, q. 62, a. 4`) -/

/-- Counter-position claiming sacraments are merely occasional causes (`causa sine qua non`)
without real transient instrumental power to produce grace. -/
def MUT_Occasionalism_CausaSineQuaNon (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.causaSineQuaNonTantum

theorem MUT_Occasionalism_CausaSineQuaNon_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Occasionalism_CausaSineQuaNon M := by
  intro M hB hMut
  have hThm := thm_III_q62_a4 M hB
  exact hThm.2.2.1 hMut

theorem MUT_Occasionalism_CausaSineQuaNon_counterfeit_sat :
    ∃ M_counter, MUT_Occasionalism_CausaSineQuaNon M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q60_Q63_DeSacramentisInGenereState :=
    { counterfeitBase with causaSineQuaNonTantum := Ω₀.eucharistia = true }
  have hSat : MUT_Occasionalism_CausaSineQuaNon M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => MUT_Occasionalism_CausaSineQuaNon_refuted M_counter hB hSat⟩

/-! ### Mutant 2: Old Law *ex opere operato* Efficacy (`ST III, q. 62, a. 6`) -/

/-- Counter-position attributing intrinsic grace-causing instrumental power to the sacraments
of the Old Law identically with the New Law. -/
def MUT_ExOpereOperato_OldLaw (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.sacramentaVeterisCausantGratiam ∧ M.sacramentaVeterisHabentVirtutem

theorem MUT_ExOpereOperato_OldLaw_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_ExOpereOperato_OldLaw M := by
  intro M hB hMut
  have hThm := thm_III_q62_a6 M hB
  exact hThm.1 hMut.1

theorem MUT_ExOpereOperato_OldLaw_counterfeit_sat :
    ∃ M_counter, MUT_ExOpereOperato_OldLaw M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q60_Q63_DeSacramentisInGenereState :=
    { counterfeitBase with
      sacramentaVeterisCausantGratiam := petrusViator.characters.baptism = true
      sacramentaVeterisHabentVirtutem := petrusViator.characters.confirmation = true }
  have hSat : MUT_ExOpereOperato_OldLaw M_counter := ⟨rfl, rfl⟩
  exact ⟨M_counter, hSat, fun hB => MUT_ExOpereOperato_OldLaw_refuted M_counter hB hSat⟩

/-! ### Mutant 3: Character Erasable by Sin (`ST III, q. 63, a. 5`) -/

/-- Counter-position holding that the sacramental character can be lost through mortal sin,
denying its indelibility rooted in Christ's eternal priesthood. -/
def MUT_Donatist_CharacterAmissibilis (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.characterAmissibilisPerPeccatum

theorem MUT_Donatist_CharacterAmissibilis_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Donatist_CharacterAmissibilis M := by
  intro M hB hMut
  have hThm := thm_III_q63_a5 M hB
  exact hThm.2.2.1 hMut

theorem MUT_Donatist_CharacterAmissibilis_counterfeit_sat :
    ∃ M_counter, MUT_Donatist_CharacterAmissibilis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q60_Q63_DeSacramentisInGenereState :=
    { counterfeitBase with characterAmissibilisPerPeccatum := petrusViator ≠ paulusViator }
  have hSat : MUT_Donatist_CharacterAmissibilis M_counter := omega0_non_trivial_agents
  exact ⟨M_counter, hSat, fun hB => MUT_Donatist_CharacterAmissibilis_refuted M_counter hB hSat⟩

/-! ### Mutant 4: Grace Contained Locally as in a Vessel (`ST III, q. 62, a. 3`) -/

/-- Counter-position holding that grace is contained locally inside sacraments as liquid in a
corporeal vessel rather than significatively and instrumentally. -/
def MUT_Container_GraceLocaliterInVase (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.continetGratiam ModusContinendiGratiam.tanquamInVaseLocaliter

theorem MUT_Container_GraceLocaliterInVase_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Container_GraceLocaliterInVase M := by
  intro M hB hMut
  have hThm := thm_III_q62_a3 M hB
  exact hThm.2.2.1 hMut

theorem MUT_Container_GraceLocaliterInVase_counterfeit_sat :
    ∃ M_counter, MUT_Container_GraceLocaliterInVase M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q60_Q63_DeSacramentisInGenereState :=
    { counterfeitBase with continetGratiam := fun m => m = ModusContinendiGratiam.tanquamInVaseLocaliter }
  have hSat : MUT_Container_GraceLocaliterInVase M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => MUT_Container_GraceLocaliterInVase_refuted M_counter hB hSat⟩

/-! ### Mutant 5: Human Arbitrariness Sufficing for Sacramental Matter (`ST III, q. 60, a. 5`) -/

/-- Objection counter-position (`III.q60.a5`) asserting that human choice suffices to choose
sacramental matter without determinate divine institution. -/
def OBJ_Sacramenta_ArbitriumHumanum (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.arbitriumHumanumSufficit

theorem OBJ_Sacramenta_ArbitriumHumanum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Sacramenta_ArbitriumHumanum M := by
  intro M hB hMut
  have hThm := thm_III_q60_a5 M hB
  exact hThm.2.2.1 hMut

theorem OBJ_Sacramenta_ArbitriumHumanum_counterfeit_sat :
    ∃ M_counter, OBJ_Sacramenta_ArbitriumHumanum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q60_Q63_DeSacramentisInGenereState :=
    { counterfeitBase with arbitriumHumanumSufficit := Ω₀.dimensioSust = true }
  have hSat : OBJ_Sacramenta_ArbitriumHumanum M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => OBJ_Sacramenta_ArbitriumHumanum_refuted M_counter hB hSat⟩

/-! ### Mutant 6: Eucharist Imprinting a Sacramental Character (`ST III, q. 63, a. 6`) -/

/-- Objection counter-position (`III.q63.a6`) claiming the Eucharist imprints an indelible
sacramental character alongside Baptism, Confirmation, and Orders. -/
def OBJ_Character_Eucharistia (M : III_Q60_Q63_DeSacramentisInGenereState) : Prop :=
  M.imprimitCharacteremSpeciei SpeciesSacramentiNovaeLegis.eucharistia

theorem OBJ_Character_Eucharistia_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Character_Eucharistia M := by
  intro M hB hMut
  have hThm := thm_III_q63_a6 M hB
  exact hThm.2.2.2.1 hMut

theorem OBJ_Character_Eucharistia_counterfeit_sat :
    ∃ M_counter, OBJ_Character_Eucharistia M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : III_Q60_Q63_DeSacramentisInGenereState :=
    { counterfeitBase with
      imprimitCharacteremSpeciei := fun s => s = SpeciesSacramentiNovaeLegis.eucharistia }
  have hSat : OBJ_Character_Eucharistia M_counter := rfl
  exact ⟨M_counter, hSat, fun hB => OBJ_Character_Eucharistia_refuted M_counter hB hSat⟩

end FormalSumma.Mutants.III_Q60_Q63_DeSacramentisInGenereMutants
