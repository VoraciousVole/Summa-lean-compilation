import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.III_Q66_Q67_DeBaptismoEtConfirmatione

/-!
@cluster "III_Q66_Q67_DeBaptismoEtConfirmatione"
@part "III"
@articles 20
@authorship AUTHENTIC_ST
@register S4_SACRAMENTAL
@provenance st_id="III.q66.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "Ablutio", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CharacterSacramentalis", "CausaPrincipalis", "CausaInstrumentalis", "Substantia", "Accidens", "Conveniens", "Simpliciter", "SecundumQuid", "NecessariumExSuppositione", "NecessariumAbsolute", "PersonaDivina", "Ratio", "Intentio", "Ius", "Fideiussor"]
@english_summary "Adjudicated formalization of Summa Theologiae III, qq. 66-67 (20 articles): the essence, institution, matter, form, mode of washing, trine immersion, non-reiteration, rite, threefold distinction, and comparison of Baptism (q. 66), together with its ordinary and extraordinary ministers, singularity of the minister, and sponsors (q. 67). Reconciles BlindA and BlindB specifications, integrates ImplicitPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione (IP-0661..IP-0672), confirms zero non-bijective Disputatio articles, and certifies invariance under PhysicalCosmology."
-/

namespace FormalSumma.Adjudicated.III_Q66_Q67_DeBaptismoEtConfirmatione

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.III_Q66_Q67_DeBaptismoEtConfirmatione

/-! ### Support Types & Canonical Article Identifiers -/

/-- Dialectical resolution mode connecting `Ad n` replies to objections (`OBJ_i`). -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Target node kind inside an article's *Disputatio* graph (`OBJ_i` or `SC_k`). -/
inductive TargetDisputationis where
  | obj (index : Nat)
  | sc  (index : Nat)
  deriving DecidableEq, Repr

/-- Directed edge in an article's *Disputatio* resolution graph. -/
structure NexusDisputationis where
  articulus : ArticulusId
  target    : TargetDisputationis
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

/-- The three traditional kinds of Baptism (`III.q66.a11`–`a12`). -/
inductive GenusBaptismi where
  | aquae
  | sanguinis
  | spiritus
  deriving DecidableEq, Repr

/-- Exterior modes of applying water in Baptism (`III.q66.a7`). -/
inductive ModusAblutionis where
  | immersio
  | infusio
  | aspersio
  deriving DecidableEq, Repr

/-- Substantial-species integrity status of water as baptismal matter (`III.q66.a4`). -/
inductive SpeciesAquae where
  | aquaSimplex
  | aquaMixtaAccidentaliter
  | aquaMixtaSubstantialiter
  | liquorAlius
  deriving DecidableEq, Repr

/-- Condition of a potential minister of Baptism (`III.q67.a1`–`a5`). -/
inductive ConditioMinistri where
  | episcopus
  | presbyter
  | diaconus
  | laicusVir
  | mulier
  | nonBaptizatus
  deriving DecidableEq, Repr

/-- Canonical context distinguishing ordinary exercise, necessity, and illicit usurpation (`III.q67`). -/
inductive StatusLicentiae where
  | exOfficioOrdinarie
  | exNecessitate
  | nonOrdinateSineNecessitate
  deriving DecidableEq, Repr

/-- Respectus under which a baptismal form or kind is evaluated (`III.q66.a6`, `a12`). -/
inductive RespectusSacramentalis where
  | ordoCommunisEcclesiae
  | dispensatioPrimitiva
  | quoadEffectumGratiae
  | quoadRationemSacramenti
  deriving DecidableEq, Repr

/-- Distinction between validity necessity, precept necessity, and liturgical solemnity (`III.q66`–`q67`). -/
inductive GradusNecessitatisRitus where
  | deNecessitateValiditatis
  | deNecessitatePraecepti
  | deSolemnitate
  | exUrgentiNecessitateLiceitatis
  deriving DecidableEq, Repr

/-- Essential versus solemn elements of the baptismal rite (`III.q66.a10`). -/
inductive ElementumRitus where
  | materiaAqua
  | formaTrinitaria
  | ritusSolemnisEcclesiae
  deriving DecidableEq, Repr

/-- Canonical register tag shared across the cluster (`S4_SACRAMENTAL`). -/
abbrev regestumCluster : RegestumLogicum := RegestumLogicum.S4_SACRAMENTAL

/-- Canonical `ArticulusId` constants for `ST III, qq. 66–67` (20 articles). -/
abbrev id_III_q66_a1  : ArticulusId := ⟨"III.q66.a1"⟩
abbrev id_III_q66_a2  : ArticulusId := ⟨"III.q66.a2"⟩
abbrev id_III_q66_a3  : ArticulusId := ⟨"III.q66.a3"⟩
abbrev id_III_q66_a4  : ArticulusId := ⟨"III.q66.a4"⟩
abbrev id_III_q66_a5  : ArticulusId := ⟨"III.q66.a5"⟩
abbrev id_III_q66_a6  : ArticulusId := ⟨"III.q66.a6"⟩
abbrev id_III_q66_a7  : ArticulusId := ⟨"III.q66.a7"⟩
abbrev id_III_q66_a8  : ArticulusId := ⟨"III.q66.a8"⟩
abbrev id_III_q66_a9  : ArticulusId := ⟨"III.q66.a9"⟩
abbrev id_III_q66_a10 : ArticulusId := ⟨"III.q66.a10"⟩
abbrev id_III_q66_a11 : ArticulusId := ⟨"III.q66.a11"⟩
abbrev id_III_q66_a12 : ArticulusId := ⟨"III.q66.a12"⟩
abbrev id_III_q67_a1  : ArticulusId := ⟨"III.q67.a1"⟩
abbrev id_III_q67_a2  : ArticulusId := ⟨"III.q67.a2"⟩
abbrev id_III_q67_a3  : ArticulusId := ⟨"III.q67.a3"⟩
abbrev id_III_q67_a4  : ArticulusId := ⟨"III.q67.a4"⟩
abbrev id_III_q67_a5  : ArticulusId := ⟨"III.q67.a5"⟩
abbrev id_III_q67_a6  : ArticulusId := ⟨"III.q67.a6"⟩
abbrev id_III_q67_a7  : ArticulusId := ⟨"III.q67.a7"⟩
abbrev id_III_q67_a8  : ArticulusId := ⟨"III.q67.a8"⟩

/-! ### Canonical Carrier State (`III_Q66_Q67_DeBaptismoEtConfirmationeState`) -/

/--
@provenance st_id="III.q66.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "Ablutio", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CharacterSacramentalis", "CausaPrincipalis", "CausaInstrumentalis", "Conveniens", "Ratio", "Intentio", "Ius", "Fideiussor"]
@english_summary "Open canonical state record for ST III, qq. 66-67 (20 articles). All substantive doctrinal propositions, isolated implicit bridge premises, and Disputatio soundness constraints reside in RespondeoBody so a separate Verifier can instantiate Ω₀ and flip individual fields for counterfeit-satisfiable mutants."
-/
structure III_Q66_Q67_DeBaptismoEtConfirmationeState where
  -- Explicit isolated Scholastic/Aristotelian/Patristic bridge premises (`IP-0661`..`IP-0672`)
  ip : ImplicitPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione
  -- Kernel ontological, modal, and conceptual backbones
  U               : Type
  ordoModalis     : OrdoModalis
  ratioBaptismi   : Ratio
  ratioAblutionis : Ratio
  triplexBaptismus : TriplexSacramentum U U U
  -- Qualified predicates for Scholastic `distinguo` resolutions
  formaInNomineChristi           : QualifiedPred Unit RespectusSacramentalis
  deNecessitateAblutionis        : QualifiedPred ModusAblutionis GradusNecessitatisRitus
  deNecessitateTrinaeImmersionis : QualifiedPred Unit GradusNecessitatisRitus
  excellentiaBaptismi            : QualifiedPred GenusBaptismi RespectusSacramentalis
  officiumBaptizandi             : QualifiedPred ConditioMinistri GradusNecessitatisRitus
  deNecessitateSuscipientis      : QualifiedPred Unit GradusNecessitatisRitus
  -- Question 66, Article 1: Essence of Baptism (tripartite structure)
  baptismusEstAblutio : U → Prop
  estNudaAblutio      : U → Prop
  habetCharacterem    : U → Prop
  confertGratiam      : U → Prop
  significatEtCausat  : U → U → Prop
  -- Question 66, Article 2: Institution relative to Christ's Passion
  virtusExPassioneChristi           : Prop
  institutioInchoataInIordane       : Prop
  obligatioPromulgataPostPassionem  : Prop
  obligatioUniversalisAntePassionem : Prop
  -- Question 66, Articles 3-4: Matter of Baptism (water, plain water)
  aquaEstPropriaMateria          : Prop
  aquaConveniensPropterAblutionem : Prop
  aquaNecessariaExInstitutione   : Prop
  materiaValida                  : SpeciesAquae → Prop
  -- Question 66, Articles 5-6: Form of Baptism (Trinitarian vs. in nomine Christi)
  formaInvocatPersonam                   : PersonaDivina → Prop
  formaSignificatAblutionem              : Prop
  formaDesignatMinistrumEtRecipientem    : Prop
  formaTrinitariaConveniens              : Prop
  nomenChristiImpliciteSignificatTrinitatem : Prop
  formaInNomineChristiSineDispensationeValida : Prop
  formaInNomineChristiCumDispensationeValida  : Prop
  -- Question 66, Articles 7-8: Mode of washing and trine immersion
  ablutioDeNecessitate                : Prop
  modusAblutionisValidus              : ModusAblutionis → Prop
  immersioConveniens                  : Prop
  immersioUnicusModusNecessarius      : Prop
  trinaImmersioConveniens             : Prop
  trinaImmersioSignificatTrinitatem   : Prop
  unaImmersioValida                   : Prop
  trinaImmersioDeNecessitateValiditatis : Prop
  -- Question 66, Article 9: Non-reiteration of Baptism
  baptizatusValidus    : U → Prop
  regeneratioUnica     : U → Prop
  characterIndelebilis : U → Prop
  potestReiterari      : U → Prop
  morsChristiUnica     : Prop
  -- Question 66, Article 10: Rite of the Church
  ritusEcclesiaeConveniens      : Prop
  estDeNecessitateValiditatis   : ElementumRitus → Prop
  estSolemnitasRitus            : ElementumRitus → Prop
  omissioSolemnitatisInvalidat  : Prop
  -- Question 66, Articles 11-12: Threefold Baptism and comparative excellence
  distinctionTriplexConveniens          : Prop
  estSacramentumProprie                 : GenusBaptismi → Prop
  confertRemissionemPeccatorum          : GenusBaptismi → Prop
  confertGratiarumEffectum              : GenusBaptismi → Prop
  imprimitCharacterem                   : GenusBaptismi → Prop
  sanguinisSuperatAquamQuoadEffectum    : Prop
  sanguinisSuperatSpiritumQuoadEffectum : Prop
  aquaeSuperatSanguinemQuoadSacramentum : Prop
  aquaeSuperatSpiritumQuoadSacramentum  : Prop
  -- Question 67, Articles 1-5: Ministers of Baptism
  ordoMinistri                  : ConditioMinistri → Option OrdoSacramentalis
  potestasEucharistiae          : ConditioMinistri → Prop
  potestValiditeBaptizare       : ConditioMinistri → Prop
  ministerOrdinariusPrimarius   : ConditioMinistri → Prop
  liciteBaptizat                : ConditioMinistri → StatusLicentiae → Prop
  episcopusSuperiorJurisdictione : Prop
  solusEpiscopusPotestBaptizare : Prop
  christusCausaPrincipalis      : Prop
  causalitasChristi             : ModusCausalitatisSacramentalis
  causalitasMinistri            : ModusCausalitatisSacramentalis
  requiriturIntentioEcclesiae   : Prop
  -- Question 67, Article 6: Singularity of the minister
  pluresSimulPossuntBaptizareUnicum : Prop
  formaDesignatUnumMinistrum        : Prop
  validumAssistenteAlio             : Prop
  -- Question 67, Articles 7-8: Sponsors (patrini) and obligation to instruct
  patrinusConveniens               : Prop
  patrinusImitaturGenerationemCorpoream : Prop
  patrinusDeNecessitateValiditatis : Prop
  suscepitDeFonte                  : U → U → Prop
  estFideiussor                    : U → U → Prop
  parentesNegliguntInstructionem   : U → Prop
  obligaturAdInstructionem         : U → U → Prop
  genusActusSuscipientis           : GenusActus
  iusOfficiiSuscipientis           : SpeciesIuris
  -- *Disputatio* predicates (all 20 articles are bijective OBJ_i ↔ RES_i)
  obiectioHold  : ArticulusId → Nat → Prop
  sedContraHold : ArticulusId → Nat → Prop
  respondeoHold : ArticulusId → Prop
  responsioHold : ArticulusId → Nat → Prop
  nexusResolvit : NexusDisputationis → Prop

/-! ### Restrictive Core Theses (`RespondeoBody`) -/

/-- Dialectical soundness linking every `nexusResolvit` edge to its corresponding `Ad n` reply
and refutation of the targeted objection. All 20 articles in `III_Q66_Q67` are bijective. -/
def DisputatioSound (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  (∀ a i j, M.nexusResolvit ⟨a, .obj i, some j, ModusResolutionis.refutedPremise⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i) ∧
  (∀ a i j, M.nexusResolvit ⟨a, .obj i, some j, ModusResolutionis.distinguishedSecundumQuid⟩ →
    M.responsioHold a j ∧ ¬ M.obiectioHold a i)

/-- Explicit conjunction of the five Scholastic, Aristotelian, and Patristic implicit premises
`IP-0661..IP-0672`. -/
def ImplicitPremisesActive (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.ip.IP_0661_causalitas_instrumentalis_et_triplex_significatio ∧
  M.ip.IP_0662_integritas_speciei_materiae_et_determinatio_formae ∧
  M.ip.IP_0663_regeneratio_unica_et_analogia_baptismatum ∧
  M.ip.IP_0671_mediatio_instrumentalis_sub_christo_principali ∧
  M.ip.IP_0672_unicitas_ministri_et_fideiussio_patrini

/-- `III.q66.a1`: Baptism is formally the exterior ablution (`sacramentum tantum`), not a mere
washing, ordered to the indelible character (`res et sacramentum`) and grace (`res tantum`). -/
def Body_III_q66_a1 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.ratioBaptismi = M.ratioAblutionis ∧
  M.baptismusEstAblutio M.triplexBaptismus.sacramentumTantum ∧
  ¬ M.estNudaAblutio M.triplexBaptismus.sacramentumTantum ∧
  M.habetCharacterem M.triplexBaptismus.resEtSacramentum ∧
  M.confertGratiam M.triplexBaptismus.resTantum ∧
  M.significatEtCausat M.triplexBaptismus.sacramentumTantum M.triplexBaptismus.resTantum ∧
  ¬ M.baptismusEstAblutio M.triplexBaptismus.resEtSacramentum ∧
  ¬ M.baptismusEstAblutio M.triplexBaptismus.resTantum ∧
  M.triplexBaptismus.resEtSacramentum ≠ M.triplexBaptismus.resTantum ∧
  M.respondeoHold id_III_q66_a1 ∧
  M.sedContraHold id_III_q66_a1 1 ∧
  M.nexusResolvit ⟨id_III_q66_a1, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a1, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a1, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q66.a2`: Baptism derives its sanctifying power from Christ's Passion; begun inchoately
in the Jordan, its universal obligation was promulgated after the Passion. -/
def Body_III_q66_a2 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.virtusExPassioneChristi ∧
  M.institutioInchoataInIordane ∧
  M.obligatioPromulgataPostPassionem ∧
  ¬ M.obligatioUniversalisAntePassionem ∧
  M.ordoModalis.necessariumExSuppositione M.virtusExPassioneChristi ∧
  M.respondeoHold id_III_q66_a2 ∧
  M.sedContraHold id_III_q66_a2 1 ∧
  M.nexusResolvit ⟨id_III_q66_a2, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a2, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a2, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q66.a3`: Water is the proper matter of Baptism by divine institution, fitting and
suppositionally necessary (not absolutely necessary), excluding non-water liquids. -/
def Body_III_q66_a3 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.aquaEstPropriaMateria ∧
  M.ordoModalis.conveniens M.aquaConveniensPropterAblutionem ∧
  M.ordoModalis.necessariumExSuppositione M.aquaNecessariaExInstitutione ∧
  ¬ M.ordoModalis.necessariumAbsolute M.aquaNecessariaExInstitutione ∧
  ¬ M.materiaValida SpeciesAquae.liquorAlius ∧
  M.respondeoHold id_III_q66_a3 ∧
  M.sedContraHold id_III_q66_a3 1 ∧
  M.nexusResolvit ⟨id_III_q66_a3, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a3, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a3, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a3, .obj 4, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a3, .obj 5, some 5, ModusResolutionis.refutedPremise⟩

/-- `III.q66.a4`: Plain water and accidentally altered water retaining the substantial species are
valid matter; substantially converted water and other liquids are invalid. -/
def Body_III_q66_a4 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.materiaValida SpeciesAquae.aquaSimplex ∧
  M.materiaValida SpeciesAquae.aquaMixtaAccidentaliter ∧
  ¬ M.materiaValida SpeciesAquae.aquaMixtaSubstantialiter ∧
  ¬ M.materiaValida SpeciesAquae.liquorAlius ∧
  M.respondeoHold id_III_q66_a4 ∧
  M.sedContraHold id_III_q66_a4 1 ∧
  M.nexusResolvit ⟨id_III_q66_a4, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a4, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a4, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a4, .obj 4, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a4, .obj 5, some 5, ModusResolutionis.refutedPremise⟩

/-- `III.q66.a5`: The Trinitarian formula *ego te baptizo in nomine Patris et Filii et Spiritus
Sancti* is the suitable form, expressing ablution, minister, recipient, and all three Persons. -/
def Body_III_q66_a5 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.formaTrinitariaConveniens ∧
  M.ordoModalis.conveniens M.formaTrinitariaConveniens ∧
  M.formaSignificatAblutionem ∧
  M.formaDesignatMinistrumEtRecipientem ∧
  (∀ p : PersonaDivina, M.formaInvocatPersonam p) ∧
  M.respondeoHold id_III_q66_a5 ∧
  M.sedContraHold id_III_q66_a5 1 ∧
  M.nexusResolvit ⟨id_III_q66_a5, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a5, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a5, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a5, .obj 4, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a5, .obj 5, some 5, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a5, .obj 6, some 6, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a5, .obj 7, some 7, ModusResolutionis.refutedPremise⟩

/-- `III.q66.a6`: Ordinarily Baptism cannot be conferred merely *in nomine Christi*, though it
was valid in the primitive Church by special dispensation because Christ implicitly signifies
the whole Trinity. -/
def Body_III_q66_a6 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  ¬ M.formaInNomineChristi.simpliciter () ∧
  M.formaInNomineChristi.secundumQuid RespectusSacramentalis.dispensatioPrimitiva () ∧
  M.nomenChristiImpliciteSignificatTrinitatem ∧
  ¬ M.formaInNomineChristiSineDispensationeValida ∧
  M.formaInNomineChristiCumDispensationeValida ∧
  M.respondeoHold id_III_q66_a6 ∧
  M.sedContraHold id_III_q66_a6 1 ∧
  M.nexusResolvit ⟨id_III_q66_a6, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a6, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a6, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q66.a7`: Washing is necessary; immersion is fitting (`secundum quid` for solemnity)
but not uniquely necessary (`simpliciter`), as pouring and sprinkling also suffice. -/
def Body_III_q66_a7 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.ablutioDeNecessitate ∧
  M.modusAblutionisValidus ModusAblutionis.immersio ∧
  M.modusAblutionisValidus ModusAblutionis.infusio ∧
  M.modusAblutionisValidus ModusAblutionis.aspersio ∧
  M.ordoModalis.conveniens M.immersioConveniens ∧
  ¬ M.ordoModalis.necessariumAbsolute M.immersioUnicusModusNecessarius ∧
  ¬ M.deNecessitateAblutionis.simpliciter ModusAblutionis.immersio ∧
  M.deNecessitateAblutionis.secundumQuid GradusNecessitatisRitus.deSolemnitate ModusAblutionis.immersio ∧
  M.respondeoHold id_III_q66_a7 ∧
  M.sedContraHold id_III_q66_a7 1 ∧
  M.nexusResolvit ⟨id_III_q66_a7, .obj 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a7, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a7, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q66.a8`: Trine immersion is fitting as a sign of the Trinity and Christ's burial, yet
a single immersion suffices for validity. -/
def Body_III_q66_a8 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.ordoModalis.conveniens M.trinaImmersioConveniens ∧
  M.trinaImmersioSignificatTrinitatem ∧
  M.unaImmersioValida ∧
  ¬ M.trinaImmersioDeNecessitateValiditatis ∧
  ¬ M.deNecessitateTrinaeImmersionis.simpliciter () ∧
  M.deNecessitateTrinaeImmersionis.secundumQuid GradusNecessitatisRitus.deSolemnitate () ∧
  M.respondeoHold id_III_q66_a8 ∧
  M.sedContraHold id_III_q66_a8 1 ∧
  M.nexusResolvit ⟨id_III_q66_a8, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a8, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a8, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q66.a9`: Baptism cannot be reiterated because it is a unique spiritual regeneration,
imprints an indelible character, and conforms to Christ's single death. -/
def Body_III_q66_a9 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.morsChristiUnica ∧
  (∀ x : M.U, M.baptizatusValidus x →
    M.characterIndelebilis x ∧ M.regeneratioUnica x ∧ ¬ M.potestReiterari x) ∧
  M.respondeoHold id_III_q66_a9 ∧
  M.sedContraHold id_III_q66_a9 1 ∧
  M.nexusResolvit ⟨id_III_q66_a9, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a9, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a9, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a9, .obj 4, some 4, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a9, .obj 5, some 5, ModusResolutionis.refutedPremise⟩

/-- `III.q66.a10`: The Church's baptismal rite is fitting, distinguishing essential matter and
form from solemn ceremonies whose omission does not invalidate the sacrament. -/
def Body_III_q66_a10 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.ordoModalis.conveniens M.ritusEcclesiaeConveniens ∧
  M.estDeNecessitateValiditatis ElementumRitus.materiaAqua ∧
  M.estDeNecessitateValiditatis ElementumRitus.formaTrinitaria ∧
  M.estSolemnitasRitus ElementumRitus.ritusSolemnisEcclesiae ∧
  ¬ M.omissioSolemnitatisInvalidat ∧
  (∀ e : ElementumRitus, M.estSolemnitasRitus e → ¬ M.estDeNecessitateValiditatis e) ∧
  M.respondeoHold id_III_q66_a10 ∧
  M.sedContraHold id_III_q66_a10 1 ∧
  M.nexusResolvit ⟨id_III_q66_a10, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a10, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a10, .obj 3, some 3, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a10, .obj 4, some 4, ModusResolutionis.refutedPremise⟩

/-- `III.q66.a11`: Three kinds of Baptism (of Water, Blood, and the Spirit) are fittingly
distinguished; all three remit sin and confer grace, while only Baptism of Water is properly
a sacrament and imprints the sacramental character. -/
def Body_III_q66_a11 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.distinctionTriplexConveniens ∧
  M.estSacramentumProprie GenusBaptismi.aquae ∧
  ¬ M.estSacramentumProprie GenusBaptismi.sanguinis ∧
  ¬ M.estSacramentumProprie GenusBaptismi.spiritus ∧
  M.imprimitCharacterem GenusBaptismi.aquae ∧
  ¬ M.imprimitCharacterem GenusBaptismi.sanguinis ∧
  ¬ M.imprimitCharacterem GenusBaptismi.spiritus ∧
  (∀ g : GenusBaptismi, M.confertRemissionemPeccatorum g ∧ M.confertGratiarumEffectum g) ∧
  M.respondeoHold id_III_q66_a11 ∧
  M.sedContraHold id_III_q66_a11 1 ∧
  M.nexusResolvit ⟨id_III_q66_a11, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a11, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a11, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q66.a12`: Baptism of Blood excels with respect to the effect of grace and likeness to
Christ's Passion, whereas Baptism of Water excels with respect to sacramental dignity. -/
def Body_III_q66_a12 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.excellentiaBaptismi.secundumQuid RespectusSacramentalis.quoadEffectumGratiae GenusBaptismi.sanguinis ∧
  M.sanguinisSuperatAquamQuoadEffectum ∧
  M.sanguinisSuperatSpiritumQuoadEffectum ∧
  M.excellentiaBaptismi.secundumQuid RespectusSacramentalis.quoadRationemSacramenti GenusBaptismi.aquae ∧
  M.aquaeSuperatSanguinemQuoadSacramentum ∧
  M.aquaeSuperatSpiritumQuoadSacramentum ∧
  M.respondeoHold id_III_q66_a12 ∧
  M.sedContraHold id_III_q66_a12 1 ∧
  M.nexusResolvit ⟨id_III_q66_a12, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a12, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q66_a12, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q67.a1`: A deacon is not the primary ordinary minister of solemn Baptism by office,
yet baptizes validly and licitly in case of necessity or by commission. -/
def Body_III_q67_a1 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.ordoMinistri ConditioMinistri.diaconus = some OrdoSacramentalis.diaconus ∧
  M.potestValiditeBaptizare ConditioMinistri.diaconus ∧
  ¬ M.ministerOrdinariusPrimarius ConditioMinistri.diaconus ∧
  M.liciteBaptizat ConditioMinistri.diaconus StatusLicentiae.exNecessitate ∧
  ¬ M.officiumBaptizandi.simpliciter ConditioMinistri.diaconus ∧
  M.officiumBaptizandi.secundumQuid GradusNecessitatisRitus.exUrgentiNecessitateLiceitatis ConditioMinistri.diaconus ∧
  ¬ M.officiumBaptizandi.secundumQuid GradusNecessitatisRitus.deNecessitateValiditatis ConditioMinistri.diaconus ∧
  M.respondeoHold id_III_q67_a1 ∧
  M.sedContraHold id_III_q67_a1 1 ∧
  M.nexusResolvit ⟨id_III_q67_a1, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q67_a1, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q67_a1, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q67.a2`: Baptizing belongs *ex officio* to both priests (consecrated for the Eucharist)
and bishops, with the bishop holding superior jurisdiction over solemn administration. -/
def Body_III_q67_a2 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.ordoMinistri ConditioMinistri.presbyter = some OrdoSacramentalis.presbyter ∧
  M.ordoMinistri ConditioMinistri.episcopus = some OrdoSacramentalis.episcopus ∧
  M.potestasEucharistiae ConditioMinistri.presbyter ∧
  M.potestValiditeBaptizare ConditioMinistri.presbyter ∧
  M.potestValiditeBaptizare ConditioMinistri.episcopus ∧
  M.ministerOrdinariusPrimarius ConditioMinistri.presbyter ∧
  M.ministerOrdinariusPrimarius ConditioMinistri.episcopus ∧
  M.episcopusSuperiorJurisdictione ∧
  ¬ M.solusEpiscopusPotestBaptizare ∧
  M.officiumBaptizandi.simpliciter ConditioMinistri.presbyter ∧
  M.officiumBaptizandi.simpliciter ConditioMinistri.episcopus ∧
  M.officiumBaptizandi.secundumQuid GradusNecessitatisRitus.deSolemnitate ConditioMinistri.episcopus ∧
  M.respondeoHold id_III_q67_a2 ∧
  M.sedContraHold id_III_q67_a2 1 ∧
  M.nexusResolvit ⟨id_III_q67_a2, .obj 1, some 1, ModusResolutionis.distinguishedSecundumQuid⟩ ∧
  M.nexusResolvit ⟨id_III_q67_a2, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q67_a2, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q67.a3`: A layman acting as an instrumental cause under Christ can validly baptize,
and may do so licitly in case of necessity (not outside necessity). -/
def Body_III_q67_a3 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.ordoMinistri ConditioMinistri.laicusVir = none ∧
  M.causalitasChristi = ModusCausalitatisSacramentalis.causaPrincipalis ∧
  M.causalitasMinistri = ModusCausalitatisSacramentalis.causaInstrumentalis ∧
  M.potestValiditeBaptizare ConditioMinistri.laicusVir ∧
  M.liciteBaptizat ConditioMinistri.laicusVir StatusLicentiae.exNecessitate ∧
  ¬ M.liciteBaptizat ConditioMinistri.laicusVir StatusLicentiae.nonOrdinateSineNecessitate ∧
  M.requiriturIntentioEcclesiae ∧
  M.respondeoHold id_III_q67_a3 ∧
  M.sedContraHold id_III_q67_a3 1 ∧
  M.nexusResolvit ⟨id_III_q67_a3, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q67_a3, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q67_a3, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q67.a4`: Because Christ is the principal Baptizer, a woman acting instrumentally can
validly baptize, and licitly in case of necessity (not outside necessity). -/
def Body_III_q67_a4 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.ordoMinistri ConditioMinistri.mulier = none ∧
  M.causalitasChristi = ModusCausalitatisSacramentalis.causaPrincipalis ∧
  M.causalitasMinistri = ModusCausalitatisSacramentalis.causaInstrumentalis ∧
  M.potestValiditeBaptizare ConditioMinistri.mulier ∧
  M.liciteBaptizat ConditioMinistri.mulier StatusLicentiae.exNecessitate ∧
  ¬ M.liciteBaptizat ConditioMinistri.mulier StatusLicentiae.nonOrdinateSineNecessitate ∧
  M.requiriturIntentioEcclesiae ∧
  M.respondeoHold id_III_q67_a4 ∧
  M.sedContraHold id_III_q67_a4 1 ∧
  M.nexusResolvit ⟨id_III_q67_a4, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q67_a4, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q67_a4, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q67.a5`: Even an unbaptized person can validly confer Baptism when intending to do what
the Church does, since Christ remains the principal agent. -/
def Body_III_q67_a5 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.ordoMinistri ConditioMinistri.nonBaptizatus = none ∧
  M.christusCausaPrincipalis ∧
  M.causalitasChristi = ModusCausalitatisSacramentalis.causaPrincipalis ∧
  M.causalitasMinistri = ModusCausalitatisSacramentalis.causaInstrumentalis ∧
  M.potestValiditeBaptizare ConditioMinistri.nonBaptizatus ∧
  M.requiriturIntentioEcclesiae ∧
  M.respondeoHold id_III_q67_a5 ∧
  M.sedContraHold id_III_q67_a5 1 ∧
  M.nexusResolvit ⟨id_III_q67_a5, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q67_a5, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q67_a5, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q67.a6`: Several ministers cannot simultaneously baptize one and the same person, since
the form designates a single minister; mere physical assistance remains valid. -/
def Body_III_q67_a6 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  ¬ M.pluresSimulPossuntBaptizareUnicum ∧
  M.formaDesignatUnumMinistrum ∧
  M.validumAssistenteAlio ∧
  M.respondeoHold id_III_q67_a6 ∧
  M.sedContraHold id_III_q67_a6 1 ∧
  M.nexusResolvit ⟨id_III_q67_a6, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q67_a6, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q67_a6, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q67.a7`: Raising the baptized from the sacred font is fitting and required by precept,
imitating corporeal generation, without being necessary for validity. -/
def Body_III_q67_a7 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.ordoModalis.conveniens M.patrinusConveniens ∧
  M.patrinusImitaturGenerationemCorpoream ∧
  ¬ M.patrinusDeNecessitateValiditatis ∧
  ¬ M.deNecessitateSuscipientis.simpliciter () ∧
  M.deNecessitateSuscipientis.secundumQuid GradusNecessitatisRitus.deNecessitatePraecepti () ∧
  M.respondeoHold id_III_q67_a7 ∧
  M.sedContraHold id_III_q67_a7 1 ∧
  M.nexusResolvit ⟨id_III_q67_a7, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q67_a7, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q67_a7, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- `III.q67.a8`: Whoever voluntarily raises a person from the sacred font acts as surety
(*fideiussor*) and is bound by positive right to ensure Christian instruction. -/
def Body_III_q67_a8 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  M.genusActusSuscipientis = GenusActus.actusHumanus ∧
  M.iusOfficiiSuscipientis = SpeciesIuris.iusPositivum ∧
  (∀ p b : M.U, M.suscepitDeFonte p b →
    M.estFideiussor p b ∧
    M.obligaturAdInstructionem p b ∧
    (M.parentesNegliguntInstructionem b → M.obligaturAdInstructionem p b)) ∧
  M.respondeoHold id_III_q67_a8 ∧
  M.sedContraHold id_III_q67_a8 1 ∧
  M.nexusResolvit ⟨id_III_q67_a8, .obj 1, some 1, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q67_a8, .obj 2, some 2, ModusResolutionis.refutedPremise⟩ ∧
  M.nexusResolvit ⟨id_III_q67_a8, .obj 3, some 3, ModusResolutionis.refutedPremise⟩

/-- Restrictive cluster-wide conjunction combining isolated implicit bridge premises,
*Disputatio* soundness, and all 20 article bodies of `ST III, qq. 66–67`. -/
def RespondeoBody (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioSound M ∧
  Body_III_q66_a1 M ∧
  Body_III_q66_a2 M ∧
  Body_III_q66_a3 M ∧
  Body_III_q66_a4 M ∧
  Body_III_q66_a5 M ∧
  Body_III_q66_a6 M ∧
  Body_III_q66_a7 M ∧
  Body_III_q66_a8 M ∧
  Body_III_q66_a9 M ∧
  Body_III_q66_a10 M ∧
  Body_III_q66_a11 M ∧
  Body_III_q66_a12 M ∧
  Body_III_q67_a1 M ∧
  Body_III_q67_a2 M ∧
  Body_III_q67_a3 M ∧
  Body_III_q67_a4 M ∧
  Body_III_q67_a5 M ∧
  Body_III_q67_a6 M ∧
  Body_III_q67_a7 M ∧
  Body_III_q67_a8 M

/-! ### Adjudicated Article Theorems (`ST III, qq. 66–67`, 20 Articles) -/

/--
@provenance st_id="III.q66.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "Ablutio", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CharacterSacramentalis", "Ratio"]
@english_summary "Whether Baptism is the mere washing. Proves Baptism is formally the exterior ablution (sacramentum tantum) rather than a bare washing, signifying and instrumentally causing the indelible character (res et sacramentum) and inward justification (res tantum) under IP-0661, and refutes all three objections."
-/
theorem thm_III_q66_a1 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0661_causalitas_instrumentalis_et_triplex_significatio ∧
    M.ratioBaptismi = M.ratioAblutionis ∧
    M.baptismusEstAblutio M.triplexBaptismus.sacramentumTantum ∧
    ¬ M.estNudaAblutio M.triplexBaptismus.sacramentumTantum ∧
    M.habetCharacterem M.triplexBaptismus.resEtSacramentum ∧
    M.confertGratiam M.triplexBaptismus.resTantum ∧
    M.significatEtCausat M.triplexBaptismus.sacramentumTantum M.triplexBaptismus.resTantum ∧
    ¬ M.baptismusEstAblutio M.triplexBaptismus.resEtSacramentum ∧
    ¬ M.baptismusEstAblutio M.triplexBaptismus.resTantum ∧
    M.triplexBaptismus.resEtSacramentum ≠ M.triplexBaptismus.resTantum ∧
    M.sedContraHold id_III_q66_a1 1 ∧
    ¬ M.obiectioHold id_III_q66_a1 1 ∧
    ¬ M.obiectioHold id_III_q66_a1 2 ∧
    ¬ M.obiectioHold id_III_q66_a1 3 := by
  rcases hB with ⟨hIP, hDisp, h66_1, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h66_1 with ⟨hRat, hAbl, hNonNud, hChar, hGrat, hSig, hNotAblM, hNotAblT, hNeq, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hRat, hAbl, hNonNud, hChar, hGrat, hSig, hNotAblM, hNotAblT, hNeq, hSC,
         (hRef id_III_q66_a1 1 1 hE1).2,
         (hRef id_III_q66_a1 2 2 hE2).2,
         (hRef id_III_q66_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q66.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "PassioChristi", "Virtus", "Institutio", "NecessariumExSuppositione"]
@english_summary "Whether Baptism was instituted after Christ's Passion. Proves Baptism derives its sanctifying power from Christ's Passion (IP-0661), was inchoately begun in the Jordan, and was promulgated as universally obligatory after the Passion rather than before, refuting all three objections."
-/
theorem thm_III_q66_a2 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0661_causalitas_instrumentalis_et_triplex_significatio ∧
    M.virtusExPassioneChristi ∧
    M.institutioInchoataInIordane ∧
    M.obligatioPromulgataPostPassionem ∧
    ¬ M.obligatioUniversalisAntePassionem ∧
    M.ordoModalis.necessariumExSuppositione M.virtusExPassioneChristi ∧
    M.sedContraHold id_III_q66_a2 1 ∧
    ¬ M.obiectioHold id_III_q66_a2 1 ∧
    ¬ M.obiectioHold id_III_q66_a2 2 ∧
    ¬ M.obiectioHold id_III_q66_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, h66_2, _⟩
  rcases hIP with ⟨hIP1, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h66_2 with ⟨hVirt, hIord, hPost, hNotAnte, hNec, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP1, hVirt, hIord, hPost, hNotAnte, hNec, hSC,
         (hRef id_III_q66_a2 1 1 hE1).2,
         (hRef id_III_q66_a2 2 2 hE2).2,
         (hRef id_III_q66_a2 3 3 hE3).2⟩

/--
@provenance st_id="III.q66.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Aqua", "Materia", "Conveniens", "NecessariumExSuppositione", "NecessariumAbsolute"]
@english_summary "Whether water is the proper matter of Baptism. Proves water is the proper matter by divine institution (IP-0662), fitting and suppositionally necessary rather than absolutely necessary, excluding non-water liquids, and refutes all five objections."
-/
theorem thm_III_q66_a3 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0662_integritas_speciei_materiae_et_determinatio_formae ∧
    M.aquaEstPropriaMateria ∧
    M.ordoModalis.conveniens M.aquaConveniensPropterAblutionem ∧
    M.ordoModalis.necessariumExSuppositione M.aquaNecessariaExInstitutione ∧
    ¬ M.ordoModalis.necessariumAbsolute M.aquaNecessariaExInstitutione ∧
    ¬ M.materiaValida SpeciesAquae.liquorAlius ∧
    M.sedContraHold id_III_q66_a3 1 ∧
    ¬ M.obiectioHold id_III_q66_a3 1 ∧
    ¬ M.obiectioHold id_III_q66_a3 2 ∧
    ¬ M.obiectioHold id_III_q66_a3 3 ∧
    ¬ M.obiectioHold id_III_q66_a3 4 ∧
    ¬ M.obiectioHold id_III_q66_a3 5 := by
  rcases hB with ⟨hIP, hDisp, _, _, h66_3, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h66_3 with ⟨hProp, hConv, hSupp, hNotAbs, hNotLiq, _, hSC, hE1, hE2, hE3, hE4, hE5⟩
  exact ⟨hIP2, hProp, hConv, hSupp, hNotAbs, hNotLiq, hSC,
         (hRef id_III_q66_a3 1 1 hE1).2,
         (hRef id_III_q66_a3 2 2 hE2).2,
         (hRef id_III_q66_a3 3 3 hE3).2,
         (hRef id_III_q66_a3 4 4 hE4).2,
         (hRef id_III_q66_a3 5 5 hE5).2⟩

/--
@provenance st_id="III.q66.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["AquaSimplex", "Substantia", "Accidens", "Materia"]
@english_summary "Whether plain water is necessary for Baptism. Proves plain water and accidentally altered water retaining the substantial species remain valid matter, whereas substantially altered water and other liquids are invalid (IP-0662), refuting all five objections."
-/
theorem thm_III_q66_a4 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0662_integritas_speciei_materiae_et_determinatio_formae ∧
    M.materiaValida SpeciesAquae.aquaSimplex ∧
    M.materiaValida SpeciesAquae.aquaMixtaAccidentaliter ∧
    ¬ M.materiaValida SpeciesAquae.aquaMixtaSubstantialiter ∧
    ¬ M.materiaValida SpeciesAquae.liquorAlius ∧
    M.sedContraHold id_III_q66_a4 1 ∧
    ¬ M.obiectioHold id_III_q66_a4 1 ∧
    ¬ M.obiectioHold id_III_q66_a4 2 ∧
    ¬ M.obiectioHold id_III_q66_a4 3 ∧
    ¬ M.obiectioHold id_III_q66_a4 4 ∧
    ¬ M.obiectioHold id_III_q66_a4 5 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, h66_4, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h66_4 with ⟨hSimp, hAcc, hNotSub, hNotLiq, _, hSC, hE1, hE2, hE3, hE4, hE5⟩
  exact ⟨hIP2, hSimp, hAcc, hNotSub, hNotLiq, hSC,
         (hRef id_III_q66_a4 1 1 hE1).2,
         (hRef id_III_q66_a4 2 2 hE2).2,
         (hRef id_III_q66_a4 3 3 hE3).2,
         (hRef id_III_q66_a4 4 4 hE4).2,
         (hRef id_III_q66_a4 5 5 hE5).2⟩

/--
@provenance st_id="III.q66.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["FormaSacramenti", "PersonaDivina", "Trinitas", "Conveniens"]
@english_summary "Whether the Trinitarian formula is a suitable form of Baptism. Proves the canonical formula 'I baptize thee in the name of the Father, and of the Son, and of the Holy Ghost' fittingly determines the ablution, minister, recipient, and all three Divine Persons (IP-0662), refuting all seven objections."
-/
theorem thm_III_q66_a5 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0662_integritas_speciei_materiae_et_determinatio_formae ∧
    M.formaTrinitariaConveniens ∧
    M.ordoModalis.conveniens M.formaTrinitariaConveniens ∧
    M.formaSignificatAblutionem ∧
    M.formaDesignatMinistrumEtRecipientem ∧
    (∀ p : PersonaDivina, M.formaInvocatPersonam p) ∧
    M.sedContraHold id_III_q66_a5 1 ∧
    ¬ M.obiectioHold id_III_q66_a5 1 ∧
    ¬ M.obiectioHold id_III_q66_a5 2 ∧
    ¬ M.obiectioHold id_III_q66_a5 3 ∧
    ¬ M.obiectioHold id_III_q66_a5 4 ∧
    ¬ M.obiectioHold id_III_q66_a5 5 ∧
    ¬ M.obiectioHold id_III_q66_a5 6 ∧
    ¬ M.obiectioHold id_III_q66_a5 7 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, h66_5, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h66_5 with ⟨hForm, hConv, hSig, hDes, hPers, _, hSC, hE1, hE2, hE3, hE4, hE5, hE6, hE7⟩
  exact ⟨hIP2, hForm, hConv, hSig, hDes, hPers, hSC,
         (hRef id_III_q66_a5 1 1 hE1).2,
         (hRef id_III_q66_a5 2 2 hE2).2,
         (hRef id_III_q66_a5 3 3 hE3).2,
         (hRef id_III_q66_a5 4 4 hE4).2,
         (hRef id_III_q66_a5 5 5 hE5).2,
         (hRef id_III_q66_a5 6 6 hE6).2,
         (hRef id_III_q66_a5 7 7 hE7).2⟩

/--
@provenance st_id="III.q66.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["FormaSacramenti", "Simpliciter", "SecundumQuid", "Trinitas"]
@english_summary "Whether Baptism can be conferred in the name of Christ. Proves via distinguo that ordinarily (simpliciter) it cannot, while in the primitive Church (secundum quid: dispensatioPrimitiva) it was valid because the name of Christ implicitly signifies the whole Trinity (IP-0662), refuting all three objections."
-/
theorem thm_III_q66_a6 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0662_integritas_speciei_materiae_et_determinatio_formae ∧
    (¬ M.formaInNomineChristi.simpliciter () ∧
     M.formaInNomineChristi.secundumQuid RespectusSacramentalis.dispensatioPrimitiva ()) ∧
    M.nomenChristiImpliciteSignificatTrinitatem ∧
    ¬ M.formaInNomineChristiSineDispensationeValida ∧
    M.formaInNomineChristiCumDispensationeValida ∧
    M.sedContraHold id_III_q66_a6 1 ∧
    ¬ M.obiectioHold id_III_q66_a6 1 ∧
    ¬ M.obiectioHold id_III_q66_a6 2 ∧
    ¬ M.obiectioHold id_III_q66_a6 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, h66_6, _⟩
  rcases hIP with ⟨_, hIP2, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h66_6 with ⟨hNotSimp, hSec, hImpl, hNotSin, hCum, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP2,
         distinguo_simpliciter_secundumQuid M.formaInNomineChristi ()
           RespectusSacramentalis.dispensatioPrimitiva hNotSimp hSec,
         hImpl, hNotSin, hCum, hSC,
         (hRef id_III_q66_a6 1 1 hE1).2,
         (hRef id_III_q66_a6 2 2 hE2).2,
         (hRef id_III_q66_a6 3 3 hE3).2⟩

/--
@provenance st_id="III.q66.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Immersio", "Ablutio", "Simpliciter", "SecundumQuid", "Conveniens", "NecessariumAbsolute"]
@english_summary "Whether immersion in water is necessary for Baptism. Proves washing is necessary and immersion is fitting (secundum quid: deSolemnitate) rather than uniquely necessary (simpliciter), since pouring and sprinkling also validly baptize, distinguishing OBJ_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q66_a7 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ablutioDeNecessitate ∧
    M.modusAblutionisValidus ModusAblutionis.immersio ∧
    M.modusAblutionisValidus ModusAblutionis.infusio ∧
    M.modusAblutionisValidus ModusAblutionis.aspersio ∧
    M.ordoModalis.conveniens M.immersioConveniens ∧
    ¬ M.ordoModalis.necessariumAbsolute M.immersioUnicusModusNecessarius ∧
    (¬ M.deNecessitateAblutionis.simpliciter ModusAblutionis.immersio ∧
     M.deNecessitateAblutionis.secundumQuid GradusNecessitatisRitus.deSolemnitate ModusAblutionis.immersio) ∧
    M.sedContraHold id_III_q66_a7 1 ∧
    ¬ M.obiectioHold id_III_q66_a7 1 ∧
    ¬ M.obiectioHold id_III_q66_a7 2 ∧
    ¬ M.obiectioHold id_III_q66_a7 3 := by
  rcases hB with ⟨_, hDisp, _, _, _, _, _, _, h66_7, _⟩
  rcases hDisp with ⟨hRef, hDist⟩
  rcases h66_7 with ⟨hAbl, hImm, hInf, hAsp, hConv, hNotAbs, hNotSimp, hSec, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hAbl, hImm, hInf, hAsp, hConv, hNotAbs,
         distinguo_simpliciter_secundumQuid M.deNecessitateAblutionis ModusAblutionis.immersio
           GradusNecessitatisRitus.deSolemnitate hNotSimp hSec,
         hSC,
         (hDist id_III_q66_a7 1 1 hE1).2,
         (hRef id_III_q66_a7 2 2 hE2).2,
         (hRef id_III_q66_a7 3 3 hE3).2⟩

/--
@provenance st_id="III.q66.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["TrinaImmersio", "Trinitas", "Conveniens", "Simpliciter", "SecundumQuid"]
@english_summary "Whether trine immersion is essential to Baptism. Proves trine immersion is fitting (secundum quid: deSolemnitate) to signify the Trinity and Christ's burial, yet not essential to validity (simpliciter) since a single immersion suffices, refuting all three objections."
-/
theorem thm_III_q66_a8 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.trinaImmersioConveniens ∧
    M.trinaImmersioSignificatTrinitatem ∧
    M.unaImmersioValida ∧
    ¬ M.trinaImmersioDeNecessitateValiditatis ∧
    (¬ M.deNecessitateTrinaeImmersionis.simpliciter () ∧
     M.deNecessitateTrinaeImmersionis.secundumQuid GradusNecessitatisRitus.deSolemnitate ()) ∧
    M.sedContraHold id_III_q66_a8 1 ∧
    ¬ M.obiectioHold id_III_q66_a8 1 ∧
    ¬ M.obiectioHold id_III_q66_a8 2 ∧
    ¬ M.obiectioHold id_III_q66_a8 3 := by
  rcases hB with ⟨_, hDisp, _, _, _, _, _, _, _, h66_8, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h66_8 with ⟨hConv, hSig, hUna, hNotNec, hNotSimp, hSec, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hConv, hSig, hUna, hNotNec,
         distinguo_simpliciter_secundumQuid M.deNecessitateTrinaeImmersionis ()
           GradusNecessitatisRitus.deSolemnitate hNotSimp hSec,
         hSC,
         (hRef id_III_q66_a8 1 1 hE1).2,
         (hRef id_III_q66_a8 2 2 hE2).2,
         (hRef id_III_q66_a8 3 3 hE3).2⟩

/--
@provenance st_id="III.q66.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "CharacterSacramentalis", "Regeneratio"]
@english_summary "Whether Baptism may be reiterated. Proves Baptism cannot be reiterated because it conforms to Christ's single death, is a unique spiritual regeneration, and imprints an indelible character (IP-0663), refuting all five objections."
-/
theorem thm_III_q66_a9 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0663_regeneratio_unica_et_analogia_baptismatum ∧
    M.morsChristiUnica ∧
    (∀ x : M.U, M.baptizatusValidus x →
      M.characterIndelebilis x ∧ M.regeneratioUnica x ∧ ¬ M.potestReiterari x) ∧
    M.sedContraHold id_III_q66_a9 1 ∧
    ¬ M.obiectioHold id_III_q66_a9 1 ∧
    ¬ M.obiectioHold id_III_q66_a9 2 ∧
    ¬ M.obiectioHold id_III_q66_a9 3 ∧
    ¬ M.obiectioHold id_III_q66_a9 4 ∧
    ¬ M.obiectioHold id_III_q66_a9 5 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, h66_9, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h66_9 with ⟨hMors, hAll, _, hSC, hE1, hE2, hE3, hE4, hE5⟩
  exact ⟨hIP3, hMors, hAll, hSC,
         (hRef id_III_q66_a9 1 1 hE1).2,
         (hRef id_III_q66_a9 2 2 hE2).2,
         (hRef id_III_q66_a9 3 3 hE3).2,
         (hRef id_III_q66_a9 4 4 hE4).2,
         (hRef id_III_q66_a9 5 5 hE5).2⟩

/--
@provenance st_id="III.q66.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Ritus", "Conveniens", "Materia", "FormaSacramenti"]
@english_summary "Whether the Church observes a suitable rite in baptizing. Proves the Church's rite is fitting, distinguishing essential water and Trinitarian form from solemn ceremonies whose omission does not invalidate the sacrament, refuting all four objections."
-/
theorem thm_III_q66_a10 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ordoModalis.conveniens M.ritusEcclesiaeConveniens ∧
    M.estDeNecessitateValiditatis ElementumRitus.materiaAqua ∧
    M.estDeNecessitateValiditatis ElementumRitus.formaTrinitaria ∧
    M.estSolemnitasRitus ElementumRitus.ritusSolemnisEcclesiae ∧
    ¬ M.omissioSolemnitatisInvalidat ∧
    (∀ e : ElementumRitus, M.estSolemnitasRitus e → ¬ M.estDeNecessitateValiditatis e) ∧
    M.sedContraHold id_III_q66_a10 1 ∧
    ¬ M.obiectioHold id_III_q66_a10 1 ∧
    ¬ M.obiectioHold id_III_q66_a10 2 ∧
    ¬ M.obiectioHold id_III_q66_a10 3 ∧
    ¬ M.obiectioHold id_III_q66_a10 4 := by
  rcases hB with ⟨_, hDisp, _, _, _, _, _, _, _, _, _, h66_10, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h66_10 with ⟨hConv, hMat, hForm, hSol, hNotInv, hDisj, _, hSC, hE1, hE2, hE3, hE4⟩
  exact ⟨hConv, hMat, hForm, hSol, hNotInv, hDisj, hSC,
         (hRef id_III_q66_a10 1 1 hE1).2,
         (hRef id_III_q66_a10 2 2 hE2).2,
         (hRef id_III_q66_a10 3 3 hE3).2,
         (hRef id_III_q66_a10 4 4 hE4).2⟩

/--
@provenance st_id="III.q66.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["BaptismusAquae", "BaptismusSanguinis", "BaptismusSpiritus", "CharacterSacramentalis", "Conveniens"]
@english_summary "Whether three kinds of Baptism are fittingly described. Proves Baptism of Water, of Blood, and of the Spirit are fittingly distinguished: all three confer remission of sins and grace, while only Baptism of Water is properly a sacrament and imprints the character (IP-0663), refuting all three objections."
-/
theorem thm_III_q66_a11 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0663_regeneratio_unica_et_analogia_baptismatum ∧
    M.distinctionTriplexConveniens ∧
    M.estSacramentumProprie GenusBaptismi.aquae ∧
    ¬ M.estSacramentumProprie GenusBaptismi.sanguinis ∧
    ¬ M.estSacramentumProprie GenusBaptismi.spiritus ∧
    M.imprimitCharacterem GenusBaptismi.aquae ∧
    ¬ M.imprimitCharacterem GenusBaptismi.sanguinis ∧
    ¬ M.imprimitCharacterem GenusBaptismi.spiritus ∧
    (∀ g : GenusBaptismi, M.confertRemissionemPeccatorum g ∧ M.confertGratiarumEffectum g) ∧
    M.sedContraHold id_III_q66_a11 1 ∧
    ¬ M.obiectioHold id_III_q66_a11 1 ∧
    ¬ M.obiectioHold id_III_q66_a11 2 ∧
    ¬ M.obiectioHold id_III_q66_a11 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, h66_11, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h66_11 with ⟨hDist, hSacA, hNotSacS, hNotSacSp, hCharA, hNotCharS, hNotCharSp, hRem, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hDist, hSacA, hNotSacS, hNotSacSp, hCharA, hNotCharS, hNotCharSp, hRem, hSC,
         (hRef id_III_q66_a11 1 1 hE1).2,
         (hRef id_III_q66_a11 2 2 hE2).2,
         (hRef id_III_q66_a11 3 3 hE3).2⟩

/--
@provenance st_id="III.q66.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["BaptismusSanguinis", "BaptismusAquae", "BaptismusSpiritus", "SecundumQuid"]
@english_summary "Whether the Baptism of Blood is the most excellent. Proves Baptism of Blood excels with respect to the effect of grace (IP-0663), surpassing Water and Spirit in grace effect, while Baptism of Water excels with respect to sacramental dignity, refuting all three objections."
-/
theorem thm_III_q66_a12 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0663_regeneratio_unica_et_analogia_baptismatum ∧
    M.excellentiaBaptismi.secundumQuid RespectusSacramentalis.quoadEffectumGratiae GenusBaptismi.sanguinis ∧
    M.sanguinisSuperatAquamQuoadEffectum ∧
    M.sanguinisSuperatSpiritumQuoadEffectum ∧
    M.excellentiaBaptismi.secundumQuid RespectusSacramentalis.quoadRationemSacramenti GenusBaptismi.aquae ∧
    M.aquaeSuperatSanguinemQuoadSacramentum ∧
    M.aquaeSuperatSpiritumQuoadSacramentum ∧
    M.sedContraHold id_III_q66_a12 1 ∧
    ¬ M.obiectioHold id_III_q66_a12 1 ∧
    ¬ M.obiectioHold id_III_q66_a12 2 ∧
    ¬ M.obiectioHold id_III_q66_a12 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, h66_12, _⟩
  rcases hIP with ⟨_, _, hIP3, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h66_12 with ⟨hExcS, hSA, hSSp, hExcA, hAS, hASp, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP3, hExcS, hSA, hSSp, hExcA, hAS, hASp, hSC,
         (hRef id_III_q66_a12 1 1 hE1).2,
         (hRef id_III_q66_a12 2 2 hE2).2,
         (hRef id_III_q66_a12 3 3 hE3).2⟩

/--
@provenance st_id="III.q67.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Diaconus", "OrdoSacramentalis", "Simpliciter", "SecundumQuid"]
@english_summary "Whether it is part of a deacon's duty to baptize. Proves a deacon is not the primary ordinary minister of solemn Baptism (simpliciter), yet baptizes validly and licitly in necessity (secundum quid) under IP-0671, refuting all three objections."
-/
theorem thm_III_q67_a1 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0671_mediatio_instrumentalis_sub_christo_principali ∧
    M.ordoMinistri ConditioMinistri.diaconus = some OrdoSacramentalis.diaconus ∧
    M.potestValiditeBaptizare ConditioMinistri.diaconus ∧
    ¬ M.ministerOrdinariusPrimarius ConditioMinistri.diaconus ∧
    M.liciteBaptizat ConditioMinistri.diaconus StatusLicentiae.exNecessitate ∧
    (¬ M.officiumBaptizandi.simpliciter ConditioMinistri.diaconus ∧
     M.officiumBaptizandi.secundumQuid GradusNecessitatisRitus.exUrgentiNecessitateLiceitatis ConditioMinistri.diaconus) ∧
    ¬ M.officiumBaptizandi.secundumQuid GradusNecessitatisRitus.deNecessitateValiditatis ConditioMinistri.diaconus ∧
    M.sedContraHold id_III_q67_a1 1 ∧
    ¬ M.obiectioHold id_III_q67_a1 1 ∧
    ¬ M.obiectioHold id_III_q67_a1 2 ∧
    ¬ M.obiectioHold id_III_q67_a1 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, h67_1, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h67_1 with ⟨hOrd, hVal, hNotPrim, hLic, hNotSimp, hSec, hNotValNec, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hOrd, hVal, hNotPrim, hLic,
         distinguo_simpliciter_secundumQuid M.officiumBaptizandi ConditioMinistri.diaconus
           GradusNecessitatisRitus.exUrgentiNecessitateLiceitatis hNotSimp hSec,
         hNotValNec,
         hSC,
         (hRef id_III_q67_a1 1 1 hE1).2,
         (hRef id_III_q67_a1 2 2 hE2).2,
         (hRef id_III_q67_a1 3 3 hE3).2⟩

/--
@provenance st_id="III.q67.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Presbyter", "Episcopus", "OrdoSacramentalis", "Simpliciter", "SecundumQuid"]
@english_summary "Whether to baptize is part of the priestly office or proper to bishops. Proves both priests (ordered to the Eucharist) and bishops hold ordinary office to baptize, with bishops holding superior jurisdiction over solemn administration (IP-0671), distinguishing OBJ_1 and refuting OBJ_2 and OBJ_3."
-/
theorem thm_III_q67_a2 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0671_mediatio_instrumentalis_sub_christo_principali ∧
    M.ordoMinistri ConditioMinistri.presbyter = some OrdoSacramentalis.presbyter ∧
    M.ordoMinistri ConditioMinistri.episcopus = some OrdoSacramentalis.episcopus ∧
    M.potestasEucharistiae ConditioMinistri.presbyter ∧
    M.potestValiditeBaptizare ConditioMinistri.presbyter ∧
    M.potestValiditeBaptizare ConditioMinistri.episcopus ∧
    M.ministerOrdinariusPrimarius ConditioMinistri.presbyter ∧
    M.ministerOrdinariusPrimarius ConditioMinistri.episcopus ∧
    M.episcopusSuperiorJurisdictione ∧
    ¬ M.solusEpiscopusPotestBaptizare ∧
    M.officiumBaptizandi.simpliciter ConditioMinistri.presbyter ∧
    M.officiumBaptizandi.simpliciter ConditioMinistri.episcopus ∧
    M.officiumBaptizandi.secundumQuid GradusNecessitatisRitus.deSolemnitate ConditioMinistri.episcopus ∧
    M.sedContraHold id_III_q67_a2 1 ∧
    ¬ M.obiectioHold id_III_q67_a2 1 ∧
    ¬ M.obiectioHold id_III_q67_a2 2 ∧
    ¬ M.obiectioHold id_III_q67_a2 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, h67_2, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, hDist⟩
  rcases h67_2 with ⟨hOrdP, hOrdE, hEuch, hValP, hValE, hPrimP, hPrimE, hSup, hNotSol, hSimpP, hSimpE, hSecE, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hOrdP, hOrdE, hEuch, hValP, hValE, hPrimP, hPrimE, hSup, hNotSol, hSimpP, hSimpE, hSecE, hSC,
         (hDist id_III_q67_a2 1 1 hE1).2,
         (hRef id_III_q67_a2 2 2 hE2).2,
         (hRef id_III_q67_a2 3 3 hE3).2⟩

/--
@provenance st_id="III.q67.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Laicus", "CausaPrincipalis", "CausaInstrumentalis", "Intentio"]
@english_summary "Whether a layman can baptize. Proves a layman acting as an instrumental cause under Christ with the Church's intention can validly baptize, licitly in necessity but not outside necessity (IP-0671), refuting all three objections."
-/
theorem thm_III_q67_a3 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0671_mediatio_instrumentalis_sub_christo_principali ∧
    M.ordoMinistri ConditioMinistri.laicusVir = none ∧
    M.causalitasChristi = ModusCausalitatisSacramentalis.causaPrincipalis ∧
    M.causalitasMinistri = ModusCausalitatisSacramentalis.causaInstrumentalis ∧
    M.potestValiditeBaptizare ConditioMinistri.laicusVir ∧
    M.liciteBaptizat ConditioMinistri.laicusVir StatusLicentiae.exNecessitate ∧
    ¬ M.liciteBaptizat ConditioMinistri.laicusVir StatusLicentiae.nonOrdinateSineNecessitate ∧
    M.requiriturIntentioEcclesiae ∧
    M.sedContraHold id_III_q67_a3 1 ∧
    ¬ M.obiectioHold id_III_q67_a3 1 ∧
    ¬ M.obiectioHold id_III_q67_a3 2 ∧
    ¬ M.obiectioHold id_III_q67_a3 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h67_3, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h67_3 with ⟨hOrd, hCausC, hCausM, hVal, hLicNec, hNotLic, hInt, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hOrd, hCausC, hCausM, hVal, hLicNec, hNotLic, hInt, hSC,
         (hRef id_III_q67_a3 1 1 hE1).2,
         (hRef id_III_q67_a3 2 2 hE2).2,
         (hRef id_III_q67_a3 3 3 hE3).2⟩

/--
@provenance st_id="III.q67.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Mulier", "CausaPrincipalis", "CausaInstrumentalis", "Intentio"]
@english_summary "Whether a woman can baptize. Proves a woman acting as an instrumental cause under Christ with the Church's intention can validly baptize, licitly in necessity but not outside necessity (IP-0671), refuting all three objections."
-/
theorem thm_III_q67_a4 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0671_mediatio_instrumentalis_sub_christo_principali ∧
    M.ordoMinistri ConditioMinistri.mulier = none ∧
    M.causalitasChristi = ModusCausalitatisSacramentalis.causaPrincipalis ∧
    M.causalitasMinistri = ModusCausalitatisSacramentalis.causaInstrumentalis ∧
    M.potestValiditeBaptizare ConditioMinistri.mulier ∧
    M.liciteBaptizat ConditioMinistri.mulier StatusLicentiae.exNecessitate ∧
    ¬ M.liciteBaptizat ConditioMinistri.mulier StatusLicentiae.nonOrdinateSineNecessitate ∧
    M.requiriturIntentioEcclesiae ∧
    M.sedContraHold id_III_q67_a4 1 ∧
    ¬ M.obiectioHold id_III_q67_a4 1 ∧
    ¬ M.obiectioHold id_III_q67_a4 2 ∧
    ¬ M.obiectioHold id_III_q67_a4 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h67_4, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h67_4 with ⟨hOrd, hCausC, hCausM, hVal, hLicNec, hNotLic, hInt, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hOrd, hCausC, hCausM, hVal, hLicNec, hNotLic, hInt, hSC,
         (hRef id_III_q67_a4 1 1 hE1).2,
         (hRef id_III_q67_a4 2 2 hE2).2,
         (hRef id_III_q67_a4 3 3 hE3).2⟩

/--
@provenance st_id="III.q67.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["NonBaptizatus", "CausaPrincipalis", "CausaInstrumentalis", "Intentio"]
@english_summary "Whether an unbaptized person can confer Baptism. Proves even an unbaptized person can validly baptize with due matter, form, and the Church's intention, since Christ remains the principal agent (IP-0671), refuting all three objections."
-/
theorem thm_III_q67_a5 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0671_mediatio_instrumentalis_sub_christo_principali ∧
    M.ordoMinistri ConditioMinistri.nonBaptizatus = none ∧
    M.christusCausaPrincipalis ∧
    M.causalitasChristi = ModusCausalitatisSacramentalis.causaPrincipalis ∧
    M.causalitasMinistri = ModusCausalitatisSacramentalis.causaInstrumentalis ∧
    M.potestValiditeBaptizare ConditioMinistri.nonBaptizatus ∧
    M.requiriturIntentioEcclesiae ∧
    M.sedContraHold id_III_q67_a5 1 ∧
    ¬ M.obiectioHold id_III_q67_a5 1 ∧
    ¬ M.obiectioHold id_III_q67_a5 2 ∧
    ¬ M.obiectioHold id_III_q67_a5 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h67_5, _⟩
  rcases hIP with ⟨_, _, _, hIP4, _⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h67_5 with ⟨hOrd, hChr, hCausC, hCausM, hVal, hInt, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP4, hOrd, hChr, hCausC, hCausM, hVal, hInt, hSC,
         (hRef id_III_q67_a5 1 1 hE1).2,
         (hRef id_III_q67_a5 2 2 hE2).2,
         (hRef id_III_q67_a5 3 3 hE3).2⟩

/--
@provenance st_id="III.q67.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["FormaSacramenti", "UnicitasMinistri", "EgoTeBaptizo"]
@english_summary "Whether several can baptize at the same time. Proves several ministers cannot simultaneously baptize the same person because the essential form signifies a single minister (IP-0672), while mere physical assistance does not invalidate a single minister's act, refuting all three objections."
-/
theorem thm_III_q67_a6 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0672_unicitas_ministri_et_fideiussio_patrini ∧
    ¬ M.pluresSimulPossuntBaptizareUnicum ∧
    M.formaDesignatUnumMinistrum ∧
    M.validumAssistenteAlio ∧
    M.sedContraHold id_III_q67_a6 1 ∧
    ¬ M.obiectioHold id_III_q67_a6 1 ∧
    ¬ M.obiectioHold id_III_q67_a6 2 ∧
    ¬ M.obiectioHold id_III_q67_a6 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h67_6, _⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h67_6 with ⟨hNotPl, hUn, hAss, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP5, hNotPl, hUn, hAss, hSC,
         (hRef id_III_q67_a6 1 1 hE1).2,
         (hRef id_III_q67_a6 2 2 hE2).2,
         (hRef id_III_q67_a6 3 3 hE3).2⟩

/--
@provenance st_id="III.q67.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Patrinus", "Regeneratio", "Conveniens", "Simpliciter", "SecundumQuid"]
@english_summary "Whether it is necessary for someone to raise the baptized from the sacred font. Proves having a sponsor is fitting and required by precept (secundum quid) in imitation of bodily generation, rather than necessary for validity (simpliciter) under IP-0672, refuting all three objections."
-/
theorem thm_III_q67_a7 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0672_unicitas_ministri_et_fideiussio_patrini ∧
    M.ordoModalis.conveniens M.patrinusConveniens ∧
    M.patrinusImitaturGenerationemCorpoream ∧
    ¬ M.patrinusDeNecessitateValiditatis ∧
    (¬ M.deNecessitateSuscipientis.simpliciter () ∧
     M.deNecessitateSuscipientis.secundumQuid GradusNecessitatisRitus.deNecessitatePraecepti ()) ∧
    M.sedContraHold id_III_q67_a7 1 ∧
    ¬ M.obiectioHold id_III_q67_a7 1 ∧
    ¬ M.obiectioHold id_III_q67_a7 2 ∧
    ¬ M.obiectioHold id_III_q67_a7 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h67_7, _⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h67_7 with ⟨hConv, hImit, hNotNec, hNotSimp, hSec, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP5, hConv, hImit, hNotNec,
         distinguo_simpliciter_secundumQuid M.deNecessitateSuscipientis ()
           GradusNecessitatisRitus.deNecessitatePraecepti hNotSimp hSec,
         hSC,
         (hRef id_III_q67_a7 1 1 hE1).2,
         (hRef id_III_q67_a7 2 2 hE2).2,
         (hRef id_III_q67_a7 3 3 hE3).2⟩

/--
@provenance st_id="III.q67.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Patrinus", "Fideiussor", "Instructio", "ActusHumanus", "Ius"]
@english_summary "Whether he who raises anyone from the sacred font is bound to instruct him. Proves the sponsor voluntarily acts as surety (fideiussor) in a human act creating a positive-right obligation to ensure Christian instruction, especially where parents neglect it (IP-0672), refuting all three objections."
-/
theorem thm_III_q67_a8 (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.ip.IP_0672_unicitas_ministri_et_fideiussio_patrini ∧
    M.genusActusSuscipientis = GenusActus.actusHumanus ∧
    M.iusOfficiiSuscipientis = SpeciesIuris.iusPositivum ∧
    (∀ p b : M.U, M.suscepitDeFonte p b →
      M.estFideiussor p b ∧
      M.obligaturAdInstructionem p b ∧
      (M.parentesNegliguntInstructionem b → M.obligaturAdInstructionem p b)) ∧
    M.sedContraHold id_III_q67_a8 1 ∧
    ¬ M.obiectioHold id_III_q67_a8 1 ∧
    ¬ M.obiectioHold id_III_q67_a8 2 ∧
    ¬ M.obiectioHold id_III_q67_a8 3 := by
  rcases hB with ⟨hIP, hDisp, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h67_8⟩
  rcases hIP with ⟨_, _, _, _, hIP5⟩
  rcases hDisp with ⟨hRef, _⟩
  rcases h67_8 with ⟨hGen, hIus, hAll, _, hSC, hE1, hE2, hE3⟩
  exact ⟨hIP5, hGen, hIus, hAll, hSC,
         (hRef id_III_q67_a8 1 1 hE1).2,
         (hRef id_III_q67_a8 2 2 hE2).2,
         (hRef id_III_q67_a8 3 3 hE3).2⟩

/-! ### Cluster Synthesis & Cosmology Independence -/

/-- Full-cluster doctrinal synthesis uniting the essence, matter, form, unicity, and threefold
distinction of Baptism (`q. 66`) with ministerial mediation and sponsorship (`q. 67`). -/
theorem doctrina_III_Q66_Q67_completa (M : III_Q66_Q67_DeBaptismoEtConfirmationeState) (hB : RespondeoBody M) :
    M.baptismusEstAblutio M.triplexBaptismus.sacramentumTantum ∧
    M.aquaEstPropriaMateria ∧
    M.formaTrinitariaConveniens ∧
    M.morsChristiUnica ∧
    M.distinctionTriplexConveniens ∧
    M.potestValiditeBaptizare ConditioMinistri.laicusVir ∧
    M.potestValiditeBaptizare ConditioMinistri.mulier ∧
    M.potestValiditeBaptizare ConditioMinistri.nonBaptizatus ∧
    ¬ M.pluresSimulPossuntBaptizareUnicum ∧
    ImplicitPremisesActive M :=
  ⟨(thm_III_q66_a1 M hB).2.2.1,
   (thm_III_q66_a3 M hB).2.1,
   (thm_III_q66_a5 M hB).2.1,
   (thm_III_q66_a9 M hB).2.1,
   (thm_III_q66_a11 M hB).2.1,
   (thm_III_q67_a3 M hB).2.2.2.2.1,
   (thm_III_q67_a4 M hB).2.2.2.2.1,
   (thm_III_q67_a5 M hB).2.2.2.2.2.1,
   (thm_III_q67_a6 M hB).2.1,
   hB.1⟩

/-- **Cosmology-Isolation Witness**: all five core sacramental implicit premises (`IP-0661..IP-0672`)
hold under `defaultIP` independently of `PhysicalCosmology`, whereas `IP-PHYS-0661` fails under
`ModernDetachedCosmology`. -/
theorem doctrina_independent_of_physical_cosmology :
    (defaultIP.IP_0661_causalitas_instrumentalis_et_triplex_significatio ∧
     defaultIP.IP_0662_integritas_speciei_materiae_et_determinatio_formae ∧
     defaultIP.IP_0663_regeneratio_unica_et_analogia_baptismatum ∧
     defaultIP.IP_0671_mediatio_instrumentalis_sub_christo_principali ∧
     defaultIP.IP_0672_unicitas_ministri_et_fideiussio_patrini) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q66_Q67_DeBaptismoEtConfirmatione.IP_PHYS_0661_cosmologia_hook_inactiva
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0661_cosmologia_discriminat.2⟩

/-! ### Static Cluster *Disputatio* Census -/

/-- Exact 20-article *Disputatio* census matching the packet (0 non-bijective articles). -/
def censusCluster : List CensusDisputationis :=
  [ ⟨id_III_q66_a1,  3, 1, 3, true⟩
  , ⟨id_III_q66_a2,  3, 1, 3, true⟩
  , ⟨id_III_q66_a3,  5, 1, 5, true⟩
  , ⟨id_III_q66_a4,  5, 1, 5, true⟩
  , ⟨id_III_q66_a5,  7, 1, 7, true⟩
  , ⟨id_III_q66_a6,  3, 1, 3, true⟩
  , ⟨id_III_q66_a7,  3, 1, 3, true⟩
  , ⟨id_III_q66_a8,  3, 1, 3, true⟩
  , ⟨id_III_q66_a9,  5, 1, 5, true⟩
  , ⟨id_III_q66_a10, 4, 1, 4, true⟩
  , ⟨id_III_q66_a11, 3, 1, 3, true⟩
  , ⟨id_III_q66_a12, 3, 1, 3, true⟩
  , ⟨id_III_q67_a1,  3, 1, 3, true⟩
  , ⟨id_III_q67_a2,  3, 1, 3, true⟩
  , ⟨id_III_q67_a3,  3, 1, 3, true⟩
  , ⟨id_III_q67_a4,  3, 1, 3, true⟩
  , ⟨id_III_q67_a5,  3, 1, 3, true⟩
  , ⟨id_III_q67_a6,  3, 1, 3, true⟩
  , ⟨id_III_q67_a7,  3, 1, 3, true⟩
  , ⟨id_III_q67_a8,  3, 1, 3, true⟩
  ]

/-- Kernel-checked census invariants: 20 articles, 0 non-bijective, 71 objections,
20 *sed contra*, 71 explicit replies. -/
theorem census_III_Q66_Q67_verificatus :
    censusCluster.length = 20 ∧
    (censusCluster.filter (fun c => !c.estBiectiva)).length = 0 ∧
    (censusCluster.foldl (fun acc c => acc + c.numObiectiones) 0) = 71 ∧
    (censusCluster.foldl (fun acc c => acc + c.numSedContra) 0) = 20 ∧
    (censusCluster.foldl (fun acc c => acc + c.numResponsiones) 0) = 71 := by
  decide

end FormalSumma.Adjudicated.III_Q66_Q67_DeBaptismoEtConfirmatione
