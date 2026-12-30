import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.ActionLaw

/-!
@provenance st_id="III.q66.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CharacterSacramentalis", "CausaInstrumentalis", "Conveniens", "PersonaDivina"]
@english_summary "Specification-only formalization of ST III, qq. 66-67 covering the essence, institution, matter, form, mode, unicity, rite, and kinds of Baptism (q. 66), together with the ministers and sponsors of Baptism (q. 67)."
-/

namespace FormalSumma.BlindA.III_Q66_Q67_DeBaptismoEtConfirmatione

open FormalSumma.Kernel

/-- The three kinds of Baptism distinguished by Aquinas (`ST III, q. 66, a. 11`). -/
inductive GenusBaptismi where
  | aquae
  | sanguinis
  | spiritus
  deriving DecidableEq, Repr

/-- Modes of applying water in Baptism (`ST III, q. 66, a. 7`). -/
inductive ModusAblutionis where
  | immersio
  | infusio
  | aspersio
  deriving DecidableEq, Repr

/-- Distinction between plain water, accidentally modified water, substantially altered water, and non-water liquids (`ST III, q. 66, a. 4`). -/
inductive SpeciesAquae where
  | aquaSimplex
  | aquaMixtaAccidentaliter
  | aquaMixtaSubstantialiter
  | liquorAlius
  deriving DecidableEq, Repr

/-- Conditions of a potential minister of Baptism (`ST III, qq. 67, aa. 1-5`). -/
inductive ConditioMinistri where
  | episcopus
  | presbyter
  | diaconus
  | laicusVir
  | mulier
  | nonBaptizatus
  deriving DecidableEq, Repr

/-- Canonical context distinguishing ordinary exercise, necessity, and illicit usurpation (`ST III, q. 67`). -/
inductive StatusLicentiae where
  | exOfficioOrdinarie
  | exNecessitate
  | nonOrdinateSineNecessitate
  deriving DecidableEq, Repr

/-- Respectus under which a baptismal form or kind is evaluated (`ST III, q. 66, aa. 6, 12`). -/
inductive RespectusSacramentalis where
  | ordoCommunisEcclesiae
  | dispensatioPrimitiva
  | quoadEffectumGratiae
  | quoadRationemSacramenti
  deriving DecidableEq, Repr

/-- Essential versus solemn elements of the baptismal rite (`ST III, q. 66, a. 10`). -/
inductive ElementumRitus where
  | materiaAqua
  | formaTrinitaria
  | ritusSolemnisEcclesiae
  deriving DecidableEq, Repr

/-- Core specification structure for `ST III, qq. 66-67` (`De Baptismo et ejus ministris`). -/
structure SpecIII_Q66_Q67_DeBaptismoEtConfirmatione (U : Type) where
  ordoModalis : OrdoModalis
  regestum : RegestumLogicum
  ratioAblutionis : Ratio
  triplexBaptismus : TriplexSacramentum U U U

  -- q.66 a.1: Essence of Baptism (sacramentum tantum, res et sacramentum, res tantum)
  baptismusEstAblutio : U → Prop
  estNudaAblutio : U → Prop
  habetCharacterem : U → Prop
  confertGratiam : U → Prop
  ablutioEstSacramentumTantum : baptismusEstAblutio triplexBaptismus.sacramentumTantum
  nonEstNudaAblutio : ¬ estNudaAblutio triplexBaptismus.sacramentumTantum
  characterEstResMedia : habetCharacterem triplexBaptismus.resEtSacramentum
  gratiaEstResTantum : confertGratiam triplexBaptismus.resTantum
  characterDistinctusAGratia : triplexBaptismus.resEtSacramentum ≠ triplexBaptismus.resTantum

  -- q.66 a.2: Institution of Baptism relative to Christ's Passion
  virtusExPassioneChristi : Prop
  institutioInchoataInIordane : Prop
  obligatioPromulgataPostPassionem : Prop

  -- q.66 a.3-4: Matter of Baptism (water, plain water)
  materiaValida : SpeciesAquae → Prop
  aquaEstPropriaMateria : Prop
  aquaConveniensPropterAblutionem : Prop
  aquaNecessariaExInstitutione : Prop

  -- q.66 a.5-6: Form of Baptism (Trinitarian formula vs. in nomine Christi)
  formaInvocatPersonam : PersonaDivina → Prop
  formaSignificatAblutionem : Prop
  formaDesignatMinistrumEtRecipientem : Prop
  formaTrinitariaConveniens : Prop
  formaInNomineChristi : QualifiedPred Unit RespectusSacramentalis
  nomenChristiImpliciteSignificatTrinitatem : Prop

  -- q.66 a.7-8: Mode of washing (immersion, pouring, sprinkling; trine vs. single)
  ablutioDeNecessitate : Prop
  modusAblutionisValidus : ModusAblutionis → Prop
  immersioConveniens : Prop
  immersioUnicusModusNecessarius : Prop
  trinaImmersioConveniens : Prop
  trinaImmersioSignificatTrinitatem : Prop
  unaImmersioValida : Prop
  trinaImmersioDeNecessitateValiditatis : Prop

  -- q.66 a.9: Non-reiteration of Baptism
  baptizatusValidus : U → Prop
  regeneratioUnica : U → Prop
  characterIndelebilis : U → Prop
  potestReiterari : U → Prop

  -- q.66 a.10: Rite of the Church
  ritusEcclesiaeConveniens : Prop
  estDeNecessitateValiditatis : ElementumRitus → Prop
  estSolemnitasRitus : ElementumRitus → Prop

  -- q.66 a.11-12: Threefold Baptism and comparative excellence
  distinctionTriplexConveniens : Prop
  confertRemissionemPeccatorum : GenusBaptismi → Prop
  imprimitCharacterem : GenusBaptismi → Prop
  excellentiaBaptismi : QualifiedPred GenusBaptismi RespectusSacramentalis
  sanguinisSuperatAquamQuoadEffectum : Prop
  sanguinisSuperatSpiritumQuoadEffectum : Prop

  -- q.67 a.1-5: Ministers of Baptism
  potestValiditeBaptizare : ConditioMinistri → Prop
  ministerOrdinariusPrimarius : ConditioMinistri → Prop
  liciteBaptizat : ConditioMinistri → StatusLicentiae → Prop
  ordoMinistri : ConditioMinistri → Option OrdoSacramentalis
  episcopusSuperiorJurisdictione : Prop
  christusCausaPrincipalis : Prop
  causalitasMinistri : ModusCausalitatisSacramentalis
  requiriturIntentioEcclesiae : Prop

  -- q.67 a.6: Plurality of simultaneous ministers
  pluresSimulPossuntBaptizareUnicum : Prop
  formaDesignatUnumMinistrum : Prop

  -- q.67 a.7-8: Sponsors (patrini) and obligation to instruct
  patrinusConveniens : Prop
  patrinusImitaturGenerationemCorpoream : Prop
  patrinusDeNecessitateValiditatis : Prop
  suscepitDeFonte : U → U → Prop
  estFideiussor : U → U → Prop
  obligaturAdInstructionem : U → U → Prop
  genusActusSuscipientis : GenusActus

  -- Structural coherence laws encoding the respondeo theses of qq. 66-67
  q66_a2_law :
    virtusExPassioneChristi ∧ institutioInchoataInIordane ∧ obligatioPromulgataPostPassionem
  q66_a3_law :
    aquaEstPropriaMateria ∧
    ordoModalis.conveniens aquaConveniensPropterAblutionem ∧
    ordoModalis.necessariumExSuppositione aquaNecessariaExInstitutione ∧
    ¬ materiaValida .liquorAlius
  q66_a4_law :
    materiaValida .aquaSimplex ∧
    materiaValida .aquaMixtaAccidentaliter ∧
    ¬ materiaValida .aquaMixtaSubstantialiter ∧
    ¬ materiaValida .liquorAlius
  q66_a5_law :
    formaTrinitariaConveniens ∧
    formaSignificatAblutionem ∧
    formaDesignatMinistrumEtRecipientem ∧
    (∀ p : PersonaDivina, formaInvocatPersonam p)
  q66_a6_law :
    ¬ formaInNomineChristi.simpliciter () ∧
    formaInNomineChristi.secundumQuid .dispensatioPrimitiva () ∧
    nomenChristiImpliciteSignificatTrinitatem
  q66_a7_law :
    ablutioDeNecessitate ∧
    modusAblutionisValidus .immersio ∧
    modusAblutionisValidus .infusio ∧
    modusAblutionisValidus .aspersio ∧
    ordoModalis.conveniens immersioConveniens ∧
    ¬ ordoModalis.necessariumAbsolute immersioUnicusModusNecessarius
  q66_a8_law :
    ordoModalis.conveniens trinaImmersioConveniens ∧
    trinaImmersioSignificatTrinitatem ∧
    unaImmersioValida ∧
    ¬ trinaImmersioDeNecessitateValiditatis
  q66_a9_law :
    ∀ x : U, baptizatusValidus x →
      characterIndelebilis x ∧ regeneratioUnica x ∧ ¬ potestReiterari x
  q66_a10_law :
    ordoModalis.conveniens ritusEcclesiaeConveniens ∧
    estDeNecessitateValiditatis .materiaAqua ∧
    estDeNecessitateValiditatis .formaTrinitaria ∧
    estSolemnitasRitus .ritusSolemnisEcclesiae ∧
    (∀ e : ElementumRitus, estSolemnitasRitus e → ¬ estDeNecessitateValiditatis e)
  q66_a11_law :
    distinctionTriplexConveniens ∧
    (∀ g : GenusBaptismi, confertRemissionemPeccatorum g) ∧
    imprimitCharacterem .aquae ∧
    ¬ imprimitCharacterem .sanguinis ∧
    ¬ imprimitCharacterem .spiritus
  q66_a12_law :
    excellentiaBaptismi.secundumQuid .quoadEffectumGratiae .sanguinis ∧
    sanguinisSuperatAquamQuoadEffectum ∧
    sanguinisSuperatSpiritumQuoadEffectum ∧
    excellentiaBaptismi.secundumQuid .quoadRationemSacramenti .aquae
  q67_a1_law :
    ordoMinistri .diaconus = some .diaconus ∧
    potestValiditeBaptizare .diaconus ∧
    ¬ ministerOrdinariusPrimarius .diaconus ∧
    liciteBaptizat .diaconus .exNecessitate
  q67_a2_law :
    ordoMinistri .presbyter = some .presbyter ∧
    ordoMinistri .episcopus = some .episcopus ∧
    potestValiditeBaptizare .presbyter ∧
    potestValiditeBaptizare .episcopus ∧
    ministerOrdinariusPrimarius .presbyter ∧
    ministerOrdinariusPrimarius .episcopus ∧
    episcopusSuperiorJurisdictione
  q67_a3_law :
    ordoMinistri .laicusVir = none ∧
    potestValiditeBaptizare .laicusVir ∧
    liciteBaptizat .laicusVir .exNecessitate ∧
    ¬ liciteBaptizat .laicusVir .nonOrdinateSineNecessitate ∧
    causalitasMinistri = .causaInstrumentalis
  q67_a4_law :
    ordoMinistri .mulier = none ∧
    potestValiditeBaptizare .mulier ∧
    liciteBaptizat .mulier .exNecessitate ∧
    ¬ liciteBaptizat .mulier .nonOrdinateSineNecessitate
  q67_a5_law :
    ordoMinistri .nonBaptizatus = none ∧
    potestValiditeBaptizare .nonBaptizatus ∧
    christusCausaPrincipalis ∧
    requiriturIntentioEcclesiae
  q67_a6_law :
    ¬ pluresSimulPossuntBaptizareUnicum ∧ formaDesignatUnumMinistrum
  q67_a7_law :
    ordoModalis.conveniens patrinusConveniens ∧
    patrinusImitaturGenerationemCorpoream ∧
    ¬ patrinusDeNecessitateValiditatis
  q67_a8_law :
    genusActusSuscipientis = .actusHumanus ∧
    ∀ p b : U, suscepitDeFonte p b →
      estFideiussor p b ∧ obligaturAdInstructionem p b

/--
@provenance st_id="III.q66.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "Ablutio", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CharacterSacramentalis"]
@english_summary "Baptism is properly identified with the exterior ablution as sacramentum tantum, ordered to the indelible character (res et sacramentum) and interior grace (res tantum), and is therefore not a mere washing."
-/
def thesis_III_q66_a1 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.baptismusEstAblutio S.triplexBaptismus.sacramentumTantum ∧
  ¬ S.estNudaAblutio S.triplexBaptismus.sacramentumTantum ∧
  S.habetCharacterem S.triplexBaptismus.resEtSacramentum ∧
  S.confertGratiam S.triplexBaptismus.resTantum ∧
  S.triplexBaptismus.resEtSacramentum ≠ S.triplexBaptismus.resTantum

/--
@provenance st_id="III.q66.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "Institutio", "PassioChristi", "Virtus", "Promulgatio"]
@english_summary "Baptism derives its efficacy from Christ's Passion; while inchoately begun at Christ's baptism in the Jordan, the obligation to receive it was promulgated after the Passion."
-/
def thesis_III_q66_a2 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.virtusExPassioneChristi ∧
  S.institutioInchoataInIordane ∧
  S.obligatioPromulgataPostPassionem

/--
@provenance st_id="III.q66.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Aqua", "Materia", "Conveniens", "NecessariumExSuppositione"]
@english_summary "By divine institution water is the proper matter of Baptism, fitting for its washing power and excluding non-water liquids as valid matter."
-/
def thesis_III_q66_a3 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.aquaEstPropriaMateria ∧
  S.ordoModalis.conveniens S.aquaConveniensPropterAblutionem ∧
  S.ordoModalis.necessariumExSuppositione S.aquaNecessariaExInstitutione ∧
  ¬ S.materiaValida .liquorAlius

/--
@provenance st_id="III.q66.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["AquaSimplex", "Materia", "Species"]
@english_summary "Plain water and water modified only accidentally so that it retains the species of water are valid matter for Baptism, whereas substantially altered water and other liquids are invalid."
-/
def thesis_III_q66_a4 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.materiaValida .aquaSimplex ∧
  S.materiaValida .aquaMixtaAccidentaliter ∧
  ¬ S.materiaValida .aquaMixtaSubstantialiter ∧
  ¬ S.materiaValida .liquorAlius

/--
@provenance st_id="III.q66.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["FormaSacramenti", "PersonaDivina", "Trinitas", "Conveniens"]
@english_summary "The formula 'I baptize thee in the name of the Father, and of the Son, and of the Holy Ghost' is the suitable form of Baptism, signifying the ablution, minister, recipient, and all three Divine Persons."
-/
def thesis_III_q66_a5 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.formaTrinitariaConveniens ∧
  S.formaSignificatAblutionem ∧
  S.formaDesignatMinistrumEtRecipientem ∧
  ∀ p : PersonaDivina, S.formaInvocatPersonam p

/--
@provenance st_id="III.q66.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["FormaSacramenti", "Simpliciter", "SecundumQuid", "Trinitas"]
@english_summary "Ordinarily Baptism cannot be conferred merely 'in the name of Christ' without explicit Trinitarian invocation, though in the primitive Church it could be valid by special dispensation because the name of Christ implicitly signifies the Trinity."
-/
def thesis_III_q66_a6 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  ¬ S.formaInNomineChristi.simpliciter () ∧
  S.formaInNomineChristi.secundumQuid .dispensatioPrimitiva () ∧
  S.nomenChristiImpliciteSignificatTrinitatem

/--
@provenance st_id="III.q66.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Immersio", "Ablutio", "Conveniens", "NecessariumAbsolute"]
@english_summary "Washing with water is necessary for Baptism; immersion is fitting but not uniquely necessary, since pouring and sprinkling also suffice validly."
-/
def thesis_III_q66_a7 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.ablutioDeNecessitate ∧
  S.modusAblutionisValidus .immersio ∧
  S.modusAblutionisValidus .infusio ∧
  S.modusAblutionisValidus .aspersio ∧
  S.ordoModalis.conveniens S.immersioConveniens ∧
  ¬ S.ordoModalis.necessariumAbsolute S.immersioUnicusModusNecessarius

/--
@provenance st_id="III.q66.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["TrinaImmersio", "Trinitas", "Conveniens"]
@english_summary "Trine immersion is fitting as a sign of the Trinity and the three days of Christ's burial, yet a single immersion suffices for the validity of Baptism."
-/
def thesis_III_q66_a8 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.ordoModalis.conveniens S.trinaImmersioConveniens ∧
  S.trinaImmersioSignificatTrinitatem ∧
  S.unaImmersioValida ∧
  ¬ S.trinaImmersioDeNecessitateValiditatis

/--
@provenance st_id="III.q66.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "CharacterSacramentalis", "Regeneratio"]
@english_summary "Baptism cannot be reiterated because it is a single spiritual regeneration and imprints an indelible sacramental character."
-/
def thesis_III_q66_a9 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  ∀ x : U, S.baptizatusValidus x →
    S.characterIndelebilis x ∧ S.regeneratioUnica x ∧ ¬ S.potestReiterari x

/--
@provenance st_id="III.q66.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Ritus", "Conveniens", "Materia", "FormaSacramenti"]
@english_summary "The Church's baptismal rite is fitting: water and Trinitarian form are essential to validity, while solemn ceremonial elements enhance reverence and instruction without being necessary to validity."
-/
def thesis_III_q66_a10 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.ordoModalis.conveniens S.ritusEcclesiaeConveniens ∧
  S.estDeNecessitateValiditatis .materiaAqua ∧
  S.estDeNecessitateValiditatis .formaTrinitaria ∧
  S.estSolemnitasRitus .ritusSolemnisEcclesiae ∧
  ∀ e : ElementumRitus, S.estSolemnitasRitus e → ¬ S.estDeNecessitateValiditatis e

/--
@provenance st_id="III.q66.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["BaptismusAquae", "BaptismusSanguinis", "BaptismusSpiritus", "CharacterSacramentalis", "Conveniens"]
@english_summary "Three kinds of Baptism—of Water, of Blood, and of the Spirit—are fittingly distinguished: all three confer remission of sins, while only Baptism of Water imprints the sacramental character."
-/
def thesis_III_q66_a11 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.distinctionTriplexConveniens ∧
  (∀ g : GenusBaptismi, S.confertRemissionemPeccatorum g) ∧
  S.imprimitCharacterem .aquae ∧
  ¬ S.imprimitCharacterem .sanguinis ∧
  ¬ S.imprimitCharacterem .spiritus

/--
@provenance st_id="III.q66.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["BaptismusSanguinis", "BaptismusAquae", "BaptismusSpiritus", "SecundumQuid"]
@english_summary "Baptism of Blood is most excellent with respect to the effect of grace and conformity to Christ's Passion, whereas Baptism of Water excels with respect to sacramental dignity and character."
-/
def thesis_III_q66_a12 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.excellentiaBaptismi.secundumQuid .quoadEffectumGratiae .sanguinis ∧
  S.sanguinisSuperatAquamQuoadEffectum ∧
  S.sanguinisSuperatSpiritumQuoadEffectum ∧
  S.excellentiaBaptismi.secundumQuid .quoadRationemSacramenti .aquae

/--
@provenance st_id="III.q67.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Diaconus", "OrdoSacramentalis", "MinisterBaptismi"]
@english_summary "A deacon is not the primary ordinary minister of solemn Baptism by office, yet he can baptize validly and licitly in case of necessity or by commission."
-/
def thesis_III_q67_a1 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.ordoMinistri .diaconus = some .diaconus ∧
  S.potestValiditeBaptizare .diaconus ∧
  ¬ S.ministerOrdinariusPrimarius .diaconus ∧
  S.liciteBaptizat .diaconus .exNecessitate

/--
@provenance st_id="III.q67.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Presbyter", "Episcopus", "OrdoSacramentalis", "MinisterBaptismi"]
@english_summary "Baptizing belongs ex officio to both priests and bishops as ordinary ministers, with the bishop holding superior jurisdiction."
-/
def thesis_III_q67_a2 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.ordoMinistri .presbyter = some .presbyter ∧
  S.ordoMinistri .episcopus = some .episcopus ∧
  S.potestValiditeBaptizare .presbyter ∧
  S.potestValiditeBaptizare .episcopus ∧
  S.ministerOrdinariusPrimarius .presbyter ∧
  S.ministerOrdinariusPrimarius .episcopus ∧
  S.episcopusSuperiorJurisdictione

/--
@provenance st_id="III.q67.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Laicus", "CausaInstrumentalis", "MinisterBaptismi"]
@english_summary "A layman can validly baptize as an instrumental cause and may do so licitly in case of necessity, though not outside necessity."
-/
def thesis_III_q67_a3 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.ordoMinistri .laicusVir = none ∧
  S.potestValiditeBaptizare .laicusVir ∧
  S.liciteBaptizat .laicusVir .exNecessitate ∧
  ¬ S.liciteBaptizat .laicusVir .nonOrdinateSineNecessitate ∧
  S.causalitasMinistri = .causaInstrumentalis

/--
@provenance st_id="III.q67.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Mulier", "CausaInstrumentalis", "MinisterBaptismi"]
@english_summary "Because Christ is the chief baptizer and the human minister acts instrumentally, a woman can validly baptize and may do so licitly in case of necessity, though not outside necessity."
-/
def thesis_III_q67_a4 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.ordoMinistri .mulier = none ∧
  S.potestValiditeBaptizare .mulier ∧
  S.liciteBaptizat .mulier .exNecessitate ∧
  ¬ S.liciteBaptizat .mulier .nonOrdinateSineNecessitate

/--
@provenance st_id="III.q67.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["NonBaptizatus", "CausaPrincipalis", "Intentio", "MinisterBaptismi"]
@english_summary "An unbaptized person can validly confer Baptism when intending to do what the Church does, because Christ remains the principal agent of the sacrament."
-/
def thesis_III_q67_a5 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.ordoMinistri .nonBaptizatus = none ∧
  S.potestValiditeBaptizare .nonBaptizatus ∧
  S.christusCausaPrincipalis ∧
  S.requiriturIntentioEcclesiae

/--
@provenance st_id="III.q67.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["FormaSacramenti", "UnicitasMinistri"]
@english_summary "Several ministers cannot simultaneously baptize one and the same person as joint ministers, since the sacramental form designates a single minister speaking in the person of Christ."
-/
def thesis_III_q67_a6 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  ¬ S.pluresSimulPossuntBaptizareUnicum ∧ S.formaDesignatUnumMinistrum

/--
@provenance st_id="III.q67.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Patrinus", "Regeneratio", "Conveniens"]
@english_summary "In imitation of corporeal generation, it is fitting to have a sponsor raise the baptized from the sacred font, though this is not necessary for the validity of the sacrament."
-/
def thesis_III_q67_a7 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.ordoModalis.conveniens S.patrinusConveniens ∧
  S.patrinusImitaturGenerationemCorpoream ∧
  ¬ S.patrinusDeNecessitateValiditatis

/--
@provenance st_id="III.q67.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Patrinus", "Fideiussor", "Instructio", "ActusHumanus"]
@english_summary "Whoever voluntarily undertakes to raise someone from the sacred font acts as surety before the Church and is thereby bound to see to the baptized person's Christian instruction."
-/
def thesis_III_q67_a8 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.genusActusSuscipientis = .actusHumanus ∧
  ∀ p b : U, S.suscepitDeFonte p b →
    S.estFideiussor p b ∧ S.obligaturAdInstructionem p b

end FormalSumma.BlindA.III_Q66_Q67_DeBaptismoEtConfirmatione
