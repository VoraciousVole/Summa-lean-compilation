import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality

-- BlindA independent, signature-first specification for cluster
-- `I_II_Q90_Q91_Q94_LexAeternaEtNaturalis` (16 articles, ST I-II qq. 90, 91, 94).
-- Specification-only module: pure types, structures, and `Prop` signatures.

namespace FormalSumma.BlindA.I_II_Q90_Q91_Q94

open FormalSumma.Kernel

/-- Taxonomy of laws treated in ST I-II q. 91. -/
inductive SpeciesLegis where
  | lexAeterna
  | lexNaturalis
  | lexHumana
  | lexDivina
  | lexVetus
  | lexNova
  | lexFomitis
  deriving DecidableEq, Repr

/-- Mode in which law or direction is present in a subject (ST I-II q. 90 a. 1; q. 91 a. 2, a. 6). -/
inductive ModusInLegem where
  | essentialiterRegulans
  | participativeRegulata
  | poenaliterInFomite
  deriving DecidableEq, Repr

/-- Respectus for predicating `habitus` of `LexNaturalis` (ST I-II q. 94 a. 1). -/
inductive ModusHabitus where
  | essentialiter
  | habitualiter
  deriving DecidableEq, Repr

/-- Respectus for the unity and plurality of `LexDivina` (ST I-II q. 91 a. 5). -/
inductive ModusUnitatisDivinae where
  | unitasFinisUltimi
  | pluralitasStatusImperfectiEtPerfecti
  deriving DecidableEq, Repr

/-- Four reasons establishing the necessity of `LexDivina` beyond natural and human law (ST I-II q. 91 a. 4). -/
inductive RatioNecessitatisDivinae where
  | adFinemSupernaturalem
  | incertitudoIudiciiHumani
  | interiorumMotuumDirectio
  | prohibitioOmniumMalorum
  deriving DecidableEq, Repr

/-- Hierarchy of precepts in `LexNaturalis` (ST I-II q. 94 a. 2, a. 4, a. 5, a. 6). -/
inductive GradusPraecepti where
  | primumPraeceptum
  | principiumCommune
  | conclusioPropria
  | praeceptumSecundarium
  deriving DecidableEq, Repr

/-- Threefold order of natural inclinations grounding the plurality of precepts (ST I-II q. 94 a. 2). -/
inductive OrdoInclinatio where
  | conservatioSubstantiae
  | coniunctioEtEducatio
  | veritasDeDeoEtSocietas
  deriving DecidableEq, Repr

/-- Twofold consideration of virtuous acts (ST I-II q. 94 a. 3). -/
inductive RatioVirtutis where
  | subRationeVirtuosi
  | secundumPropriamSpeciem
  deriving DecidableEq, Repr

/-- Two modes of understanding change (`mutatio`) in `LexNaturalis` (ST I-II q. 94 a. 5). -/
inductive ModusMutationis where
  | perAdditionem
  | perSubtractionem
  deriving DecidableEq, Repr

/-- Scope of cognitive application of natural law (ST I-II q. 94 a. 4, a. 6). -/
inductive AmbitusApplicationis where
  | inUniversali
  | inParticulariOperabili
  deriving DecidableEq, Repr

/-- Respectus for the universality of natural law (ST I-II q. 94 a. 4). -/
inductive ModusUniversalitatis where
  | secundumRectitudinem
  | secundumNotitiam
  deriving DecidableEq, Repr

/-- Relation label for many-to-many Scholastic Disputatio edges. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Structural loci within an ST article Disputatio. -/
inductive LocusDisputationis where
  | obj1
  | obj2
  | obj3
  | sc1
  | res1
  | res2
  | res3
  | res4
  deriving DecidableEq, Repr

/-- Top-level specification record for ST I-II qq. 90, 91, and 94 over universe `U`. -/
structure SpecI_II_Q90_Q91_Q94 (U : Type) where
  -- Canonical article references & Disputatio graph
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Modal framework (absolute vs. suppositional necessity vs. fittingness)
  modalis : OrdoModalis
  -- Law instances and core agents/acts/precepts
  lexOf : SpeciesLegis → Lex U
  genusActus : U → GenusActus
  estMotusRationis : U → Prop
  estRegulaEtMensura : U → Prop
  estImperiumRationis : U → Prop
  estPersonaPrivata : U → Prop
  estVicegerensCommunitatis : U → Prop
  habetVimCoactivam : U → Prop
  potestMonere : U → Prop
  potestCondereLegem : U → Prop
  ordinaturAdUltimumFinem : U → Prop
  estBeatitudo : U → Prop
  estBonumCommune : U → Prop
  estPromulgataInScriptura : U → Prop
  estPromulgataNaturaliter : U → Prop
  habetVirtutemObligandi : Lex U → Prop
  -- Participation and eternal/natural/human/divine/fomes distinctions (q. 91)
  inestModo : SpeciesLegis → U → ModusInLegem → Prop
  estRatioGubernationisDivinae : Lex U → Prop
  estAbAeterno : Lex U → Prop
  participatInLegemAeternam : U → Prop
  estCreaturaRationalis : U → Prop
  habetInclinationemNaturalem : U → Prop
  derivatExLegeNaturali : Lex U → DerivatioLegis → Prop
  estLexHumanaLegitima : Lex U → Prop
  causaNecessitatisDivinae : RatioNecessitatisDivinae → Prop
  estLexVetusImperfecta : Lex U → Prop
  estLexNovaPerfecta : Lex U → Prop
  unitasDivinaeLegis : QualifiedPred SpeciesLegis ModusUnitatisDivinae
  estFomesPeccati : U → Prop
  -- Natural law as habitus, precepts, virtues, sameness, change, and indelibility (q. 94)
  estHabitusLegisNaturalis : QualifiedPred SpeciesLegis ModusHabitus
  estInSynderesi : U → Prop
  perSeNotumPraeceptum : U → PerSeNotumStatus
  estPraeceptum : U → GradusPraecepti → Prop
  estBonumFaciendumMalumVitandum : U → Prop
  inclinatioOrdinis : U → OrdoInclinatio → Prop
  estActusVirtuosus : U → RatioVirtutis → Prop
  praescribiturLegeNaturali : U → Prop
  requiritInquisitionemRationis : U → Prop
  idemApudOmnes : GradusPraecepti → ModusUniversalitatis → Prop
  utInPluribus : GradusPraecepti → ModusUniversalitatis → Prop
  mutabilis : GradusPraecepti → ModusMutationis → Prop
  utInPaucioribusMutabilis : GradusPraecepti → Prop
  deleriPotest : GradusPraecepti → AmbitusApplicationis → Prop
  hinderedByPassioVelHabitus : GradusPraecepti → AmbitusApplicationis → Prop
  -- Essential laws of the core Q90–Q91 framework
  -- (pure structural fields; article theses below assert their exact propositions)
  bonumCommuneExUltimusFinis :
    ∀ x, ordinaturAdUltimumFinem x → estBeatitudo x → estBonumCommune x
  ratioPrincipalisActuum :
    ∀ x, genusActus x = GenusActus.actusHumanus → estRegulaEtMensura x → estMotusRationis x
  -- Many-to-many Disputatio map constraints for non-trivial qualification/concession edges
  obj3ConcededQ94a1 :
    disputatioEdge ⟨"I-II.q94.a1"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.concededSecundumQuid
  sc1QualifiedQ94a1 :
    disputatioEdge ⟨"I-II.q94.a1"⟩ LocusDisputationis.res4 LocusDisputationis.sc1 DisputatioRelatio.qualifiedSedContra

/--
@provenance st_id="I-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Ratio", "Motus", "Simpliciter", "SecundumQuid", "OrdinatioRationis", "Participatio"]
@english_summary "Law is a rule and measure of human acts pertaining to reason essentially (as measuring) and in the ruled subject participatively; command presupposes will while belonging formally to reason. [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
def thesis_I_II_q90_a1 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∀ s, s ≠ SpeciesLegis.lexFomitis → (S.lexOf s).estOrdinatioRationis) ∧
  (∀ x, S.estRegulaEtMensura x → S.estMotusRationis x ∧ S.estImperiumRationis x) ∧
  (∀ x, S.inestModo SpeciesLegis.lexNaturalis x ModusInLegem.essentialiterRegulans →
    S.estMotusRationis x) ∧
  S.disputatioEdge ⟨"I-II.q90.a1"⟩ LocusDisputationis.res1 LocusDisputationis.obj1 DisputatioRelatio.distinguishedSecundumQuid ∧
  S.disputatioEdge ⟨"I-II.q90.a1"⟩ LocusDisputationis.res2 LocusDisputationis.obj2 DisputatioRelatio.distinguishedSecundumQuid ∧
  S.disputatioEdge ⟨"I-II.q90.a1"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.refutedPremise

/--
@provenance st_id="I-II.q90.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "BonumCommune", "Beatitudo", "UltimusFinis", "Ratio"]
@english_summary "Since law is a principle and measure of human acts whose first principle is the ultimate end (beatitudo), every true law is necessarily ordained to the common good. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
def thesis_I_II_q90_a2 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∀ s, s ≠ SpeciesLegis.lexFomitis → (S.lexOf s).adBonumCommune) ∧
  (∀ x, S.ordinaturAdUltimumFinem x → S.estBeatitudo x → S.estBonumCommune x) ∧
  S.disputatioEdge ⟨"I-II.q90.a2"⟩ LocusDisputationis.res1 LocusDisputationis.obj1 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q90.a2"⟩ LocusDisputationis.res2 LocusDisputationis.obj2 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q90.a2"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.refutedPremise

/--
@provenance st_id="I-II.q90.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "BonumCommune", "Ratio", "Simpliciter"]
@english_summary "Making law belongs properly to the whole multitude or its vicegerent bearing care of the community; a private person can advise (monere) but lacks coercive authority (vis coactiva) to legislate simpliciter. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
def thesis_I_II_q90_a3 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∀ s, s ≠ SpeciesLegis.lexFomitis → (S.lexOf s).aCuraCommunitatis) ∧
  (∀ a, S.potestCondereLegem a → S.estVicegerensCommunitatis a ∧ S.habetVimCoactivam a) ∧
  (∀ a, S.estPersonaPrivata a → ¬ S.estVicegerensCommunitatis a → S.potestMonere a ∧ ¬ S.potestCondereLegem a) ∧
  S.disputatioEdge ⟨"I-II.q90.a3"⟩ LocusDisputationis.res1 LocusDisputationis.obj1 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q90.a3"⟩ LocusDisputationis.res2 LocusDisputationis.obj2 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q90.a3"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.refutedPremise

/--
@provenance st_id="I-II.q90.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "OrdinatioRationis", "BonumCommune", "Promulgatio", "Natura"]
@english_summary "Promulgation is essential to law so that it may obtain binding force; together with ordinance of reason, common good, and community authority, it completes the four essential conditions of genuine law (estLexVera). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
def thesis_I_II_q90_a4 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∀ s, s ≠ SpeciesLegis.lexFomitis → estLexVera (S.lexOf s)) ∧
  (∀ l : Lex U, estLexVera l → l.promulgatio ∧ S.habetVirtutemObligandi l) ∧
  (∃ x, S.estPromulgataNaturaliter x) ∧
  (∃ x, S.estPromulgataInScriptura x) ∧
  S.disputatioEdge ⟨"I-II.q90.a4"⟩ LocusDisputationis.res1 LocusDisputationis.obj1 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q90.a4"⟩ LocusDisputationis.res2 LocusDisputationis.obj2 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q90.a4"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.refutedPremise

/--
@provenance st_id="I-II.q91.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Ratio", "Esse", "Promulgatio", "SecundumSe", "Simpliciter"]
@english_summary "There exists an eternal law (LexAeterna): the very exemplar (ratio) of divine government of the universe in God, possessing all conditions of law eternally on God's part. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
def thesis_I_II_q91_a1 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  estLexVera (S.lexOf SpeciesLegis.lexAeterna) ∧
  S.estRatioGubernationisDivinae (S.lexOf SpeciesLegis.lexAeterna) ∧
  S.estAbAeterno (S.lexOf SpeciesLegis.lexAeterna) ∧
  S.disputatioEdge ⟨"I-II.q91.a1"⟩ LocusDisputationis.res1 LocusDisputationis.obj1 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q91.a1"⟩ LocusDisputationis.res2 LocusDisputationis.obj2 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q91.a1"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.distinguishedSecundumQuid

/--
@provenance st_id="I-II.q91.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Participatio", "Natura", "Ratio", "Lex"]
@english_summary "There exists a natural law (LexNaturalis) in us, namely the participation of the eternal law in the rational creature via natural inclination to proper act and end. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
def thesis_I_II_q91_a2 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  estLexVera (S.lexOf SpeciesLegis.lexNaturalis) ∧
  (∀ c, S.estCreaturaRationalis c →
    S.habetInclinationemNaturalem c ∧
    S.participatInLegemAeternam c ∧
    S.inestModo SpeciesLegis.lexNaturalis c ModusInLegem.participativeRegulata) ∧
  S.disputatioEdge ⟨"I-II.q91.a2"⟩ LocusDisputationis.res1 LocusDisputationis.obj1 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q91.a2"⟩ LocusDisputationis.res2 LocusDisputationis.obj2 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q91.a2"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.refutedPremise

/--
@provenance st_id="I-II.q91.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "LexNaturalis", "Ratio", "BonumCommune"]
@english_summary "There exists a human law (LexHumana): practical reason proceeds from common indemonstrable precepts of natural law to particular conclusions or determinations, yielding legitimate human laws when all four conditions of Lex hold. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
def thesis_I_II_q91_a3 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  estLexVera (S.lexOf SpeciesLegis.lexHumana) ∧
  S.estLexHumanaLegitima (S.lexOf SpeciesLegis.lexHumana) ∧
  (S.derivatExLegeNaturali (S.lexOf SpeciesLegis.lexHumana) DerivatioLegis.conclusioExPrincipiis ∨
   S.derivatExLegeNaturali (S.lexOf SpeciesLegis.lexHumana) DerivatioLegis.determinatio) ∧
  S.disputatioEdge ⟨"I-II.q91.a3"⟩ LocusDisputationis.res1 LocusDisputationis.obj1 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q91.a3"⟩ LocusDisputationis.res2 LocusDisputationis.obj2 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q91.a3"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.refutedPremise

/--
@provenance st_id="I-II.q91.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexDivina", "LexNaturalis", "LexHumana", "Beatitudo", "UltimusFinis"]
@english_summary "Beyond natural and human law, a Divine law (LexDivina) is necessary ex suppositione for four reasons: supernatural end, uncertainty of human judgment, direction of interior acts, and prohibition of all evils. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
def thesis_I_II_q91_a4 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  estLexVera (S.lexOf SpeciesLegis.lexDivina) ∧
  (∀ r : RatioNecessitatisDivinae, S.causaNecessitatisDivinae r) ∧
  S.modalis.necessariumExSuppositione (estLexVera (S.lexOf SpeciesLegis.lexDivina)) ∧
  S.disputatioEdge ⟨"I-II.q91.a4"⟩ LocusDisputationis.res1 LocusDisputationis.obj1 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q91.a4"⟩ LocusDisputationis.res2 LocusDisputationis.obj2 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q91.a4"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.refutedPremise

/--
@provenance st_id="I-II.q91.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexDivina", "LexVetus", "LexNova", "Simpliciter", "SecundumQuid"]
@english_summary "Divine law is one simpliciter by unity of ultimate end, yet distinguished secundum quid into Old Law (LexVetus, imperfect state) and New Law (LexNova, perfect state). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
def thesis_I_II_q91_a5 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  estLexVera (S.lexOf SpeciesLegis.lexVetus) ∧
  estLexVera (S.lexOf SpeciesLegis.lexNova) ∧
  S.estLexVetusImperfecta (S.lexOf SpeciesLegis.lexVetus) ∧
  S.estLexNovaPerfecta (S.lexOf SpeciesLegis.lexNova) ∧
  ¬ S.unitasDivinaeLegis.simpliciter SpeciesLegis.lexDivina ∧
  S.unitasDivinaeLegis.secundumQuid ModusUnitatisDivinae.unitasFinisUltimi SpeciesLegis.lexDivina ∧
  S.unitasDivinaeLegis.secundumQuid ModusUnitatisDivinae.pluralitasStatusImperfectiEtPerfecti SpeciesLegis.lexDivina ∧
  S.disputatioEdge ⟨"I-II.q91.a5"⟩ LocusDisputationis.res1 LocusDisputationis.obj1 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q91.a5"⟩ LocusDisputationis.res2 LocusDisputationis.obj2 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q91.a5"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.distinguishedSecundumQuid

/--
@provenance st_id="I-II.q91.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Participatio", "Ratio", "Natura", "Iustitia"]
@english_summary "The inclination of sensuality (fomes peccati) is NOT a law essentially as a rational rule, but bears the ratio legis only participatively and penally (poenaliter) as a consequence of divine justice withdrawing original justice. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
def thesis_I_II_q91_a6 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  ¬ estLexVera (S.lexOf SpeciesLegis.lexFomitis) ∧
  (∀ x, S.estFomesPeccati x →
    ¬ S.inestModo SpeciesLegis.lexFomitis x ModusInLegem.essentialiterRegulans ∧
    S.inestModo SpeciesLegis.lexFomitis x ModusInLegem.poenaliterInFomite) ∧
  S.disputatioEdge ⟨"I-II.q91.a6"⟩ LocusDisputationis.res1 LocusDisputationis.obj1 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q91.a6"⟩ LocusDisputationis.res2 LocusDisputationis.obj2 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q91.a6"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.refutedPremise

/--
@provenance st_id="I-II.q94.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Habitus", "Habitualiter", "Simpliciter", "SecundumQuid"]
@english_summary "Natural law is NOT a habitus simpliciter (properly and essentially, as something by which one acts), yet may be called a habitus secundum quid namely habitualiter insofar as its precepts are retained in habit (synderesis). Non-bijective Disputatio: OBJ_3 conceded secundum quid; RES_4 qualifies SC_1. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:CONCEDED_SECUNDUM_QUID; RES_4->SC_1:QUALIFIED_SED_CONTRA]"
-/
def thesis_I_II_q94_a1 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  ¬ S.estHabitusLegisNaturalis.simpliciter SpeciesLegis.lexNaturalis ∧
  ¬ S.estHabitusLegisNaturalis.secundumQuid ModusHabitus.essentialiter SpeciesLegis.lexNaturalis ∧
  S.estHabitusLegisNaturalis.secundumQuid ModusHabitus.habitualiter SpeciesLegis.lexNaturalis ∧
  (∃ p, S.estPraeceptum p GradusPraecepti.primumPraeceptum ∧ S.estInSynderesi p) ∧
  S.disputatioEdge ⟨"I-II.q94.a1"⟩ LocusDisputationis.res1 LocusDisputationis.obj1 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q94.a1"⟩ LocusDisputationis.res2 LocusDisputationis.obj2 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q94.a1"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.concededSecundumQuid ∧
  S.disputatioEdge ⟨"I-II.q94.a1"⟩ LocusDisputationis.res4 LocusDisputationis.sc1 DisputatioRelatio.qualifiedSedContra

/--
@provenance st_id="I-II.q94.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Ens", "Substantia", "PerSe", "PerSeNotum", "QuoadNos", "SecundumSe", "Ratio"]
@english_summary "Natural law contains several self-evident (per se nota) precepts founded on the single first precept (bonum est faciendum et prosequendum, et malum vitandum), ordered according to the threefold order of natural inclinations. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
def thesis_I_II_q94_a2 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∃ p0, S.estPraeceptum p0 GradusPraecepti.primumPraeceptum ∧
    S.estBonumFaciendumMalumVitandum p0 ∧
    (S.perSeNotumPraeceptum p0).quoadSe ∧
    (S.perSeNotumPraeceptum p0).quoadNos) ∧
  (∀ o : OrdoInclinatio, ∃ p, S.estPraeceptum p GradusPraecepti.principiumCommune ∧ S.inclinatioOrdinis p o) ∧
  S.disputatioEdge ⟨"I-II.q94.a2"⟩ LocusDisputationis.res1 LocusDisputationis.obj1 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q94.a2"⟩ LocusDisputationis.res2 LocusDisputationis.obj2 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q94.a2"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.refutedPremise

/--
@provenance st_id="I-II.q94.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Ratio", "Natura", "Habitus"]
@english_summary "All virtuous acts belong to natural law under the aspect of virtuous (acting according to reason), yet in their proper species many are not immediately prescribed by nature without rational inquiry. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
def thesis_I_II_q94_a3 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∀ a, S.estActusVirtuosus a RatioVirtutis.subRationeVirtuosi → S.praescribiturLegeNaturali a) ∧
  (∃ a, S.estActusVirtuosus a RatioVirtutis.secundumPropriamSpeciem ∧ S.requiritInquisitionemRationis a) ∧
  S.disputatioEdge ⟨"I-II.q94.a3"⟩ LocusDisputationis.res1 LocusDisputationis.obj1 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q94.a3"⟩ LocusDisputationis.res2 LocusDisputationis.obj2 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q94.a3"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.refutedPremise

/--
@provenance st_id="I-II.q94.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "As to common principles, natural law is the same for all both in rectitude and in knowledge; as to proper secondary conclusions, it is the same ut in pluribus but can fail in a few cases both in rectitude and knowledge. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
def thesis_I_II_q94_a4 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  S.idemApudOmnes GradusPraecepti.principiumCommune ModusUniversalitatis.secundumRectitudinem ∧
  S.idemApudOmnes GradusPraecepti.principiumCommune ModusUniversalitatis.secundumNotitiam ∧
  S.utInPluribus GradusPraecepti.conclusioPropria ModusUniversalitatis.secundumRectitudinem ∧
  S.utInPluribus GradusPraecepti.conclusioPropria ModusUniversalitatis.secundumNotitiam ∧
  ¬ S.idemApudOmnes GradusPraecepti.conclusioPropria ModusUniversalitatis.secundumNotitiam ∧
  S.disputatioEdge ⟨"I-II.q94.a4"⟩ LocusDisputationis.res1 LocusDisputationis.obj1 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q94.a4"⟩ LocusDisputationis.res2 LocusDisputationis.obj2 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q94.a4"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.refutedPremise

/--
@provenance st_id="I-II.q94.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "LexDivina", "LexHumana", "Simpliciter", "SecundumQuid"]
@english_summary "Natural law can be changed by way of addition (per additionem); by way of subtraction (per subtractionem) it is altogether immutable in its first principles, while secondary precepts may fail in rare particular cases (ut in paucioribus). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
def thesis_I_II_q94_a5 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  S.mutabilis GradusPraecepti.principiumCommune ModusMutationis.perAdditionem ∧
  ¬ S.mutabilis GradusPraecepti.principiumCommune ModusMutationis.perSubtractionem ∧
  S.utInPaucioribusMutabilis GradusPraecepti.praeceptumSecundarium ∧
  S.disputatioEdge ⟨"I-II.q94.a5"⟩ LocusDisputationis.res1 LocusDisputationis.obj1 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q94.a5"⟩ LocusDisputationis.res2 LocusDisputationis.obj2 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q94.a5"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.distinguishedSecundumQuid

/--
@provenance st_id="I-II.q94.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Ratio", "Habitus", "Simpliciter"]
@english_summary "The most general precepts of natural law can never be blotted out (deleri) from the human heart in universal, though particular application can be hindered by passion; secondary precepts can be abolished by evil persuasions or corrupt habits. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
def thesis_I_II_q94_a6 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  ¬ S.deleriPotest GradusPraecepti.principiumCommune AmbitusApplicationis.inUniversali ∧
  S.hinderedByPassioVelHabitus GradusPraecepti.principiumCommune AmbitusApplicationis.inParticulariOperabili ∧
  S.deleriPotest GradusPraecepti.praeceptumSecundarium AmbitusApplicationis.inUniversali ∧
  S.disputatioEdge ⟨"I-II.q94.a6"⟩ LocusDisputationis.res1 LocusDisputationis.obj1 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q94.a6"⟩ LocusDisputationis.res2 LocusDisputationis.obj2 DisputatioRelatio.refutedPremise ∧
  S.disputatioEdge ⟨"I-II.q94.a6"⟩ LocusDisputationis.res3 LocusDisputationis.obj3 DisputatioRelatio.refutedPremise

/-- Conjunction of all 16 article specifications in cluster `I_II_Q90_Q91_Q94_LexAeternaEtNaturalis`. -/
def specCluster_I_II_Q90_Q91_Q94 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  thesis_I_II_q90_a1 S ∧
  thesis_I_II_q90_a2 S ∧
  thesis_I_II_q90_a3 S ∧
  thesis_I_II_q90_a4 S ∧
  thesis_I_II_q91_a1 S ∧
  thesis_I_II_q91_a2 S ∧
  thesis_I_II_q91_a3 S ∧
  thesis_I_II_q91_a4 S ∧
  thesis_I_II_q91_a5 S ∧
  thesis_I_II_q91_a6 S ∧
  thesis_I_II_q94_a1 S ∧
  thesis_I_II_q94_a2 S ∧
  thesis_I_II_q94_a3 S ∧
  thesis_I_II_q94_a4 S ∧
  thesis_I_II_q94_a5 S ∧
  thesis_I_II_q94_a6 S

end FormalSumma.BlindA.I_II_Q90_Q91_Q94
