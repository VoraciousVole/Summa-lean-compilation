import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality

/-!
@provenance st_id="II-II.q141.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Vitium", "Verecundia", "Honestas", "Ratio", "Natura", "Iustitia", "Simpliciter", "SecundumQuid", "PerSe", "SecundumSe", "Voluntarium", "Conveniens", "Possibile", "MediumRationis"]
@english_summary "Specification-only formalization of ST II-II, qq. 141-145 (De Temperantia, De Vitiis Oppositis, De Partibus Temperantiae, De Verecundia, De Honestate): 21 articles, including explicit non-bijective Disputatio encoding for II-II.q141.a1."
-/
namespace FormalSumma.BlindA.II_II_Q141_Q145_DeTemperantia

open FormalSumma.Kernel

/-- Disputatio refutation relation classification used in `II-II.q141.a1`. -/
inductive GenusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Objections of `II-II.q141.a1` (*utrum temperantia sit virtus*). -/
inductive Obj_q141_a1 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Responses of `II-II.q141.a1` (`3 RES` mapped many-to-many to `3 OBJ`). -/
inductive Res_q141_a1 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Exact non-bijective Disputatio graph of `II-II.q141.a1`:
    `RES_1 -> OBJ_1`, `RES_2 -> OBJ_1, OBJ_2, OBJ_3`, `RES_3 -> OBJ_3` (all `REFUTED_PREMISE`). -/
def disputatio_q141_a1_maps (r : Res_q141_a1) (o : Obj_q141_a1) : Prop :=
  (r = Res_q141_a1.res1 ∧ o = Obj_q141_a1.obj1) ∨
  (r = Res_q141_a1.res2 ∧ (o = Obj_q141_a1.obj1 ∨ o = Obj_q141_a1.obj2 ∨ o = Obj_q141_a1.obj3)) ∨
  (r = Res_q141_a1.res3 ∧ o = Obj_q141_a1.obj3)

/-- Mode of every mapping edge in `II-II.q141.a1`. -/
def disputatio_q141_a1_mode (_r : Res_q141_a1) (_o : Obj_q141_a1) : GenusResponsionis :=
  GenusResponsionis.refutedPremise

/-- Five exterior senses classified for determining the proper matter of temperance. -/
inductive SensusExterior where
  | tactus
  | gustusQuaTactus
  | gustusQuaDiscretorSaporum
  | olfactus
  | visus
  | auditus
  deriving DecidableEq, Repr

/-- Respects distinguishing general moderation from special temperance (`II-II.q141.a2`). -/
inductive RespectusTemperantiae where
  | communisOmnisVirtutis
  | specialisCircaTactum
  deriving DecidableEq, Repr

/-- Respects ranking temperance among the virtues (`II-II.q141.a8`). -/
inductive RespectusPraecellentiae where
  | simpliciterAdBonumCommune
  | quoadRefrenationemVehementium
  deriving DecidableEq, Repr

/-- Axes of comparing cowardice (`timiditas`) and intemperance (`intemperantia`) (`II-II.q142.a3`). -/
inductive RespectusComparationisVitii where
  | exParteMateriae
  | exParteVoluntarii
  deriving DecidableEq, Repr

/-- Threefold taxonomy of parts of a cardinal virtue (`II-II.q143.a1`). -/
inductive GenusPartisVirtutis where
  | integralis
  | subiectiva
  | potentialis
  deriving DecidableEq, Repr

/-- Respects under which shamefacedness (`verecundia`) is evaluated as a virtue (`II-II.q144.a1`). -/
inductive RespectusVerecundiae where
  | proprieEtSimpliciter
  | largeSicutLaudabilisPassio
  deriving DecidableEq, Repr

/-- Respects under which virtuous agents can experience shame (`II-II.q144.a4`). -/
inductive RespectusViriVirtuosi where
  | simpliciterInActu
  | exSuppositioneTurpis
  deriving DecidableEq, Repr

/-- Threefold division of the good (`bonum`) evaluated in `II-II.q145.a3`. -/
inductive RatioBoni where
  | honestum
  | utile
  | delectabile
  deriving DecidableEq, Repr

/-- Core domain specification structure for ST II-II, qq. 141-145 (*De Temperantia*). -/
structure SpecII_II_Q141_Q145_DeTemperantia (U : Type) where
  /-- Universe predicates for virtues, vices, passions, actions, and agents. -/
  estVirtus                    : U → Prop
  estVirtusSpecialis           : U → Prop
  estVirtusCardinalis          : U → Prop
  estVitium                    : U → Prop
  estPassio                    : U → Prop
  estActusTurpis               : U → Prop
  estOperatioNecessariaVitae   : U → Prop
  estConcupiscentia            : U → Prop
  estDelectatio                : U → Prop
  estTristitiaExDefectu        : U → Prop
  estSecundumRationem          : U → Prop
  estContraOrdinemNaturae      : U → Prop
  estOpprobriosum              : U → Prop
  estDignumHonore              : U → Prop
  estPulchrumSpirituale        : U → Prop
  estVoluntarium               : U → Prop
  estPerSeAppetendum           : U → Prop
  estPropterAliudAppetendum    : U → Prop
  estQuietatioAppetitus        : U → Prop
  estHominisPropinquus         : U → U → Prop
  magisVerecundaturDe          : U → U → U → Prop
  estVirtuosus                 : U → Prop
  mediumVirtutis               : U → MediumVirtutis
  /-- Designated doctrinal elements within the universe `U`. -/
  temperantia                  : U
  prudentia                    : U
  iustitia                     : U
  fortitudo                    : U
  insensibilitas               : U
  intemperantia                : U
  timiditas                    : U
  verecundia                   : U
  honestas                     : U
  /-- Qualified predicates and distinctions. -/
  temperantiaPred              : QualifiedPred U RespectusTemperantiae
  praecellentiaVirtutis        : U → U → QualifiedPred U RespectusPraecellentiae
  graviusVitium                : U → U → RespectusComparationisVitii → Prop
  verecundiaEstVirtusPred      : QualifiedPred U RespectusVerecundiae
  potestVerecundari            : QualifiedPred U RespectusViriVirtuosi
  distinctioHonestumVirtus     : DistinctioReEtRatione U
  distinctioHonestumPulchrum   : DistinctioReEtRatione U
  distinctioBonorum            : DistinctioReEtRatione U
  ordoModalis                  : OrdoModalis
  /-- Matter, rule, and parts of temperance. -/
  circaSensum                  : U → SensusExterior → Prop
  circaDelectationem           : U → U → Prop
  circaConcupiscentiam         : U → U → Prop
  circaTristitiamIndirecte     : U → U → Prop
  circaActum                   : U → U → Prop
  regulaMensurae               : U → Prop
  necessitasPraesentisVitae    : Prop
  moderatSecundumNecessitatem  : U → Prop
  diciturVitiumPuerileObSimil  : U → Prop
  diciturVitiumPuerileObRemed  : U → Prop
  habetPartem                  : U → GenusPartisVirtutis → U → Prop
  partesIntegralesRecte        : Prop
  partesSubiectivaeRecte       : Prop
  partesPotentialesRecte       : Prop
  ratioBoni                    : U → RatioBoni → Prop
  disputatioQ141A1             : Res_q141_a1 → Obj_q141_a1 → Prop
  disputatioQ141A1Modus        : Res_q141_a1 → Obj_q141_a1 → GenusResponsionis
  /-- Structural compatibility laws drawn from the articles' respondeo arguments. -/
  lex_disputatio_q141_a1_exact :
    ∀ r o, disputatioQ141A1 r o ↔ disputatio_q141_a1_maps r o
  lex_disputatio_q141_a1_modus :
    ∀ r o, disputatioQ141A1 r o → disputatioQ141A1Modus r o = GenusResponsionis.refutedPremise
  lex_temperantia_virtus :
    estVirtus temperantia ∧ estSecundumRationem temperantia ∧
    mediumVirtutis temperantia = MediumVirtutis.mediumRationis
  lex_temperantia_specialis :
    temperantiaPred.secundumQuid RespectusTemperantiae.communisOmnisVirtutis temperantia ∧
    temperantiaPred.simpliciter temperantia ∧
    estVirtusSpecialis temperantia
  lex_temperantia_materia_passiones :
    (∀ x, (circaConcupiscentiam temperantia x → estConcupiscentia x) ∧
          (circaDelectationem temperantia x → estDelectatio x) ∧
          (circaTristitiamIndirecte temperantia x → estTristitiaExDefectu x)) ∧
    (∃ c d, circaConcupiscentiam temperantia c ∧ circaDelectationem temperantia d)
  lex_temperantia_circa_tactum :
    circaSensum temperantia SensusExterior.tactus ∧
    ¬ circaSensum temperantia SensusExterior.visus ∧
    ¬ circaSensum temperantia SensusExterior.auditus ∧
    ¬ circaSensum temperantia SensusExterior.olfactus
  lex_temperantia_gustus :
    circaSensum temperantia SensusExterior.gustusQuaTactus ∧
    ¬ circaSensum temperantia SensusExterior.gustusQuaDiscretorSaporum
  lex_temperantia_regula :
    regulaMensurae temperantia ∧ necessitasPraesentisVitae ∧
    moderatSecundumNecessitatem temperantia ∧
    ordoModalis.conveniens (moderatSecundumNecessitatem temperantia)
  lex_temperantia_cardinalis :
    estVirtusCardinalis temperantia ∧ estVirtusCardinalis prudentia ∧
    estVirtusCardinalis iustitia ∧ estVirtusCardinalis fortitudo
  lex_temperantia_non_potissima :
    ¬ (praecellentiaVirtutis temperantia iustitia).simpliciter temperantia ∧
    ¬ (praecellentiaVirtutis temperantia fortitudo).simpliciter temperantia ∧
    ¬ (praecellentiaVirtutis temperantia prudentia).simpliciter temperantia ∧
    (praecellentiaVirtutis temperantia fortitudo).secundumQuid
      RespectusPraecellentiae.quoadRefrenationemVehementium temperantia
  lex_insensibilitas_vitium :
    estVitium insensibilitas ∧ estContraOrdinemNaturae insensibilitas ∧
    (∃ op, estOperatioNecessariaVitae op)
  lex_intemperantia_puerile :
    estVitium intemperantia ∧
    diciturVitiumPuerileObSimil intemperantia ∧
    diciturVitiumPuerileObRemed intemperantia
  lex_timiditas_vs_intemperantia :
    graviusVitium timiditas intemperantia RespectusComparationisVitii.exParteMateriae ∧
    graviusVitium intemperantia timiditas RespectusComparationisVitii.exParteVoluntarii ∧
    (estVoluntarium intemperantia ∧ ¬ estVoluntarium timiditas)
  lex_intemperantia_maxime_opprobriosum :
    estOpprobriosum intemperantia ∧
    (∀ v, estVitium v → graviusVitium intemperantia v RespectusComparationisVitii.exParteVoluntarii ∨
      estOpprobriosum intemperantia)
  lex_partes_temperantiae :
    partesIntegralesRecte ∧ partesSubiectivaeRecte ∧ partesPotentialesRecte ∧
    habetPartem temperantia GenusPartisVirtutis.integralis verecundia ∧
    habetPartem temperantia GenusPartisVirtutis.integralis honestas
  lex_verecundia_virtus_distinguo :
    estPassio verecundia ∧
    ¬ verecundiaEstVirtusPred.simpliciter verecundia ∧
    verecundiaEstVirtusPred.secundumQuid RespectusVerecundiae.largeSicutLaudabilisPassio verecundia
  lex_verecundia_circa_turpe :
    ∀ a, circaActum verecundia a → estActusTurpis a ∧ estVoluntarium a
  lex_verecundia_propinqui :
    ∀ h p₁ p₂, estHominisPropinquus h p₁ → ¬ estHominisPropinquus h p₂ →
      magisVerecundaturDe h p₁ p₂
  lex_verecundia_viri_virtuosi :
    ∀ v, estVirtuosus v →
      ¬ potestVerecundari.simpliciter v ∧
      potestVerecundari.secundumQuid RespectusViriVirtuosi.exSuppositioneTurpis v
  lex_honestas_et_virtus :
    estDignumHonore honestas ∧
    (∀ v, estVirtus v → distinctioHonestumVirtus.idemRe honestas v ∧
      distinctioHonestumVirtus.differensRatione honestas v)
  lex_honestas_et_pulchrum :
    estPulchrumSpirituale honestas ∧
    (∀ p, estPulchrumSpirituale p → distinctioHonestumPulchrum.idemRe honestas p)
  lex_honestum_utile_delectabile :
    (ratioBoni honestas RatioBoni.honestum ∧ estPerSeAppetendum honestas) ∧
    (∀ u d, ratioBoni u RatioBoni.utile → ratioBoni d RatioBoni.delectabile →
      estPropterAliudAppetendum u ∧ estQuietatioAppetitus d ∧
      distinctioBonorum.differensRatione honestas u ∧
      distinctioBonorum.differensRatione honestas d)
  lex_honestas_pars_temperantiae :
    habetPartem temperantia GenusPartisVirtutis.integralis honestas ∧
    estPulchrumSpirituale honestas

/-!
@provenance st_id="II-II.q141.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Ratio", "Natura", "MediumRationis"]
@english_summary "Temperance is a virtue because it inclines man to the good according to reason by restraining sensible appetites that rebel against reason. Non-bijective Disputatio: 3 OBJ, 1 SC, 3 RES with RES_1->OBJ_1, RES_2->OBJ_1/OBJ_2/OBJ_3, and RES_3->OBJ_3 (all REFUTED_PREMISE)."
-/
def thesis_II_II_q141_a1 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.estVirtus S.temperantia ∧
  S.estSecundumRationem S.temperantia ∧
  S.mediumVirtutis S.temperantia = MediumVirtutis.mediumRationis ∧
  (S.disputatioQ141A1 Res_q141_a1.res1 Obj_q141_a1.obj1 ∧
   S.disputatioQ141A1 Res_q141_a1.res2 Obj_q141_a1.obj1 ∧
   S.disputatioQ141A1 Res_q141_a1.res2 Obj_q141_a1.obj2 ∧
   S.disputatioQ141A1 Res_q141_a1.res2 Obj_q141_a1.obj3 ∧
   S.disputatioQ141A1 Res_q141_a1.res3 Obj_q141_a1.obj3 ∧
   ¬ S.disputatioQ141A1 Res_q141_a1.res1 Obj_q141_a1.obj2 ∧
   ¬ S.disputatioQ141A1 Res_q141_a1.res1 Obj_q141_a1.obj3 ∧
   ¬ S.disputatioQ141A1 Res_q141_a1.res3 Obj_q141_a1.obj1 ∧
   ¬ S.disputatioQ141A1 Res_q141_a1.res3 Obj_q141_a1.obj2) ∧
  (∀ r o, S.disputatioQ141A1 r o → S.disputatioQ141A1Modus r o = GenusResponsionis.refutedPremise)

/-!
@provenance st_id="II-II.q141.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "Although moderation belongs generally to every virtue, temperance is a special virtue simpliciter because it is restricted to restraining the most vehement desires and pleasures."
-/
def thesis_II_II_q141_a2 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.temperantiaPred.secundumQuid RespectusTemperantiae.communisOmnisVirtutis S.temperantia ∧
  S.temperantiaPred.simpliciter S.temperantia ∧
  S.estVirtusSpecialis S.temperantia

/-!
@provenance st_id="II-II.q141.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Concupiscentia", "Delectatio", "Tristitia", "Ratio"]
@english_summary "Temperance is properly about desires and pleasures directly, and indirectly about the sorrows caused by the absence of those pleasures."
-/
def thesis_II_II_q141_a3 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  (∀ x, (S.circaConcupiscentiam S.temperantia x → S.estConcupiscentia x) ∧
        (S.circaDelectationem S.temperantia x → S.estDelectatio x) ∧
        (S.circaTristitiamIndirecte S.temperantia x → S.estTristitiaExDefectu x)) ∧
  (∃ c d, S.circaConcupiscentiam S.temperantia c ∧ S.circaDelectationem S.temperantia d)

/-!
@provenance st_id="II-II.q141.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Delectatio", "Tactus", "Natura", "PerSe"]
@english_summary "Temperance is properly and per se only about the desires and pleasures of touch, which accompany operations necessary for individual and species preservation."
-/
def thesis_II_II_q141_a4 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.circaSensum S.temperantia SensusExterior.tactus ∧
  ¬ S.circaSensum S.temperantia SensusExterior.visus ∧
  ¬ S.circaSensum S.temperantia SensusExterior.auditus ∧
  ¬ S.circaSensum S.temperantia SensusExterior.olfactus

/-!
@provenance st_id="II-II.q141.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Gustus", "Tactus", "Delectatio", "SecundumQuid"]
@english_summary "Temperance concerns pleasures of taste not insofar as taste discerns flavors, but insofar as taste is a kind of touch."
-/
def thesis_II_II_q141_a5 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.circaSensum S.temperantia SensusExterior.gustusQuaTactus ∧
  ¬ S.circaSensum S.temperantia SensusExterior.gustusQuaDiscretorSaporum

/-!
@provenance st_id="II-II.q141.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "RegulaTemperantiae", "NecessitasPraesentisVitae", "Conveniens", "Ratio"]
@english_summary "The rule of temperance is determined by the necessity of the present life, moderating sensible pleasures as fitting to rational human survival and flourishing."
-/
def thesis_II_II_q141_a6 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.regulaMensurae S.temperantia ∧
  S.necessitasPraesentisVitae ∧
  S.moderatSecundumNecessitatem S.temperantia ∧
  S.ordoModalis.conveniens (S.moderatSecundumNecessitatem S.temperantia)

/-!
@provenance st_id="II-II.q141.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "VirtusCardinalis", "Prudentia", "Iustitia", "Fortitudo"]
@english_summary "Temperance is a cardinal (principal) virtue alongside prudence, justice, and fortitude because it exercises moderation in the matter most difficult to restrain."
-/
def thesis_II_II_q141_a7 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.estVirtusCardinalis S.temperantia ∧
  S.estVirtusCardinalis S.prudentia ∧
  S.estVirtusCardinalis S.iustitia ∧
  S.estVirtusCardinalis S.fortitudo

/-!
@provenance st_id="II-II.q141.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Iustitia", "Fortitudo", "Prudentia", "Simpliciter", "SecundumQuid"]
@english_summary "Temperance is not the greatest virtue simpliciter—justice, fortitude, and prudence surpass it with respect to the common good—though it excels secundum quid in curbing vehement bodily pleasures."
-/
def thesis_II_II_q141_a8 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ¬ (S.praecellentiaVirtutis S.temperantia S.iustitia).simpliciter S.temperantia ∧
  ¬ (S.praecellentiaVirtutis S.temperantia S.fortitudo).simpliciter S.temperantia ∧
  ¬ (S.praecellentiaVirtutis S.temperantia S.prudentia).simpliciter S.temperantia ∧
  (S.praecellentiaVirtutis S.temperantia S.fortitudo).secundumQuid
    RespectusPraecellentiae.quoadRefrenationemVehementium S.temperantia

/-!
@provenance st_id="II-II.q142.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Insensibilitas", "Vitium", "Natura", "Delectatio", "Esse"]
@english_summary "Insensibility is a vice by defect because rejecting pleasures attached by nature to operations necessary for preserving life runs contrary to the natural order."
-/
def thesis_II_II_q142_a1 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.estVitium S.insensibilitas ∧
  S.estContraOrdinemNaturae S.insensibilitas ∧
  (∃ op, S.estOperatioNecessariaVitae op)

/-!
@provenance st_id="II-II.q142.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intemperantia", "Vitium", "VitiumPuerile", "Concupiscentia", "SecundumQuid"]
@english_summary "Intemperance is called a childish vice both by likeness of unbridled sensible desire and by similarity of remedy through discipline and restraint."
-/
def thesis_II_II_q142_a2 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.estVitium S.intemperantia ∧
  S.diciturVitiumPuerileObSimil S.intemperantia ∧
  S.diciturVitiumPuerileObRemed S.intemperantia

/-!
@provenance st_id="II-II.q142.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Timiditas", "Intemperantia", "Vitium", "Voluntarium", "SecundumQuid"]
@english_summary "Cowardice is more grievous than intemperance ex parte materiae (danger of death vs. pleasures of touch), whereas intemperance is more grievous ex parte voluntarii because it is more voluntary."
-/
def thesis_II_II_q142_a3 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.graviusVitium S.timiditas S.intemperantia RespectusComparationisVitii.exParteMateriae ∧
  S.graviusVitium S.intemperantia S.timiditas RespectusComparationisVitii.exParteVoluntarii ∧
  S.estVoluntarium S.intemperantia ∧
  ¬ S.estVoluntarium S.timiditas

/-!
@provenance st_id="II-II.q142.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intemperantia", "Opprobrium", "Vitium", "Ratio", "Natura"]
@english_summary "Intemperance is the most disgraceful of sins because it degrades man through pleasures common to brute animals and obscures the light of reason."
-/
def thesis_II_II_q142_a4 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.estOpprobriosum S.intemperantia ∧
  S.estVitium S.intemperantia

/-!
@provenance st_id="II-II.q143.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "PartesIntegrales", "PartesSubiectivae", "PartesPotentiales", "Verecundia", "Honestas"]
@english_summary "The parts of temperance are rightly assigned into integral (shamefacedness and honesty), subjective, and potential parts. (Disputatio note: 4 OBJ, 0 SC, 4 RES.)"
-/
def thesis_II_II_q143_a1 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.partesIntegralesRecte ∧
  S.partesSubiectivaeRecte ∧
  S.partesPotentialesRecte ∧
  S.habetPartem S.temperantia GenusPartisVirtutis.integralis S.verecundia ∧
  S.habetPartem S.temperantia GenusPartisVirtutis.integralis S.honestas

/-!
@provenance st_id="II-II.q144.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Virtus", "Passio", "Simpliciter", "SecundumQuid"]
@english_summary "Strictly speaking shamefacedness is a passion (fear of disgrace) rather than a virtue; taken broadly it is praiseworthy as a disposition fleeing what is base."
-/
def thesis_II_II_q144_a1 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.estPassio S.verecundia ∧
  ¬ S.verecundiaEstVirtusPred.simpliciter S.verecundia ∧
  S.verecundiaEstVirtusPred.secundumQuid RespectusVerecundiae.largeSicutLaudabilisPassio S.verecundia

/-!
@provenance st_id="II-II.q144.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "ActusTurpis", "Voluntarium", "Opprobrium"]
@english_summary "Shamefacedness is properly about disgraceful voluntary actions rather than involuntary evils."
-/
def thesis_II_II_q144_a2 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ a, S.circaActum S.verecundia a → S.estActusTurpis a ∧ S.estVoluntarium a

/-!
@provenance st_id="II-II.q144.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Opprobrium", "Honor", "Propinquus"]
@english_summary "A person is more ashamed before those more closely connected with him, whose judgment and enduring witness carry greater weight."
-/
def thesis_II_II_q144_a3 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ h p₁ p₂, S.estHominisPropinquus h p₁ → ¬ S.estHominisPropinquus h p₂ →
    S.magisVerecundaturDe h p₁ p₂

/-!
@provenance st_id="II-II.q144.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Verecundia", "Virtus", "Simpliciter", "SecundumQuid", "Possibile"]
@english_summary "Virtuous men are not actually ashamed simpliciter, yet ex suppositione that they were to commit something disgraceful they would be ashamed."
-/
def thesis_II_II_q144_a4 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  ∀ v, S.estVirtuosus v →
    ¬ S.potestVerecundari.simpliciter v ∧
    S.potestVerecundari.secundumQuid RespectusViriVirtuosi.exSuppositioneTurpis v

/-!
@provenance st_id="II-II.q145.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestas", "Virtus", "Honor", "IdemRe", "DifferensRatione"]
@english_summary "Honesty is really identical with virtue (idem re) while distinct in notion (differens ratione), adding the formal aspect of worthiness of honor."
-/
def thesis_II_II_q145_a1 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.estDignumHonore S.honestas ∧
  ∀ v, S.estVirtus v →
    S.distinctioHonestumVirtus.idemRe S.honestas v ∧
    S.distinctioHonestumVirtus.differensRatione S.honestas v

/-!
@provenance st_id="II-II.q145.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestas", "Decor", "Pulchrum", "Ratio", "IdemRe"]
@english_summary "Honesty is identical with spiritual beauty (decor spiritualis), consisting in due proportion and clarity according to reason."
-/
def thesis_II_II_q145_a2 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.estPulchrumSpirituale S.honestas ∧
  ∀ p, S.estPulchrumSpirituale p → S.distinctioHonestumPulchrum.idemRe S.honestas p

/-!
@provenance st_id="II-II.q145.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestum", "Utile", "Delectabile", "PerSe", "SecundumSe", "DifferensRatione"]
@english_summary "The honest concurs in the same subject with the useful and the pleasant, yet differs conceptually: honestum is desired per se, utile for a further end, and delectabile as repose of appetite."
-/
def thesis_II_II_q145_a3 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.ratioBoni S.honestas RatioBoni.honestum ∧
  S.estPerSeAppetendum S.honestas ∧
  ∀ u d, S.ratioBoni u RatioBoni.utile → S.ratioBoni d RatioBoni.delectabile →
    S.estPropterAliudAppetendum u ∧
    S.estQuietatioAppetitus d ∧
    S.distinctioBonorum.differensRatione S.honestas u ∧
    S.distinctioBonorum.differensRatione S.honestas d

/-!
@provenance st_id="II-II.q145.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honestas", "Temperantia", "PartesIntegrales", "Pulchrum"]
@english_summary "Honesty is reckoned an integral part of temperance because temperance especially preserves spiritual beauty by guarding against the most disgraceful bodily excesses."
-/
def thesis_II_II_q145_a4 {U : Type} (S : SpecII_II_Q141_Q145_DeTemperantia U) : Prop :=
  S.habetPartem S.temperantia GenusPartisVirtutis.integralis S.honestas ∧
  S.estPulchrumSpirituale S.honestas

end FormalSumma.BlindA.II_II_Q141_Q145_DeTemperantia
