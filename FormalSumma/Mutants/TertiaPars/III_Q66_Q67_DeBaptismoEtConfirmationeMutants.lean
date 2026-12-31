import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.TertiaPars.III_Q66_Q67_DeBaptismoEtConfirmatione

/-!
@provenance st_id="III.q66.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "Ablutio", "Aqua", "FormaSacramenti", "CharacterSacramentalis", "NonBaptizatus", "UnicitasMinistri", "Reiteratio", "Dispensatio"]
@english_summary "Adversarial mutant suite for ST III, qq. 66-67 (III_Q66_Q67_DeBaptismoEtConfirmatione). Defines six distinct objection and historical counter-position mutants flipping key doctrinal fields of III_Q66_Q67_DeBaptismoEtConfirmationeState, proving both refutation by RespondeoBody and counterfeit satisfiability over Ω₀ without importing the Model file."
-/

namespace FormalSumma.Mutants.III_Q66_Q67_DeBaptismoEtConfirmationeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.III_Q66_Q67_DeBaptismoEtConfirmatione
open FormalSumma.Adjudicated.III_Q66_Q67_DeBaptismoEtConfirmatione

/-- Grounded proposition over `Ω₀` used to inhabit counterfeit states without trivial `: True :=` theorems. -/
private abbrev omega0Simplex : Prop :=
  omega0Ontologia.esseIdemCumEssentia EntitasUniversi.deusActusPurus

private theorem omega0Simplex_holds : omega0Simplex := rfl

/-- Three-tier modal order used as the base scaffold for counterfeit witnesses. -/
private def counterfeitModalOrder : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Independent `Ω₀`-grounded carrier state scaffold (does not import the Model file). -/
private def counterfeitBase : III_Q66_Q67_DeBaptismoEtConfirmationeState where
  ip := defaultIP
  U := EntitasUniversi
  ordoModalis := counterfeitModalOrder
  ratioBaptismi := ⟨"ablutio_sacramentalis"⟩
  ratioAblutionis := ⟨"ablutio_sacramentalis"⟩
  triplexBaptismus := {
    sacramentumTantum := EntitasUniversi.albedoInhaerens
    resEtSacramentum  := EntitasUniversi.homo paulusViator
    resTantum         := EntitasUniversi.homo petrusViator
  }
  formaInNomineChristi := {
    simpliciter  := fun _ => False
    secundumQuid := fun r _ => r = RespectusSacramentalis.dispensatioPrimitiva
  }
  deNecessitateAblutionis := {
    simpliciter  := fun _ => False
    secundumQuid := fun g m =>
      g = GradusNecessitatisRitus.deSolemnitate ∧ m = ModusAblutionis.immersio
  }
  deNecessitateTrinaeImmersionis := {
    simpliciter  := fun _ => False
    secundumQuid := fun g _ => g = GradusNecessitatisRitus.deSolemnitate
  }
  excellentiaBaptismi := {
    simpliciter  := fun _ => False
    secundumQuid := fun r g =>
      (r = RespectusSacramentalis.quoadEffectumGratiae ∧ g = GenusBaptismi.sanguinis) ∨
      (r = RespectusSacramentalis.quoadRationemSacramenti ∧ g = GenusBaptismi.aquae)
  }
  officiumBaptizandi := {
    simpliciter  := fun c => c = ConditioMinistri.presbyter ∨ c = ConditioMinistri.episcopus
    secundumQuid := fun g c =>
      (g = GradusNecessitatisRitus.exUrgentiNecessitateLiceitatis ∧ c = ConditioMinistri.diaconus) ∨
      (g = GradusNecessitatisRitus.deSolemnitate ∧ c = ConditioMinistri.episcopus)
  }
  deNecessitateSuscipientis := {
    simpliciter  := fun _ => False
    secundumQuid := fun g _ => g = GradusNecessitatisRitus.deNecessitatePraecepti
  }
  baptismusEstAblutio := fun x => x = EntitasUniversi.albedoInhaerens
  estNudaAblutio := fun _ => False
  habetCharacterem := fun x =>
    match x with
    | .homo s => s.characters.baptism = true
    | _ => False
  confertGratiam := fun x =>
    match x with
    | .homo s => s.graceAndHabits.sanctifyingGrace = true
    | _ => False
  significatEtCausat := fun x y =>
    x = EntitasUniversi.albedoInhaerens ∧
    match y with
    | .homo s => s.graceAndHabits.sanctifyingGrace = true
    | _ => False
  virtusExPassioneChristi           := omega0Simplex
  institutioInchoataInIordane       := omega0Simplex
  obligatioPromulgataPostPassionem  := omega0Simplex
  obligatioUniversalisAntePassionem := False
  aquaEstPropriaMateria          := omega0Simplex
  aquaConveniensPropterAblutionem := omega0Simplex
  aquaNecessariaExInstitutione   := omega0Simplex
  materiaValida := fun s =>
    s = SpeciesAquae.aquaSimplex ∨ s = SpeciesAquae.aquaMixtaAccidentaliter
  formaInvocatPersonam := fun p =>
    p = PersonaDivina.pater ∨ p = PersonaDivina.filius ∨ p = PersonaDivina.spiritusSanctus
  formaSignificatAblutionem                   := omega0Simplex
  formaDesignatMinistrumEtRecipientem         := omega0Simplex
  formaTrinitariaConveniens                   := omega0Simplex
  nomenChristiImpliciteSignificatTrinitatem   := omega0Simplex
  formaInNomineChristiSineDispensationeValida := False
  formaInNomineChristiCumDispensationeValida  := omega0Simplex
  ablutioDeNecessitate                := omega0Simplex
  modusAblutionisValidus := fun m =>
    m = ModusAblutionis.immersio ∨ m = ModusAblutionis.infusio ∨ m = ModusAblutionis.aspersio
  immersioConveniens                  := omega0Simplex
  immersioUnicusModusNecessarius      := False
  trinaImmersioConveniens             := omega0Simplex
  trinaImmersioSignificatTrinitatem   := omega0Simplex
  unaImmersioValida                   := omega0Simplex
  trinaImmersioDeNecessitateValiditatis := False
  baptizatusValidus := fun x =>
    match x with
    | .homo s => s.characters.baptism = true
    | _ => False
  regeneratioUnica := fun x =>
    match x with
    | .homo s => s.characters.baptism = true
    | _ => False
  characterIndelebilis := fun x =>
    match x with
    | .homo s => s.characters.baptism = true
    | _ => False
  potestReiterari := fun _ => False
  morsChristiUnica := omega0Simplex
  ritusEcclesiaeConveniens := omega0Simplex
  estDeNecessitateValiditatis := fun e =>
    e = ElementumRitus.materiaAqua ∨ e = ElementumRitus.formaTrinitaria
  estSolemnitasRitus := fun e => e = ElementumRitus.ritusSolemnisEcclesiae
  omissioSolemnitatisInvalidat := False
  distinctionTriplexConveniens := omega0Simplex
  estSacramentumProprie := fun g => g = GenusBaptismi.aquae
  confertRemissionemPeccatorum := fun g =>
    g = GenusBaptismi.aquae ∨ g = GenusBaptismi.sanguinis ∨ g = GenusBaptismi.spiritus
  confertGratiarumEffectum := fun g =>
    g = GenusBaptismi.aquae ∨ g = GenusBaptismi.sanguinis ∨ g = GenusBaptismi.spiritus
  imprimitCharacterem := fun g => g = GenusBaptismi.aquae
  sanguinisSuperatAquamQuoadEffectum    := omega0Simplex
  sanguinisSuperatSpiritumQuoadEffectum := omega0Simplex
  aquaeSuperatSanguinemQuoadSacramentum := omega0Simplex
  aquaeSuperatSpiritumQuoadSacramentum  := omega0Simplex
  ordoMinistri := fun c =>
    match c with
    | .episcopus     => some OrdoSacramentalis.episcopus
    | .presbyter     => some OrdoSacramentalis.presbyter
    | .diaconus      => some OrdoSacramentalis.diaconus
    | .laicusVir     => none
    | .mulier        => none
    | .nonBaptizatus => none
  potestasEucharistiae := fun c =>
    c = ConditioMinistri.presbyter ∨ c = ConditioMinistri.episcopus
  potestValiditeBaptizare := fun c =>
    c = ConditioMinistri.episcopus ∨
    c = ConditioMinistri.presbyter ∨
    c = ConditioMinistri.diaconus ∨
    c = ConditioMinistri.laicusVir ∨
    c = ConditioMinistri.mulier ∨
    c = ConditioMinistri.nonBaptizatus
  ministerOrdinariusPrimarius := fun c =>
    c = ConditioMinistri.presbyter ∨ c = ConditioMinistri.episcopus
  liciteBaptizat := fun c s =>
    ((c = ConditioMinistri.episcopus ∨ c = ConditioMinistri.presbyter) ∧
      s = StatusLicentiae.exOfficioOrdinarie) ∨
    ((c = ConditioMinistri.episcopus ∨ c = ConditioMinistri.presbyter ∨
      c = ConditioMinistri.diaconus ∨ c = ConditioMinistri.laicusVir ∨
      c = ConditioMinistri.mulier ∨ c = ConditioMinistri.nonBaptizatus) ∧
      s = StatusLicentiae.exNecessitate)
  episcopusSuperiorJurisdictione := omega0Simplex
  solusEpiscopusPotestBaptizare  := False
  christusCausaPrincipalis       := omega0Simplex
  causalitasChristi              := ModusCausalitatisSacramentalis.causaPrincipalis
  causalitasMinistri             := ModusCausalitatisSacramentalis.causaInstrumentalis
  requiriturIntentioEcclesiae    := omega0Simplex
  pluresSimulPossuntBaptizareUnicum := False
  formaDesignatUnumMinistrum        := omega0Simplex
  validumAssistenteAlio             := omega0Simplex
  patrinusConveniens                    := omega0Simplex
  patrinusImitaturGenerationemCorpoream := omega0Simplex
  patrinusDeNecessitateValiditatis      := False
  suscepitDeFonte := fun p b =>
    p = EntitasUniversi.homo petrusViator ∧ b = EntitasUniversi.homo paulusViator
  estFideiussor := fun p b =>
    p = EntitasUniversi.homo petrusViator ∧ b = EntitasUniversi.homo paulusViator
  parentesNegliguntInstructionem := fun b => b = EntitasUniversi.homo paulusViator
  obligaturAdInstructionem := fun p b =>
    p = EntitasUniversi.homo petrusViator ∧ b = EntitasUniversi.homo paulusViator
  genusActusSuscipientis := GenusActus.actusHumanus
  iusOfficiiSuscipientis := SpeciesIuris.iusPositivum
  obiectioHold  := fun _ _ => False
  sedContraHold := fun _ j => j = 1
  respondeoHold := fun a => a.stId ≠ ""
  responsioHold := fun _ j => j ≥ 1
  nexusResolvit := fun n =>
    match n.target with
    | .obj i => i ≥ 1 ∧ n.resIndex = some i
    | .sc _  => False

/-! ### Mutant 1 (`III.q66.a1`): Baptism reduced to a bare washing (`estNudaAblutio`) -/

def OBJ_III_q66_a1_nudaAblutio (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.estNudaAblutio M.triplexBaptismus.sacramentumTantum

theorem OBJ_III_q66_a1_nudaAblutio_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q66_a1_nudaAblutio M := by
  intro M hB hM
  have h1 := thm_III_q66_a1 M hB
  exact h1.2.2.2.1 hM

theorem OBJ_III_q66_a1_nudaAblutio_counterfeit_sat :
    ∃ M_counter, OBJ_III_q66_a1_nudaAblutio M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : III_Q66_Q67_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with estNudaAblutio := fun x => x = EntitasUniversi.albedoInhaerens }
  have hMut : OBJ_III_q66_a1_nudaAblutio M_c := rfl
  exact ⟨M_c, hMut, fun hB => OBJ_III_q66_a1_nudaAblutio_refuted M_c hB hMut⟩

/-! ### Mutant 2 (`III.q66.a3`–`a4`): Non-water liquids treated as valid baptismal matter -/

def OBJ_III_q66_a4_liquorAliusValidus (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.materiaValida SpeciesAquae.liquorAlius

theorem OBJ_III_q66_a4_liquorAliusValidus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q66_a4_liquorAliusValidus M := by
  intro M hB hM
  have h4 := thm_III_q66_a4 M hB
  exact h4.2.2.2.2.1 hM

theorem OBJ_III_q66_a4_liquorAliusValidus_counterfeit_sat :
    ∃ M_counter, OBJ_III_q66_a4_liquorAliusValidus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : III_Q66_Q67_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with materiaValida := fun _ => omega0Simplex }
  have hMut : OBJ_III_q66_a4_liquorAliusValidus M_c := omega0Simplex_holds
  exact ⟨M_c, hMut, fun hB => OBJ_III_q66_a4_liquorAliusValidus_refuted M_c hB hMut⟩

/-! ### Mutant 3 (`III.q66.a6`): Baptism *in nomine Christi* valid without dispensation -/

def OBJ_III_q66_a6_inNomineChristiSineDispensatione
    (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.formaInNomineChristiSineDispensationeValida

theorem OBJ_III_q66_a6_inNomineChristiSineDispensatione_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q66_a6_inNomineChristiSineDispensatione M := by
  intro M hB hM
  have h6 := thm_III_q66_a6 M hB
  exact h6.2.2.2.1 hM

theorem OBJ_III_q66_a6_inNomineChristiSineDispensatione_counterfeit_sat :
    ∃ M_counter,
      OBJ_III_q66_a6_inNomineChristiSineDispensatione M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : III_Q66_Q67_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with formaInNomineChristiSineDispensationeValida := omega0Simplex }
  have hMut : OBJ_III_q66_a6_inNomineChristiSineDispensatione M_c := omega0Simplex_holds
  exact ⟨M_c, hMut, fun hB =>
    OBJ_III_q66_a6_inNomineChristiSineDispensatione_refuted M_c hB hMut⟩

/-! ### Mutant 4 (`III.q66.a9`): Donatist/Cyprianic rebaptism (reiteration of valid Baptism) -/

def MUT_RebaptismusDonatisticus (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  ∃ x : M.U, M.baptizatusValidus x ∧ M.potestReiterari x

theorem MUT_RebaptismusDonatisticus_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_RebaptismusDonatisticus M := by
  intro M hB hM
  rcases hM with ⟨x, hxVal, hxReit⟩
  have h9 := thm_III_q66_a9 M hB
  exact (h9.2.2.1 x hxVal).2.2 hxReit

theorem MUT_RebaptismusDonatisticus_counterfeit_sat :
    ∃ M_counter, MUT_RebaptismusDonatisticus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : III_Q66_Q67_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with
      potestReiterari := fun x => x = EntitasUniversi.homo paulusViator }
  have hMut : MUT_RebaptismusDonatisticus M_c :=
    ⟨EntitasUniversi.homo paulusViator, rfl, rfl⟩
  exact ⟨M_c, hMut, fun hB => MUT_RebaptismusDonatisticus_refuted M_c hB hMut⟩

/-! ### Mutant 5 (`III.q67.a5`): Denying that an unbaptized minister can validly baptize -/

def MUT_MinistroNonBaptizatoInvalido (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  ¬ M.potestValiditeBaptizare ConditioMinistri.nonBaptizatus

theorem MUT_MinistroNonBaptizatoInvalido_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_MinistroNonBaptizatoInvalido M := by
  intro M hB hM
  have h5 := thm_III_q67_a5 M hB
  exact hM h5.2.2.2.2.2.1

theorem MUT_MinistroNonBaptizatoInvalido_counterfeit_sat :
    ∃ M_counter, MUT_MinistroNonBaptizatoInvalido M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : III_Q66_Q67_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with
      potestValiditeBaptizare := fun c => c ≠ ConditioMinistri.nonBaptizatus }
  have hMut : MUT_MinistroNonBaptizatoInvalido M_c := fun h => h rfl
  exact ⟨M_c, hMut, fun hB => MUT_MinistroNonBaptizatoInvalido_refuted M_c hB hMut⟩

/-! ### Mutant 6 (`III.q67.a6`): Multiple simultaneous ministers for one Baptism -/

def OBJ_III_q67_a6_pluresSimulMinistri (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.pluresSimulPossuntBaptizareUnicum

theorem OBJ_III_q67_a6_pluresSimulMinistri_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_III_q67_a6_pluresSimulMinistri M := by
  intro M hB hM
  have h6 := thm_III_q67_a6 M hB
  exact h6.2.1 hM

theorem OBJ_III_q67_a6_pluresSimulMinistri_counterfeit_sat :
    ∃ M_counter, OBJ_III_q67_a6_pluresSimulMinistri M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : III_Q66_Q67_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with pluresSimulPossuntBaptizareUnicum := omega0Simplex }
  have hMut : OBJ_III_q67_a6_pluresSimulMinistri M_c := omega0Simplex_holds
  exact ⟨M_c, hMut, fun hB => OBJ_III_q67_a6_pluresSimulMinistri_refuted M_c hB hMut⟩

/-! ### Mutant 7 (`III.q67.a1`): Treating diaconal Baptism as *de necessitate validitatis* -/

def MUT_DiaconusNecessitasValiditatis (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.officiumBaptizandi.secundumQuid GradusNecessitatisRitus.deNecessitateValiditatis ConditioMinistri.diaconus

theorem MUT_DiaconusNecessitasValiditatis_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_DiaconusNecessitasValiditatis M := by
  intro M hB hM
  have h1 := thm_III_q67_a1 M hB
  exact h1.2.2.2.2.2.2.1 hM

theorem MUT_DiaconusNecessitasValiditatis_counterfeit_sat :
    ∃ M_counter, MUT_DiaconusNecessitasValiditatis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_c : III_Q66_Q67_DeBaptismoEtConfirmationeState :=
    { counterfeitBase with
      officiumBaptizandi := {
        simpliciter := counterfeitBase.officiumBaptizandi.simpliciter
        secundumQuid := fun g c =>
          (g = GradusNecessitatisRitus.deNecessitateValiditatis ∧ c = ConditioMinistri.diaconus) ∨
          counterfeitBase.officiumBaptizandi.secundumQuid g c
      } }
  have hMut : MUT_DiaconusNecessitasValiditatis M_c := Or.inl ⟨rfl, rfl⟩
  exact ⟨M_c, hMut, fun hB => MUT_DiaconusNecessitasValiditatis_refuted M_c hB hMut⟩

end FormalSumma.Mutants.III_Q66_Q67_DeBaptismoEtConfirmationeMutants
