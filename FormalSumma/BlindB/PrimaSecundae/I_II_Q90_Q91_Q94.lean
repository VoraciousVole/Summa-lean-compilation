import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw

/-!
@provenance st_id="I-II.q90.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "LexAeterna", "LexNaturalis", "LexHumana", "LexDivina", "LexVetus", "LexNova", "Ratio", "Motus", "Beatitudo", "UltimusFinis", "BonumCommune", "Promulgatio", "Participatio", "Natura", "Iustitia", "Simpliciter", "Habitus", "Habitualiter", "PerSeNotum", "QuoadNos", "SecundumSe"]
@english_summary "BlindB signature-first specification for cluster I_II_Q90_Q91_Q94_LexAeternaEtNaturalis (16 articles) covering the essence of law, the fourfold division of law (eternal, natural, human, divine), and the nature, precepts, universality, mutability, and indelibility of natural law."
-/

namespace FormalSumma.BlindB.I_II_Q90_Q91_Q94

open FormalSumma.Kernel

/-! ## Domain Enumerations & Disputatio Vocabulary -/

/-- Canonical taxonomy of laws treated across `ST I-II, qq. 90-91, 94`. -/
inductive GenusLegis where
  | lexAeterna
  | lexNaturalis
  | lexHumana
  | lexDivinaVetus
  | lexDivinaNova
  | lexFomitis
  deriving DecidableEq, Repr

/-- Distinction separating essential from participated or penal senses of law (`ST I-II, q. 90, a. 1; q. 91, aa. 2, 6`). -/
inductive RespectusLegis where
  | essentialiterRegulans
  | participativeRegulatum
  | inclinatioPoenalis
  deriving DecidableEq, Repr

/-- Distinction separating essential habit from habitual retention (`ST I-II, q. 94, a. 1`). -/
inductive RespectusHabitus where
  | proprieEtEssentialiter
  | habitualiterInRatione
  deriving DecidableEq, Repr

/-- Threefold order of natural inclinations underlying natural-law precepts (`ST I-II, q. 94, a. 2`). -/
inductive OrdoInclinationis where
  | secundumSubstantiam
  | secundumAnimalitatem
  | secundumRationalitatem
  deriving DecidableEq, Repr

/-- Dual consideration of virtuous acts under natural law (`ST I-II, q. 94, a. 3`). -/
inductive RespectusVirtutis where
  | secundumRationemVirtutis
  | secundumPropriamSpeciem
  deriving DecidableEq, Repr

/-- Distinction between common first principles and proper secondary conclusions (`ST I-II, q. 94, aa. 4-6`). -/
inductive RespectusPraecepti where
  | principiumCommune
  | conclusioPropria
  deriving DecidableEq, Repr

/-- Dual aspect of universality of natural law (`ST I-II, q. 94, a. 4`). -/
inductive AspectusUniversalis where
  | quoadRectitudinem
  | quoadNotitiam
  deriving DecidableEq, Repr

/-- Two modes of change in natural law (`ST I-II, q. 94, a. 5`). -/
inductive ModusMutationis where
  | perAdditionem
  | perSubtractionem
  deriving DecidableEq, Repr

/-- Context of abolition from the human heart (`ST I-II, q. 94, a. 6`). -/
inductive AmbitusDeletionis where
  | inUniversali
  | inParticulariOperabili
  deriving DecidableEq, Repr

/-- Dialectical target node in an article's disputatio structure. -/
inductive SedesDisputationis where
  | obj (index : Nat)
  | sedContra (index : Nat)
  deriving DecidableEq, Repr

/-- Dialectical relation tagging each `RES -> OBJ/SC` edge in the corpus packet. -/
inductive ModusResolutio where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-! ## Cluster Specification Record -/

/--
Signature-first specification interface for `I_II_Q90_Q91_Q94_LexAeternaEtNaturalis`.
Captures domain entities over universe `U`, kernel `Lex` ordinances, Scholastic
`QualifiedPred` distinctions, `PerSeNotumStatus` pairs, and the many-to-many
disputatio resolution predicate across all 16 articles.
-/
structure SpecI_II_Q90_Q91_Q94 (U : Type) where
  /-- Kernel four-condition `Lex` projection of any candidate law entity in `U`. -/
  lexOf : U → Lex U
  /-- Taxonomy assignment distinguishing eternal, natural, human, divine (old/new), and fomes laws. -/
  genus : U → GenusLegis
  /-- Whether an entity has the genuine character of law (`lex` *simpliciter*). -/
  estLexSimpliciter : U → Prop
  /-- Qualified predication of `lex` (*essentialiter* vs. *participative* / *poenaliter*). -/
  lexQualificata : QualifiedPred U RespectusLegis
  /-- Rule and measure of human acts (`regula et mensura actuum`). -/
  estRegulaEtMensura : U → Prop
  /-- Inducing or restraining movement toward action (`motus ad recte agendum`). -/
  movetAdAgendum : U → Prop
  /-- Rational principle ordering acts to an end (`ratio`). -/
  estPertinensAdRationem : U → Prop
  /-- Ordering exclusively to a private good rather than the common good. -/
  adBonumPrivatumTantum : U → Prop
  /-- Ultimate end and happiness (`ultimus finis`, `beatitudo`). -/
  estUltimusFinis : U → Prop
  /-- Whether a law directs acts toward ultimate beatitude via the common good. -/
  ordinatAdBeatitudinem : U → Prop
  /-- Whether an agent is a private person lacking public authority. -/
  estPersonaPrivata : U → Prop
  /-- Whether an agent bears the care of the community (`cura communitatis`). -/
  habetCuramCommunitatis : U → Prop
  /-- Whether agent `x` is competent to enact law `l`. -/
  competitCondereLegem : U → U → Prop
  /-- Whether the whole multitude holds legislative authority for law `l`. -/
  estTotaMultitudo : U → Prop
  /-- Whether law `l` is applied to subjects by promulgation (`promulgatio`). -/
  estApplicataPerPromulgationem : U → Prop
  /-- Whether a law obtains its binding force (`vis obligandi`). -/
  habetVimObligandi : U → Prop
  /-- Whether an ordinance is timeless / eternal in the divine reason (`lex aeterna`). -/
  estAeternaInRationeDivina : U → Prop
  /-- Governance of all created things by divine providence. -/
  gubernatUniversum : U → Prop
  /-- Rational participation of law `n` in eternal law `e` (`participatio`). -/
  estParticipatioInRationali : U → U → Prop
  /-- Derivation of human law `h` from natural law `n` via `DerivatioLegis`. -/
  derivaturEx : U → U → DerivatioLegis → Prop
  /-- Whether a law directs human beings toward a supernatural ultimate end. -/
  dirigitAdFinemSupernaturalem : U → Prop
  /-- Whether a law judges and regulates interior acts as well as exterior acts. -/
  regulatActusInteriores : U → Prop
  /-- Whether a law eliminates uncertainty of human judgment and leaves no evil unpunished. -/
  certificatIudiciumEtPunitMalum : U → Prop
  /-- Ordering relation between `lex vetus` (`v`) and `lex nova` (`n`) as imperfect to perfect. -/
  estImperfectaRespectu : U → U → Prop
  /-- Unity of divine law genus encompassing both `lex vetus` and `lex nova`. -/
  estLexDivina : U → Prop
  /-- Qualified predication of `habitus` (*proprie* vs. *habitualiter*). -/
  habitusPred : QualifiedPred U RespectusHabitus
  /-- Whether an entity is the habit of `synderesis`. -/
  estSynderesis : U → Prop
  /-- Whether precept/law `p` is habitually retained inside habit `s`. -/
  contineturInHabitu : U → U → Prop
  /-- First practical principle (`bonum est faciendum et prosequendum, et malum vitandum`). -/
  estPrimumPraeceptum : U → Prop
  /-- Self-evidence status (`quoad se` vs. `quoad nos`) of a precept (`per se notum`). -/
  perSeNotumDe : U → PerSeNotumStatus
  /-- Natural-law precepts belonging to a given law `l` under inclination order `o`. -/
  continetPraeceptum : U → U → OrdoInclinationis → Prop
  /-- Whether precept `p` is rooted in the first practical principle `p0`. -/
  fundaturInPrimoPraecepto : U → U → Prop
  /-- Whether an entity `a` is an act of virtue. -/
  estActusVirtutis : U → Prop
  /-- Whether act `a` is prescribed by natural law `n` under consideration `r`. -/
  praecipiturSecundum : U → U → RespectusVirtutis → Prop
  /-- Classification of a precept as a common first principle vs. proper conclusion. -/
  gradusPraecepti : U → RespectusPraecepti
  /-- Whether precept `p` holds identically for all rational agents under aspect `a`. -/
  estIdemApudOmnes : U → AspectusUniversalis → Prop
  /-- Whether precept `p` holds in most cases (`ut in pluribus`). -/
  tenetUtInPluribus : U → Prop
  /-- Whether precept `p` can suffer rare defect due to impediment or perverted reason. -/
  patiturDefectumInPaucioribus : U → Prop
  /-- Whether natural law `n` permits change under mode `m` for precept level `r`. -/
  potestMutari : U → ModusMutationis → RespectusPraecepti → Prop
  /-- Whether precept `p` can be blotted out from the human heart in scope `a`. -/
  potestDeleri : U → AmbitusDeletionis → Prop
  /-- Many-to-many disputatio edge: article `stId`, response index `resIdx`, target node, and dialectical mode. -/
  disputatioEdge : String → Nat → SedesDisputationis → ModusResolutio → Prop

/-! ## Helper Predicates for Disputatio Signatures -/

/-- Exact disputatio pattern for articles where all three responses refute their corresponding objections. -/
def disputatio_3obj_refuted {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) (stId : String) : Prop :=
  S.disputatioEdge stId 1 (SedesDisputationis.obj 1) ModusResolutio.refutedPremise ∧
  S.disputatioEdge stId 2 (SedesDisputationis.obj 2) ModusResolutio.refutedPremise ∧
  S.disputatioEdge stId 3 (SedesDisputationis.obj 3) ModusResolutio.refutedPremise

/-! ## Question 90: De essentia legis (`I-II.q90.a1` – `I-II.q90.a4`) -/

/--
@provenance st_id="I-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Ratio", "Motus", "Participatio", "Simpliciter"]
@english_summary "Law is a rule and measure of human acts inducing or restraining action; since the rule and measure of human acts is reason, law pertains essentially to reason and only by participation to that which is ruled."
-/
def thesis_I_II_q90_a1 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∀ l, S.estLexSimpliciter l →
    S.estRegulaEtMensura l ∧
    S.movetAdAgendum l ∧
    S.estPertinensAdRationem l ∧
    (S.lexOf l).estOrdinatioRationis) ∧
  (∀ l, S.lexQualificata.simpliciter l →
    S.lexQualificata.secundumQuid RespectusLegis.essentialiterRegulans l) ∧
  (S.disputatioEdge "I-II.q90.a1" 1 (SedesDisputationis.obj 1) ModusResolutio.distinguishedSecundumQuid ∧
   S.disputatioEdge "I-II.q90.a1" 2 (SedesDisputationis.obj 2) ModusResolutio.distinguishedSecundumQuid ∧
   S.disputatioEdge "I-II.q90.a1" 3 (SedesDisputationis.obj 3) ModusResolutio.refutedPremise)

/--
@provenance st_id="I-II.q90.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "UltimusFinis", "Beatitudo", "BonumCommune", "Ratio"]
@english_summary "Because the first principle in practical matters is the ultimate end (beatitudo) and every part is ordered to the whole, law is always directed to the common good and never merely to a private good."
-/
def thesis_I_II_q90_a2 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∀ l, S.estLexSimpliciter l →
    (S.lexOf l).adBonumCommune ∧
    S.ordinatAdBeatitudinem l ∧
    ¬ S.adBonumPrivatumTantum l) ∧
  disputatio_3obj_refuted S "I-II.q90.a2"

/--
@provenance st_id="I-II.q90.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "BonumCommune", "Ratio", "Simpliciter"]
@english_summary "Ordering anything to the common good belongs either to the whole multitude or to the public person who holds the care of the community; hence the reason of a private individual alone is not competent to make laws."
-/
def thesis_I_II_q90_a3 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∀ l, S.estLexSimpliciter l →
    (S.lexOf l).aCuraCommunitatis ∧
    (S.estTotaMultitudo l ∨ ∃ a, S.habetCuramCommunitatis a ∧ S.competitCondereLegem a l)) ∧
  (∀ a l, S.estPersonaPrivata a ∧ ¬ S.habetCuramCommunitatis a → ¬ S.competitCondereLegem a l) ∧
  disputatio_3obj_refuted S "I-II.q90.a3"

/--
@provenance st_id="I-II.q90.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Promulgatio", "BonumCommune", "Ratio", "Simpliciter"]
@english_summary "Promulgation is essential to law because a rule and measure binds only when applied to those governed by it. This completes the four essential conditions of a true law (estLexVera): ordinance of reason, for the common good, by one having care of the community, and promulgated."
-/
def thesis_I_II_q90_a4 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∀ l, S.estLexSimpliciter l →
    S.estApplicataPerPromulgationem l ∧
    (S.lexOf l).promulgatio ∧
    S.habetVimObligandi l) ∧
  (∀ l, S.estLexSimpliciter l ↔
    estLexVera (S.lexOf l)) ∧
  (∀ l, estLexVera (S.lexOf l) ↔
    (S.lexOf l).estOrdinatioRationis ∧
    (S.lexOf l).adBonumCommune ∧
    (S.lexOf l).aCuraCommunitatis ∧
    (S.lexOf l).promulgatio) ∧
  disputatio_3obj_refuted S "I-II.q90.a4"

/-! ## Question 91: De legum diversitate (`I-II.q91.a1` – `I-II.q91.a6`) -/

/--
@provenance st_id="I-II.q91.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Ratio", "Esse", "Promulgatio", "Simpliciter"]
@english_summary "Because the entire universe is governed by divine providence, the rational plan of governance in God holds the nature of law; since divine reason conceives nothing temporally, there exists an eternal law (lex aeterna)."
-/
def thesis_I_II_q91_a1 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∃ e,
    S.genus e = GenusLegis.lexAeterna ∧
    S.estLexSimpliciter e ∧
    estLexVera (S.lexOf e) ∧
    S.estAeternaInRationeDivina e ∧
    S.gubernatUniversum e) ∧
  (S.disputatioEdge "I-II.q91.a1" 1 (SedesDisputationis.obj 1) ModusResolutio.refutedPremise ∧
   S.disputatioEdge "I-II.q91.a1" 2 (SedesDisputationis.obj 2) ModusResolutio.refutedPremise ∧
   S.disputatioEdge "I-II.q91.a1" 3 (SedesDisputationis.obj 3) ModusResolutio.distinguishedSecundumQuid)

/--
@provenance st_id="I-II.q91.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Participatio", "Ratio", "Natura", "Lex"]
@english_summary "All things participate in the eternal law as measured by it, and the rational creature participates in it intellectually and rationally; this participation of the eternal law in the rational creature is the natural law (lex naturalis)."
-/
def thesis_I_II_q91_a2 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∃ n e,
    S.genus n = GenusLegis.lexNaturalis ∧
    S.genus e = GenusLegis.lexAeterna ∧
    S.estLexSimpliciter n ∧
    estLexVera (S.lexOf n) ∧
    S.estParticipatioInRationali n e ∧
    S.lexQualificata.secundumQuid RespectusLegis.participativeRegulatum n) ∧
  disputatio_3obj_refuted S "I-II.q91.a2"

/--
@provenance st_id="I-II.q91.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "LexNaturalis", "Ratio", "PerSeNotum", "Lex"]
@english_summary "Just as speculative reason proceeds from naturally known indemonstrable principles to scientific conclusions, practical reason proceeds from the common precepts of natural law to particular dispositions, constituting human law (lex humana)."
-/
def thesis_I_II_q91_a3 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∃ h n d,
    S.genus h = GenusLegis.lexHumana ∧
    S.genus n = GenusLegis.lexNaturalis ∧
    S.estLexSimpliciter h ∧
    estLexVera (S.lexOf h) ∧
    S.derivaturEx h n d) ∧
  disputatio_3obj_refuted S "I-II.q91.a3"

/--
@provenance st_id="I-II.q91.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexDivina", "LexNaturalis", "LexHumana", "UltimusFinis", "Beatitudo"]
@english_summary "Beyond natural and human law, a divine law (lex divina) was needed to direct human conduct to its supernatural end, remove uncertainty in human judgment, regulate interior acts, and ensure that no evil remains unpunished."
-/
def thesis_I_II_q91_a4 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∃ d,
    S.estLexDivina d ∧
    (S.genus d = GenusLegis.lexDivinaVetus ∨ S.genus d = GenusLegis.lexDivinaNova) ∧
    S.estLexSimpliciter d ∧
    estLexVera (S.lexOf d) ∧
    S.dirigitAdFinemSupernaturalem d ∧
    S.regulatActusInteriores d ∧
    S.certificatIudiciumEtPunitMalum d) ∧
  disputatio_3obj_refuted S "I-II.q91.a4"

/--
@provenance st_id="I-II.q91.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexDivina", "LexVetus", "LexNova", "Simpliciter", "Iustitia"]
@english_summary "Divine law is distinguished into the Old Law (lex vetus) and the New Law (lex nova), related not as contrary laws but as imperfect to perfect within the same divine order."
-/
def thesis_I_II_q91_a5 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∃ v n,
    S.genus v = GenusLegis.lexDivinaVetus ∧
    S.genus n = GenusLegis.lexDivinaNova ∧
    S.estLexDivina v ∧
    S.estLexDivina n ∧
    v ≠ n ∧
    S.estImperfectaRespectu v n) ∧
  (S.disputatioEdge "I-II.q91.a5" 1 (SedesDisputationis.obj 1) ModusResolutio.refutedPremise ∧
   S.disputatioEdge "I-II.q91.a5" 2 (SedesDisputationis.obj 2) ModusResolutio.refutedPremise ∧
   S.disputatioEdge "I-II.q91.a5" 3 (SedesDisputationis.obj 3) ModusResolutio.distinguishedSecundumQuid)

/--
@provenance st_id="I-II.q91.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Participatio", "Iustitia", "Simpliciter", "Ratio"]
@english_summary "The inclination of sensuality in the fomes of sin is not law properly and essentially (simpliciter), because it departs from reason; it is termed a law only by participation and penal consequence under divine justice."
-/
def thesis_I_II_q91_a6 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∀ f, S.genus f = GenusLegis.lexFomitis →
    ¬ S.estLexSimpliciter f ∧
    ¬ S.lexQualificata.simpliciter f ∧
    S.lexQualificata.secundumQuid RespectusLegis.inclinatioPoenalis f) ∧
  disputatio_3obj_refuted S "I-II.q91.a6"

/-! ## Question 94: De lege naturali (`I-II.q94.a1` – `I-II.q94.a6`) -/

/--
@provenance st_id="I-II.q94.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Habitus", "Habitualiter", "Simpliciter", "Ratio"]
@english_summary "Natural law is not a habit properly and essentially (simpliciter), because it is something constituted by reason rather than a habit itself; however, OBJ_3 is conceded secundum quid insofar as its precepts are retained habitually (habitualiter) in reason, and RES_4 qualifies SC_1 by distinguishing synderesis as the habit holding those precepts."
-/
def thesis_I_II_q94_a1 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∀ n, S.genus n = GenusLegis.lexNaturalis →
    ¬ S.habitusPred.simpliciter n ∧
    S.habitusPred.secundumQuid RespectusHabitus.habitualiterInRatione n) ∧
  (∀ n s, S.genus n = GenusLegis.lexNaturalis ∧ S.estSynderesis s →
    S.contineturInHabitu n s ∧ n ≠ s) ∧
  (S.disputatioEdge "I-II.q94.a1" 1 (SedesDisputationis.obj 1) ModusResolutio.refutedPremise ∧
   S.disputatioEdge "I-II.q94.a1" 2 (SedesDisputationis.obj 2) ModusResolutio.refutedPremise ∧
   S.disputatioEdge "I-II.q94.a1" 3 (SedesDisputationis.obj 3) ModusResolutio.concededSecundumQuid ∧
   S.disputatioEdge "I-II.q94.a1" 4 (SedesDisputationis.sedContra 1) ModusResolutio.qualifiedSedContra)

/--
@provenance st_id="I-II.q94.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "PerSeNotum", "QuoadNos", "SecundumSe", "Ens", "Substantia", "Natura"]
@english_summary "The precepts of natural law relate to practical reason as first self-evident principles (per se nota, distinguished quoad se vs. quoad nos) relate to speculative reason; grounded on the single first precept concerning good and evil, natural law contains multiple precepts ordered to human natural inclinations."
-/
def thesis_I_II_q94_a2 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∀ n, S.genus n = GenusLegis.lexNaturalis →
    ∃ p0,
      S.estPrimumPraeceptum p0 ∧
      (S.perSeNotumDe p0).quoadSe ∧
      (S.perSeNotumDe p0).quoadNos ∧
      (∀ o : OrdoInclinationis, ∃ p, S.continetPraeceptum n p o ∧ S.fundaturInPrimoPraecepto p p0)) ∧
  disputatio_3obj_refuted S "I-II.q94.a2"

/--
@provenance st_id="I-II.q94.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Ratio", "Natura", "Simpliciter"]
@english_summary "Under the formal aspect of being virtuous (secundum rationem virtutis), all acts of virtue are prescribed by natural law; considered according to their proper species in themselves, not every virtuous act is directly prescribed by natural law."
-/
def thesis_I_II_q94_a3 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∀ n, S.genus n = GenusLegis.lexNaturalis →
    (∀ a, S.estActusVirtutis a → S.praecipiturSecundum n a RespectusVirtutis.secundumRationemVirtutis) ∧
    (∃ a, S.estActusVirtutis a ∧ ¬ S.praecipiturSecundum n a RespectusVirtutis.secundumPropriamSpeciem)) ∧
  disputatio_3obj_refuted S "I-II.q94.a3"

/--
@provenance st_id="I-II.q94.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Ratio", "PerSeNotum", "QuoadNos", "SecundumSe"]
@english_summary "As to its common first principles, natural law is the same for all both in truth (rectitude) and in knowledge; as to proper conclusions, it is the same in most cases, yet may fail in a few cases as to rectitude or knowledge through impediments or perverted reason."
-/
def thesis_I_II_q94_a4 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∀ p, S.gradusPraecepti p = RespectusPraecepti.principiumCommune →
    S.estIdemApudOmnes p AspectusUniversalis.quoadRectitudinem ∧
    S.estIdemApudOmnes p AspectusUniversalis.quoadNotitiam) ∧
  (∀ p, S.gradusPraecepti p = RespectusPraecepti.conclusioPropria →
    S.tenetUtInPluribus p ∧
    S.patiturDefectumInPaucioribus p) ∧
  disputatio_3obj_refuted S "I-II.q94.a4"

/--
@provenance st_id="I-II.q94.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "LexDivina", "LexHumana", "Natura", "Simpliciter"]
@english_summary "Natural law can be changed by way of addition (through divine and human law), but by way of subtraction it is altogether immutable in its first common principles, permitting rare exceptions only in proper secondary conclusions due to special causes."
-/
def thesis_I_II_q94_a5 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∀ n, S.genus n = GenusLegis.lexNaturalis →
    S.potestMutari n ModusMutationis.perAdditionem RespectusPraecepti.principiumCommune ∧
    S.potestMutari n ModusMutationis.perAdditionem RespectusPraecepti.conclusioPropria ∧
    ¬ S.potestMutari n ModusMutationis.perSubtractionem RespectusPraecepti.principiumCommune ∧
    S.potestMutari n ModusMutationis.perSubtractionem RespectusPraecepti.conclusioPropria) ∧
  (S.disputatioEdge "I-II.q94.a5" 1 (SedesDisputationis.obj 1) ModusResolutio.refutedPremise ∧
   S.disputatioEdge "I-II.q94.a5" 2 (SedesDisputationis.obj 2) ModusResolutio.refutedPremise ∧
   S.disputatioEdge "I-II.q94.a5" 3 (SedesDisputationis.obj 3) ModusResolutio.distinguishedSecundumQuid)

/--
@provenance st_id="I-II.q94.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Ratio", "Habitus", "PerSeNotum"]
@english_summary "The most common precepts of natural law cannot be abolished from the human heart in general, though they can be blotted out in a particular action when passion hinders reason; secondary precepts can be erased by evil persuasions, corrupt habits, or vicious customs."
-/
def thesis_I_II_q94_a6 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
  (∀ p, S.gradusPraecepti p = RespectusPraecepti.principiumCommune →
    ¬ S.potestDeleri p AmbitusDeletionis.inUniversali ∧
    S.potestDeleri p AmbitusDeletionis.inParticulariOperabili) ∧
  (∀ p, S.gradusPraecepti p = RespectusPraecepti.conclusioPropria →
    S.potestDeleri p AmbitusDeletionis.inUniversali) ∧
  disputatio_3obj_refuted S "I-II.q94.a6"

/-! ## Cluster-Level Conjunction -/

/-- Complete BlindB specification conjunction across all 16 articles of `I_II_Q90_Q91_Q94_LexAeternaEtNaturalis`. -/
def thesis_cluster_I_II_Q90_Q91_Q94 {U : Type} (S : SpecI_II_Q90_Q91_Q94 U) : Prop :=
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

end FormalSumma.BlindB.I_II_Q90_Q91_Q94
