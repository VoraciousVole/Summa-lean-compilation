import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Sacraments

/-!
@provenance st_id="III.q75.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Transsubstantiatio", "CorpusChristiVerum", "SanguisChristi", "Substantia", "FormaSubstantialis", "Accidens", "SineSubiecto", "AptitudoAdSubiectum", "DimensioQuantitativa", "SpeciesSacramentalis", "SecundumSe", "PerSe", "PerAccidens", "Conveniens", "Possibile", "Esse", "Ens", "Motus", "Natura", "Virtus", "Lex", "Sacramentum", "Determinatio"]
@english_summary "Specification-only BlindB module for cluster III_Q75_Q77_TranssubstantiatioEtAccidentia (16 articles: ST III qq. 75 and 77). Defines pure Prop signatures and dialectical disputatio relations covering Real Presence, total substantial conversion without annihilation, non-bijective OBJ_3 absorption in III.q75.a5, and accidents sustained divinitus sine subiecto via AptitudoAdSubiectum and DimensioQuantitativa."
-/
namespace FormalSumma.BlindB.III_Q75_Q77

open FormalSumma.Kernel

/-- Resolution mode recorded in the many-to-many *Disputatio* graph for cluster articles. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | absorbedInRespondeo
  deriving DecidableEq, Repr

/-- Respects (*secundum quid*) employed across *distinguo* resolutions in ST III qq. 75 and 77. -/
inductive RespectusSacramentalis where
  | quoadSubstantiam
  | quoadSubiectum
  | quoadAptitudinem
  | quoadEsseActuale
  | quoadCausamDivinam
  | quoadMateriamPraeiacentem
  | quoadTempusInstantaneum
  | quoadActionem
  | quoadCorruptionem
  | quoadNutritionem
  deriving DecidableEq, Repr

/-- Mode of presence attributed to Christ's body and blood in the Eucharist (`III.q75.a1`). -/
inductive ModusPraesentiae where
  | secundumVeritatem
  | secundumSignumTantum
  | secundumFigurumTantum
  | localiterDimensive
  | sacramentaliterPerModumSubstantiae
  deriving DecidableEq, Repr

/-- Taxonomy of candidate changes contrasted with `Transsubstantiatio` (`III.q75.a3`-`a4`). -/
inductive GenusMutationisEucharisticae where
  | transsubstantiatio
  | annihilatio
  | resolutioInMateriamPraeexistentem
  | alteratioAccidentalis
  | generatioSubstantialis
  | corruptioSubstantialis
  deriving DecidableEq, Repr

/-- Threefold reason why a change can be instantaneous (`III.q75.a7`, Respondeo). -/
inductive RatioInstantaneitatis where
  | exParteFormae
  | exParteSubiecti
  | exParteAgentisInfiniti
  deriving DecidableEq, Repr

/-- Predication senses of "The body of Christ is made out of bread" (`III.q75.a8`). -/
inductive ModusPredicationisConversionis where
  | exPaneUtMateria
  | exPaneUtTerminoAQuo
  | inCorpusChristiUtTerminoAdQuem
  deriving DecidableEq, Repr

/-- Quantitative condition governing liquid admixture with consecrated wine (`III.q77.a8`). -/
inductive StatusAdmixtionis where
  | manetSpeciesVini
  | corrumpiturSpeciesVini
  deriving DecidableEq, Repr

/-- Many-to-many *Disputatio* specification tracking objections, explicit replies, *sed contra*,
and objections absorbed directly into the *Respondeo* (e.g., `III.q75.a5`, `OBJ_3`). -/
structure DisputatioMap where
  obiectioExistit       : ArticulusId → String → Prop
  sedContraExistit      : ArticulusId → Prop
  responsioExistit      : ArticulusId → String → Prop
  respondeturPer        : ArticulusId → String → String → ModusResolutionis → Prop
  absorbeturInRespondeo : ArticulusId → String → Prop
  nonBijectiva          : ArticulusId → Prop

/-- Canonical `ArticulusId` constants for the 16 articles in cluster `III_Q75_Q77`. -/
abbrev id_III_q75_a1 : ArticulusId := ⟨"III.q75.a1"⟩
abbrev id_III_q75_a2 : ArticulusId := ⟨"III.q75.a2"⟩
abbrev id_III_q75_a3 : ArticulusId := ⟨"III.q75.a3"⟩
abbrev id_III_q75_a4 : ArticulusId := ⟨"III.q75.a4"⟩
abbrev id_III_q75_a5 : ArticulusId := ⟨"III.q75.a5"⟩
abbrev id_III_q75_a6 : ArticulusId := ⟨"III.q75.a6"⟩
abbrev id_III_q75_a7 : ArticulusId := ⟨"III.q75.a7"⟩
abbrev id_III_q75_a8 : ArticulusId := ⟨"III.q75.a8"⟩
abbrev id_III_q77_a1 : ArticulusId := ⟨"III.q77.a1"⟩
abbrev id_III_q77_a2 : ArticulusId := ⟨"III.q77.a2"⟩
abbrev id_III_q77_a3 : ArticulusId := ⟨"III.q77.a3"⟩
abbrev id_III_q77_a4 : ArticulusId := ⟨"III.q77.a4"⟩
abbrev id_III_q77_a5 : ArticulusId := ⟨"III.q77.a5"⟩
abbrev id_III_q77_a6 : ArticulusId := ⟨"III.q77.a6"⟩
abbrev id_III_q77_a7 : ArticulusId := ⟨"III.q77.a7"⟩
abbrev id_III_q77_a8 : ArticulusId := ⟨"III.q77.a8"⟩

/-- Top-level signature-first specification record for `III_Q75_Q77_TranssubstantiatioEtAccidentia`.
Reuses `OntologiaPrima`, `OrdoModalis`, `StatusConsecrationis`, `QualifiedPred`, and
`DistinctioReEtRatione` from `FormalSumma.Kernel`. -/
structure SpecIII_Q75_Q77 (U : Type) where
  ontologia                 : OntologiaPrima U
  ordoModalis               : OrdoModalis
  statusConsecrationis      : StatusConsecrationis U
  distinctio                : DistinctioReEtRatione U
  disputatio                : DisputatioMap
  -- Core designated entities
  panis                     : U
  vinum                     : U
  corpusChristiVerum        : U
  sanguisChristi            : U
  quantitasDimensiva        : U
  formaSubstPanis           : U
  materiaPrimaPanis         : U
  -- Domain classifiers
  speciesSacramentalis      : U → Prop
  accidensAliud             : U → Prop
  corpusExtrinsecum         : U → Prop
  liquorAdmixtus            : U → Prop
  parsSpeciesDivisa         : U → Prop
  -- Epistemic and ontological predicates for q. 75 (Real Presence and Transubstantiation)
  praesentiaModi            : U → ModusPraesentiae → Prop
  deprehenditurSensu        : U → Prop
  perFidemCognoscitur       : U → Prop
  substantiaAnte            : U → Prop
  substantiaPost            : U → Prop
  remanetPostConsecrationem : U → Prop
  mutatioAccidit            : U → GenusMutationisEucharisticae → Prop
  conversioTotalis          : U → U → Prop
  estMutatioInstantanea     : U → Prop
  ratioInstantaneitatis     : U → RatioInstantaneitatis → Prop
  propositioConversioVera   : ModusPredicationisConversionis → Prop
  -- Qualified Scholastic distinctions (*simpliciter* vs. *secundum quid*)
  annihilatioQualificata    : QualifiedPred U RespectusSacramentalis
  instantiaQualificata      : QualifiedPred U RespectusSacramentalis
  inhaerentiaQualificata    : QualifiedPred U RespectusSacramentalis
  subiectumQualificatum     : QualifiedPred U RespectusSacramentalis
  corruptioQualificata      : QualifiedPred U RespectusSacramentalis
  nutritioQualificata       : QualifiedPred U RespectusSacramentalis
  -- Domain predicates for q. 77 (Accidents *sine subiecto* and their operations)
  sustentaturDivinitus      : U → Prop
  subiectumProximatum       : U → U → Prop
  virtusDivinaSuppletMateriam : U → Prop
  potestImmutareExtrinsecum : U → U → Prop
  potestCorrumpi            : U → Prop
  corruptaSpecies           : U → Prop
  potestGenerariEx          : U → Prop
  potestNutrire             : U → Prop
  fractioFitIn              : U → Prop
  totusChristusSubParte     : U → Prop
  potestAdmisceriLiquidum   : U → U → Prop
  statusPostAdmixtionem     : U → StatusAdmixtionis → Prop
  sanguisPraesensPostAdmix  : U → Prop

/-- Helper specification predicate for a standard bijective objection-reply edge. -/
def disputatioResolvit (D : DisputatioMap) (art : ArticulusId)
    (obj res : String) (m : ModusResolutionis) : Prop :=
  D.obiectioExistit art obj ∧ D.responsioExistit art res ∧ D.respondeturPer art obj res m

/-- Helper specification capturing the non-bijective *Disputatio* of `III.q75.a5`:
4 objections (`OBJ_1`..`OBJ_4`), 1 `SedContra`, 3 explicit replies (`RES_1`->`OBJ_1`,
`RES_2`->`OBJ_2`, `RES_3`->`OBJ_4`), and `OBJ_3` absorbed directly in `Respondeo`. -/
def disputatio_III_q75_a5 (D : DisputatioMap) : Prop :=
  D.nonBijectiva id_III_q75_a5 ∧
  D.sedContraExistit id_III_q75_a5 ∧
  disputatioResolvit D id_III_q75_a5 "OBJ_1" "RES_1" ModusResolutionis.refutedPremise ∧
  disputatioResolvit D id_III_q75_a5 "OBJ_2" "RES_2" ModusResolutionis.refutedPremise ∧
  disputatioResolvit D id_III_q75_a5 "OBJ_4" "RES_3" ModusResolutionis.refutedPremise ∧
  D.obiectioExistit id_III_q75_a5 "OBJ_3" ∧
  D.absorbeturInRespondeo id_III_q75_a5 "OBJ_3" ∧
  ¬ ∃ (res : String) (m : ModusResolutionis), D.respondeturPer id_III_q75_a5 "OBJ_3" res m

/-!
@provenance st_id="III.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CorpusChristiVerum", "SanguisChristi", "Sacramentum", "Conveniens", "Possibile", "SecundumSe", "PerSe"]
@english_summary "Whether the body of Christ is in this sacrament in very truth, or merely as in a figure or sign. Affirms true, real, and sacramental presence of Christ's body and blood (not detected by sense, known by faith, not merely figurative or sign-only)."
-/
def thesis_III_q75_a1 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.praesentiaModi S.corpusChristiVerum ModusPraesentiae.secundumVeritatem ∧
  S.praesentiaModi S.sanguisChristi ModusPraesentiae.secundumVeritatem ∧
  S.praesentiaModi S.corpusChristiVerum ModusPraesentiae.sacramentaliterPerModumSubstantiae ∧
  ¬ S.praesentiaModi S.corpusChristiVerum ModusPraesentiae.secundumSignumTantum ∧
  ¬ S.praesentiaModi S.corpusChristiVerum ModusPraesentiae.secundumFigurumTantum ∧
  ¬ S.praesentiaModi S.corpusChristiVerum ModusPraesentiae.localiterDimensive ∧
  ¬ S.deprehenditurSensu S.corpusChristiVerum ∧
  S.perFidemCognoscitur S.corpusChristiVerum ∧
  S.ordoModalis.conveniens (S.praesentiaModi S.corpusChristiVerum ModusPraesentiae.secundumVeritatem) ∧
  S.ordoModalis.possibile (S.praesentiaModi S.corpusChristiVerum ModusPraesentiae.secundumVeritatem) ∧
  S.disputatio.sedContraExistit id_III_q75_a1 ∧
  disputatioResolvit S.disputatio id_III_q75_a1 "OBJ_1" "RES_1" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q75_a1 "OBJ_2" "RES_2" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q75_a1 "OBJ_3" "RES_3" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q75_a1 "OBJ_4" "RES_4" ModusResolutionis.refutedPremise

/-!
@provenance st_id="III.q75.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "CorpusChristiVerum", "SanguisChristi", "Sacramentum", "Esse", "Motus"]
@english_summary "Whether the substance of the bread and wine remains in this sacrament after consecration. Denies persistence of bread and wine substances after consecration, since Christ's true body and blood cannot become present without conversion of the prior substances."
-/
def thesis_III_q75_a2 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.statusConsecrationis.substantiaPanisAnte ∧
  S.substantiaAnte S.panis ∧
  S.substantiaAnte S.vinum ∧
  ¬ S.statusConsecrationis.substantiaPanisPost ∧
  ¬ S.substantiaPost S.panis ∧
  ¬ S.substantiaPost S.vinum ∧
  S.statusConsecrationis.corpusChristiVerumPost ∧
  S.substantiaPost S.corpusChristiVerum ∧
  S.substantiaPost S.sanguisChristi ∧
  S.disputatio.sedContraExistit id_III_q75_a2 ∧
  disputatioResolvit S.disputatio id_III_q75_a2 "OBJ_1" "RES_1" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q75_a2 "OBJ_2" "RES_2" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q75_a2 "OBJ_3" "RES_3" ModusResolutionis.refutedPremise

/-!
@provenance st_id="III.q75.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "Natura", "Possibile", "SecundumSe", "PerSe", "Transsubstantiatio"]
@english_summary "Whether the substance of the bread or wine is annihilated or dissolved into pre-existing matter after consecration. Denies both annihilation and resolution into prior matter; RES_2 distinguishes OBJ_2 secundum quid between ceasing to exist as bread and falling into absolute nothingness."
-/
def thesis_III_q75_a3 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  ¬ S.statusConsecrationis.annihilatioPanis ∧
  ¬ S.mutatioAccidit S.panis GenusMutationisEucharisticae.annihilatio ∧
  ¬ S.mutatioAccidit S.vinum GenusMutationisEucharisticae.annihilatio ∧
  ¬ S.mutatioAccidit S.panis GenusMutationisEucharisticae.resolutioInMateriamPraeexistentem ∧
  ¬ S.mutatioAccidit S.vinum GenusMutationisEucharisticae.resolutioInMateriamPraeexistentem ∧
  ¬ S.annihilatioQualificata.simpliciter S.panis ∧
  S.annihilatioQualificata.secundumQuid RespectusSacramentalis.quoadSubstantiam S.panis ∧
  S.disputatio.sedContraExistit id_III_q75_a3 ∧
  disputatioResolvit S.disputatio id_III_q75_a3 "OBJ_1" "RES_1" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q75_a3 "OBJ_2" "RES_2" ModusResolutionis.distinguishedSecundumQuid ∧
  disputatioResolvit S.disputatio id_III_q75_a3 "OBJ_3" "RES_3" ModusResolutionis.refutedPremise

/-!
@provenance st_id="III.q75.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Transsubstantiatio", "Substantia", "FormaSubstantialis", "CorpusChristiVerum", "Possibile", "Virtus", "Ens"]
@english_summary "Whether bread can be converted into the body of Christ. Affirms total substantial conversion (transsubstantiatio) of the whole substance of bread into Christ's body without annihilation, leaving accidents sustained in dimensive quantity."
-/
def thesis_III_q75_a4 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.ordoModalis.possibile (S.mutatioAccidit S.panis GenusMutationisEucharisticae.transsubstantiatio) ∧
  S.mutatioAccidit S.panis GenusMutationisEucharisticae.transsubstantiatio ∧
  S.mutatioAccidit S.vinum GenusMutationisEucharisticae.transsubstantiatio ∧
  S.conversioTotalis S.panis S.corpusChristiVerum ∧
  S.conversioTotalis S.vinum S.sanguisChristi ∧
  estTranssubstantiatioVera S.statusConsecrationis ∧
  S.disputatio.sedContraExistit id_III_q75_a4 ∧
  disputatioResolvit S.disputatio id_III_q75_a4 "OBJ_1" "RES_1" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q75_a4 "OBJ_2" "RES_2" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q75_a4 "OBJ_3" "RES_3" ModusResolutionis.refutedPremise

/-!
@provenance st_id="III.q75.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "Substantia", "SineSubiecto", "CorpusChristiVerum", "SpeciesSacramentalis", "Conveniens"]
@english_summary "Whether the accidents of the bread and wine remain after the change. Affirms sensory evidence that all bread and wine accidents remain without inhering in Christ's body. Non-bijective disputatio: 4 objections, 3 explicit replies (RES_3 answers OBJ_4), and OBJ_3 is absorbed directly in the Respondeo."
-/
def thesis_III_q75_a5 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.statusConsecrationis.accidentiaPanisRemanent ∧
  (∀ a : U, S.speciesSacramentalis a →
    S.remanetPostConsecrationem a ∧
    S.deprehenditurSensu a ∧
    S.ontologia.gradus a = GradusEntis.speciesSacramentalisSineSubiecto ∧
    ¬ S.ontologia.inhaerentiaActualis a) ∧
  disputatio_III_q75_a5 S.disputatio

/-!
@provenance st_id="III.q75.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["FormaSubstantialis", "Substantia", "MateriaPrima", "Transsubstantiatio", "Esse"]
@english_summary "Whether the substantial form of the bread remains after consecration. Denies permanence of both the substantial form and prime matter of bread, because transubstantiation converts the whole substance."
-/
def thesis_III_q75_a6 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.ontologia.formaSubstantialis S.formaSubstPanis ∧
  S.ontologia.materiaPrima S.materiaPrimaPanis ∧
  ¬ S.remanetPostConsecrationem S.formaSubstPanis ∧
  ¬ S.remanetPostConsecrationem S.materiaPrimaPanis ∧
  S.statusConsecrationis.estConversioTotalis ∧
  S.disputatio.sedContraExistit id_III_q75_a6 ∧
  disputatioResolvit S.disputatio id_III_q75_a6 "OBJ_1" "RES_1" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q75_a6 "OBJ_2" "RES_2" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q75_a6 "OBJ_3" "RES_3" ModusResolutionis.refutedPremise

/-!
@provenance st_id="III.q75.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Motus", "Virtus", "Possibile", "SecundumSe", "PerSe", "Transsubstantiatio"]
@english_summary "Whether this change is wrought instantaneously. Affirms instantaneous conversion from the threefold reason (form, subject, infinite divine agent); RES_1 distinguishes OBJ_1 secundum quid between temporal utterance of the words and the instantaneous term of conversion."
-/
def thesis_III_q75_a7 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.estMutatioInstantanea S.panis ∧
  S.estMutatioInstantanea S.vinum ∧
  S.ratioInstantaneitatis S.panis RatioInstantaneitatis.exParteFormae ∧
  S.ratioInstantaneitatis S.panis RatioInstantaneitatis.exParteSubiecti ∧
  S.ratioInstantaneitatis S.panis RatioInstantaneitatis.exParteAgentisInfiniti ∧
  ¬ S.instantiaQualificata.simpliciter S.panis ∧
  S.instantiaQualificata.secundumQuid RespectusSacramentalis.quoadTempusInstantaneum S.panis ∧
  S.disputatio.sedContraExistit id_III_q75_a7 ∧
  disputatioResolvit S.disputatio id_III_q75_a7 "OBJ_1" "RES_1" ModusResolutionis.distinguishedSecundumQuid ∧
  disputatioResolvit S.disputatio id_III_q75_a7 "OBJ_2" "RES_2" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q75_a7 "OBJ_3" "RES_3" ModusResolutionis.refutedPremise

/-!
@provenance st_id="III.q75.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Substantia", "Transsubstantiatio", "Determinatio", "SecundumSe", "PerAccidens", "Lex"]
@english_summary "Whether the proposition 'The body of Christ is made out of bread' is false. Distinguishes material-cause predication (false, since bread does not remain as material substrate) from terminus-a-quo and terminus-ad-quem conversion predication (admissible)."
-/
def thesis_III_q75_a8 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  ¬ S.propositioConversioVera ModusPredicationisConversionis.exPaneUtMateria ∧
  S.propositioConversioVera ModusPredicationisConversionis.exPaneUtTerminoAQuo ∧
  S.propositioConversioVera ModusPredicationisConversionis.inCorpusChristiUtTerminoAdQuem ∧
  S.disputatio.sedContraExistit id_III_q75_a8 ∧
  disputatioResolvit S.disputatio id_III_q75_a8 "OBJ_1" "RES_1" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q75_a8 "OBJ_2" "RES_2" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q75_a8 "OBJ_3" "RES_3" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q75_a8 "OBJ_4" "RES_4" ModusResolutionis.refutedPremise

/-!
@provenance st_id="III.q77.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Accidens", "SineSubiecto", "AptitudoAdSubiectum", "InhaerentiaActualis", "Esse", "Ens", "Virtus"]
@english_summary "Whether the accidents remain in this sacrament without a subject. Affirms sacramental accidents are sustained divinitus sine subiecto, retaining AptitudoAdSubiectum while lacking actual inherence; RES_2 distinguishes OBJ_2 secundum quid on the definition of accident."
-/
def thesis_III_q77_a1 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  (∀ a : U, S.speciesSacramentalis a →
    S.sustentaturDivinitus a ∧
    S.ontologia.gradus a = GradusEntis.speciesSacramentalisSineSubiecto ∧
    S.ontologia.aptitudoAdSubiectum a ∧
    ¬ S.ontologia.inhaerentiaActualis a ∧
    ¬ S.inhaerentiaQualificata.simpliciter a ∧
    S.inhaerentiaQualificata.secundumQuid RespectusSacramentalis.quoadAptitudinem a ∧
    ¬ S.inhaerentiaQualificata.secundumQuid RespectusSacramentalis.quoadEsseActuale a) ∧
  S.disputatio.sedContraExistit id_III_q77_a1 ∧
  disputatioResolvit S.disputatio id_III_q77_a1 "OBJ_1" "RES_1" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q77_a1 "OBJ_2" "RES_2" ModusResolutionis.distinguishedSecundumQuid ∧
  disputatioResolvit S.disputatio id_III_q77_a1 "OBJ_3" "RES_3" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q77_a1 "OBJ_4" "RES_4" ModusResolutionis.refutedPremise

/-!
@provenance st_id="III.q77.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["DimensioQuantitativa", "Accidens", "SineSubiecto", "AptitudoAdSubiectum", "PerSe", "PerAccidens"]
@english_summary "Whether the dimensive quantity of the bread or wine is the subject of the other accidents. Affirms DimensioQuantitativa itself is sustained sine subiecto (retaining AptitudoAdSubiectum) and serves as the proximate subject of all other remaining sacramental accidents; RES_1 distinguishes OBJ_1 secundum quid."
-/
def thesis_III_q77_a2 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.statusConsecrationis.dimensioQuantitativaSust ∧
  S.sustentaturDivinitus S.quantitasDimensiva ∧
  S.ontologia.gradus S.quantitasDimensiva = GradusEntis.speciesSacramentalisSineSubiecto ∧
  S.ontologia.aptitudoAdSubiectum S.quantitasDimensiva ∧
  ¬ S.ontologia.inhaerentiaActualis S.quantitasDimensiva ∧
  (∀ a : U, S.accidensAliud a →
    S.subiectumProximatum a S.quantitasDimensiva ∧
    S.subiectumQualificatum.secundumQuid RespectusSacramentalis.quoadSubiectum a ∧
    ¬ S.subiectumQualificatum.simpliciter a) ∧
  S.disputatio.sedContraExistit id_III_q77_a2 ∧
  disputatioResolvit S.disputatio id_III_q77_a2 "OBJ_1" "RES_1" ModusResolutionis.distinguishedSecundumQuid ∧
  disputatioResolvit S.disputatio id_III_q77_a2 "OBJ_2" "RES_2" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q77_a2 "OBJ_3" "RES_3" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q77_a2 "OBJ_4" "RES_4" ModusResolutionis.refutedPremise

/-!
@provenance st_id="III.q77.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Ens", "Esse", "Accidens", "Virtus", "Natura", "PerSe"]
@english_summary "Whether the species remaining in this sacrament can change external objects. Because everything acts insofar as it is an actual being, the divinely sustained sacramental species retain power to alter external bodies."
-/
def thesis_III_q77_a3 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  (∀ a c : U, S.speciesSacramentalis a → S.corpusExtrinsecum c →
    S.sustentaturDivinitus a ∧ S.potestImmutareExtrinsecum a c) ∧
  S.disputatio.sedContraExistit id_III_q77_a3 ∧
  disputatioResolvit S.disputatio id_III_q77_a3 "OBJ_1" "RES_1" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q77_a3 "OBJ_2" "RES_2" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q77_a3 "OBJ_3" "RES_3" ModusResolutionis.refutedPremise

/-!
@provenance st_id="III.q77.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Motus", "Esse", "Accidens", "SpeciesSacramentalis", "PerAccidens", "Natura"]
@english_summary "Whether the sacramental species can be corrupted. Affirms corruption of the species (motus ex esse in non esse), distinguished secundum quid in RES_1 from corruption of a persisting substantial subject; Christ's body is not corrupted."
-/
def thesis_III_q77_a4 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  (∀ a : U, S.speciesSacramentalis a →
    S.potestCorrumpi a ∧
    ¬ S.corruptioQualificata.simpliciter a ∧
    S.corruptioQualificata.secundumQuid RespectusSacramentalis.quoadCorruptionem a) ∧
  ¬ S.potestCorrumpi S.corpusChristiVerum ∧
  S.disputatio.sedContraExistit id_III_q77_a4 ∧
  disputatioResolvit S.disputatio id_III_q77_a4 "OBJ_1" "RES_1" ModusResolutionis.distinguishedSecundumQuid ∧
  disputatioResolvit S.disputatio id_III_q77_a4 "OBJ_2" "RES_2" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q77_a4 "OBJ_3" "RES_3" ModusResolutionis.refutedPremise

/-!
@provenance st_id="III.q77.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["DimensioQuantitativa", "Virtus", "Natura", "Motus", "Accidens", "Substantia"]
@english_summary "Whether anything can be generated from the sacramental species. Since corruption of one is generation of another, something can be generated when the species corrupt, through divine power supplying the material role in dimensive quantity."
-/
def thesis_III_q77_a5 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.virtusDivinaSuppletMateriam S.quantitasDimensiva ∧
  (∀ a : U, S.speciesSacramentalis a →
    S.corruptaSpecies a → S.potestGenerariEx a) ∧
  ¬ S.potestGenerariEx S.corpusChristiVerum ∧
  S.disputatio.sedContraExistit id_III_q77_a5 ∧
  disputatioResolvit S.disputatio id_III_q77_a5 "OBJ_1" "RES_1" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q77_a5 "OBJ_2" "RES_2" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q77_a5 "OBJ_3" "RES_3" ModusResolutionis.refutedPremise

/-!
@provenance st_id="III.q77.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["SpeciesSacramentalis", "Substantia", "Natura", "Virtus", "SecundumSe", "PerAccidens"]
@english_summary "Whether the sacramental species can nourish. Follows from III.q77.a5: the corrupted species can nourish by conversion into the body nourished (not from Christ's body); RES_1 distinguishes OBJ_1 secundum quid."
-/
def thesis_III_q77_a6 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  (∀ a : U, S.speciesSacramentalis a →
    S.potestGenerariEx a →
    S.potestNutrire a ∧
    ¬ S.nutritioQualificata.simpliciter a ∧
    S.nutritioQualificata.secundumQuid RespectusSacramentalis.quoadNutritionem a) ∧
  ¬ S.potestNutrire S.corpusChristiVerum ∧
  S.disputatio.sedContraExistit id_III_q77_a6 ∧
  disputatioResolvit S.disputatio id_III_q77_a6 "OBJ_1" "RES_1" ModusResolutionis.distinguishedSecundumQuid ∧
  disputatioResolvit S.disputatio id_III_q77_a6 "OBJ_2" "RES_2" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q77_a6 "OBJ_3" "RES_3" ModusResolutionis.refutedPremise

/-!
@provenance st_id="III.q77.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["DimensioQuantitativa", "CorpusChristiVerum", "SpeciesSacramentalis", "PerSe", "Accidens"]
@english_summary "Whether the sacramental species are broken in this sacrament. Affirms real breaking (fractio) in the dimensive quantity of the species alone, never in Christ's true body, which remains whole under every divided part."
-/
def thesis_III_q77_a7 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  S.fractioFitIn S.quantitasDimensiva ∧
  ¬ S.fractioFitIn S.corpusChristiVerum ∧
  (∀ p : U, S.parsSpeciesDivisa p → S.totusChristusSubParte p) ∧
  S.disputatio.sedContraExistit id_III_q77_a7 ∧
  disputatioResolvit S.disputatio id_III_q77_a7 "OBJ_1" "RES_1" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q77_a7 "OBJ_2" "RES_2" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q77_a7 "OBJ_3" "RES_3" ModusResolutionis.refutedPremise

/-!
@provenance st_id="III.q77.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["SpeciesSacramentalis", "SanguisChristi", "PerAccidens", "Substantia", "Sacramentum"]
@english_summary "Whether any liquid can be mingled with the consecrated wine. Distinguishes admixture preserving the species of wine (Christ's blood remains present) from admixture corrupting the species of wine (sacramental presence ceases)."
-/
def thesis_III_q77_a8 {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  (∀ l : U, S.liquorAdmixtus l →
    S.potestAdmisceriLiquidum S.vinum l ∧
    (S.statusPostAdmixtionem l StatusAdmixtionis.manetSpeciesVini → S.sanguisPraesensPostAdmix l) ∧
    (S.statusPostAdmixtionem l StatusAdmixtionis.corrumpiturSpeciesVini → ¬ S.sanguisPraesensPostAdmix l)) ∧
  S.disputatio.sedContraExistit id_III_q77_a8 ∧
  disputatioResolvit S.disputatio id_III_q77_a8 "OBJ_1" "RES_1" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q77_a8 "OBJ_2" "RES_2" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q77_a8 "OBJ_3" "RES_3" ModusResolutionis.refutedPremise ∧
  disputatioResolvit S.disputatio id_III_q77_a8 "OBJ_4" "RES_4" ModusResolutionis.refutedPremise

/-- Unified cluster specification conjoining all 16 article specifications of `III_Q75_Q77`. -/
def spec_III_Q75_Q77_completa {U : Type} (S : SpecIII_Q75_Q77 U) : Prop :=
  thesis_III_q75_a1 S ∧
  thesis_III_q75_a2 S ∧
  thesis_III_q75_a3 S ∧
  thesis_III_q75_a4 S ∧
  thesis_III_q75_a5 S ∧
  thesis_III_q75_a6 S ∧
  thesis_III_q75_a7 S ∧
  thesis_III_q75_a8 S ∧
  thesis_III_q77_a1 S ∧
  thesis_III_q77_a2 S ∧
  thesis_III_q77_a3 S ∧
  thesis_III_q77_a4 S ∧
  thesis_III_q77_a5 S ∧
  thesis_III_q77_a6 S ∧
  thesis_III_q77_a7 S ∧
  thesis_III_q77_a8 S

end FormalSumma.BlindB.III_Q75_Q77
