import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q23_Q26_DeDeoUno

/-!
@provenance st_id="I.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Praedestinatio", "Providentia", "Electio", "Reprobatio", "LiberVitae", "Gratia", "PeccatumMortale", "PotentiaActiva", "Omnipotentia", "Possibile", "Essentia", "EssentiaDivina", "Esse", "Ens", "Beatitudo", "Ratio", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "IdemRe", "DifferensRatione", "Iustitia", "Natura"]
@english_summary "Adjudicated Stage 1b formalization of Summa Theologiae Prima Pars, Questions 23-26 (21 articles): Predestination, the Book of Life, Divine Power and Omnipotence, and Divine Beatitude. Imports Kernel interfaces and explicit ImplicitPremisesI_Q23_Q26_DeDeoUno (IP-0231..IP-0235) with zero unstated bridge hypotheses and explicit non-bijective Disputatio representation for I.q24.a1 and I.q24.a2."
-/

namespace FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q23_Q26_DeDeoUno

/-! ## Auxiliary Structural & Disputatio Types -/

/-- Canonical identifiers for all 21 articles in cluster `I_Q23_Q26_DeDeoUno`. -/
inductive ArticulusCluster where
  | I_q23_a1 | I_q23_a2 | I_q23_a3 | I_q23_a4 | I_q23_a5 | I_q23_a6 | I_q23_a7 | I_q23_a8
  | I_q24_a1 | I_q24_a2 | I_q24_a3
  | I_q25_a1 | I_q25_a2 | I_q25_a3 | I_q25_a4 | I_q25_a5 | I_q25_a6
  | I_q26_a1 | I_q26_a2 | I_q26_a3 | I_q26_a4
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance string. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q23_a1 => ⟨"I.q23.a1"⟩
  | .I_q23_a2 => ⟨"I.q23.a2"⟩
  | .I_q23_a3 => ⟨"I.q23.a3"⟩
  | .I_q23_a4 => ⟨"I.q23.a4"⟩
  | .I_q23_a5 => ⟨"I.q23.a5"⟩
  | .I_q23_a6 => ⟨"I.q23.a6"⟩
  | .I_q23_a7 => ⟨"I.q23.a7"⟩
  | .I_q23_a8 => ⟨"I.q23.a8"⟩
  | .I_q24_a1 => ⟨"I.q24.a1"⟩
  | .I_q24_a2 => ⟨"I.q24.a2"⟩
  | .I_q24_a3 => ⟨"I.q24.a3"⟩
  | .I_q25_a1 => ⟨"I.q25.a1"⟩
  | .I_q25_a2 => ⟨"I.q25.a2"⟩
  | .I_q25_a3 => ⟨"I.q25.a3"⟩
  | .I_q25_a4 => ⟨"I.q25.a4"⟩
  | .I_q25_a5 => ⟨"I.q25.a5"⟩
  | .I_q25_a6 => ⟨"I.q25.a6"⟩
  | .I_q26_a1 => ⟨"I.q26.a1"⟩
  | .I_q26_a2 => ⟨"I.q26.a2"⟩
  | .I_q26_a3 => ⟨"I.q26.a3"⟩
  | .I_q26_a4 => ⟨"I.q26.a4"⟩

/-- Objection tags up to the maximum objection count in this cluster (4 in `I.q23.a1`, `a2`, `I.q25.a1`, `a3`, `a6`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad quartum`) up to the maximum reply count in this cluster. -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4
  deriving DecidableEq, Repr

/-- Sed contra tag (`SC_1` across all 21 articles; targeted directly by `RES_3` in `I.q24.a1`). -/
inductive SedContraTag where
  | sc1
  deriving DecidableEq, Repr

/-- Target of a reply node in the many-to-many *Disputatio* graph (`OBJ_*` or `SC_*`). -/
inductive DisputatioTarget where
  | obj : ObjectionTag → DisputatioTarget
  | sc  : SedContraTag → DisputatioTarget
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster *Disputatio* map. -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  | directRespondeo
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for ordination to eternal life (`I.q24.a3`). -/
inductive RespectusOrdinisVitae where
  | secundumGratiamPraesentem
  | secundumOpinionemHominum
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for the goodness of created things (`I.q25.a6`). -/
inductive RespectusBonitatis where
  | bonitasEssentialis
  | bonitasAccidentalis
  deriving DecidableEq, Repr

/-- Pure data record describing the many-to-many *Disputatio* structure of one article. -/
structure DisputatioSignature where
  articulus      : ArticulusCluster
  objectionCount : Nat
  sedContraCount : Nat
  replyCount     : Nat
  bijective      : Bool
  directRespObjs : List ObjectionTag
  replyMappings  : List (ReplyTag × DisputatioTarget × ResolutionMode)
  deriving DecidableEq, Repr

/-- Exact packet-grounded *Disputatio* signature for each of the 21 articles in `I_Q23_Q26_DeDeoUno`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q23_a1 => ⟨.I_q23_a1, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise), (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q23_a2 => ⟨.I_q23_a2, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .distinguishedSecundumQuid), (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q23_a3 => ⟨.I_q23_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q23_a4 => ⟨.I_q23_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q23_a5 => ⟨.I_q23_a5, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q23_a6 => ⟨.I_q23_a6, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q23_a7 => ⟨.I_q23_a7, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q23_a8 => ⟨.I_q23_a8, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q24_a1 => ⟨.I_q24_a1, 3, 1, 3, false, [.obj2],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid),
       (.res2, .obj .obj3, .refutedPremise),
       (.res3, .sc .sc1, .qualifiedSedContra)]⟩
  | .I_q24_a2 => ⟨.I_q24_a2, 3, 1, 2, false, [.obj2],
      [(.res1, .obj .obj1, .refutedPremise),
       (.res2, .obj .obj3, .distinguishedSecundumQuid)]⟩
  | .I_q24_a3 => ⟨.I_q24_a3, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q25_a1 => ⟨.I_q25_a1, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .distinguishedSecundumQuid), (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q25_a2 => ⟨.I_q25_a2, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q25_a3 => ⟨.I_q25_a3, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise), (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q25_a4 => ⟨.I_q25_a4, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q25_a5 => ⟨.I_q25_a5, 3, 1, 3, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .distinguishedSecundumQuid),
       (.res3, .obj .obj3, .refutedPremise)]⟩
  | .I_q25_a6 => ⟨.I_q25_a6, 4, 1, 4, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .refutedPremise),
       (.res3, .obj .obj3, .refutedPremise), (.res4, .obj .obj4, .refutedPremise)]⟩
  | .I_q26_a1 => ⟨.I_q26_a1, 2, 1, 2, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .distinguishedSecundumQuid)]⟩
  | .I_q26_a2 => ⟨.I_q26_a2, 2, 1, 2, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .distinguishedSecundumQuid)]⟩
  | .I_q26_a3 => ⟨.I_q26_a3, 2, 1, 2, true, [],
      [(.res1, .obj .obj1, .distinguishedSecundumQuid), (.res2, .obj .obj2, .distinguishedSecundumQuid)]⟩
  | .I_q26_a4 => ⟨.I_q26_a4, 2, 1, 2, true, [],
      [(.res1, .obj .obj1, .refutedPremise), (.res2, .obj .obj2, .refutedPremise)]⟩

/-! ## Canonical Carrier State (`I_Q23_Q26_DeDeoUnoState`) -/

/--
@provenance st_id="I.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Praedestinatio", "Providentia", "Electio", "Reprobatio", "LiberVitae", "PotentiaActiva", "Omnipotentia", "Possibile", "Beatitudo", "EssentiaDivina", "Esse"]
@english_summary "Open canonical state record for ST I, qq. 23-26 (21 articles). All substantive Thomistic claims are intentionally deferred to RespondeoBody so adversarial verifiers can instantiate Ω₀ directly and construct counterfeit-satisfiable OBJ-*/MUT-* mutants."
-/
structure I_Q23_Q26_DeDeoUnoState where
  -- Explicit isolated bridge assumptions (`IP-0231`..`IP-0235`)
  ip                                       : ImplicitPremisesI_Q23_Q26_DeDeoUno
  -- Core Kernel backbones
  U                                        : Type
  ontologia                                : OntologiaPrima U
  ordoModalis                              : OrdoModalis
  deus                                     : U
  electusPraedestinatus                    : U
  iustusExSolaGratia                       : U
  distinctioInDeo                          : DistinctioReEtRatione Ratio
  ordinatioAdVitamAeternam                 : QualifiedPred U RespectusOrdinisVitae
  bonitasCreaturae                         : QualifiedPred U RespectusBonitatis
  -- Many-to-many *Disputatio* interface
  hasObjection                             : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                             : ArticulusCluster → SedContraTag → Prop
  hasReply                                 : ArticulusCluster → ReplyTag → Prop
  replyResolves                            : ArticulusCluster → ReplyTag → DisputatioTarget → ResolutionMode → Prop
  directRespondeoResolves                  : ArticulusCluster → ObjectionTag → Prop
  -- Question 23: De praedestinatione (aa. 1-8)
  praedestinatioDeoConveniens              : Prop
  omniaProvidentiaeSubiacent               : Prop
  finisDuplexCreaturae                     : Prop
  vitaAeternaExceditNaturam                : Prop
  rationalisCreaturaTransmittitur          : Prop
  praedestinatioRatioTransmissionis        : Prop
  praedestinatioParsProvidentiae           : Prop
  praedestinatioEtiamAngelorum             : Prop
  praedestinatioPonitAliquidInPraedest     : Prop
  praedestinatioInPraedestinanteTantum     : Prop
  praedestinatioActioImmanens              : Prop
  executioPassiveInPraedestinatis          : Prop
  deusAliquosReprobat                      : Prop
  reprobatioParsProvidentiae               : Prop
  reprobatioNonSolaPraescientia            : Prop
  reprobatioPermittitCulpamEtInfertPoenam  : Prop
  reprobatioEstCausaCulpae                 : Prop
  reprobatioCausaDerelictionisEtPoenae     : Prop
  reprobatioImponitNecessitatemAbsolutam   : Prop
  praedestinatioPraesupponitElectionem     : Prop
  electioPraesupponitDilectionem           : Prop
  voluntasDeiCausatBonumInRe               : Prop
  inNobisElectioPraeceditDilectionem       : Prop
  omnesPraedestinatiElectiEtDilecti       : Prop
  voluntasAntecedensSalvatOmnes            : Prop
  meritaCausaActusPraedestinantis          : Prop
  effectusInCommuniHabetCausamExNobis      : Prop
  preparatioAdGratiamSubPraedestinatione   : Prop
  causaPrimaEtSecundaNonDividuntEffectum   : Prop
  inParticulariUnusEffectusRatioAlterius   : Prop
  ratioPraedestinationisDivinaBonitas      : Prop
  praedestinatioInfallibilisEtCerta        : Prop
  praedestinatioImponitNecessitatem        : Prop
  praedestinatioTollitLiberumArbitrium     : Prop
  praedestinatioContingenterPerProximas    : Prop
  numerusPraedestinatorumCertusFormaliter  : Prop
  numerusPraedestinatorumCertusMaterialiter : Prop
  numerusCertusPerPraefinitionem           : Prop
  numerusCertusExSolaCognitione            : Prop
  numerusNecAugeriNecMinui                 : Prop
  numerusPraesentisIustitiaeMutabilis      : Prop
  soliDeoCognitusNumerusElectorum          : Prop
  praedestinatioIuvaturInPraeordinatione   : Prop
  praedestinatioIuvaturInEffectu           : Prop
  providentiaSubtrahitCausasSecundas       : Prop
  precesOrdinationeSubditae                : Prop
  -- Question 24: De libro vitae (aa. 1-3)
  liberVitaeMetaphoriceInDeo               : Prop
  liberVitaeConscriptioPraedestinatorum    : Prop
  liberVitaeImportatNotitiamPraedest       : Prop
  daturLiberMortisOppositus                : Prop
  liberVitaeProprieRespicitVitamGloriae    : Prop
  liberVitaeRespicitVitamNaturae           : Prop
  liberVitaeRespicitVitamDivinamNaturalem  : Prop
  vitaGratiaeOrdinaturAdGloriam            : Prop
  liberVitaeSimpliciterProSolaGratia       : Prop
  deletioNonSolumSecundumOpinionem         : Prop
  praedestinatusDeleaturDeLibroVitae       : Prop
  ordinatusExSolaGratiaDeleatur            : Prop
  peccatumMortaleTollitGratiam             : Prop
  mutabilitasInDeiPraescientia             : Prop
  mutabilitasExParteReiScitae              : Prop
  -- Question 25: De potentia Dei (aa. 1-6)
  potentiaActivaSummeInDeo                 : Prop
  potentiaActivaFundaturInActu             : Prop
  potentiaPrincipiumEffectusInDeo          : Prop
  esseDeiInfinitumNonReceptum              : Prop
  potentiaDeiInfinita                      : Prop
  infinitasMaterialisInDeo                 : Prop
  deusAgensNonUnivocum                     : Prop
  deusOmnipotens                           : Prop
  possibileAbsoluteSubditurOmnipotentiae   : Prop
  omnipotentiaRestrictaAdPossibileCreatum  : Prop
  definitioCircularisOmnipotentiae         : Prop
  nonContradictoriumEstPossibileAbsolute   : Prop
  contradictoriumSubditurOmnipotentiae     : Prop
  defectusPotentiaeDivinaeInContradict     : Prop
  deusPotestPeccare                        : Prop
  deusPotestFacerePraeteritumNonFuisse     : Prop
  praeteritumNonFuisseImplicatContradict   : Prop
  resuscitareMortuumPossibileDivinitus     : Prop
  deusAgitExNecessitateNaturae             : Prop
  sapientiaDivinaLimitataAdHuncOrdinem     : Prop
  bonitasDivinaExceditCreaturas            : Prop
  deusSimpliciterPotestAliaFacere          : Prop
  potestDePotentiaAbsolutaAlia             : Prop
  potestDePotentiaOrdinataContraOrdinem    : Prop
  potestFacereIdemMeliusEssentialiter      : Prop
  potestFacereIdemMeliusAccidentaliter     : Prop
  potestFacereAliudMeliusSimpliciter       : Prop
  potestAgereExMaioriSapientia             : Prop
  -- Question 26: De beatitudine Dei (aa. 1-4)
  beatitudoMaximeDeoCompetit               : Prop
  beatitudoBonumPerfectumIntellectualis    : Prop
  deusPerfectusEtIntelligens               : Prop
  beatitudoDeiPerCompositionem             : Prop
  praemiumAcciditBeatitudini               : Prop
  intelligereEstPerfectissimaOperatio      : Prop
  beatitudoDeoSecundumIntellectum          : Prop
  beatitudoSecundumRationemEssentiae       : Prop
  beatitudoInIntellectuPriorVoluntate      : Prop
  deusSolusBeatitudoUtObiectum             : Prop
  beatitudoInCreaturisQuidCreatumUtActus   : Prop
  beatitudoInDeoIncreataEtiamUtActus       : Prop
  finisCuiusDeusEtFinisQuoCreatura         : Prop
  omnisBeatitudoDesiderabilisInDeo         : Prop
  contemplatioSuiEtOmniumInDeo             : Prop
  gubernatioTotiusUniversiInDeo            : Prop
  praeexistuntBonaBoethianaEminenter       : Prop
  falsitasBeatitudinisInDeo                : Prop
  bonaCorporaliaInDeoSpiritualiter         : Prop

/-! ## Modular Core Components of `RespondeoBody` -/

/-- All five explicit bridge premises (`IP-0231`..`IP-0235`) are engaged in `M.ip`. -/
def ImplicitPremisesActive (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.ip.ip_0231_supernatural_end_transmission_and_providence ∧
  M.ip.ip_0232_prima_causa_non_divisa_et_numerus_partium ∧
  M.ip.ip_0233_liber_vitae_duplici_ordinatione_mutabilitas_rei ∧
  M.ip.ip_0234_actu_potentia_et_possibile_absolutum ∧
  M.ip.ip_0235_beatitudo_intellectualis_et_finis_duplex

/-- Many-to-many *Disputatio* well-formedness matching the packet across all 21 articles,
    including explicit non-bijective resolution for `I.q24.a1` (`RES_3 -> SC_1`, `DirectResp:OBJ_2`)
    and `I.q24.a2` (2 replies for 3 objections, `DirectResp:OBJ_2`). -/
def DisputatioWellFormed (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  (∀ a o, M.hasObjection a o →
    (∃ r m, M.hasReply a r ∧ M.replyResolves a r (.obj o) m) ∨
    M.directRespondeoResolves a o) ∧
  (∀ a r t m, M.replyResolves a r t m → (r, t, m) ∈ (disputatioOf a).replyMappings) ∧
  (∀ a o, M.directRespondeoResolves a o → o ∈ (disputatioOf a).directRespObjs) ∧
  -- Explicit non-bijective Disputatio structure for I.q24.a1
  (M.hasObjection .I_q24_a1 .obj1 ∧
   M.hasObjection .I_q24_a1 .obj2 ∧
   M.hasObjection .I_q24_a1 .obj3 ∧
   M.hasSedContra .I_q24_a1 .sc1 ∧
   M.hasReply .I_q24_a1 .res1 ∧
   M.hasReply .I_q24_a1 .res2 ∧
   M.hasReply .I_q24_a1 .res3 ∧
   ¬ M.hasReply .I_q24_a1 .res4 ∧
   M.replyResolves .I_q24_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q24_a1 .res2 (.obj .obj3) .refutedPremise ∧
   M.replyResolves .I_q24_a1 .res3 (.sc .sc1) .qualifiedSedContra ∧
   M.directRespondeoResolves .I_q24_a1 .obj2) ∧
  -- Explicit non-bijective Disputatio structure for I.q24.a2
  (M.hasObjection .I_q24_a2 .obj1 ∧
   M.hasObjection .I_q24_a2 .obj2 ∧
   M.hasObjection .I_q24_a2 .obj3 ∧
   M.hasSedContra .I_q24_a2 .sc1 ∧
   M.hasReply .I_q24_a2 .res1 ∧
   M.hasReply .I_q24_a2 .res2 ∧
   ¬ M.hasReply .I_q24_a2 .res3 ∧
   ¬ M.hasReply .I_q24_a2 .res4 ∧
   M.replyResolves .I_q24_a2 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q24_a2 .res2 (.obj .obj3) .distinguishedSecundumQuid ∧
   M.directRespondeoResolves .I_q24_a2 .obj2) ∧
  -- Remaining 19 bijective articles (Q23, Q24.a3, Q25, Q26)
  (M.replyResolves .I_q23_a1 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q23_a1 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolves .I_q23_a1 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolves .I_q23_a1 .res4 (.obj .obj4) .refutedPremise ∧
   M.replyResolves .I_q23_a2 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q23_a2 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q23_a2 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q23_a2 .res4 (.obj .obj4) .refutedPremise ∧
   M.replyResolves .I_q23_a3 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q23_a3 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolves .I_q23_a3 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolves .I_q23_a4 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q23_a4 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolves .I_q23_a4 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q23_a5 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q23_a5 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolves .I_q23_a5 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolves .I_q23_a6 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q23_a6 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolves .I_q23_a6 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q23_a7 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q23_a7 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolves .I_q23_a7 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolves .I_q23_a8 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q23_a8 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q23_a8 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolves .I_q24_a3 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q24_a3 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolves .I_q24_a3 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolves .I_q25_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q25_a1 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolves .I_q25_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q25_a1 .res4 (.obj .obj4) .refutedPremise ∧
   M.replyResolves .I_q25_a2 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q25_a2 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolves .I_q25_a2 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolves .I_q25_a3 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q25_a3 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolves .I_q25_a3 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolves .I_q25_a3 .res4 (.obj .obj4) .refutedPremise ∧
   M.replyResolves .I_q25_a4 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q25_a4 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolves .I_q25_a4 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolves .I_q25_a5 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q25_a5 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q25_a5 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolves .I_q25_a6 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q25_a6 .res2 (.obj .obj2) .refutedPremise ∧
   M.replyResolves .I_q25_a6 .res3 (.obj .obj3) .refutedPremise ∧
   M.replyResolves .I_q25_a6 .res4 (.obj .obj4) .refutedPremise ∧
   M.replyResolves .I_q26_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q26_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q26_a2 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q26_a2 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q26_a3 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q26_a3 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
   M.replyResolves .I_q26_a4 .res1 (.obj .obj1) .refutedPremise ∧
   M.replyResolves .I_q26_a4 .res2 (.obj .obj2) .refutedPremise)

/-! ### Per-Article Core Doctrinal Theses (Questions 23–26) -/

/-- Doctrinal theses of `I.q23.a1`: Fittingness of predestination as part of providence. -/
def Thesis_I_q23_a1 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.ordoModalis.conveniens M.praedestinatioDeoConveniens ∧
  M.praedestinatioDeoConveniens ∧
  M.omniaProvidentiaeSubiacent ∧
  M.finisDuplexCreaturae ∧
  M.vitaAeternaExceditNaturam ∧
  M.rationalisCreaturaTransmittitur ∧
  M.praedestinatioRatioTransmissionis ∧
  M.praedestinatioParsProvidentiae ∧
  M.praedestinatioEtiamAngelorum

/-- Doctrinal theses of `I.q23.a2`: Predestination exists only in the predestinator, not in the predestined. -/
def Thesis_I_q23_a2 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  ¬ M.praedestinatioPonitAliquidInPraedest ∧
  M.praedestinatioInPraedestinanteTantum ∧
  M.praedestinatioActioImmanens ∧
  M.executioPassiveInPraedestinatis

/-- Doctrinal theses of `I.q23.a3`: Reprobation permits sin and ordains punishment without causing guilt. -/
def Thesis_I_q23_a3 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.deusAliquosReprobat ∧
  M.reprobatioParsProvidentiae ∧
  M.reprobatioNonSolaPraescientia ∧
  M.reprobatioPermittitCulpamEtInfertPoenam ∧
  ¬ M.reprobatioEstCausaCulpae ∧
  M.reprobatioCausaDerelictionisEtPoenae ∧
  ¬ M.reprobatioImponitNecessitatemAbsolutam

/-- Doctrinal theses of `I.q23.a4`: Predestination presupposes election and love; God's love causes good. -/
def Thesis_I_q23_a4 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.praedestinatioPraesupponitElectionem ∧
  M.electioPraesupponitDilectionem ∧
  M.voluntasDeiCausatBonumInRe ∧
  M.inNobisElectioPraeceditDilectionem ∧
  M.omnesPraedestinatiElectiEtDilecti ∧
  M.voluntasAntecedensSalvatOmnes

/-- Doctrinal theses of `I.q23.a5`: Foreknowledge of merits is never the cause of predestination as a whole. -/
def Thesis_I_q23_a5 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  ¬ M.meritaCausaActusPraedestinantis ∧
  ¬ M.effectusInCommuniHabetCausamExNobis ∧
  M.preparatioAdGratiamSubPraedestinatione ∧
  M.causaPrimaEtSecundaNonDividuntEffectum ∧
  M.inParticulariUnusEffectusRatioAlterius ∧
  M.ratioPraedestinationisDivinaBonitas

/-- Doctrinal theses of `I.q23.a6`: Predestination is certain and infallible without destroying free will. -/
def Thesis_I_q23_a6 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.praedestinatioInfallibilisEtCerta ∧
  ¬ M.praedestinatioImponitNecessitatem ∧
  ¬ M.praedestinatioTollitLiberumArbitrium ∧
  M.praedestinatioContingenterPerProximas ∧
  M.ordoModalis.necessariumExSuppositione M.praedestinatioInfallibilisEtCerta ∧
  ¬ M.ordoModalis.necessariumAbsolute M.praedestinatioInfallibilisEtCerta

/-- Doctrinal theses of `I.q23.a7`: The number of the predestined is formally and materially certain. -/
def Thesis_I_q23_a7 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.numerusPraedestinatorumCertusFormaliter ∧
  M.numerusPraedestinatorumCertusMaterialiter ∧
  M.numerusCertusPerPraefinitionem ∧
  ¬ M.numerusCertusExSolaCognitione ∧
  M.numerusNecAugeriNecMinui ∧
  M.numerusPraesentisIustitiaeMutabilis ∧
  M.soliDeoCognitusNumerusElectorum

/-- Doctrinal theses of `I.q23.a8`: Prayers further predestination in its temporal execution via secondary causes. -/
def Thesis_I_q23_a8 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  ¬ M.praedestinatioIuvaturInPraeordinatione ∧
  M.praedestinatioIuvaturInEffectu ∧
  ¬ M.providentiaSubtrahitCausasSecundas ∧
  M.precesOrdinationeSubditae

/-- Doctrinal theses of `I.q24.a1`: The book of life is the metaphorical conscription/knowledge of predestination. -/
def Thesis_I_q24_a1 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.liberVitaeMetaphoriceInDeo ∧
  M.liberVitaeConscriptioPraedestinatorum ∧
  M.liberVitaeImportatNotitiamPraedest ∧
  ¬ M.daturLiberMortisOppositus

/-- Doctrinal theses of `I.q24.a2`: Strictly speaking, the book of life regards the supernatural life of glory. -/
def Thesis_I_q24_a2 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.liberVitaeProprieRespicitVitamGloriae ∧
  ¬ M.liberVitaeRespicitVitamNaturae ∧
  ¬ M.liberVitaeRespicitVitamDivinamNaturalem ∧
  M.vitaGratiaeOrdinaturAdGloriam ∧
  ¬ M.liberVitaeSimpliciterProSolaGratia

/-- Doctrinal theses of `I.q24.a3`: Blotting out occurs secundum quid (loss of grace), never simpliciter or in God. -/
def Thesis_I_q24_a3 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.deletioNonSolumSecundumOpinionem ∧
  M.ontologia.gradus M.electusPraedestinatus = GradusEntis.substantiaCompositaRationalis ∧
  M.ontologia.gradus M.iustusExSolaGratia = GradusEntis.substantiaCompositaRationalis ∧
  M.ordinatioAdVitamAeternam.simpliciter M.electusPraedestinatus ∧
  ¬ M.ordinatioAdVitamAeternam.simpliciter M.iustusExSolaGratia ∧
  M.ordinatioAdVitamAeternam.secundumQuid .secundumGratiamPraesentem M.iustusExSolaGratia ∧
  ¬ M.praedestinatusDeleaturDeLibroVitae ∧
  M.ordinatusExSolaGratiaDeleatur ∧
  M.peccatumMortaleTollitGratiam ∧
  ¬ M.mutabilitasInDeiPraescientia ∧
  M.mutabilitasExParteReiScitae

/-- Doctrinal theses of `I.q25.a1`: Active power exists supremely in God as ActusPurus; passive power does not. -/
def Thesis_I_q25_a1 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.potentiaActivaSummeInDeo ∧
  M.potentiaActivaFundaturInActu ∧
  M.potentiaPrincipiumEffectusInDeo ∧
  M.distinctioInDeo.idemRe ⟨"potentia"⟩ ⟨"essentia"⟩ ∧
  M.distinctioInDeo.differensRatione ⟨"potentia"⟩ ⟨"essentia"⟩

/-- Doctrinal theses of `I.q25.a2`: God's active power is infinite because His unreceived esse is infinite. -/
def Thesis_I_q25_a2 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.esseDeiInfinitumNonReceptum ∧
  M.potentiaDeiInfinita ∧
  ¬ M.infinitasMaterialisInDeo ∧
  M.deusAgensNonUnivocum

/-- Doctrinal theses of `I.q25.a3`: God is omnipotent over all absolutely possible (non-contradictory) things. -/
def Thesis_I_q25_a3 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.deusOmnipotens ∧
  M.possibileAbsoluteSubditurOmnipotentiae ∧
  ¬ M.omnipotentiaRestrictaAdPossibileCreatum ∧
  ¬ M.definitioCircularisOmnipotentiae ∧
  M.nonContradictoriumEstPossibileAbsolute ∧
  ¬ M.contradictoriumSubditurOmnipotentiae ∧
  ¬ M.defectusPotentiaeDivinaeInContradict ∧
  ¬ M.deusPotestPeccare

/-- Doctrinal theses of `I.q25.a4`: God cannot make the past not to have been, since it implies contradiction. -/
def Thesis_I_q25_a4 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  ¬ M.deusPotestFacerePraeteritumNonFuisse ∧
  M.praeteritumNonFuisseImplicatContradict ∧
  M.resuscitareMortuumPossibileDivinitus

/-- Doctrinal theses of `I.q25.a5`: God can do other things than He does (potentia absoluta vs. ordinata). -/
def Thesis_I_q25_a5 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  ¬ M.deusAgitExNecessitateNaturae ∧
  ¬ M.sapientiaDivinaLimitataAdHuncOrdinem ∧
  M.bonitasDivinaExceditCreaturas ∧
  M.deusSimpliciterPotestAliaFacere ∧
  M.potestDePotentiaAbsolutaAlia ∧
  ¬ M.potestDePotentiaOrdinataContraOrdinem

/-- Doctrinal theses of `I.q25.a6`: God can make another better thing, and the same thing accidentally better. -/
def Thesis_I_q25_a6 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  ¬ M.potestFacereIdemMeliusEssentialiter ∧
  M.potestFacereIdemMeliusAccidentaliter ∧
  M.potestFacereAliudMeliusSimpliciter ∧
  ¬ M.potestAgereExMaioriSapientia ∧
  ¬ M.bonitasCreaturae.simpliciter M.electusPraedestinatus ∧
  M.bonitasCreaturae.secundumQuid .bonitasAccidentalis M.electusPraedestinatus

/-- Doctrinal theses of `I.q26.a1`: Beatitude belongs supremely to God as the perfect intelligent nature. -/
def Thesis_I_q26_a1 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.beatitudoMaximeDeoCompetit ∧
  M.beatitudoBonumPerfectumIntellectualis ∧
  M.deusPerfectusEtIntelligens ∧
  ¬ M.beatitudoDeiPerCompositionem ∧
  M.praemiumAcciditBeatitudini

/-- Doctrinal theses of `I.q26.a2`: Beatitude is attributed to God in respect of His intellect. -/
def Thesis_I_q26_a2 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.intelligereEstPerfectissimaOperatio ∧
  M.beatitudoDeoSecundumIntellectum ∧
  ¬ M.beatitudoSecundumRationemEssentiae ∧
  M.beatitudoInIntellectuPriorVoluntate ∧
  M.distinctioInDeo.idemRe ⟨"esse"⟩ ⟨"intelligere"⟩ ∧
  M.distinctioInDeo.differensRatione ⟨"esse"⟩ ⟨"intelligere"⟩

/-- Doctrinal theses of `I.q26.a3`: God alone is beatitude objectively (finis cuius); creaturely act is created. -/
def Thesis_I_q26_a3 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.deusSolusBeatitudoUtObiectum ∧
  M.beatitudoInCreaturisQuidCreatumUtActus ∧
  M.beatitudoInDeoIncreataEtiamUtActus ∧
  M.finisCuiusDeusEtFinisQuoCreatura

/-- Doctrinal theses of `I.q26.a4`: All desirable aspects of true or false beatitude pre-exist eminently in God. -/
def Thesis_I_q26_a4 (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  M.omnisBeatitudoDesiderabilisInDeo ∧
  M.contemplatioSuiEtOmniumInDeo ∧
  M.gubernatioTotiusUniversiInDeo ∧
  M.praeexistuntBonaBoethianaEminenter ∧
  ¬ M.falsitasBeatitudinisInDeo ∧
  M.bonaCorporaliaInDeoSpiritualiter

/-- Core Thomistic theses of Question 23: *De praedestinatione* (`I.q23.a1`–`I.q23.a8`). -/
def CoreQ23_Praedestinatio (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  Thesis_I_q23_a1 M ∧
  Thesis_I_q23_a2 M ∧
  Thesis_I_q23_a3 M ∧
  Thesis_I_q23_a4 M ∧
  Thesis_I_q23_a5 M ∧
  Thesis_I_q23_a6 M ∧
  Thesis_I_q23_a7 M ∧
  Thesis_I_q23_a8 M

/-- Core Thomistic theses of Question 24: *De libro vitae* (`I.q24.a1`–`I.q24.a3`). -/
def CoreQ24_LiberVitae (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  Thesis_I_q24_a1 M ∧
  Thesis_I_q24_a2 M ∧
  Thesis_I_q24_a3 M

/-- Core Thomistic theses of Question 25: *De potentia Dei* (`I.q25.a1`–`I.q25.a6`). -/
def CoreQ25_PotentiaDei (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  Thesis_I_q25_a1 M ∧
  Thesis_I_q25_a2 M ∧
  Thesis_I_q25_a3 M ∧
  Thesis_I_q25_a4 M ∧
  Thesis_I_q25_a5 M ∧
  Thesis_I_q25_a6 M

/-- Core Thomistic theses of Question 26: *De beatitudine Dei* (`I.q26.a1`–`I.q26.a4`). -/
def CoreQ26_BeatitudoDei (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  Thesis_I_q26_a1 M ∧
  Thesis_I_q26_a2 M ∧
  Thesis_I_q26_a3 M ∧
  Thesis_I_q26_a4 M

/--
Canonical restrictive `RespondeoBody` for cluster `I_Q23_Q26_DeDeoUno`.
Conjoins the active `ImplicitPremises` (`IP-0231`..`IP-0235`), full packet-faithful many-to-many
*Disputatio* structure (including non-bijective `I.q24.a1` and `I.q24.a2`), and all core theses
of ST I, qq. 23–26.
-/
def RespondeoBody (M : I_Q23_Q26_DeDeoUnoState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  CoreQ23_Praedestinatio M ∧
  CoreQ24_LiberVitae M ∧
  CoreQ25_PotentiaDei M ∧
  CoreQ26_BeatitudoDei M

/-! ## Per-Article Proved Theorems (21 Articles) -/

/--
@provenance st_id="I.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Praedestinatio", "Providentia", "Conveniens", "Ratio", "Natura"]
@english_summary "It is fitting (conveniens, hence possible) that God predestine rational creatures (men and angels) to eternal life—an end exceeding created nature—as the pre-existing exemplar ratio in the divine mind, which is a part of providence."
-/
theorem thm_I_q23_a1 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.praedestinatioDeoConveniens ∧
    M.ordoModalis.possibile M.praedestinatioDeoConveniens ∧
    M.praedestinatioDeoConveniens ∧
    M.omniaProvidentiaeSubiacent ∧
    M.finisDuplexCreaturae ∧
    M.vitaAeternaExceditNaturam ∧
    M.rationalisCreaturaTransmittitur ∧
    M.praedestinatioRatioTransmissionis ∧
    M.praedestinatioParsProvidentiae ∧
    M.praedestinatioEtiamAngelorum ∧
    M.ip.ip_0231_supernatural_end_transmission_and_providence ∧
    M.replyResolves .I_q23_a1 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q23_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q23_a1 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q23_a1 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ23, _, _, _⟩ := hB
  rcases hQ23.1 with ⟨hConv, hDec, hProv, hFin, hVita, hTrans, hRatio, hPars, hAng⟩
  rcases hDisp.2.2.2.2.2 with ⟨hR1, hR2, hR3, hR4, _⟩
  exact ⟨hConv, M.ordoModalis.conv_impl_poss _ hConv, hDec, hProv, hFin, hVita,
    hTrans, hRatio, hPars, hAng, hIP.1, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q23.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Praedestinatio", "Providentia", "Ratio"]
@english_summary "Predestination places nothing in the predestined, but exists solely in the predestinating mind as an immanent act and exemplar order; only its temporal execution (calling and justification) is passively in the predestined."
-/
theorem thm_I_q23_a2 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.praedestinatioPonitAliquidInPraedest ∧
    M.praedestinatioInPraedestinanteTantum ∧
    M.praedestinatioActioImmanens ∧
    M.executioPassiveInPraedestinatis ∧
    M.replyResolves .I_q23_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q23_a2 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q23_a2 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q23_a2 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨_, hDisp, hQ23, _, _, _⟩ := hB
  rcases hQ23.2.1 with ⟨hNotIn, hInPred, hImm, hExec⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, hR1, hR2, hR3, hR4, _⟩
  exact ⟨hNotIn, hInPred, hImm, hExec, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q23.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Reprobatio", "Providentia", "Praedestinatio"]
@english_summary "God reprobates some as a part of providence permitting defects from eternal life and ordaining punishment; unlike predestination, reprobation causes abandonment and punishment without causing sin or imposing absolute necessity."
-/
theorem thm_I_q23_a3 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    M.deusAliquosReprobat ∧
    M.reprobatioParsProvidentiae ∧
    M.reprobatioNonSolaPraescientia ∧
    M.reprobatioPermittitCulpamEtInfertPoenam ∧
    ¬ M.reprobatioEstCausaCulpae ∧
    M.reprobatioCausaDerelictionisEtPoenae ∧
    ¬ M.reprobatioImponitNecessitatemAbsolutam ∧
    M.replyResolves .I_q23_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q23_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q23_a3 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, hQ23, _, _, _⟩ := hB
  rcases hQ23.2.2.1 with ⟨hRep, hPars, hNonSol, hPerm, hNotCulpa, hPoena, hNotNec⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hRep, hPars, hNonSol, hPerm, hNotCulpa, hPoena, hNotNec, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q23.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Praedestinatio", "Electio", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "In the order of reason, predestination presupposes election and election presupposes love, since God's will causes good rather than being moved by pre-existing good; thus all the predestined are chosen and loved."
-/
theorem thm_I_q23_a4 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    M.praedestinatioPraesupponitElectionem ∧
    M.electioPraesupponitDilectionem ∧
    M.voluntasDeiCausatBonumInRe ∧
    M.inNobisElectioPraeceditDilectionem ∧
    M.omnesPraedestinatiElectiEtDilecti ∧
    M.voluntasAntecedensSalvatOmnes ∧
    M.replyResolves .I_q23_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q23_a4 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q23_a4 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, hQ23, _, _, _⟩ := hB
  rcases hQ23.2.2.2.1 with ⟨hEl, hDil, hCaus, hNob, hOmn, hAnt⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hEl, hDil, hCaus, hNob, hOmn, hAnt, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q23.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Praedestinatio", "Gratia", "Ratio", "PerSe"]
@english_summary "Foreknowledge of merits is not the cause of the act of predestining nor of the total effect of predestination in general (whose sole reason is divine goodness, per IP-0232), though in particular one effect may be the meritorious or final cause of another."
-/
theorem thm_I_q23_a5 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.meritaCausaActusPraedestinantis ∧
    ¬ M.effectusInCommuniHabetCausamExNobis ∧
    M.preparatioAdGratiamSubPraedestinatione ∧
    M.causaPrimaEtSecundaNonDividuntEffectum ∧
    M.inParticulariUnusEffectusRatioAlterius ∧
    M.ratioPraedestinationisDivinaBonitas ∧
    M.ip.ip_0232_prima_causa_non_divisa_et_numerus_partium ∧
    M.replyResolves .I_q23_a5 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q23_a5 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q23_a5 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, hQ23, _, _, _⟩ := hB
  rcases hQ23.2.2.2.2.1 with ⟨hAct, hComm, hPrep, hNonDiv, hPart, hBon⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hAct, hComm, hPrep, hNonDiv, hPart, hBon, hIP.2.1, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q23.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Praedestinatio", "Providentia", "Possibile"]
@english_summary "Predestination infallibly and certainly achieves its effect without imposing absolute necessity or destroying free will, since its suppositional necessity preserves contingent proximate causes."
-/
theorem thm_I_q23_a6 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    M.praedestinatioInfallibilisEtCerta ∧
    ¬ M.praedestinatioImponitNecessitatem ∧
    ¬ M.praedestinatioTollitLiberumArbitrium ∧
    M.praedestinatioContingenterPerProximas ∧
    M.ordoModalis.necessariumExSuppositione M.praedestinatioInfallibilisEtCerta ∧
    M.ordoModalis.possibile M.praedestinatioInfallibilisEtCerta ∧
    ¬ M.ordoModalis.necessariumAbsolute M.praedestinatioInfallibilisEtCerta ∧
    M.replyResolves .I_q23_a6 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q23_a6 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q23_a6 .res3 (.obj .obj3) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, hQ23, _, _, _⟩ := hB
  rcases hQ23.2.2.2.2.2.1 with ⟨hInf, hNotNec, hNotLib, hCont, hSupp, hNotAbs⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hInf, hNotNec, hNotLib, hCont, hSupp,
    M.ordoModalis.supp_impl_poss _ hSupp, hNotAbs, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q23.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Praedestinatio", "PerSe", "Natura"]
@english_summary "The number of the predestined is certain to God both formally and materially by deliberate pre-ordination of principal parts of the universe, can neither be increased nor diminished, and is known to God alone."
-/
theorem thm_I_q23_a7 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    M.numerusPraedestinatorumCertusFormaliter ∧
    M.numerusPraedestinatorumCertusMaterialiter ∧
    M.numerusCertusPerPraefinitionem ∧
    ¬ M.numerusCertusExSolaCognitione ∧
    M.numerusNecAugeriNecMinui ∧
    M.numerusPraesentisIustitiaeMutabilis ∧
    M.soliDeoCognitusNumerusElectorum ∧
    M.replyResolves .I_q23_a7 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q23_a7 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q23_a7 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, hQ23, _, _, _⟩ := hB
  rcases hQ23.2.2.2.2.2.2.1 with ⟨hForm, hMat, hPraef, hNotCog, hIncDec, hMut, hSol⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hForm, hMat, hPraef, hNotCog, hIncDec, hMut, hSol, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q23.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Praedestinatio", "Providentia"]
@english_summary "Predestination is not furthered by the prayers of the saints as regards God's eternal pre-ordination, yet is furthered as regards its effect because providence preserves secondary causes and ordains prayers as means to salvation."
-/
theorem thm_I_q23_a8 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.praedestinatioIuvaturInPraeordinatione ∧
    M.praedestinatioIuvaturInEffectu ∧
    ¬ M.providentiaSubtrahitCausasSecundas ∧
    M.precesOrdinationeSubditae ∧
    M.replyResolves .I_q23_a8 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q23_a8 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q23_a8 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, hQ23, _, _, _⟩ := hB
  rcases hQ23.2.2.2.2.2.2.2 with ⟨hNotPrae, hEff, hNotSub, hPrec⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hNotPrae, hEff, hNotSub, hPrec, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q24.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberVitae", "Praedestinatio", "Electio", "Ratio"]
@english_summary "The book of life (non-bijective Disputatio: RES_3 qualifies SC_1, DirectResp resolves OBJ_2) is spoken metaphorically of God's firm knowledge and conscription of the predestined to eternal life, with no opposite book of death."
-/
theorem thm_I_q24_a1 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    M.liberVitaeMetaphoriceInDeo ∧
    M.liberVitaeConscriptioPraedestinatorum ∧
    M.liberVitaeImportatNotitiamPraedest ∧
    ¬ M.daturLiberMortisOppositus ∧
    (disputatioOf .I_q24_a1).bijective = false ∧
    M.replyResolves .I_q24_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q24_a1 .res2 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q24_a1 .res3 (.sc .sc1) .qualifiedSedContra ∧
    M.directRespondeoResolves .I_q24_a1 .obj2 := by
  obtain ⟨_, hDisp, _, hQ24, _, _⟩ := hB
  rcases hQ24.1 with ⟨hMeta, hConsc, hNotit, hNoMort⟩
  rcases hDisp.2.2.2.1 with ⟨_, _, _, _, _, _, _, _, hR1, hR2, hR3, hDir⟩
  exact ⟨hMeta, hConsc, hNotit, hNoMort, rfl, hR1, hR2, hR3, hDir⟩

/--
@provenance st_id="I.q24.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberVitae", "Natura", "Gratia", "Simpliciter", "SecundumQuid"]
@english_summary "Strictly speaking, the book of life (non-bijective Disputatio: 2 replies for 3 objections, DirectResp resolves OBJ_2) regards the supernatural life of glory rather than natural or divine-natural life, and regards grace only as ordered to glory."
-/
theorem thm_I_q24_a2 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    M.liberVitaeProprieRespicitVitamGloriae ∧
    ¬ M.liberVitaeRespicitVitamNaturae ∧
    ¬ M.liberVitaeRespicitVitamDivinamNaturalem ∧
    M.vitaGratiaeOrdinaturAdGloriam ∧
    ¬ M.liberVitaeSimpliciterProSolaGratia ∧
    (disputatioOf .I_q24_a2).bijective = false ∧
    (¬ M.hasReply .I_q24_a2 .res3 ∧ ¬ M.hasReply .I_q24_a2 .res4) ∧
    M.replyResolves .I_q24_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q24_a2 .res2 (.obj .obj3) .distinguishedSecundumQuid ∧
    M.directRespondeoResolves .I_q24_a2 .obj2 := by
  obtain ⟨_, hDisp, _, hQ24, _, _⟩ := hB
  rcases hQ24.2.1 with ⟨hGlor, hNotNat, hNotDiv, hOrd, hNotSimp⟩
  rcases hDisp.2.2.2.2.1 with ⟨_, _, _, _, _, _, hNo3, hNo4, hR1, hR2, hDir⟩
  exact ⟨hGlor, hNotNat, hNotDiv, hOrd, hNotSimp, rfl, ⟨hNo3, hNo4⟩, hR1, hR2, hDir⟩

/--
@provenance st_id="I.q24.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberVitae", "Simpliciter", "SecundumQuid", "Gratia", "PeccatumMortale"]
@english_summary "One ordained to eternal life by predestination is written simpliciter and never blotted out, whereas one ordained only secundum quid by present grace can be blotted out through mortal sin—tracking mutability in the created subject, not in God's foreknowledge (via IP-0233)."
-/
theorem thm_I_q24_a3 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    M.deletioNonSolumSecundumOpinionem ∧
    M.ordinatioAdVitamAeternam.simpliciter M.electusPraedestinatus ∧
    (¬ M.ordinatioAdVitamAeternam.simpliciter M.iustusExSolaGratia ∧
     M.ordinatioAdVitamAeternam.secundumQuid .secundumGratiamPraesentem M.iustusExSolaGratia) ∧
    ¬ M.praedestinatusDeleaturDeLibroVitae ∧
    M.ordinatusExSolaGratiaDeleatur ∧
    M.peccatumMortaleTollitGratiam ∧
    ¬ M.mutabilitasInDeiPraescientia ∧
    M.mutabilitasExParteReiScitae ∧
    M.ip.ip_0233_liber_vitae_duplici_ordinatione_mutabilitas_rei ∧
    M.replyResolves .I_q24_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q24_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q24_a3 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, hQ24, _, _⟩ := hB
  rcases hQ24.2.2 with ⟨hReal, _, _, hSimp, hNotSimp, hSec, hNotDel, hCanDel, hMortal, hNotMutDei, hMutRei⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hReal, hSimp,
    distinguo_simpliciter_secundumQuid M.ordinatioAdVitamAeternam M.iustusExSolaGratia
      .secundumGratiamPraesentem hNotSimp hSec,
    hNotDel, hCanDel, hMortal, hNotMutDei, hMutRei, hIP.2.2.1, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q25.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PotentiaActiva", "ActusPurus", "EssentiaDivina", "IdemRe", "DifferensRatione"]
@english_summary "Passive power is wholly absent from God (ActusPurus via IP-0234), whereas active power founded on actuality belongs supremely to God as principle of the effect, differing from the divine essence only by reason."
-/
theorem thm_I_q25_a1 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
    ¬ M.ontologia.habetPotentiamPass M.deus ∧
    ¬ M.ontologia.materiaPrima M.deus ∧
    M.ontologia.esseIdemCumEssentia M.deus ∧
    M.potentiaActivaSummeInDeo ∧
    M.potentiaActivaFundaturInActu ∧
    M.potentiaPrincipiumEffectusInDeo ∧
    M.distinctioInDeo.idemRe ⟨"potentia"⟩ ⟨"essentia"⟩ ∧
    M.distinctioInDeo.differensRatione ⟨"potentia"⟩ ⟨"essentia"⟩ ∧
    M.ip.ip_0234_actu_potentia_et_possibile_absolutum ∧
    M.replyResolves .I_q25_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q25_a1 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q25_a1 .res3 (.obj .obj3) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q25_a1 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨hIP, hDisp, _, _, hQ25, _⟩ := hB
  rcases hQ25.1 with ⟨hGrad, hAct, hFund, hPrin, hIdem, hDiff⟩
  have hAP := actusPurus_excludit_compositionem M.ontologia M.deus hGrad
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, hR4, _⟩
  exact ⟨hGrad, hAP.2.1, hAP.2.2, hAP.1, hAct, hFund, hPrin, hIdem, hDiff,
    hIP.2.2.2.1, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q25.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PotentiaActiva", "Esse", "EssentiaDivina"]
@english_summary "Because God's act of being (esse) is unreceived and infinite, His active power is infinite—not by material/quantitative infinity, and not exhausted in any finite effect since God acts non-univocally."
-/
theorem thm_I_q25_a2 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    M.esseDeiInfinitumNonReceptum ∧
    M.potentiaDeiInfinita ∧
    ¬ M.infinitasMaterialisInDeo ∧
    M.deusAgensNonUnivocum ∧
    M.replyResolves .I_q25_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q25_a2 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q25_a2 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ25, _⟩ := hB
  rcases hQ25.2.1 with ⟨hEsse, hInf, hNotMat, hNonUniv⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hEsse, hInf, hNotMat, hNonUniv, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q25.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Omnipotentia", "Possibile", "Ens", "Esse", "Ratio"]
@english_summary "God is omnipotent because He can effect everything that is absolutely possible (whatever has the ratio of being and implies no contradiction), whereas contradictory things lack feasibility rather than indicating any defect in divine power."
-/
theorem thm_I_q25_a3 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    M.deusOmnipotens ∧
    M.possibileAbsoluteSubditurOmnipotentiae ∧
    ¬ M.omnipotentiaRestrictaAdPossibileCreatum ∧
    ¬ M.definitioCircularisOmnipotentiae ∧
    M.nonContradictoriumEstPossibileAbsolute ∧
    ¬ M.contradictoriumSubditurOmnipotentiae ∧
    ¬ M.defectusPotentiaeDivinaeInContradict ∧
    ¬ M.deusPotestPeccare ∧
    M.replyResolves .I_q25_a3 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q25_a3 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q25_a3 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q25_a3 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ25, _⟩ := hB
  rcases hQ25.2.2.1 with ⟨hOmni, hPoss, hNotRestr, hNotCirc, hNonCont, hNotCont, hNotDef, hNotSin⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, hR4, _⟩
  exact ⟨hOmni, hPoss, hNotRestr, hNotCirc, hNonCont, hNotCont, hNotDef, hNotSin, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q25.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Omnipotentia", "Possibile", "PerSe"]
@english_summary "God cannot make the past not to have been, because for what has been not to have been implies a contradiction (being and non-being simultaneously), unlike miracles such as raising the dead which remain absolutely possible."
-/
theorem thm_I_q25_a4 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.deusPotestFacerePraeteritumNonFuisse ∧
    M.praeteritumNonFuisseImplicatContradict ∧
    M.resuscitareMortuumPossibileDivinitus ∧
    M.replyResolves .I_q25_a4 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q25_a4 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q25_a4 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ25, _⟩ := hB
  rcases hQ25.2.2.2.1 with ⟨hNotPast, hContr, hRes⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hNotPast, hContr, hRes, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q25.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "Essentia", "Iustitia", "Ratio"]
@english_summary "God does not act by natural necessity nor is divine wisdom bound to this created order, since divine goodness infinitely exceeds creation; thus God simpliciter can do other things by absolute power, though not contrary to His foreordained decree by ordained power."
-/
theorem thm_I_q25_a5 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.deusAgitExNecessitateNaturae ∧
    ¬ M.sapientiaDivinaLimitataAdHuncOrdinem ∧
    M.bonitasDivinaExceditCreaturas ∧
    M.deusSimpliciterPotestAliaFacere ∧
    M.potestDePotentiaAbsolutaAlia ∧
    ¬ M.potestDePotentiaOrdinataContraOrdinem ∧
    M.replyResolves .I_q25_a5 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q25_a5 .res2 (.obj .obj2) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q25_a5 .res3 (.obj .obj3) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ25, _⟩ := hB
  rcases hQ25.2.2.2.2.1 with ⟨hNotNec, hNotLim, hExc, hSimp, hAbs, hOrd⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, _⟩
  exact ⟨hNotNec, hNotLim, hExc, hSimp, hAbs, hOrd, hR1, hR2, hR3⟩

/--
@provenance st_id="I.q25.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Simpliciter", "SecundumQuid"]
@english_summary "God cannot make the same creature essentially better without changing its species, yet can make it accidentally better (secundum quid) and simpliciter can make another thing better than anything He has made."
-/
theorem thm_I_q25_a6 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    ¬ M.potestFacereIdemMeliusEssentialiter ∧
    M.potestFacereIdemMeliusAccidentaliter ∧
    M.potestFacereAliudMeliusSimpliciter ∧
    ¬ M.potestAgereExMaioriSapientia ∧
    (¬ M.bonitasCreaturae.simpliciter M.electusPraedestinatus ∧
     M.bonitasCreaturae.secundumQuid .bonitasAccidentalis M.electusPraedestinatus) ∧
    M.replyResolves .I_q25_a6 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q25_a6 .res2 (.obj .obj2) .refutedPremise ∧
    M.replyResolves .I_q25_a6 .res3 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q25_a6 .res4 (.obj .obj4) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, hQ25, _⟩ := hB
  rcases hQ25.2.2.2.2.2 with ⟨hNotEss, hAcc, hAliud, hNotSap, hNotSimp, hSecAcc⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, hR3, hR4, _⟩
  exact ⟨hNotEss, hAcc, hAliud, hNotSap,
    distinguo_simpliciter_secundumQuid M.bonitasCreaturae M.electusPraedestinatus
      .bonitasAccidentalis hNotSimp hSecAcc,
    hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I.q26.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Beatitudo", "Esse"]
@english_summary "Beatitude belongs supremely to God as the perfect good of an intellectual nature knowing its sufficiency and ruling its operations, possessed in divine simplicity rather than by composition or merit."
-/
theorem thm_I_q26_a1 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    M.beatitudoMaximeDeoCompetit ∧
    M.beatitudoBonumPerfectumIntellectualis ∧
    M.deusPerfectusEtIntelligens ∧
    ¬ M.beatitudoDeiPerCompositionem ∧
    M.praemiumAcciditBeatitudini ∧
    M.replyResolves .I_q26_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q26_a1 .res2 (.obj .obj2) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, hQ26⟩ := hB
  rcases hQ26.1 with ⟨hMax, hBon, hPerf, hNotComp, hPraem⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, _⟩
  exact ⟨hMax, hBon, hPerf, hNotComp, hPraem, hR1, hR2⟩

/--
@provenance st_id="I.q26.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Beatitudo", "Esse", "IdemRe", "DifferensRatione"]
@english_summary "Because understanding is the highest operation of an intellectual nature and in God esse and intelligere are really identical while differing conceptually (per IP-0235), beatitude belongs to God according to His intellect."
-/
theorem thm_I_q26_a2 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    M.intelligereEstPerfectissimaOperatio ∧
    M.beatitudoDeoSecundumIntellectum ∧
    ¬ M.beatitudoSecundumRationemEssentiae ∧
    M.beatitudoInIntellectuPriorVoluntate ∧
    M.distinctioInDeo.idemRe ⟨"esse"⟩ ⟨"intelligere"⟩ ∧
    M.distinctioInDeo.differensRatione ⟨"esse"⟩ ⟨"intelligere"⟩ ∧
    M.ip.ip_0235_beatitudo_intellectualis_et_finis_duplex ∧
    M.replyResolves .I_q26_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q26_a2 .res2 (.obj .obj2) .distinguishedSecundumQuid := by
  obtain ⟨hIP, hDisp, _, _, _, hQ26⟩ := hB
  rcases hQ26.2.1 with ⟨hOp, hInt, hNotEss, hPrior, hIdem, hDiff⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, _⟩
  exact ⟨hOp, hInt, hNotEss, hPrior, hIdem, hDiff, hIP.2.2.2.2, hR1, hR2⟩

/--
@provenance st_id="I.q26.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Beatitudo", "Ratio"]
@english_summary "On the side of the intelligible object (finis cuius), God alone is the beatitude of every blessed creature; on the side of the subjective act of understanding (finis quo), beatitude is created in blessed creatures and uncreated in God."
-/
theorem thm_I_q26_a3 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    M.deusSolusBeatitudoUtObiectum ∧
    M.beatitudoInCreaturisQuidCreatumUtActus ∧
    M.beatitudoInDeoIncreataEtiamUtActus ∧
    M.finisCuiusDeusEtFinisQuoCreatura ∧
    M.replyResolves .I_q26_a3 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q26_a3 .res2 (.obj .obj2) .distinguishedSecundumQuid := by
  obtain ⟨_, hDisp, _, _, _, hQ26⟩ := hB
  rcases hQ26.2.2.1 with ⟨hObj, hCreat, hIncr, hFinis⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2, _⟩
  exact ⟨hObj, hCreat, hIncr, hFinis, hR1, hR2⟩

/--
@provenance st_id="I.q26.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Beatitudo", "Omnipotentia"]
@english_summary "Everything desirable in contemplative, active, or Boethian earthly beatitude pre-exists more eminently in divine beatitude, without falsity or corporeal imperfection."
-/
theorem thm_I_q26_a4 (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    M.omnisBeatitudoDesiderabilisInDeo ∧
    M.contemplatioSuiEtOmniumInDeo ∧
    M.gubernatioTotiusUniversiInDeo ∧
    M.praeexistuntBonaBoethianaEminenter ∧
    ¬ M.falsitasBeatitudinisInDeo ∧
    M.bonaCorporaliaInDeoSpiritualiter ∧
    M.replyResolves .I_q26_a4 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q26_a4 .res2 (.obj .obj2) .refutedPremise := by
  obtain ⟨_, hDisp, _, _, _, hQ26⟩ := hB
  rcases hQ26.2.2.2 with ⟨hDes, hCont, hGub, hBoeth, hNotFals, hCorp⟩
  rcases hDisp.2.2.2.2.2 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hR1, hR2⟩
  exact ⟨hDes, hCont, hGub, hBoeth, hNotFals, hCorp, hR1, hR2⟩

/-! ## Non-Bijective *Disputatio* Landmarks & Universal Coverage -/

/--
@provenance st_id="I.q24.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberVitae", "Praedestinatio", "Ratio"]
@english_summary "Landmark non-bijective Disputatio theorem for I.q24.a1: 3 objections and 3 replies where RES_3 qualifies SC_1 (QUALIFIED_SED_CONTRA) and Respondeo directly resolves OBJ_2."
-/
theorem landmark_disputatio_I_q24_a1_non_bijective
    (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    (disputatioOf .I_q24_a1).bijective = false ∧
    (disputatioOf .I_q24_a1).directRespObjs = [.obj2] ∧
    M.hasObjection .I_q24_a1 .obj1 ∧
    M.hasObjection .I_q24_a1 .obj2 ∧
    M.hasObjection .I_q24_a1 .obj3 ∧
    M.hasSedContra .I_q24_a1 .sc1 ∧
    M.replyResolves .I_q24_a1 .res1 (.obj .obj1) .distinguishedSecundumQuid ∧
    M.replyResolves .I_q24_a1 .res2 (.obj .obj3) .refutedPremise ∧
    M.replyResolves .I_q24_a1 .res3 (.sc .sc1) .qualifiedSedContra ∧
    M.directRespondeoResolves .I_q24_a1 .obj2 := by
  obtain ⟨_, hDisp, _, _, _, _⟩ := hB
  rcases hDisp.2.2.2.1 with ⟨hO1, hO2, hO3, hSC, _, _, _, _, hR1, hR2, hR3, hDir⟩
  exact ⟨rfl, rfl, hO1, hO2, hO3, hSC, hR1, hR2, hR3, hDir⟩

/--
@provenance st_id="I.q24.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["LiberVitae", "Natura", "Gratia"]
@english_summary "Landmark non-bijective Disputatio theorem for I.q24.a2: 3 objections with only 2 standalone replies (RES_1 -> OBJ_1, RES_2 -> OBJ_3) and direct Respondeo resolution of OBJ_2."
-/
theorem landmark_disputatio_I_q24_a2_non_bijective
    (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    (disputatioOf .I_q24_a2).bijective = false ∧
    (disputatioOf .I_q24_a2).objectionCount = 3 ∧
    (disputatioOf .I_q24_a2).replyCount = 2 ∧
    (disputatioOf .I_q24_a2).directRespObjs = [.obj2] ∧
    ¬ M.hasReply .I_q24_a2 .res3 ∧
    ¬ M.hasReply .I_q24_a2 .res4 ∧
    M.replyResolves .I_q24_a2 .res1 (.obj .obj1) .refutedPremise ∧
    M.replyResolves .I_q24_a2 .res2 (.obj .obj3) .distinguishedSecundumQuid ∧
    M.directRespondeoResolves .I_q24_a2 .obj2 := by
  obtain ⟨_, hDisp, _, _, _, _⟩ := hB
  rcases hDisp.2.2.2.2.1 with ⟨_, _, _, _, _, _, hNo3, hNo4, hR1, hR2, hDir⟩
  exact ⟨rfl, rfl, rfl, rfl, hNo3, hNo4, hR1, hR2, hDir⟩

/-- Universal *Disputatio* coverage theorem derived from `RespondeoBody`. -/
theorem cluster_disputatio_coverage
    (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M)
    (a : ArticulusCluster) (o : ObjectionTag) (hO : M.hasObjection a o) :
    (∃ r m, M.hasReply a r ∧ M.replyResolves a r (.obj o) m) ∨
    M.directRespondeoResolves a o :=
  hB.2.1.1 a o hO

/-! ## Non-Vacuity, Implicit-Premise Coupling, Physics Invariance, & Consistency -/

/-- `RespondeoBody` actively requires all five isolated bridge premises (`IP-0231`..`IP-0235`). -/
theorem respondeoBody_requires_implicitPremises (M : I_Q23_Q26_DeDeoUnoState) (hB : RespondeoBody M) :
    M.ip.ip_0231_supernatural_end_transmission_and_providence ∧
    M.ip.ip_0232_prima_causa_non_divisa_et_numerus_partium ∧
    M.ip.ip_0233_liber_vitae_duplici_ordinatione_mutabilitas_rei ∧
    M.ip.ip_0234_actu_potentia_et_possibile_absolutum ∧
    M.ip.ip_0235_beatitudo_intellectualis_et_finis_duplex :=
  hB.1

/-- Suspending `ImplicitPremises` (`suspendedIP`) strictly refutes `RespondeoBody`, proving non-vacuity. -/
theorem suspendedIP_refutes_respondeoBody (M : I_Q23_Q26_DeDeoUnoState) (hSusp : M.ip = suspendedIP) :
    ¬ RespondeoBody M := by
  intro hB
  have h231 : M.ip.ip_0231_supernatural_end_transmission_and_providence := hB.1.1
  rw [hSusp] at h231
  exact h231

/-- Minimal three-entity domain separating God (`actusPurusDeus`), an elect predestined creature, and one in present grace only. -/
private inductive ThreeEntity where
  | deusW
  | electusW
  | gratiatusW
  deriving DecidableEq, Repr

/-- Minimal constructive witness certifying that `RespondeoBody` is mutually consistent and non-vacuously satisfiable. -/
theorem respondeoBody_consistent : ∃ M : I_Q23_Q26_DeDeoUnoState, RespondeoBody M := by
  let ont : OntologiaPrima ThreeEntity := {
    gradus := fun
      | .deusW => .actusPurusDeus
      | .electusW => .substantiaCompositaRationalis
      | .gratiatusW => .substantiaCompositaRationalis
    esseIdemCumEssentia := fun
      | .deusW => True
      | _ => False
    habetPotentiamPass := fun
      | .deusW => False
      | _ => True
    materiaPrima := fun
      | .deusW => False
      | _ => True
    formaSubstantialis := fun _ => True
    aptitudoAdSubiectum := fun _ => False
    inhaerentiaActualis := fun _ => False
    actusPurus_simplicitas := by
      intro x hx
      cases x with
      | deusW => exact ⟨trivial, id, id⟩
      | electusW => cases hx
      | gratiatusW => cases hx
    accidens_aptitudo := by
      intro x hx
      cases x <;> rcases hx with h | h <;> cases h
    inhaerens_actualis := by
      intro x hx
      cases x <;> cases hx
    species_sine_subiecto := by
      intro x hx
      cases x <;> cases hx
  }
  let ordM : OrdoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  let M : I_Q23_Q26_DeDeoUnoState := {
    ip := defaultIP
    U := ThreeEntity
    ontologia := ont
    ordoModalis := ordM
    deus := .deusW
    electusPraedestinatus := .electusW
    iustusExSolaGratia := .gratiatusW
    distinctioInDeo := ⟨fun _ _ => True, fun a b => a ≠ b⟩
    ordinatioAdVitamAeternam :=
      ⟨fun x => x = .electusW, fun r x => x = .gratiatusW ∧ r = .secundumGratiamPraesentem⟩
    bonitasCreaturae :=
      ⟨fun _ => False, fun r _ => r = .bonitasAccidentalis⟩
    hasObjection := fun a o =>
      match a, o with
      | .I_q24_a1, .obj1 => True
      | .I_q24_a1, .obj2 => True
      | .I_q24_a1, .obj3 => True
      | .I_q24_a2, .obj1 => True
      | .I_q24_a2, .obj2 => True
      | .I_q24_a2, .obj3 => True
      | _, _ => False
    hasSedContra := fun a s =>
      match a, s with
      | .I_q24_a1, .sc1 => True
      | .I_q24_a2, .sc1 => True
      | _, _ => False
    hasReply := fun a r =>
      match a, r with
      | .I_q24_a1, .res4 => False
      | .I_q24_a1, _ => True
      | .I_q24_a2, .res1 => True
      | .I_q24_a2, .res2 => True
      | .I_q24_a2, _ => False
      | _, _ => True
    replyResolves := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
    directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
    praedestinatioDeoConveniens := True
    omniaProvidentiaeSubiacent := True
    finisDuplexCreaturae := True
    vitaAeternaExceditNaturam := True
    rationalisCreaturaTransmittitur := True
    praedestinatioRatioTransmissionis := True
    praedestinatioParsProvidentiae := True
    praedestinatioEtiamAngelorum := True
    praedestinatioPonitAliquidInPraedest := False
    praedestinatioInPraedestinanteTantum := True
    praedestinatioActioImmanens := True
    executioPassiveInPraedestinatis := True
    deusAliquosReprobat := True
    reprobatioParsProvidentiae := True
    reprobatioNonSolaPraescientia := True
    reprobatioPermittitCulpamEtInfertPoenam := True
    reprobatioEstCausaCulpae := False
    reprobatioCausaDerelictionisEtPoenae := True
    reprobatioImponitNecessitatemAbsolutam := False
    praedestinatioPraesupponitElectionem := True
    electioPraesupponitDilectionem := True
    voluntasDeiCausatBonumInRe := True
    inNobisElectioPraeceditDilectionem := True
    omnesPraedestinatiElectiEtDilecti := True
    voluntasAntecedensSalvatOmnes := True
    meritaCausaActusPraedestinantis := False
    effectusInCommuniHabetCausamExNobis := False
    preparatioAdGratiamSubPraedestinatione := True
    causaPrimaEtSecundaNonDividuntEffectum := True
    inParticulariUnusEffectusRatioAlterius := True
    ratioPraedestinationisDivinaBonitas := True
    praedestinatioInfallibilisEtCerta := True
    praedestinatioImponitNecessitatem := False
    praedestinatioTollitLiberumArbitrium := False
    praedestinatioContingenterPerProximas := True
    numerusPraedestinatorumCertusFormaliter := True
    numerusPraedestinatorumCertusMaterialiter := True
    numerusCertusPerPraefinitionem := True
    numerusCertusExSolaCognitione := False
    numerusNecAugeriNecMinui := True
    numerusPraesentisIustitiaeMutabilis := True
    soliDeoCognitusNumerusElectorum := True
    praedestinatioIuvaturInPraeordinatione := False
    praedestinatioIuvaturInEffectu := True
    providentiaSubtrahitCausasSecundas := False
    precesOrdinationeSubditae := True
    liberVitaeMetaphoriceInDeo := True
    liberVitaeConscriptioPraedestinatorum := True
    liberVitaeImportatNotitiamPraedest := True
    daturLiberMortisOppositus := False
    liberVitaeProprieRespicitVitamGloriae := True
    liberVitaeRespicitVitamNaturae := False
    liberVitaeRespicitVitamDivinamNaturalem := False
    vitaGratiaeOrdinaturAdGloriam := True
    liberVitaeSimpliciterProSolaGratia := False
    deletioNonSolumSecundumOpinionem := True
    praedestinatusDeleaturDeLibroVitae := False
    ordinatusExSolaGratiaDeleatur := True
    peccatumMortaleTollitGratiam := True
    mutabilitasInDeiPraescientia := False
    mutabilitasExParteReiScitae := True
    potentiaActivaSummeInDeo := True
    potentiaActivaFundaturInActu := True
    potentiaPrincipiumEffectusInDeo := True
    esseDeiInfinitumNonReceptum := True
    potentiaDeiInfinita := True
    infinitasMaterialisInDeo := False
    deusAgensNonUnivocum := True
    deusOmnipotens := True
    possibileAbsoluteSubditurOmnipotentiae := True
    omnipotentiaRestrictaAdPossibileCreatum := False
    definitioCircularisOmnipotentiae := False
    nonContradictoriumEstPossibileAbsolute := True
    contradictoriumSubditurOmnipotentiae := False
    defectusPotentiaeDivinaeInContradict := False
    deusPotestPeccare := False
    deusPotestFacerePraeteritumNonFuisse := False
    praeteritumNonFuisseImplicatContradict := True
    resuscitareMortuumPossibileDivinitus := True
    deusAgitExNecessitateNaturae := False
    sapientiaDivinaLimitataAdHuncOrdinem := False
    bonitasDivinaExceditCreaturas := True
    deusSimpliciterPotestAliaFacere := True
    potestDePotentiaAbsolutaAlia := True
    potestDePotentiaOrdinataContraOrdinem := False
    potestFacereIdemMeliusEssentialiter := False
    potestFacereIdemMeliusAccidentaliter := True
    potestFacereAliudMeliusSimpliciter := True
    potestAgereExMaioriSapientia := False
    beatitudoMaximeDeoCompetit := True
    beatitudoBonumPerfectumIntellectualis := True
    deusPerfectusEtIntelligens := True
    beatitudoDeiPerCompositionem := False
    praemiumAcciditBeatitudini := True
    intelligereEstPerfectissimaOperatio := True
    beatitudoDeoSecundumIntellectum := True
    beatitudoSecundumRationemEssentiae := False
    beatitudoInIntellectuPriorVoluntate := True
    deusSolusBeatitudoUtObiectum := True
    beatitudoInCreaturisQuidCreatumUtActus := True
    beatitudoInDeoIncreataEtiamUtActus := True
    finisCuiusDeusEtFinisQuoCreatura := True
    omnisBeatitudoDesiderabilisInDeo := True
    contemplatioSuiEtOmniumInDeo := True
    gubernatioTotiusUniversiInDeo := True
    praeexistuntBonaBoethianaEminenter := True
    falsitasBeatitudinisInDeo := False
    bonaCorporaliaInDeoSpiritualiter := True
  }
  refine ⟨M, defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro a o hO
      cases a <;> cases o <;> simp [M, disputatioOf] at hO ⊢
    · intro _ _ _ _ h; exact h
    · intro _ _ h; exact h
    · exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, id,
        by decide, by decide, by decide, by decide⟩
    · exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, id, id,
        by decide, by decide, by decide⟩
    · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide
  · -- CoreQ23_Praedestinatio
    exact ⟨⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩,
      ⟨id, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial, id, trivial, id⟩,
      ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩,
      ⟨id, id, trivial, trivial, trivial, trivial⟩,
      ⟨trivial, id, id, trivial, trivial, id⟩,
      ⟨trivial, trivial, trivial, id, trivial, trivial, trivial⟩,
      ⟨id, trivial, id, trivial⟩⟩
  · -- CoreQ24_LiberVitae
    exact ⟨⟨trivial, trivial, trivial, id⟩,
      ⟨trivial, id, id, trivial, id⟩,
      ⟨trivial, rfl, rfl, rfl, (fun h => by cases h), ⟨rfl, rfl⟩, id, trivial, trivial, id, trivial⟩⟩
  · -- CoreQ25_PotentiaDei
    exact ⟨⟨rfl, trivial, trivial, trivial, trivial, by decide⟩,
      ⟨trivial, trivial, id, trivial⟩,
      ⟨trivial, trivial, id, id, trivial, id, id, id⟩,
      ⟨id, trivial, trivial⟩,
      ⟨id, id, trivial, trivial, trivial, id⟩,
      ⟨id, trivial, trivial, id, id, rfl⟩⟩
  · -- CoreQ26_BeatitudoDei
    exact ⟨⟨trivial, trivial, trivial, id, trivial⟩,
      ⟨trivial, trivial, id, trivial, trivial, by decide⟩,
      ⟨trivial, trivial, trivial, trivial⟩,
      ⟨trivial, trivial, trivial, trivial, id, trivial⟩⟩

/-- Metaphysical independence: `RespondeoBody` remains satisfiable even when `IP-PHYS-0231` fails under `ModernDetachedCosmology`. -/
theorem respondeoBody_independent_of_phys_cosmology :
    (∃ M : I_Q23_Q26_DeDeoUnoState, RespondeoBody M) ∧
    ¬ @PhysicalCosmologyPremisesI_Q23_Q26_DeDeoUno.ip_phys_0231_sphaerae_elementa_et_motor_caeli
      ModernDetachedCosmology detachedPhysIP :=
  ⟨respondeoBody_consistent, core_ip_independent_of_phys_cosmology.2⟩

end FormalSumma.Adjudicated.I_Q23_Q26_DeDeoUno
