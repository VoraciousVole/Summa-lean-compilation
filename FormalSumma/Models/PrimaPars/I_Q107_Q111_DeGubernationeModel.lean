import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q107_Q111_DeGubernatione

/-!
@provenance st_id="I.q107.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SubstantiaSeparataAngelus", "Natura", "Essentia", "Esse", "ActusPurus", "Virtus", "Ratio", "Habitus", "Habitualiter", "Gratia", "Beatitudo", "Motus", "Imperium", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "QuoadSe", "QuoadNos", "Conveniens", "Possibile"]
@english_summary "Explicit non-trivial semantic model for ST I, qq. 107-111 (I_Q107_Q111_DeGubernatione) grounded in the canonical Thomistic universe Ω₀, petrusViator, paulusViator, and omega0Ontologia, proving RespondeoBody witnessState."
-/

namespace FormalSumma.Models.I_Q107_Q111_DeGubernationeModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q107_Q111_DeGubernatione
open FormalSumma.Adjudicated.I_Q107_Q111_DeGubernatione

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity equating `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
Witness carrier lifting `EntitasUniversi` with distinct separated intellectual substances
(`angelusInfSpirit`, `daemonSpirit`) so that `angelusSup`, `angelusInf`, and `daemon` all inhabit
`GradusEntis.substantiaSeparataAngelus` under `omega0Ontologia` while remaining distinct individuals.
-/
inductive DeGubernationeEntity where
  | base (e : EntitasUniversi)
  | angelusInfSpirit
  | daemonSpirit
  deriving DecidableEq, Repr

/-- Projection mapping every `DeGubernationeEntity` onto `EntitasUniversi`. -/
def toEntitas : DeGubernationeEntity → EntitasUniversi
  | .base e => e
  | .angelusInfSpirit => .angelusMichael
  | .daemonSpirit => .angelusMichael

/-- `OntologiaPrima` instance grounded directly in `omega0Ontologia` via `toEntitas`. -/
def witnessOntologia : OntologiaPrima DeGubernationeEntity where
  gradus               := fun x => omega0Ontologia.gradus (toEntitas x)
  esseIdemCumEssentia  := fun x => omega0Ontologia.esseIdemCumEssentia (toEntitas x)
  habetPotentiamPass   := fun x => omega0Ontologia.habetPotentiamPass (toEntitas x)
  materiaPrima         := fun x => omega0Ontologia.materiaPrima (toEntitas x)
  formaSubstantialis   := fun x => omega0Ontologia.formaSubstantialis (toEntitas x)
  aptitudoAdSubiectum  := fun x => omega0Ontologia.aptitudoAdSubiectum (toEntitas x)
  inhaerentiaActualis  := fun x => omega0Ontologia.inhaerentiaActualis (toEntitas x)
  actusPurus_simplicitas := fun x hx => omega0Ontologia.actusPurus_simplicitas (toEntitas x) hx
  accidens_aptitudo      := fun x hx => omega0Ontologia.accidens_aptitudo (toEntitas x) hx
  inhaerens_actualis     := fun x hx => omega0Ontologia.inhaerens_actualis (toEntitas x) hx
  species_sine_subiecto  := fun x hx => omega0Ontologia.species_sine_subiecto (toEntitas x) hx

/-- Three-tier modal witness preserving `necessariumExSuppositione` and `conveniens → possibile` without collapsing into absolute necessity. -/
def witnessModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Concrete Thomistic model state for `I_Q107_Q111_DeGubernatione` grounded in `Ω₀`, `petrusViator`,
`paulusViator`, and `omega0Ontologia`. -/
def witnessState : FormalSumma.Adjudicated.I_Q107_Q111_DeGubernatione.I_Q107_Q111_DeGubernationeState where
  ip             := defaultIP
  U              := DeGubernationeEntity
  onto           := witnessOntologia
  modalis        := witnessModalis
  deus           := .base .deusActusPurus
  angelusSup     := .base .angelusMichael
  angelusInf     := .angelusInfSpirit
  daemon         := .daemonSpirit
  homo           := .base (.homo petrusViator)
  statusAngeli   := .comprehensorBeatus
  statusDaemonis := .damnatus

  locutioUtIlluminatioQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        (x = .angelusInfSpirit ∧ r = .locutioTantumExVoluntateCreata) ∨
        (x = .base .angelusMichael ∧ r = .illuminatioExPrimaVeritate) }
  aequalitasOrdinisQual :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r x =>
        x = .angelusInfSpirit ∧ r = .secundumCommunemSimilitudinem }
  miraculumQual :=
    { simpliciter  := fun x => x = .base .deusActusPurus
      secundumQuid := fun r x =>
        x = .daemonSpirit ∧ r = .quoadNosIgnorataVirtute }

  hasDisputatioEdge            := fun a e => e ∈ (disputatioOf a).edges
  hasDirectRespNode            := fun a n => n ∈ (disputatioOf a).directResp
  disputatioCounts             := fun a => ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)
  graph_I_q107_a2              := disputatioOf .I_q107_a2
  target_q107_a2               := disputatioTarget_I_q107_a2
  directResp_q107_a2_satisfies := fun o => o = .obj1 ∨ o = .obj2
  graph_I_q107_a5              := disputatioOf .I_q107_a5
  rel_q107_a5                  := disputatioRel_I_q107_a5
  graph_I_q108_a4              := disputatioOf .I_q108_a4
  target_q108_a4               := disputatioTarget_I_q108_a4
  directResp_q108_a4_satisfies := fun _ => True

  -- Question 107
  voluntasMovetIntellectum                 := True
  intelligibileInIntellectuTripliciter     := fun _ => True
  conceptusMentisInteriusVerbum            := True
  locutioAngeliOrdinatioConceptusAdAlterum := True
  locutioExteriorPerSignumSensibile        := True
  obstaculumCorporisInAngelis              := False
  unusAngelusLoquiturAlii                  := True
  excitatioPerVirtutemIntelligibilem       := True

  omnisIlluminatioEstLocutio               := True
  omnisLocutioEstIlluminatio               := False
  manifestatioAPrimaVeritateEstIlluminatio := True
  voluntasCreataEstRegulaVeritatis         := False
  voluntasDeiEstRegulaVeritatis            := True
  inferiorAngelusLoquiturSuperiori         := True
  inferiorAngelusIlluminatSuperiorem       := False

  ordinatioAdAlterumDup                    := fun _ => True
  angelusLoquiturDeoUtCommunicans          := False
  angelusLoquiturDeoUtAccipiens            := True
  consultatioDivinaeVoluntatisDeAgendis    := True
  admiratioDivinaeExcellentiae             := True
  semperLaudatEtAdmiraturDeum              := True

  operatioAngeliAbstractaALocoEtTempore    := True
  phantasmataInAngelis                     := False
  distantiaLocalisImpeditLocutionemAngeli  := False
  clamorSeraphimEstVoxCorporea             := False
  clamorSeraphimSignificatMagnitudAffect  := True

  ordinatioVoluntariaAdUnumNonAdAlium      := True
  locutioAngeliOmnibusAngelisNota          := False
  unusPercipitLocutionemAbsqueAliis        := True
  illuminationesOmnibusCommunes            := True

  -- Question 108
  hierarchiaEstSacerPrincipatus            := True
  unaHierarchiaTotiusCreaturaeExPrincipe   := True
  angeliEtHominesUnoModoIlluminantur       := False
  tresHierarchiaeExParteMultitudinis       := True
  modusCognoscendiRationes                := fun _ => True
  hierarchiaInDivinisPersonis              := False
  ordoNaturaeInDivinisPersonis             := True

  multitudoOrdinataRequiritDiversosOrdines := True
  ordinesDistinguunturSecundumOfficia      := True
  quaelibetHierarchiaHabetTresOrdines      := True
  donaCommuniaSedExcellentiusInSuperior    := True
  caelestesOrdinesSecundumPurgare          := False

  cognitioImperfectaDistinguitInUniversali := True
  pluresAngeliInUnoOrdineQuoadNos          := True
  quilibetAngelusPropriumOfficiumInSe      := True
  angeliInConfinioPropinquioresNatura      := True

  ordoGubernationisPerRespectumAdFinem     := True
  finisNaturalisCognitioEtAmorNaturalis    := True
  finisSupernaturalisVisioEssentiae        := True
  ordinesDistinguunturDispositivePerNat  := True
  ordinesDistinguunturCompletivePerGratiam := True
  gratiaAngelisSecundumCapacitatemNat      := True
  ordinesHominumDistinguunturPerNaturam    := False

  nominaOrdinumDesignantProprietates       := True
  modusAttributionisTriplex                := fun _ => True
  superiorOrdoASuperioriPerfectioneNom    := True
  perfectionesInferiorisPerExcessum        := True
  nominaNovemOrdinumProprieImposita        := fun _ => True

  primaHierarchiaConsideratFinem           := True
  mediaHierarchiaDisponitDeAgendis         := True
  ultimaHierarchiaExequiturOpus            := True
  concordiaDionysiiEtGregoriiInRe          := True
  dilectioDeiPraeeminetCognitioniDei       := True

  distinctioGraduumExNaturaEtGloriaManet   := True
  executioOfficiorumAdFinemPerducCessabit  := True
  executioOfficiorumInFiniManet            := True
  illuminatioConservansPostIudicium        := True

  hominesAssumunturAdOrdinesSecundumNat    := False
  hominesAssumunturAdOrdinesPerGratiam     := True
  unaSocietasHominumEtAngelorumInGl        := True
  animaeMalorumConvertunturInDaemones      := False

  -- Question 109
  daemonesInOrdinibusStatus                := fun r => r ≠ .secundumGloriamConsummatae
  dataNaturaliaInDaemonibusIntegraManent   := True
  malumNonSineBonoSubiecto                 := True
  nominaSeraphimThroniDaemonibus           := False

  operatioSequiturNaturam                  := True
  praelatioNaturalisInDaemonibus           := True
  praelatioDaemonumExIustitiaPropria       := False
  praelatioDaemonumExIustitiaDeiOrdinantis := True
  concordiaDaemonumExCommuniNequitia       := True
  concordiaDaemonumExAmicitia              := False
  praeesseInMalisEstEsseMagisMiserum       := True

  illuminatioInDaemonibusProprie           := False
  daemonesLoquunturSibiPerLocutionem       := True
  perversitasDaemonumAbducitADeo           := True
  daemonesOmniaNaturaliaStatimCognoverunt  := True

  ordoPraelationisOriginaliterInDeo        := True
  boniAngeliPraelationemHabentSuperMalos   := True
  angelusInferiorNaturaPraeestDaemoniSup   := True
  negligentiaInBonisAngelis                := False
  divinaSapientiaPermittitMalaPropterBona  := True

  -- Question 110
  potestasParticularisGubernaturAbUniv     := True
  formaCorporalisDeterminataAdHicEtNunc    := True
  formaImmaterialisAbsolutaEtIntellig      := True
  corporaliaRegunturPerAngelos             := True
  immediataPraesidentiaSuperInferioraCorp  := True
  novemOrdinesSufficiuntPropterGenOfficia  := True

  materiaCorporalisObeditAngelisAdNutum    := False
  proprieFitCompositumNonForma             := True
  omneAgensAgitSibiSimile                  := True
  informatioMateriaeADeoVelCorporeo        := True
  informatioMateriaeImmediateAbAngelo      := False
  angelusTransmutatMovendoAgentiaCorp      := True

  naturaInferiorAttingiturASuperiori       := True
  motusLocalisPerfectiorOmnibusMotibus     := True
  mobileSecundumLocumPotentiaAdExtrinsecum := True
  corporaObediuntAngelisAdMotumLocalem     := True
  angelusCausatAliosMotusPerMotumLocalem   := True
  virtusAngeliContractaAdCorpus            := False

  miraculumPraeterTotamNaturamCreatam      := True
  solusDeusMiraculaSimpliciterFacit        := True
  angeliPropriaVirtuteMiraculaSimpliciter  := False
  daemonesFaciuntMiraculaQuoadNos          := True
  magiPerPactaPrivataNonPublicamIustitiam  := True

  -- Question 111
  homoInferiorAngeloIlluminaturAbAngelo    := True
  intellectusHumanusConvertitAdPhantasmata := True
  angelusConfortatIntellectumHumanum       := True
  angelusProponitSubSimilitudinibusSensib  := True
  habitusFideiASoloDeo                     := True
  credibiliaProponunturEtiamPerAngelos     := True
  illuminatusSemperCognoscitAngelIllumin   := False

  solusDeusImmutatVoluntatemAbInteriori    := True
  angelusImmutatVoluntatemAbInteriori      := False
  solusDeusEfficaciterMovetAbExteriori     := True
  angelusMovetVoluntatemPerModumSuadentis  := True
  angelusMovetVoluntatemConcitandoPass     := True
  voluntasNecessitaturAbAngelo             := False
  voluntasSemperRemanetLibera              := True

  angelusBonusEtMalusMovetImaginationem    := True
  immutatioImaginationisPerMotumSpirituum  := True
  angelusImprimitFormamNulloModoSensam     := False
  commixtioSpiritusPerEffectumNonEssentiam := True
  angelusBonusEstCausaDeceptionis          := False

  angelusImmutatSensum                     := fun _ => True
  immutatioSensusAbExterioriSensibile      := True
  immutatioSensusAbInterioriSpiritus       := True
  angelusImmutatSensumPraeterTotamCreat    := False
  angelusImmutatSensumPraeterParticNaturam := True

/--
@non_trivial_witness
Proves non-triviality of the model domain (`|D| > 1`): `petrusViator` and `paulusViator`
in `witnessUniverse = Ω₀` are distinct rational agents, and `deus`, `angelusSup`,
`angelusInf`, `daemon`, and `homo` are mutually distinct entities in `witnessState.U`.
-/
theorem witness_domain_nontrivial :
    petrusViator ≠ paulusViator ∧
    witnessState.deus ≠ witnessState.angelusSup ∧
    witnessState.angelusSup ≠ witnessState.angelusInf ∧
    witnessState.angelusSup ≠ witnessState.daemon ∧
    witnessState.angelusInf ≠ witnessState.daemon ∧
    witnessState.daemon ≠ witnessState.homo ∧
    DeGubernationeEntity.base (.homo petrusViator) ≠
      DeGubernationeEntity.base (.homo paulusViator) := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h; cases h
  · intro h; cases h
  · intro h; cases h
  · intro h; cases h
  · intro h; cases h
  · intro h
    injection h with hEnt
    injection hEnt with hAg
    exact omega0_non_trivial_agents hAg

private theorem witness_disputatio_well_formed : DisputatioWellFormed witnessState :=
  ⟨fun _ => rfl, fun _ _ => Iff.rfl, fun _ _ => Iff.rfl,
   rfl, rfl, Or.inl rfl, Or.inr rfl, rfl, rfl, rfl, rfl, trivial, trivial, trivial⟩

/-- Main satisfaction proof: `witnessState` satisfies every conjunct of `RespondeoBody`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_Q107_Q111_DeGubernatione.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, witness_disputatio_well_formed, ?_, ?_, ?_, ?_, ?_⟩
  · -- CoreQ107_LocutioAngelorum
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨rfl, rfl, trivial, trivial, trivial, trivial, trivial, trivial, trivial,
        id, trivial, trivial⟩
    · exact ⟨trivial, id, id, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩, trivial,
        id, trivial, trivial, id⟩
    · exact ⟨trivial, trivial, id, trivial, trivial, trivial, trivial⟩
    · exact ⟨trivial, id, id, id, trivial⟩
    · exact ⟨trivial, id, trivial, trivial⟩
  · -- CoreQ108_HierarchiaeEtOrdines
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨trivial, trivial, id, trivial, trivial, trivial, trivial, id, trivial⟩
    · exact ⟨trivial, trivial, trivial, trivial, id⟩
    · refine ⟨trivial, trivial, trivial, id, ?_, ⟨rfl, rfl⟩, trivial⟩
      intro h
      cases h.2
    · exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, id⟩
    · exact ⟨trivial, trivial, trivial, trivial, trivial, trivial,
        trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩
    · exact ⟨trivial, trivial, trivial, trivial, trivial⟩
    · exact ⟨trivial, trivial, trivial, trivial⟩
    · exact ⟨id, trivial, trivial, trivial, id⟩
  · -- CoreQ109_OrdoDaemonum
    refine ⟨?_, ?_, ?_, ?_⟩
    · refine ⟨fun h => h rfl, ?_, ?_, trivial, trivial, id⟩
      · intro h; cases h
      · intro h; cases h
    · exact ⟨trivial, trivial, id, trivial, trivial, id, trivial⟩
    · exact ⟨id, trivial, trivial, trivial⟩
    · exact ⟨rfl, rfl, rfl, rfl, trivial, trivial, trivial, id, trivial⟩
  · -- CoreQ110_ActioInCorpora
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩
    · exact ⟨id, trivial, trivial, trivial, id, trivial⟩
    · exact ⟨trivial, trivial, trivial, trivial, trivial, id⟩
    · refine ⟨trivial, rfl, ?_, ⟨rfl, rfl⟩, trivial, id, trivial, trivial⟩
      intro h; cases h
  · -- CoreQ111_ActioInHomines
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact ⟨rfl, trivial, trivial, trivial, trivial, trivial, trivial, id⟩
    · exact ⟨trivial, id, trivial, trivial, trivial, id, trivial⟩
    · exact ⟨trivial, trivial, id, trivial, id⟩
    · exact ⟨trivial, fun _ _ => ⟨trivial, trivial⟩, trivial, id, trivial⟩

end FormalSumma.Models.I_Q107_Q111_DeGubernationeModel
