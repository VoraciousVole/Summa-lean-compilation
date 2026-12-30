import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments

/-!
BlindA formal specification module for Summa Theologiae, Tertia Pars, qq. 60-63:
De Sacramentis in Genere (24 articles, register S4_SACRAMENTAL, authorship AUTHENTIC_ST).
Pure specification-only module: defines doctrinal types, a Spec structure over universe U,
and 24 formal thesis propositions mirroring each article's respondeo and key distinctions.
-/

namespace FormalSumma.BlindA.III_Q60_Q63_DeSacramentisInGenere

open FormalSumma.Kernel

/-- Historical economies of salvation relevant to sacramental necessity (`ST III, q. 61`). -/
inductive StatusHistoriaeSalutis where
  | antePeccatum
  | postPeccatumAnteChristum
  | postAdventumChristi
  deriving DecidableEq, Repr

/-- The seven sacraments of the New Law (`ST III, q. 63, a. 6`). -/
inductive SpeciesSacramentiNovaeLegis where
  | baptismus
  | confirmatio
  | eucharistia
  | paenitentia
  | extremaUnctio
  | ordo
  | matrimonium
  deriving DecidableEq, Repr

/-- Threefold temporal signification of a sacrament (`ST III, q. 60, a. 3`). -/
inductive RespectusSignificationis where
  | rememorativumPassionis
  | demonstrativumGratiae
  | prognosticumGloria
  deriving DecidableEq, Repr

/-- Effect of altering sacramental words on the due sense (`ST III, q. 60, a. 8`). -/
inductive EffectusVariationisVerborum where
  | corrumpitSensumDebitum
  | servatSensumDebitum
  deriving DecidableEq, Repr

/-- Modes in which grace is said to be contained in a sacrament (`ST III, q. 62, a. 3`). -/
inductive ModusContinendiGratiam where
  | tanquamInSigno
  | tanquamInCausaInstrumentali
  | tanquamInVaseLocaliter
  deriving DecidableEq, Repr

/-- Metaphysical classification of the sacramental character (`ST III, q. 63, a. 2`). -/
inductive GenusCharacteris where
  | potentiaSpiritualisInstrumentalis
  | habitus
  | passio
  | figuraCorporea
  deriving DecidableEq, Repr

/-- Candidate subjects of inherence for the sacramental character (`ST III, q. 63, a. 4`). -/
inductive SubiectumCharacteris where
  | essentiaAnimae
  | potentiaIntellectiva
  | potentiaSensitiva
  | corpus
  deriving DecidableEq, Repr

/-- Distinction respect for `III.q60.a4` (sensible sign vs. signified spiritual reality). -/
inductive RespectusSensibilitatis where
  | signumSensibilePerSe
  | resSpiritualisSignificata
  deriving DecidableEq, Repr

/-- Distinction respect for `III.q61.a3` (pre-Christ sacraments: protestation of faith vs. intrinsic grace). -/
inductive RespectusSacramentiAnteChristum where
  | protestatioFideiInChristumVenturum
  | causaGratiaeExOpereOperato
  deriving DecidableEq, Repr

/-- Distinction respect for `III.q62.a1` (principal vs. instrumental causality of grace). -/
inductive RespectusCausalitatisGratiae where
  | causaPrincipalis
  | causaInstrumentalis
  deriving DecidableEq, Repr

/-- Distinction respect for `III.q63.a1` (character as liturgical seal distinct from sanctifying grace). -/
inductive RespectusCharacteris where
  | deputatioAdCultumDivinum
  | gratiaSanctificans
  | figuraCorporea
  deriving DecidableEq, Repr

/-- Distinction respect for `III.q63.a3` (participation in Christ's priesthood vs. fullness of Headship). -/
inductive RespectusSacerdotiiChristi where
  | participatioSacerdotiiChristi
  | plenitudoCapitis
  deriving DecidableEq, Repr

/-- Specification signature for `ST III, qq. 60-63` over domain `U`. -/
structure SpecIII_Q60_Q63_DeSacramentisInGenere (U : Type) where
  ordoModalis               : OrdoModalis
  ontologia                 : OntologiaPrima U
  deus                      : U
  christus                  : U
  passioChristi             : U
  homo                      : U → Prop
  estSacramentum            : U → Prop
  estSacramentumNovaeLegis  : U → Prop
  estSacramentumVeterisLegis : U → Prop
  speciesSacramenti         : U → SpeciesSacramentiNovaeLegis
  estSignum                 : U → Prop
  estSignumReiSacrae        : U → Prop
  modusDenominationisSigni  : AnalogiaEntis
  sanctificatHominem        : U → Prop
  significat                : U → U → Prop
  significatTripliciter     : U → RespectusSignificationis → Prop
  estResSensibilis          : U → Prop
  sensibilitasQualificata   : QualifiedPred U RespectusSensibilitatis
  modoHumanoPerSensibilia   : U → Prop
  estResDeterminata         : U → Prop
  exInstitutioneDivina      : U → Prop
  habetVerba                : U → Prop
  verbaSuntUtForma          : U → Prop
  verbaDeterminata          : U → Prop
  estValidum                : U → Prop
  variatioVerborum          : U → EffectusVariationisVerborum → Prop
  estPeccatumVariationis    : U → Prop
  adSalutemNecessarium      : StatusHistoriaeSalutis → Prop
  remediumContraPeccatum    : StatusHistoriaeSalutis → Prop
  confertGratiamExOpere     : StatusHistoriaeSalutis → Prop
  necessitasAnteChristum    : QualifiedPred U RespectusSacramentiAnteChristum
  fidesInChristumVenturum   : U → Prop
  fidesInChristumPassum     : U → Prop
  modusCausandiGratiam      : U → ModusCausalitatisSacramentalis → Prop
  causalitasQualificata     : QualifiedPred U RespectusCausalitatisGratiae
  causatGratiam             : U → Prop
  causaGratiaeExFide        : U → Prop
  gratiaVirtutumEtDonorum   : U → Prop
  auxiliumDivinumSpeciale   : U → Prop
  gratiaSacramentalis       : U → Prop
  additSuperVirtutes        : U → U → Prop
  continetGratiam           : U → ModusContinendiGratiam → Prop
  habetVirtutemInstrument   : U → Prop
  virtusEstFluensIncompleta : U → Prop
  causaSineQuaNonTantum     : U → Prop
  derivaturAPassioneChristi : U → Prop
  instrumentumConiunctum    : U → Prop
  instrumentumSeparatum     : U → Prop
  imprimitCharacterem       : U → Prop
  characterQualificatus     : QualifiedPred U RespectusCharacteris
  estCharacter              : U → Prop
  genusCharacteris          : U → GenusCharacteris
  estCharacterChristi       : U → Prop
  sacerdotiumQualificatum   : QualifiedPred U RespectusSacerdotiiChristi
  subiectumCharacteris      : U → SubiectumCharacteris
  permanetCharacter         : U → StatusViae → Prop
  deputatAdCultumDivinum    : U → Prop
  estAmissibilisPerPeccatum : U → Prop

/--
@provenance st_id="III.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Signum", "AnalogiaEntis", "Ratio", "Sanctificatio"]
@english_summary "A sacrament belongs to the genus of sign, denominated analogically from its ordination to human sanctification."
-/
def thesis_III_q60_a1 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  (∀ s, S.estSacramentum s → S.estSignum s ∧ S.estSignumReiSacrae s) ∧
  S.modusDenominationisSigni = AnalogiaEntis.analogiaAttributionis

/--
@provenance st_id="III.q60.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Signum", "ResSacra", "Sanctificatio", "Ratio"]
@english_summary "Not every sign of a sacred thing is a sacrament; properly, a sacrament is a sign of a sacred thing insofar as it sanctifies men."
-/
def thesis_III_q60_a2 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  (∀ s, S.estSacramentum s ↔ (S.estSignumReiSacrae s ∧ S.sanctificatHominem s)) ∧
  (∃ r, S.estSignumReiSacrae r ∧ ¬ S.sanctificatHominem r ∧ ¬ S.estSacramentum r)

/--
@provenance st_id="III.q60.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Signum", "PassioChristi", "Gratia", "Gloria"]
@english_summary "A sacrament is not a sign of one thing only, but signifies a threefold ordered reality: Christ's Passion (rememorative), grace (demonstrative), and eternal glory (prognostic)."
-/
def thesis_III_q60_a3 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ s, S.estSacramentum s →
    S.significatTripliciter s RespectusSignificationis.rememorativumPassionis ∧
    S.significatTripliciter s RespectusSignificationis.demonstrativumGratiae ∧
    S.significatTripliciter s RespectusSignificationis.prognosticumGloria

/--
@provenance st_id="III.q60.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "ResSensibilis", "Natura", "Conveniens", "SecundumQuid"]
@english_summary "A sacrament is always a sensible thing because divine wisdom provides for man according to his connatural mode of rising from sensible to intelligible realities; non-sensible spiritual realities are distinguished as signified rather than as the sensible sign simpliciter."
-/
def thesis_III_q60_a4 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  (∀ s, S.estSacramentum s →
    S.estResSensibilis s ∧ S.modoHumanoPerSensibilia s ∧
    S.sensibilitasQualificata.simpliciter s) ∧
  (∀ x, ¬ S.estResSensibilis x →
    ¬ S.sensibilitasQualificata.simpliciter x ∧
    (S.estSignumReiSacrae x →
      S.sensibilitasQualificata.secundumQuid RespectusSensibilitatis.resSpiritualisSignificata x))

/--
@provenance st_id="III.q60.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "ResSensibilis", "Determinata", "InstitutioDivina"]
@english_summary "Determinate sensible things are required for a sacrament because the choice of material signs for divine worship and human sanctification belongs to divine institution, not human will."
-/
def thesis_III_q60_a5 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ s, S.estSacramentum s →
    S.estResSensibilis s ∧ S.estResDeterminata s ∧ S.exInstitutioneDivina s

/--
@provenance st_id="III.q60.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Verba", "Significatio", "Forma", "Materia"]
@english_summary "Words are required for sacramental signification because sensible elements are indeterminate in signification and are determined by words after the manner of form determining matter."
-/
def thesis_III_q60_a6 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ s, S.estSacramentumNovaeLegis s →
    (S.estValidum s → S.estResSensibilis s ∧ S.habetVerba s) ∧
    S.verbaSuntUtForma s

/--
@provenance st_id="III.q60.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Verba", "Determinata", "Forma", "InstitutioDivina"]
@english_summary "Determinate words instituted by God are required in the sacraments, because words act as form giving species and determinate signification to the sacrament."
-/
def thesis_III_q60_a7 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ s, S.estSacramentumNovaeLegis s →
    S.verbaSuntUtForma s ∧ S.verbaDeterminata s ∧ S.exInstitutioneDivina s

/--
@provenance st_id="III.q60.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Verba", "Sensus", "Validitas", "Peccatum"]
@english_summary "Any addition, subtraction, or corruption that destroys the due sense of the sacramental words invalidates the sacrament; accidental variations preserving the due sense do not destroy validity, though illicit alterations are sinful."
-/
def thesis_III_q60_a8 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  (∀ s, S.estSacramentumNovaeLegis s →
    S.variatioVerborum s EffectusVariationisVerborum.corrumpitSensumDebitum →
      ¬ S.estValidum s) ∧
  (∀ s, S.estSacramentumNovaeLegis s →
    S.variatioVerborum s EffectusVariationisVerborum.servatSensumDebitum →
      S.estValidum s)

/--
@provenance st_id="III.q61.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Salus", "NecessariumExSuppositione", "Conveniens", "Natura"]
@english_summary "Sacraments are necessary for man's salvation by suppositional necessity and fittingness—not absolute necessity restricting God—on account of human nature, sin's corporeal wound, and the ordering of bodily actions to true worship."
-/
def thesis_III_q61_a1 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  S.ordoModalis.necessariumExSuppositione
    (S.adSalutemNecessarium StatusHistoriaeSalutis.postAdventumChristi) ∧
  S.ordoModalis.conveniens
    (S.adSalutemNecessarium StatusHistoriaeSalutis.postAdventumChristi) ∧
  ¬ S.ordoModalis.necessariumAbsolute
    (S.adSalutemNecessarium StatusHistoriaeSalutis.postAdventumChristi)

/--
@provenance st_id="III.q61.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "StatusInnocentiae", "Peccatum", "Necessitas"]
@english_summary "Before sin, in the state of innocence, sacraments were not necessary to man either for spiritual perfection or as a remedy against sin."
-/
def thesis_III_q61_a2 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ¬ S.adSalutemNecessarium StatusHistoriaeSalutis.antePeccatum ∧
  ¬ S.remediumContraPeccatum StatusHistoriaeSalutis.antePeccatum

/--
@provenance st_id="III.q61.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "PostPeccatum", "Fides", "SecundumQuid", "Salus"]
@english_summary "After sin and before Christ, sacraments were necessary for salvation as sensible protestations of faith in Christ to come, while distinguished as not conferring grace by their own power simpliciter."
-/
def thesis_III_q61_a3 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  S.adSalutemNecessarium StatusHistoriaeSalutis.postPeccatumAnteChristum ∧
  S.remediumContraPeccatum StatusHistoriaeSalutis.postPeccatumAnteChristum ∧
  ¬ S.confertGratiamExOpere StatusHistoriaeSalutis.postPeccatumAnteChristum ∧
  (∀ s, S.estSacramentumVeterisLegis s →
    S.fidesInChristumVenturum s ∧
    S.necessitasAnteChristum.secundumQuid
      RespectusSacramentiAnteChristum.protestatioFideiInChristumVenturum s ∧
    ¬ S.necessitasAnteChristum.simpliciter s)

/--
@provenance st_id="III.q61.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "AdventusChristi", "Fides", "Gratia", "NovaeLegis"]
@english_summary "After Christ's coming, sacraments remain necessary for salvation, now protesting faith in Christ's accomplished Passion and efficaciously conferring grace rather than merely prefiguring it."
-/
def thesis_III_q61_a4 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  S.adSalutemNecessarium StatusHistoriaeSalutis.postAdventumChristi ∧
  S.confertGratiamExOpere StatusHistoriaeSalutis.postAdventumChristi ∧
  (∀ s, S.estSacramentumNovaeLegis s → S.fidesInChristumPassum s)

/--
@provenance st_id="III.q62.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "CausaPrincipalis", "CausaInstrumentalis", "Gratia", "SecundumQuid"]
@english_summary "The sacraments of the New Law truly cause grace, not as principal efficient cause (which belongs to God alone), but as instrumental efficient causes moved by God."
-/
def thesis_III_q62_a1 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  (∀ s, S.estSacramentumNovaeLegis s →
    S.causatGratiam s ∧
    ¬ S.modusCausandiGratiam s ModusCausalitatisSacramentalis.causaPrincipalis ∧
    S.modusCausandiGratiam s ModusCausalitatisSacramentalis.causaInstrumentalis ∧
    ¬ S.causalitasQualificata.simpliciter s ∧
    S.causalitasQualificata.secundumQuid RespectusCausalitatisGratiae.causaInstrumentalis s) ∧
  S.modusCausandiGratiam S.deus ModusCausalitatisSacramentalis.causaPrincipalis

/--
@provenance st_id="III.q62.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Gratia", "Virtus", "Dona", "AuxiliumDivinum", "Essentia"]
@english_summary "Sacramental grace adds to the grace of the virtues and gifts a special divine help ordained to achieving the particular end of each sacrament."
-/
def thesis_III_q62_a2 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ s, S.estSacramentumNovaeLegis s →
    S.gratiaSacramentalis s ∧ S.auxiliumDivinumSpeciale s ∧
    (∀ g, S.gratiaVirtutumEtDonorum g → S.additSuperVirtutes s g)

/--
@provenance st_id="III.q62.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Signum", "CausaInstrumentalis"]
@english_summary "The sacraments of the New Law contain grace in two ways: significatively as in a sign, and virtually as in an instrumental cause—not locally as liquid in a vessel."
-/
def thesis_III_q62_a3 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ s, S.estSacramentumNovaeLegis s →
    S.continetGratiam s ModusContinendiGratiam.tanquamInSigno ∧
    S.continetGratiam s ModusContinendiGratiam.tanquamInCausaInstrumentali ∧
    ¬ S.continetGratiam s ModusContinendiGratiam.tanquamInVaseLocaliter

/--
@provenance st_id="III.q62.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Virtus", "CausaInstrumentalis", "Gratia", "PotentiaActiva"]
@english_summary "There is truly in the sacraments a fluent and incomplete instrumental power to cause grace, rejecting the view that they operate merely as an occasion or pact (causa sine qua non)."
-/
def thesis_III_q62_a4 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ s, S.estSacramentumNovaeLegis s →
    S.habetVirtutemInstrument s ∧
    S.virtusEstFluensIncompleta s ∧
    ¬ S.causaSineQuaNonTantum s

/--
@provenance st_id="III.q62.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "PassioChristi", "Virtus", "CausaInstrumentalis", "CausaEfficiens"]
@english_summary "The sacraments of the New Law derive their grace-causing instrumental power from Christ's Passion, Christ's humanity serving as the conjoined instrument and the sacraments as separated instruments of His divinity."
-/
def thesis_III_q62_a5 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  S.instrumentumConiunctum S.christus ∧
  (∀ s, S.estSacramentumNovaeLegis s →
    S.instrumentumSeparatum s ∧
    S.derivaturAPassioneChristi s ∧
    S.habetVirtutemInstrument s)

/--
@provenance st_id="III.q62.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "VeterisLegis", "Gratia", "Fides", "CausaInstrumentalis"]
@english_summary "The sacraments of the Old Law did not cause sanctifying grace by their own instrumental power; grace was conferred solely through faith in Christ's future Passion."
-/
def thesis_III_q62_a6 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ s, S.estSacramentumVeterisLegis s →
    ¬ S.causatGratiam s ∧
    ¬ S.habetVirtutemInstrument s ∧
    S.causaGratiaeExFide s

/--
@provenance st_id="III.q63.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Sacramentum", "CultusDivinus", "SecundumQuid"]
@english_summary "Certain sacraments of the New Law imprint a spiritual character on the soul, deputing the faithful to divine worship; this character is distinguished from sanctifying grace and from any corporeal figure."
-/
def thesis_III_q63_a1 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∃ s, S.estSacramentumNovaeLegis s ∧
    S.imprimitCharacterem s ∧
    S.deputatAdCultumDivinum s ∧
    S.characterQualificatus.secundumQuid RespectusCharacteris.deputatioAdCultumDivinum s ∧
    ¬ S.characterQualificatus.simpliciter s

/--
@provenance st_id="III.q63.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "PotentiaActiva", "PotentiaPassiva", "CultusDivinus", "Habitus"]
@english_summary "The sacramental character is properly an instrumental spiritual power ordered to actions pertaining to divine worship, rather than a habit, passion, or corporeal figure."
-/
def thesis_III_q63_a2 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ c, S.estCharacter c →
    S.genusCharacteris c = GenusCharacteris.potentiaSpiritualisInstrumentalis ∧
    S.genusCharacteris c ≠ GenusCharacteris.habitus ∧
    S.genusCharacteris c ≠ GenusCharacteris.passio ∧
    S.genusCharacteris c ≠ GenusCharacteris.figuraCorporea

/--
@provenance st_id="III.q63.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Participatio", "SacerdotiumChristi", "SecundumQuid"]
@english_summary "The sacramental character is properly the character of Christ, configuring the faithful to His priesthood by participation rather than by the fullness of Christ's headship simpliciter."
-/
def thesis_III_q63_a3 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ c, S.estCharacter c →
    S.estCharacterChristi c ∧
    S.sacerdotiumQualificatum.secundumQuid
      RespectusSacerdotiiChristi.participatioSacerdotiiChristi c ∧
    ¬ S.sacerdotiumQualificatum.simpliciter c

/--
@provenance st_id="III.q63.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Intellectus", "Potentia", "Subiectum", "Essentia"]
@english_summary "The sacramental character resides as in a subject in the intellective power of the soul, not directly in the soul's essence, the sensitive powers, or the body."
-/
def thesis_III_q63_a4 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ c, S.estCharacter c →
    S.subiectumCharacteris c = SubiectumCharacteris.potentiaIntellectiva ∧
    S.subiectumCharacteris c ≠ SubiectumCharacteris.essentiaAnimae ∧
    S.subiectumCharacteris c ≠ SubiectumCharacteris.potentiaSensitiva ∧
    S.subiectumCharacteris c ≠ SubiectumCharacteris.corpus

/--
@provenance st_id="III.q63.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Indelebilis", "SacerdotiumChristi", "Peccatum", "StatusViae"]
@english_summary "The sacramental character inheres indelibly and cannot be blotted out from the soul by sin or death, remaining in this life, in the blessed, and in the damned."
-/
def thesis_III_q63_a5 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ c, S.estCharacter c →
    ¬ S.estAmissibilisPerPeccatum c ∧
    S.permanetCharacter c StatusViae.inVia ∧
    S.permanetCharacter c StatusViae.comprehensorBeatus ∧
    S.permanetCharacter c StatusViae.damnatus

/--
@provenance st_id="III.q63.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "Baptismus", "Confirmatio", "Ordo", "Sacramentum"]
@english_summary "Not every sacrament of the New Law imprints a character; only Baptism, Confirmation, and Holy Orders depute the faithful to divine worship by an indelible character."
-/
def thesis_III_q63_a6 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ s, S.estSacramentumNovaeLegis s →
    (S.imprimitCharacterem s ↔
      (S.speciesSacramenti s = SpeciesSacramentiNovaeLegis.baptismus ∨
       S.speciesSacramenti s = SpeciesSacramentiNovaeLegis.confirmatio ∨
       S.speciesSacramenti s = SpeciesSacramentiNovaeLegis.ordo))

end FormalSumma.BlindA.III_Q60_Q63_DeSacramentisInGenere
