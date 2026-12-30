import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q42_Q43_DeDeoTrino

/-!
@provenance st_id="I.q42.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S2_TRINITARIAN
@latin_terms ["Essentia", "EssentiaDivina", "Esse", "Ratio", "Natura", "Paternitas", "Filiatio", "Virtus", "Consilium", "Imperium", "Spiratio", "Persona", "PersonaDivina", "Gratia", "Conveniens", "MissioDivina", "RelatioRealis", "RelatioOppositionis", "Simpliciter", "SecundumQuid"]
@english_summary "Independent adversarial objection and historical heresy mutants for ST I, qq. 42-43 (I_Q42_Q43_DeDeoTrino), proving both refutation under RespondeoBody and counterfeit satisfiability without importing the model file."
-/

namespace FormalSumma.Mutants.I_Q42_Q43_DeDeoTrinoMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q42_Q43_DeDeoTrino
open FormalSumma.Adjudicated.I_Q42_Q43_DeDeoTrino

private abbrev CounterEssentia : Type :=
  { x : EntitasUniversi // omega0Ontologia.esseIdemCumEssentia x }

private def counterSysTrin : SystemaTrinitarium CounterEssentia where
  essentiaUnica := ⟨.deusActusPurus, rfl⟩
  essentiaPersonae := fun _ => ⟨.deusActusPurus, rfl⟩
  idemReCumEssentia := fun _ => rfl
  relatioConstitutiva := fun
    | .pater => .paternitas
    | .filius => .filiatio
    | .spiritusSanctus => .spiratioPassiva
  distinctioOppositione := by
    intro p q hpq
    cases p <;> cases q <;> first | exact False.elim (hpq rfl) | decide

private def counterOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/-- Baseline record mutated one field at a time to produce counterfeit witnesses. -/
private def counterfeitBase : I_Q42_Q43_DeDeoTrinoState where
  ip := defaultIP
  EssentiaDivina := CounterEssentia
  sysTrin := counterSysTrin
  ordoModalis := counterOrdoModalis
  distinctioAeternitasOrdo := ⟨fun _ _ => True, fun a b => a ≠ b⟩
  OntologiaU := EntitasUniversi
  ontologia := omega0Ontologia
  deusActusPurus := .deusActusPurus
  subordinatioFilii := {
    simpliciter := fun _ => False
    secundumQuid := fun r p => p = .filius ∧ r = .secundumNaturamHumanam
  }
  hasObjection := fun a o =>
    match a, o with
    | .I_q43_a8, .obj1 => True
    | .I_q43_a8, .obj2 => True
    | .I_q43_a8, .obj3 => True
    | _, _ => False
  hasSedContra := fun a s =>
    match a, s with
    | .I_q43_a8, .sc1 => True
    | _, _ => False
  hasReply := fun a _ =>
    match a with
    | .I_q43_a8 => False
    | _ => True
  replyResolvesTarget := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  graph_I_q43_a8 := disputatio_I_q43_a8
  aequalitasNegatioMaiorisEtMinoris := True
  quantitasInDivinisEstEssentia := fun
    | .quantitasMolis => False
    | .quantitasVirtutis => True
  aequalitasInDivinisPersonis := True
  inaequalitasTollitUnitatemEssentiae := True
  generatioFiliiPerNaturamNonVoluntatem := True
  naturaPatrisAbAeternoPerfecta := True
  actioGenerationisNonSuccessiva := True
  exclusaCausaPosterioritatis := fun _ => True
  personaProcedensCoaeternaPrincipio := fun
    | .pater => False
    | .filius => True
    | .spiritusSanctus => True
  ordoSemperAdPrincipium := True
  principiumSecundumOriginemSinePrioritate := True
  ordoNaturaeInDivinis := True
  magnitudoDeiEstPerfectioNaturae := True
  filiusAequalisPatriInMagnitudine := True
  virtusPatrisNonDefectiva := True
  transmutatioSuccessivaExclusa := True
  inexistentiaMutua := fun _ _ _ => True
  verbumManetInDicente := True
  potentiaAgendiSequiturPerfectionemNaturae := True
  aequalisInPotestate := fun _ _ => True
  missioImportatProcessionemEtNovumModum := True
  modusMissionisDivinae := fun
    | .secundumImperium => False
    | .secundumConsilium => False
    | .secundumOriginem => True
  missioSineMotuLocaliEtMutationeDivina := True
  personaMittiturConveniens := fun
    | .pater => False
    | .filius => True
    | .spiritusSanctus => True
  terminusOriginisProprietas := fun _ => True
  missioEtDatioTantumTemporales := True
  generatioEtSpiratioTantumAeternae := True
  processioEtExitusAeternaeEtTemporales := True
  modusPraesentiaeInCreatura := fun _ => True
  inhabitatioUtInTemploPerSolamGratiam := True
  potestasFruendiPerGratiamGratumFacientem := True
  missioInvisibilisPerSolamGratiam := True
  missioImportatProcessionemAbAlio := True
  paterNonEstAbAlio := True
  personaEstAbAlio := fun
    | .pater => False
    | .filius => True
    | .spiritusSanctus => True
  missioInvisibilisConvenit := fun
    | .pater => False
    | .filius => True
    | .spiritusSanctus => True
  totaTrinitasInhabitatMentemPerGratiam := True
  missioInvisibilisExigitInhabitationem := True
  missioInvisibilisExigitInnovationemGratiae := True
  missioInvisibilisAdOmnesCumDuobus := True
  manuductioPerVisibiliaAdInvisibilia := True
  missioVisibilisConveniensProp := True
  missioVisibilisManifestatInvisibilem := fun p m =>
    (p = .filius ∧ m = .auctorSanctificationis) ∨
    (p = .spiritusSanctus ∧ m = .indiciumEtDonumSanctificationis)
  personaMittiturAbOriginante := fun sender sent aspect =>
    match aspect with
    | .principiumPersonaeMissae =>
      (sender = .pater ∧ sent = .filius) ∨
      ((sender = .pater ∨ sender = .filius) ∧ sent = .spiritusSanctus)
    | .principiumEffectusCreati =>
      sent = .filius ∨ sent = .spiritusSanctus
  totaTrinitasMittitSecundumEffectum := fun
    | .pater => False
    | .filius => True
    | .spiritusSanctus => True
  homoNonDatSpiritumSanctum := True

/-! ### Mutant 1: Arian Subordinationism — Son Subordinate Simpliciter (`ST I, q. 42, a. 1 ad 3`) -/

def MUT_I_q42_a1_Arianismus_FiliusSubordinatusSimpliciter
    (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.subordinatioFilii.simpliciter .filius

theorem MUT_I_q42_a1_Arianismus_FiliusSubordinatusSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q42_a1_Arianismus_FiliusSubordinatusSimpliciter M := by
  intro M hBody hMut
  have hNonSimp : ¬ M.subordinatioFilii.simpliciter .filius :=
    (thm_I_q42_a1 M hBody).2.2.2.2.2.2.1.1
  exact hNonSimp hMut

theorem MUT_I_q42_a1_Arianismus_FiliusSubordinatusSimpliciter_counterfeit_sat :
    ∃ M_counter, MUT_I_q42_a1_Arianismus_FiliusSubordinatusSimpliciter M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_Q42_Q43_DeDeoTrinoState :=
    { counterfeitBase with
      subordinatioFilii := {
        simpliciter := fun _ => True
        secundumQuid := fun r p => p = .filius ∧ r = .secundumNaturamHumanam
      } }
  have hMut : MUT_I_q42_a1_Arianismus_FiliusSubordinatusSimpliciter M_counter := trivial
  exact ⟨M_counter, hMut,
    fun hBody => MUT_I_q42_a1_Arianismus_FiliusSubordinatusSimpliciter_refuted M_counter hBody hMut⟩

/-! ### Mutant 2: Arian Temporal Posteriority — Son Not Co-Eternal with Father (`ST I, q. 42, a. 2`) -/

def MUT_I_q42_a2_FiliusNonCoaeternusPatri
    (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  ¬ M.personaProcedensCoaeternaPrincipio .filius

theorem MUT_I_q42_a2_FiliusNonCoaeternusPatri_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q42_a2_FiliusNonCoaeternusPatri M := by
  intro M hBody hMut
  exact hMut (thm_I_q42_a2 M hBody).2.2.2.2.2.1

theorem MUT_I_q42_a2_FiliusNonCoaeternusPatri_counterfeit_sat :
    ∃ M_counter, MUT_I_q42_a2_FiliusNonCoaeternusPatri M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_Q42_Q43_DeDeoTrinoState :=
    { counterfeitBase with personaProcedensCoaeternaPrincipio := fun _ => False }
  have hMut : MUT_I_q42_a2_FiliusNonCoaeternusPatri M_counter := id
  exact ⟨M_counter, hMut,
    fun hBody => MUT_I_q42_a2_FiliusNonCoaeternusPatri_refuted M_counter hBody hMut⟩

/-! ### Mutant 3: Objection — Order of Origin Implies Temporal/Ontological Priority (`ST I, q. 42, a. 3`) -/

def OBJ_I_q42_a3_OrdoImplicatPrioritatem
    (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  ¬ M.principiumSecundumOriginemSinePrioritate

theorem OBJ_I_q42_a3_OrdoImplicatPrioritatem_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_q42_a3_OrdoImplicatPrioritatem M := by
  intro M hBody hMut
  exact hMut (thm_I_q42_a3 M hBody).2.1

theorem OBJ_I_q42_a3_OrdoImplicatPrioritatem_counterfeit_sat :
    ∃ M_counter, OBJ_I_q42_a3_OrdoImplicatPrioritatem M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_Q42_Q43_DeDeoTrinoState :=
    { counterfeitBase with principiumSecundumOriginemSinePrioritate := False }
  have hMut : OBJ_I_q42_a3_OrdoImplicatPrioritatem M_counter := id
  exact ⟨M_counter, hMut,
    fun hBody => OBJ_I_q42_a3_OrdoImplicatPrioritatem_refuted M_counter hBody hMut⟩

/-! ### Mutant 4: Denial of Mutual Essential Indwelling / Circumincession (`ST I, q. 42, a. 5`) -/

def MUT_I_q42_a5_NegatioCircumincessionis
    (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  ¬ M.inexistentiaMutua .filius .pater .secundumEssentiam

theorem MUT_I_q42_a5_NegatioCircumincessionis_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q42_a5_NegatioCircumincessionis M := by
  intro M hBody hMut
  exact hMut ((thm_I_q42_a5 M hBody).1 .secundumEssentiam).1

theorem MUT_I_q42_a5_NegatioCircumincessionis_counterfeit_sat :
    ∃ M_counter, MUT_I_q42_a5_NegatioCircumincessionis M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_Q42_Q43_DeDeoTrinoState :=
    { counterfeitBase with inexistentiaMutua := fun _ _ _ => False }
  have hMut : MUT_I_q42_a5_NegatioCircumincessionis M_counter := id
  exact ⟨M_counter, hMut,
    fun hBody => MUT_I_q42_a5_NegatioCircumincessionis_refuted M_counter hBody hMut⟩

/-! ### Mutant 5: Objection — Divine Mission by Imperium / Subordination of Command (`ST I, q. 43, a. 1`) -/

def OBJ_I_q43_a1_MissioSecundumImperium
    (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.modusMissionisDivinae .secundumImperium

theorem OBJ_I_q43_a1_MissioSecundumImperium_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_q43_a1_MissioSecundumImperium M := by
  intro M hBody hMut
  exact (thm_I_q43_a1 M hBody).2.1 hMut

theorem OBJ_I_q43_a1_MissioSecundumImperium_counterfeit_sat :
    ∃ M_counter, OBJ_I_q43_a1_MissioSecundumImperium M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_Q42_Q43_DeDeoTrinoState :=
    { counterfeitBase with modusMissionisDivinae := fun _ => True }
  have hMut : OBJ_I_q43_a1_MissioSecundumImperium M_counter := trivial
  exact ⟨M_counter, hMut,
    fun hBody => OBJ_I_q43_a1_MissioSecundumImperium_refuted M_counter hBody hMut⟩

/-! ### Mutant 6: Patripassian / Sabellian Error — Father Sent in Mission (`ST I, q. 43, a. 4`) -/

def MUT_I_q43_a4_Patripassianismus_PaterMittitur
    (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.personaMittiturConveniens .pater

theorem MUT_I_q43_a4_Patripassianismus_PaterMittitur_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q43_a4_Patripassianismus_PaterMittitur M := by
  intro M hBody hMut
  exact (thm_I_q43_a4 M hBody).2.2.2.2.2.1 hMut

theorem MUT_I_q43_a4_Patripassianismus_PaterMittitur_counterfeit_sat :
    ∃ M_counter, MUT_I_q43_a4_Patripassianismus_PaterMittitur M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_Q42_Q43_DeDeoTrinoState :=
    { counterfeitBase with personaMittiturConveniens := fun _ => True }
  have hMut : MUT_I_q43_a4_Patripassianismus_PaterMittitur M_counter := trivial
  exact ⟨M_counter, hMut,
    fun hBody => MUT_I_q43_a4_Patripassianismus_PaterMittitur_refuted M_counter hBody hMut⟩

/-! ### Mutant 7: Inversion of Procession Order — Holy Spirit Originatively Sends the Son (`ST I, q. 43, a. 8`) -/

def MUT_I_q43_a8_SpiritusMittitFiliumOriginative
    (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.personaMittiturAbOriginante .spiritusSanctus .filius .principiumPersonaeMissae

theorem MUT_I_q43_a8_SpiritusMittitFiliumOriginative_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_I_q43_a8_SpiritusMittitFiliumOriginative M := by
  intro M hBody hMut
  exact (thm_I_q43_a8 M hBody).2.1 hMut

theorem MUT_I_q43_a8_SpiritusMittitFiliumOriginative_counterfeit_sat :
    ∃ M_counter, MUT_I_q43_a8_SpiritusMittitFiliumOriginative M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_Q42_Q43_DeDeoTrinoState :=
    { counterfeitBase with personaMittiturAbOriginante := fun _ _ _ => True }
  have hMut : MUT_I_q43_a8_SpiritusMittitFiliumOriginative M_counter := trivial
  exact ⟨M_counter, hMut,
    fun hBody => MUT_I_q43_a8_SpiritusMittitFiliumOriginative_refuted M_counter hBody hMut⟩

/-! ### Mutant 8: Flattened Bijective Disputatio for Non-Bijective `I.q43.a8` -/

def OBJ_I_q43_a8_DisputatioBijectiva
    (M : I_Q42_Q43_DeDeoTrinoState) : Prop :=
  M.graph_I_q43_a8.bijective = true

theorem OBJ_I_q43_a8_DisputatioBijectiva_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_I_q43_a8_DisputatioBijectiva M := by
  intro M hBody hMut
  have hFalse : M.graph_I_q43_a8.bijective = false :=
    (thm_I_q43_a8 M hBody).2.2.2.2.2.2.2.2.2.2.2.1
  unfold OBJ_I_q43_a8_DisputatioBijectiva at hMut
  rw [hFalse] at hMut
  cases hMut

theorem OBJ_I_q43_a8_DisputatioBijectiva_counterfeit_sat :
    ∃ M_counter, OBJ_I_q43_a8_DisputatioBijectiva M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_Q42_Q43_DeDeoTrinoState :=
    { counterfeitBase with
      graph_I_q43_a8 := { disputatio_I_q43_a8 with bijective := true } }
  have hMut : OBJ_I_q43_a8_DisputatioBijectiva M_counter := rfl
  exact ⟨M_counter, hMut,
    fun hBody => OBJ_I_q43_a8_DisputatioBijectiva_refuted M_counter hBody hMut⟩

end FormalSumma.Mutants.I_Q42_Q43_DeDeoTrinoMutants
