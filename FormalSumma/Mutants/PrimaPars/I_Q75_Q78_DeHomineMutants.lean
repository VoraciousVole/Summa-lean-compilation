import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q75_Q78_DeHomine

/-!
@provenance st_id="I.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "ActusPrimus", "FormaSubstantialis", "MateriaSignata", "Essentia", "Esse", "Accidens", "Virtus", "PerSe", "PerAccidens", "Intentio"]
@english_summary "Adversarial objection and historical counter-position mutants for ST I, qq. 75-78 (I_Q75_Q78_DeHomine). Independently defines a private Ω₀-grounded base state without importing the witness model, and proves both refutation by RespondeoBody and counterfeit satisfiability for all 10 mutants."
-/

namespace FormalSumma.Mutants.I_Q75_Q78_DeHomineMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q75_Q78_DeHomine
open FormalSumma.Adjudicated.I_Q75_Q78_DeHomine

private inductive MutantEntity where
  | base (e : EntitasUniversi)
  | anima (state : RationalAgentState)
  | animaBruta
  | corpus (state : RationalAgentState)
  | parsCorporis
  | formaAliena
  | potentiaIntellectiva
  | potentiaSensitiva
  | potentiaVegetativa
  | actusIntellectus
  | actusSensus
  | obiectumIntellectus
  | obiectumSensus
  deriving DecidableEq, Repr

private def mutantOntologia : OntologiaPrima MutantEntity where
  gradus := fun x =>
    match x with
    | .base e => omega0Ontologia.gradus e
    | .anima _ => GradusEntis.substantiaCompositaRationalis
    | .animaBruta => GradusEntis.substantiaCorporeaBruta
    | .corpus _ => GradusEntis.substantiaCompositaRationalis
    | .parsCorporis => GradusEntis.substantiaCompositaRationalis
    | .formaAliena => GradusEntis.substantiaCorporeaBruta
    | .potentiaIntellectiva => GradusEntis.accidensInhaerens
    | .potentiaSensitiva => GradusEntis.accidensInhaerens
    | .potentiaVegetativa => GradusEntis.accidensInhaerens
    | .actusIntellectus => GradusEntis.accidensInhaerens
    | .actusSensus => GradusEntis.accidensInhaerens
    | .obiectumIntellectus => GradusEntis.substantiaCorporeaBruta
    | .obiectumSensus => GradusEntis.substantiaCorporeaBruta
  esseIdemCumEssentia := fun x =>
    match x with
    | .base e => omega0Ontologia.esseIdemCumEssentia e
    | _ => False
  habetPotentiamPass := fun x =>
    match x with
    | .base e => omega0Ontologia.habetPotentiamPass e
    | _ => True
  materiaPrima := fun x =>
    match x with
    | .base e => omega0Ontologia.materiaPrima e
    | .corpus _ | .parsCorporis => True
    | _ => False
  formaSubstantialis := fun x =>
    match x with
    | .base e => omega0Ontologia.formaSubstantialis e
    | .anima _ | .animaBruta | .formaAliena => True
    | _ => False
  aptitudoAdSubiectum := fun x =>
    match x with
    | .base e => omega0Ontologia.aptitudoAdSubiectum e
    | .potentiaIntellectiva | .potentiaSensitiva | .potentiaVegetativa
    | .actusIntellectus | .actusSensus => True
    | _ => False
  inhaerentiaActualis := fun x =>
    match x with
    | .base e => omega0Ontologia.inhaerentiaActualis e
    | .potentiaIntellectiva | .potentiaSensitiva | .potentiaVegetativa
    | .actusIntellectus | .actusSensus => True
    | _ => False
  actusPurus_simplicitas := by
    intro x hx
    cases x with
    | base e => exact omega0Ontologia.actusPurus_simplicitas e hx
    | anima _ | animaBruta | corpus _ | parsCorporis | formaAliena
    | potentiaIntellectiva | potentiaSensitiva | potentiaVegetativa
    | actusIntellectus | actusSensus | obiectumIntellectus | obiectumSensus =>
      cases hx
  accidens_aptitudo := by
    intro x hx
    cases x with
    | base e => exact omega0Ontologia.accidens_aptitudo e hx
    | potentiaIntellectiva | potentiaSensitiva | potentiaVegetativa
    | actusIntellectus | actusSensus =>
      trivial
    | anima _ | animaBruta | corpus _ | parsCorporis | formaAliena
    | obiectumIntellectus | obiectumSensus =>
      cases hx with
      | inl h => cases h
      | inr h => cases h
  inhaerens_actualis := by
    intro x hx
    cases x with
    | base e => exact omega0Ontologia.inhaerens_actualis e hx
    | potentiaIntellectiva | potentiaSensitiva | potentiaVegetativa
    | actusIntellectus | actusSensus =>
      trivial
    | anima _ | animaBruta | corpus _ | parsCorporis | formaAliena
    | obiectumIntellectus | obiectumSensus =>
      cases hx
  species_sine_subiecto := by
    intro x hx
    cases x with
    | base e => exact omega0Ontologia.species_sine_subiecto e hx
    | anima _ | animaBruta | corpus _ | parsCorporis | formaAliena
    | potentiaIntellectiva | potentiaSensitiva | potentiaVegetativa
    | actusIntellectus | actusSensus | obiectumIntellectus | obiectumSensus =>
      cases hx

private def mutantModalis : OrdoModalis where
  necessariumAbsolute := fun p => p ∧ False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => h.1
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

private def mutantDistinctio : DistinctioReEtRatione MutantEntity where
  idemRe := fun x y => x = y
  differensRatione := fun x y => x ≠ y

private def mutantQualificatio : QualifiedPred MutantEntity RespectusAnimae where
  simpliciter := fun _ => False
  secundumQuid := fun r x =>
    match r, x with
    | .secundumCorpusVivum, .corpus _ => True
    | .quoadContactumVirtutis, .anima _ => True
    | .quoadSubsistentiam, .anima _ => True
    | .quoadPraeparationemMateriae, .corpus _ => True
    | .secundumEssentiam, .anima _ => True
    | .secundumPerfectionem, .anima _ => True
    | .secundumObiectumFormale, .potentiaIntellectiva => True
    | _, _ => False

private def baseState : I_Q75_Q78_DeHomineState where
  ip := defaultIP
  U := MutantEntity
  onto := mutantOntologia
  modalis := mutantModalis
  distinctioAnimae := mutantDistinctio
  qualificatioAnimae := mutantQualificatio
  deus := .base .deusActusPurus
  angelus := .base .angelusMichael
  homo := .base (.homo petrusViator)
  homoAlter := .base (.homo paulusViator)
  animaHumana := .anima petrusViator
  animaHumanaAltera := .anima paulusViator
  animaBruta := .animaBruta
  corpusHumanum := .corpus petrusViator
  corpusHumanumAlterum := .corpus paulusViator
  parsCorporis := .parsCorporis
  formaAliena := .formaAliena
  accidensAliquod := .base .albedoInhaerens
  potentiaIntellectiva := .potentiaIntellectiva
  potentiaSensitiva := .potentiaSensitiva
  potentiaVegetativa := .potentiaVegetativa
  actusIntellectus := .actusIntellectus
  actusSensus := .actusSensus
  obiectumIntellectus := .obiectumIntellectus
  obiectumSensus := .obiectumSensus
  ratioIntellectus := ⟨"verum_intelligibile"⟩
  ratioSensus := ⟨"sensibile_particulare"⟩
  hasObjection := fun a o =>
    (∃ r m, (r, DisputatioTarget.obj o, m) ∈ (disputatioOf a).replyMappings) ∨
    o ∈ (disputatioOf a).directRespondeoTargets
  hasSedContra := fun _ sc => sc = .sc1
  hasReply := fun a r => ∃ t m, (r, t, m) ∈ (disputatioOf a).replyMappings
  directInRespondeo := fun a o => o ∈ (disputatioOf a).directRespondeoTargets
  replyResolves := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
  q75a1_animaPrincipiumVitaePrimum := True
  q75a1_animaActusPrimus := True
  q75a1_animaEstCorpus := False
  q75a1_contactusVirtutis := True
  q75a1_contactusQuantitatis := False
  q75a2_intellectivaOperaturPerSe := True
  q75a2_intellectivaIndigetOrganoCorporeo := False
  q75a2_animaHumanaSubsistens := True
  q75a2_animaHumanaHabetEssePerSe := True
  q75a2_hocAliquidQuoadSubsistentiam := True
  q75a2_hocAliquidQuoadSpeciemCompletam := False
  q75a3_animaBrutaIndigetOrganoCorporeo := True
  q75a3_animaBrutaOperaturPerSe := False
  q75a3_animaBrutaSubsistens := False
  q75a3_animaBrutaHabetEssePerSe := False
  q75a4_animaEstHomo := False
  q75a4_homoCompositumExAnimaEtCorpore := True
  q75a4_suppositumSentit := True
  q75a5_animaCompositaExMateriaEtForma := False
  q75a5_recipitFormasImmaterialiter := True
  q75a5_compositioEssentiaeEtEsse := True
  q75a6_animaHabetContrarium := False
  q75a6_corruptibilisPerSe := False
  q75a6_corruptibilisPerAccidens := False
  q75a6_incorruptibilisPerSe := True
  q75a6_incorruptibilisPerAccidens := True
  q75a7_animaUnibilisCorporiNaturaliter := True
  q75a7_angelusUnibilisCorporiNaturaliter := False
  q75a7_animaEiusdemSpecieiCumAngelo := False
  q76a1_intellectivumUnitaUtForma := True
  q76a1_hicHomoIntelligitPerAnimam := True
  q76a2_animaMultiplicataSecundumCorpora := True
  q76a2_unusIntellectusNumericusOmnium := False
  q76a2_individuataPerMateriamSignatam := True
  q76a3_pluresAnimaeInHomine := False
  q76a3_continetVirtualiterSensitivam := True
  q76a3_continetVirtualiterVegetativam := True
  q76a4_aliaFormaSubstantialisInHomine := False
  q76a4_formaUnicaDatEsseSimpliciter := True
  q76a4_formaUlteriorAccidentalis := True
  q76a5_conveniensCorpusTemperatum := True
  q76a5_proportioAdTactumExcellentem := True
  q76a5_proportioAdIntellectum := True
  q76a6_unitaImmediateSineMedioCorporeo := True
  q76a6_unitaPerMediumCorpus := False
  q76a6_datEsseImmediateMateriae := True
  q76a7_unitaPerMediumAccidensInEsse := False
  q76a7_dispositioPraeceditInGeneratione := True
  q76a7_dispositioMediatInEsseSubst := False
  q76a8_totaInQualibetParteEssentia := True
  q76a8_totaInQualibetPartePerfectione := True
  q76a8_totaInQualibetParteVirtute := False
  q76a8_totaInQualibetParteQuantitate := False
  q77a1_essentiaEstPotentia := False
  q77a1_animaEstActusPrimus := True
  q77a1_potentiaPropriumAccidens := True
  q77a2_unaTantumPotentia := False
  q77a2_adBeatitudinemPluresOperationes := True
  q77a2_pluresPotentiaeDistinctae := True
  q77a3_distinguiturPerActusEtObiectum := True
  q77a3_distinguiturPerObiectumMateriale := False
  q77a4_priorInOrdine := fun ord p1 p2 =>
    match ord, p1, p2 with
    | .ordoPerfectionisNaturae, .potentiaIntellectiva, .potentiaSensitiva => True
    | .ordoPerfectionisNaturae, .potentiaSensitiva, .potentiaVegetativa => True
    | .ordoGenerationisTemporis, .potentiaVegetativa, .potentiaSensitiva => True
    | .ordoGenerationisTemporis, .potentiaSensitiva, .potentiaIntellectiva => True
    | _, _, _ => False
  q77a5_subiectumPotentiae := fun p =>
    match p with
    | .potentiaIntellectiva => .animaSola
    | _ => .compositumAnimaEtCorpus
  q77a5_radicataInAnima := fun p =>
    match p with
    | .potentiaIntellectiva | .potentiaSensitiva | .potentiaVegetativa => True
    | _ => False
  q77a6_emanatPerResultantiamNaturalem := True
  q77a6_emanatPerTransmutationem := False
  q77a7_oriturSecundumNaturam := fun p1 p2 =>
    match p1, p2 with
    | .potentiaSensitiva, .potentiaIntellectiva => True
    | .potentiaVegetativa, .potentiaSensitiva => True
    | _, _ => False
  q77a7_priorInGeneratione := fun p1 p2 =>
    match p1, p2 with
    | .potentiaVegetativa, .potentiaSensitiva => True
    | .potentiaSensitiva, .potentiaIntellectiva => True
    | _, _ => False
  q77a8_permanentiaIn := fun st p =>
    match st, p with
    | .animaSeparata, .potentiaIntellectiva => .actualiter
    | .animaSeparata, _ => .virtualiterInRadice
    | .coniunctaCorpori, _ => .actualiter
  q78a1_habetGenusPotentiae := fun _ => True
  q78a2_finisVegetativae := fun v =>
    match v with
    | .nutritiva => .conservatioEssendi
    | .augmentativa => .acquisitioQuantitatis
    | .generativa => .communicatioSpeciei
  q78a2_habetPartemVegetativam := fun _ => True
  q78a2_superiorVegetativa := fun v1 v2 =>
    match v1, v2 with
    | .generativa, .augmentativa => True
    | .augmentativa, .nutritiva => True
    | _, _ => False
  q78a3_habetSensumExteriorem := fun _ => True
  q78a3_immutatioOrgani := fun s =>
    match s with
    | .visus => .tantumSpiritualis
    | .auditus => .spiritualisCumNaturaliMedii
    | .olfactus => .spiritualisCumNaturaliMedii
    | .gustus => .spiritualisCumNaturaliOrgani
    | .tactus => .naturalisImmutatioDuplex
  q78a3_obiectumSensusDistinctum := fun s =>
    match s with
    | .visus => ⟨"color_lucidus"⟩
    | .auditus => ⟨"sonus_immutans_medium"⟩
    | .olfactus => ⟨"odor_evaporativus"⟩
    | .gustus => ⟨"sapor_humidus"⟩
    | .tactus => ⟨"qualitates_tangibiles"⟩
  q78a4_habetSensumInteriorem := fun _ => True
  q78a4_contentumSensibile := fun s =>
    match s with
    | .sensusCommunis => .formaSensata
    | .phantasiaImaginatio => .formaSensata
    | .aestimativaCogitativa => .intentioInsensata
    | .memorativa => .intentioInsensata
  q78a4_functioSensitiva := fun s =>
    match s with
    | .sensusCommunis => .receptio
    | .phantasiaImaginatio => .retentio
    | .aestimativaCogitativa => .receptio
    | .memorativa => .retentio

/-! ### 1. `OBJ_q75a1_animaEstCorpus` (Corporealist Thesis, `ST I, q. 75, a. 1`) -/

/-- Objection mutant asserting that the soul is a body (`I.q75.a1`). -/
def OBJ_q75a1_animaEstCorpus (M : I_Q75_Q78_DeHomineState) : Prop :=
  M.q75a1_animaEstCorpus

theorem OBJ_q75a1_animaEstCorpus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q75a1_animaEstCorpus M := by
  intro M hB hM
  exact hB.2.2.2.1.1.2.2.1 hM

theorem OBJ_q75a1_animaEstCorpus_counterfeit_sat :
    ∃ M_counter, OBJ_q75a1_animaEstCorpus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState := { baseState with q75a1_animaEstCorpus := True }
  exact ⟨M_counter, trivial, fun hB => OBJ_q75a1_animaEstCorpus_refuted M_counter hB trivial⟩

/-! ### 2. `MUT_plato_animaEstHomo` (Platonic Dualism, `ST I, q. 75, a. 4`) -/

/-- Counter-position mutant asserting that the soul alone is man (`I.q75.a4`). -/
def MUT_plato_animaEstHomo (M : I_Q75_Q78_DeHomineState) : Prop :=
  M.q75a4_animaEstHomo

theorem MUT_plato_animaEstHomo_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_plato_animaEstHomo M := by
  intro M hB hM
  exact hB.2.2.2.1.2.2.2.1.1 hM

theorem MUT_plato_animaEstHomo_counterfeit_sat :
    ∃ M_counter, MUT_plato_animaEstHomo M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState := { baseState with q75a4_animaEstHomo := True }
  exact ⟨M_counter, trivial, fun hB => MUT_plato_animaEstHomo_refuted M_counter hB trivial⟩

/-! ### 3. `MUT_avicebron_universalHylomorphism` (Universal Hylomorphism, `ST I, q. 75, a. 5`) -/

/-- Counter-position mutant asserting matter-form composition in the human soul (`I.q75.a5`). -/
def MUT_avicebron_universalHylomorphism (M : I_Q75_Q78_DeHomineState) : Prop :=
  M.q75a5_animaCompositaExMateriaEtForma

theorem MUT_avicebron_universalHylomorphism_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_avicebron_universalHylomorphism M := by
  intro M hB hM
  exact hB.2.2.2.1.2.2.2.2.1.1 hM

theorem MUT_avicebron_universalHylomorphism_counterfeit_sat :
    ∃ M_counter, MUT_avicebron_universalHylomorphism M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState :=
    { baseState with q75a5_animaCompositaExMateriaEtForma := True }
  exact ⟨M_counter, trivial,
    fun hB => MUT_avicebron_universalHylomorphism_refuted M_counter hB trivial⟩

/-! ### 4. `MUT_mortalism_corruptibilisPerSe` (Mortalist Soul Thesis, `ST I, q. 75, a. 6`) -/

/-- Counter-position mutant asserting the human soul is corruptible *per se* (`I.q75.a6`). -/
def MUT_mortalism_corruptibilisPerSe (M : I_Q75_Q78_DeHomineState) : Prop :=
  M.q75a6_corruptibilisPerSe

theorem MUT_mortalism_corruptibilisPerSe_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_mortalism_corruptibilisPerSe M := by
  intro M hB hM
  exact hB.2.2.2.1.2.2.2.2.2.1.2.1 hM

theorem MUT_mortalism_corruptibilisPerSe_counterfeit_sat :
    ∃ M_counter, MUT_mortalism_corruptibilisPerSe M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState := { baseState with q75a6_corruptibilisPerSe := True }
  exact ⟨M_counter, trivial,
    fun hB => MUT_mortalism_corruptibilisPerSe_refuted M_counter hB trivial⟩

/-! ### 5. `MUT_averroes_monopsychism` (Averroistic Unity of the Intellect, `ST I, q. 76, a. 2`) -/

/-- Counter-position mutant asserting one numerically identical intellect for all humans (`I.q76.a2`). -/
def MUT_averroes_monopsychism (M : I_Q75_Q78_DeHomineState) : Prop :=
  M.q76a2_unusIntellectusNumericusOmnium

theorem MUT_averroes_monopsychism_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_averroes_monopsychism M := by
  intro M hB hM
  exact hB.2.2.2.2.1.2.1.2.1 hM

theorem MUT_averroes_monopsychism_counterfeit_sat :
    ∃ M_counter, MUT_averroes_monopsychism M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState :=
    { baseState with q76a2_unusIntellectusNumericusOmnium := True }
  exact ⟨M_counter, trivial, fun hB => MUT_averroes_monopsychism_refuted M_counter hB trivial⟩

/-! ### 6. `MUT_pluralitas_formarum` (Plurality of Substantial Forms, `ST I, q. 76, a. 4`) -/

/-- Counter-position mutant asserting another substantial form in man alongside the soul (`I.q76.a4`). -/
def MUT_pluralitas_formarum (M : I_Q75_Q78_DeHomineState) : Prop :=
  M.q76a4_aliaFormaSubstantialisInHomine

theorem MUT_pluralitas_formarum_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_pluralitas_formarum M := by
  intro M hB hM
  exact hB.2.2.2.2.1.2.2.2.1.1 hM

theorem MUT_pluralitas_formarum_counterfeit_sat :
    ∃ M_counter, MUT_pluralitas_formarum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState :=
    { baseState with q76a4_aliaFormaSubstantialisInHomine := True }
  exact ⟨M_counter, trivial, fun hB => MUT_pluralitas_formarum_refuted M_counter hB trivial⟩

/-! ### 7. `OBJ_q76a6_unitaPerMediumCorpus` (Mediated Corporeal Union, `ST I, q. 76, a. 6` LA) -/

/-- Objection mutant asserting union via an intermediary body (`I.q76.a6` authentic Latin). -/
def OBJ_q76a6_unitaPerMediumCorpus (M : I_Q75_Q78_DeHomineState) : Prop :=
  M.q76a6_unitaPerMediumCorpus

theorem OBJ_q76a6_unitaPerMediumCorpus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q76a6_unitaPerMediumCorpus M := by
  intro M hB hM
  exact hB.2.2.2.2.1.2.2.2.2.2.1.2.1 hM

theorem OBJ_q76a6_unitaPerMediumCorpus_counterfeit_sat :
    ∃ M_counter, OBJ_q76a6_unitaPerMediumCorpus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState := { baseState with q76a6_unitaPerMediumCorpus := True }
  exact ⟨M_counter, trivial,
    fun hB => OBJ_q76a6_unitaPerMediumCorpus_refuted M_counter hB trivial⟩

/-! ### 8. `OBJ_q76a7_unitaPerMediumAccidens` (Mediated Accidental Union, `ST I, q. 76, a. 7` LA) -/

/-- Objection mutant asserting an accident mediates soul-body union in substantial *esse* (`I.q76.a7` LA). -/
def OBJ_q76a7_unitaPerMediumAccidens (M : I_Q75_Q78_DeHomineState) : Prop :=
  M.q76a7_unitaPerMediumAccidensInEsse

theorem OBJ_q76a7_unitaPerMediumAccidens_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q76a7_unitaPerMediumAccidens M := by
  intro M hB hM
  exact hB.2.2.2.2.1.2.2.2.2.2.2.1.1 hM

theorem OBJ_q76a7_unitaPerMediumAccidens_counterfeit_sat :
    ∃ M_counter, OBJ_q76a7_unitaPerMediumAccidens M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState :=
    { baseState with q76a7_unitaPerMediumAccidensInEsse := True }
  exact ⟨M_counter, trivial,
    fun hB => OBJ_q76a7_unitaPerMediumAccidens_refuted M_counter hB trivial⟩

/-! ### 9. `MUT_essentiaEstPotentia` (Essence-Power Identity Thesis, `ST I, q. 77, a. 1`) -/

/-- Counter-position mutant identifying the created soul's essence with its operative powers (`I.q77.a1`). -/
def MUT_essentiaEstPotentia (M : I_Q75_Q78_DeHomineState) : Prop :=
  M.q77a1_essentiaEstPotentia

theorem MUT_essentiaEstPotentia_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_essentiaEstPotentia M := by
  intro M hB hM
  exact hB.2.2.2.2.2.1.1.1 hM

theorem MUT_essentiaEstPotentia_counterfeit_sat :
    ∃ M_counter, MUT_essentiaEstPotentia M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState := { baseState with q77a1_essentiaEstPotentia := True }
  exact ⟨M_counter, trivial, fun hB => MUT_essentiaEstPotentia_refuted M_counter hB trivial⟩

/-! ### 10. `OBJ_q78a3_tactusTantumSpiritualis` (Collapsed Exterior-Sense Immutation, `ST I, q. 78, a. 3`) -/

/-- Objection mutant collapsing the immutation mode of touch to purely spiritual (`I.q78.a3`). -/
def OBJ_q78a3_tactusTantumSpiritualis (M : I_Q75_Q78_DeHomineState) : Prop :=
  M.q78a3_immutatioOrgani .tactus = .tantumSpiritualis

theorem OBJ_q78a3_tactusTantumSpiritualis_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q78a3_tactusTantumSpiritualis M := by
  intro M hB hM
  have hTac : M.q78a3_immutatioOrgani .tactus = .naturalisImmutatioDuplex :=
    hB.2.2.2.2.2.2.2.2.1.2.2.2.2.2.1
  exact ModusImmutationis.noConfusion (hTac.symm.trans hM)

theorem OBJ_q78a3_tactusTantumSpiritualis_counterfeit_sat :
    ∃ M_counter, OBJ_q78a3_tactusTantumSpiritualis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_Q75_Q78_DeHomineState :=
    { baseState with q78a3_immutatioOrgani := fun _ => .tantumSpiritualis }
  exact ⟨M_counter, rfl, fun hB => OBJ_q78a3_tactusTantumSpiritualis_refuted M_counter hB rfl⟩

end FormalSumma.Mutants.I_Q75_Q78_DeHomineMutants
