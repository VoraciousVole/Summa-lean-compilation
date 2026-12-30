import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q107_Q111_DeGubernatione

/-!
@provenance st_id="I.q107.a2" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Imperium", "Natura", "Gratia", "Motus", "Virtus", "Possibile"]
@english_summary "Independent adversarial mutants (objections and historical counter-positions) for ST I, qq. 107-111 (I_Q107_Q111_DeGubernatione). Each mutant is proved strictly refuted by RespondeoBody and counterfeit-satisfiable by a concrete modified I_Q107_Q111_DeGubernationeState grounded in CanonicalUniverse (Ω₀)."
-/

namespace FormalSumma.Mutants.I_Q107_Q111_DeGubernationeMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q107_Q111_DeGubernatione
open FormalSumma.Adjudicated.I_Q107_Q111_DeGubernatione

/-- Local modal baseline for constructing counterfeit states without importing the Model module. -/
private def counterfeitOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Local baseline state grounded in `omega0Ontologia` used to construct counterfeit models. -/
private def baseCounterfeitState : I_Q107_Q111_DeGubernationeState where
  ip             := defaultIP
  U              := EntitasUniversi
  onto           := omega0Ontologia
  modalis        := counterfeitOrdoModalis
  deus           := .deusActusPurus
  angelusSup     := .angelusMichael
  angelusInf     := .angelusMichael
  daemon         := .angelusMichael
  homo           := .homo petrusViator
  statusAngeli   := .comprehensorBeatus
  statusDaemonis := .damnatus

  locutioUtIlluminatioQual :=
    ⟨fun _ => False,
     fun r x => x = .angelusMichael ∧
       (r = .locutioTantumExVoluntateCreata ∨ r = .illuminatioExPrimaVeritate)⟩
  aequalitasOrdinisQual :=
    ⟨fun _ => False,
     fun r x => x = .angelusMichael ∧ r = .secundumCommunemSimilitudinem⟩
  miraculumQual :=
    ⟨fun x => x = .deusActusPurus,
     fun r x => x = .angelusMichael ∧ r = .quoadNosIgnorataVirtute⟩

  hasDisputatioEdge            := fun a e => e ∈ (disputatioOf a).edges
  hasDirectRespNode            := fun a n => n ∈ (disputatioOf a).directResp
  disputatioCounts             := fun a => ((disputatioOf a).numObj, (disputatioOf a).numSc, (disputatioOf a).numRes)
  graph_I_q107_a2              := disputatioOf .I_q107_a2
  target_q107_a2               := disputatioTarget_I_q107_a2
  directResp_q107_a2_satisfies := fun _ => True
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

/-! ## Mutant 1 (`OBJ_I_q107_a2_AllSpeechIsEnlightenment`): Objection Mutant Against `I.q107.a2` -/

/--
@provenance st_id="I.q107.a2" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
Objection position collapsing angelic speech into enlightenment simpliciter and treating created will as the rule of truth.
-/
def OBJ_I_q107_a2_AllSpeechIsEnlightenment (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.omnisLocutioEstIlluminatio ∧
  M.voluntasCreataEstRegulaVeritatis ∧
  M.locutioUtIlluminatioQual.simpliciter M.angelusInf

theorem OBJ_I_q107_a2_AllSpeechIsEnlightenment_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q107_Q111_DeGubernatione.RespondeoBody M →
      ¬ OBJ_I_q107_a2_AllSpeechIsEnlightenment M := by
  intro M hB hMut
  exact (thm_I_q107_a2 M hB).2.1 hMut.1

theorem OBJ_I_q107_a2_AllSpeechIsEnlightenment_counterfeit_sat :
    ∃ M_counter, OBJ_I_q107_a2_AllSpeechIsEnlightenment M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q107_Q111_DeGubernatione.RespondeoBody M_counter := by
  let M_counter : I_Q107_Q111_DeGubernationeState :=
    { baseCounterfeitState with
      omnisLocutioEstIlluminatio := True
      voluntasCreataEstRegulaVeritatis := True
      locutioUtIlluminatioQual :=
        ⟨fun _ => True, fun _ _ => True⟩ }
  refine ⟨M_counter, ⟨trivial, trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_I_q107_a2 M_counter hB).2.1 trivial

/-! ## Mutant 2 (`MUT_I_q108_a8_MenAssumeOrderByNature`): Counter-Position Against `I.q108.a8` -/

/--
@provenance st_id="I.q108.a8" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
Counter-position asserting that humans are assumed into angelic orders according to nature rather than grace, and that wicked human souls convert into demons.
-/
def MUT_I_q108_a8_MenAssumeOrderByNature (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.hominesAssumunturAdOrdinesSecundumNat ∧
  M.animaeMalorumConvertunturInDaemones

theorem MUT_I_q108_a8_MenAssumeOrderByNature_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q107_Q111_DeGubernatione.RespondeoBody M →
      ¬ MUT_I_q108_a8_MenAssumeOrderByNature M := by
  intro M hB hMut
  exact (thm_I_q108_a8 M hB).1 hMut.1

theorem MUT_I_q108_a8_MenAssumeOrderByNature_counterfeit_sat :
    ∃ M_counter, MUT_I_q108_a8_MenAssumeOrderByNature M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q107_Q111_DeGubernatione.RespondeoBody M_counter := by
  let M_counter : I_Q107_Q111_DeGubernationeState :=
    { baseCounterfeitState with
      hominesAssumunturAdOrdinesSecundumNat := True
      animaeMalorumConvertunturInDaemones := True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_I_q108_a8 M_counter hB).1 trivial

/-! ## Mutant 3 (`OBJ_I_q109_a3_DemonsEnlightenEachOther`): Objection Mutant Against `I.q109.a3` -/

/--
@provenance st_id="I.q109.a3" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
Objection position asserting that fallen demons properly enlighten one another and remain in angelic orders according to consummate glory.
-/
def OBJ_I_q109_a3_DemonsEnlightenEachOther (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.illuminatioInDaemonibusProprie ∧
  M.daemonesInOrdinibusStatus .secundumGloriamConsummatae

theorem OBJ_I_q109_a3_DemonsEnlightenEachOther_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q107_Q111_DeGubernatione.RespondeoBody M →
      ¬ OBJ_I_q109_a3_DemonsEnlightenEachOther M := by
  intro M hB hMut
  exact (thm_I_q109_a3 M hB).1 hMut.1

theorem OBJ_I_q109_a3_DemonsEnlightenEachOther_counterfeit_sat :
    ∃ M_counter, OBJ_I_q109_a3_DemonsEnlightenEachOther M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q107_Q111_DeGubernatione.RespondeoBody M_counter := by
  let M_counter : I_Q107_Q111_DeGubernationeState :=
    { baseCounterfeitState with
      illuminatioInDaemonibusProprie := True
      daemonesInOrdinibusStatus := fun _ => True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_I_q109_a3 M_counter hB).1 trivial

/-! ## Mutant 4 (`MUT_I_q110_a2_AvicennaMatterObeysAngels`): Historical Counter-Position Against `I.q110.a2` -/

/--
@provenance st_id="I.q110.a2" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
Avicennian / Platonic counter-position asserting that corporeal matter obeys an angel's bare command (ad nutum) and receives substantial forms immediately from an angel.
-/
def MUT_I_q110_a2_AvicennaMatterObeysAngels (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.materiaCorporalisObeditAngelisAdNutum ∧
  M.informatioMateriaeImmediateAbAngelo

theorem MUT_I_q110_a2_AvicennaMatterObeysAngels_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q107_Q111_DeGubernatione.RespondeoBody M →
      ¬ MUT_I_q110_a2_AvicennaMatterObeysAngels M := by
  intro M hB hMut
  exact (thm_I_q110_a2 M hB).1 hMut.1

theorem MUT_I_q110_a2_AvicennaMatterObeysAngels_counterfeit_sat :
    ∃ M_counter, MUT_I_q110_a2_AvicennaMatterObeysAngels M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q107_Q111_DeGubernatione.RespondeoBody M_counter := by
  let M_counter : I_Q107_Q111_DeGubernationeState :=
    { baseCounterfeitState with
      materiaCorporalisObeditAngelisAdNutum := True
      informatioMateriaeImmediateAbAngelo := True }
  refine ⟨M_counter, ⟨trivial, trivial⟩, ?_⟩
  intro hB
  exact (thm_I_q110_a2 M_counter hB).1 trivial

/-! ## Mutant 5 (`OBJ_I_q111_a2_AngelsForceHumanWill`): Objection Mutant Against `I.q111.a2` -/

/--
@provenance st_id="I.q111.a2" locus="objectio" authorship=ADVERSARIAL_VERIFIER register=S1_METAPHYSICS
Objection position claiming an angel changes the human will from within and necessitates choice, removing the will's freedom.
-/
def OBJ_I_q111_a2_AngelsForceHumanWill (M : I_Q107_Q111_DeGubernationeState) : Prop :=
  M.angelusImmutatVoluntatemAbInteriori ∧
  M.voluntasNecessitaturAbAngelo ∧
  ¬ M.voluntasSemperRemanetLibera

theorem OBJ_I_q111_a2_AngelsForceHumanWill_refuted :
    ∀ M, FormalSumma.Adjudicated.I_Q107_Q111_DeGubernatione.RespondeoBody M →
      ¬ OBJ_I_q111_a2_AngelsForceHumanWill M := by
  intro M hB hMut
  exact (thm_I_q111_a2 M hB).2.1 hMut.1

theorem OBJ_I_q111_a2_AngelsForceHumanWill_counterfeit_sat :
    ∃ M_counter, OBJ_I_q111_a2_AngelsForceHumanWill M_counter ∧
      ¬ FormalSumma.Adjudicated.I_Q107_Q111_DeGubernatione.RespondeoBody M_counter := by
  let M_counter : I_Q107_Q111_DeGubernationeState :=
    { baseCounterfeitState with
      angelusImmutatVoluntatemAbInteriori := True
      voluntasNecessitaturAbAngelo := True
      voluntasSemperRemanetLibera := False }
  refine ⟨M_counter, ⟨trivial, trivial, id⟩, ?_⟩
  intro hB
  exact (thm_I_q111_a2 M_counter hB).2.1 trivial

end FormalSumma.Mutants.I_Q107_Q111_DeGubernationeMutants
