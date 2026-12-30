import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments

/-!
@provenance st_id="III.q66.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "Ablutio", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CharacterSacramentalis", "CausaPrincipalis", "CausaInstrumentalis", "Conveniens", "Simpliciter", "SecundumQuid", "Intentio", "Ius", "Ratio"]
@english_summary "BlindB specification module for Summa Theologiae III, qq. 66-67 (De Baptismo et de Ministris Baptismi): 20 articles covering the essence, institution, matter, form, mode, non-reiteration, rite, threefold distinction, and comparison of Baptism, together with its ordinary and extraordinary ministers and sponsors."
-/
namespace FormalSumma.BlindB.III_Q66_Q67_DeBaptismoEtConfirmatione

open FormalSumma.Kernel

/-- The three traditional modes of Baptism (`ST III, q. 66, a. 11-12`). -/
inductive SpeciesBaptismi where
  | baptismusFluminis
  | baptismusSanguinis
  | baptismusFlaminis
  deriving DecidableEq, Repr

/-- Exterior washing modes used in Baptism (`ST III, q. 66, a. 7`). -/
inductive ModusAblutionis where
  | immersio
  | infusio
  | aspersio
  deriving DecidableEq, Repr

/-- Purity and substantial-species status of water used as baptismal matter (`ST III, q. 66, a. 4`). -/
inductive StatusAblutionisAquae where
  | aquaSimplex
  | aquaAlterataSpecieManente
  | liquorAliusSpecieMutata
  deriving DecidableEq, Repr

/-- Condition of the minister administering Baptism (`ST III, q. 67, a. 1-5`). -/
inductive ConditioMinistri where
  | episcopus
  | presbyter
  | diaconus
  | laicusVir
  | mulier
  | nonBaptizatus
  deriving DecidableEq, Repr

/-- Distinction between validity necessity, precept necessity, and liturgical solemnity (`ST III, q. 66-67`). -/
inductive GradusNecessitatisRitus where
  | deNecessitateValiditatis
  | deNecessitatePraecepti
  | deSolemnitate
  deriving DecidableEq, Repr

/-- Core domain signature for `ST III, qq. 66-67` parameterized over universe `U`. -/
structure SpecIII_Q66_Q67_DeBaptismoEtConfirmatione (U : Type) where
  -- Modal and conceptual apparatus
  ordoModalis                    : OrdoModalis
  ratioBaptismi                  : Ratio
  ratioAblutionis                : Ratio
  -- Tripartite sacramental structure (III.q66.a1)
  triplex                        : TriplexSacramentum U U U
  estAblutioExterior             : U → Prop
  estCharacterBaptismalis        : U → Prop
  estIustificatioInterior        : U → Prop
  estActioBaptismi               : U → Prop
  significatEtCausat             : U → U → Prop
  -- Institution (III.q66.a2)
  christus                       : U
  virtusExPassioneChristi        : Prop
  institutioInBaptismoChristi    : Prop
  obligatioUniversalisPostPassionem : Prop
  obligatioUniversalisAntePassionem : Prop
  -- Matter (III.q66.a3-4)
  estAqua                        : U → Prop
  estMateriaPropria              : U → Prop
  statusAquae                    : U → StatusAblutionisAquae
  materiaValida                  : U → Prop
  -- Form (III.q66.a5-6)
  formaSingularisEgo             : U → Prop
  formaTrinitaria                : U → Prop
  formaInNomineChristi           : U → Prop
  estFormaApta                   : U → Prop
  formaValida                    : U → Prop
  dispensatioApostolica          : Prop
  -- Mode of washing and trine immersion (III.q66.a7-8)
  deNecessitateAblutionis        : QualifiedPred ModusAblutionis GradusNecessitatisRitus
  modusAblutionisValida          : ModusAblutionis → Prop
  deNecessitateTrinaeImmersionis : QualifiedPred Unit GradusNecessitatisRitus
  trinaImmersioObservatur        : Prop
  unicaImmersioValida            : Prop
  -- Non-reiteration (III.q66.a9)
  persona                        : U → Prop
  baptizatus                     : U → Prop
  regeneratioSpiritualisUnica    : U → Prop
  characterIndelebilis           : U → Prop
  morsChristiUnica               : Prop
  iterabilis                     : U → Prop
  -- Rite (III.q66.a10)
  ritusEssentialis               : U → Prop
  ritusSolemnitatis              : U → Prop
  estRitusEcclesiaeConveniens    : U → Prop
  omissioSolemnitatisInvalidat   : Prop
  -- Threefold Baptism and comparison (III.q66.a11-12)
  estSacramentumProprie          : SpeciesBaptismi → Prop
  confertCharacterem             : SpeciesBaptismi → Prop
  confertRemissionem             : SpeciesBaptismi → Prop
  confertGratiarumEffectum       : SpeciesBaptismi → Prop
  praestantiorQuoadEffectum      : SpeciesBaptismi → SpeciesBaptismi → Prop
  praestantiorQuoadSacramentum   : SpeciesBaptismi → SpeciesBaptismi → Prop
  -- Ministers and causal roles (III.q67.a1-6)
  causalitasChristi              : ModusCausalitatisSacramentalis
  causalitasMinistri             : U → ModusCausalitatisSacramentalis
  ordoClerici                    : ConditioMinistri → Option OrdoSacramentalis
  conditioMinistri               : U → ConditioMinistri
  officiumBaptizandi             : QualifiedPred ConditioMinistri GradusNecessitatisRitus
  potestasEucharistiae           : ConditioMinistri → Prop
  habetIntentionemEcclesiae      : U → Prop
  inNecessitate                  : Prop
  validiterBaptizat              : U → U → Prop
  liciteBaptizat                 : U → U → Prop
  simulPluresMinistriEiusdem     : U → Prop
  validumSimulPlures             : U → Prop
  validumAssistenteAlio          : U → Prop
  -- Sponsors and duty of instruction (III.q67.a7-8)
  deNecessitateSuscipientis      : QualifiedPred Unit GradusNecessitatisRitus
  suscipiens                     : U → U → Prop
  obligatioSuscipientis          : U → U → Prop
  parentesNegliguntInstructionem : U → Prop
  teneturAdInstructionem         : U → U → Prop
  iusOfficiiSuscipientis         : U → U → SpeciesIuris

/-!
@provenance st_id="III.q66.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "Ablutio", "SacramentumTantum", "ResEtSacramentum", "ResTantum", "CharacterSacramentalis", "Ratio"]
@english_summary "Baptism is formally the exterior washing (ablutio) constituting the sacramentum tantum, distinguished from the baptismal character (res et sacramentum) and inward justification (res tantum), while signifying and instrumentally causing the inward effect."
-/
def thesis_III_q66_a1 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.ratioBaptismi = S.ratioAblutionis ∧
  S.estAblutioExterior S.triplex.sacramentumTantum ∧
  S.estActioBaptismi S.triplex.sacramentumTantum ∧
  S.estCharacterBaptismalis S.triplex.resEtSacramentum ∧
  S.estIustificatioInterior S.triplex.resTantum ∧
  S.significatEtCausat S.triplex.sacramentumTantum S.triplex.resTantum ∧
  ¬ S.estAblutioExterior S.triplex.resEtSacramentum ∧
  ¬ S.estAblutioExterior S.triplex.resTantum

/-!
@provenance st_id="III.q66.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "PassioChristi", "Virtus", "Institutio", "NecessariumExSuppositione"]
@english_summary "Baptism derives its sanctifying power from Christ's Passion, was instituted when Christ Himself was baptized, and was promulgated as universally obligatory after the Passion and Resurrection rather than before."
-/
def thesis_III_q66_a2 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.virtusExPassioneChristi ∧
  S.institutioInBaptismoChristi ∧
  S.obligatioUniversalisPostPassionem ∧
  ¬ S.obligatioUniversalisAntePassionem ∧
  S.ordoModalis.necessariumExSuppositione S.virtusExPassioneChristi

/-!
@provenance st_id="III.q66.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Aqua", "Materia", "Conveniens", "NecessariumExSuppositione", "NecessariumAbsolute"]
@english_summary "Water is the proper matter of Baptism by divine institution: it is fitting (conveniens) and suppositionally necessary given Christ's institution, without being metaphysically necessary in the absolute sense."
-/
def thesis_III_q66_a3 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  ∀ w : U,
    (S.estMateriaPropria w ↔ S.estAqua w) ∧
    (S.estAqua w →
      S.ordoModalis.conveniens (S.estMateriaPropria w) ∧
      S.ordoModalis.necessariumExSuppositione (S.estMateriaPropria w) ∧
      ¬ S.ordoModalis.necessariumAbsolute (S.estMateriaPropria w))

/-!
@provenance st_id="III.q66.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["AquaSimplex", "Mixtio", "Alteratio", "Substantia", "Accidens"]
@english_summary "Plain water is required in the sense of true water preserving its substantial species; accidental alteration or minor mixture that preserves the species remains valid matter, whereas transformation into another liquid species invalidates the matter."
-/
def thesis_III_q66_a4 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  ∀ w : U,
    S.estAqua w →
      ((S.statusAquae w = .aquaSimplex ∨ S.statusAquae w = .aquaAlterataSpecieManente) →
        S.materiaValida w) ∧
      (S.statusAquae w = .liquorAliusSpecieMutata → ¬ S.materiaValida w)

/-!
@provenance st_id="III.q66.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Forma", "Conveniens", "EgoTeBaptizo", "Trinitas", "Virtus"]
@english_summary "The formula 'I baptize thee in the name of the Father, and of the Son, and of the Holy Ghost' is the suitable and canonical form of Baptism because it expresses both the singular ministerial act and the principal Trinitarian cause."
-/
def thesis_III_q66_a5 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  ∀ f : U,
    (S.estFormaApta f ↔ (S.formaSingularisEgo f ∧ S.formaTrinitaria f)) ∧
    ((S.formaSingularisEgo f ∧ S.formaTrinitaria f) →
      S.ordoModalis.conveniens (S.estFormaApta f))

/-!
@provenance st_id="III.q66.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Forma", "NomenChristi", "Dispensatio", "Virtus", "Institutio"]
@english_summary "Apart from the special apostolic dispensation granted to manifest Christ's name in the early Church, Baptism cannot be validly conferred with the formula 'in the name of Christ' omitting the explicit invocation of the Trinity."
-/
def thesis_III_q66_a6 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  ∀ f : U,
    S.formaInNomineChristi f →
    ¬ S.formaTrinitaria f →
      ((¬ S.dispensatioApostolica → ¬ S.formaValida f) ∧
       (S.dispensatioApostolica → S.formaValida f))

/-!
@provenance st_id="III.q66.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Immersio", "Ablutio", "Infusio", "Aspersio", "Simpliciter", "SecundumQuid", "Conveniens"]
@english_summary "Immersion is not unqualifiedly essential (simpliciter) to Baptism, since washing with water may also be validly accomplished by pouring or sprinkling; immersion belongs rather to fittingness and solemnity (secundum quid)."
-/
def thesis_III_q66_a7 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  ¬ S.deNecessitateAblutionis.simpliciter .immersio ∧
  S.deNecessitateAblutionis.secundumQuid .deSolemnitate .immersio ∧
  S.ordoModalis.conveniens (S.modusAblutionisValida .immersio) ∧
  ∀ m : ModusAblutionis, S.modusAblutionisValida m

/-!
@provenance st_id="III.q66.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["TrinaImmersio", "UnicaImmersio", "Simpliciter", "SecundumQuid", "Conveniens"]
@english_summary "Trine immersion is not strictly essential to the validity of Baptism (simpliciter), though it is fittingly prescribed for solemnity to signify the Trinity and Christ's three days in the tomb; single immersion can validly baptize."
-/
def thesis_III_q66_a8 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  ¬ S.deNecessitateTrinaeImmersionis.simpliciter () ∧
  S.deNecessitateTrinaeImmersionis.secundumQuid .deSolemnitate () ∧
  S.ordoModalis.conveniens S.trinaImmersioObservatur ∧
  S.unicaImmersioValida

/-!
@provenance st_id="III.q66.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "Iteratio", "Regeneratio", "CharacterIndelebilis", "MorsChristi"]
@english_summary "Baptism cannot be reiterated because it is a unique spiritual regeneration, imprints an indelible sacramental character, and commemorates the single death of Christ."
-/
def thesis_III_q66_a9 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  ∀ p : U,
    S.persona p →
    S.baptizatus p →
      S.regeneratioSpiritualisUnica p ∧
      S.characterIndelebilis p ∧
      S.morsChristiUnica ∧
      ¬ S.iterabilis p

/-!
@provenance st_id="III.q66.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Ritus", "Solemnitas", "Conveniens", "Essentiale"]
@english_summary "The Church observes a fitting rite in Baptism, distinguishing the essential elements required for validity from the solemn ceremonies that prepare and instruct the faithful without making their omission invalidating."
-/
def thesis_III_q66_a10 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  (∀ r : U,
    (S.ritusEssentialis r → S.estRitusEcclesiaeConveniens r) ∧
    (S.ritusSolemnitatis r →
      S.estRitusEcclesiaeConveniens r ∧
      S.ordoModalis.conveniens (S.ritusSolemnitatis r))) ∧
  ¬ S.omissioSolemnitatisInvalidat

/-!
@provenance st_id="III.q66.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["BaptismusFluminis", "BaptismusSanguinis", "BaptismusFlaminis", "Sacramentum", "ResTantum", "CharacterSacramentalis"]
@english_summary "Three kinds of Baptism—of Water, of Blood, and of the Spirit—are fittingly distinguished with respect to the inward effect (remission and grace), though only Baptism of Water is properly a sacrament and imprints the sacramental character."
-/
def thesis_III_q66_a11 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.estSacramentumProprie .baptismusFluminis ∧
  ¬ S.estSacramentumProprie .baptismusSanguinis ∧
  ¬ S.estSacramentumProprie .baptismusFlaminis ∧
  S.confertCharacterem .baptismusFluminis ∧
  ¬ S.confertCharacterem .baptismusSanguinis ∧
  ¬ S.confertCharacterem .baptismusFlaminis ∧
  ∀ b : SpeciesBaptismi, S.confertRemissionem b ∧ S.confertGratiarumEffectum b

/-!
@provenance st_id="III.q66.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["BaptismusSanguinis", "BaptismusFluminis", "BaptismusFlaminis", "Simpliciter", "SecundumQuid"]
@english_summary "Compared in terms of inward effect and likeness to Christ's Passion, the Baptism of Blood is the most excellent of the three, while Baptism of Water holds primacy as the sacrament itself."
-/
def thesis_III_q66_a12 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.praestantiorQuoadEffectum .baptismusSanguinis .baptismusFluminis ∧
  S.praestantiorQuoadEffectum .baptismusSanguinis .baptismusFlaminis ∧
  S.praestantiorQuoadSacramentum .baptismusFluminis .baptismusSanguinis ∧
  S.praestantiorQuoadSacramentum .baptismusFluminis .baptismusFlaminis

/-!
@provenance st_id="III.q67.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Diaconus", "OrdoSacramentalis", "Simpliciter", "SecundumQuid", "Necessitas"]
@english_summary "It does not belong to a deacon by ordinary office (simpliciter) to baptize solemnly, though he may lawfully administer Baptism in case of necessity or by commission of a higher minister."
-/
def thesis_III_q67_a1 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.ordoClerici .diaconus = some .diaconus ∧
  ¬ S.officiumBaptizandi.simpliciter .diaconus ∧
  S.officiumBaptizandi.secundumQuid .deNecessitateValiditatis .diaconus ∧
  ∀ m r : U,
    S.persona m →
    S.persona r →
    S.conditioMinistri m = .diaconus →
    S.habetIntentionemEcclesiae m →
    S.inNecessitate →
      S.validiterBaptizat m r ∧ S.liciteBaptizat m r

/-!
@provenance st_id="III.q67.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Presbyter", "Episcopus", "OrdoSacramentalis", "Simpliciter", "SecundumQuid"]
@english_summary "Baptizing belongs by ordinary office to priests (presbyters) since they are consecrated to celebrate the Eucharist; bishops share this power with higher governing authority over solemn administration (secundum quid)."
-/
def thesis_III_q67_a2 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.ordoClerici .presbyter = some .presbyter ∧
  S.ordoClerici .episcopus = some .episcopus ∧
  S.potestasEucharistiae .presbyter ∧
  S.officiumBaptizandi.simpliciter .presbyter ∧
  S.officiumBaptizandi.simpliciter .episcopus ∧
  S.officiumBaptizandi.secundumQuid .deSolemnitate .episcopus

/-!
@provenance st_id="III.q67.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Laicus", "CausaPrincipalis", "CausaInstrumentalis", "Intentio", "Necessitas"]
@english_summary "Because Christ is the principal Baptizer, a layman acting as an instrumental cause with the Church's intention can validly baptize, and may do so licitly in case of necessity."
-/
def thesis_III_q67_a3 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.causalitasChristi = .causaPrincipalis ∧
  ∀ m r : U,
    S.persona m →
    S.persona r →
    S.conditioMinistri m = .laicusVir →
    S.habetIntentionemEcclesiae m →
      S.causalitasMinistri m = .causaInstrumentalis ∧
      S.validiterBaptizat m r ∧
      (S.inNecessitate → S.liciteBaptizat m r) ∧
      (¬ S.inNecessitate → ¬ S.liciteBaptizat m r)

/-!
@provenance st_id="III.q67.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Mulier", "CausaPrincipalis", "CausaInstrumentalis", "Intentio", "Necessitas"]
@english_summary "Since the minister acts only instrumentally under Christ the chief Baptizer, a woman having the Church's intention can validly baptize, and may do so licitly in case of necessity."
-/
def thesis_III_q67_a4 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.causalitasChristi = .causaPrincipalis ∧
  ∀ m r : U,
    S.persona m →
    S.persona r →
    S.conditioMinistri m = .mulier →
    S.habetIntentionemEcclesiae m →
      S.causalitasMinistri m = .causaInstrumentalis ∧
      S.validiterBaptizat m r ∧
      (S.inNecessitate → S.liciteBaptizat m r) ∧
      (¬ S.inNecessitate → ¬ S.liciteBaptizat m r)

/-!
@provenance st_id="III.q67.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["NonBaptizatus", "CausaPrincipalis", "CausaInstrumentalis", "Intentio"]
@english_summary "Even an unbaptized person can validly confer Baptism when using the due matter and form with the intention of doing what the Church does, acting purely as an external instrument of Christ."
-/
def thesis_III_q67_a5 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  S.causalitasChristi = .causaPrincipalis ∧
  ∀ m r : U,
    S.persona m →
    S.persona r →
    S.conditioMinistri m = .nonBaptizatus →
    ¬ S.baptizatus m →
    S.habetIntentionemEcclesiae m →
      S.causalitasMinistri m = .causaInstrumentalis ∧
      S.validiterBaptizat m r

/-!
@provenance st_id="III.q67.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PluresMinistri", "Forma", "EgoTeBaptizo"]
@english_summary "Several ministers cannot simultaneously baptize the same person as co-ministers of one sacrament because the essential form signifies a single minister ('I baptize thee'); physical assistance by another does not invalidate a single minister's act."
-/
def thesis_III_q67_a6 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  ∀ r : U,
    S.persona r →
      (S.simulPluresMinistriEiusdem r → ¬ S.validumSimulPlures r) ∧
      S.validumAssistenteAlio r

/-!
@provenance st_id="III.q67.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Suscipiens", "Patrinus", "Simpliciter", "SecundumQuid", "Conveniens"]
@english_summary "Having a sponsor raise the baptized from the sacred font is not necessary for the validity of Baptism (simpliciter), yet it is fitting (conveniens) and required by ecclesiastical precept for spiritual education."
-/
def thesis_III_q67_a7 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  ¬ S.deNecessitateSuscipientis.simpliciter () ∧
  S.deNecessitateSuscipientis.secundumQuid .deNecessitatePraecepti () ∧
  S.ordoModalis.conveniens (∃ s r : U, S.suscipiens s r)

/-!
@provenance st_id="III.q67.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Suscipiens", "Obligatio", "Instructio", "Ius"]
@english_summary "A sponsor who raises a person from the sacred font undertakes a fiduciary obligation and duty (ius positivum) to ensure the baptized receives Christian instruction, especially where the parents fail to do so."
-/
def thesis_III_q67_a8 {U : Type} (S : SpecIII_Q66_Q67_DeBaptismoEtConfirmatione U) : Prop :=
  ∀ s r : U,
    S.suscipiens s r →
      S.obligatioSuscipientis s r ∧
      S.teneturAdInstructionem s r ∧
      (S.parentesNegliguntInstructionem r → S.teneturAdInstructionem s r) ∧
      S.iusOfficiiSuscipientis s r = .iusPositivum

end FormalSumma.BlindB.III_Q66_Q67_DeBaptismoEtConfirmatione
