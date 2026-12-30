import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality

/-!
@provenance st_id="II-II.q141.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Vitium", "Ratio", "Natura", "Motus", "Iustitia", "Simpliciter", "Voluntarium", "Possibile", "SecundumSe", "Conveniens", "Verecundia", "Honestas"]
@english_summary "Pure specification-only BlindB module for ST II-II qq. 141-145 (De Temperantia, its opposing vices, parts, verecundia, and honestas; 21 articles)."
-/
namespace FormalSumma.BlindB.II_II_Q141_Q145_DeTemperantia

open FormalSumma.Kernel

/-- Qualification aspects for Scholastic *distinguo* predicates in qq. 141-145. -/
inductive RespectusTemperantiae where
  | utConditioOmnisVirtutis
  | utVirtusSpecialisCircaTactum
  | utHabitusPerfectus
  | utPassioLaudabilis
  | quoadMateriam
  | quoadVoluntarium
  | secundumActumActualem
  | secundumDispositionemHypotheticam
  | secundumSubjectum
  | secundumRationem
  deriving DecidableEq, Repr

/-- Sensory domains referenced in the delimitation of temperance's proper object. -/
inductive Sensus where
  | tactus
  | gustusUtTactus
  | gustusUtCognitioSaporis
  | olfactus
  | auditus
  | visus
  deriving DecidableEq, Repr

/-- Taxonomy of the three kinds of parts assigned to a cardinal virtue (`II-II.q143.a1`). -/
inductive GenusPartis where
  | integralis
  | subiectiva
  | potentialis
  deriving DecidableEq, Repr

/-- Named parts of temperance treated in `II-II.q143.a1` (and qq. 144-145). -/
inductive ParsTemperantiae where
  | verecundia
  | honestas
  | abstinentia
  | sobrietas
  | castitas
  | pudicitia
  | continentia
  | humilitas
  | mansuetudo
  | clementia
  | modestia
  deriving DecidableEq, Repr

/-- Threefold division of the human good (`II-II.q145.a3`). -/
inductive RatioBoni where
  | honestum
  | utile
  | delectabile
  deriving DecidableEq, Repr

/-- Cardinal virtues compared for relative excellence (`II-II.q141.a8`). -/
inductive VirtusCardinalis where
  | prudentia
  | iustitia
  | fortitudo
  | temperantia
  deriving DecidableEq, Repr

/-- Epistemic/rhetorical classification of a *Disputatio* reply edge. -/
inductive StatusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Objections of `II-II.q141.a1` (*Utrum temperantia sit virtus*). -/
inductive Obj_q141_a1 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Replies (*ad*) of `II-II.q141.a1` (*Utrum temperantia sit virtus*). -/
inductive Res_q141_a1 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Explicit many-to-many *Disputatio* graph for non-bijective article `II-II.q141.a1`:
`RES_1 -> OBJ_1`, `RES_2 -> OBJ_1, OBJ_2, OBJ_3`, `RES_3 -> OBJ_3`. -/
def disputatio_q141_a1_links (r : Res_q141_a1) (o : Obj_q141_a1) : Prop :=
  (r = .res1 ∧ o = .obj1) ∨
  (r = .res2 ∧ (o = .obj1 ∨ o = .obj2 ∨ o = .obj3)) ∨
  (r = .res3 ∧ o = .obj3)

/-- Status annotation on each active edge of `II-II.q141.a1` (all `REFUTED_PREMISE`). -/
def disputatio_q141_a1_status (r : Res_q141_a1) (o : Obj_q141_a1) : Option StatusResponsionis :=
  match r, o with
  | .res1, .obj1 => some .refutedPremise
  | .res2, .obj1 => some .refutedPremise
  | .res2, .obj2 => some .refutedPremise
  | .res2, .obj3 => some .refutedPremise
  | .res3, .obj3 => some .refutedPremise
  | _, _ => none

/-- Witness that the `II-II.q141.a1` reply-to-objection mapping is strictly many-to-many (non-bijective). -/
def disputatio_q141_a1_nonBijective : Prop :=
  (∃ r o1 o2, o1 ≠ o2 ∧ disputatio_q141_a1_links r o1 ∧ disputatio_q141_a1_links r o2) ∧
  (∃ o r1 r2, r1 ≠ r2 ∧ disputatio_q141_a1_links r1 o ∧ disputatio_q141_a1_links r2 o)

/-- Domain specification capturing the ontology, distinctions, virtues, vices, and parts
of `ST II-II, qq. 141-145` (`De Temperantia`). -/
structure SpecII_II_Q141_Q145_DeTemperantia (U : Type) where
  ordoModalis : OrdoModalis

  -- Core virtue, vice, passion, and motion predicates
  estTemperantia : U → Prop
  estVirtus : QualifiedPred U RespectusTemperantiae
  estVirtusSpecialis : QualifiedPred U RespectusTemperantiae
  estVirtusCardinalis : U → Prop
  estVitium : U → Prop
  estPassioLaudabilis : U → Prop
  estHabitusBonus : U → Prop
  inclinatAdBonumRationis : U → Prop
  moderatMotusContraRationem : U → Prop
  contraOrdinemNaturalem : U → Prop
  naturaDelectationemOrdinaAdNecessaria : U → Prop
  actusEstHumanus : U → GenusActus

  -- Proper object and sensory domain of temperance
  circaConcupiscentias : U → Prop
  circaDelectationes : U → Prop
  circaTristitiasConsequentes : U → Prop
  estPropriumObiectumPrimarium : U → Sensus → Prop
  participatSecundario : U → Sensus → Prop
  sensusNecessariusAdConservationem : Sensus → Prop

  -- Rule and mean of temperance
  regulaEstNecessitasVitaePraesentis : U → Prop
  mediumEst : U → MediumVirtutis
  conservatIndividuumEtSpeciem : U → Prop
  congruensRationiRectae : U → Prop

  -- Cardinal status and hierarchy of virtues
  ordinatInDifficillimis : U → Prop
  modusRedundatInAlias : U → Prop
  adBonumCommune : VirtusCardinalis → Prop
  adBonumPrivatum : VirtusCardinalis → Prop
  magisPotissima : VirtusCardinalis → VirtusCardinalis → Prop
  minimaInterCardinales : VirtusCardinalis → Prop

  -- Opposing vices: insensibility, intemperance, cowardice
  estInsensibilitas : U → Prop
  estIntemperantia : U → Prop
  estTimiditas : U → Prop
  estVitiumPuerile : U → Prop
  similisPueriIndisciplinati : U → Prop
  crescitSineRefrenatione : U → Prop
  maximeOpprobriosum : U → Prop
  obscuratLumenRationis : U → Prop
  assimilaBrutisAnimalibus : U → Prop
  graviorComparate : RespectusTemperantiae → U → U → Prop
  magisVoluntarium : U → Prop
  fugaPericuliMaximi : U → Prop

  -- Parts of temperance (q143)
  genusPartis : ParsTemperantiae → GenusPartis
  estParsTemperantiae : ParsTemperantiae → Prop
  parsCorrespondens : ParsTemperantiae → U → Prop

  -- Verecundia / shamefacedness (q144)
  estVerecundia : U → Prop
  timorTurpitudinis : U → Prop
  circaActumTurpemVoluntarium : U → Prop
  turpitudoExDefectu : U → Prop
  reprobatioABoniPropinquis : U → U → Prop
  magisVerecundaturDe : U → U → U → Prop
  propinquiorVelMaiorAuctoritas : U → U → U → Prop
  estVirtuosus : U → Prop
  habetActumTurpem : U → Prop
  potestVerecundari : QualifiedPred U RespectusTemperantiae
  recederetATurpitudineSiAccideret : U → Prop

  -- Honestas, spiritual beauty, and triad honestum/utile/delectabile (q145)
  estHonestas : U → Prop
  decorSpiritualis : U → Prop
  proportioEtClaritasRationis : U → Prop
  statusHonorabilis : U → Prop
  analogiaHonestatis : AnalogiaEntis
  distinctioHonestasVirtus : DistinctioReEtRatione U
  distinctioBonorum : DistinctioReEtRatione RatioBoni
  appetiturSecundumSe : RatioBoni → Prop
  appetiturUtMedium : RatioBoni → Prop
  estQuiesAppetitus : RatioBoni → Prop
  causaHonestatisAdTemperantiam : CausalitasModus
  principaleOppositumDecorisEstIntemperantia : Prop

/-!
@provenance st_id="II-II.q141.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Motus", "Natura", "Ratio", "BonumRationis", "RefutatioPraemissae"]
@english_summary "Temperance is a virtue because it restrains passions attracting man contrary to reason and inclines him to the good of reason according to nature; its Disputatio reply graph is explicitly non-bijective (RES_1->OBJ_1, RES_2->OBJ_1/2/3, RES_3->OBJ_3)."
-/
def thesis_II_II_q141_a1 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  (∀ t, S.estTemperantia t →
    S.moderatMotusContraRationem t ∧
    S.inclinatAdBonumRationis t ∧
    S.estVirtus.simpliciter t) ∧
  disputatio_q141_a1_nonBijective ∧
  (∀ r o, disputatio_q141_a1_links r o →
    disputatio_q141_a1_status r o = some .refutedPremise)

/-!
@provenance st_id="II-II.q141.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "VirtusSpecialis", "Moderatio", "Simpliciter", "SecundumQuid"]
@english_summary "Taken broadly as moderation, temperance is a general condition of every virtue; restricted to the strongest desires and pleasures (those of touch), it is a special virtue."
-/
def thesis_II_II_q141_a2 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ t, S.estTemperantia t →
    S.estVirtus.secundumQuid .utConditioOmnisVirtutis t ∧
    S.estVirtusSpecialis.simpliciter t ∧
    S.estVirtusSpecialis.secundumQuid .utVirtusSpecialisCircaTactum t

/-!
@provenance st_id="II-II.q141.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Concupiscentia", "Delectatio", "Tristitia", "Motus"]
@english_summary "Temperance is properly about desires and pleasures, and consequently about the sorrows that arise from the absence of such pleasures."
-/
def thesis_II_II_q141_a3 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ t, S.estTemperantia t →
    S.circaConcupiscentias t ∧
    S.circaDelectationes t ∧
    S.circaTristitiasConsequentes t

/-!
@provenance st_id="II-II.q141.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Delectatio", "Tactus", "Natura", "PerSe"]
@english_summary "Temperance is primarily and properly about desires and pleasures of touch, which accompany operations most natural for the preservation of life; other senses participate only secondarily in relation to touch."
-/
def thesis_II_II_q141_a4 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ t, S.estTemperantia t →
    S.estPropriumObiectumPrimarium t .tactus ∧
    S.sensusNecessariusAdConservationem .tactus ∧
    (∀ s, s ≠ .tactus → s ≠ .gustusUtTactus → ¬ S.estPropriumObiectumPrimarium t s) ∧
    (S.participatSecundario t .olfactus ∨ S.participatSecundario t .visus ∨ S.participatSecundario t .auditus)

/-!
@provenance st_id="II-II.q141.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Gustus", "Tactus", "Delectatio", "SecundumSe"]
@english_summary "Temperance concerns pleasures of taste not insofar as taste is a cognition of flavors, but insofar as taste is a certain kind of touch ordered to nourishment."
-/
def thesis_II_II_q141_a5 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ t, S.estTemperantia t →
    S.estPropriumObiectumPrimarium t .gustusUtTactus ∧
    ¬ S.estPropriumObiectumPrimarium t .gustusUtCognitioSaporis ∧
    S.sensusNecessariusAdConservationem .gustusUtTactus

/-!
@provenance st_id="II-II.q141.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["RegulaTemperantiae", "NecessitasVitaePraesentis", "MediumRationis", "Conveniens", "Ratio"]
@english_summary "The rule and rational mean of temperance are taken from the need of the present life, in fittingness with right reason and the preservation of individual and species."
-/
def thesis_II_II_q141_a6 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ t, S.estTemperantia t →
    S.regulaEstNecessitasVitaePraesentis t ∧
    S.mediumEst t = .mediumRationis ∧
    S.conservatIndividuumEtSpeciem t ∧
    S.ordoModalis.conveniens (S.congruensRationiRectae t)

/-!
@provenance st_id="II-II.q141.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusCardinalis", "Temperantia", "Moderatio", "Virtus"]
@english_summary "Temperance is a cardinal virtue because it realizes moderation in the most difficult natural impulses and its mode of restraint redounds to the other virtues."
-/
def thesis_II_II_q141_a7 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ t, S.estTemperantia t →
    S.estVirtusCardinalis t ∧
    S.ordinatInDifficillimis t ∧
    S.modusRedundatInAlias t

/-!
@provenance st_id="II-II.q141.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "PotissimaVirtutum", "BonumCommune", "Iustitia", "Prudentia", "Fortitudo"]
@english_summary "Temperance is not the greatest of the virtues; because the common good surpasses the private good, prudence, justice, and fortitude exceed temperance, making it the least among the cardinal virtues."
-/
def thesis_II_II_q141_a8 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.minimaInterCardinales .temperantia ∧
  S.adBonumPrivatum .temperantia ∧
  S.adBonumCommune .iustitia ∧
  S.magisPotissima .prudentia .temperantia ∧
  S.magisPotissima .iustitia .temperantia ∧
  S.magisPotissima .fortitudo .temperantia ∧
  ¬ S.magisPotissima .temperantia .iustitia

/-!
@provenance st_id="II-II.q142.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Insensibilitas", "Vitium", "OrdoNaturalis", "Natura", "Delectatio"]
@english_summary "Whatever is contrary to the natural order is vicious; since nature attaches pleasure to operations necessary for preserving life, insensibility rejecting such pleasures below reason is a vice."
-/
def thesis_II_II_q142_a1 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ x, S.estInsensibilitas x →
    S.naturaDelectationemOrdinaAdNecessaria x ∧
    S.contraOrdinemNaturalem x ∧
    S.estVitium x

/-!
@provenance st_id="II-II.q142.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intemperantia", "VitiumPuerile", "Concupiscentia", "Ratio", "Vitium"]
@english_summary "Intemperance is called a childish vice in two ways: it resembles the unruly desires of a child lacking rational restraint, and like an unchecked child it grows stronger the more it is indulged."
-/
def thesis_II_II_q142_a2 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ x, S.estIntemperantia x →
    S.estVitiumPuerile x ∧
    S.similisPueriIndisciplinati x ∧
    S.crescitSineRefrenatione x

/-!
@provenance st_id="II-II.q142.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timiditas", "Intemperantia", "Voluntarium", "Vitium", "Simpliciter", "SecundumQuid"]
@english_summary "Compared by matter and the gravity of the danger fled, cowardice is a greater vice than intemperance; compared by voluntariness and personal culpability, intemperance is more voluntary and blameworthy."
-/
def thesis_II_II_q142_a3 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ timid intemp, S.estTimiditas timid → S.estIntemperantia intemp →
    S.fugaPericuliMaximi timid ∧
    S.graviorComparate .quoadMateriam timid intemp ∧
    S.magisVoluntarium intemp ∧
    S.graviorComparate .quoadVoluntarium intemp timid

/-!
@provenance st_id="II-II.q142.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intemperantia", "Opprobrium", "Ratio", "Vitium", "DignitasHumana"]
@english_summary "Intemperance is the most disgraceful of vices because it attaches man to bodily pleasures shared with brute animals and obscures the light of reason in which human honor consists."
-/
def thesis_II_II_q142_a4 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ x, S.estIntemperantia x →
    S.maximeOpprobriosum x ∧
    S.obscuratLumenRationis x ∧
    S.assimilaBrutisAnimalibus x

/-!
@provenance st_id="II-II.q143.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PartesTemperantiae", "PartesIntegrales", "PartesSubiectivae", "PartesPotentiales", "Verecundia", "Honestas"]
@english_summary "The parts of temperance are rightly assigned in three kinds: integral (verecundia, honestas), subjective (abstinentia, sobrietas, castitas, pudicitia), and potential (continentia, humilitas, mansuetudo, clementia, modestia)."
-/
def thesis_II_II_q143_a1 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  (∀ p, S.estParsTemperantiae p) ∧
  S.genusPartis .verecundia = .integralis ∧
  S.genusPartis .honestas = .integralis ∧
  S.genusPartis .abstinentia = .subiectiva ∧
  S.genusPartis .sobrietas = .subiectiva ∧
  S.genusPartis .castitas = .subiectiva ∧
  S.genusPartis .pudicitia = .subiectiva ∧
  S.genusPartis .continentia = .potentialis ∧
  S.genusPartis .humilitas = .potentialis ∧
  S.genusPartis .mansuetudo = .potentialis ∧
  S.genusPartis .clementia = .potentialis ∧
  S.genusPartis .modestia = .potentialis

/-!
@provenance st_id="II-II.q144.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Virtus", "Passio", "Habitus", "Simpliciter", "SecundumQuid"]
@english_summary "Strictly speaking, shamefacedness is a praiseworthy passion (fear of disgrace) rather than a perfect habitual virtue; broadly speaking, it is reckoned with virtue as an integral part of temperance."
-/
def thesis_II_II_q144_a1 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ v, S.estVerecundia v →
    S.estPassioLaudabilis v ∧
    ¬ S.estHabitusBonus v ∧
    ¬ S.estVirtus.simpliciter v ∧
    S.estVirtus.secundumQuid .utPassioLaudabilis v ∧
    S.parsCorrespondens .verecundia v

/-!
@provenance st_id="II-II.q144.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Turpitudo", "Voluntarium", "ActusHumanus", "Timor"]
@english_summary "Shamefacedness is fear of a disgraceful voluntary action, because reproach properly follows a defect for which the agent is voluntarily responsible."
-/
def thesis_II_II_q144_a2 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ v, S.estVerecundia v →
    S.timorTurpitudinis v ∧
    S.circaActumTurpemVoluntarium v ∧
    S.turpitudoExDefectu v ∧
    S.actusEstHumanus v = .actusHumanus

/-!
@provenance st_id="II-II.q144.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Honor", "Reprobatio", "Propinqui"]
@english_summary "Because reproach opposes honor as an attestation of excellence, man feels greater shame before those more closely connected to him or whose judgment carries greater weight."
-/
def thesis_II_II_q144_a3 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ a b c, S.propinquiorVelMaiorAuctoritas a b c →
    S.reprobatioABoniPropinquis a b →
    S.magisVerecundaturDe a b c

/-!
@provenance st_id="II-II.q144.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Virtuosus", "NecessariumExSuppositione", "Possibile", "Simpliciter", "SecundumQuid"]
@english_summary "Virtuous men are not ashamed with respect to actual disgraceful deeds they commit, since they avoid them; yet conditionally they retain the disposition to recoil from disgrace if it were to occur."
-/
def thesis_II_II_q144_a4 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ u, S.estVirtuosus u →
    ¬ S.habetActumTurpem u ∧
    ¬ S.potestVerecundari.simpliciter u ∧
    S.potestVerecundari.secundumQuid .secundumDispositionemHypotheticam u ∧
    S.ordoModalis.necessariumExSuppositione (S.recederetATurpitudineSiAccideret u)

/-!
@provenance st_id="II-II.q145.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestas", "Virtus", "IdemRe", "DifferensRatione", "StatusHonorabilis"]
@english_summary "Honesty denotes a state of honorability and is identical in subject with virtue, while differing conceptually from virtue as the honorability resulting from the virtuous habitus."
-/
def thesis_II_II_q145_a1 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ h v, S.estHonestas h → S.estVirtus.simpliciter v →
    S.statusHonorabilis h ∧
    S.distinctioHonestasVirtus.idemRe h v ∧
    S.distinctioHonestasVirtus.differensRatione h v

/-!
@provenance st_id="II-II.q145.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestum", "Decor", "Pulchritudo", "Proportio", "Claritas", "AnalogiaEntis"]
@english_summary "The honest is the same as spiritual beauty, consisting in the due proportion and clarity of reason ordering human actions and passions."
-/
def thesis_II_II_q145_a2 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ h, S.estHonestas h →
    S.decorSpiritualis h ∧
    S.proportioEtClaritasRationis h ∧
    (S.analogiaHonestatis = .analogiaAttributionis ∨ S.analogiaHonestatis = .analogiaProportionalitatis)

/-!
@provenance st_id="II-II.q145.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestum", "Utile", "Delectabile", "IdemRe", "DifferensRatione", "SecundumSe"]
@english_summary "The honest, the useful, and the pleasant concur in the same subject yet differ conceptually: the honest is sought for its own sake, the useful as a means, and the pleasant as the rest of appetite."
-/
def thesis_II_II_q145_a3 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.distinctioBonorum.idemRe .honestum .utile ∧
  S.distinctioBonorum.idemRe .honestum .delectabile ∧
  S.distinctioBonorum.differensRatione .honestum .utile ∧
  S.distinctioBonorum.differensRatione .honestum .delectabile ∧
  S.distinctioBonorum.differensRatione .utile .delectabile ∧
  S.appetiturSecundumSe .honestum ∧
  S.appetiturUtMedium .utile ∧
  S.estQuiesAppetitus .delectabile

/-!
@provenance st_id="II-II.q145.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestas", "Temperantia", "ParsIntegralis", "DecorSpiritualis", "Conveniens", "PerSe"]
@english_summary "Because honesty is spiritual beauty and intemperance is the chief disgrace opposed to human beauty, honesty is fittingly reckoned an integral part of temperance."
-/
def thesis_II_II_q145_a4 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ h, S.estHonestas h →
    S.decorSpiritualis h ∧
    S.principaleOppositumDecorisEstIntemperantia ∧
    S.genusPartis .honestas = .integralis ∧
    S.causaHonestatisAdTemperantiam = .perSe ∧
    S.ordoModalis.conveniens (S.parsCorrespondens .honestas h)

end FormalSumma.BlindB.II_II_Q141_Q145_DeTemperantia
