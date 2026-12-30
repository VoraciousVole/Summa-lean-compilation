import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q75_Q78_DeHomine

/-!
@provenance st_id="I.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "ActusPrimus", "FormaSubstantialis", "MateriaSignata", "Essentia", "Esse", "AnimaSeparata", "Intentio", "Conveniens", "Simpliciter", "SecundumQuid", "Virtus", "Ratio", "Substantia", "Accidens"]
@english_summary "Canonical non-trivial witness model grounded in Ω₀ (petrusViator, paulusViator, omega0Ontologia) establishing joint consistency of RespondeoBody for ST I, qq. 75-78 (I_Q75_Q78_DeHomine, 27 articles, including the non-bijective Disputatio structures of I.q76.a1 and I.q78.a1)."
-/

namespace FormalSumma.Models.I_Q75_Q78_DeHomineModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q75_Q78_DeHomine
open FormalSumma.Adjudicated.I_Q75_Q78_DeHomine

/-- Canonical Thomistic universe grounding this witness model. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Direct identity witnessing that the model is grounded in `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Domain type extending `EntitasUniversi` with distinct human souls, bodies, powers, acts,
and objects indexed by `RationalAgentState` (`petrusViator`, `paulusViator`). -/
inductive DeHomineEntity where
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

/-- `OntologiaPrima` instance delegating every `EntitasUniversi` constructor directly to
`omega0Ontologia` while giving proper metaphysical grades to human souls, bodies, and powers. -/
def witnessOntologia : OntologiaPrima DeHomineEntity where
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

/-- Non-collapsing three-tier modality where `conveniens` does not collapse to
`necessariumAbsolute`. -/
def witnessModalis : OrdoModalis where
  necessariumAbsolute := fun p => p ∧ False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => h.1
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/-- Real distinction predicate between entities of `DeHomineEntity`. -/
def witnessDistinctioAnimae : DistinctioReEtRatione DeHomineEntity where
  idemRe := fun x y => x = y
  differensRatione := fun x y => x ≠ y

/-- Qualified predication distinguishing `simpliciter` from `secundumQuid` respects across
`ST I, qq. 75-78`. -/
def witnessQualificatioAnimae : QualifiedPred DeHomineEntity RespectusAnimae where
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

/-- Exact packet-grounded objection presence derived from `disputatioOf`. -/
def witnessHasObjection (a : ArticulusCluster) (o : ObjectionTag) : Prop :=
  (∃ r m, (r, DisputatioTarget.obj o, m) ∈ (disputatioOf a).replyMappings) ∨
  o ∈ (disputatioOf a).directRespondeoTargets

/-- Every cluster article carries its canonical `Sed contra` (`sc1`). -/
def witnessHasSedContra (_ : ArticulusCluster) (sc : SedContraTag) : Prop :=
  sc = .sc1

/-- Exact packet-grounded reply presence derived from `disputatioOf`. -/
def witnessHasReply (a : ArticulusCluster) (r : ReplyTag) : Prop :=
  ∃ t m, (r, t, m) ∈ (disputatioOf a).replyMappings

/-- Exact direct-*respondeo* objection targets (`I.q76.a1`: `obj2`, `obj3`; `I.q78.a1`: `obj1`, `obj2`). -/
def witnessDirectInRespondeo (a : ArticulusCluster) (o : ObjectionTag) : Prop :=
  o ∈ (disputatioOf a).directRespondeoTargets

/-- Exact reply-to-target resolution mapping derived from `disputatioOf`. -/
def witnessReplyResolves (a : ArticulusCluster) (r : ReplyTag)
    (t : DisputatioTarget) (m : ResolutionMode) : Prop :=
  (r, t, m) ∈ (disputatioOf a).replyMappings

/-- Canonical `Ω₀`-grounded witness inhabitant of `I_Q75_Q78_DeHomineState`. -/
def witnessState : I_Q75_Q78_DeHomineState where
  ip := defaultIP
  U := DeHomineEntity
  onto := witnessOntologia
  modalis := witnessModalis
  distinctioAnimae := witnessDistinctioAnimae
  qualificatioAnimae := witnessQualificatioAnimae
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
  hasObjection := witnessHasObjection
  hasSedContra := witnessHasSedContra
  hasReply := witnessHasReply
  directInRespondeo := witnessDirectInRespondeo
  replyResolves := witnessReplyResolves
  -- Quaestio 75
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
  -- Quaestio 76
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
  -- Quaestio 77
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
  -- Quaestio 78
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

/-- Proof that `witnessState` satisfies the full `RespondeoBody` of `I_Q75_Q78_DeHomine`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  have hIP : ImplicitPremisesActive witnessState :=
    ⟨trivial, trivial, trivial, trivial, trivial⟩
  have hDisp : DisputatioWellFormed witnessState := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro a o hObj
      cases hObj with
      | inl h =>
        rcases h with ⟨r, m, hr⟩
        exact Or.inl ⟨r, m, ⟨.obj o, m, hr⟩, hr⟩
      | inr h =>
        exact Or.inr ⟨h, h⟩
    · intro a r t m
      exact Iff.rfl
    · intro a
      rfl
    · simp [witnessState, witnessHasObjection, witnessHasReply, witnessDirectInRespondeo, disputatioOf]
    · simp [witnessState, witnessHasObjection, witnessHasReply, witnessDirectInRespondeo, disputatioOf]
    · intro a _ _ r t m hr
      exact ⟨t, m, hr⟩
  have hOnt : OntologiaWellFormed witnessState := by
    refine ⟨rfl, rfl, rfl, rfl, rfl, trivial, id, trivial, id, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro h; cases h
    · intro h
      injection h with h'
      injection h' with hAgents
      exact omega0_non_trivial_agents hAgents
    · intro h
      injection h with hAgents
      exact omega0_non_trivial_agents hAgents
    · intro h
      injection h with hAgents
      exact omega0_non_trivial_agents hAgents
    · intro h; cases h
    · intro h; cases h
    · intro h; cases h
    · decide
  have hQ75 : CoreQ75 witnessState := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨trivial, trivial, id, trivial, id, id, trivial, trivial, id⟩
    · exact ⟨trivial, id, trivial, trivial, trivial, id, trivial, id⟩
    · exact ⟨trivial, id, id, id⟩
    · exact ⟨id, trivial, trivial⟩
    · exact ⟨id, trivial, trivial⟩
    · exact ⟨id, id, id, trivial, trivial⟩
    · exact ⟨trivial, id, id⟩
  have hQ76 : CoreQ76 witnessState := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨trivial, trivial⟩
    · exact ⟨trivial, id, trivial⟩
    · exact ⟨id, trivial, trivial⟩
    · exact ⟨id, trivial, trivial⟩
    · exact ⟨⟨trivial, trivial, trivial⟩, trivial, trivial, trivial⟩
    · exact ⟨trivial, id, trivial⟩
    · exact ⟨id, trivial, id, trivial, id⟩
    · exact ⟨trivial, trivial, id, id, trivial, trivial, id, id⟩
  have hQ77 : CoreQ77 witnessState := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · refine ⟨id, ?_, trivial, trivial⟩
      intro h; cases h
    · exact ⟨id, trivial, trivial⟩
    · exact ⟨trivial, id, trivial, id⟩
    · exact ⟨trivial, trivial, trivial, trivial⟩
    · exact ⟨trivial, trivial, trivial, rfl, rfl, rfl⟩
    · exact ⟨trivial, id⟩
    · exact ⟨trivial, trivial, trivial, trivial⟩
    · exact ⟨rfl, rfl, rfl⟩
  have hQ78 : CoreQ78 witnessState := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro _; trivial
    · exact ⟨fun _ => trivial, fun _ => trivial, rfl, rfl, rfl, trivial, trivial⟩
    · refine ⟨fun _ => trivial, rfl, rfl, rfl, rfl, rfl, ?_⟩
      intro s1 s2 hne hEq
      cases s1 <;> cases s2 <;> simp [witnessState] at hne hEq
    · exact ⟨fun _ => trivial, fun _ => trivial, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  exact ⟨hIP, hDisp, hOnt, hQ75, hQ76, hQ77, hQ78⟩

/--
@non_trivial_witness: `witnessUniverse = Ω₀` has domain cardinality `|D| > 1`, containing
distinct rational agents `petrusViator ≠ paulusViator` together with distinct human composites,
distinct human souls, distinct human bodies, and distinct powers of the soul.
-/
theorem witness_non_trivial_agents : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

/-- Distinctness of composite human beings, individual souls, and bodies in `witnessState` (`|D| > 1`). -/
theorem witness_non_trivial_domain :
    witnessState.homo ≠ witnessState.homoAlter ∧
    witnessState.animaHumana ≠ witnessState.animaHumanaAltera ∧
    witnessState.corpusHumanum ≠ witnessState.corpusHumanumAlterum ∧
    witnessState.potentiaIntellectiva ≠ witnessState.potentiaSensitiva := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro h
    injection h with h'
    injection h' with hAgents
    exact omega0_non_trivial_agents hAgents
  · intro h
    injection h with hAgents
    exact omega0_non_trivial_agents hAgents
  · intro h
    injection h with hAgents
    exact omega0_non_trivial_agents hAgents
  · intro h; cases h

end FormalSumma.Models.I_Q75_Q78_DeHomineModel
