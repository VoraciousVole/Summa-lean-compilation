import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.III_Q23_Q26_DeIncarnatione

/-!
@cluster "III_Q23_Q26_DeIncarnatione"
@part "III"
@articles 16
@authorship AUTHENTIC_ST
@register S1_METAPHYSICS
@provenance st_id="III.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Virtus", "Filiatio", "Hypostasis", "Persona", "PerSe", "Suppositum", "Simpliciter", "SecundumSe", "Ratio", "Motus", "SecundumQuid", "EssentiaDivina", "PersonaDivina", "Conveniens", "Possibile", "IdemRe", "DifferensRatione"]
@english_summary "Adjudicated formalization of Summa Theologiae III, qq. 23-26 (16 articles): Christ's Sonship and Divine Adoption (q. 23), Christ's Predestination as Exemplar and Cause (q. 24), Adoration of Christ, His Humanity, Image, Cross, Mother, and Saints' Relics (q. 25), and Christ as Perfect Mediator according to His Human Nature (q. 26). Explicitly integrates ImplicitPremisesIII_Q23_Q26_DeIncarnatione (IP-0231..IP-0235), represents the three non-bijective Disputatio articles (III.q24.a3, III.q24.a4, III.q25.a2), and maintains complete independence from PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q23_Q26_DeIncarnatione

/-! ### Support Types & Canonical Article Identifiers -/

/-- Resolution mode linking a `Respondeo` / `Ad n` reply to an objection in the *Disputatio*. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | absorbedInRespondeo
  deriving DecidableEq, Repr

/-- Qualification respects (`secundum quid`) for divine vs. human adoption (`III.q23.a2`). -/
inductive RespectusAdoptionis where
  | quoadPatremNaturalem
  | quoadPatremAdoptionis
  deriving DecidableEq, Repr

/-- Qualification respects (`secundum quid`) for Christ's predestination (`III.q24.a1–a4`). -/
inductive RespectusPraedestinationis where
  | quoadIdQuodMaterialiter
  | quoadPropriamRationemActus
  | quoadCausamNaturae
  | quoadSusceptibilitatemNaturae
  | quoadActumPraedestinantis
  | quoadTerminumEtEffectum
  deriving DecidableEq, Repr

/-- Qualification respects (`secundum quid`) for adoration, tradition, and the Cross (`III.q25.a1, a3, a4`). -/
inductive RespectusAdorationis where
  | quoadHypostasimAdoratam
  | quoadCausasHonoris
  | quoadTraditionemScriptam
  | quoadTraditionemApostolicam
  | quoadUnitionemInPersona
  | quoadRepraesentationemEtContactum
  deriving DecidableEq, Repr

/-- Qualification respects (`secundum quid`) for principal vs. ministerial mediation (`III.q26.a1`). -/
inductive RespectusMediationis where
  | quoadPrincipalemEtPerfectivum
  | quoadDispositivumEtMinisteriale
  deriving DecidableEq, Repr

/-- Degrees of cultic veneration (`latria`, `hyperdulia`, `dulia`) in `ST III, q. 25`. -/
inductive ModusAdorationis where
  | latria
  | hyperdulia
  | dulia
  deriving DecidableEq, Repr

/-- Threefold mode of creaturely assimilation to the Eternal Word (`III.q23.a3`). -/
inductive ModusAssimilationisVerbo where
  | secundumRationemFormae
  | secundumIntellectualitatem
  | secundumUnitatemGratiaeEtCaritatis
  deriving DecidableEq, Repr

/-- A single directed edge in an article's many-to-many *Disputatio* resolution graph. -/
structure NexusDisputationis where
  articulus : ArticulusId
  objIndex  : Nat
  resIndex  : Option Nat
  modus     : ModusResolutionis
  deriving DecidableEq, Repr

/-- Static census entry summarizing an article's *Disputatio* shape. -/
structure CensusDisputationis where
  articulus       : ArticulusId
  numObiectiones  : Nat
  numSedContra    : Nat
  numResponsiones : Nat
  estBiectiva     : Bool
  deriving DecidableEq, Repr

/-- Canonical register tag shared across the cluster (`S1_METAPHYSICS`). -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S1_METAPHYSICS

/-- Canonical `ArticulusId` constants for `ST III, qq. 23–26` (16 articles). -/
abbrev id_III_q23_a1 : ArticulusId := ⟨"III.q23.a1"⟩
abbrev id_III_q23_a2 : ArticulusId := ⟨"III.q23.a2"⟩
abbrev id_III_q23_a3 : ArticulusId := ⟨"III.q23.a3"⟩
abbrev id_III_q23_a4 : ArticulusId := ⟨"III.q23.a4"⟩
abbrev id_III_q24_a1 : ArticulusId := ⟨"III.q24.a1"⟩
abbrev id_III_q24_a2 : ArticulusId := ⟨"III.q24.a2"⟩
abbrev id_III_q24_a3 : ArticulusId := ⟨"III.q24.a3"⟩
abbrev id_III_q24_a4 : ArticulusId := ⟨"III.q24.a4"⟩
abbrev id_III_q25_a1 : ArticulusId := ⟨"III.q25.a1"⟩
abbrev id_III_q25_a2 : ArticulusId := ⟨"III.q25.a2"⟩
abbrev id_III_q25_a3 : ArticulusId := ⟨"III.q25.a3"⟩
abbrev id_III_q25_a4 : ArticulusId := ⟨"III.q25.a4"⟩
abbrev id_III_q25_a5 : ArticulusId := ⟨"III.q25.a5"⟩
abbrev id_III_q25_a6 : ArticulusId := ⟨"III.q25.a6"⟩
abbrev id_III_q26_a1 : ArticulusId := ⟨"III.q26.a1"⟩
abbrev id_III_q26_a2 : ArticulusId := ⟨"III.q26.a2"⟩

/-! ### Canonical Carrier State (`III_Q23_Q26_DeIncarnationeState`) -/

/--
@provenance st_id="III.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Filiatio", "Hypostasis", "Persona", "Suppositum", "Natura", "Virtus", "PerSe", "Simpliciter", "SecundumQuid", "SecundumSe", "Ratio", "Motus", "Esse"]
@english_summary "Open canonical state record for ST III, qq. 23-26 (16 articles). Substantive Thomistic doctrinal laws and Disputatio soundness constraints are intentionally placed in RespondeoBody rather than baked into structure invariants so a Verifier can instantiate over Ω₀ and flip individual fields for counterfeit-satisfiable mutants."
-/
structure III_Q23_Q26_DeIncarnationeState where
  -- Explicit isolated bridge premises (`IP-0231`..`IP-0235`)
  ip : ImplicitPremisesIII_Q23_Q26_DeIncarnatione
  -- Kernel ontological, modal, Trinitarian, and distinction backbones
  U                     : Type
  Ess                   : Type
  ontologia             : OntologiaPrima U
  ordoModalis           : OrdoModalis
  systemaTrinitarium    : SystemaTrinitarium Ess
  distinctioConceptualis : DistinctioReEtRatione Ratio
  -- Designated subjects in `U`
  deus                  : U
  christusUtHomo        : U
  beataVirgo            : U
  imagoChristi          : U
  cruxChristi           : U
  reliquiaSancti        : U
  creaturaRationalis    : U
  homoCumCaritate       : U
  creaturaIrrationalis  : U
  sacerdosVelPropheta   : U
  -- Concept-locked Lexicon witnesses
  esseDivinum           : Esse U
  naturaHumanaChristi   : Natura U
  suppositumVerbi       : Suppositum U
  ratioFiliationis      : Ratio
  -- Qualified predicates for Scholastic `distinguo` resolutions
  predPaternitas        : QualifiedPred U RespectusAdoptionis
  predPraedestSecQuid   : QualifiedPred U RespectusPraedestinationis
  predExemplar          : QualifiedPred U RespectusPraedestinationis
  predCausa             : QualifiedPred U RespectusPraedestinationis
  predAdoratioChristi   : QualifiedPred U RespectusAdorationis
  predTraditioImaginum  : QualifiedPred U RespectusAdorationis
  predCrucisUnio        : QualifiedPred U RespectusAdorationis
  predMediator          : QualifiedPred U RespectusMediationis
  -- Question 23: De adoptione et filiatione Christi (aa. 1-4)
  deoConvenitFiliosAdoptare                       : Prop
  deusInfinitaeBonitatis                          : Prop
  adoptioAdmittitAdHereditatemBeatitudinis        : Prop
  adoptioDivinaFacitIdoneumPerGratiam             : Prop
  adoptioDivinaSuppletIndigentiam                : Prop
  bonaSpiritualiaSimulInIntegroPossidentur        : Prop
  homoExtraneusQuoadGratiamEtGloriam              : Prop
  adoptareConvenitTotiTrinitati                   : Prop
  filiusNaturalisGenitusNonFactus                 : Prop
  filiusAdoptivusFactusPerGratiam                 : Prop
  unitateNaturaeUnaVirtusEtOperatioAdExtra        : Prop
  christusFiliusTotiusTrinitatis                  : Prop
  appropriatioPatriAuctoriFilioExemplariSpiritui  : Prop
  adoptariPropriumRationalisCreaturae             : Prop
  assimilatioVerbo                                : U → ModusAssimilationisVerbo → Prop
  omnisRationalisCreaturaAdoptata                 : Prop
  omnisRationalisCreaturaCapaxAdoptionis          : Prop
  angeliPriusReceperuntAdoptionem                 : Prop
  creaturaIrrationalisAdoptatur                   : Prop
  filiatioConvenitHypostasiNonNaturae             : Prop
  inChristoUnicaPersonaIncreataVerbi              : Prop
  duoSuppositaInChristo                           : Prop
  diciturParticipativeQuodPerSeDicitur            : Prop
  christusFiliusAdoptivus                         : Prop
  christusFiliusNaturalisPerSe                    : Prop
  gratiaHabitualisChristiEffectusFiliationis      : Prop
  servitusRespicitNaturamNonFiliatio              : Prop
  -- Question 24: De praedestinatione Christi (aa. 1-4)
  christusPraedestinatus                          : Prop
  praedestinatioEstPraeordinatioAbAeternoInTempore : Prop
  unioHypostaticaCaditSubPraedestinatione         : Prop
  novitasInMenteDivina                            : Prop
  christusPraedestinatusRationeHumanaeNaturae     : Prop
  humanaNaturaEstFiliusDei                        : Prop
  praedestinatioSecundumApprehensionemSineFieri   : Prop
  christusSecundumQuodHomoPraedestinatus          : Prop
  humanaNaturaNonSemperUnitaVerbo                 : Prop
  christusFiliusDeiSecundumQuodHomo               : Prop
  quilibetHomoPraedestinatusEsseFiliusDei         : Prop
  magisProprieChristusHomoPraedestinatusFiliusDei : Prop
  exemplarQuoadBonumFiliationis                   : Prop
  exemplarQuoadModumGratiae                       : Prop
  exemplatumNonConformeturQuantumAdOmnia          : Prop
  subPraedestinationeCaditEtiamModusEtOrdo        : Prop
  deusDecrevitSalutemPerChristum                  : Prop
  -- Question 25: De adoratione Christi et sacrorum (aa. 1-6)
  honorDebeturTotiReiSubsistenti                  : Prop
  inChristoUnicaPersonaEtHypostasisEtSuppositum   : Prop
  trinitasTresAdoratiUnaCausa                     : Prop
  operatioEstRatioNonObiectumHonoris              : Prop
  adoratioHumanitatisUtResAdorataEstLatria        : Prop
  adoratioHumanitatisRationePerfectionisEstDulia  : Prop
  eademPersonaChristiLatriaEtDulia                : Prop
  caroChristiSeparataAVerboAdoraturLatria         : Prop
  caroChristiSeparataHyperdulia                   : Prop
  latriaHumanitatiNonRationeSuiSedDivinitatis     : Prop
  reverentiaImaginiUtResQuaedam                   : Prop
  adoratioLatriaeImaginiChristiInquantumImago     : Prop
  reverentiaAdCreaturamInsensibilemSecundumSe     : Prop
  imagoInCreaturaRationaliPericulumSistendi       : Prop
  cruxIpsaVenerandaRepraesentationeEtContactu     : Prop
  cruxIpsaAdorandaLatria                          : Prop
  effigiesCrucisAdorandaLatriaUtImago             : Prop
  cruxInEffectuSalutisVirtusDei                   : Prop
  aliaInstrumentaContactuNonImagineCrucis         : Prop
  latriaSoliDeoDebetur                            : Prop
  creaturaRationalisCapaxVenerationisSecundumSe   : Prop
  beataVirgoPuraCreaturaRationalis                : Prop
  cultusBeataeVirginis                            : ModusAdorationis → Prop
  honorMatrisUtImagoInPrototypum                  : Prop
  reliquiaeSanctorumVenerandaeCongruoHonore       : Prop
  cultusReliquiarum                               : ModusAdorationis → Prop
  corporaSanctorumTemplaEtOrganaSpiritusSancti    : Prop
  corporaSanctorumResurrecturaConfigurandaChristo : Prop
  reliquiaeHonoranturPropterAnimamEtDeum          : Prop
  corpusMortuumIdemNumeroSimpliciterCumVivo       : Prop
  corpusMortuumIdemIdentitateMateriae             : Prop
  -- Question 26: De mediatione Christi (aa. 1-2)
  officiumMediatorisConiungereExtremaInMedio      : Prop
  christusReconciliavitPerMortemEtRedemptionem    : Prop
  angeliBoniPrincipaliterMediatores               : Prop
  daemonesBoniMediatores                          : Prop
  spiritusSanctusMediator                         : Prop
  ratioMediiDistareAbUtroqueExtremo               : Prop
  christusSecundumQuodDeusNonDiffertAPatreEtSpiritu : Prop
  christusMediatorSecundumQuodDeus                : Prop
  christusMediatorSecundumQuodHomo                : Prop
  christusHomoDistatADeoEtAbHominibusDignitate    : Prop
  christusHomoConiungitPraeceptisEtSatisfactione  : Prop
  plenitudoGratiaeExDivinitateUnita               : Prop
  auctoritativeDeusSatisfacereUtHomo              : Prop
  -- Many-to-many *Disputatio* predicates
  obiectioHold   : ArticulusId → Nat → Prop
  sedContraHold  : ArticulusId → Nat → Prop
  respondeoHold  : ArticulusId → Prop
  responsioHold  : ArticulusId → Nat → Prop
  nexusResolvit  : NexusDisputationis → Prop

/-! ### Restrictive Core Theses (`RespondeoBody`) -/

/-- Dialectical soundness clause linking `nexusResolvit` edges (including multi-target and
`absorbedInRespondeo` non-bijective edges) to refuted objections. -/
def DisputatioSound (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.refutedPremise⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, i, some j, ModusResolutionis.distinguishedSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i, M.nexusResolvit ⟨a, i, none, ModusResolutionis.absorbedInRespondeo⟩ →
    M.respondeoHold a ∧ ¬ M.obiectioHold a i)

/-- Explicit conjunction of the five Scholastic/Patristic implicit premises `IP-0231..IP-0235`. -/
def ImplicitPremisesActive (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.ip.ip_0231_bonitas_et_operatio_trinitatis_ad_extra ∧
  M.ip.ip_0232_filiatio_hypostasis_et_non_participatio ∧
  M.ip.ip_0233_praedestinatio_apprehensio_et_ordo_termini ∧
  M.ip.ip_0234_adoratio_suppositi_et_motus_imaginis ∧
  M.ip.ip_0235_ratio_medii_et_mediatio_secundum_humanitatem

/-- `III.q23.a1`: It is fitting for God of infinite goodness to adopt sons unto beatitude. -/
def Body_III_q23_a1 (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.deoConvenitFiliosAdoptare ∧
  M.ordoModalis.conveniens M.deoConvenitFiliosAdoptare ∧
  M.deusInfinitaeBonitatis ∧
  M.adoptioAdmittitAdHereditatemBeatitudinis ∧
  M.adoptioDivinaFacitIdoneumPerGratiam ∧
  ¬ M.adoptioDivinaSuppletIndigentiam ∧
  M.bonaSpiritualiaSimulInIntegroPossidentur ∧
  M.homoExtraneusQuoadGratiamEtGloriam ∧
  M.respondeoHold id_III_q23_a1 ∧
  M.sedContraHold id_III_q23_a1 1 ∧
  M.nexusResolvit ⟨id_III_q23_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q23_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q23_a1, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q23.a2`: Adoption belongs to the whole Trinity by unity of nature, virtus, and operation. -/
def Body_III_q23_a2 (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.adoptareConvenitTotiTrinitati ∧
  M.filiusNaturalisGenitusNonFactus ∧
  M.filiusAdoptivusFactusPerGratiam ∧
  M.unitateNaturaeUnaVirtusEtOperatioAdExtra ∧
  ¬ M.christusFiliusTotiusTrinitatis ∧
  M.appropriatioPatriAuctoriFilioExemplariSpiritui ∧
  ¬ M.predPaternitas.simpliciter M.deus ∧
  M.predPaternitas.secundumQuid RespectusAdoptionis.quoadPatremNaturalem M.deus ∧
  M.predPaternitas.secundumQuid RespectusAdoptionis.quoadPatremAdoptionis M.deus ∧
  M.respondeoHold id_III_q23_a2 ∧
  M.sedContraHold id_III_q23_a2 1 ∧
  M.nexusResolvit ⟨id_III_q23_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q23_a2, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q23_a2, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q23.a3`: Adoption is proper to the rational creature capable of grace and charity. -/
def Body_III_q23_a3 (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.adoptariPropriumRationalisCreaturae ∧
  M.assimilatioVerbo M.creaturaIrrationalis ModusAssimilationisVerbo.secundumRationemFormae ∧
  M.assimilatioVerbo M.creaturaRationalis ModusAssimilationisVerbo.secundumIntellectualitatem ∧
  M.assimilatioVerbo M.homoCumCaritate ModusAssimilationisVerbo.secundumUnitatemGratiaeEtCaritatis ∧
  ¬ M.omnisRationalisCreaturaAdoptata ∧
  M.omnisRationalisCreaturaCapaxAdoptionis ∧
  M.angeliPriusReceperuntAdoptionem ∧
  ¬ M.creaturaIrrationalisAdoptatur ∧
  M.respondeoHold id_III_q23_a3 ∧
  M.sedContraHold id_III_q23_a3 1 ∧
  M.nexusResolvit ⟨id_III_q23_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q23_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q23_a3, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q23.a4`: Christ cannot be called an adopted Son of God, even as man. -/
def Body_III_q23_a4 (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.filiatioConvenitHypostasiNonNaturae ∧
  M.distinctioConceptualis.idemRe ⟨"persona"⟩ ⟨"hypostasis"⟩ ∧
  M.distinctioConceptualis.differensRatione ⟨"hypostasis"⟩ ⟨"natura"⟩ ∧
  M.inChristoUnicaPersonaIncreataVerbi ∧
  ¬ M.duoSuppositaInChristo ∧
  ¬ M.diciturParticipativeQuodPerSeDicitur ∧
  ¬ M.christusFiliusAdoptivus ∧
  M.christusFiliusNaturalisPerSe ∧
  M.gratiaHabitualisChristiEffectusFiliationis ∧
  M.servitusRespicitNaturamNonFiliatio ∧
  M.respondeoHold id_III_q23_a4 ∧
  M.sedContraHold id_III_q23_a4 1 ∧
  M.nexusResolvit ⟨id_III_q23_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q23_a4, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q23_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q24.a1`: It is befitting that Christ was predestinated in respect of the hypostatic union. -/
def Body_III_q24_a1 (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.christusPraedestinatus ∧
  M.praedestinatioEstPraeordinatioAbAeternoInTempore ∧
  M.unioHypostaticaCaditSubPraedestinatione ∧
  ¬ M.novitasInMenteDivina ∧
  M.christusPraedestinatusRationeHumanaeNaturae ∧
  ¬ M.humanaNaturaEstFiliusDei ∧
  M.praedestinatioSecundumApprehensionemSineFieri ∧
  M.ordoModalis.conveniens M.unioHypostaticaCaditSubPraedestinatione ∧
  M.respondeoHold id_III_q24_a1 ∧
  M.sedContraHold id_III_q24_a1 1 ∧
  M.nexusResolvit ⟨id_III_q24_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q24_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q24_a1, 3, some 3, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q24.a2`: "Christ as man was predestinated to be the Son of God" is true in the ratio of
the act and by susceptibility of human nature. -/
def Body_III_q24_a2 (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.christusSecundumQuodHomoPraedestinatus ∧
  M.humanaNaturaNonSemperUnitaVerbo ∧
  ¬ M.christusFiliusDeiSecundumQuodHomo ∧
  ¬ M.quilibetHomoPraedestinatusEsseFiliusDei ∧
  M.magisProprieChristusHomoPraedestinatusFiliusDei ∧
  ¬ M.predPraedestSecQuid.simpliciter M.christusUtHomo ∧
  ¬ M.predPraedestSecQuid.secundumQuid RespectusPraedestinationis.quoadIdQuodMaterialiter M.christusUtHomo ∧
  M.predPraedestSecQuid.secundumQuid RespectusPraedestinationis.quoadPropriamRationemActus M.christusUtHomo ∧
  ¬ M.predPraedestSecQuid.secundumQuid RespectusPraedestinationis.quoadCausamNaturae M.christusUtHomo ∧
  M.predPraedestSecQuid.secundumQuid RespectusPraedestinationis.quoadSusceptibilitatemNaturae M.christusUtHomo ∧
  M.respondeoHold id_III_q24_a2 ∧
  M.sedContraHold id_III_q24_a2 1 ∧
  M.nexusResolvit ⟨id_III_q24_a2, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q24_a2, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q24_a2, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q24.a3` [NON-BIJ]: Christ's predestination is the exemplar of ours in its term and mode
of grace (not in the single eternal act). 3 OBJ, 1 SC, 2 RES (`RES_1->OBJ_1`; `RES_2->OBJ_1,2,3`). -/
def Body_III_q24_a3 (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  ¬ M.predExemplar.simpliciter M.christusUtHomo ∧
  ¬ M.predExemplar.secundumQuid RespectusPraedestinationis.quoadActumPraedestinantis M.christusUtHomo ∧
  M.predExemplar.secundumQuid RespectusPraedestinationis.quoadTerminumEtEffectum M.christusUtHomo ∧
  M.exemplarQuoadBonumFiliationis ∧
  M.exemplarQuoadModumGratiae ∧
  M.exemplatumNonConformeturQuantumAdOmnia ∧
  M.respondeoHold id_III_q24_a3 ∧
  M.sedContraHold id_III_q24_a3 1 ∧
  M.nexusResolvit ⟨id_III_q24_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q24_a3, 1, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q24_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q24_a3, 3, some 2, ModusResolutionis.refutedPremise⟩ ∧
  ¬ M.responsioHold id_III_q24_a3 3

/-- `III.q24.a4` [NON-BIJ]: Christ's predestination is the cause of ours in its term and ordered
means (not in the eternal act). 3 OBJ, 1 SC, 2 RES (`RES_1->OBJ_1`, `RES_2->OBJ_3`, `DirectResp:OBJ_2`). -/
def Body_III_q24_a4 (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  ¬ M.predCausa.simpliciter M.christusUtHomo ∧
  ¬ M.predCausa.secundumQuid RespectusPraedestinationis.quoadActumPraedestinantis M.christusUtHomo ∧
  M.predCausa.secundumQuid RespectusPraedestinationis.quoadTerminumEtEffectum M.christusUtHomo ∧
  M.subPraedestinationeCaditEtiamModusEtOrdo ∧
  M.deusDecrevitSalutemPerChristum ∧
  M.respondeoHold id_III_q24_a4 ∧
  M.sedContraHold id_III_q24_a4 1 ∧
  M.nexusResolvit ⟨id_III_q24_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q24_a4, 2, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
  M.nexusResolvit ⟨id_III_q24_a4, 3, some 2, ModusResolutionis.refutedPremise⟩ ∧
  (∀ j m, ¬ M.nexusResolvit ⟨id_III_q24_a4, 2, some j, m⟩) ∧
  ¬ M.responsioHold id_III_q24_a4 3

/-- `III.q25.a1`: Christ's Godhead and humanity receive one adoration on the part of the single
subsisting Person adored, while admitting distinct causes of honor. -/
def Body_III_q25_a1 (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.honorDebeturTotiReiSubsistenti ∧
  M.inChristoUnicaPersonaEtHypostasisEtSuppositum ∧
  M.trinitasTresAdoratiUnaCausa ∧
  M.operatioEstRatioNonObiectumHonoris ∧
  ¬ M.predAdoratioChristi.simpliciter M.christusUtHomo ∧
  M.predAdoratioChristi.secundumQuid RespectusAdorationis.quoadHypostasimAdoratam M.christusUtHomo ∧
  M.predAdoratioChristi.secundumQuid RespectusAdorationis.quoadCausasHonoris M.christusUtHomo ∧
  M.respondeoHold id_III_q25_a1 ∧
  M.sedContraHold id_III_q25_a1 1 ∧
  M.nexusResolvit ⟨id_III_q25_a1, 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q25_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q25_a1, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q25.a2` [NON-BIJ]: Christ's humanity is adored with `latria` as united to the Word (the
subsisting thing adored), and with `dulia` in respect of its created grace. 3 OBJ, 1 SC, 1 RES
(`RES_1->OBJ_1`, `DirectResp:OBJ_2,OBJ_3`). -/
def Body_III_q25_a2 (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.adoratioHumanitatisUtResAdorataEstLatria ∧
  M.adoratioHumanitatisRationePerfectionisEstDulia ∧
  M.eademPersonaChristiLatriaEtDulia ∧
  ¬ M.caroChristiSeparataAVerboAdoraturLatria ∧
  M.caroChristiSeparataHyperdulia ∧
  M.latriaHumanitatiNonRationeSuiSedDivinitatis ∧
  M.respondeoHold id_III_q25_a2 ∧
  M.sedContraHold id_III_q25_a2 1 ∧
  M.nexusResolvit ⟨id_III_q25_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q25_a2, 2, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
  M.nexusResolvit ⟨id_III_q25_a2, 3, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
  (∀ j m, ¬ M.nexusResolvit ⟨id_III_q25_a2, 2, some j, m⟩) ∧
  (∀ j m, ¬ M.nexusResolvit ⟨id_III_q25_a2, 3, some j, m⟩) ∧
  ¬ M.responsioHold id_III_q25_a2 2 ∧
  ¬ M.responsioHold id_III_q25_a2 3

/-- `III.q25.a3`: Christ's image is adored with `latria` solely *inquantum imago* via numerical
identity of the soul's movement to prototype, never *ut res quaedam*. -/
def Body_III_q25_a3 (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.distinctioConceptualis.idemRe ⟨"motus_in_imaginem"⟩ ⟨"motus_in_prototypum"⟩ ∧
  M.distinctioConceptualis.differensRatione ⟨"imago_ut_res"⟩ ⟨"imago_ut_imago"⟩ ∧
  ¬ M.reverentiaImaginiUtResQuaedam ∧
  M.adoratioLatriaeImaginiChristiInquantumImago ∧
  ¬ M.reverentiaAdCreaturamInsensibilemSecundumSe ∧
  M.imagoInCreaturaRationaliPericulumSistendi ∧
  ¬ M.predTraditioImaginum.simpliciter M.imagoChristi ∧
  ¬ M.predTraditioImaginum.secundumQuid RespectusAdorationis.quoadTraditionemScriptam M.imagoChristi ∧
  M.predTraditioImaginum.secundumQuid RespectusAdorationis.quoadTraditionemApostolicam M.imagoChristi ∧
  M.respondeoHold id_III_q25_a3 ∧
  M.sedContraHold id_III_q25_a3 1 ∧
  M.nexusResolvit ⟨id_III_q25_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q25_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q25_a3, 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q25_a3, 4, some 4, ModusResolutionis.distinguishedSecundumQuid⟩

/-- `III.q25.a4`: Christ's true cross is worshipped with `latria` by representation and contact;
effigies of the cross are worshipped with `latria` as images of Christ. -/
def Body_III_q25_a4 (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.cruxIpsaVenerandaRepraesentationeEtContactu ∧
  M.cruxIpsaAdorandaLatria ∧
  M.effigiesCrucisAdorandaLatriaUtImago ∧
  M.cruxInEffectuSalutisVirtusDei ∧
  M.aliaInstrumentaContactuNonImagineCrucis ∧
  ¬ M.predCrucisUnio.simpliciter M.cruxChristi ∧
  ¬ M.predCrucisUnio.secundumQuid RespectusAdorationis.quoadUnitionemInPersona M.cruxChristi ∧
  M.predCrucisUnio.secundumQuid RespectusAdorationis.quoadRepraesentationemEtContactum M.cruxChristi ∧
  M.respondeoHold id_III_q25_a4 ∧
  M.sedContraHold id_III_q25_a4 1 ∧
  M.nexusResolvit ⟨id_III_q25_a4, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q25_a4, 2, some 2, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q25_a4, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q25.a5`: As a mere rational creature, the Mother of God receives `hyperdulia` rather
than `latria`. -/
def Body_III_q25_a5 (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.latriaSoliDeoDebetur ∧
  M.creaturaRationalisCapaxVenerationisSecundumSe ∧
  M.beataVirgoPuraCreaturaRationalis ∧
  ¬ M.cultusBeataeVirginis ModusAdorationis.latria ∧
  M.cultusBeataeVirginis ModusAdorationis.hyperdulia ∧
  ¬ M.honorMatrisUtImagoInPrototypum ∧
  M.respondeoHold id_III_q25_a5 ∧
  M.sedContraHold id_III_q25_a5 1 ∧
  M.nexusResolvit ⟨id_III_q25_a5, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q25_a5, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q25_a5, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q25.a6`: Saints' relics are due fitting veneration (`dulia`, never `latria`) in honor
of the saints' souls and God, and by identity of matter ordered to resurrection. -/
def Body_III_q25_a6 (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.reliquiaeSanctorumVenerandaeCongruoHonore ∧
  M.cultusReliquiarum ModusAdorationis.dulia ∧
  ¬ M.cultusReliquiarum ModusAdorationis.latria ∧
  M.corporaSanctorumTemplaEtOrganaSpiritusSancti ∧
  M.corporaSanctorumResurrecturaConfigurandaChristo ∧
  M.reliquiaeHonoranturPropterAnimamEtDeum ∧
  ¬ M.corpusMortuumIdemNumeroSimpliciterCumVivo ∧
  M.corpusMortuumIdemIdentitateMateriae ∧
  M.respondeoHold id_III_q25_a6 ∧
  M.sedContraHold id_III_q25_a6 1 ∧
  M.nexusResolvit ⟨id_III_q25_a6, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q25_a6, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q25_a6, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q26.a1`: Christ alone is the perfect Mediator of God and men; prophets, priests, and
good angels act only *secundum quid* (dispositively and ministerially). -/
def Body_III_q26_a1 (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.officiumMediatorisConiungereExtremaInMedio ∧
  M.predMediator.simpliciter M.christusUtHomo ∧
  M.predMediator.secundumQuid RespectusMediationis.quoadPrincipalemEtPerfectivum M.christusUtHomo ∧
  M.christusReconciliavitPerMortemEtRedemptionem ∧
  ¬ M.predMediator.simpliciter M.sacerdosVelPropheta ∧
  M.predMediator.secundumQuid RespectusMediationis.quoadDispositivumEtMinisteriale M.sacerdosVelPropheta ∧
  ¬ M.angeliBoniPrincipaliterMediatores ∧
  ¬ M.daemonesBoniMediatores ∧
  ¬ M.spiritusSanctusMediator ∧
  M.respondeoHold id_III_q26_a1 ∧
  M.sedContraHold id_III_q26_a1 1 ∧
  M.nexusResolvit ⟨id_III_q26_a1, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q26_a1, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q26_a1, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q26.a2`: Christ is Mediator *secundum quod homo* (distant from God in nature and from
men in fullness of grace and glory), not *secundum quod Deus*. -/
def Body_III_q26_a2 (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  M.ratioMediiDistareAbUtroqueExtremo ∧
  M.christusSecundumQuodDeusNonDiffertAPatreEtSpiritu ∧
  ¬ M.christusMediatorSecundumQuodDeus ∧
  M.christusMediatorSecundumQuodHomo ∧
  M.christusHomoDistatADeoEtAbHominibusDignitate ∧
  M.christusHomoConiungitPraeceptisEtSatisfactione ∧
  M.plenitudoGratiaeExDivinitateUnita ∧
  M.auctoritativeDeusSatisfacereUtHomo ∧
  M.respondeoHold id_III_q26_a2 ∧
  M.sedContraHold id_III_q26_a2 1 ∧
  M.nexusResolvit ⟨id_III_q26_a2, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q26_a2, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q26_a2, 3, some 3, ModusResolutionis.refutedPremise⟩

/-- Master restrictive conjunction encoding the authentic *Respondeo* doctrine of all 16 articles
in `III_Q23_Q26_DeIncarnatione`, explicitly gated on `ImplicitPremisesActive` (`IP-0231..IP-0235`)
and `DisputatioSound`. Negating any doctrinal thesis, `ip` premise, or dialectical edge yields
a counterfeit-satisfiable mutant witnessing `Mutant M ∧ ¬ RespondeoBody M`. -/
def RespondeoBody (M : III_Q23_Q26_DeIncarnationeState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioSound M ∧
  Body_III_q23_a1 M ∧
  Body_III_q23_a2 M ∧
  Body_III_q23_a3 M ∧
  Body_III_q23_a4 M ∧
  Body_III_q24_a1 M ∧
  Body_III_q24_a2 M ∧
  Body_III_q24_a3 M ∧
  Body_III_q24_a4 M ∧
  Body_III_q25_a1 M ∧
  Body_III_q25_a2 M ∧
  Body_III_q25_a3 M ∧
  Body_III_q25_a4 M ∧
  Body_III_q25_a5 M ∧
  Body_III_q25_a6 M ∧
  Body_III_q26_a1 M ∧
  Body_III_q26_a2 M

/-! ### Sixteen Proved Article Theorems (`ST III, qq. 23–26`) -/

/--
@provenance st_id="III.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Possibile", "Beatitudo", "Filiatio", "Gratia"]
@english_summary "Whether it is fitting that God should adopt sons. Proves divine adoption fittingly and possibly admits rational creatures to the non-rivalrous spiritual inheritance of beatitude via grace (IP-0231), refuting all three objections."
-/
theorem thm_III_q23_a1 (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0231_bonitas_et_operatio_trinitatis_ad_extra ∧
    M.deoConvenitFiliosAdoptare ∧
    M.ordoModalis.possibile M.deoConvenitFiliosAdoptare ∧
    M.deusInfinitaeBonitatis ∧
    M.adoptioAdmittitAdHereditatemBeatitudinis ∧
    M.adoptioDivinaFacitIdoneumPerGratiam ∧
    ¬ M.adoptioDivinaSuppletIndigentiam ∧
    M.bonaSpiritualiaSimulInIntegroPossidentur ∧
    M.homoExtraneusQuoadGratiamEtGloriam ∧
    M.sedContraHold id_III_q23_a1 1 ∧
    ¬ M.obiectioHold id_III_q23_a1 1 ∧
    ¬ M.obiectioHold id_III_q23_a1 2 ∧
    ¬ M.obiectioHold id_III_q23_a1 3 := by
  rcases hB with ⟨hIP, hDisp, h23_1, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h23_1 with ⟨hConv, hMod, hBon, hHer, hIdon, hNotInd, hSpir, hExt, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hConv, M.ordoModalis.conv_impl_poss _ hMod, hBon, hHer, hIdon, hNotInd, hSpir, hExt,
         hSC, (hRef id_III_q23_a1 1 1 hE1).2, (hRef id_III_q23_a1 2 2 hE2).2,
         (hRef id_III_q23_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q23.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "EssentiaDivina", "PersonaDivina", "Simpliciter", "SecundumQuid"]
@english_summary "Whether it is fitting that the whole Trinity should adopt. Proves ad extra adoption belongs to the whole Trinity by numerical unity of nature, virtus, and operation (IP-0231, SystemaTrinitarium), distinguishing natural from adoptive fatherhood in ad 2 and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q23_a2 (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0231_bonitas_et_operatio_trinitatis_ad_extra ∧
    M.adoptareConvenitTotiTrinitati ∧
    M.filiusNaturalisGenitusNonFactus ∧
    M.filiusAdoptivusFactusPerGratiam ∧
    M.unitateNaturaeUnaVirtusEtOperatioAdExtra ∧
    (∀ p q : PersonaDivina,
      M.systemaTrinitarium.essentiaPersonae p = M.systemaTrinitarium.essentiaPersonae q) ∧
    ¬ M.christusFiliusTotiusTrinitatis ∧
    M.appropriatioPatriAuctoriFilioExemplariSpiritui ∧
    (¬ M.predPaternitas.simpliciter M.deus ∧
     M.predPaternitas.secundumQuid RespectusAdoptionis.quoadPatremAdoptionis M.deus) ∧
    M.predPaternitas.secundumQuid RespectusAdoptionis.quoadPatremNaturalem M.deus ∧
    M.sedContraHold id_III_q23_a2 1 ∧
    ¬ M.obiectioHold id_III_q23_a2 1 ∧
    ¬ M.obiectioHold id_III_q23_a2 2 ∧
    ¬ M.obiectioHold id_III_q23_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, h23_2, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h23_2 with ⟨hTot, hNat, hAd, hUnit, hNotChr, hApp, hNotSimp, hSecNat, hSecAd, _, hSC, hE1, hE2, hE3⟩
  refine ⟨hIP1, hTot, hNat, hAd, hUnit, ?_, hNotChr, hApp,
         distinguo_simpliciter_secundumQuid M.predPaternitas M.deus
           RespectusAdoptionis.quoadPatremAdoptionis hNotSimp hSecAd,
         hSecNat, hSC,
         (hRef id_III_q23_a2 1 1 hE1).2,
         (hDist id_III_q23_a2 2 2 hE2).2,
         (hRef id_III_q23_a2 3 3 hE3).2⟩
  intro p q
  rw [M.systemaTrinitarium.idemReCumEssentia p, M.systemaTrinitarium.idemReCumEssentia q]

/--
@provenance st_id="III.q23.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Filiatio", "Natura", "Gratia", "Participatio"]
@english_summary "Whether it is proper to the rational nature to be adopted. Proves adoption belongs exclusively to rational creatures capable of grace and perfected by charity (IP-0231), distinguishing three modes of assimilation to the Eternal Word and refuting all three objections."
-/
theorem thm_III_q23_a3 (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0231_bonitas_et_operatio_trinitatis_ad_extra ∧
    M.adoptariPropriumRationalisCreaturae ∧
    M.assimilatioVerbo M.creaturaIrrationalis ModusAssimilationisVerbo.secundumRationemFormae ∧
    M.assimilatioVerbo M.creaturaRationalis ModusAssimilationisVerbo.secundumIntellectualitatem ∧
    M.assimilatioVerbo M.homoCumCaritate ModusAssimilationisVerbo.secundumUnitatemGratiaeEtCaritatis ∧
    ¬ M.omnisRationalisCreaturaAdoptata ∧
    M.omnisRationalisCreaturaCapaxAdoptionis ∧
    M.angeliPriusReceperuntAdoptionem ∧
    ¬ M.creaturaIrrationalisAdoptatur ∧
    M.sedContraHold id_III_q23_a3 1 ∧
    ¬ M.obiectioHold id_III_q23_a3 1 ∧
    ¬ M.obiectioHold id_III_q23_a3 2 ∧
    ¬ M.obiectioHold id_III_q23_a3 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, h23_3, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h23_3 with ⟨hProp, hIrr, hRat, hCar, hNotAll, hCap, hAng, hNotIrr, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hProp, hIrr, hRat, hCar, hNotAll, hCap, hAng, hNotIrr, hSC,
         (hRef id_III_q23_a3 1 1 hE1).2,
         (hRef id_III_q23_a3 2 2 hE2).2,
         (hRef id_III_q23_a3 3 3 hE3).2⟩

/--
@provenance st_id="III.q23.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Filiatio", "Hypostasis", "Persona", "Suppositum", "Natura", "PerSe", "IdemRe", "DifferensRatione"]
@english_summary "Whether Christ as man is the adopted Son of God. Proves Christ is nowise an adopted Son because filiation belongs properly to the single uncreated hypostasis/person rather than nature and per se excludes participative predication (IP-0232), refuting all three objections."
-/
theorem thm_III_q23_a4 (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0232_filiatio_hypostasis_et_non_participatio ∧
    M.filiatioConvenitHypostasiNonNaturae ∧
    (M.distinctioConceptualis.idemRe ⟨"persona"⟩ ⟨"hypostasis"⟩ ∧
     M.distinctioConceptualis.differensRatione ⟨"hypostasis"⟩ ⟨"natura"⟩) ∧
    M.inChristoUnicaPersonaIncreataVerbi ∧
    ¬ M.duoSuppositaInChristo ∧
    ¬ M.diciturParticipativeQuodPerSeDicitur ∧
    ¬ M.christusFiliusAdoptivus ∧
    M.christusFiliusNaturalisPerSe ∧
    M.gratiaHabitualisChristiEffectusFiliationis ∧
    M.servitusRespicitNaturamNonFiliatio ∧
    M.sedContraHold id_III_q23_a4 1 ∧
    ¬ M.obiectioHold id_III_q23_a4 1 ∧
    ¬ M.obiectioHold id_III_q23_a4 2 ∧
    ¬ M.obiectioHold id_III_q23_a4 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, h23_4, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h23_4 with ⟨hHyp, hIdem, hDiff, hUnic, hNotDuo, hNotPart, hNotAd, hNatPS, hGrat, hServ, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP2, hHyp, ⟨hIdem, hDiff⟩, hUnic, hNotDuo, hNotPart, hNotAd, hNatPS, hGrat, hServ, hSC,
         (hRef id_III_q23_a4 1 1 hE1).2,
         (hRef id_III_q23_a4 2 2 hE2).2,
         (hRef id_III_q23_a4 3 3 hE3).2⟩

/--
@provenance st_id="III.q24.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Persona", "Natura", "UnioHypostatica", "Gratia", "Conveniens", "Possibile"]
@english_summary "Whether it is befitting that Christ should be predestinated. Proves the hypostatic union falls under eternal divine pre-ordination without novelty in God, attributed to Christ's Person by reason of human nature (IP-0233), distinguishing OBJ_3 in RES_3 and refuting OBJ_1 and OBJ_2."
-/
theorem thm_III_q24_a1 (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0233_praedestinatio_apprehensio_et_ordo_termini ∧
    M.christusPraedestinatus ∧
    M.praedestinatioEstPraeordinatioAbAeternoInTempore ∧
    M.unioHypostaticaCaditSubPraedestinatione ∧
    M.ordoModalis.possibile M.unioHypostaticaCaditSubPraedestinatione ∧
    ¬ M.novitasInMenteDivina ∧
    M.christusPraedestinatusRationeHumanaeNaturae ∧
    ¬ M.humanaNaturaEstFiliusDei ∧
    M.praedestinatioSecundumApprehensionemSineFieri ∧
    M.sedContraHold id_III_q24_a1 1 ∧
    ¬ M.obiectioHold id_III_q24_a1 1 ∧
    ¬ M.obiectioHold id_III_q24_a1 2 ∧
    ¬ M.obiectioHold id_III_q24_a1 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, h24_1, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h24_1 with ⟨hPred, hPrae, hUnio, hNotNov, hRat, hNotHum, hApp, hConv, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hPred, hPrae, hUnio, M.ordoModalis.conv_impl_poss _ hConv, hNotNov, hRat, hNotHum,
         hApp, hSC,
         (hRef id_III_q24_a1 1 1 hE1).2,
         (hRef id_III_q24_a1 2 2 hE2).2,
         (hDist id_III_q24_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q24.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Persona", "Simpliciter", "SecundumQuid"]
@english_summary "Whether 'Christ as man was predestinated to be the Son of God' is true. Proves the proposition true in respect of the ratio of the act and human nature's susceptibility to union (IP-0233), distinguishing OBJ_1 and OBJ_2 secundum quid and refuting OBJ_3."
-/
theorem thm_III_q24_a2 (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0233_praedestinatio_apprehensio_et_ordo_termini ∧
    M.christusSecundumQuodHomoPraedestinatus ∧
    M.humanaNaturaNonSemperUnitaVerbo ∧
    ¬ M.christusFiliusDeiSecundumQuodHomo ∧
    ¬ M.quilibetHomoPraedestinatusEsseFiliusDei ∧
    M.magisProprieChristusHomoPraedestinatusFiliusDei ∧
    (¬ M.predPraedestSecQuid.simpliciter M.christusUtHomo ∧
     M.predPraedestSecQuid.secundumQuid RespectusPraedestinationis.quoadPropriamRationemActus M.christusUtHomo) ∧
    ¬ M.predPraedestSecQuid.secundumQuid RespectusPraedestinationis.quoadIdQuodMaterialiter M.christusUtHomo ∧
    ¬ M.predPraedestSecQuid.secundumQuid RespectusPraedestinationis.quoadCausamNaturae M.christusUtHomo ∧
    M.predPraedestSecQuid.secundumQuid RespectusPraedestinationis.quoadSusceptibilitatemNaturae M.christusUtHomo ∧
    M.sedContraHold id_III_q24_a2 1 ∧
    ¬ M.obiectioHold id_III_q24_a2 1 ∧
    ¬ M.obiectioHold id_III_q24_a2 2 ∧
    ¬ M.obiectioHold id_III_q24_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, h24_2, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h24_2 with ⟨hChr, hHum, hNotFil, hNotQuil, hMag, hNotSimp, hNotMat, hAct, hNotCau, hSusc, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hChr, hHum, hNotFil, hNotQuil, hMag,
         distinguo_simpliciter_secundumQuid M.predPraedestSecQuid M.christusUtHomo
           RespectusPraedestinationis.quoadPropriamRationemActus hNotSimp hAct,
         hNotMat, hNotCau, hSusc, hSC,
         (hDist id_III_q24_a2 1 1 hE1).2,
         (hDist id_III_q24_a2 2 2 hE2).2,
         (hRef id_III_q24_a2 3 3 hE3).2⟩

/--
@provenance st_id="III.q24.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "CausaExemplaris", "Filiatio", "Gratia", "Simpliciter", "SecundumQuid"]
@english_summary "Whether Christ's predestination is the exemplar of ours. Proves it is our exemplar as to term and mode of grace (though not as to the single eternal act, IP-0233), explicitly representing the non-bijective Disputatio (3 OBJ, 1 SC, 2 RES with RES_1->OBJ_1 and RES_2->OBJ_1,OBJ_2,OBJ_3)."
-/
theorem thm_III_q24_a3 (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0233_praedestinatio_apprehensio_et_ordo_termini ∧
    (¬ M.predExemplar.simpliciter M.christusUtHomo ∧
     M.predExemplar.secundumQuid RespectusPraedestinationis.quoadTerminumEtEffectum M.christusUtHomo) ∧
    ¬ M.predExemplar.secundumQuid RespectusPraedestinationis.quoadActumPraedestinantis M.christusUtHomo ∧
    M.exemplarQuoadBonumFiliationis ∧
    M.exemplarQuoadModumGratiae ∧
    M.exemplatumNonConformeturQuantumAdOmnia ∧
    M.sedContraHold id_III_q24_a3 1 ∧
    M.nexusResolvit ⟨id_III_q24_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q24_a3, 1, some 2, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q24_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
    M.nexusResolvit ⟨id_III_q24_a3, 3, some 2, ModusResolutionis.refutedPremise⟩ ∧
    ¬ M.responsioHold id_III_q24_a3 3 ∧
    ¬ M.obiectioHold id_III_q24_a3 1 ∧
    ¬ M.obiectioHold id_III_q24_a3 2 ∧
    ¬ M.obiectioHold id_III_q24_a3 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, h24_3, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h24_3 with ⟨hNotSimp, hNotAct, hTerm, hBon, hMod, hNonConf, _, hSC, hE11, hE12, hE22, hE32, hNoR3⟩
  exact ⟨hIP3,
         distinguo_simpliciter_secundumQuid M.predExemplar M.christusUtHomo
           RespectusPraedestinationis.quoadTerminumEtEffectum hNotSimp hTerm,
         hNotAct, hBon, hMod, hNonConf, hSC, hE11, hE12, hE22, hE32, hNoR3,
         (hRef id_III_q24_a3 1 1 hE11).2,
         (hRef id_III_q24_a3 2 2 hE22).2,
         (hRef id_III_q24_a3 3 2 hE32).2⟩

/--
@provenance st_id="III.q24.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Simpliciter", "SecundumQuid", "CausaEfficiens"]
@english_summary "Whether Christ's predestination is the cause of ours. Proves it is the cause on the part of the term and ordered mode of salvation (not on the part of the eternal act, IP-0233), explicitly representing the non-bijective Disputatio (3 OBJ, 1 SC, 2 RES with RES_1->OBJ_1, RES_2->OBJ_3, and OBJ_2 absorbed directly in Respondeo)."
-/
theorem thm_III_q24_a4 (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0233_praedestinatio_apprehensio_et_ordo_termini ∧
    (¬ M.predCausa.simpliciter M.christusUtHomo ∧
     M.predCausa.secundumQuid RespectusPraedestinationis.quoadTerminumEtEffectum M.christusUtHomo) ∧
    ¬ M.predCausa.secundumQuid RespectusPraedestinationis.quoadActumPraedestinantis M.christusUtHomo ∧
    M.subPraedestinationeCaditEtiamModusEtOrdo ∧
    M.deusDecrevitSalutemPerChristum ∧
    M.respondeoHold id_III_q24_a4 ∧
    M.sedContraHold id_III_q24_a4 1 ∧
    M.nexusResolvit ⟨id_III_q24_a4, 2, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
    (∀ j m, ¬ M.nexusResolvit ⟨id_III_q24_a4, 2, some j, m⟩) ∧
    ¬ M.responsioHold id_III_q24_a4 3 ∧
    ¬ M.obiectioHold id_III_q24_a4 1 ∧
    ¬ M.obiectioHold id_III_q24_a4 2 ∧
    ¬ M.obiectioHold id_III_q24_a4 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, h24_4, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _, hAbs⟩
  rcases h24_4 with ⟨hNotSimp, hNotAct, hTerm, hModOrd, hDec, hResp, hSC, hE11, hE2None, hE32, hNo2Some, hNoR3⟩
  exact ⟨hIP3,
         distinguo_simpliciter_secundumQuid M.predCausa M.christusUtHomo
           RespectusPraedestinationis.quoadTerminumEtEffectum hNotSimp hTerm,
         hNotAct, hModOrd, hDec, hResp, hSC, hE2None, hNo2Some, hNoR3,
         (hRef id_III_q24_a4 1 1 hE11).2,
         (hAbs id_III_q24_a4 2 hE2None).2,
         (hRef id_III_q24_a4 3 2 hE32).2⟩

/--
@provenance st_id="III.q25.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Suppositum", "Hypostasis", "Persona", "Simpliciter", "SecundumSe", "Virtus"]
@english_summary "Whether Christ's humanity and Godhead are to be adored with the same adoration. Proves one adoration on the part of the single subsisting hypostasis/suppositum while distinguishing multiple causes of honor (IP-0234), distinguishing OBJ_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q25_a1 (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0234_adoratio_suppositi_et_motus_imaginis ∧
    M.honorDebeturTotiReiSubsistenti ∧
    M.inChristoUnicaPersonaEtHypostasisEtSuppositum ∧
    M.trinitasTresAdoratiUnaCausa ∧
    M.operatioEstRatioNonObiectumHonoris ∧
    (¬ M.predAdoratioChristi.simpliciter M.christusUtHomo ∧
     M.predAdoratioChristi.secundumQuid RespectusAdorationis.quoadHypostasimAdoratam M.christusUtHomo) ∧
    M.predAdoratioChristi.secundumQuid RespectusAdorationis.quoadCausasHonoris M.christusUtHomo ∧
    M.sedContraHold id_III_q25_a1 1 ∧
    ¬ M.obiectioHold id_III_q25_a1 1 ∧
    ¬ M.obiectioHold id_III_q25_a1 2 ∧
    ¬ M.obiectioHold id_III_q25_a1 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, h25_1, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h25_1 with ⟨hTot, hUnic, hTrin, hOp, hNotSimp, hHyp, hCaus, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hTot, hUnic, hTrin, hOp,
         distinguo_simpliciter_secundumQuid M.predAdoratioChristi M.christusUtHomo
           RespectusAdorationis.quoadHypostasimAdoratam hNotSimp hHyp,
         hCaus, hSC,
         (hDist id_III_q25_a1 1 1 hE1).2,
         (hRef id_III_q25_a1 2 2 hE2).2,
         (hRef id_III_q25_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q25.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Persona", "Hypostasis", "Ratio"]
@english_summary "Whether Christ's humanity should be adored with the adoration of latria. Proves latria is due to Christ's flesh as united to the Word (dulia by reason of created grace, hyperdulia if considered in abstraction), explicitly representing the non-bijective Disputatio (3 OBJ, 1 SC, 1 RES with RES_1->OBJ_1 and OBJ_2, OBJ_3 absorbed in Respondeo)."
-/
theorem thm_III_q25_a2 (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0234_adoratio_suppositi_et_motus_imaginis ∧
    M.adoratioHumanitatisUtResAdorataEstLatria ∧
    M.adoratioHumanitatisRationePerfectionisEstDulia ∧
    M.eademPersonaChristiLatriaEtDulia ∧
    ¬ M.caroChristiSeparataAVerboAdoraturLatria ∧
    M.caroChristiSeparataHyperdulia ∧
    M.latriaHumanitatiNonRationeSuiSedDivinitatis ∧
    M.respondeoHold id_III_q25_a2 ∧
    M.sedContraHold id_III_q25_a2 1 ∧
    M.nexusResolvit ⟨id_III_q25_a2, 2, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
    M.nexusResolvit ⟨id_III_q25_a2, 3, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
    (∀ j m, ¬ M.nexusResolvit ⟨id_III_q25_a2, 2, some j, m⟩) ∧
    (∀ j m, ¬ M.nexusResolvit ⟨id_III_q25_a2, 3, some j, m⟩) ∧
    ¬ M.responsioHold id_III_q25_a2 2 ∧
    ¬ M.responsioHold id_III_q25_a2 3 ∧
    ¬ M.obiectioHold id_III_q25_a2 1 ∧
    ¬ M.obiectioHold id_III_q25_a2 2 ∧
    ¬ M.obiectioHold id_III_q25_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, h25_2, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _, hAbs⟩
  rcases h25_2 with ⟨hLat, hDul, hEad, hNotSep, hHyp, hNonSui, hResp, hSC, hE11, hE2None, hE3None, hNo2, hNo3, hNoR2, hNoR3⟩
  exact ⟨hIP4, hLat, hDul, hEad, hNotSep, hHyp, hNonSui, hResp, hSC, hE2None, hE3None,
         hNo2, hNo3, hNoR2, hNoR3,
         (hRef id_III_q25_a2 1 1 hE11).2,
         (hAbs id_III_q25_a2 2 hE2None).2,
         (hAbs id_III_q25_a2 3 hE3None).2⟩

/--
@provenance st_id="III.q25.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Motus", "IdemRe", "DifferensRatione", "Simpliciter", "SecundumQuid"]
@english_summary "Whether the image of Christ should be adored with the adoration of latria. Proves latria is due to Christ's image solely insofar as it is an image via numerical identity of the soul's movement to the prototype (IP-0234), distinguishing OBJ_4 (apostolic tradition) and refuting OBJ_1..3."
-/
theorem thm_III_q25_a3 (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0234_adoratio_suppositi_et_motus_imaginis ∧
    (M.distinctioConceptualis.idemRe ⟨"motus_in_imaginem"⟩ ⟨"motus_in_prototypum"⟩ ∧
     M.distinctioConceptualis.differensRatione ⟨"imago_ut_res"⟩ ⟨"imago_ut_imago"⟩) ∧
    ¬ M.reverentiaImaginiUtResQuaedam ∧
    M.adoratioLatriaeImaginiChristiInquantumImago ∧
    ¬ M.reverentiaAdCreaturamInsensibilemSecundumSe ∧
    M.imagoInCreaturaRationaliPericulumSistendi ∧
    (¬ M.predTraditioImaginum.simpliciter M.imagoChristi ∧
     M.predTraditioImaginum.secundumQuid RespectusAdorationis.quoadTraditionemApostolicam M.imagoChristi) ∧
    ¬ M.predTraditioImaginum.secundumQuid RespectusAdorationis.quoadTraditionemScriptam M.imagoChristi ∧
    M.sedContraHold id_III_q25_a3 1 ∧
    ¬ M.obiectioHold id_III_q25_a3 1 ∧
    ¬ M.obiectioHold id_III_q25_a3 2 ∧
    ¬ M.obiectioHold id_III_q25_a3 3 ∧
    ¬ M.obiectioHold id_III_q25_a3 4 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, h25_3, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h25_3 with ⟨hIdem, hDiff, hNotRes, hInq, hNotInsens, hPeric, hNotSimp, hNotScr, hApost, _, hSC, hE1, hE2, hE3, hE4⟩
  exact ⟨hIP4, ⟨hIdem, hDiff⟩, hNotRes, hInq, hNotInsens, hPeric,
         distinguo_simpliciter_secundumQuid M.predTraditioImaginum M.imagoChristi
           RespectusAdorationis.quoadTraditionemApostolicam hNotSimp hApost,
         hNotScr, hSC,
         (hRef id_III_q25_a3 1 1 hE1).2,
         (hRef id_III_q25_a3 2 2 hE2).2,
         (hRef id_III_q25_a3 3 3 hE3).2,
         (hDist id_III_q25_a3 4 4 hE4).2⟩

/--
@provenance st_id="III.q25.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Whether Christ's cross should be worshipped with the adoration of latria. Proves the true cross receives latria by representation and bodily contact and cross effigies receive latria as images (IP-0234), distinguishing OBJ_2 secundum quid and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q25_a4 (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0234_adoratio_suppositi_et_motus_imaginis ∧
    M.cruxIpsaVenerandaRepraesentationeEtContactu ∧
    M.cruxIpsaAdorandaLatria ∧
    M.effigiesCrucisAdorandaLatriaUtImago ∧
    M.cruxInEffectuSalutisVirtusDei ∧
    M.aliaInstrumentaContactuNonImagineCrucis ∧
    (¬ M.predCrucisUnio.simpliciter M.cruxChristi ∧
     M.predCrucisUnio.secundumQuid RespectusAdorationis.quoadRepraesentationemEtContactum M.cruxChristi) ∧
    ¬ M.predCrucisUnio.secundumQuid RespectusAdorationis.quoadUnitionemInPersona M.cruxChristi ∧
    M.sedContraHold id_III_q25_a4 1 ∧
    ¬ M.obiectioHold id_III_q25_a4 1 ∧
    ¬ M.obiectioHold id_III_q25_a4 2 ∧
    ¬ M.obiectioHold id_III_q25_a4 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, h25_4, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, hDist, _⟩
  rcases h25_4 with ⟨hVen, hLat, hEff, hVirt, hAlia, hNotSimp, hNotPers, hRepCont, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hVen, hLat, hEff, hVirt, hAlia,
         distinguo_simpliciter_secundumQuid M.predCrucisUnio M.cruxChristi
           RespectusAdorationis.quoadRepraesentationemEtContactum hNotSimp hRepCont,
         hNotPers, hSC,
         (hRef id_III_q25_a4 1 1 hE1).2,
         (hDist id_III_q25_a4 2 2 hE2).2,
         (hRef id_III_q25_a4 3 3 hE3).2⟩

/--
@provenance st_id="III.q25.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SecundumSe", "Natura"]
@english_summary "Whether the Mother of God should be worshipped with the adoration of latria. Proves the Blessed Virgin, being a mere rational creature capable of veneration secundum se, receives hyperdulia rather than latria (IP-0234), refuting all three objections."
-/
theorem thm_III_q25_a5 (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0234_adoratio_suppositi_et_motus_imaginis ∧
    M.latriaSoliDeoDebetur ∧
    M.creaturaRationalisCapaxVenerationisSecundumSe ∧
    M.beataVirgoPuraCreaturaRationalis ∧
    ¬ M.cultusBeataeVirginis ModusAdorationis.latria ∧
    M.cultusBeataeVirginis ModusAdorationis.hyperdulia ∧
    ¬ M.honorMatrisUtImagoInPrototypum ∧
    M.sedContraHold id_III_q25_a5 1 ∧
    ¬ M.obiectioHold id_III_q25_a5 1 ∧
    ¬ M.obiectioHold id_III_q25_a5 2 ∧
    ¬ M.obiectioHold id_III_q25_a5 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, h25_5, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h25_5 with ⟨hSoli, hCap, hVirg, hNotLat, hHyp, hNotIm, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hSoli, hCap, hVirg, hNotLat, hHyp, hNotIm, hSC,
         (hRef id_III_q25_a5 1 1 hE1).2,
         (hRef id_III_q25_a5 2 2 hE2).2,
         (hRef id_III_q25_a5 3 3 hE3).2⟩

/--
@provenance st_id="III.q25.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Simpliciter", "SecundumSe"]
@english_summary "Whether any kind of worship is due to the relics of the saints. Proves fitting dulia (never latria) is due to saints' relics for the sake of their souls and God and by identity of matter destined for resurrection (IP-0234), refuting all three objections."
-/
theorem thm_III_q25_a6 (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0234_adoratio_suppositi_et_motus_imaginis ∧
    M.reliquiaeSanctorumVenerandaeCongruoHonore ∧
    M.cultusReliquiarum ModusAdorationis.dulia ∧
    ¬ M.cultusReliquiarum ModusAdorationis.latria ∧
    M.corporaSanctorumTemplaEtOrganaSpiritusSancti ∧
    M.corporaSanctorumResurrecturaConfigurandaChristo ∧
    M.reliquiaeHonoranturPropterAnimamEtDeum ∧
    ¬ M.corpusMortuumIdemNumeroSimpliciterCumVivo ∧
    M.corpusMortuumIdemIdentitateMateriae ∧
    M.sedContraHold id_III_q25_a6 1 ∧
    ¬ M.obiectioHold id_III_q25_a6 1 ∧
    ¬ M.obiectioHold id_III_q25_a6 2 ∧
    ¬ M.obiectioHold id_III_q25_a6 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, h25_6, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h25_6 with ⟨hVen, hDul, hNotLat, hTemp, hRes, hProp, hNotNum, hIdMat, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hVen, hDul, hNotLat, hTemp, hRes, hProp, hNotNum, hIdMat, hSC,
         (hRef id_III_q25_a6 1 1 hE1).2,
         (hRef id_III_q25_a6 2 2 hE2).2,
         (hRef id_III_q25_a6 3 3 hE3).2⟩

/--
@provenance st_id="III.q26.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["SecundumQuid", "Persona", "Ratio"]
@english_summary "Whether it is proper to Christ to be the Mediator of God and man. Proves Christ alone is perfective Mediator uniting extremes through His redemptive death while prophets, priests, and good angels mediate solely secundum quid dispositively and ministerially (IP-0235), refuting all three objections."
-/
theorem thm_III_q26_a1 (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0235_ratio_medii_et_mediatio_secundum_humanitatem ∧
    M.officiumMediatorisConiungereExtremaInMedio ∧
    M.predMediator.simpliciter M.christusUtHomo ∧
    M.predMediator.secundumQuid RespectusMediationis.quoadPrincipalemEtPerfectivum M.christusUtHomo ∧
    M.christusReconciliavitPerMortemEtRedemptionem ∧
    (¬ M.predMediator.simpliciter M.sacerdosVelPropheta ∧
     M.predMediator.secundumQuid RespectusMediationis.quoadDispositivumEtMinisteriale M.sacerdosVelPropheta) ∧
    ¬ M.angeliBoniPrincipaliterMediatores ∧
    ¬ M.daemonesBoniMediatores ∧
    ¬ M.spiritusSanctusMediator ∧
    M.sedContraHold id_III_q26_a1 1 ∧
    ¬ M.obiectioHold id_III_q26_a1 1 ∧
    ¬ M.obiectioHold id_III_q26_a1 2 ∧
    ¬ M.obiectioHold id_III_q26_a1 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h26_1, _⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h26_1 with ⟨hOff, hSimpC, hPerfC, hRec, hNotSimpS, hMinS, hNotAng, hNotDaem, hNotSS, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP5, hOff, hSimpC, hPerfC, hRec,
         distinguo_simpliciter_secundumQuid M.predMediator M.sacerdosVelPropheta
           RespectusMediationis.quoadDispositivumEtMinisteriale hNotSimpS hMinS,
         hNotAng, hNotDaem, hNotSS, hSC,
         (hRef id_III_q26_a1 1 1 hE1).2,
         (hRef id_III_q26_a1 2 2 hE2).2,
         (hRef id_III_q26_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q26.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Ratio", "EssentiaDivina", "PersonaDivina"]
@english_summary "Whether Christ is the Mediator of God and men as man. Proves Christ is Mediator strictly secundum quod homo (distant from God by created nature and from men by fullness of grace and glory) and not secundum quod Deus (IP-0235, SystemaTrinitarium), refuting all three objections."
-/
theorem thm_III_q26_a2 (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0235_ratio_medii_et_mediatio_secundum_humanitatem ∧
    M.ratioMediiDistareAbUtroqueExtremo ∧
    M.christusSecundumQuodDeusNonDiffertAPatreEtSpiritu ∧
    (∀ p q : PersonaDivina, p ≠ q →
      M.systemaTrinitarium.essentiaPersonae p = M.systemaTrinitarium.essentiaPersonae q ∧
      M.systemaTrinitarium.relatioConstitutiva p ≠ M.systemaTrinitarium.relatioConstitutiva q) ∧
    ¬ M.christusMediatorSecundumQuodDeus ∧
    M.christusMediatorSecundumQuodHomo ∧
    M.christusHomoDistatADeoEtAbHominibusDignitate ∧
    M.christusHomoConiungitPraeceptisEtSatisfactione ∧
    M.plenitudoGratiaeExDivinitateUnita ∧
    M.auctoritativeDeusSatisfacereUtHomo ∧
    M.sedContraHold id_III_q26_a2 1 ∧
    ¬ M.obiectioHold id_III_q26_a2 1 ∧
    ¬ M.obiectioHold id_III_q26_a2 2 ∧
    ¬ M.obiectioHold id_III_q26_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h26_2⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h26_2 with ⟨hRat, hNonDiff, hNotDeus, hHomo, hDist, hConi, hPlen, hSat, _, hSC, hE1, hE2, hE3⟩
  refine ⟨hIP5, hRat, hNonDiff, ?_, hNotDeus, hHomo, hDist, hConi, hPlen, hSat, hSC,
         (hRef id_III_q26_a2 1 1 hE1).2,
         (hRef id_III_q26_a2 2 2 hE2).2,
         (hRef id_III_q26_a2 3 3 hE3).2⟩
  intro p q hpq
  exact ⟨Eq.trans (M.systemaTrinitarium.idemReCumEssentia p)
                   (M.systemaTrinitarium.idemReCumEssentia q).symm,
         M.systemaTrinitarium.distinctioOppositione p q hpq⟩

/-! ### Cluster Synthesis & Non-Bijective *Disputatio* Landmark Theorems -/

/-- Full-cluster doctrinal synthesis uniting Adoption (q. 23), Predestination (q. 24),
Adoration (q. 25), and Mediatorship (q. 26) with `ImplicitPremisesActive`. -/
theorem doctrina_III_Q23_Q26_completa (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    M.adoptareConvenitTotiTrinitati ∧
    ¬ M.christusFiliusAdoptivus ∧
    M.christusSecundumQuodHomoPraedestinatus ∧
    M.adoratioHumanitatisUtResAdorataEstLatria ∧
    M.cultusBeataeVirginis ModusAdorationis.hyperdulia ∧
    M.cultusReliquiarum ModusAdorationis.dulia ∧
    M.christusMediatorSecundumQuodHomo ∧
    ¬ M.christusMediatorSecundumQuodDeus ∧
    ImplicitPremisesActive M :=
  ⟨(thm_III_q23_a2 M hB).2.1,
   (thm_III_q23_a4 M hB).2.2.2.2.2.2.1,
   (thm_III_q24_a2 M hB).2.1,
   (thm_III_q25_a2 M hB).2.1,
   (thm_III_q25_a5 M hB).2.2.2.2.2.1,
   (thm_III_q25_a6 M hB).2.2.1,
   (thm_III_q26_a2 M hB).2.2.2.2.2.1,
   (thm_III_q26_a2 M hB).2.2.2.2.1,
   hB.1⟩

/-- Explicit landmark witness verifying all three non-bijective *Disputatio* structures in the
cluster (`III.q24.a3`, `III.q24.a4`, `III.q25.a2`). -/
theorem disputatio_non_biectiva_III_Q23_Q26
    (M : III_Q23_Q26_DeIncarnationeState) (hB : RespondeoBody M) :
    (M.nexusResolvit ⟨id_III_q24_a3, 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
     M.nexusResolvit ⟨id_III_q24_a3, 1, some 2, ModusResolutionis.refutedPremise⟩ ∧
     M.nexusResolvit ⟨id_III_q24_a3, 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
     M.nexusResolvit ⟨id_III_q24_a3, 3, some 2, ModusResolutionis.refutedPremise⟩ ∧
     ¬ M.responsioHold id_III_q24_a3 3) ∧
    (M.nexusResolvit ⟨id_III_q24_a4, 2, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
     (∀ j m, ¬ M.nexusResolvit ⟨id_III_q24_a4, 2, some j, m⟩) ∧
     ¬ M.responsioHold id_III_q24_a4 3) ∧
    (M.nexusResolvit ⟨id_III_q25_a2, 2, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
     M.nexusResolvit ⟨id_III_q25_a2, 3, none, ModusResolutionis.absorbedInRespondeo⟩ ∧
     ¬ M.responsioHold id_III_q25_a2 2 ∧
     ¬ M.responsioHold id_III_q25_a2 3) := by
  have h24_3 := thm_III_q24_a3 M hB
  have h24_4 := thm_III_q24_a4 M hB
  have h25_2 := thm_III_q25_a2 M hB
  exact ⟨⟨h24_3.2.2.2.2.2.2.2.1,
          h24_3.2.2.2.2.2.2.2.2.1,
          h24_3.2.2.2.2.2.2.2.2.2.1,
          h24_3.2.2.2.2.2.2.2.2.2.2.1,
          h24_3.2.2.2.2.2.2.2.2.2.2.2.1⟩,
         ⟨h24_4.2.2.2.2.2.2.2.1,
          h24_4.2.2.2.2.2.2.2.2.1,
          h24_4.2.2.2.2.2.2.2.2.2.1⟩,
         ⟨h25_2.2.2.2.2.2.2.2.2.2.1,
          h25_2.2.2.2.2.2.2.2.2.2.2.1,
          h25_2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
          h25_2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩⟩

/-- **Cosmology-Isolation Witness**: `defaultIP` satisfies all five bridge premises without
relying on `PhysicalCosmology`, whereas `IP-PHYS-0231` varies between
`AristotelianPtolemaicCosmology` and `ModernDetachedCosmology`. -/
theorem doctrina_independent_of_physical_cosmology :
    (defaultIP.ip_0231_bonitas_et_operatio_trinitatis_ad_extra ∧
     defaultIP.ip_0232_filiatio_hypostasis_et_non_participatio ∧
     defaultIP.ip_0233_praedestinatio_apprehensio_et_ordo_termini ∧
     defaultIP.ip_0234_adoratio_suppositi_et_motus_imaginis ∧
     defaultIP.ip_0235_ratio_medii_et_mediatio_secundum_humanitatem) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q23_Q26_DeIncarnatione.ip_phys_0231_cosmologia_aristotelica_extra_nucleum
      ModernDetachedCosmology detachedPhysIP :=
  core_ip_independent_of_phys_cosmology

/-! ### Static Cluster *Disputatio* Census -/

/-- Exact 16-article *Disputatio* census matching the packet (3 non-bijective: `III.q24.a3`,
`III.q24.a4`, `III.q25.a2`). -/
def censusCluster : List CensusDisputationis :=
  [ ⟨id_III_q23_a1, 3, 1, 3, true⟩
  , ⟨id_III_q23_a2, 3, 1, 3, true⟩
  , ⟨id_III_q23_a3, 3, 1, 3, true⟩
  , ⟨id_III_q23_a4, 3, 1, 3, true⟩
  , ⟨id_III_q24_a1, 3, 1, 3, true⟩
  , ⟨id_III_q24_a2, 3, 1, 3, true⟩
  , ⟨id_III_q24_a3, 3, 1, 2, false⟩
  , ⟨id_III_q24_a4, 3, 1, 2, false⟩
  , ⟨id_III_q25_a1, 3, 1, 3, true⟩
  , ⟨id_III_q25_a2, 3, 1, 1, false⟩
  , ⟨id_III_q25_a3, 4, 1, 4, true⟩
  , ⟨id_III_q25_a4, 3, 1, 3, true⟩
  , ⟨id_III_q25_a5, 3, 1, 3, true⟩
  , ⟨id_III_q25_a6, 3, 1, 3, true⟩
  , ⟨id_III_q26_a1, 3, 1, 3, true⟩
  , ⟨id_III_q26_a2, 3, 1, 3, true⟩
  ]

/-- Kernel-checked census invariants: 16 articles, 3 non-bijective (`III.q24.a3`, `III.q24.a4`,
`III.q25.a2`), 49 objections, 16 *sed contra*, 45 explicit replies. -/
theorem census_III_Q23_Q26_verificatus :
    censusCluster.length = 16 ∧
    (censusCluster.filter (fun c => !c.estBiectiva)).length = 3 ∧
    (censusCluster.foldl (fun acc c => acc + c.numObiectiones) 0) = 49 ∧
    (censusCluster.foldl (fun acc c => acc + c.numSedContra) 0) = 16 ∧
    (censusCluster.foldl (fun acc c => acc + c.numResponsiones) 0) = 45 := by
  decide

end FormalSumma.Adjudicated.III_Q23_Q26_DeIncarnatione
