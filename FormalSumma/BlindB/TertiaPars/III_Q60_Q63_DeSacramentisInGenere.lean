import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw

/-!
BlindB pure specification module for `III_Q60_Q63_DeSacramentisInGenere`.
Covers *Summa Theologiae* Tertia Pars, qq. 60–63 (24 articles, register `S4_SACRAMENTAL`).
-/

namespace FormalSumma.BlindB.III_Q60_Q63_DeSacramentisInGenere

open FormalSumma.Kernel

/-- Historical dispensations of salvation history relevant to sacramental necessity (`ST III, q. 61`). -/
inductive StatusDispensatio where
  | statusInnocentiae
  | postPeccatumAnteChristum
  | postAdventumChristi
  deriving DecidableEq, Repr

/-- The seven sacraments of the New Law (`ST III, q. 63, a. 6`). -/
inductive SeptemSacramenta where
  | baptismus
  | confirmatio
  | eucharistia
  | paenitentia
  | extremaUnctio
  | ordo
  | matrimonium
  deriving DecidableEq, Repr

/-- The threefold temporal signification of a sacrament (`ST III, q. 60, a. 3`). -/
inductive SignumAspectus where
  | rememorativumPassionis
  | demonstrativumGratiae
  | prognosticumGloria
  deriving DecidableEq, Repr

/-- Distinction between Christ's humanity as conjoined instrument and the sacraments as separated instruments (`ST III, q. 62, a. 5`). -/
inductive GenusInstrumenti where
  | coniunctumHumanitasChristi
  | separatumSacramentum
  deriving DecidableEq, Repr

/-- Subject loci within the soul distinguishing sanctifying grace from sacramental character (`ST III, q. 63, a. 4`). -/
inductive LocusSubiecti where
  | essentiaAnimae
  | intellectus
  | voluntas
  deriving DecidableEq, Repr

/-- Classification of alterations to a sacramental form according to preservation of essential sense (`ST III, q. 60, a. 8`). -/
inductive TypusMutationisFormae where
  | mutatSensumEssentialem
  | servatSensumEssentialem
  deriving DecidableEq, Repr

/-- Domain signature and kernel relations for *De sacramentis in genere* (`ST III, qq. 60–63`). -/
structure SpecIII_Q60_Q63_DeSacramentisInGenere (U : Type) where
  -- Core modal, causal, and analogical kernel structures
  ordoModalis                    : OrdoModalis
  ratioSacramenti                : Ratio
  modusPraedicationisSanctific   : AnalogiaEntis
  distinctioGratiaEtCharacter    : DistinctioReEtRatione U

  -- Sacramental entities, signs, matter, and form
  estSacramentumNovaeLegis       : U → Prop
  estSacramentumVeterisLegis     : U → Prop
  estSignum                      : U → Prop
  estSignumReiSacrae             : U → Prop
  significatQuatenusSanctificat  : U → Prop
  estSignumSensibile             : QualifiedPred U StatusViae
  requiritRemSensibilemDeterm    : U → Prop
  instituiturADeo                : U → Prop
  arbitriumHumanumSufficit       : U → Prop
  significatAspectu              : U → SignumAspectus → Prop
  habetVerbaSignificativa        : U → Prop
  determinatSignificationem      : U → Prop
  estMateriaSacramenti           : U → U → Prop
  estFormaSacramenti             : U → U → Prop
  habetVerbaDeterminata          : U → Prop
  mutatioFormaeValida            : TypusMutationisFormae → Prop
  estIllicitaSineEcclesia        : TypusMutationisFormae → Prop

  -- Necessity across salvation-history dispensations (`q. 61`)
  sacramentaNecessaria           : StatusDispensatio → Prop
  necessariaAdSalutemExRemed     : StatusDispensatio → Prop
  fidesInPassionemChristi        : StatusDispensatio → Prop
  statusAntePeccatumSineDefectu  : Prop
  signaSensibiliaProstatu        : QualifiedPred StatusDispensatio StatusDispensatio
  sacramentaNovaeLegisPerfectior : Prop
  sacramentaNovaeLegisPauciora   : Prop

  -- Causality of grace and instrumental power (`q. 62`)
  causatGratiam                  : U → ModusCausalitatisSacramentalis → Prop
  causatGratiamExOpereOperato    : U → Prop
  estCausaPrincipalisGratiae     : U → Prop
  estDeus                        : U → Prop
  gratiaSanctificans             : U → Prop
  gratiaVirtutumEtDonorum        : U → Prop
  gratiaSacramentalis            : U → Prop
  confertAuxiliumSpeciale        : U → Prop
  continetGratiamSicutVas        : U → Prop
  continetGratiamInstrumentaliter : U → Prop
  habetVirtutemInstrumentalem    : U → Prop
  estVirtusTransiens             : U → Prop
  estCausaSineQuaNonTantum       : U → Prop
  genusInstrumenti               : U → GenusInstrumenti
  derivaturVirtusA               : U → U → Prop
  estPassioChristi               : U → Prop
  causatModoPerSe                : U → CausalitasModus → Prop
  iustificatioPerFidemFuturam    : U → Prop

  -- Sacramental character (`q. 63`)
  imprimitCharacterem            : U → Prop
  estSacramentumSpeciei          : U → SeptemSacramenta → Prop
  deputatAdCultumDivinum         : U → Prop
  estPotentiaSpiritualis         : U → Prop
  estPotentiaInstrumentalis      : U → Prop
  estHabitusNaturalis            : U → Prop
  estCharacterChristi            : U → Prop
  participatSacerdotiumChristi   : U → Prop
  sacerdotiumChristiAeternum     : Prop
  subiectumCharacteris           : U → LocusSubiecti → Prop
  subiectumGratiae               : U → LocusSubiecti → Prop
  characterIndelebilis           : U → Prop
  deleturPerPeccatum             : U → Prop
  deleturPerMortem               : U → Prop

  -- Qualified predicate separating absolute vs. instrumental/analogical claims
  causaGratiaeQualificata        : QualifiedPred U ModusCausalitatisSacramentalis
  characterQualificatus          : QualifiedPred U LocusSubiecti

/--
@provenance st_id="III.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Signum", "AnalogiaAttributionis", "Sanctificatio", "Ratio"]
@english_summary "A sacrament is placed in the genus of sign by analogy of attribution to sanctification."
-/
def thesis_III_q60_a1 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  S.modusPraedicationisSanctific = AnalogiaEntis.analogiaAttributionis ∧
  ∀ x : U, S.estSacramentumNovaeLegis x →
    S.estSignum x ∧ S.estSignumReiSacrae x

/--
@provenance st_id="III.q60.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["SignumReiSacrae", "Sacramentum", "Sanctificatio"]
@english_summary "Not every sign of a sacred thing is a sacrament, but only a sign of a sacred thing insofar as it sanctifies men."
-/
def thesis_III_q60_a2 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  (∀ x : U, S.estSacramentumNovaeLegis x ↔
    (S.estSignumReiSacrae x ∧ S.significatQuatenusSanctificat x)) ∧
  (∃ y : U, S.estSignumReiSacrae y ∧ ¬ S.estSacramentumNovaeLegis y)

/--
@provenance st_id="III.q60.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["SignumRememorativum", "SignumDemonstrativum", "SignumPrognosticum", "PassioChristi", "Gratia"]
@english_summary "A sacrament signifies three things: the past Passion of Christ as cause, present grace as form, and future glory as end."
-/
def thesis_III_q60_a3 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ x : U, S.estSacramentumNovaeLegis x →
    S.significatAspectu x SignumAspectus.rememorativumPassionis ∧
    S.significatAspectu x SignumAspectus.demonstrativumGratiae ∧
    S.significatAspectu x SignumAspectus.prognosticumGloria

/--
@provenance st_id="III.q60.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["ResSensibilis", "Signum", "Simpliciter", "SecundumQuid"]
@english_summary "Because human cognition proceeds through sensible things, a sacrament properly speaking is always a sensible sign."
-/
def thesis_III_q60_a4 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ x : U, S.estSacramentumNovaeLegis x →
    S.estSignumSensibile.simpliciter x ∧
    (∃ s : StatusViae, s = StatusViae.inVia ∧ S.estSignumSensibile.secundumQuid s x)

/--
@provenance st_id="III.q60.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["DeterminataResSensibilis", "InstitutioDivina", "Sacramentum"]
@english_summary "Determinate sensible things determined by divine institution, not human choice, are required for a sacrament."
-/
def thesis_III_q60_a5 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ x : U, S.estSacramentumNovaeLegis x →
    S.requiritRemSensibilemDeterm x ∧
    S.instituiturADeo x ∧
    ¬ S.arbitriumHumanumSufficit x

/--
@provenance st_id="III.q60.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Verba", "Significatio", "Determinatio", "Sacramentum"]
@english_summary "Words are required in the sacraments to specify and complete the signification of the sensible things."
-/
def thesis_III_q60_a6 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ x : U, S.estSacramentumNovaeLegis x →
    S.habetVerbaSignificativa x ∧ S.determinatSignificationem x

/--
@provenance st_id="III.q60.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["FormaSacramenti", "MateriaSacramenti", "DeterminataVerba", "InstitutioDivina"]
@english_summary "As words serve as the form and sensible things as the matter, determinate words instituted by God are required in the sacraments."
-/
def thesis_III_q60_a7 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ x : U, S.estSacramentumNovaeLegis x →
    S.habetVerbaDeterminata x ∧
    S.instituiturADeo x ∧
    (∃ m f : U, S.estMateriaSacramenti x m ∧ S.estFormaSacramenti x f)

/--
@provenance st_id="III.q60.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["SensusFormae", "VerbaSacramentorum", "Additio", "Subtractio"]
@english_summary "Any addition or subtraction that corrupts the essential sense of the sacramental form destroys validity, whereas one preserving the sense leaves the sacrament valid."
-/
def thesis_III_q60_a8 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ¬ S.mutatioFormaeValida TypusMutationisFormae.mutatSensumEssentialem ∧
  S.mutatioFormaeValida TypusMutationisFormae.servatSensumEssentialem ∧
  S.estIllicitaSineEcclesia TypusMutationisFormae.servatSensumEssentialem

/--
@provenance st_id="III.q61.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["NecessariumExSuppositione", "NecessariumAbsolute", "SalusHumana", "Sacramentum"]
@english_summary "Sacraments are necessary for human salvation by necessity of remedy and fittingness, not by absolute necessity limiting divine power."
-/
def thesis_III_q61_a1 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  S.sacramentaNecessaria StatusDispensatio.postAdventumChristi ∧
  S.ordoModalis.necessariumExSuppositione (S.necessariaAdSalutemExRemed StatusDispensatio.postAdventumChristi) ∧
  ¬ S.ordoModalis.necessariumAbsolute (S.necessariaAdSalutemExRemed StatusDispensatio.postAdventumChristi)

/--
@provenance st_id="III.q61.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["StatusInnocentiae", "AntePeccatum", "Sacramentum"]
@english_summary "Before sin, in the state of innocence, sacraments were not necessary because neither soul nor body suffered defect or disorder."
-/
def thesis_III_q61_a2 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  S.statusAntePeccatumSineDefectu →
    ¬ S.sacramentaNecessaria StatusDispensatio.statusInnocentiae ∧
    ¬ S.necessariaAdSalutemExRemed StatusDispensatio.statusInnocentiae

/--
@provenance st_id="III.q61.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PostPeccatum", "AnteChristum", "Fides", "SecundumQuid"]
@english_summary "After sin and before Christ, visible sacraments were necessary as professions of faith in Christ's future Passion, with particular rites relative to their dispensation."
-/
def thesis_III_q61_a3 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  S.sacramentaNecessaria StatusDispensatio.postPeccatumAnteChristum ∧
  S.fidesInPassionemChristi StatusDispensatio.postPeccatumAnteChristum ∧
  S.signaSensibiliaProstatu.secundumQuid
    StatusDispensatio.postPeccatumAnteChristum
    StatusDispensatio.postPeccatumAnteChristum

/--
@provenance st_id="III.q61.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PostAdventumChristi", "SacramentaNovaeLegis", "Fides"]
@english_summary "After Christ's coming, sacraments remain necessary as more perfect, fewer, and more efficacious signs of faith in His accomplished Passion."
-/
def thesis_III_q61_a4 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  S.sacramentaNecessaria StatusDispensatio.postAdventumChristi ∧
  S.fidesInPassionemChristi StatusDispensatio.postAdventumChristi ∧
  S.sacramentaNovaeLegisPerfectior ∧
  S.sacramentaNovaeLegisPauciora

/--
@provenance st_id="III.q62.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CausaPrincipalis", "CausaInstrumentalis", "Gratia", "SacramentaNovaeLegis"]
@english_summary "The sacraments of the New Law truly cause grace as instrumental causes, while God alone is the principal cause of grace."
-/
def thesis_III_q62_a1 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  (∀ x : U, S.estSacramentumNovaeLegis x →
    S.causatGratiam x ModusCausalitatisSacramentalis.causaInstrumentalis ∧
    ¬ S.causatGratiam x ModusCausalitatisSacramentalis.causaPrincipalis ∧
    ¬ S.causaGratiaeQualificata.simpliciter x ∧
    S.causaGratiaeQualificata.secundumQuid ModusCausalitatisSacramentalis.causaInstrumentalis x) ∧
  (∀ g : U, S.estCausaPrincipalisGratiae g → S.estDeus g)

/--
@provenance st_id="III.q62.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["GratiaSacramentalis", "GratiaVirtutumEtDonorum", "AuxiliumDivinum", "Essentia"]
@english_summary "Sacramental grace adds over and above the grace of the virtues and gifts a special divine assistance ordered to the specific end of each sacrament."
-/
def thesis_III_q62_a2 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ x : U, S.gratiaSacramentalis x →
    S.gratiaSanctificans x ∧
    S.gratiaVirtutumEtDonorum x ∧
    S.confertAuxiliumSpeciale x

/--
@provenance st_id="III.q62.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["ContinentiaGratiae", "VirtusInstrumentalis", "Sacramentum"]
@english_summary "The sacraments contain grace not as a vessel holding a substance formally, but instrumentally as a power ordered to causing grace."
-/
def thesis_III_q62_a3 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ x : U, S.estSacramentumNovaeLegis x →
    S.continetGratiamInstrumentaliter x ∧
    ¬ S.continetGratiamSicutVas x

/--
@provenance st_id="III.q62.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["VirtusInstrumentalis", "VirtusTransiens", "CausaInstrumentalis", "Gratia"]
@english_summary "There resides in the sacraments a real, transient spiritual instrumental power to cause grace, rather than mere occasionalist concomitance."
-/
def thesis_III_q62_a4 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ x : U, S.estSacramentumNovaeLegis x →
    S.habetVirtutemInstrumentalem x ∧
    S.estVirtusTransiens x ∧
    ¬ S.estCausaSineQuaNonTantum x

/--
@provenance st_id="III.q62.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PassioChristi", "InstrumentumConiunctum", "InstrumentumSeparatum", "VirtusInstrumentalis"]
@english_summary "The sacraments as separated instruments derive their grace-causing power from Christ's Passion through Christ's humanity as conjoined instrument."
-/
def thesis_III_q62_a5 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ x : U, S.estSacramentumNovaeLegis x →
    S.genusInstrumenti x = GenusInstrumenti.separatumSacramentum ∧
    ∃ c p : U,
      S.genusInstrumenti c = GenusInstrumenti.coniunctumHumanitasChristi ∧
      S.estPassioChristi p ∧
      S.derivaturVirtusA x c ∧
      S.derivaturVirtusA c p

/--
@provenance st_id="III.q62.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["SacramentaVeterisLegis", "ExOpereOperato", "Fides", "PassioChristi"]
@english_summary "The sacraments of the Old Law did not cause sanctifying grace ex opere operato; justification occurred through faith in Christ's future Passion."
-/
def thesis_III_q62_a6 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ x : U, S.estSacramentumVeterisLegis x →
    ¬ S.causatGratiamExOpereOperato x ∧
    ¬ S.causatModoPerSe x CausalitasModus.perSe ∧
    S.iustificatioPerFidemFuturam x

/--
@provenance st_id="III.q63.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterSacramentalis", "CultusDivinus", "Sacramentum"]
@english_summary "Sacraments deputing the faithful to divine worship according to the rite of Christian life imprint a spiritual character on the soul."
-/
def thesis_III_q63_a1 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ x : U, (S.estSacramentumNovaeLegis x ∧ S.deputatAdCultumDivinum x) →
    S.imprimitCharacterem x

/--
@provenance st_id="III.q63.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PotentiaSpiritualis", "PotentiaInstrumentalis", "CharacterSacramentalis", "Habitus"]
@english_summary "A sacramental character is a spiritual instrumental power ordained to divine worship, distinct from a natural habit or sanctifying grace."
-/
def thesis_III_q63_a2 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ x : U, S.imprimitCharacterem x →
    S.estPotentiaSpiritualis x ∧
    S.estPotentiaInstrumentalis x ∧
    ¬ S.estHabitusNaturalis x

/--
@provenance st_id="III.q63.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterChristi", "SacerdotiumChristi", "Participatio", "CharacterSacramentalis"]
@english_summary "The sacramental character is the character of Christ, configuring the faithful to His eternal priesthood by instrumental participation."
-/
def thesis_III_q63_a3 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ x : U, S.imprimitCharacterem x →
    S.estCharacterChristi x ∧ S.participatSacerdotiumChristi x

/--
@provenance st_id="III.q63.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["SubiectumCharacteris", "Intellectus", "EssentiaAnimae", "Gratia"]
@english_summary "The sacramental character resides in the intellective power of the soul rather than directly in the essence of the soul where sanctifying grace is subjected."
-/
def thesis_III_q63_a4 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ x : U, S.imprimitCharacterem x →
    S.subiectumCharacteris x LocusSubiecti.intellectus ∧
    ¬ S.subiectumCharacteris x LocusSubiecti.essentiaAnimae ∧
    S.subiectumGratiae x LocusSubiecti.essentiaAnimae ∧
    ¬ S.characterQualificatus.simpliciter x ∧
    S.characterQualificatus.secundumQuid LocusSubiecti.intellectus x

/--
@provenance st_id="III.q63.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["CharacterIndelebilis", "SacerdotiumChristi", "Peccatum", "Mors"]
@english_summary "Because it shares in Christ's eternal priesthood, the sacramental character inheres indelibly in the soul and is erased neither by sin nor by death."
-/
def thesis_III_q63_a5 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  S.sacerdotiumChristiAeternum →
    ∀ x : U, S.imprimitCharacterem x →
      S.characterIndelebilis x ∧
      ¬ S.deleturPerPeccatum x ∧
      ¬ S.deleturPerMortem x

/--
@provenance st_id="III.q63.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Baptismus", "Confirmatio", "Ordo", "CharacterSacramentalis"]
@english_summary "Not every sacrament imprints a character; only Baptism, Confirmation, and Orders imprint a character."
-/
def thesis_III_q63_a6 {U : Type} (S : SpecIII_Q60_Q63_DeSacramentisInGenere U) : Prop :=
  ∀ x : U, S.estSacramentumNovaeLegis x →
    (S.imprimitCharacterem x ↔
      (S.estSacramentumSpeciei x SeptemSacramenta.baptismus ∨
       S.estSacramentumSpeciei x SeptemSacramenta.confirmatio ∨
       S.estSacramentumSpeciei x SeptemSacramenta.ordo))

end FormalSumma.BlindB.III_Q60_Q63_DeSacramentisInGenere
