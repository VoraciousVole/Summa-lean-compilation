import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I.q75.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Motus", "PerSe", "MateriaSignata", "Substantia", "Ens", "SecundumSe", "Accidens", "PerAccidens", "Habitus", "Essentia", "Ratio", "Simpliciter", "Virtus", "FormaSubstantialis", "FormaAccidentalis", "SecundumQuid", "Conveniens", "ActusPrimus", "Beatitudo", "Participatio", "AnimaSeparata", "PotentiaPassiva", "Intentio"]
@english_summary "BlindA specification-only formalization of Prima Pars qq. 75-78 (De Homine): essence of the soul, union of soul and body, powers of the soul in general, and powers of the soul in particular (27 articles, including non-bijective disputatio maps for I.q76.a1 and I.q78.a1, and PhysicalCosmology isolation for I.q75.a6)."
-/
namespace FormalSumma.BlindA.I_Q75_Q78_DeHomine

open FormalSumma.Kernel

/-! ## Core Domain Taxonomies for `ST I, qq. 75-78` -/

/-- Three grades of soul (*anima*) in the sublunary order (`ST I, qq. 75-78`). -/
inductive GenusAnimae where
  | vegetativa
  | sensitiva
  | intellectiva
  deriving DecidableEq, Repr

/-- Five genera of powers of the soul (`ST I, q. 78, a. 1`). -/
inductive GenusPotentiae where
  | vegetativa
  | sensitiva
  | appetitiva
  | locomotiva
  | intellectiva
  deriving DecidableEq, Repr

/-- Three species/parts of the vegetative soul (`ST I, q. 78, a. 2`). -/
inductive ParsVegetativa where
  | nutritiva
  | augmentativa
  | generativa
  deriving DecidableEq, Repr

/-- Five exterior senses (`ST I, q. 78, a. 3`). -/
inductive SensusExterior where
  | visus
  | auditus
  | olfactus
  | gustus
  | tactus
  deriving DecidableEq, Repr

/-- Four interior senses (`ST I, q. 78, a. 4`). -/
inductive SensusInterior where
  | sensusCommunis
  | phantasiaImaginatio
  | aestimativaCogitativa
  | memorativa
  deriving DecidableEq, Repr

/-- Mode of organ immutation (`ST I, q. 78, a. 3`). -/
inductive ModusImmutationis where
  | immutatioNaturalis
  | immutatioSpiritualis
  deriving DecidableEq, Repr

/-- Mode of union or state of the soul relative to the body (`ST I, q. 77, a. 8`). -/
inductive StatusAnimae where
  | coniunctaCorpori
  | animaSeparata
  deriving DecidableEq, Repr

/-- Mode of power-distinction and ordering (`ST I, q. 77, a. 4`). -/
inductive OrdoPotentiarum where
  | ordoPerfectionisNaturae
  | ordoGenerationisTemporis
  | ordoObiectorum
  deriving DecidableEq, Repr

/-- Respects used in Scholastic `secundum quid` qualifications across `qq. 75-78`. -/
inductive RespectusAnimae where
  | secundumEssentiam
  | secundumPerfectionem
  | secundumVirtutem
  | secundumQuantitatem
  | secundumSubiectum
  | secundumRadicem
  | secundumViaGenerationis
  | secundumActum
  | secundumObiectumMateriale
  | secundumObiectumFormale
  | secundumCorpusVivum
  deriving DecidableEq, Repr

/-- Subject in which a power of the soul inheres (`ST I, q. 77, a. 5`). -/
inductive SubiectumPotentiae where
  | animaSola
  | coniunctumAnimaEtCorpus
  deriving DecidableEq, Repr

/-- Mode of presence of a power in the separated soul (`ST I, q. 77, a. 8`). -/
inductive ModusPermanentiae where
  | actualiter
  | virtualiterInRadice
  deriving DecidableEq, Repr

/-- Classification of reply strategy in the Disputatio (`RES -> OBJ`). -/
inductive GenusResponsionis where
  | distinguishedSecundumQuid
  | refutedPremise
  deriving DecidableEq, Repr

/-- Whether an objection is answered by a numbered `ad` reply or directly in the `respondeo`. -/
inductive LocusResponsionis where
  | inAd
  | inCorpore
  deriving DecidableEq, Repr

/-- Kind of cognitive content handled by interior senses (`ST I, q. 78, a. 4`). -/
inductive ContentumSensibile where
  | formaSensata
  | intentioInsensata
  deriving DecidableEq, Repr

/-- Functional role of an interior sense (`ST I, q. 78, a. 4`). -/
inductive FunctioSensitiva where
  | receptio
  | retentio
  deriving DecidableEq, Repr

/-- Mode of order in the hierarchy of vegetative powers (`ST I, q. 78, a. 2`). -/
inductive FinisVegetativus where
  | conservatioEssendi
  | acquisitioQuantitatis
  | communicatioSpeciei
  deriving DecidableEq, Repr

/-! ## Non-Bijective Disputatio Maps (`I.q76.a1` and `I.q78.a1`) -/

/-- Six objections of `ST I, q. 76, a. 1`. -/
inductive ObjQ76A1 where
  | obj1 | obj2 | obj3 | obj4 | obj5 | obj6
  deriving DecidableEq, Repr

/-- Four explicit `ad` replies of `ST I, q. 76, a. 1`. -/
inductive ResQ76A1 where
  | res1 | res2 | res3 | res4
  deriving DecidableEq, Repr

/-- Explicit Disputatio map record for `ST I, q. 76, a. 1` (4 `RES` + 2 direct `OBJ` replies). -/
structure DisputatioQ76A1 where
  resTarget     : ResQ76A1 → ObjQ76A1
  resGenus      : ResQ76A1 → GenusResponsionis
  objLocus      : ObjQ76A1 → LocusResponsionis
  directHandled : ObjQ76A1 → Prop

/-- Four objections of `ST I, q. 78, a. 1`. -/
inductive ObjQ78A1 where
  | obj1 | obj2 | obj3 | obj4
  deriving DecidableEq, Repr

/-- Two explicit `ad` replies of `ST I, q. 78, a. 1`. -/
inductive ResQ78A1 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Explicit Disputatio map record for `ST I, q. 78, a. 1` (2 `RES` + 2 direct `OBJ` replies). -/
structure DisputatioQ78A1 where
  resTarget     : ResQ78A1 → ObjQ78A1
  resGenus      : ResQ78A1 → GenusResponsionis
  objLocus      : ObjQ78A1 → LocusResponsionis
  directHandled : ObjQ78A1 → Prop

/-! ## Quaestio 75: De Essentia Animae (`I.q75.a1` - `I.q75.a7`) -/

/--
@provenance st_id="I.q75.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "ActusPrimus", "Corpus", "Simpliciter", "SecundumQuid", "FormaSubstantialis"]
@english_summary "The soul, as the first principle of life in living things (actus primus), is not a body simpliciter, although a living body may be called alive secundum quid as informed by soul."
-/
def thesis_I_q75_a1 {U : Type}
    (O : OntologiaPrima U)
    (estAnima : U → Prop)
    (estPrincipiumVitaePrimum : U → Prop)
    (estCorpus : U → Prop)
    (corpusPred : QualifiedPred U RespectusAnimae) : Prop :=
  (∀ a, estAnima a → estPrincipiumVitaePrimum a ∧ O.formaSubstantialis a) ∧
  (∀ a, estAnima a → ¬ estCorpus a ∧ ¬ corpusPred.simpliciter a) ∧
  (∀ b, estCorpus b → estPrincipiumVitaePrimum b →
    corpusPred.secundumQuid RespectusAnimae.secundumCorpusVivum b ∧ ¬ estAnima b)

/--
@provenance st_id="I.q75.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "Substantia", "PerSe", "Esse", "Ratio", "SecundumSe"]
@english_summary "The human intellective soul is both incorporeal and subsistent per se, because its operation of understanding takes place without any intrinsic corporeal organ."
-/
def thesis_I_q75_a2 {U : Type}
    (estAnima : U → Prop)
    (genusAnimae : U → GenusAnimae)
    (estCorpus : U → Prop)
    (operaturPerSeSineOrgano : U → Prop)
    (subsistensPerSe : U → Prop)
    (habetEssePerSe : U → Prop) : Prop :=
  (∀ a, estAnima a → genusAnimae a = GenusAnimae.intellectiva →
    operaturPerSeSineOrgano a) ∧
  (∀ a, estAnima a → operaturPerSeSineOrgano a →
    ¬ estCorpus a ∧ subsistensPerSe a ∧ habetEssePerSe a)

/--
@provenance st_id="I.q75.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "PerSe", "Esse", "SecundumQuid", "Accidens"]
@english_summary "The souls of brute animals are not subsistent per se, because every operation of the sensitive soul requires a corporeal organ and hence lacks independent esse."
-/
def thesis_I_q75_a3 {U : Type}
    (estAnima : U → Prop)
    (genusAnimae : U → GenusAnimae)
    (operaturPerSeSineOrgano : U → Prop)
    (subsistensPerSe : U → Prop)
    (dependetAOrganoCorporeo : U → Prop) : Prop :=
  ∀ a, estAnima a → genusAnimae a = GenusAnimae.sensitiva →
    dependetAOrganoCorporeo a ∧ ¬ operaturPerSeSineOrgano a ∧ ¬ subsistensPerSe a

/--
@provenance st_id="I.q75.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "Substantia", "Essentia", "Natura", "Simpliciter", "SecundumSe"]
@english_summary "The soul is not the whole man; rather, man is a composite substance of soul and body, because sensation and human operations belong to the composite suppositum."
-/
def thesis_I_q75_a4 {U : Type}
    (estAnima : U → Prop)
    (estHomo : U → Prop)
    (estCompositumExAnimaEtCorpore : U → Prop)
    (animaPartemHominis : U → U → Prop)
    (suppositumSentit : U → Prop) : Prop :=
  (∀ a, estAnima a → ¬ estHomo a) ∧
  (∀ h, estHomo h →
    estCompositumExAnimaEtCorpore h ∧ suppositumSentit h ∧
    ∃ a, estAnima a ∧ animaPartemHominis a h)

/--
@provenance st_id="I.q75.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "Essentia", "Esse", "PotentiaPassiva", "FormaSubstantialis", "SecundumQuid"]
@english_summary "The human soul is not composed of prime matter and form, because it receives intelligible forms immaterially; yet it retains real composition of essence (essentia) and act of being (esse)."
-/
def thesis_I_q75_a5 {U : Type}
    (O : OntologiaPrima U)
    (estAnima : U → Prop)
    (genusAnimae : U → GenusAnimae)
    (compositaExMateriaEtForma : U → Prop)
    (recipitFormasImmaterialiter : U → Prop)
    (compositioEssentiaeEtEsse : U → Prop) : Prop :=
  ∀ a, estAnima a → genusAnimae a = GenusAnimae.intellectiva →
    recipitFormasImmaterialiter a ∧
    ¬ O.materiaPrima a ∧
    ¬ compositaExMateriaEtForma a ∧
    O.habetPotentiamPass a ∧
    ¬ O.esseIdemCumEssentia a ∧
    compositioEssentiaeEtEsse a

/--
@provenance st_id="I.q75.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "PerSe", "PerAccidens", "FormaSubstantialis", "Esse", "Substantia"]
@english_summary "The human soul is incorruptible both per se (as a subsistent form lacking contrariety) and per accidens (since its esse does not depend on the body), independently of Aristotelian celestial-body cosmology."
-/
def thesis_I_q75_a6 {U : Type}
    (O : OntologiaPrima U)
    (estAnima : U → Prop)
    (genusAnimae : U → GenusAnimae)
    (subsistensPerSe : U → Prop)
    (habetContrarium : U → Prop)
    (corruptibilisPerSe : U → Prop)
    (corruptibilisPerAccidens : U → Prop)
    (incorruptibilis : U → Prop) : Prop :=
  (∀ a, estAnima a → genusAnimae a = GenusAnimae.intellectiva →
    subsistensPerSe a ∧ O.formaSubstantialis a ∧ ¬ habetContrarium a ∧
    ¬ corruptibilisPerSe a ∧ ¬ corruptibilisPerAccidens a ∧ incorruptibilis a) ∧
  (∀ C : PhysicalCosmology, ∀ a, estAnima a → genusAnimae a = GenusAnimae.intellectiva →
    (C.corpusCaelesteIncorruptibile → incorruptibilis a) ∧
    (¬ C.corpusCaelesteIncorruptibile → incorruptibilis a))

/--
@provenance st_id="I.q75.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "Substantia", "Essentia", "Natura", "Ratio", "Participatio"]
@english_summary "The human soul is not of the same species as an angel, because the soul is naturally unitable to a body and differs in its mode of intellectual operation and essential perfection."
-/
def thesis_I_q75_a7 {U : Type}
    (O : OntologiaPrima U)
    (estAnima : U → Prop)
    (genusAnimae : U → GenusAnimae)
    (estAngelus : U → Prop)
    (naturaliterUnibilisCorpori : U → Prop)
    (eiusdemSpeciei : U → U → Prop) : Prop :=
  (∀ ang, estAngelus ang →
    O.gradus ang = GradusEntis.substantiaSeparataAngelus ∧
    ¬ naturaliterUnibilisCorpori ang) ∧
  (∀ a ang, estAnima a → genusAnimae a = GenusAnimae.intellectiva → estAngelus ang →
    naturaliterUnibilisCorpori a ∧ ¬ eiusdemSpeciei a ang)

/-! ## Quaestio 76: De Unione Animae ad Corpus (`I.q76.a1` - `I.q76.a8`) -/

/--
@provenance st_id="I.q76.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "ActusPrimus", "Natura", "Substantia", "PerSe", "Ratio"]
@english_summary "The intellective principle is united to the human body as its substantial form (hic homo intelligit). Non-bijective disputatio explicitly encodes 6 objections, 4 explicit ad-replies (RES_1->OBJ_1, RES_2->OBJ_4, RES_3->OBJ_5, RES_4->OBJ_6), and 2 objections answered directly in the respondeo (OBJ_2, OBJ_3)."
-/
def thesis_I_q76_a1 {U : Type}
    (O : OntologiaPrima U)
    (estHomo : U → Prop)
    (estAnima : U → Prop)
    (genusAnimae : U → GenusAnimae)
    (formaSubstantialisCorporis : U → U → Prop)
    (hicHomoIntelligitPer : U → U → Prop)
    (disp : DisputatioQ76A1) : Prop :=
  (∀ h, estHomo h →
    ∃ a, estAnima a ∧ genusAnimae a = GenusAnimae.intellectiva ∧
      O.formaSubstantialis a ∧ formaSubstantialisCorporis a h ∧ hicHomoIntelligitPer h a) ∧
  (disp.resTarget ResQ76A1.res1 = ObjQ76A1.obj1 ∧
   disp.resTarget ResQ76A1.res2 = ObjQ76A1.obj4 ∧
   disp.resTarget ResQ76A1.res3 = ObjQ76A1.obj5 ∧
   disp.resTarget ResQ76A1.res4 = ObjQ76A1.obj6 ∧
   disp.resGenus ResQ76A1.res1 = GenusResponsionis.refutedPremise ∧
   disp.resGenus ResQ76A1.res2 = GenusResponsionis.refutedPremise ∧
   disp.resGenus ResQ76A1.res3 = GenusResponsionis.refutedPremise ∧
   disp.resGenus ResQ76A1.res4 = GenusResponsionis.refutedPremise ∧
   disp.objLocus ObjQ76A1.obj1 = LocusResponsionis.inAd ∧
   disp.objLocus ObjQ76A1.obj2 = LocusResponsionis.inCorpore ∧
   disp.objLocus ObjQ76A1.obj3 = LocusResponsionis.inCorpore ∧
   disp.objLocus ObjQ76A1.obj4 = LocusResponsionis.inAd ∧
   disp.objLocus ObjQ76A1.obj5 = LocusResponsionis.inAd ∧
   disp.objLocus ObjQ76A1.obj6 = LocusResponsionis.inAd ∧
   disp.directHandled ObjQ76A1.obj2 ∧
   disp.directHandled ObjQ76A1.obj3 ∧
   (∀ o : ObjQ76A1,
     (∃ r : ResQ76A1, disp.resTarget r = o) ∨
     (disp.objLocus o = LocusResponsionis.inCorpore ∧ disp.directHandled o)) ∧
   (¬ ∃ f : ResQ76A1 → ObjQ76A1, ∀ o : ObjQ76A1, ∃ r : ResQ76A1, f r = o))

/--
@provenance st_id="I.q76.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["MateriaSignata", "FormaSubstantialis", "Substantia", "Essentia", "PerSe"]
@english_summary "The intellective principle is numerically multiplied according to the multiplication of human bodies designated by materia signata; monopsychism of a single numerical intellect for all men is rejected."
-/
def thesis_I_q76_a2 {U : Type}
    (estHomo : U → Prop)
    (estAnima : U → Prop)
    (genusAnimae : U → GenusAnimae)
    (formaSubstantialisCorporis : U → U → Prop)
    (individuataPerMateriamSignatam : U → U → Prop) : Prop :=
  ∀ h1 h2 a1 a2,
    estHomo h1 → estHomo h2 → h1 ≠ h2 →
    estAnima a1 → genusAnimae a1 = GenusAnimae.intellectiva → formaSubstantialisCorporis a1 h1 →
    estAnima a2 → genusAnimae a2 = GenusAnimae.intellectiva → formaSubstantialisCorporis a2 h2 →
    a1 ≠ a2 ∧ individuataPerMateriamSignatam a1 h1 ∧ individuataPerMateriamSignatam a2 h2

/--
@provenance st_id="I.q76.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "Anima", "Virtus", "Simpliciter", "Essentia"]
@english_summary "There are no essentially distinct vegetative or sensitive souls in man alongside the intellective soul; the one intellective soul virtually contains both the sensitive and vegetative grades."
-/
def thesis_I_q76_a3 {U : Type}
    (estHomo : U → Prop)
    (estAnima : U → Prop)
    (genusAnimae : U → GenusAnimae)
    (formaSubstantialisCorporis : U → U → Prop)
    (continetVirtualiter : U → GenusAnimae → Prop) : Prop :=
  (∀ h a1 a2, estHomo h →
    estAnima a1 → formaSubstantialisCorporis a1 h →
    estAnima a2 → formaSubstantialisCorporis a2 h →
    a1 = a2) ∧
  (∀ h a, estHomo h → estAnima a → genusAnimae a = GenusAnimae.intellectiva →
    formaSubstantialisCorporis a h →
    continetVirtualiter a GenusAnimae.vegetativa ∧
    continetVirtualiter a GenusAnimae.sensitiva)

/--
@provenance st_id="I.q76.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "FormaAccidentalis", "Esse", "Simpliciter", "SecundumQuid"]
@english_summary "In man there is no other substantial form besides the intellective soul, since a substantial form gives esse simpliciter; any further form supervening on an already-constituted substance is merely accidental."
-/
def thesis_I_q76_a4 {U : Type}
    (O : OntologiaPrima U)
    (estHomo : U → Prop)
    (estAnima : U → Prop)
    (genusAnimae : U → GenusAnimae)
    (formaSubstantialisCorporis : U → U → Prop)
    (formaAccidentalisCorporis : U → U → Prop)
    (datEsseSimpliciter : U → U → Prop) : Prop :=
  (∀ h a f, estHomo h →
    estAnima a → genusAnimae a = GenusAnimae.intellectiva → formaSubstantialisCorporis a h →
    O.formaSubstantialis f → formaSubstantialisCorporis f h →
    f = a ∧ datEsseSimpliciter a h) ∧
  (∀ h a f, estHomo h →
    estAnima a → formaSubstantialisCorporis a h →
    f ≠ a → datEsseSimpliciter a h →
    ¬ formaSubstantialisCorporis f h ∧ (formaAccidentalisCorporis f h → ¬ O.formaSubstantialis f))

/--
@provenance st_id="I.q76.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Natura", "FormaSubstantialis", "Substantia", "Ratio"]
@english_summary "The intellective soul is fittingly (conveniens) united to a diverse, equably tempered human body proportioned to touch and sensory operations that serve intellectual cognition."
-/
def thesis_I_q76_a5 {U : Type}
    (M : OrdoModalis)
    (estHomo : U → Prop)
    (corpusTemperatumEtOrganicum : U → Prop)
    (proportioAdIntellectum : U → Prop)
    (proportioAdTactum : U → Prop) : Prop :=
  ∀ h, estHomo h →
    M.conveniens (corpusTemperatumEtOrganicum h ∧ proportioAdTactum h ∧ proportioAdIntellectum h) ∧
    corpusTemperatumEtOrganicum h ∧ proportioAdTactum h ∧ proportioAdIntellectum h

/--
@provenance st_id="I.q76.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "Accidens", "FormaAccidentalis", "Simpliciter", "SecundumQuid", "Esse"]
@english_summary "The soul is not united to the body through any accidental disposition mediating substantial esse simpliciter, although dispositions may precede union secundum quid in the order of generation."
-/
def thesis_I_q76_a6 {U : Type}
    (estHomo : U → Prop)
    (estAnima : U → Prop)
    (formaSubstantialisCorporis : U → U → Prop)
    (unitaSineMedioAccidentali : U → U → Prop)
    (dispositioPraecedit : QualifiedPred U RespectusAnimae) : Prop :=
  ∀ h a, estHomo h → estAnima a → formaSubstantialisCorporis a h →
    unitaSineMedioAccidentali a h ∧
    ¬ dispositioPraecedit.simpliciter h ∧
    dispositioPraecedit.secundumQuid RespectusAnimae.secundumViaGenerationis h

/--
@provenance st_id="I.q76.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["FormaSubstantialis", "Esse", "PerSe", "Simpliciter", "SecundumQuid"]
@english_summary "The soul is not united to the body through any intermediary body (corpus medium), because substantial form communicates esse immediately to its proper matter."
-/
def thesis_I_q76_a7 {U : Type}
    (estHomo : U → Prop)
    (estAnima : U → Prop)
    (formaSubstantialisCorporis : U → U → Prop)
    (unitaSineMedioCorporeo : U → U → Prop)
    (datEsseImmediate : U → U → Prop) : Prop :=
  ∀ h a, estHomo h → estAnima a → formaSubstantialisCorporis a h →
    unitaSineMedioCorporeo a h ∧ datEsseImmediate a h

/--
@provenance st_id="I.q76.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "Essentia", "Virtus", "Simpliciter", "SecundumQuid", "FormaSubstantialis"]
@english_summary "The soul is whole in every part of the body secundum totalitatem perfectionis et essentiae, yet not whole in every part secundum totalitatem virtutis (operative power) or quantitatis (dimensive quantity)."
-/
def thesis_I_q76_a8 {U : Type}
    (estAnima : U → Prop)
    (totaInQualibetParte : QualifiedPred U RespectusAnimae) : Prop :=
  ∀ a, estAnima a →
    totaInQualibetParte.secundumQuid RespectusAnimae.secundumEssentiam a ∧
    totaInQualibetParte.secundumQuid RespectusAnimae.secundumPerfectionem a ∧
    ¬ totaInQualibetParte.secundumQuid RespectusAnimae.secundumVirtutem a ∧
    ¬ totaInQualibetParte.secundumQuid RespectusAnimae.secundumQuantitatem a

/-! ## Quaestio 77: De Potentiis Animae in Generali (`I.q77.a1` - `I.q77.a8`) -/

/--
@provenance st_id="I.q77.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Esse", "ActusPrimus", "Accidens", "PotentiaPassiva", "Substantia"]
@english_summary "Unlike Actus Purus, the essence of a created soul is not identical with its operative powers, because the soul is in substantial act (actus primus) while remaining in potency to its operations."
-/
def thesis_I_q77_a1 {U Pot : Type}
    (O : OntologiaPrima U)
    (estAnima : U → Prop)
    (potentiaAnimae : U → Pot → Prop)
    (essentiaEstPotentia : U → Pot → Prop)
    (estActusPrimus : U → Prop)
    (estPropriumAccidens : Pot → Prop) : Prop :=
  (∀ g, O.gradus g = GradusEntis.actusPurusDeus → O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g) ∧
  (∀ a p, estAnima a → potentiaAnimae a p →
    estActusPrimus a ∧ ¬ essentiaEstPotentia a p ∧ estPropriumAccidens p)

/--
@provenance st_id="I.q77.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "Beatitudo", "Virtus", "Participatio", "Ratio"]
@english_summary "There must be multiple distinct powers in the human soul, because man attains his ultimate perfection (beatitudo) only through many diverse operations rather than a single act."
-/
def thesis_I_q77_a2 {U Pot : Type}
    (estAnima : U → Prop)
    (genusAnimae : U → GenusAnimae)
    (potentiaAnimae : U → Pot → Prop)
    (adBeatitudinemPluresOperationes : U → Prop) : Prop :=
  ∀ a, estAnima a → genusAnimae a = GenusAnimae.intellectiva →
    adBeatitudinemPluresOperationes a ∧
    ∃ p1 p2, potentiaAnimae a p1 ∧ potentiaAnimae a p2 ∧ p1 ≠ p2

/--
@provenance st_id="I.q77.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ratio", "Simpliciter", "SecundumQuid", "Virtus", "PerSe"]
@english_summary "The powers of the soul are distinguished by their acts and formal objects (secundum rationem obiecti formalis), whereas mere material difference of objects does not suffice to diversify powers."
-/
def thesis_I_q77_a3 {U Pot Act Obj : Type}
    (potentiaAnimae : U → Pot → Prop)
    (actusPotentiae : Pot → Act → Prop)
    (obiectumFormaleActus : Act → Obj → Prop)
    (obiectumRatio : Obj → Ratio)
    (distinguiturSecundum : QualifiedPred Pot RespectusAnimae) : Prop :=
  (∀ a p1 p2 act1 act2 o1 o2,
    potentiaAnimae a p1 → potentiaAnimae a p2 →
    actusPotentiae p1 act1 → actusPotentiae p2 act2 →
    obiectumFormaleActus act1 o1 → obiectumFormaleActus act2 o2 →
    obiectumRatio o1 ≠ obiectumRatio o2 →
    act1 ≠ act2 ∧ p1 ≠ p2) ∧
  (∀ a p, potentiaAnimae a p →
    distinguiturSecundum.secundumQuid RespectusAnimae.secundumObiectumFormale p ∧
    ¬ distinguiturSecundum.secundumQuid RespectusAnimae.secundumObiectumMateriale p)

/--
@provenance st_id="I.q77.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Motus", "Ratio", "Virtus", "SecundumSe"]
@english_summary "Among the powers of the soul there is a threefold natural order: order of natural perfection (intellective > sensitive > vegetative), order of temporal generation (the reverse), and order of objects."
-/
def thesis_I_q77_a4 {U Pot : Type}
    (potentiaAnimae : U → Pot → Prop)
    (genusPotentiae : Pot → GenusPotentiae)
    (priorIn : OrdoPotentiarum → Pot → Pot → Prop) : Prop :=
  ∀ a pI pS pV,
    potentiaAnimae a pI → genusPotentiae pI = GenusPotentiae.intellectiva →
    potentiaAnimae a pS → genusPotentiae pS = GenusPotentiae.sensitiva →
    potentiaAnimae a pV → genusPotentiae pV = GenusPotentiae.vegetativa →
    priorIn OrdoPotentiarum.ordoPerfectionisNaturae pI pS ∧
    priorIn OrdoPotentiarum.ordoPerfectionisNaturae pS pV ∧
    priorIn OrdoPotentiarum.ordoGenerationisTemporis pV pS ∧
    priorIn OrdoPotentiarum.ordoGenerationisTemporis pS pI

/--
@provenance st_id="I.q77.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Anima", "Substantia", "PerSe", "Accidens", "SecundumQuid"]
@english_summary "Powers exercised without a corporeal organ (such as intellect) reside in the soul alone as their subject, whereas vegetative and sensitive powers reside in the soul-body composite (coniunctum), though rooted in the soul."
-/
def thesis_I_q77_a5 {U Pot : Type}
    (potentiaAnimae : U → Pot → Prop)
    (genusPotentiae : Pot → GenusPotentiae)
    (subiectum : Pot → SubiectumPotentiae)
    (radicataInAnima : Pot → Prop) : Prop :=
  ∀ a p, potentiaAnimae a p →
    radicataInAnima p ∧
    (genusPotentiae p = GenusPotentiae.intellectiva →
      subiectum p = SubiectumPotentiae.animaSola) ∧
    ((genusPotentiae p = GenusPotentiae.vegetativa ∨ genusPotentiae p = GenusPotentiae.sensitiva) →
      subiectum p = SubiectumPotentiae.coniunctumAnimaEtCorpus)

/--
@provenance st_id="I.q77.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Essentia", "Accidens", "Natura", "PerSe", "Substantia"]
@english_summary "All powers of the soul flow (emanant) from the essence of the soul by natural resultance as its proper accidents, not by physical transmutation."
-/
def thesis_I_q77_a6 {U Pot : Type}
    (estAnima : U → Prop)
    (potentiaAnimae : U → Pot → Prop)
    (emanatPerResultantiamNaturalem : U → Pot → Prop)
    (estPropriumAccidens : Pot → Prop)
    (perTransmutationem : U → Pot → Prop) : Prop :=
  ∀ a p, estAnima a → potentiaAnimae a p →
    estPropriumAccidens p ∧ emanatPerResultantiamNaturalem a p ∧ ¬ perTransmutationem a p

/--
@provenance st_id="I.q77.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Virtus", "PerSe", "SecundumQuid", "Motus"]
@english_summary "One power arises from another according to the order of natural perfection (higher powers are principles of lower powers), whereas in the order of temporal generation the lower powers precede the higher secundum quid."
-/
def thesis_I_q77_a7 {U Pot : Type}
    (potentiaAnimae : U → Pot → Prop)
    (genusPotentiae : Pot → GenusPotentiae)
    (oriturExSecundumNaturam : Pot → Pot → Prop)
    (priorIn : OrdoPotentiarum → Pot → Pot → Prop) : Prop :=
  ∀ a pI pS pV,
    potentiaAnimae a pI → genusPotentiae pI = GenusPotentiae.intellectiva →
    potentiaAnimae a pS → genusPotentiae pS = GenusPotentiae.sensitiva →
    potentiaAnimae a pV → genusPotentiae pV = GenusPotentiae.vegetativa →
    oriturExSecundumNaturam pS pI ∧
    oriturExSecundumNaturam pV pS ∧
    priorIn OrdoPotentiarum.ordoGenerationisTemporis pV pS ∧
    priorIn OrdoPotentiarum.ordoGenerationisTemporis pS pI

/--
@provenance st_id="I.q77.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["AnimaSeparata", "Virtus", "Essentia", "PerSe", "SecundumQuid"]
@english_summary "In the separated soul (anima separata), powers having the soul alone as subject (intellect) remain actually, whereas powers belonging to the composite (vegetative and sensitive) remain only virtually in their root."
-/
def thesis_I_q77_a8 {U Pot : Type}
    (potentiaAnimae : U → Pot → Prop)
    (subiectum : Pot → SubiectumPotentiae)
    (permanentiaIn : StatusAnimae → Pot → ModusPermanentiae) : Prop :=
  ∀ a p, potentiaAnimae a p →
    (subiectum p = SubiectumPotentiae.animaSola →
      permanentiaIn StatusAnimae.animaSeparata p = ModusPermanentiae.actualiter) ∧
    (subiectum p = SubiectumPotentiae.coniunctumAnimaEtCorpus →
      permanentiaIn StatusAnimae.animaSeparata p = ModusPermanentiae.virtualiterInRadice)

/-! ## Quaestio 78: De Potentiis Animae in Speciali (`I.q78.a1` - `I.q78.a4`) -/

/--
@provenance st_id="I.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Natura", "Virtus", "Ratio", "Motus", "Intentio"]
@english_summary "There are five genera of powers in the soul (vegetative, sensitive, appetitive, locomotive, intellective), distinguished by universality of object and mode of operation. Non-bijective disputatio explicitly encodes 4 objections, 2 explicit ad-replies (RES_1->OBJ_3, RES_2->OBJ_4), and 2 objections answered directly in the respondeo (OBJ_1, OBJ_2)."
-/
def thesis_I_q78_a1 {U Pot : Type}
    (estAnima : U → Prop)
    (genusAnimae : U → GenusAnimae)
    (potentiaAnimae : U → Pot → Prop)
    (genusPotentiae : Pot → GenusPotentiae)
    (disp : DisputatioQ78A1) : Prop :=
  (∀ a, estAnima a → genusAnimae a = GenusAnimae.intellectiva →
    ∀ g : GenusPotentiae, ∃ p : Pot, potentiaAnimae a p ∧ genusPotentiae p = g) ∧
  (disp.resTarget ResQ78A1.res1 = ObjQ78A1.obj3 ∧
   disp.resTarget ResQ78A1.res2 = ObjQ78A1.obj4 ∧
   disp.resGenus ResQ78A1.res1 = GenusResponsionis.refutedPremise ∧
   disp.resGenus ResQ78A1.res2 = GenusResponsionis.refutedPremise ∧
   disp.objLocus ObjQ78A1.obj1 = LocusResponsionis.inCorpore ∧
   disp.objLocus ObjQ78A1.obj2 = LocusResponsionis.inCorpore ∧
   disp.objLocus ObjQ78A1.obj3 = LocusResponsionis.inAd ∧
   disp.objLocus ObjQ78A1.obj4 = LocusResponsionis.inAd ∧
   disp.directHandled ObjQ78A1.obj1 ∧
   disp.directHandled ObjQ78A1.obj2 ∧
   (∀ o : ObjQ78A1,
     (∃ r : ResQ78A1, disp.resTarget r = o) ∨
     (disp.objLocus o = LocusResponsionis.inCorpore ∧ disp.directHandled o)) ∧
   (¬ ∃ f : ResQ78A1 → ObjQ78A1, ∀ o : ObjQ78A1, ∃ r : ResQ78A1, f r = o))

/--
@provenance st_id="I.q78.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Natura", "Virtus", "Motus", "Ratio"]
@english_summary "The vegetative soul is fittingly divided into three ordered powers: nutritive (preserving existence), augmentative (attaining due quantity), and generative (communicating specific existence to another)."
-/
def thesis_I_q78_a2 {U Pot : Type}
    (estAnima : U → Prop)
    (potentiaAnimae : U → Pot → Prop)
    (genusPotentiae : Pot → GenusPotentiae)
    (parsVegetativa : Pot → Option ParsVegetativa)
    (finisVegetativus : ParsVegetativa → FinisVegetativus)
    (superiorVegetativa : ParsVegetativa → ParsVegetativa → Prop) : Prop :=
  (finisVegetativus ParsVegetativa.nutritiva = FinisVegetativus.conservatioEssendi ∧
   finisVegetativus ParsVegetativa.augmentativa = FinisVegetativus.acquisitioQuantitatis ∧
   finisVegetativus ParsVegetativa.generativa = FinisVegetativus.communicatioSpeciei) ∧
  (superiorVegetativa ParsVegetativa.generativa ParsVegetativa.augmentativa ∧
   superiorVegetativa ParsVegetativa.augmentativa ParsVegetativa.nutritiva) ∧
  (∀ a, estAnima a →
    ∀ pv : ParsVegetativa, ∃ p : Pot,
      potentiaAnimae a p ∧
      genusPotentiae p = GenusPotentiae.vegetativa ∧
      parsVegetativa p = some pv)

/--
@provenance st_id="I.q78.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intentio", "Ratio", "Motus", "SecundumQuid", "Virtus"]
@english_summary "The five exterior senses (sight, hearing, smell, taste, touch) are properly distinguished by the hierarchy of spiritual versus natural immutation of the sensory organ and object."
-/
def thesis_I_q78_a3 {U Pot : Type}
    (estAnima : U → Prop)
    (potentiaAnimae : U → Pot → Prop)
    (genusPotentiae : Pot → GenusPotentiae)
    (sensusExterior : Pot → Option SensusExterior)
    (immutatioOrgani : SensusExterior → ModusImmutationis)
    (obiectumSensus : SensusExterior → Ratio) : Prop :=
  (immutatioOrgani SensusExterior.visus = ModusImmutationis.immutatioSpiritualis ∧
   immutatioOrgani SensusExterior.tactus = ModusImmutationis.immutatioNaturalis ∧
   immutatioOrgani SensusExterior.gustus = ModusImmutationis.immutatioNaturalis) ∧
  (∀ s1 s2 : SensusExterior, s1 ≠ s2 → obiectumSensus s1 ≠ obiectumSensus s2) ∧
  (∀ a, estAnima a →
    ∀ se : SensusExterior, ∃ p : Pot,
      potentiaAnimae a p ∧
      genusPotentiae p = GenusPotentiae.sensitiva ∧
      sensusExterior p = some se)

/--
@provenance st_id="I.q78.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intentio", "Virtus", "Habitus", "Ratio", "SecundumQuid"]
@english_summary "The four interior senses are suitably distinguished by reception versus retention and by sensible forms versus non-sensated intentions (intentio): sensus communis, phantasia/imaginatio, aestimativa/cogitativa, and memorativa."
-/
def thesis_I_q78_a4 {U Pot : Type}
    (estAnima : U → Prop)
    (potentiaAnimae : U → Pot → Prop)
    (genusPotentiae : Pot → GenusPotentiae)
    (sensusInterior : Pot → Option SensusInterior)
    (contentum : SensusInterior → ContentumSensibile)
    (functio : SensusInterior → FunctioSensitiva) : Prop :=
  (contentum SensusInterior.sensusCommunis = ContentumSensibile.formaSensata ∧
   functio SensusInterior.sensusCommunis = FunctioSensitiva.receptio) ∧
  (contentum SensusInterior.phantasiaImaginatio = ContentumSensibile.formaSensata ∧
   functio SensusInterior.phantasiaImaginatio = FunctioSensitiva.retentio) ∧
  (contentum SensusInterior.aestimativaCogitativa = ContentumSensibile.intentioInsensata ∧
   functio SensusInterior.aestimativaCogitativa = FunctioSensitiva.receptio) ∧
  (contentum SensusInterior.memorativa = ContentumSensibile.intentioInsensata ∧
   functio SensusInterior.memorativa = FunctioSensitiva.retentio) ∧
  (∀ a, estAnima a →
    ∀ si : SensusInterior, ∃ p : Pot,
      potentiaAnimae a p ∧
      genusPotentiae p = GenusPotentiae.sensitiva ∧
      sensusInterior p = some si)

/-! ## Master Specification Bundle: `SpecI_Q75_Q78_DeHomine` -/

/-- Complete specification bundle covering all 27 articles of `ST I, qq. 75-78` (`De Homine`). -/
structure SpecI_Q75_Q78_DeHomine (U : Type) where
  Pot : Type
  Act : Type
  Obj : Type

  O : OntologiaPrima U
  M : OrdoModalis

  -- Quaestio 75 predicates
  estAnima                       : U → Prop
  estHomo                        : U → Prop
  estAngelus                     : U → Prop
  genusAnimae                    : U → GenusAnimae
  estPrincipiumVitaePrimum       : U → Prop
  estCorpus                      : U → Prop
  corpusPred                     : QualifiedPred U RespectusAnimae
  operaturPerSeSineOrgano        : U → Prop
  subsistensPerSe                : U → Prop
  habetEssePerSe                 : U → Prop
  dependetAOrganoCorporeo        : U → Prop
  estCompositumExAnimaEtCorpore  : U → Prop
  animaPartemHominis             : U → U → Prop
  suppositumSentit               : U → Prop
  compositaExMateriaEtForma      : U → Prop
  recipitFormasImmaterialiter    : U → Prop
  compositioEssentiaeEtEsse      : U → Prop
  habetContrarium                : U → Prop
  corruptibilisPerSe             : U → Prop
  corruptibilisPerAccidens       : U → Prop
  incorruptibilis                : U → Prop
  naturaliterUnibilisCorpori     : U → Prop
  eiusdemSpeciei                 : U → U → Prop

  -- Quaestio 76 predicates & non-bijective Disputatio map
  formaSubstantialisCorporis     : U → U → Prop
  formaAccidentalisCorporis      : U → U → Prop
  hicHomoIntelligitPer           : U → U → Prop
  individuataPerMateriamSignatam : U → U → Prop
  continetVirtualiter            : U → GenusAnimae → Prop
  datEsseSimpliciter             : U → U → Prop
  corpusTemperatumEtOrganicum    : U → Prop
  proportioAdIntellectum         : U → Prop
  proportioAdTactum              : U → Prop
  unitaSineMedioAccidentali      : U → U → Prop
  dispositioPraecedit            : QualifiedPred U RespectusAnimae
  unitaSineMedioCorporeo         : U → U → Prop
  datEsseImmediate               : U → U → Prop
  totaInQualibetParte            : QualifiedPred U RespectusAnimae
  dispQ76A1                      : DisputatioQ76A1

  -- Quaestio 77 predicates
  potentiaAnimae                 : U → Pot → Prop
  essentiaEstPotentia            : U → Pot → Prop
  estActusPrimus                 : U → Prop
  estPropriumAccidens            : Pot → Prop
  adBeatitudinemPluresOperationes : U → Prop
  actusPotentiae                 : Pot → Act → Prop
  obiectumFormaleActus           : Act → Obj → Prop
  obiectumRatio                  : Obj → Ratio
  distinguiturSecundum           : QualifiedPred Pot RespectusAnimae
  genusPotentiae                 : Pot → GenusPotentiae
  priorIn                        : OrdoPotentiarum → Pot → Pot → Prop
  subiectum                      : Pot → SubiectumPotentiae
  radicataInAnima                : Pot → Prop
  emanatPerResultantiamNaturalem : U → Pot → Prop
  perTransmutationem             : U → Pot → Prop
  oriturExSecundumNaturam        : Pot → Pot → Prop
  permanentiaIn                  : StatusAnimae → Pot → ModusPermanentiae

  -- Quaestio 78 predicates & non-bijective Disputatio map
  dispQ78A1                      : DisputatioQ78A1
  parsVegetativa                 : Pot → Option ParsVegetativa
  finisVegetativus               : ParsVegetativa → FinisVegetativus
  superiorVegetativa             : ParsVegetativa → ParsVegetativa → Prop
  sensusExterior                 : Pot → Option SensusExterior
  immutatioOrgani                : SensusExterior → ModusImmutationis
  obiectumSensus                 : SensusExterior → Ratio
  sensusInterior                 : Pot → Option SensusInterior
  contentum                      : SensusInterior → ContentumSensibile
  functio                        : SensusInterior → FunctioSensitiva

  -- Article theses (27/27)
  t_I_q75_a1 : thesis_I_q75_a1 O estAnima estPrincipiumVitaePrimum estCorpus corpusPred
  t_I_q75_a2 : thesis_I_q75_a2 estAnima genusAnimae estCorpus operaturPerSeSineOrgano subsistensPerSe habetEssePerSe
  t_I_q75_a3 : thesis_I_q75_a3 estAnima genusAnimae operaturPerSeSineOrgano subsistensPerSe dependetAOrganoCorporeo
  t_I_q75_a4 : thesis_I_q75_a4 estAnima estHomo estCompositumExAnimaEtCorpore animaPartemHominis suppositumSentit
  t_I_q75_a5 : thesis_I_q75_a5 O estAnima genusAnimae compositaExMateriaEtForma recipitFormasImmaterialiter compositioEssentiaeEtEsse
  t_I_q75_a6 : thesis_I_q75_a6 O estAnima genusAnimae subsistensPerSe habetContrarium corruptibilisPerSe corruptibilisPerAccidens incorruptibilis
  t_I_q75_a7 : thesis_I_q75_a7 O estAnima genusAnimae estAngelus naturaliterUnibilisCorpori eiusdemSpeciei

  t_I_q76_a1 : thesis_I_q76_a1 O estHomo estAnima genusAnimae formaSubstantialisCorporis hicHomoIntelligitPer dispQ76A1
  t_I_q76_a2 : thesis_I_q76_a2 estHomo estAnima genusAnimae formaSubstantialisCorporis individuataPerMateriamSignatam
  t_I_q76_a3 : thesis_I_q76_a3 estHomo estAnima genusAnimae formaSubstantialisCorporis continetVirtualiter
  t_I_q76_a4 : thesis_I_q76_a4 O estHomo estAnima genusAnimae formaSubstantialisCorporis formaAccidentalisCorporis datEsseSimpliciter
  t_I_q76_a5 : thesis_I_q76_a5 M estHomo corpusTemperatumEtOrganicum proportioAdIntellectum proportioAdTactum
  t_I_q76_a6 : thesis_I_q76_a6 estHomo estAnima formaSubstantialisCorporis unitaSineMedioAccidentali dispositioPraecedit
  t_I_q76_a7 : thesis_I_q76_a7 estHomo estAnima formaSubstantialisCorporis unitaSineMedioCorporeo datEsseImmediate
  t_I_q76_a8 : thesis_I_q76_a8 estAnima totaInQualibetParte

  t_I_q77_a1 : thesis_I_q77_a1 O estAnima potentiaAnimae essentiaEstPotentia estActusPrimus estPropriumAccidens
  t_I_q77_a2 : thesis_I_q77_a2 estAnima genusAnimae potentiaAnimae adBeatitudinemPluresOperationes
  t_I_q77_a3 : thesis_I_q77_a3 potentiaAnimae actusPotentiae obiectumFormaleActus obiectumRatio distinguiturSecundum
  t_I_q77_a4 : thesis_I_q77_a4 potentiaAnimae genusPotentiae priorIn
  t_I_q77_a5 : thesis_I_q77_a5 potentiaAnimae genusPotentiae subiectum radicataInAnima
  t_I_q77_a6 : thesis_I_q77_a6 estAnima potentiaAnimae emanatPerResultantiamNaturalem estPropriumAccidens perTransmutationem
  t_I_q77_a7 : thesis_I_q77_a7 potentiaAnimae genusPotentiae oriturExSecundumNaturam priorIn
  t_I_q77_a8 : thesis_I_q77_a8 potentiaAnimae subiectum permanentiaIn

  t_I_q78_a1 : thesis_I_q78_a1 estAnima genusAnimae potentiaAnimae genusPotentiae dispQ78A1
  t_I_q78_a2 : thesis_I_q78_a2 estAnima potentiaAnimae genusPotentiae parsVegetativa finisVegetativus superiorVegetativa
  t_I_q78_a3 : thesis_I_q78_a3 estAnima potentiaAnimae genusPotentiae sensusExterior immutatioOrgani obiectumSensus
  t_I_q78_a4 : thesis_I_q78_a4 estAnima potentiaAnimae genusPotentiae sensusInterior contentum functio

end FormalSumma.BlindA.I_Q75_Q78_DeHomine
