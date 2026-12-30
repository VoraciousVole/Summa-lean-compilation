import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity

/-!
@provenance st_id="III.q1.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Conveniens", "Esse", "Beatitudo", "Iustitia", "Gratia", "Ratio", "CausaEfficiens", "Motus", "Essentia", "FormaSubstantialis", "Accidens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Suppositum", "Substantia", "Hypostasis", "PersonaDivina", "Virtus"]
@english_summary "BlindA pure specification for Summa Theologiae Tertia Pars, qq. 1-3 (De Incarnatione: fittingness, mode of union, and the assuming Divine Person; 26 articles, 3 non-bijective Disputatio maps)."
-/
namespace FormalSumma.BlindA.III_Q01_Q03_DeIncarnatione

open FormalSumma.Kernel

/-- Response classification used to encode non-bijective Disputatio mappings explicitly. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Explicit link from an objection index to either a numbered reply or direct treatment in the respondeo. -/
structure NexusDisputatio where
  obiectio  : Nat
  responsio : Option Nat
  modus     : ModusResponsionis
  deriving DecidableEq, Repr

/-- Temporal stage of sacred history relevant to the timing of the Incarnation (ST III, q. 1, aa. 5-6). -/
inductive AetasMundi where
  | principiumMundi
  | statusLegisNaturae
  | statusLegisScriptae
  | plenitudoTemporis
  | finisMundi
  deriving DecidableEq, Repr

/-- Kind of grace distinguished in Christological union (ST III, q. 2, aa. 10, 12). -/
inductive GenusGratiae where
  | gratiaUnionis
  | gratiaHabitualis
  deriving DecidableEq, Repr

/-- Aspect under which the divine essence may be considered when abstracting personality (ST III, q. 3, a. 3). -/
inductive ModusAbstractionis where
  | abstractioIntellectus
  | separatioRealis
  deriving DecidableEq, Repr

/-- Core domain specification for ST III, qq. 1-3 (De Incarnatione), parameterized by an ontology universe `U`. -/
structure SpecIII_Q01_Q03_DeIncarnatione (U : Type) where
  ontologia                     : OntologiaPrima U
  modalis                       : OrdoModalis
  trinitas                      : SystemaTrinitarium U
  /-- Distinguished entities for divine nature, human nature, soul, body, and the Christic suppositum. -/
  naturaDivina                  : Natura U
  naturaHumana                  : Natura U
  animaChristi                  : U
  corpusChristi                 : U
  suppositumChristi             : Suppositum U
  personaVerbi                  : U
  essePersonaleChristi          : Esse U
  essentiaUnicaDivina           : Essentia U
  /-- Key conceptual `Ratio` tokens for Scholastic distinctions. -/
  ratioPersonae                 : Ratio
  ratioHypostasis               : Ratio
  ratioUnionis                  : Ratio
  ratioAssumptionis             : Ratio
  ratioCompositaDuabusNaturis   : Ratio
  ratioConnaturaleANativitate   : Ratio
  ratioAbsolutaEssentiae        : Ratio
  ratioTerminiUnionis           : Ratio
  /-- Incarnation event and soteriological/historical propositions (q. 1). -/
  deumIncarnari                 : Prop
  reparatioHumaniGeneris        : Prop
  peccatum                      : Prop
  peccatumOriginale             : Prop
  peccatumActuale               : Prop
  bonumSummumCommunicabile      : Prop
  promovetInBonum               : Prop
  removetMalum                  : Prop
  ordinatioScripturae           : Prop
  remissioPeccatiOriginalis     : Prop
  remissioPeccatiActualis       : Prop
  ordinatioPrincipalis          : Prop → Prop
  incarnatioInAetate            : AetasMundi → Prop
  perfectioTemporis             : AetasMundi → Prop
  cognitioInfirmitatisHumanae   : AetasMundi → Prop
  motusAdPerfectionem           : AetasMundi → AetasMundi → Prop
  causaEfficiensBeatitudinis    : U → Prop
  /-- Metaphysical union and assumption predicates (q. 2). -/
  unioFactaInNatura             : Prop
  naturaeConfusae               : Prop
  unioFactaInPersona            : Prop
  unioFactaInSupposito          : Prop
  unioAnimaeEtCorporis          : Prop
  formaSubstantialisCorporis    : U → U → Prop
  unioAccidentaliter            : Prop
  estAccidensInhaerens          : U → Prop
  unioEstAliquidCreatum         : Prop
  relatioRealisInCreatura       : Prop
  relatioRationisInDeo          : Prop
  estIdemActusEtRelatio         : Prop
  actusAssumptionis             : U
  relatioUnionis                : U
  distinctioPersonaHypostasis   : DistinctioReEtRatione U
  distinctioUnioAssumptio       : DistinctioReEtRatione U
  qualComposita                 : QualifiedPred U Ratio
  qualMaximaUnionum             : QualifiedPred U Ratio
  qualGratiaNaturalis           : QualifiedPred U Ratio
  unioPerGratiam                : GenusGratiae → Prop
  meritaPraecesserunt           : U → Prop
  meritumRequirereSuppositum    : Prop
  gratiaUnionisSuperatNaturam   : Prop
  iustitiaReparationis          : Prop
  virtusOperativaDivina         : U → Prop
  /-- Action and term of assumption across Divine Persons (q. 3). -/
  assumitPersona                : PersonaDivina → Natura U → Prop
  assumitNaturaQuoadPrincipium  : Natura U → Prop
  assumitNaturaQuoadTerminum    : Natura U → Prop
  assumitNaturaAbstracta        : ModusAbstractionis → Natura U → Prop
  unaPersonaSineAlia            : PersonaDivina → Natura U → Prop
  pluresPersonaeUnamNaturam     : PersonaDivina → PersonaDivina → Natura U → Prop
  unaPersonaDuasNaturas         : PersonaDivina → Natura U → Natura U → Prop
  magisConveniensPersona        : PersonaDivina → Prop
  verbumExemplarCreationis      : PersonaDivina → Prop
  filiatioAdoptivaConformitas   : PersonaDivina → Prop
  reparatioPerSapientiam        : PersonaDivina → Prop
  /-- Explicit many-to-many / non-bijective Disputatio map per article identifier. -/
  disputatioNexus               : String → List NexusDisputatio

/--
@provenance st_id="III.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Bonum", "Natura", "Persona", "Esse"]
@english_summary "It was fitting (conveniens) for God to become incarnate because the highest good maximally communicates itself, fulfilled by uniting created human nature personally to God."
-/
def thesis_III_q1_a1 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.bonumSummumCommunicabile ∧
    S.modalis.conveniens S.deumIncarnari ∧
    S.modalis.possibile S.deumIncarnari ∧
    S.unioFactaInPersona

/--
@provenance st_id="III.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["NecessariumAbsolute", "NecessariumExSuppositione", "Conveniens", "Beatitudo", "Iustitia"]
@english_summary "The Incarnation was not absolutely necessary for restoring humanity, but was necessary ex suppositione as the better and more fitting way to promote good and remove evil."
-/
def thesis_III_q1_a2 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ¬ S.modalis.necessariumAbsolute (S.reparatioHumaniGeneris → S.deumIncarnari) ∧
    S.modalis.necessariumExSuppositione (S.reparatioHumaniGeneris → S.deumIncarnari) ∧
    S.modalis.conveniens S.deumIncarnari ∧
    S.promovetInBonum ∧
    S.removetMalum ∧
    S.iustitiaReparationis

/--
@provenance st_id="III.q1.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Peccatum", "NecessariumAbsolute", "Conveniens", "Ratio"]
@english_summary "According to the divine ordination revealed in Scripture, if man had not sinned God would not have become incarnate, without denying God's absolute power to have done otherwise."
-/
def thesis_III_q1_a3 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  (S.ordinatioScripturae → (¬ S.peccatum → ¬ S.deumIncarnari)) ∧
    ¬ S.modalis.necessariumAbsolute (¬ S.peccatum → ¬ S.deumIncarnari)

/--
@provenance st_id="III.q1.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "God became incarnate principally to take away original sin rather than actual sin, since original sin infects the whole human nature, though actual sins are also remedied."
-/
def thesis_III_q1_a4 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.ordinatioPrincipalis S.remissioPeccatiOriginalis ∧
    ¬ S.ordinatioPrincipalis S.remissioPeccatiActualis ∧
    (S.deumIncarnari → S.remissioPeccatiOriginalis ∧ S.remissioPeccatiActualis)

/--
@provenance st_id="III.q1.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Motus", "Gratia", "Ratio"]
@english_summary "It was not fitting for God to become incarnate at the very beginning of the human race; humanity needed first to recognize its infirmity under natural and written law."
-/
def thesis_III_q1_a5 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ¬ S.modalis.conveniens (S.incarnatioInAetate AetasMundi.principiumMundi) ∧
    S.cognitioInfirmitatisHumanae AetasMundi.statusLegisNaturae ∧
    S.cognitioInfirmitatisHumanae AetasMundi.statusLegisScriptae ∧
    S.motusAdPerfectionem AetasMundi.statusLegisNaturae AetasMundi.plenitudoTemporis

/--
@provenance st_id="III.q1.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Motus", "Beatitudo", "CausaEfficiens"]
@english_summary "The Incarnation ought not to have been delayed until the end of the world, since the incarnate Word is the efficient cause of perfection and beatitude across the fullness of time."
-/
def thesis_III_q1_a6 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ¬ S.modalis.conveniens (S.incarnatioInAetate AetasMundi.finisMundi) ∧
    S.modalis.conveniens (S.incarnatioInAetate AetasMundi.plenitudoTemporis) ∧
    S.perfectioTemporis AetasMundi.plenitudoTemporis ∧
    S.causaEfficiensBeatitudinis S.suppositumChristi.subiectum

/--
@provenance st_id="III.q2.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Essentia", "Substantia"]
@english_summary "The union of the Incarnate Word did not take place in the nature; divine and human natures remain distinct and unconfused."
-/
def thesis_III_q2_a1 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ¬ S.unioFactaInNatura ∧
    ¬ S.naturaeConfusae ∧
    S.naturaDivina.principium ≠ S.naturaHumana.principium

/--
@provenance st_id="III.q2.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Persona", "Natura", "Esse", "Suppositum"]
@english_summary "The union of the Incarnate Word took place in the Person of the Word, in whom the assumed human nature subsists."
-/
def thesis_III_q2_a2 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.unioFactaInPersona ∧
    S.suppositumChristi.subiectum = S.personaVerbi ∧
    S.essePersonaleChristi.actus = S.personaVerbi

/--
@provenance st_id="III.q2.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Hypostasis", "Persona", "Ratio"]
@english_summary "The union took place in the suppositum or hypostasis, really identical with the Person of the Word and distinct from it only conceptually (differens ratione)."
-/
def thesis_III_q2_a3 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.unioFactaInSupposito ∧
    S.distinctioPersonaHypostasis.idemRe S.suppositumChristi.subiectum S.personaVerbi ∧
    S.distinctioPersonaHypostasis.differensRatione S.suppositumChristi.subiectum S.personaVerbi

/--
@provenance st_id="III.q2.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Persona", "Hypostasis", "Simpliciter", "SecundumQuid", "Natura"]
@english_summary "After the Incarnation the Person of Christ is not composite simpliciter (divine simplicity remains), but is composite secundum quid as one hypostasis subsisting in two natures. Non-bijective Disputatio: DirectResp OBJ_1, RES_1->OBJ_2 (refutedPremise), RES_2->OBJ_3 (refutedPremise)."
-/
def thesis_III_q2_a4 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ¬ S.qualComposita.simpliciter S.suppositumChristi.subiectum ∧
    S.qualComposita.secundumQuid S.ratioCompositaDuabusNaturis S.suppositumChristi.subiectum ∧
    S.ontologia.gradus S.personaVerbi = GradusEntis.actusPurusDeus ∧
    S.disputatioNexus "III.q2.a4" = [
      ⟨1, none, ModusResponsionis.directRespondeo⟩,
      ⟨2, some 1, ModusResponsionis.refutedPremise⟩,
      ⟨3, some 2, ModusResponsionis.refutedPremise⟩
    ]

/--
@provenance st_id="III.q2.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "Natura", "Substantia", "Esse"]
@english_summary "In Christ there is a true union of rational soul and body, with the soul as substantial form completing human nature."
-/
def thesis_III_q2_a5 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.unioAnimaeEtCorporis ∧
    S.formaSubstantialisCorporis S.animaChristi S.corpusChristi ∧
    S.ontologia.formaSubstantialis S.animaChristi ∧
    S.ontologia.gradus S.naturaHumana.principium = GradusEntis.substantiaCompositaRationalis

/--
@provenance st_id="III.q2.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Accidens", "Substantia", "PerSe", "PerAccidens", "Natura"]
@english_summary "Human nature was not united to the Word of God accidentally; it belongs personally and substantially to the Word rather than as an inhering accident."
-/
def thesis_III_q2_a6 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ¬ S.unioAccidentaliter ∧
    ¬ S.estAccidensInhaerens S.naturaHumana.principium ∧
    S.ontologia.gradus S.naturaHumana.principium ≠ GradusEntis.accidensInhaerens ∧
    S.unioFactaInSupposito

/--
@provenance st_id="III.q2.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Esse", "Ratio", "Simpliciter"]
@english_summary "The union of divine and human natures is something created as a real relation in the creaturely human nature, while in immutable God it is only a relation of reason."
-/
def thesis_III_q2_a7 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.unioEstAliquidCreatum ∧
    S.relatioRealisInCreatura ∧
    S.relatioRationisInDeo

/--
@provenance st_id="III.q2.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Motus", "Natura", "Persona"]
@english_summary "Union is not notionally identical with assumption: union signifies the resulting relation in the assumed nature, whereas assumption signifies the act of taking human nature into the Person."
-/
def thesis_III_q2_a8 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ¬ S.estIdemActusEtRelatio ∧
    S.distinctioUnioAssumptio.differensRatione S.relatioUnionis S.actusAssumptionis ∧
    S.ratioUnionis.nomen ≠ S.ratioAssumptionis.nomen

/--
@provenance st_id="III.q2.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Esse", "Hypostasis", "Natura"]
@english_summary "The hypostatic union is the greatest of all created unions with respect to its term (unity in divine personal esse), distinguished from the absolute simple identity of the divine essence."
-/
def thesis_III_q2_a9 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.qualMaximaUnionum.secundumQuid S.ratioTerminiUnionis S.relatioUnionis ∧
    ¬ S.qualMaximaUnionum.simpliciter S.essentiaUnicaDivina.forma ∧
    S.unioFactaInSupposito

/--
@provenance st_id="III.q2.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Natura", "Persona", "Simpliciter", "SecundumQuid"]
@english_summary "The union of the Incarnation took place by the grace of union (uncreated gratuitous gift), not through habitual grace as its unifying medium. Non-bijective Disputatio: RES_1->OBJ_1 (refutedPremise), RES_2->OBJ_2 (distinguishedSecundumQuid), DirectResp OBJ_3."
-/
def thesis_III_q2_a10 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.unioPerGratiam GenusGratiae.gratiaUnionis ∧
    ¬ S.unioPerGratiam GenusGratiae.gratiaHabitualis ∧
    S.gratiaUnionisSuperatNaturam ∧
    S.disputatioNexus "III.q2.a10" = [
      ⟨1, some 1, ModusResponsionis.refutedPremise⟩,
      ⟨2, some 2, ModusResponsionis.distinguishedSecundumQuid⟩,
      ⟨3, none, ModusResponsionis.directRespondeo⟩
    ]

/--
@provenance st_id="III.q2.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Iustitia", "Suppositum", "PerSe"]
@english_summary "No merits of Christ or of any creature preceded the union of the Incarnation, because merit presupposes a subsisting person already constituted in grace. Non-bijective Disputatio: DirectResp OBJ_1, RES_1->OBJ_2 (refutedPremise), RES_2->OBJ_3 (refutedPremise)."
-/
def thesis_III_q2_a11 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  (∀ x : U, ¬ S.meritaPraecesserunt x) ∧
    S.meritumRequirereSuppositum ∧
    S.unioPerGratiam GenusGratiae.gratiaUnionis ∧
    S.disputatioNexus "III.q2.a11" = [
      ⟨1, none, ModusResponsionis.directRespondeo⟩,
      ⟨2, some 1, ModusResponsionis.refutedPremise⟩,
      ⟨3, some 2, ModusResponsionis.refutedPremise⟩
    ]

/--
@provenance st_id="III.q2.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "The grace of union is not natural to Christ from the principles of human nature simpliciter, but may be called natural secundum quid as connaturally possessed from the moment of conception."
-/
def thesis_III_q2_a12 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ¬ S.qualGratiaNaturalis.simpliciter S.naturaHumana.principium ∧
    S.qualGratiaNaturalis.secundumQuid S.ratioConnaturaleANativitate S.naturaHumana.principium ∧
    S.gratiaUnionisSuperatNaturam

/--
@provenance st_id="III.q3.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Persona", "Virtus", "Suppositum"]
@english_summary "It is befitting for a Divine Person to assume human nature, possessing divine power as principle of action and personal subsistence as term of union."
-/
def thesis_III_q3_a1 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.assumitPersona PersonaDivina.filius S.naturaHumana ∧
    S.virtusOperativaDivina S.naturaDivina.principium ∧
    S.suppositumChristi.subiectum = S.personaVerbi

/--
@provenance st_id="III.q3.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Suppositum", "Virtus"]
@english_summary "To assume does not befit the Divine Nature as the term of union (which must be a Person), but it does befit the Divine Nature as the operative principle of the act of assuming."
-/
def thesis_III_q3_a2 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.assumitNaturaQuoadPrincipium S.naturaDivina ∧
    ¬ S.assumitNaturaQuoadTerminum S.naturaDivina

/--
@provenance st_id="III.q3.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Ratio", "Essentia"]
@english_summary "If personality is abstracted mentally (abstractio intellectus), the subsistent Divine Nature retains aptitude to assume; by real separation (separatio realis) it cannot exist apart from the Divine Persons."
-/
def thesis_III_q3_a3 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.assumitNaturaAbstracta ModusAbstractionis.abstractioIntellectus S.naturaDivina ∧
    ¬ S.assumitNaturaAbstracta ModusAbstractionis.separatioRealis S.naturaDivina

/--
@provenance st_id="III.q3.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Natura", "Virtus", "CausaEfficiens"]
@english_summary "One Divine Person can assume a created nature without another Person assuming it, because the act of assuming flows from the common divine power while terminating in one distinct Person."
-/
def thesis_III_q3_a4 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.unaPersonaSineAlia PersonaDivina.filius S.naturaHumana ∧
    S.trinitas.essentiaPersonae PersonaDivina.pater = S.trinitas.essentiaUnica ∧
    S.trinitas.essentiaPersonae PersonaDivina.filius = S.trinitas.essentiaUnica ∧
    S.trinitas.relatioConstitutiva PersonaDivina.pater ≠
      S.trinitas.relatioConstitutiva PersonaDivina.filius

/--
@provenance st_id="III.q3.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Essentia", "Natura", "Virtus"]
@english_summary "Each of the three Divine Persons could have assumed human nature, since all share the numerically identical divine essence and power."
-/
def thesis_III_q3_a5 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ∀ p : PersonaDivina,
    S.trinitas.essentiaPersonae p = S.trinitas.essentiaUnica ∧
      S.modalis.possibile (S.assumitPersona p S.naturaHumana)

/--
@provenance st_id="III.q3.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Natura", "Suppositum", "Virtus"]
@english_summary "Several Divine Persons can assume one and the same numerically single human nature without confusing the relative opposition that distinguishes the Persons."
-/
def thesis_III_q3_a6 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ∀ p q : PersonaDivina, p ≠ q →
    S.trinitas.relatioConstitutiva p ≠ S.trinitas.relatioConstitutiva q ∧
      S.modalis.possibile (S.pluresPersonaeUnamNaturam p q S.naturaHumana)

/--
@provenance st_id="III.q3.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Natura", "Hypostasis", "Suppositum"]
@english_summary "One Divine Person can assume two numerically distinct human natures, since the infinite divine suppositum is not exhausted by a single finite created nature."
-/
def thesis_III_q3_a7 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ∀ (p : PersonaDivina) (n₁ n₂ : Natura U), n₁ ≠ n₂ →
    S.modalis.possibile (S.unaPersonaDuasNaturas p n₁ n₂)

/--
@provenance st_id="III.q3.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Conveniens", "Ratio", "Beatitudo"]
@english_summary "It was most fitting for the Person of the Son (Word) rather than the Father or Holy Spirit to assume human nature, by congruence with creation through the Word, restoration in wisdom, and adoptive sonship."
-/
def thesis_III_q3_a8 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.magisConveniensPersona PersonaDivina.filius ∧
    ¬ S.magisConveniensPersona PersonaDivina.pater ∧
    ¬ S.magisConveniensPersona PersonaDivina.spiritusSanctus ∧
    S.verbumExemplarCreationis PersonaDivina.filius ∧
    S.reparatioPerSapientiam PersonaDivina.filius ∧
    S.filiatioAdoptivaConformitas PersonaDivina.filius

end FormalSumma.BlindA.III_Q01_Q03_DeIncarnatione
