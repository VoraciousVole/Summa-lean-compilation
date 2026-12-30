import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.III_Q04_Q06_DeIncarnatione

/-!
@cluster "III_Q04_Q06_DeIncarnatione"
@part "III"
@articles 16
@authorship AUTHENTIC_ST
@register S1_METAPHYSICS
@provenance st_id="III.q4.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Esse", "Suppositum", "Hypostasis", "PerSe", "Conveniens", "Ratio", "CorpusCaeleste", "Substantia", "FormaSubstantialis", "Simpliciter", "SecundumQuid", "Intentio", "Gratia"]
@english_summary "Adjudicated formalization of Summa Theologiae Tertia Pars, Questions 4-6 (III_Q04_Q06_DeIncarnatione, 16 articles): the mode of union on the part of the assumed human nature (q. 4, aa. 1-6), the parts of the assumed human nature (q. 5, aa. 1-4, with III.q5.a2 PhysicalCosmology isolation), and the order of assumption (q. 6, aa. 1-6). Integrates FormalSumma.Kernel and ImplicitPremisesIII_Q04_Q06_DeIncarnatione (IP-0041..IP-0045) over an open carrier state supporting both Ω₀ instantiation and counterfactual mutant refutation."
-/

namespace FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q04_Q06_DeIncarnatione

/-! ### Auxiliary Structural, Taxonomic & Disputatio Types -/

/-- Resolution mode linking a `Respondeo` / `Ad n` reply to a `Videtur quod` objection. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Qualified (`secundum quid`) respects used in Scholastic `distinguo` resolutions across ST III, qq. 4-6. -/
inductive RespectusIncarnationis where
  | secundumAbstractionemIntellectus
  | secundumSubsistentiamInSingularibus
  | exUtroqueElementorumVelCaelesti
  | exCarnibusEtOssibusTerrenis
  | quoadOrdinemTemporis
  | quoadOrdinemDignitatisEtCausalitatis
  | quoadOrdinemExecutionisMateriae
  | quoadOrdinemIntentionisAgentis
  deriving DecidableEq, Repr

/-- Candidate created natures evaluated for assumability (`III.q4.a1`). -/
inductive GenusNaturaeCreaturae where
  | naturaHumana
  | naturaIrrationalis
  | naturaAngelica
  deriving DecidableEq, Repr

/-- Modes of taking human nature abstracted from individuals (`III.q4.a4`). -/
inductive ModusAbstractionis where
  | perSeSeparataUtPlatonici
  | utInIntellectuDivino
  | utInIntellectuHumano
  | inAtomoSingulari
  deriving DecidableEq, Repr

/-- Models of the body considered in the Incarnation (`III.q5.a1`-`a2`). -/
inductive SpeciesCorporis where
  | corpusPhantasticumManes
  | corpusCaelesteValentinus
  | corpusVerumTerrenumCaroEtOssa
  deriving DecidableEq, Repr

/-- Modes of grace distinguished in `III.q6.a6`. -/
inductive ModusGratiaeChristi where
  | gratiaUnionisUtTerminus
  | gratiaHabitualisUtEffectusConsequens
  | voluntasDeiGratisUtCausaEfficiens
  deriving DecidableEq, Repr

/-- A directed edge in an article's bijective *Disputatio* resolution graph. -/
structure NexusDisputationis where
  articulus : ArticulusId
  objIndex  : Nat
  resIndex  : Nat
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

/-- Canonical register tag shared across all 16 articles of the cluster. -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S1_METAPHYSICS

/-- Canonical `ArticulusId` constants for `ST III, qq. 4-6`. -/
abbrev id_III_q4_a1 : ArticulusId := ⟨"III.q4.a1"⟩
abbrev id_III_q4_a2 : ArticulusId := ⟨"III.q4.a2"⟩
abbrev id_III_q4_a3 : ArticulusId := ⟨"III.q4.a3"⟩
abbrev id_III_q4_a4 : ArticulusId := ⟨"III.q4.a4"⟩
abbrev id_III_q4_a5 : ArticulusId := ⟨"III.q4.a5"⟩
abbrev id_III_q4_a6 : ArticulusId := ⟨"III.q4.a6"⟩
abbrev id_III_q5_a1 : ArticulusId := ⟨"III.q5.a1"⟩
abbrev id_III_q5_a2 : ArticulusId := ⟨"III.q5.a2"⟩
abbrev id_III_q5_a3 : ArticulusId := ⟨"III.q5.a3"⟩
abbrev id_III_q5_a4 : ArticulusId := ⟨"III.q5.a4"⟩
abbrev id_III_q6_a1 : ArticulusId := ⟨"III.q6.a1"⟩
abbrev id_III_q6_a2 : ArticulusId := ⟨"III.q6.a2"⟩
abbrev id_III_q6_a3 : ArticulusId := ⟨"III.q6.a3"⟩
abbrev id_III_q6_a4 : ArticulusId := ⟨"III.q6.a4"⟩
abbrev id_III_q6_a5 : ArticulusId := ⟨"III.q6.a5"⟩
abbrev id_III_q6_a6 : ArticulusId := ⟨"III.q6.a6"⟩

/-! ### Open Canonical Carrier State (`III_Q04_Q06_DeIncarnationeState`) -/

/--
@provenance st_id="III.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Esse", "Suppositum", "Hypostasis", "PerSe", "Conveniens", "Substantia", "FormaSubstantialis", "Intentio", "Gratia"]
@english_summary "Open canonical carrier state for cluster III_Q04_Q06_DeIncarnatione (ST III, qq. 4-6, 16 articles). All cluster-specific doctrinal laws and dialectical constraints are deferred to RespondeoBody so an external Verifier can instantiate the state over Ω₀ and flip individual Prop fields for counterfeit-satisfiable mutant testing."
-/
structure III_Q04_Q06_DeIncarnationeState where
  -- Explicit Scholastic / Aristotelian / Patristic bridge bundle (`IP-0041`..`IP-0045`)
  ip : ImplicitPremisesIII_Q04_Q06_DeIncarnatione
  -- Kernel metaphysical, modal, and Trinitarian anchors
  U               : Type
  EssentiaDivina  : Type
  onto            : OntologiaPrima U
  modalis         : OrdoModalis
  trinitas        : SystemaTrinitarium EssentiaDivina
  personaAssumens : PersonaDivina
  -- Designated Christological / anthropological witnesses
  verbumDei          : U
  naturaHumanaChristi : U
  suppositumChristi  : Suppositum U
  naturaNomen        : Natura U
  essentiaNomen      : Essentia U
  essePersonaliter   : Esse U
  ratioAssumptionis  : Ratio
  caroChristi        : U
  animaChristi       : U
  mensChristi        : U
  gratiaHabitualis   : U
  -- Qualified predicates for Scholastic `distinguo` resolutions (`III.q4.a4`, `III.q5.a2`, `III.q6.a1`, `III.q6.a4`, `III.q6.a5`)
  predAssumptioAbstracta    : QualifiedPred U RespectusIncarnationis
  predCorpusTerrenum        : QualifiedPred U RespectusIncarnationis
  predMediumSoul            : QualifiedPred U RespectusIncarnationis
  predFleshOrder            : QualifiedPred U RespectusIncarnationis
  predWholeVsPartsOrder     : QualifiedPred U RespectusIncarnationis
  -- Question 4: Mode of union on the part of the assumed human nature (`III.q4.a1`-`a6`)
  assumptibilitasPerPotentiamPassivamNaturalem : Prop
  naturaEstAssumptibilis                       : GenusNaturaeCreaturae → Prop
  habetDignitatemRationalemAdVerbum            : GenusNaturaeCreaturae → Prop
  habetNecessitatemReparationisPeccati         : GenusNaturaeCreaturae → Prop
  terminusAssumptionisEstPersonaDivina         : Prop
  quodAssumiturPraeintelligiturAssumptioni     : Prop
  assumpsitPersonamHumanam                     : Prop
  pluresPersonaeAutHypostasesInChristo         : Prop
  homoSignificatNaturamInSupposito             : Prop
  proprieDiciturAssumpsitHominem               : Prop
  naturaHumanaAssumptaInMode                   : ModusAbstractionis → Prop
  materiaSensibilisInDefinitioneHominis        : Prop
  operatioMeritoriaRequiritSuppositumSingulare : Prop
  assumptioInOmnibusSuppositisConveniens       : Prop
  tollereturMultitudoSuppositorum              : Prop
  derogaretPrimogenituraeChristi               : Prop
  conveniensUnitasExUtraqueParte               : Prop
  conveniensAssumereExStirpeAdae               : Prop
  iustitiaSatisfactionisExGenerePeccante       : Prop
  dignitasVictorisExStirpeVicta                : Prop
  manifestatioVirtutisDivinaeExInfirmo         : Prop
  -- Question 5: Parts of the assumed human nature (`III.q5.a1`-`a4`)
  corpusAssumptumEstSpecies                    : SpeciesCorporis → Prop
  salusRealisExigebatVeramMortem               : Prop
  veritasDivinaExcluditFictionem               : Prop
  formaHumanaExigitCarnesEtOssa                : Prop
  passioEtFamesVeraeInCorporeChristi           : Prop
  assumpsitAnimamRationalem                    : Prop
  affectusEvangeliciVeriNonMetaphorici         : Prop
  sineAnimaCaroEtOssaAequivoca                 : Prop
  assumpsitMentemSiveIntellectum               : Prop
  admiratioChristiExigitRationem               : Prop
  culpaEtGratiaIustificansInMente              : Prop
  quodNonAssumptumNonEstSanabile               : Prop
  -- Question 6: Order of assumption (`III.q6.a1`-`a6`)
  simulTemporeTotaNaturaAssumpta               : Prop
  assumpsitCarnemMedianteAnimaInOrdineNaturae  : Prop
  animaMediaSecundumDignitatemEtCausalitatem   : Prop
  assumpsitAnimamMedianteMenteInOrdineNaturae  : Prop
  mensSupremaSimilitudoDeiInAnima              : Prop
  animaPriusAssumptaQuamCaro                   : Prop
  animaPraeexistensAnteCorpusUtOrigenes        : Prop
  animaCreataSimulCumInfusioneInCorpus         : Prop
  caroPriusAssumptaQuamUnitaAnimae             : Prop
  alteratioTerminaturInInstantiFormae          : Prop
  totaNaturaAssumptaMediantibusPartibus        : Prop
  partesAssumptaeMedianteTotaNaturaInIntentione : Prop
  naturaAssumptaMedianteGratiaUtMedioFormali   : Prop
  gratiaUnionisEstIpsumEssePersonaleUtTerminus : Prop
  gratiaHabitualisEstEffectusConsequensUnionem : Prop
  voluntasDeiGratisEstCausaEfficiensUnionis    : Prop
  -- Bijective *Disputatio* predicates across all 16 articles
  obiectioHold   : ArticulusId → Nat → Prop
  sedContraHold  : ArticulusId → Nat → Prop
  respondeoHold  : ArticulusId → Prop
  responsioHold  : ArticulusId → Nat → Prop
  nexusResolvit  : NexusDisputationis → Prop

/-! ### Restrictive Core Theses (`RespondeoBody`) -/

/-- Dialectical soundness clause linking `nexusResolvit` edges to refuted/distinguished objections. -/
def DisputatioSound (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  (∀ a i j, M.nexusResolvit ⟨a, i, j, ModusResolutionis.refutedPremise⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, i, j, ModusResolutionis.distinguishedSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i)

/-- Explicit conjunction of the five Scholastic / Aristotelian / Patristic implicit premises (`IP-0041`..`IP-0045`). -/
def ImplicitPremisesActive (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.ip.ip_0041_assumptibilitas_per_congruentiam_et_terminus ∧
  M.ip.ip_0042_individuatio_hylomorphica_et_singularitas_carnis ∧
  M.ip.ip_0043_integritas_carnis_et_animae_rationalis ∧
  M.ip.ip_0044_ordo_naturae_dignitatis_et_intentionis_simultaneus ∧
  M.ip.ip_0045_gratia_unionis_non_medium_formale

/-- `III.q4.a1`: Only human nature was assumable by fittingness uniting rational dignity and remediable need. -/
def Body_III_q4_a1 (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  ¬ M.assumptibilitasPerPotentiamPassivamNaturalem ∧
  M.naturaEstAssumptibilis .naturaHumana ∧
  ¬ M.naturaEstAssumptibilis .naturaIrrationalis ∧
  ¬ M.naturaEstAssumptibilis .naturaAngelica ∧
  M.habetDignitatemRationalemAdVerbum .naturaHumana ∧
  ¬ M.habetDignitatemRationalemAdVerbum .naturaIrrationalis ∧
  M.habetNecessitatemReparationisPeccati .naturaHumana ∧
  ¬ M.habetNecessitatemReparationisPeccati .naturaAngelica ∧
  M.modalis.conveniens (M.naturaEstAssumptibilis .naturaHumana) ∧
  M.respondeoHold id_III_q4_a1 ∧
  M.sedContraHold id_III_q4_a1 1 ∧
  M.nexusResolvit ⟨id_III_q4_a1, 1, 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q4_a1, 2, 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q4_a1, 3, 3, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q4_a1, 4, 4, .refutedPremise⟩

/-- `III.q4.a2`: The Son of God did not assume a human person (`PersonaDivina.filius` is the terminus). -/
def Body_III_q4_a2 (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.personaAssumens = PersonaDivina.filius ∧
  M.terminusAssumptionisEstPersonaDivina ∧
  M.quodAssumiturPraeintelligiturAssumptioni ∧
  ¬ M.assumpsitPersonamHumanam ∧
  ¬ M.pluresPersonaeAutHypostasesInChristo ∧
  M.respondeoHold id_III_q4_a2 ∧
  M.sedContraHold id_III_q4_a2 1 ∧
  M.nexusResolvit ⟨id_III_q4_a2, 1, 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q4_a2, 2, 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q4_a2, 3, 3, .refutedPremise⟩

/-- `III.q4.a3`: The Divine Person cannot properly be said to have assumed a man (*homo*). -/
def Body_III_q4_a3 (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.homoSignificatNaturamInSupposito ∧
  ¬ M.proprieDiciturAssumpsitHominem ∧
  ¬ M.pluresPersonaeAutHypostasesInChristo ∧
  M.respondeoHold id_III_q4_a3 ∧
  M.sedContraHold id_III_q4_a3 1 ∧
  M.nexusResolvit ⟨id_III_q4_a3, 1, 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q4_a3, 2, 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q4_a3, 3, 3, .refutedPremise⟩

/-- `III.q4.a4`: Human nature was assumed *in atomo* (singularly), not abstracted from all individuals. -/
def Body_III_q4_a4 (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.onto.gradus M.naturaHumanaChristi = GradusEntis.substantiaCompositaRationalis ∧
  M.onto.gradus M.verbumDei = GradusEntis.actusPurusDeus ∧
  M.naturaHumanaAssumptaInMode .inAtomoSingulari ∧
  ¬ M.naturaHumanaAssumptaInMode .perSeSeparataUtPlatonici ∧
  ¬ M.naturaHumanaAssumptaInMode .utInIntellectuDivino ∧
  ¬ M.naturaHumanaAssumptaInMode .utInIntellectuHumano ∧
  M.materiaSensibilisInDefinitioneHominis ∧
  M.operatioMeritoriaRequiritSuppositumSingulare ∧
  ¬ M.predAssumptioAbstracta.simpliciter M.naturaHumanaChristi ∧
  M.predAssumptioAbstracta.secundumQuid .secundumAbstractionemIntellectus M.naturaHumanaChristi ∧
  M.respondeoHold id_III_q4_a4 ∧
  M.sedContraHold id_III_q4_a4 1 ∧
  M.nexusResolvit ⟨id_III_q4_a4, 1, 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q4_a4, 2, 2, .distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q4_a4, 3, 3, .refutedPremise⟩

/-- `III.q4.a5`: It was unfitting for the Son of God to assume human nature in all individuals. -/
def Body_III_q4_a5 (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  ¬ M.assumptioInOmnibusSuppositisConveniens ∧
  M.tollereturMultitudoSuppositorum ∧
  M.derogaretPrimogenituraeChristi ∧
  M.conveniensUnitasExUtraqueParte ∧
  M.modalis.conveniens M.conveniensUnitasExUtraqueParte ∧
  M.respondeoHold id_III_q4_a5 ∧
  M.sedContraHold id_III_q4_a5 1 ∧
  M.nexusResolvit ⟨id_III_q4_a5, 1, 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q4_a5, 2, 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q4_a5, 3, 3, .refutedPremise⟩

/-- `III.q4.a6`: It was fitting to assume human nature from the stock of Adam. -/
def Body_III_q4_a6 (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.conveniensAssumereExStirpeAdae ∧
  M.modalis.conveniens M.conveniensAssumereExStirpeAdae ∧
  M.iustitiaSatisfactionisExGenerePeccante ∧
  M.dignitasVictorisExStirpeVicta ∧
  M.manifestatioVirtutisDivinaeExInfirmo ∧
  M.respondeoHold id_III_q4_a6 ∧
  M.sedContraHold id_III_q4_a6 1 ∧
  M.nexusResolvit ⟨id_III_q4_a6, 1, 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q4_a6, 2, 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q4_a6, 3, 3, .refutedPremise⟩

/-- `III.q5.a1`: The Son of God assumed a true body, not an imaginary/phantasmic body. -/
def Body_III_q5_a1 (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.corpusAssumptumEstSpecies .corpusVerumTerrenumCaroEtOssa ∧
  ¬ M.corpusAssumptumEstSpecies .corpusPhantasticumManes ∧
  M.salusRealisExigebatVeramMortem ∧
  M.veritasDivinaExcluditFictionem ∧
  M.respondeoHold id_III_q5_a1 ∧
  M.sedContraHold id_III_q5_a1 1 ∧
  M.nexusResolvit ⟨id_III_q5_a1, 1, 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q5_a1, 2, 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q5_a1, 3, 3, .refutedPremise⟩

/-- `III.q5.a2` [PHYS-isolated]: The Son of God assumed a carnal, earthly, passible body rather than a heavenly body. -/
def Body_III_q5_a2 (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.corpusAssumptumEstSpecies .corpusVerumTerrenumCaroEtOssa ∧
  ¬ M.corpusAssumptumEstSpecies .corpusCaelesteValentinus ∧
  M.formaHumanaExigitCarnesEtOssa ∧
  M.passioEtFamesVeraeInCorporeChristi ∧
  M.veritasDivinaExcluditFictionem ∧
  ¬ M.predCorpusTerrenum.simpliciter M.caroChristi ∧
  M.predCorpusTerrenum.secundumQuid .exCarnibusEtOssibusTerrenis M.caroChristi ∧
  M.respondeoHold id_III_q5_a2 ∧
  M.sedContraHold id_III_q5_a2 1 ∧
  M.nexusResolvit ⟨id_III_q5_a2, 1, 1, .distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q5_a2, 2, 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q5_a2, 3, 3, .refutedPremise⟩

/-- `III.q5.a3`: The Son of God assumed a true human soul, excluding Arian/Apollinarian denial. -/
def Body_III_q5_a3 (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.assumpsitAnimamRationalem ∧
  M.affectusEvangeliciVeriNonMetaphorici ∧
  M.sineAnimaCaroEtOssaAequivoca ∧
  M.onto.formaSubstantialis M.animaChristi ∧
  M.respondeoHold id_III_q5_a3 ∧
  M.sedContraHold id_III_q5_a3 1 ∧
  M.nexusResolvit ⟨id_III_q5_a3, 1, 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q5_a3, 2, 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q5_a3, 3, 3, .refutedPremise⟩

/-- `III.q5.a4`: The Son of God assumed a human mind or intellect (*mens* / *intellectus*). -/
def Body_III_q5_a4 (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.assumpsitMentemSiveIntellectum ∧
  M.admiratioChristiExigitRationem ∧
  M.culpaEtGratiaIustificansInMente ∧
  M.quodNonAssumptumNonEstSanabile ∧
  M.respondeoHold id_III_q5_a4 ∧
  M.sedContraHold id_III_q5_a4 1 ∧
  M.nexusResolvit ⟨id_III_q5_a4, 1, 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q5_a4, 2, 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q5_a4, 3, 3, .refutedPremise⟩

/-- `III.q6.a1`: The Son of God assumed flesh through the medium of the soul in order of nature (not time). -/
def Body_III_q6_a1 (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.simulTemporeTotaNaturaAssumpta ∧
  M.assumpsitCarnemMedianteAnimaInOrdineNaturae ∧
  M.animaMediaSecundumDignitatemEtCausalitatem ∧
  ¬ M.predMediumSoul.simpliciter M.caroChristi ∧
  ¬ M.predMediumSoul.secundumQuid .quoadOrdinemTemporis M.caroChristi ∧
  M.predMediumSoul.secundumQuid .quoadOrdinemDignitatisEtCausalitatis M.caroChristi ∧
  M.respondeoHold id_III_q6_a1 ∧
  M.sedContraHold id_III_q6_a1 1 ∧
  M.nexusResolvit ⟨id_III_q6_a1, 1, 1, .distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q6_a1, 2, 2, .distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q6_a1, 3, 3, .refutedPremise⟩

/-- `III.q6.a2`: The Son of God assumed the soul through the medium of the spirit or mind in dignity/congruity. -/
def Body_III_q6_a2 (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.assumpsitAnimamMedianteMenteInOrdineNaturae ∧
  M.mensSupremaSimilitudoDeiInAnima ∧
  M.respondeoHold id_III_q6_a2 ∧
  M.sedContraHold id_III_q6_a2 1 ∧
  M.nexusResolvit ⟨id_III_q6_a2, 1, 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q6_a2, 2, 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q6_a2, 3, 3, .refutedPremise⟩

/-- `III.q6.a3`: The soul of Christ was not assumed before the flesh (contra Origen). -/
def Body_III_q6_a3 (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  ¬ M.animaPriusAssumptaQuamCaro ∧
  ¬ M.animaPraeexistensAnteCorpusUtOrigenes ∧
  M.animaCreataSimulCumInfusioneInCorpus ∧
  M.respondeoHold id_III_q6_a3 ∧
  M.sedContraHold id_III_q6_a3 1 ∧
  M.nexusResolvit ⟨id_III_q6_a3, 1, 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q6_a3, 2, 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q6_a3, 3, 3, .refutedPremise⟩

/-- `III.q6.a4`: The flesh of Christ was not assumed by the Word before being united to the soul. -/
def Body_III_q6_a4 (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  ¬ M.caroPriusAssumptaQuamUnitaAnimae ∧
  M.alteratioTerminaturInInstantiFormae ∧
  ¬ M.predFleshOrder.simpliciter M.caroChristi ∧
  M.predFleshOrder.secundumQuid .quoadOrdinemDignitatisEtCausalitatis M.caroChristi ∧
  M.respondeoHold id_III_q6_a4 ∧
  M.sedContraHold id_III_q6_a4 1 ∧
  M.nexusResolvit ⟨id_III_q6_a4, 1, 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q6_a4, 2, 2, .distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q6_a4, 3, 3, .refutedPremise⟩

/-- `III.q6.a5`: The parts were assumed through the medium of the whole in the agent's intention, not the whole via parts. -/
def Body_III_q6_a5 (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  ¬ M.totaNaturaAssumptaMediantibusPartibus ∧
  M.partesAssumptaeMedianteTotaNaturaInIntentione ∧
  ¬ M.predWholeVsPartsOrder.simpliciter M.naturaHumanaChristi ∧
  ¬ M.predWholeVsPartsOrder.secundumQuid .quoadOrdinemIntentionisAgentis M.naturaHumanaChristi ∧
  M.predWholeVsPartsOrder.secundumQuid .quoadOrdinemExecutionisMateriae M.naturaHumanaChristi ∧
  M.respondeoHold id_III_q6_a5 ∧
  M.sedContraHold id_III_q6_a5 1 ∧
  M.nexusResolvit ⟨id_III_q6_a5, 1, 1, .distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q6_a5, 2, 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q6_a5, 3, 3, .refutedPremise⟩

/-- `III.q6.a6`: Human nature was not assumed through the medium of grace (neither *gratia unionis* nor *gratia habitualis*). -/
def Body_III_q6_a6 (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  M.onto.gradus M.gratiaHabitualis = GradusEntis.accidensInhaerens ∧
  ¬ M.naturaAssumptaMedianteGratiaUtMedioFormali ∧
  M.gratiaUnionisEstIpsumEssePersonaleUtTerminus ∧
  M.gratiaHabitualisEstEffectusConsequensUnionem ∧
  M.voluntasDeiGratisEstCausaEfficiensUnionis ∧
  M.respondeoHold id_III_q6_a6 ∧
  M.sedContraHold id_III_q6_a6 1 ∧
  M.nexusResolvit ⟨id_III_q6_a6, 1, 1, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q6_a6, 2, 2, .refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q6_a6, 3, 3, .refutedPremise⟩

/-- Master restrictive conjunction encoding the authentic *Respondeo* doctrine of all 16 articles
in `III_Q04_Q06_DeIncarnatione`, explicitly gated on `ImplicitPremisesActive` (`IP-0041`..`IP-0045`)
and bijective `DisputatioSound`. Negating any individual thesis, `IP` premise, or dialectical
resolution edge yields a counterfeit-satisfiable mutant (`Mutant M ∧ ¬ RespondeoBody M`). -/
def RespondeoBody (M : III_Q04_Q06_DeIncarnationeState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioSound M ∧
  Body_III_q4_a1 M ∧
  Body_III_q4_a2 M ∧
  Body_III_q4_a3 M ∧
  Body_III_q4_a4 M ∧
  Body_III_q4_a5 M ∧
  Body_III_q4_a6 M ∧
  Body_III_q5_a1 M ∧
  Body_III_q5_a2 M ∧
  Body_III_q5_a3 M ∧
  Body_III_q5_a4 M ∧
  Body_III_q6_a1 M ∧
  Body_III_q6_a2 M ∧
  Body_III_q6_a3 M ∧
  Body_III_q6_a4 M ∧
  Body_III_q6_a5 M ∧
  Body_III_q6_a6 M

/-! ### Sixteen Proved Article Theorems (`ST III, qq. 4-6`) -/

/--
@provenance st_id="III.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Conveniens", "Ratio"]
@english_summary "Whether human nature was more assumable by the Son of God than any other nature. Proves via IP-0041 that assumability rests not on natural passive potency but on fittingness (conveniens, hence possibile via OrdoModalis) combining rational dignity to attain the Word by knowledge and love with remediable need from original sin—belonging to human nature alone (excluding irrational creatures and angels), with all four objections refuted."
-/
theorem thm_III_q4_a1 (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0041_assumptibilitas_per_congruentiam_et_terminus ∧
    ¬ M.assumptibilitasPerPotentiamPassivamNaturalem ∧
    M.naturaEstAssumptibilis .naturaHumana ∧
    ¬ M.naturaEstAssumptibilis .naturaIrrationalis ∧
    ¬ M.naturaEstAssumptibilis .naturaAngelica ∧
    M.habetDignitatemRationalemAdVerbum .naturaHumana ∧
    M.habetNecessitatemReparationisPeccati .naturaHumana ∧
    M.modalis.possibile (M.naturaEstAssumptibilis .naturaHumana) ∧
    M.sedContraHold id_III_q4_a1 1 ∧
    ¬ M.obiectioHold id_III_q4_a1 1 ∧
    ¬ M.obiectioHold id_III_q4_a1 2 ∧
    ¬ M.obiectioHold id_III_q4_a1 3 ∧
    ¬ M.obiectioHold id_III_q4_a1 4 := by
  obtain ⟨hIP, hDisp, h41, _⟩ := hB
  obtain ⟨hNPot, hHum, hNoIrr, hNoAng, hDig, _, hNec, _, hConv, _, hSC, hE1, hE2, hE3, hE4⟩ := h41
  have hPoss := M.ip.bridge_ip_0041_conveniens_assumptibilitas hIP.1 M.modalis _ hConv
  exact ⟨hIP.1, hNPot, hHum, hNoIrr, hNoAng, hDig, hNec, hPoss, hSC,
    (hDisp.1 id_III_q4_a1 1 1 hE1).2,
    (hDisp.1 id_III_q4_a1 2 2 hE2).2,
    (hDisp.1 id_III_q4_a1 3 3 hE3).2,
    (hDisp.1 id_III_q4_a1 4 4 hE4).2⟩

/--
@provenance st_id="III.q4.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Persona", "Hypostasis", "Suppositum", "Natura"]
@english_summary "Whether the Son of God assumed a person. Proves via IP-0041 and Kernel.Trinity that what is assumed is presupposed to assumption whereas a person is its terminus (PersonaDivina.filius, distinct from the Father), so the Son of God nowise assumed a human person and Christ has not two persons or hypostases, refuting all three objections."
-/
theorem thm_III_q4_a2 (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0041_assumptibilitas_per_congruentiam_et_terminus ∧
    M.personaAssumens = PersonaDivina.filius ∧
    M.personaAssumens ≠ PersonaDivina.pater ∧
    M.terminusAssumptionisEstPersonaDivina ∧
    M.quodAssumiturPraeintelligiturAssumptioni ∧
    ¬ M.assumpsitPersonamHumanam ∧
    ¬ M.pluresPersonaeAutHypostasesInChristo ∧
    M.sedContraHold id_III_q4_a2 1 ∧
    ¬ M.obiectioHold id_III_q4_a2 1 ∧
    ¬ M.obiectioHold id_III_q4_a2 2 ∧
    ¬ M.obiectioHold id_III_q4_a2 3 := by
  obtain ⟨hIP, hDisp, _, h42, _⟩ := hB
  obtain ⟨hPers, hTerm, hPrae, hNoPers, hNoPlur, _, hSC, hE1, hE2, hE3⟩ := h42
  have hNePat : M.personaAssumens ≠ PersonaDivina.pater := by
    rw [hPers]; exact ip_0041_persona_filii_distincta
  exact ⟨hIP.1, hPers, hNePat, hTerm, hPrae, hNoPers, hNoPlur, hSC,
    (hDisp.1 id_III_q4_a2 1 1 hE1).2,
    (hDisp.1 id_III_q4_a2 2 2 hE2).2,
    (hDisp.1 id_III_q4_a2 3 3 hE3).2⟩

/--
@provenance st_id="III.q4.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Hypostasis", "Persona", "Natura"]
@english_summary "Whether the Divine Person assumed a man. Proves via IP-0041 that because the term man (homo) signifies human nature in a suppositum and Christ has only one suppositum and hypostasis (the assuming Divine Person as terminus), it cannot properly be said that the Son of God assumed a man, refuting all three objections."
-/
theorem thm_III_q4_a3 (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0041_assumptibilitas_per_congruentiam_et_terminus ∧
    M.homoSignificatNaturamInSupposito ∧
    ¬ M.proprieDiciturAssumpsitHominem ∧
    ¬ M.pluresPersonaeAutHypostasesInChristo ∧
    M.sedContraHold id_III_q4_a3 1 ∧
    ¬ M.obiectioHold id_III_q4_a3 1 ∧
    ¬ M.obiectioHold id_III_q4_a3 2 ∧
    ¬ M.obiectioHold id_III_q4_a3 3 := by
  obtain ⟨hIP, hDisp, _, _, h43, _⟩ := hB
  obtain ⟨hHomo, hNoProp, hNoPlur, _, hSC, hE1, hE2, hE3⟩ := h43
  exact ⟨hIP.1, hHomo, hNoProp, hNoPlur, hSC,
    (hDisp.1 id_III_q4_a3 1 1 hE1).2,
    (hDisp.1 id_III_q4_a3 2 2 hE2).2,
    (hDisp.1 id_III_q4_a3 3 3 hE3).2⟩

/--
@provenance st_id="III.q4.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Suppositum", "Esse", "Simpliciter", "SecundumQuid"]
@english_summary "Whether the Son of God ought to have assumed human nature abstracted from all individuals. Proves via IP-0042 and OntologiaPrima that human nature (a rational composite substance distinct from ActusPurus) includes sensible matter in its specific definition and requires a singular suppositum for visible converse and merit; hence it was assumed in atomo (singularly), distinguishing abstraction of intellect in RES_2 -> OBJ_2 and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q4_a4 (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0042_individuatio_hylomorphica_et_singularitas_carnis ∧
    M.onto.gradus M.naturaHumanaChristi ≠ M.onto.gradus M.verbumDei ∧
    M.onto.esseIdemCumEssentia M.verbumDei ∧
    M.naturaHumanaAssumptaInMode .inAtomoSingulari ∧
    ¬ M.naturaHumanaAssumptaInMode .perSeSeparataUtPlatonici ∧
    ¬ M.naturaHumanaAssumptaInMode .utInIntellectuDivino ∧
    ¬ M.naturaHumanaAssumptaInMode .utInIntellectuHumano ∧
    M.materiaSensibilisInDefinitioneHominis ∧
    M.operatioMeritoriaRequiritSuppositumSingulare ∧
    (¬ M.predAssumptioAbstracta.simpliciter M.naturaHumanaChristi ∧
     M.predAssumptioAbstracta.secundumQuid .secundumAbstractionemIntellectus M.naturaHumanaChristi) ∧
    M.sedContraHold id_III_q4_a4 1 ∧
    ¬ M.obiectioHold id_III_q4_a4 1 ∧
    ¬ M.obiectioHold id_III_q4_a4 2 ∧
    ¬ M.obiectioHold id_III_q4_a4 3 := by
  obtain ⟨hIP, hDisp, _, _, _, h44, _⟩ := hB
  obtain ⟨hGradH, hGradG, hAtom, hNoPlat, hNoDiv, hNoHum, hMat, hMer, hNotSimp, hSecInt, _, hSC, hE1, hE2, hE3⟩ := h44
  have hOnt := M.ip.bridge_ip_0042_gradus_hominis_et_actusPurus hIP.2.1 M.onto
    M.naturaHumanaChristi M.verbumDei hGradH hGradG
  exact ⟨hIP.2.1, hOnt.1, hOnt.2, hAtom, hNoPlat, hNoDiv, hNoHum, hMat, hMer,
    distinguo_simpliciter_secundumQuid M.predAssumptioAbstracta M.naturaHumanaChristi
      .secundumAbstractionemIntellectus hNotSimp hSecInt,
    hSC,
    (hDisp.1 id_III_q4_a4 1 1 hE1).2,
    (hDisp.2 id_III_q4_a4 2 2 hE2).2,
    (hDisp.1 id_III_q4_a4 3 3 hE3).2⟩

/--
@provenance st_id="III.q4.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Natura", "Conveniens", "Persona"]
@english_summary "Whether the Son of God ought to have assumed human nature in all individuals. Proves via IP-0042 that universal assumption across all supposita was unfitting: it would abolish the natural multitude of human supposita, derogate from Christ's Primogeniture among brethren, and violate the fitting unity of one Divine suppositum assuming one singular human nature, refuting all three objections."
-/
theorem thm_III_q4_a5 (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0042_individuatio_hylomorphica_et_singularitas_carnis ∧
    ¬ M.assumptioInOmnibusSuppositisConveniens ∧
    M.tollereturMultitudoSuppositorum ∧
    M.derogaretPrimogenituraeChristi ∧
    M.conveniensUnitasExUtraqueParte ∧
    M.modalis.possibile M.conveniensUnitasExUtraqueParte ∧
    M.sedContraHold id_III_q4_a5 1 ∧
    ¬ M.obiectioHold id_III_q4_a5 1 ∧
    ¬ M.obiectioHold id_III_q4_a5 2 ∧
    ¬ M.obiectioHold id_III_q4_a5 3 := by
  obtain ⟨hIP, hDisp, _, _, _, _, h45, _⟩ := hB
  obtain ⟨hNoAll, hMult, hPrim, hUnit, hConv, _, hSC, hE1, hE2, hE3⟩ := h45
  exact ⟨hIP.2.1, hNoAll, hMult, hPrim, hUnit, M.modalis.conv_impl_poss _ hConv, hSC,
    (hDisp.1 id_III_q4_a5 1 1 hE1).2,
    (hDisp.1 id_III_q4_a5 2 2 hE2).2,
    (hDisp.1 id_III_q4_a5 3 3 hE3).2⟩

/--
@provenance st_id="III.q4.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Conveniens", "Ratio"]
@english_summary "Whether it was fitting for the Son of God to assume human nature of the stock of Adam. Proves via IP-0042 that assumption from Adam's vanquished race was fitting (conveniens, hence possibile via OrdoModalis) for justice of satisfaction, human dignity in the conqueror, and manifestation of divine power raising a weakened nature, refuting all three objections."
-/
theorem thm_III_q4_a6 (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0042_individuatio_hylomorphica_et_singularitas_carnis ∧
    M.conveniensAssumereExStirpeAdae ∧
    M.modalis.possibile M.conveniensAssumereExStirpeAdae ∧
    M.iustitiaSatisfactionisExGenerePeccante ∧
    M.dignitasVictorisExStirpeVicta ∧
    M.manifestatioVirtutisDivinaeExInfirmo ∧
    M.sedContraHold id_III_q4_a6 1 ∧
    ¬ M.obiectioHold id_III_q4_a6 1 ∧
    ¬ M.obiectioHold id_III_q4_a6 2 ∧
    ¬ M.obiectioHold id_III_q4_a6 3 := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, h46, _⟩ := hB
  obtain ⟨hAdae, hConv, hIust, hDig, hManif, _, hSC, hE1, hE2, hE3⟩ := h46
  exact ⟨hIP.2.1, hAdae, M.modalis.conv_impl_poss _ hConv, hIust, hDig, hManif, hSC,
    (hDisp.1 id_III_q4_a6 1 1 hE1).2,
    (hDisp.1 id_III_q4_a6 2 2 hE2).2,
    (hDisp.1 id_III_q4_a6 3 3 hE3).2⟩

/--
@provenance st_id="III.q5.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Ratio"]
@english_summary "Whether the Son of God ought to have assumed a true body. Proves via IP-0043 that Christ assumed a real body rather than a Manichaean phantasm from the essence of human nature, the reality of His passion and our salvation (effect proportionate to cause), and divine truthfulness excluding all fiction, refuting all three objections."
-/
theorem thm_III_q5_a1 (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0043_integritas_carnis_et_animae_rationalis ∧
    M.corpusAssumptumEstSpecies .corpusVerumTerrenumCaroEtOssa ∧
    ¬ M.corpusAssumptumEstSpecies .corpusPhantasticumManes ∧
    M.salusRealisExigebatVeramMortem ∧
    M.veritasDivinaExcluditFictionem ∧
    M.sedContraHold id_III_q5_a1 1 ∧
    ¬ M.obiectioHold id_III_q5_a1 1 ∧
    ¬ M.obiectioHold id_III_q5_a1 2 ∧
    ¬ M.obiectioHold id_III_q5_a1 3 := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, _, h51, _⟩ := hB
  obtain ⟨hVer, hNoPhant, hSal, hTruth, _, hSC, hE1, hE2, hE3⟩ := h51
  exact ⟨hIP.2.2.1, hVer, hNoPhant, hSal, hTruth, hSC,
    (hDisp.1 id_III_q5_a1 1 1 hE1).2,
    (hDisp.1 id_III_q5_a1 2 2 hE2).2,
    (hDisp.1 id_III_q5_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q5.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["CorpusCaeleste", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Whether the Son of God ought to have assumed a carnal or earthly body. Proves independently of medieval PhysicalCosmology that Christ assumed true earthly flesh and bones (not a Valentinian heavenly body) required by human specific form, real hunger and Passion, and divine truthfulness, applying the Scholastic distinguo on RES_1 -> OBJ_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q5_a2 (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0043_integritas_carnis_et_animae_rationalis ∧
    M.corpusAssumptumEstSpecies .corpusVerumTerrenumCaroEtOssa ∧
    ¬ M.corpusAssumptumEstSpecies .corpusCaelesteValentinus ∧
    M.formaHumanaExigitCarnesEtOssa ∧
    M.passioEtFamesVeraeInCorporeChristi ∧
    M.veritasDivinaExcluditFictionem ∧
    (¬ M.predCorpusTerrenum.simpliciter M.caroChristi ∧
     M.predCorpusTerrenum.secundumQuid .exCarnibusEtOssibusTerrenis M.caroChristi) ∧
    M.sedContraHold id_III_q5_a2 1 ∧
    ¬ M.obiectioHold id_III_q5_a2 1 ∧
    ¬ M.obiectioHold id_III_q5_a2 2 ∧
    ¬ M.obiectioHold id_III_q5_a2 3 := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, _, _, h52, _⟩ := hB
  obtain ⟨hVer, hNoCael, hForm, hPass, hTruth, hNotSimp, hSecTerr, _, hSC, hE1, hE2, hE3⟩ := h52
  have hDist := M.ip.bridge_ip_0043_distinguo_partium hIP.2.2.1
    M.predCorpusTerrenum M.caroChristi .exCarnibusEtOssibusTerrenis hNotSimp hSecTerr
  exact ⟨hIP.2.2.1, hVer, hNoCael, hForm, hPass, hTruth, hDist, hSC,
    (hDisp.2 id_III_q5_a2 1 1 hE1).2,
    (hDisp.1 id_III_q5_a2 2 2 hE2).2,
    (hDisp.1 id_III_q5_a2 3 3 hE3).2⟩

/--
@provenance st_id="III.q5.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "Natura", "Substantia"]
@english_summary "Whether the Son of God assumed a soul. Proves via IP-0043 against Arius and Apollinaris that Christ assumed a true human soul as substantial form: Gospel affections are real rather than metaphorical, human liberation requires healing the soul, and without the soul flesh and bones exist only equivocally, refuting all three objections."
-/
theorem thm_III_q5_a3 (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0043_integritas_carnis_et_animae_rationalis ∧
    M.assumpsitAnimamRationalem ∧
    M.affectusEvangeliciVeriNonMetaphorici ∧
    M.sineAnimaCaroEtOssaAequivoca ∧
    M.onto.formaSubstantialis M.animaChristi ∧
    M.sedContraHold id_III_q5_a3 1 ∧
    ¬ M.obiectioHold id_III_q5_a3 1 ∧
    ¬ M.obiectioHold id_III_q5_a3 2 ∧
    ¬ M.obiectioHold id_III_q5_a3 3 := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, _, _, _, h53, _⟩ := hB
  obtain ⟨hAn, hAff, hAeq, hForm, _, hSC, hE1, hE2, hE3⟩ := h53
  exact ⟨hIP.2.2.1, hAn, hAff, hAeq, hForm, hSC,
    (hDisp.1 id_III_q5_a3 1 1 hE1).2,
    (hDisp.1 id_III_q5_a3 2 2 hE2).2,
    (hDisp.1 id_III_q5_a3 3 3 hE3).2⟩

/--
@provenance st_id="III.q5.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "FormaSubstantialis", "Gratia", "Natura"]
@english_summary "Whether the Son of God assumed a human mind or intellect. Proves via IP-0043 against the Apollinarist fallback that Christ assumed a human mind/intellect: His marveling requires collation of cause and effect, sin and justifying grace reside in the mind (what was not assumed is not healed), and rational form is required for true human flesh, refuting all three objections."
-/
theorem thm_III_q5_a4 (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0043_integritas_carnis_et_animae_rationalis ∧
    M.assumpsitMentemSiveIntellectum ∧
    M.admiratioChristiExigitRationem ∧
    M.culpaEtGratiaIustificansInMente ∧
    M.quodNonAssumptumNonEstSanabile ∧
    M.sedContraHold id_III_q5_a4 1 ∧
    ¬ M.obiectioHold id_III_q5_a4 1 ∧
    ¬ M.obiectioHold id_III_q5_a4 2 ∧
    ¬ M.obiectioHold id_III_q5_a4 3 := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, h54, _⟩ := hB
  obtain ⟨hMens, hAdm, hCulp, hSan, _, hSC, hE1, hE2, hE3⟩ := h54
  exact ⟨hIP.2.2.1, hMens, hAdm, hCulp, hSan, hSC,
    (hDisp.1 id_III_q5_a4 1 1 hE1).2,
    (hDisp.1 id_III_q5_a4 2 2 hE2).2,
    (hDisp.1 id_III_q5_a4 3 3 hE3).2⟩

/--
@provenance st_id="III.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "PerSe", "Simpliciter", "SecundumQuid"]
@english_summary "Whether the Son of God assumed flesh through the medium of the soul. Proves via IP-0044 that the whole human nature was united simultaneously in time, yet in the order of nature (by dignity and essential causality, CausalitasModus.perSe ≠ perAccidens) the Word assumed flesh through the medium of the rational soul, distinguishing OBJ_1 and OBJ_2 in RES_1 and RES_2 and refuting OBJ_3."
-/
theorem thm_III_q6_a1 (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0044_ordo_naturae_dignitatis_et_intentionis_simultaneus ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.simulTemporeTotaNaturaAssumpta ∧
    M.assumpsitCarnemMedianteAnimaInOrdineNaturae ∧
    M.animaMediaSecundumDignitatemEtCausalitatem ∧
    (¬ M.predMediumSoul.simpliciter M.caroChristi ∧
     M.predMediumSoul.secundumQuid .quoadOrdinemDignitatisEtCausalitatis M.caroChristi) ∧
    ¬ M.predMediumSoul.secundumQuid .quoadOrdinemTemporis M.caroChristi ∧
    M.sedContraHold id_III_q6_a1 1 ∧
    ¬ M.obiectioHold id_III_q6_a1 1 ∧
    ¬ M.obiectioHold id_III_q6_a1 2 ∧
    ¬ M.obiectioHold id_III_q6_a1 3 := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, h61, _⟩ := hB
  obtain ⟨hSimul, hMedAn, hDigCaus, hNotSimp, hNotTemp, hSecDig, _, hSC, hE1, hE2, hE3⟩ := h61
  have hCaus := M.ip.bridge_ip_0044_ordo_causalitatis hIP.2.2.2.1
  exact ⟨hIP.2.2.2.1, hCaus, hSimul, hMedAn, hDigCaus,
    distinguo_simpliciter_secundumQuid M.predMediumSoul M.caroChristi
      .quoadOrdinemDignitatisEtCausalitatis hNotSimp hSecDig,
    hNotTemp, hSC,
    (hDisp.2 id_III_q6_a1 1 1 hE1).2,
    (hDisp.2 id_III_q6_a1 2 2 hE2).2,
    (hDisp.1 id_III_q6_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q6.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Ratio"]
@english_summary "Whether the Son of God assumed a soul through the medium of the spirit or mind. Proves via IP-0044 that in the order of dignity and congruity of assumption, the soul is assumable through its highest part—the mind or intellect—wherein resides its likeness and capacity for God, refuting all three objections."
-/
theorem thm_III_q6_a2 (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0044_ordo_naturae_dignitatis_et_intentionis_simultaneus ∧
    M.assumpsitAnimamMedianteMenteInOrdineNaturae ∧
    M.mensSupremaSimilitudoDeiInAnima ∧
    M.sedContraHold id_III_q6_a2 1 ∧
    ¬ M.obiectioHold id_III_q6_a2 1 ∧
    ¬ M.obiectioHold id_III_q6_a2 2 ∧
    ¬ M.obiectioHold id_III_q6_a2 3 := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, h62, _⟩ := hB
  obtain ⟨hMedM, hSupr, _, hSC, hE1, hE2, hE3⟩ := h62
  exact ⟨hIP.2.2.2.1, hMedM, hSupr, hSC,
    (hDisp.1 id_III_q6_a2 1 1 hE1).2,
    (hDisp.1 id_III_q6_a2 2 2 hE2).2,
    (hDisp.1 id_III_q6_a2 3 3 hE3).2⟩

/--
@provenance st_id="III.q6.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Esse", "Suppositum"]
@english_summary "Whether the soul was assumed before the flesh by the Son of God. Proves via IP-0044 against Origen that Christ's soul did not pre-exist before the body and was not assumed prior to the flesh, but was created at the exact instant of its infusion into the body, refuting all three objections."
-/
theorem thm_III_q6_a3 (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0044_ordo_naturae_dignitatis_et_intentionis_simultaneus ∧
    ¬ M.animaPriusAssumptaQuamCaro ∧
    ¬ M.animaPraeexistensAnteCorpusUtOrigenes ∧
    M.animaCreataSimulCumInfusioneInCorpus ∧
    M.sedContraHold id_III_q6_a3 1 ∧
    ¬ M.obiectioHold id_III_q6_a3 1 ∧
    ¬ M.obiectioHold id_III_q6_a3 2 ∧
    ¬ M.obiectioHold id_III_q6_a3 3 := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, h63, _⟩ := hB
  obtain ⟨hNoPrius, hNoOrig, hCreata, _, hSC, hE1, hE2, hE3⟩ := h63
  exact ⟨hIP.2.2.2.1, hNoPrius, hNoOrig, hCreata, hSC,
    (hDisp.1 id_III_q6_a3 1 1 hE1).2,
    (hDisp.1 id_III_q6_a3 2 2 hE2).2,
    (hDisp.1 id_III_q6_a3 3 3 hE3).2⟩

/--
@provenance st_id="III.q6.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Whether the flesh of Christ was assumed by the Word before being united to the soul. Proves via IP-0044 that flesh is assumable only through its order to the rational soul and substantial alteration terminates at the instant the form is introduced, so flesh was not assumed before animation, distinguishing OBJ_2 in RES_2 and refuting OBJ_1 and OBJ_3."
-/
theorem thm_III_q6_a4 (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0044_ordo_naturae_dignitatis_et_intentionis_simultaneus ∧
    ¬ M.caroPriusAssumptaQuamUnitaAnimae ∧
    M.alteratioTerminaturInInstantiFormae ∧
    (¬ M.predFleshOrder.simpliciter M.caroChristi ∧
     M.predFleshOrder.secundumQuid .quoadOrdinemDignitatisEtCausalitatis M.caroChristi) ∧
    M.sedContraHold id_III_q6_a4 1 ∧
    ¬ M.obiectioHold id_III_q6_a4 1 ∧
    ¬ M.obiectioHold id_III_q6_a4 2 ∧
    ¬ M.obiectioHold id_III_q6_a4 3 := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, h64, _⟩ := hB
  obtain ⟨hNoCaro, hAlt, hNotSimp, hSecDig, _, hSC, hE1, hE2, hE3⟩ := h64
  exact ⟨hIP.2.2.2.1, hNoCaro, hAlt,
    distinguo_simpliciter_secundumQuid M.predFleshOrder M.caroChristi
      .quoadOrdinemDignitatisEtCausalitatis hNotSimp hSecDig,
    hSC,
    (hDisp.1 id_III_q6_a4 1 1 hE1).2,
    (hDisp.2 id_III_q6_a4 2 2 hE2).2,
    (hDisp.1 id_III_q6_a4 3 3 hE3).2⟩

/--
@provenance st_id="III.q6.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intentio", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Whether the whole human nature was assumed through the medium of the parts. Proves via IP-0044 that in the order of the agent's intention—prior to material execution—what is complete precedes what is incomplete, so the Word assumed the parts through the medium of the whole rather than the whole through the parts, distinguishing OBJ_1 in RES_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q6_a5 (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0044_ordo_naturae_dignitatis_et_intentionis_simultaneus ∧
    ¬ M.totaNaturaAssumptaMediantibusPartibus ∧
    M.partesAssumptaeMedianteTotaNaturaInIntentione ∧
    (¬ M.predWholeVsPartsOrder.simpliciter M.naturaHumanaChristi ∧
     M.predWholeVsPartsOrder.secundumQuid .quoadOrdinemExecutionisMateriae M.naturaHumanaChristi) ∧
    ¬ M.predWholeVsPartsOrder.secundumQuid .quoadOrdinemIntentionisAgentis M.naturaHumanaChristi ∧
    M.sedContraHold id_III_q6_a5 1 ∧
    ¬ M.obiectioHold id_III_q6_a5 1 ∧
    ¬ M.obiectioHold id_III_q6_a5 2 ∧
    ¬ M.obiectioHold id_III_q6_a5 3 := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h65, _⟩ := hB
  obtain ⟨hNoTota, hPartes, hNotSimp, hNotInt, hSecExec, _, hSC, hE1, hE2, hE3⟩ := h65
  exact ⟨hIP.2.2.2.1, hNoTota, hPartes,
    distinguo_simpliciter_secundumQuid M.predWholeVsPartsOrder M.naturaHumanaChristi
      .quoadOrdinemExecutionisMateriae hNotSimp hSecExec,
    hNotInt, hSC,
    (hDisp.2 id_III_q6_a5 1 1 hE1).2,
    (hDisp.1 id_III_q6_a5 2 2 hE2).2,
    (hDisp.1 id_III_q6_a5 3 3 hE3).2⟩

/--
@provenance st_id="III.q6.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Esse", "Substantia", "Natura"]
@english_summary "Whether the human nature was assumed through the medium of grace. Proves via IP-0045 that neither gratia unionis (the personal esse itself as terminus) nor gratia habitualis (an accidental perfection consequent upon the union, GradusEntis.substantiaCompositaRationalis ≠ accidensInhaerens) is a formal medium of the assumption, while God's gratuitous will is its efficient cause, refuting all three objections."
-/
theorem thm_III_q6_a6 (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    M.ip.ip_0045_gratia_unionis_non_medium_formale ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.accidensInhaerens ∧
    M.onto.gradus M.gratiaHabitualis = GradusEntis.accidensInhaerens ∧
    ¬ M.naturaAssumptaMedianteGratiaUtMedioFormali ∧
    M.gratiaUnionisEstIpsumEssePersonaleUtTerminus ∧
    M.gratiaHabitualisEstEffectusConsequensUnionem ∧
    M.voluntasDeiGratisEstCausaEfficiensUnionis ∧
    M.sedContraHold id_III_q6_a6 1 ∧
    ¬ M.obiectioHold id_III_q6_a6 1 ∧
    ¬ M.obiectioHold id_III_q6_a6 2 ∧
    ¬ M.obiectioHold id_III_q6_a6 3 := by
  obtain ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h66⟩ := hB
  obtain ⟨hAcc, hNoMed, hTerm, hEff, hEffCausa, _, hSC, hE1, hE2, hE3⟩ := h66
  have hSubNeAcc := M.ip.bridge_ip_0045_substantia_non_accidens hIP.2.2.2.2
  exact ⟨hIP.2.2.2.2, hSubNeAcc, hAcc, hNoMed, hTerm, hEff, hEffCausa, hSC,
    (hDisp.1 id_III_q6_a6 1 1 hE1).2,
    (hDisp.1 id_III_q6_a6 2 2 hE2).2,
    (hDisp.1 id_III_q6_a6 3 3 hE3).2⟩

/-! ### Cluster Synthesis, Physics-Invariance & Disputatio Census -/

/-- Physics-invariance witness for `III.q5.a2`: core Christological doctrine holds independently
of `PhysicalCosmology`, whereas `IP-PHYS-0041` separates `AristotelianPtolemaicCosmology` from
`ModernDetachedCosmology`. -/
theorem thm_III_q5_a2_phys_invariant (M : III_Q04_Q06_DeIncarnationeState) (hB : RespondeoBody M) :
    (M.corpusAssumptumEstSpecies .corpusVerumTerrenumCaroEtOssa ∧
     ¬ M.corpusAssumptumEstSpecies .corpusCaelesteValentinus ∧
     M.passioEtFamesVeraeInCorporeChristi) ∧
    @PhysicalCosmologyPremisesIII_Q04_Q06_DeIncarnatione.ip_phys_0041_corpus_caeleste_impassibile_et_elementa
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q04_Q06_DeIncarnatione.ip_phys_0041_corpus_caeleste_impassibile_et_elementa
      ModernDetachedCosmology detachedPhysIP := by
  have h52 := thm_III_q5_a2 M hB
  exact ⟨⟨h52.2.1, h52.2.2.1, h52.2.2.2.2.1⟩, ip_phys_0041_mutabilis.1, ip_phys_0041_mutabilis.2⟩

/-- Exact 16-article *Disputatio* census matching the packet (`0` non-bijective articles). -/
def censusCluster : List CensusDisputationis :=
  [ ⟨id_III_q4_a1, 4, 1, 4, true⟩
  , ⟨id_III_q4_a2, 3, 1, 3, true⟩
  , ⟨id_III_q4_a3, 3, 1, 3, true⟩
  , ⟨id_III_q4_a4, 3, 1, 3, true⟩
  , ⟨id_III_q4_a5, 3, 1, 3, true⟩
  , ⟨id_III_q4_a6, 3, 1, 3, true⟩
  , ⟨id_III_q5_a1, 3, 1, 3, true⟩
  , ⟨id_III_q5_a2, 3, 1, 3, true⟩
  , ⟨id_III_q5_a3, 3, 1, 3, true⟩
  , ⟨id_III_q5_a4, 3, 1, 3, true⟩
  , ⟨id_III_q6_a1, 3, 1, 3, true⟩
  , ⟨id_III_q6_a2, 3, 1, 3, true⟩
  , ⟨id_III_q6_a3, 3, 1, 3, true⟩
  , ⟨id_III_q6_a4, 3, 1, 3, true⟩
  , ⟨id_III_q6_a5, 3, 1, 3, true⟩
  , ⟨id_III_q6_a6, 3, 1, 3, true⟩
  ]

/-- Kernel-checked census invariants: 16 articles, 0 non-bijective, 49 objections, 16 *sed contra*, 49 replies. -/
theorem census_III_Q04_Q06_verificatus :
    censusCluster.length = 16 ∧
    (censusCluster.filter (fun c => !c.estBiectiva)).length = 0 ∧
    (censusCluster.foldl (fun acc c => acc + c.numObiectiones) 0) = 49 ∧
    (censusCluster.foldl (fun acc c => acc + c.numSedContra) 0) = 16 ∧
    (censusCluster.foldl (fun acc c => acc + c.numResponsiones) 0) = 49 := by
  decide

end FormalSumma.Adjudicated.III_Q04_Q06_DeIncarnatione
