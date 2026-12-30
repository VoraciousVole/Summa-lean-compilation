import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity

/-!
@provenance st_id="III.q1.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Conveniens", "Esse", "Beatitudo", "Iustitia", "Gratia", "Ratio", "CausaEfficiens", "Motus", "Essentia", "FormaSubstantialis", "Accidens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Suppositum", "Substantia", "Hypostasis", "PersonaDivina", "Virtus"]
@english_summary "BlindB pure specification module for ST Tertia Pars qq. 1-3 (De Incarnatione): fittingness and necessity of the Incarnation, mode of hypostatic union, and mode of union on the part of the assuming Divine Person (26 articles)."
-/
namespace FormalSumma.BlindB.III_Q01_Q03_DeIncarnatione

open FormalSumma.Kernel

/-- Scholastic respects (`respectus`) distinguishing unqualified (`simpliciter`) from qualified (`secundum quid`) predications across `III.q1-q3`. -/
inductive RespectusIncarnationis where
  | secundumNaturamDivinam
  | rationeSubsistendiInDuabusNaturis
  | inOrdineUnitatisEssentiae
  | inOrdineUnionisCreaturaeAdDeum
  | secundumPrincipiaNaturaeHumanae
  | exPartePersonaeAbInstanti
  deriving DecidableEq, Repr

/-- Explicit Disputatio reply classification for non-bijective articles (`III.q2.a4`, `III.q2.a10`, `III.q2.a11`). -/
inductive ModoResponsionis where
  | refutatioPraemissae
  | distinguoSecundumQuid
  | responsioDirectaInCorpore
  deriving DecidableEq, Repr

/-- Domain signature and ontological-trinitarian predicates for *De Incarnatione* (`ST III, qq. 1-3`). -/
structure SpecIII_Q01_Q03_DeIncarnatione (U : Type) where
  -- Core Kernel interfaces
  ordoModalis                               : OrdoModalis
  ontologia                                 : OntologiaPrima U
  trinitas                                  : SystemaTrinitarium U

  -- Core individuals and principles
  deus                                      : U
  personaChristi                            : U
  suppositumChristi                         : U
  naturaHumana                              : U
  naturaHumanaAltera                        : U
  animaChristi                              : U
  corpusChristi                             : U
  unioHypostatica                           : U
  gratiaUnionis                             : U
  gratiaHabitualis                          : U

  -- Lexicon-anchored distinctions
  distinctioSuppositiEtPersonae             : DistinctioReEtRatione U
  modusUnionisHypostaticae                  : CausalitasModus
  modusUnionisAccidentalis                  : CausalitasModus

  -- Q1: Fittingness, necessity, sin, and timing of the Incarnation
  incarnatio                                : Prop
  bonumDiffusivumSui                        : Prop
  communicatioSummaCreaturae                : Prop
  reparatioGenerisHumani                    : Prop
  necessariumAdReparationemExSuppositione   : Prop
  peccatumHumanum                           : Prop
  revelatioAsseritPeccatumRationem          : Prop
  incarnatioSiNonFuissetPeccatum            : Prop
  peccatumOriginale                         : Prop
  peccatumActuale                           : Prop
  tollitPeccatumPrincipalius                : Prop → Prop
  incarnatioAPrincipioMundi                 : Prop
  incarnatioInFineMundi                     : Prop
  ordoHumanaePraeparationis                 : Prop
  perfectioUniversiAnteFinem                : Prop

  -- Q2: Mode of the union in itself
  unioInNatura                              : Prop
  duaeNaturaeInconfusae                     : Prop
  unioInPersona                             : Prop
  unioInSupposito                           : Prop
  personaComposita                          : QualifiedPred U RespectusIncarnationis
  unioAnimaeEtCorporis                      : Prop
  formaSubstantialisCorporis                : U → U → Prop
  unioAccidentaliter                        : Prop
  unioPerSeInPersona                        : Prop
  estCreatum                                : U → Prop
  relatioRealisInCreatura                   : U → Prop
  relatioRationisInDeo                      : Prop
  idemUnioEtAssumptio                       : Prop
  assumptioDirecta                          : U → U → Prop
  maximaUnionum                             : QualifiedPred U RespectusIncarnationis
  unioPerGratiam                            : U → Prop
  gratiaHabitualisConsequens                : Prop
  meritaPraecedunt                          : U → Prop
  gratiaNaturalis                           : QualifiedPred U RespectusIncarnationis

  -- Q3: Mode of the union on the part of the assuming Person
  potestAssumerePersona                     : PersonaDivina → Prop
  principiumActusAssumptionis               : U → Prop
  terminusAssumptionis                      : U → Prop
  naturaDivinaEstTerminusPerSe              : Prop
  naturaAbstractaPersonalitateAssumere      : Prop
  personaAssumitSineAlia                    : PersonaDivina → Prop
  actioAssumptionisCommunis                 : Prop
  pluresPersonaeUnaNaturaNumero             : Prop
  confusioPersonarum                        : Prop
  unaPersonaDuaeNaturaeNumero               : PersonaDivina → Prop
  infinitaPotentiaDivina                    : Prop
  magisConveniensAssumere                   : PersonaDivina → Prop
  exemplarEtFiliatio                        : PersonaDivina → Prop

  -- Non-bijective Disputatio mappings (OBJ_1 = 0, OBJ_2 = 1, OBJ_3 = 2)
  disputatio_III_q2_a4                      : Fin 3 → ModoResponsionis
  disputatio_III_q2_a10                     : Fin 3 → ModoResponsionis
  disputatio_III_q2_a11                     : Fin 3 → ModoResponsionis

/--
@provenance st_id="III.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Deus", "Essentia", "Natura", "Persona", "Simpliciter", "SecundumQuid"]
@english_summary "Whether it was fitting that God should become incarnate: yes, because it belongs to the essence of goodness to communicate itself to others, and to the highest good to communicate itself to the creature in the highest mode via personal union."
-/
def thesis_III_q1_a1 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.bonumDiffusivumSui ∧
  S.communicatioSummaCreaturae ∧
  S.ordoModalis.conveniens S.incarnatio ∧
  S.ordoModalis.possibile S.incarnatio

/--
@provenance st_id="III.q1.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["NecessariumAbsolute", "NecessariumExSuppositione", "Conveniens", "Iustitia", "Gratia", "Beatitudo"]
@english_summary "Whether the Incarnation was necessary for the restoration of the human race: not with absolute necessity, since divine omnipotence could restore humanity otherwise, but necessary ex suppositione as the best and most fitting way to achieve the end of restoration."
-/
def thesis_III_q1_a2 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ¬ S.ordoModalis.necessariumAbsolute S.incarnatio ∧
  S.ordoModalis.necessariumExSuppositione S.necessariumAdReparationemExSuppositione ∧
  S.ordoModalis.conveniens S.reparatioGenerisHumani

/--
@provenance st_id="III.q1.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Peccatum", "Ratio", "Voluntas", "Conveniens", "Possibile"]
@english_summary "Whether, if man had not sinned, God would have become incarnate: since what depends solely on the divine will above every due of the creature is known only through Scripture, which assigns sin as the reason for the Incarnation, it is more fittingly held that without sin God would not have become incarnate."
-/
def thesis_III_q1_a3 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.revelatioAsseritPeccatumRationem ∧
  ¬ S.incarnatioSiNonFuissetPeccatum ∧
  S.ordoModalis.possibile S.incarnatioSiNonFuissetPeccatum

/--
@provenance st_id="III.q1.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Peccatum", "Natura", "Principale", "Gratia"]
@english_summary "Whether God became incarnate principally to take away original sin rather than actual sin: yes, Christ came to take away all sins, yet principally original sin as the more universal and root infection of human nature."
-/
def thesis_III_q1_a4 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.tollitPeccatumPrincipalius S.peccatumOriginale ∧
  ¬ S.tollitPeccatumPrincipalius S.peccatumActuale ∧
  (S.peccatumOriginale → S.reparatioGenerisHumani)

/--
@provenance st_id="III.q1.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Motus", "Gratia", "Ratio"]
@english_summary "Whether it was fitting for God to become incarnate from the beginning of the human race: no, because the order of human preparation and progress from imperfection to perfection required that humanity first recognize its need for grace and a redeemer."
-/
def thesis_III_q1_a5 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.ordoHumanaePraeparationis ∧
  ¬ S.ordoModalis.conveniens S.incarnatioAPrincipioMundi

/--
@provenance st_id="III.q1.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Perfectio", "Motus", "Virtus"]
@english_summary "Whether the Incarnation ought to have been deferred until the end of the world: no, because the perfection of the universe requires that the perfect state not be deferred to the bare end, and Christ's coming causes salvation across all ages."
-/
def thesis_III_q1_a6 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.perfectioUniversiAnteFinem ∧
  ¬ S.ordoModalis.conveniens S.incarnatioInFineMundi

/--
@provenance st_id="III.q2.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Essentia", "Substantia", "FormaSubstantialis"]
@english_summary "Whether the union of the Incarnate Word took place in the nature: no, neither by confusion nor by conversion nor by composition of a third nature; the divine and human natures remain two, distinct, and unconfused."
-/
def thesis_III_q2_a1 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ¬ S.unioInNatura ∧
  S.duaeNaturaeInconfusae ∧
  S.ontologia.gradus S.deus = GradusEntis.actusPurusDeus

/--
@provenance st_id="III.q2.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Persona", "Natura", "Substantia", "Esse", "SecundumQuid"]
@english_summary "Whether the union of the Incarnate Word took place in the Person: yes, since the union is neither in nature nor accidental, human nature is united to the Word in the single subsisting Person of the Word."
-/
def thesis_III_q2_a2 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.unioInPersona ∧
  ¬ S.unioInNatura ∧
  ¬ S.unioAccidentaliter

/--
@provenance st_id="III.q2.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Suppositum", "Hypostasis", "Persona", "IdemRe", "DifferensRatione"]
@english_summary "Whether the union of the Incarnate Word took place in the suppositum or hypostasis: yes, because in rational substances suppositum/hypostasis and persona are really identical (idem re) and differ only conceptually (differens ratione)."
-/
def thesis_III_q2_a3 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.unioInSupposito ∧
  S.unioInPersona ∧
  S.distinctioSuppositiEtPersonae.idemRe S.suppositumChristi S.personaChristi ∧
  S.distinctioSuppositiEtPersonae.differensRatione S.suppositumChristi S.personaChristi

/--
@provenance st_id="III.q2.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Persona", "Hypostasis", "Simpliciter", "SecundumQuid", "Natura", "ActusPurus"]
@english_summary "NON-BIJECTIVE [3 OBJ, 1 SC, 2 RES: RES_1->OBJ_2:REFUTED_PREMISE; RES_2->OBJ_3:REFUTED_PREMISE; DirectResp:OBJ_1]. Whether after the Incarnation the Person or Hypostasis of Christ is composite: not simpliciter (according to the divine nature, which is pure act and simple), but secundum quid ratione subsistendi in two natures."
-/
def thesis_III_q2_a4 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.ontologia.gradus S.deus = GradusEntis.actusPurusDeus ∧
  ¬ S.personaComposita.simpliciter S.personaChristi ∧
  ¬ S.personaComposita.secundumQuid RespectusIncarnationis.secundumNaturamDivinam S.personaChristi ∧
  S.personaComposita.secundumQuid RespectusIncarnationis.rationeSubsistendiInDuabusNaturis S.personaChristi ∧
  S.disputatio_III_q2_a4 0 = ModoResponsionis.responsioDirectaInCorpore ∧
  S.disputatio_III_q2_a4 1 = ModoResponsionis.refutatioPraemissae ∧
  S.disputatio_III_q2_a4 2 = ModoResponsionis.refutatioPraemissae

/--
@provenance st_id="III.q2.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "FormaSubstantialis", "Substantia", "SecundumQuid"]
@english_summary "Whether in Christ there is any union of soul and body: yes, because the Word assumed a complete human nature in which the rational soul is united to the body as its substantial form."
-/
def thesis_III_q2_a5 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.unioAnimaeEtCorporis ∧
  S.ontologia.formaSubstantialis S.animaChristi ∧
  S.formaSubstantialisCorporis S.animaChristi S.corpusChristi

/--
@provenance st_id="III.q2.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Accidens", "PerSe", "PerAccidens", "Natura", "Persona", "Substantia"]
@english_summary "Whether the human nature was united to the Word of God accidentally: no, an accidental union would yield two supposita and destroy substantial truth; the hypostatic union is per se in the single Person."
-/
def thesis_III_q2_a6 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ¬ S.unioAccidentaliter ∧
  S.unioPerSeInPersona ∧
  S.modusUnionisHypostaticae = CausalitasModus.perSe ∧
  S.modusUnionisAccidentalis = CausalitasModus.perAccidens

/--
@provenance st_id="III.q2.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Relatio", "Esse", "Accidens", "Natura", "Creatura"]
@english_summary "Whether the union of the Divine and human natures is anything created: yes, because the union is a relation which is real in the created human nature (hence something created), whereas in God it is only a relation of reason."
-/
def thesis_III_q2_a7 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.estCreatum S.unioHypostatica ∧
  S.relatioRealisInCreatura S.unioHypostatica ∧
  S.relatioRationisInDeo

/--
@provenance st_id="III.q2.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Assumptio", "Unio", "Motus", "CausaEfficiens", "Ratio"]
@english_summary "Whether union is the same as assumption: no, union signifies the relation itself (symmetric in expression), whereas assumption signifies the directional action/becoming whereby the Divine Person takes human nature to Himself."
-/
def thesis_III_q2_a8 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ¬ S.idemUnioEtAssumptio ∧
  S.assumptioDirecta S.deus S.naturaHumana ∧
  ¬ S.assumptioDirecta S.naturaHumana S.deus

/--
@provenance st_id="III.q2.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Simpliciter", "SecundumQuid", "Essentia", "Suppositum", "Natura"]
@english_summary "Whether the union of the two natures in Christ is the greatest of all unions: not simpliciter when compared to the essential unity of the Divine Essence, but secundum quid the greatest of all unions of creator and creature in a single suppositum."
-/
def thesis_III_q2_a9 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ¬ S.maximaUnionum.simpliciter S.unioHypostatica ∧
  ¬ S.maximaUnionum.secundumQuid RespectusIncarnationis.inOrdineUnitatisEssentiae S.unioHypostatica ∧
  S.maximaUnionum.secundumQuid RespectusIncarnationis.inOrdineUnionisCreaturaeAdDeum S.unioHypostatica

/--
@provenance st_id="III.q2.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Natura", "Unio", "SecundumQuid", "Accidens"]
@english_summary "NON-BIJECTIVE [3 OBJ, 1 SC, 2 RES: RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; DirectResp:OBJ_3]. Whether the union of the Incarnation took place by grace: yes, by gratia unionis (as a gratuitous divine gift unowed to nature), distinct from gratia habitualis which is a consequent accidental perfection in Christ's soul."
-/
def thesis_III_q2_a10 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.unioPerGratiam S.gratiaUnionis ∧
  ¬ S.unioPerGratiam S.gratiaHabitualis ∧
  S.gratiaHabitualisConsequens ∧
  S.disputatio_III_q2_a10 0 = ModoResponsionis.refutatioPraemissae ∧
  S.disputatio_III_q2_a10 1 = ModoResponsionis.distinguoSecundumQuid ∧
  S.disputatio_III_q2_a10 2 = ModoResponsionis.responsioDirectaInCorpore

/--
@provenance st_id="III.q2.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Meritum", "Gratia", "Unio", "Persona", "Iustitia"]
@english_summary "NON-BIJECTIVE [3 OBJ, 1 SC, 2 RES: RES_1->OBJ_2:REFUTED_PREMISE; RES_2->OBJ_3:REFUTED_PREMISE; DirectResp:OBJ_1]. Whether any merits preceded the union of the Incarnation: no, neither Christ's own human merits (which presuppose the union) nor those of any other human being preceded the Incarnation."
-/
def thesis_III_q2_a11 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  (∀ x : U, ¬ S.meritaPraecedunt x) ∧
  S.unioPerGratiam S.gratiaUnionis ∧
  S.disputatio_III_q2_a11 0 = ModoResponsionis.responsioDirectaInCorpore ∧
  S.disputatio_III_q2_a11 1 = ModoResponsionis.refutatioPraemissae ∧
  S.disputatio_III_q2_a11 2 = ModoResponsionis.refutatioPraemissae

/--
@provenance st_id="III.q2.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Gratia", "Natura", "Simpliciter", "SecundumQuid", "Persona"]
@english_summary "Whether the grace of union was natural to the man Christ: not simpliciter from the principles of human nature alone, yet natural secundum quid on the part of the Person inasmuch as Christ possessed it from the very first instant of conception by the union itself."
-/
def thesis_III_q2_a12 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ¬ S.gratiaNaturalis.simpliciter S.gratiaUnionis ∧
  ¬ S.gratiaNaturalis.secundumQuid RespectusIncarnationis.secundumPrincipiaNaturaeHumanae S.gratiaUnionis ∧
  S.gratiaNaturalis.secundumQuid RespectusIncarnationis.exPartePersonaeAbInstanti S.gratiaUnionis

/--
@provenance st_id="III.q3.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Persona", "Assumptio", "CausaEfficiens", "SecundumQuid"]
@english_summary "Whether it is befitting for a Divine Person to assume: yes, because assumption involves both the divine power as principle of the act and the Person as the term in which the assumed nature subsists."
-/
def thesis_III_q3_a1 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.potestAssumerePersona PersonaDivina.filius ∧
  S.principiumActusAssumptionis S.deus ∧
  S.terminusAssumptionis S.personaChristi

/--
@provenance st_id="III.q3.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Essentia", "Persona", "PerSe", "CausaEfficiens"]
@english_summary "Whether it is befitting to the Divine Nature to assume: as principle of action (efficiently), yes; as term of the union per se, no, since the union takes place in the Person and not in the nature."
-/
def thesis_III_q3_a2 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.principiumActusAssumptionis S.trinitas.essentiaUnica ∧
  ¬ S.naturaDivinaEstTerminusPerSe ∧
  ¬ S.unioInNatura

/--
@provenance st_id="III.q3.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Essentia", "Suppositum", "Esse"]
@english_summary "Whether the Divine Nature abstracted mentally from the Personality can assume: yes, because even when personal relations are mentally abstracted, the subsisting Divine Essence itself remains with infinite active power and subsistence capable of terminating the union."
-/
def thesis_III_q3_a3 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.naturaAbstractaPersonalitateAssumere ∧
  S.infinitaPotentiaDivina ∧
  S.trinitas.essentiaPersonae PersonaDivina.filius = S.trinitas.essentiaUnica

/--
@provenance st_id="III.q3.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "CausaEfficiens", "Essentia", "Persona"]
@english_summary "Whether one Divine Person without another can assume a created nature: yes, as to the term of the assumption (personal subsistence), even though the active efficient action of causing the union is common to the entire Trinity."
-/
def thesis_III_q3_a4 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.personaAssumitSineAlia PersonaDivina.filius ∧
  S.actioAssumptionisCommunis ∧
  S.trinitas.relatioConstitutiva PersonaDivina.pater ≠ S.trinitas.relatioConstitutiva PersonaDivina.filius

/--
@provenance st_id="III.q3.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Virtus", "Persona", "Possibile"]
@english_summary "Whether each of the Divine Persons could have assumed human nature: yes, because the divine power and personal subsistence required for assumption belong equally to the Father, the Son, and the Holy Spirit."
-/
def thesis_III_q3_a5 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  ∀ p : PersonaDivina, S.potestAssumerePersona p

/--
@provenance st_id="III.q3.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Natura", "Suppositum", "SecundumQuid"]
@english_summary "Whether several Divine Persons can assume one and the same numerically single human nature: yes, by divine power, without confounding the Persons who remain distinct by relation of origin."
-/
def thesis_III_q3_a6 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.pluresPersonaeUnaNaturaNumero ∧
  ¬ S.confusioPersonarum ∧
  ∀ p q : PersonaDivina, p ≠ q →
    S.trinitas.relatioConstitutiva p ≠ S.trinitas.relatioConstitutiva q

/--
@provenance st_id="III.q3.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Natura", "Suppositum", "Virtus"]
@english_summary "Whether one Divine Person can assume two numerically distinct human natures: yes, because the infinite divine power and personal subsistence are not circumscribed or exhausted by a single created human nature."
-/
def thesis_III_q3_a7 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.infinitaPotentiaDivina ∧
  S.unaPersonaDuaeNaturaeNumero PersonaDivina.filius ∧
  S.naturaHumana ≠ S.naturaHumanaAltera

/--
@provenance st_id="III.q3.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["PersonaDivina", "Conveniens", "Ratio", "Exemplar"]
@english_summary "Whether it was more fitting that the Person of the Son rather than any other Divine Person should assume human nature: yes, as the Word and natural Son, fitting both the exemplar-image order of creation and the end of adoptive filiation without confusing the personal names."
-/
def thesis_III_q3_a8 {U : Type} (S : SpecIII_Q01_Q03_DeIncarnatione U) : Prop :=
  S.magisConveniensAssumere PersonaDivina.filius ∧
  S.exemplarEtFiliatio PersonaDivina.filius ∧
  ¬ S.magisConveniensAssumere PersonaDivina.pater ∧
  ¬ S.magisConveniensAssumere PersonaDivina.spiritusSanctus

end FormalSumma.BlindB.III_Q01_Q03_DeIncarnatione
