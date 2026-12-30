import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q90_Q91_Q94

/-!
@provenance st_id="I-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "LexAeterna", "LexNaturalis", "LexHumana", "LexDivina", "LexVetus", "LexNova", "Ratio", "Motus", "Beatitudo", "UltimusFinis", "BonumCommune", "Promulgatio", "Esse", "Participatio", "Natura", "Iustitia", "Simpliciter", "SecundumQuid", "Habitus", "Habitualiter", "Ens", "Substantia", "PerSe", "PerSeNotum", "QuoadNos", "SecundumSe"]
@english_summary "Adjudicated Lean 4 formalization of cluster I_II_Q90_Q91_Q94_LexAeternaEtNaturalis (16 articles, ST I-II qq. 90, 91, 94) synthesizing BlindA and BlindB specifications over a concrete non-vacuous carrier state with explicit IP-201..IP-205 premises and many-to-many Disputatio resolution proofs."
-/

namespace FormalSumma.Adjudicated.I_II_Q90_Q91_Q94

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q90_Q91_Q94

/-! ## Adjudicated Cluster Vocabulary -/

/-- Canonical taxonomy of laws treated across `ST I-II, qq. 90-91, 94`. -/
inductive SpeciesLegis where
  | lexAeterna
  | lexNaturalis
  | lexHumana
  | lexDivina
  | lexVetus
  | lexNova
  | lexFomitis
  deriving DecidableEq, Repr

/-- Mode in which law or direction is present in a subject (`ST I-II, q. 90, a. 1; q. 91, aa. 2, 6`). -/
inductive ModusInLegem where
  | essentialiterRegulans
  | participativeRegulata
  | poenaliterInFomite
  deriving DecidableEq, Repr

/-- Respectus separating proper/essential habit from habitual retention (`ST I-II, q. 94, a. 1`). -/
inductive ModusHabitus where
  | essentialiter
  | habitualiter
  deriving DecidableEq, Repr

/-- Respectus for the unity and distinction of `LexDivina` (`ST I-II, q. 91, a. 5`). -/
inductive ModusUnitatisDivinae where
  | unitasFinisUltimi
  | pluralitasStatusImperfectiEtPerfecti
  deriving DecidableEq, Repr

/-- Four reasons establishing the suppositional necessity of `LexDivina` (`ST I-II, q. 91, a. 4`). -/
inductive RatioNecessitatisDivinae where
  | adFinemSupernaturalem
  | incertitudoIudiciiHumani
  | interiorumMotuumDirectio
  | prohibitioOmniumMalorum
  deriving DecidableEq, Repr

/-- Hierarchy of precepts in `LexNaturalis` (`ST I-II, q. 94, aa. 2, 4-6`). -/
inductive GradusPraecepti where
  | primumPraeceptum
  | principiumCommune
  | conclusioPropria
  | praeceptumSecundarium
  deriving DecidableEq, Repr

/-- Threefold order of natural inclinations grounding natural-law precepts (`ST I-II, q. 94, a. 2`). -/
inductive OrdoInclinatio where
  | conservatioSubstantiae
  | coniunctioEtEducatio
  | veritasDeDeoEtSocietas
  deriving DecidableEq, Repr

/-- Dual consideration of virtuous acts under natural law (`ST I-II, q. 94, a. 3`). -/
inductive RatioVirtutis where
  | subRationeVirtuosi
  | secundumPropriamSpeciem
  deriving DecidableEq, Repr

/-- Two modes of understanding change (`mutatio`) in `LexNaturalis` (`ST I-II, q. 94, a. 5`). -/
inductive ModusMutationis where
  | perAdditionem
  | perSubtractionem
  deriving DecidableEq, Repr

/-- Dual aspect of universality of natural law (`ST I-II, q. 94, a. 4`). -/
inductive ModusUniversalitatis where
  | secundumRectitudinem
  | secundumNotitiam
  deriving DecidableEq, Repr

/-- Scope of cognitive application and indelibility (`ST I-II, q. 94, aa. 4, 6`). -/
inductive AmbitusApplicationis where
  | inUniversali
  | inParticulariOperabili
  deriving DecidableEq, Repr

/-- Structural loci within an article's Scholastic *Disputatio*. -/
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

/-- Dialectical relation tagging each many-to-many `RES -> OBJ/SC` edge. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-! ## Canonical Adjudicated State -/

/--
Canonical, universe-free carrier state for cluster `I_II_Q90_Q91_Q94_LexAeternaEtNaturalis`.
Designed for direct instantiation over a faithful model `Ω₀` and minimal single-field
counterfeit mutations (`OBJ-*` / `MUT-*`) satisfying `Mutant M ∧ ¬ RespondeoBody M`.
-/
structure I_II_Q90_Q91_Q94State where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-201..IP-205`). -/
  ip : ImplicitPremisesI_II_Q90_Q91_Q94
  /-- Three-tier Thomistic modality separating absolute, suppositional, and fittingness claims. -/
  modalis : OrdoModalis
  /-- Kernel four-condition `Lex` record associated with each species of law. -/
  lexOf : SpeciesLegis → Lex Unit
  /-- Whether a law species possesses the genuine nature of law *simpliciter*. -/
  estLexSimpliciter : SpeciesLegis → Prop
  /-- Qualified predication of `lex` (*essentialiter* vs. *participative* vs. *poenaliter*). -/
  lexQualificata : QualifiedPred SpeciesLegis ModusInLegem
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Q90: Essence of law
  estRegulaEtMensura : SpeciesLegis → Prop
  movetAdAgendum : SpeciesLegis → Prop
  estPertinensAdRationem : SpeciesLegis → Prop
  estImperiumFormaliterRationis : Prop
  voluntasPraesupponiturInImperio : Prop
  ordinatAdUltimumFinemBeatitudo : SpeciesLegis → Prop
  adBonumPrivatumTantum : SpeciesLegis → Prop
  beatitudoImplBonumCommune : Prop
  legislatorHabetCuramCommunitatis : SpeciesLegis → Prop
  legislatorHabetVimCoactivam : SpeciesLegis → Prop
  personaPrivataPotestMonere : Prop
  personaPrivataPotestCondereLegem : Prop
  habetVimObligandi : SpeciesLegis → Prop
  estPromulgataNaturaliter : Prop
  estPromulgataInScriptura : Prop
  -- Q91: Diversity of laws
  estRatioGubernationisDivinae : SpeciesLegis → Prop
  estAbAeterno : SpeciesLegis → Prop
  gubernatUniversum : SpeciesLegis → Prop
  lexNaturalisParticipatAeternam : Prop
  creaturaRationalisHabetInclinationemNaturalem : Prop
  lexHumanaDerivatExNaturali : DerivatioLegis → Prop
  estLexHumanaLegitima : Prop
  causaNecessitatisDivinae : RatioNecessitatisDivinae → Prop
  estLexVetusImperfecta : Prop
  estLexNovaPerfecta : Prop
  lexVetusImperfectaRespectuNovae : Prop
  unitasDivinaeLegis : QualifiedPred SpeciesLegis ModusUnitatisDivinae
  fomesEstPoenaIustitiaeDivinae : Prop
  -- Q94: Natural law
  estHabitusLegisNaturalis : QualifiedPred SpeciesLegis ModusHabitus
  primumPraeceptumInSynderesi : Prop
  lexNaturalisDistinctaASynderesi : Prop
  perSeNotumPrimumPraeceptum : PerSeNotumStatus
  bonumFaciendumMalumVitandum : Prop
  praeceptumExInclinatione : OrdoInclinatio → Prop
  praecipiturOmnesVirtutes : RatioVirtutis → Prop
  virtusSpecificeRequiritInquisitionem : Prop
  idemApudOmnes : GradusPraecepti → ModusUniversalitatis → Prop
  utInPluribus : GradusPraecepti → ModusUniversalitatis → Prop
  mutabilis : GradusPraecepti → ModusMutationis → Prop
  utInPaucioribusMutabilis : GradusPraecepti → Prop
  deleriPotest : GradusPraecepti → AmbitusApplicationis → Prop
  hinderedByPassioVelHabitus : GradusPraecepti → AmbitusApplicationis → Prop

/-! ## Shared Disputatio Pattern Helper -/

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q90_Q91_Q94State) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-! ## Article-Level Core Clauses Composing `RespondeoBody` -/

/-- `I-II.q90.a1` core doctrinal clause: law pertains essentially to reason. -/
def clause_q90_a1 (M : I_II_Q90_Q91_Q94State) : Prop :=
  (∀ s, s ≠ .lexFomitis →
    M.estRegulaEtMensura s ∧
    M.movetAdAgendum s ∧
    M.estPertinensAdRationem s ∧
    (M.lexOf s).estOrdinatioRationis) ∧
  M.lexQualificata.simpliciter .lexAeterna ∧
  M.lexQualificata.secundumQuid .essentialiterRegulans .lexAeterna ∧
  M.estImperiumFormaliterRationis ∧
  M.voluntasPraesupponiturInImperio ∧
  M.disputatioEdge ⟨"I-II.q90.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q90.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q90.a1"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q90.a2` core doctrinal clause: law is always directed to the common good (`IP-201`, `IP-202`). -/
def clause_q90_a2 (M : I_II_Q90_Q91_Q94State) : Prop :=
  (M.ip.ip_201_aristotelian_practical_reason_teleology →
    M.ip.ip_202_part_whole_common_good_priority →
    M.beatitudoImplBonumCommune) ∧
  (∀ s, s ≠ .lexFomitis →
    (M.lexOf s).adBonumCommune ∧
    M.ordinatAdUltimumFinemBeatitudo s ∧
    ¬ M.adBonumPrivatumTantum s) ∧
  disputatio_3obj_refuted M "I-II.q90.a2"

/-- `I-II.q90.a3` core doctrinal clause: legislative authority belongs to community care (`IP-202`). -/
def clause_q90_a3 (M : I_II_Q90_Q91_Q94State) : Prop :=
  (M.ip.ip_202_part_whole_common_good_priority →
    ∀ s, s ≠ .lexFomitis →
      (M.lexOf s).aCuraCommunitatis ∧
      M.legislatorHabetCuramCommunitatis s ∧
      M.legislatorHabetVimCoactivam s) ∧
  M.personaPrivataPotestMonere ∧
  ¬ M.personaPrivataPotestCondereLegem ∧
  disputatio_3obj_refuted M "I-II.q90.a3"

/-- `I-II.q90.a4` core doctrinal clause: promulgation completes `estLexVera`. -/
def clause_q90_a4 (M : I_II_Q90_Q91_Q94State) : Prop :=
  (∀ s, s ≠ .lexFomitis → M.estLexSimpliciter s) ∧
  (∀ s, M.estLexSimpliciter s ↔ estLexVera (M.lexOf s)) ∧
  (∀ s, estLexVera (M.lexOf s) → (M.lexOf s).promulgatio ∧ M.habetVimObligandi s) ∧
  M.estPromulgataNaturaliter ∧
  M.estPromulgataInScriptura ∧
  disputatio_3obj_refuted M "I-II.q90.a4"

/-- `I-II.q91.a1` core doctrinal clause: existence of eternal law (`IP-203`). -/
def clause_q91_a1 (M : I_II_Q90_Q91_Q94State) : Prop :=
  (M.ip.ip_203_divine_providence_exemplar_eternal_law →
    estLexVera (M.lexOf .lexAeterna) ∧
    M.estRatioGubernationisDivinae .lexAeterna ∧
    M.estAbAeterno .lexAeterna ∧
    M.gubernatUniversum .lexAeterna) ∧
  M.disputatioEdge ⟨"I-II.q91.a1"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q91.a1"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q91.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q91.a2` core doctrinal clause: natural law as rational participation in eternal law. -/
def clause_q91_a2 (M : I_II_Q90_Q91_Q94State) : Prop :=
  estLexVera (M.lexOf .lexNaturalis) ∧
  M.lexNaturalisParticipatAeternam ∧
  M.creaturaRationalisHabetInclinationemNaturalem ∧
  M.lexQualificata.secundumQuid .participativeRegulata .lexNaturalis ∧
  disputatio_3obj_refuted M "I-II.q91.a2"

/-- `I-II.q91.a3` core doctrinal clause: human law derived from natural law (`IP-204`). -/
def clause_q91_a3 (M : I_II_Q90_Q91_Q94State) : Prop :=
  (M.ip.ip_204_speculative_practical_analogy_synderesis →
    estLexVera (M.lexOf .lexHumana) ∧
    M.estLexHumanaLegitima ∧
    (M.lexHumanaDerivatExNaturali .conclusioExPrincipiis ∨
     M.lexHumanaDerivatExNaturali .determinatio)) ∧
  disputatio_3obj_refuted M "I-II.q91.a3"

/-- `I-II.q91.a4` core doctrinal clause: suppositional necessity of Divine law (`IP-205`). -/
def clause_q91_a4 (M : I_II_Q90_Q91_Q94State) : Prop :=
  estLexVera (M.lexOf .lexDivina) ∧
  (∀ r : RatioNecessitatisDivinae, M.causaNecessitatisDivinae r) ∧
  (M.ip.ip_205_supernatural_end_and_salvation_history →
    M.modalis.necessariumExSuppositione (estLexVera (M.lexOf .lexDivina))) ∧
  disputatio_3obj_refuted M "I-II.q91.a4"

/-- `I-II.q91.a5` core doctrinal clause: Old and New Divine laws distinguished as imperfect vs. perfect. -/
def clause_q91_a5 (M : I_II_Q90_Q91_Q94State) : Prop :=
  estLexVera (M.lexOf .lexVetus) ∧
  estLexVera (M.lexOf .lexNova) ∧
  M.estLexVetusImperfecta ∧
  M.estLexNovaPerfecta ∧
  M.lexVetusImperfectaRespectuNovae ∧
  ¬ M.unitasDivinaeLegis.simpliciter .lexDivina ∧
  M.unitasDivinaeLegis.secundumQuid .unitasFinisUltimi .lexDivina ∧
  M.unitasDivinaeLegis.secundumQuid .pluralitasStatusImperfectiEtPerfecti .lexDivina ∧
  M.disputatioEdge ⟨"I-II.q91.a5"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q91.a5"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q91.a5"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q91.a6` core doctrinal clause: `lex fomitis` is not law *simpliciter*, only penally. -/
def clause_q91_a6 (M : I_II_Q90_Q91_Q94State) : Prop :=
  ¬ M.estLexSimpliciter .lexFomitis ∧
  ¬ M.lexQualificata.simpliciter .lexFomitis ∧
  ¬ M.lexQualificata.secundumQuid .essentialiterRegulans .lexFomitis ∧
  M.lexQualificata.secundumQuid .poenaliterInFomite .lexFomitis ∧
  M.fomesEstPoenaIustitiaeDivinae ∧
  disputatio_3obj_refuted M "I-II.q91.a6"

/-- `I-II.q94.a1` core doctrinal clause (non-bijective *Disputatio*): not a habit *simpliciter*, only *habitualiter*. -/
def clause_q94_a1 (M : I_II_Q90_Q91_Q94State) : Prop :=
  ¬ M.estHabitusLegisNaturalis.simpliciter .lexNaturalis ∧
  ¬ M.estHabitusLegisNaturalis.secundumQuid .essentialiter .lexNaturalis ∧
  M.estHabitusLegisNaturalis.secundumQuid .habitualiter .lexNaturalis ∧
  (M.ip.ip_204_speculative_practical_analogy_synderesis →
    M.primumPraeceptumInSynderesi ∧ M.lexNaturalisDistinctaASynderesi) ∧
  M.disputatioEdge ⟨"I-II.q94.a1"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q94.a1"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q94.a1"⟩ .res3 .obj3 .concededSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q94.a1"⟩ .res4 .sc1 .qualifiedSedContra

/-- `I-II.q94.a2` core doctrinal clause: multiple *per se nota* precepts ordered by natural inclinations (`IP-204`). -/
def clause_q94_a2 (M : I_II_Q90_Q91_Q94State) : Prop :=
  (M.ip.ip_204_speculative_practical_analogy_synderesis →
    M.bonumFaciendumMalumVitandum ∧
    M.perSeNotumPrimumPraeceptum.quoadSe ∧
    M.perSeNotumPrimumPraeceptum.quoadNos) ∧
  (∀ o : OrdoInclinatio, M.praeceptumExInclinatione o) ∧
  disputatio_3obj_refuted M "I-II.q94.a2"

/-- `I-II.q94.a3` core doctrinal clause: all virtuous acts under the aspect of virtue vs. proper species. -/
def clause_q94_a3 (M : I_II_Q90_Q91_Q94State) : Prop :=
  M.praecipiturOmnesVirtutes .subRationeVirtuosi ∧
  ¬ M.praecipiturOmnesVirtutes .secundumPropriamSpeciem ∧
  M.virtusSpecificeRequiritInquisitionem ∧
  disputatio_3obj_refuted M "I-II.q94.a3"

/-- `I-II.q94.a4` core doctrinal clause: universality of natural law across common principles and proper conclusions. -/
def clause_q94_a4 (M : I_II_Q90_Q91_Q94State) : Prop :=
  M.idemApudOmnes .principiumCommune .secundumRectitudinem ∧
  M.idemApudOmnes .principiumCommune .secundumNotitiam ∧
  M.utInPluribus .conclusioPropria .secundumRectitudinem ∧
  M.utInPluribus .conclusioPropria .secundumNotitiam ∧
  ¬ M.idemApudOmnes .conclusioPropria .secundumRectitudinem ∧
  ¬ M.idemApudOmnes .conclusioPropria .secundumNotitiam ∧
  disputatio_3obj_refuted M "I-II.q94.a4"

/-- `I-II.q94.a5` core doctrinal clause: mutability by addition vs. immutability of first principles by subtraction. -/
def clause_q94_a5 (M : I_II_Q90_Q91_Q94State) : Prop :=
  M.mutabilis .principiumCommune .perAdditionem ∧
  M.mutabilis .conclusioPropria .perAdditionem ∧
  ¬ M.mutabilis .principiumCommune .perSubtractionem ∧
  M.utInPaucioribusMutabilis .praeceptumSecundarium ∧
  M.mutabilis .praeceptumSecundarium .perSubtractionem ∧
  M.disputatioEdge ⟨"I-II.q94.a5"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q94.a5"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q94.a5"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q94.a6` core doctrinal clause: indelibility of universal common principles from the human heart. -/
def clause_q94_a6 (M : I_II_Q90_Q91_Q94State) : Prop :=
  ¬ M.deleriPotest .principiumCommune .inUniversali ∧
  M.deleriPotest .principiumCommune .inParticulariOperabili ∧
  M.hinderedByPassioVelHabitus .principiumCommune .inParticulariOperabili ∧
  M.deleriPotest .praeceptumSecundarium .inUniversali ∧
  disputatio_3obj_refuted M "I-II.q94.a6"

/-! ## Master Cluster Body (`RespondeoBody`) -/

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 16 articles of
`ST I-II, qq. 90, 91, 94` together with explicit `IP-201..IP-205` bridge premises.
Negating any individual conjunct yields a counterfeit-satisfiable mutant (`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q90_Q91_Q94State) : Prop :=
  allNonPhysicalIP M.ip ∧
  clause_q90_a1 M ∧
  clause_q90_a2 M ∧
  clause_q90_a3 M ∧
  clause_q90_a4 M ∧
  clause_q91_a1 M ∧
  clause_q91_a2 M ∧
  clause_q91_a3 M ∧
  clause_q91_a4 M ∧
  clause_q91_a5 M ∧
  clause_q91_a6 M ∧
  clause_q94_a1 M ∧
  clause_q94_a2 M ∧
  clause_q94_a3 M ∧
  clause_q94_a4 M ∧
  clause_q94_a5 M ∧
  clause_q94_a6 M

/-! ## Question 90: De essentia legis (`I-II.q90.a1` – `I-II.q90.a4`) -/

/--
@provenance st_id="I-II.q90.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Ratio", "Motus", "Participatio", "Simpliciter", "SecundumQuid"]
@english_summary "Law is a rule and measure of human acts inducing or restraining action; it pertains essentially to reason (with command formally belonging to reason while presupposing will) and is predicated of eternal law simpliciter and essentialiterRegulans. [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q90_a1 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    (∀ s, s ≠ .lexFomitis →
      M.estRegulaEtMensura s ∧
      M.movetAdAgendum s ∧
      M.estPertinensAdRationem s ∧
      (M.lexOf s).estOrdinatioRationis) ∧
    M.lexQualificata.simpliciter .lexAeterna ∧
    M.lexQualificata.secundumQuid .essentialiterRegulans .lexAeterna ∧
    M.estImperiumFormaliterRationis ∧
    M.voluntasPraesupponiturInImperio ∧
    M.disputatioEdge ⟨"I-II.q90.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q90.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q90.a1"⟩ .res3 .obj3 .refutedPremise :=
  hB.2.1

/--
@provenance st_id="I-II.q90.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "BonumCommune", "Beatitudo", "UltimusFinis", "Ratio"]
@english_summary "Because the first principle of practical reason is the ultimate end (beatitudo, IP-201) and each part is ordered to the whole (IP-202), every genuine law is ordained to the common good and never merely to a private good. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q90_a2 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    M.beatitudoImplBonumCommune ∧
    (∀ s, s ≠ .lexFomitis →
      (M.lexOf s).adBonumCommune ∧
      M.ordinatAdUltimumFinemBeatitudo s ∧
      ¬ M.adBonumPrivatumTantum s) ∧
    disputatio_3obj_refuted M "I-II.q90.a2" := by
  have ⟨hIP201, hIP202, _, _, _⟩ := hB.1
  have ⟨hBridge, hAll, hDisp⟩ := hB.2.2.1
  exact ⟨hBridge hIP201 hIP202, hAll, hDisp⟩

/--
@provenance st_id="I-II.q90.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "BonumCommune", "Ratio", "Simpliciter"]
@english_summary "Making law belongs properly to the whole multitude or its public vicegerent bearing care of the community with coercive force (IP-202); a private person may advise (monere) but cannot enact law simpliciter. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q90_a3 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    (∀ s, s ≠ .lexFomitis →
      (M.lexOf s).aCuraCommunitatis ∧
      M.legislatorHabetCuramCommunitatis s ∧
      M.legislatorHabetVimCoactivam s) ∧
    M.personaPrivataPotestMonere ∧
    ¬ M.personaPrivataPotestCondereLegem ∧
    disputatio_3obj_refuted M "I-II.q90.a3" := by
  have ⟨_, hIP202, _, _, _⟩ := hB.1
  have ⟨hAuth, hMon, hNoLeg, hDisp⟩ := hB.2.2.2.1
  exact ⟨hAuth hIP202, hMon, hNoLeg, hDisp⟩

/--
@provenance st_id="I-II.q90.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Promulgatio", "BonumCommune", "Ratio", "Natura"]
@english_summary "Promulgation is essential to law so that it obtains binding force, completing the four essential conditions of genuine law captured by Kernel.estLexVera. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q90_a4 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    (∀ s, s ≠ .lexFomitis → estLexVera (M.lexOf s) ∧ M.habetVimObligandi s) ∧
    (∀ s, M.estLexSimpliciter s ↔ estLexVera (M.lexOf s)) ∧
    M.estPromulgataNaturaliter ∧
    M.estPromulgataInScriptura ∧
    disputatio_3obj_refuted M "I-II.q90.a4" := by
  have ⟨hNonFom, hIff, hObl, hNat, hScr, hDisp⟩ := hB.2.2.2.2.1
  refine ⟨fun s hs => ?_, hIff, hNat, hScr, hDisp⟩
  have hVera : estLexVera (M.lexOf s) := (hIff s).mp (hNonFom s hs)
  exact ⟨hVera, (hObl s hVera).2⟩

/-! ## Question 91: De legum diversitate (`I-II.q91.a1` – `I-II.q91.a6`) -/

/--
@provenance st_id="I-II.q91.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "LexAeterna", "Ratio", "Esse", "Promulgatio", "Simpliciter", "SecundumQuid"]
@english_summary "By divine providence exemplarism (IP-203), the eternal rational plan of divine government of the universe exists as LexAeterna and satisfies all four conditions of estLexVera eternally on God's part. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q91_a1 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    estLexVera (M.lexOf .lexAeterna) ∧
    M.estRatioGubernationisDivinae .lexAeterna ∧
    M.estAbAeterno .lexAeterna ∧
    M.gubernatUniversum .lexAeterna ∧
    M.disputatioEdge ⟨"I-II.q91.a1"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q91.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q91.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have ⟨_, _, hIP203, _, _⟩ := hB.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.1
  have ⟨hV, hRat, hAet, hGub⟩ := hCore hIP203
  exact ⟨hV, hRat, hAet, hGub, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q91.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Participatio", "Natura", "Ratio", "Lex"]
@english_summary "Natural law (LexNaturalis) exists in the rational creature as its participation in the eternal law via natural inclination to proper act and end, satisfying estLexVera participatively. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q91_a2 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    estLexVera (M.lexOf .lexNaturalis) ∧
    M.lexNaturalisParticipatAeternam ∧
    M.creaturaRationalisHabetInclinationemNaturalem ∧
    M.lexQualificata.secundumQuid .participativeRegulata .lexNaturalis ∧
    disputatio_3obj_refuted M "I-II.q91.a2" :=
  hB.2.2.2.2.2.2.1

/--
@provenance st_id="I-II.q91.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "LexNaturalis", "Ratio", "PerSeNotum", "Lex"]
@english_summary "Parallel to speculative reason (IP-204), practical reason derives legitimate human law (LexHumana) from common natural-law precepts either by conclusion or by determination, fulfilling estLexVera. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q91_a3 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    estLexVera (M.lexOf .lexHumana) ∧
    M.estLexHumanaLegitima ∧
    (M.lexHumanaDerivatExNaturali .conclusioExPrincipiis ∨
     M.lexHumanaDerivatExNaturali .determinatio) ∧
    disputatio_3obj_refuted M "I-II.q91.a3" := by
  have ⟨_, _, _, hIP204, _⟩ := hB.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.1
  have ⟨hV, hLeg, hDer⟩ := hCore hIP204
  exact ⟨hV, hLeg, hDer, hDisp⟩

/--
@provenance st_id="I-II.q91.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexDivina", "LexNaturalis", "LexHumana", "Beatitudo", "UltimusFinis"]
@english_summary "Beyond natural and human law, Divine law (LexDivina) is necessary ex suppositione (IP-205) for four reasons: supernatural end, uncertainty of human judgment, direction of interior motions, and prohibition of all evils. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q91_a4 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    estLexVera (M.lexOf .lexDivina) ∧
    (∀ r : RatioNecessitatisDivinae, M.causaNecessitatisDivinae r) ∧
    M.modalis.necessariumExSuppositione (estLexVera (M.lexOf .lexDivina)) ∧
    M.modalis.possibile (estLexVera (M.lexOf .lexDivina)) ∧
    disputatio_3obj_refuted M "I-II.q91.a4" := by
  have ⟨_, _, _, _, hIP205⟩ := hB.1
  have ⟨hV, hR, hSuppImpl, hDisp⟩ := hB.2.2.2.2.2.2.2.2.1
  have ⟨hSupp, hPoss⟩ :=
    lexDivina_suppositional_bridge M.ip M.modalis (M.lexOf .lexDivina) hIP205 hSuppImpl
  exact ⟨hV, hR, hSupp, hPoss, hDisp⟩

/--
@provenance st_id="I-II.q91.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexDivina", "LexVetus", "LexNova", "Simpliciter", "SecundumQuid", "Iustitia"]
@english_summary "Divine law is distinguished into Old Law (LexVetus, imperfect state) and New Law (LexNova, perfect state): not one undifferentiated law simpliciter, yet unified secundum quid by ultimate end and twofold by perfection of state. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q91_a5 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    estLexVera (M.lexOf .lexVetus) ∧
    estLexVera (M.lexOf .lexNova) ∧
    M.estLexVetusImperfecta ∧
    M.estLexNovaPerfecta ∧
    M.lexVetusImperfectaRespectuNovae ∧
    ¬ M.unitasDivinaeLegis.simpliciter .lexDivina ∧
    M.unitasDivinaeLegis.secundumQuid .unitasFinisUltimi .lexDivina ∧
    M.unitasDivinaeLegis.secundumQuid .pluralitasStatusImperfectiEtPerfecti .lexDivina ∧
    M.disputatioEdge ⟨"I-II.q91.a5"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q91.a5"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q91.a5"⟩ .res3 .obj3 .distinguishedSecundumQuid :=
  hB.2.2.2.2.2.2.2.2.2.1

/--
@provenance st_id="I-II.q91.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Participatio", "Ratio", "Natura", "Iustitia", "Simpliciter"]
@english_summary "The fomes of sin is not a law simpliciter or essentially (and thus fails estLexVera), but bears the ratio legis only participatively and penally by divine justice withdrawing original justice. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q91_a6 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    ¬ M.estLexSimpliciter .lexFomitis ∧
    ¬ estLexVera (M.lexOf .lexFomitis) ∧
    ¬ M.lexQualificata.simpliciter .lexFomitis ∧
    ¬ M.lexQualificata.secundumQuid .essentialiterRegulans .lexFomitis ∧
    M.lexQualificata.secundumQuid .poenaliterInFomite .lexFomitis ∧
    M.fomesEstPoenaIustitiaeDivinae ∧
    disputatio_3obj_refuted M "I-II.q91.a6" := by
  have hIff := hB.2.2.2.2.1.2.1 .lexFomitis
  have ⟨hNotSimp, hNotQual, hNotEss, hPoen, hJust, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.1
  refine ⟨hNotSimp, fun hV => hNotSimp (hIff.mpr hV), hNotQual, hNotEss, hPoen, hJust, hDisp⟩

/-! ## Question 94: De lege naturali (`I-II.q94.a1` – `I-II.q94.a6`) -/

/--
@provenance st_id="I-II.q94.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Habitus", "Habitualiter", "Simpliciter", "SecundumQuid"]
@english_summary "Natural law is NOT a habit simpliciter or essentialiter; OBJ_3 is conceded secundum quid insofar as its precepts are retained habitualiter in synderesis (IP-204), while RES_4 qualifies SC_1. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:CONCEDED_SECUNDUM_QUID; RES_4->SC_1:QUALIFIED_SED_CONTRA]"
-/
theorem thm_I_II_q94_a1 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    ¬ M.estHabitusLegisNaturalis.simpliciter .lexNaturalis ∧
    ¬ M.estHabitusLegisNaturalis.secundumQuid .essentialiter .lexNaturalis ∧
    M.estHabitusLegisNaturalis.secundumQuid .habitualiter .lexNaturalis ∧
    M.primumPraeceptumInSynderesi ∧
    M.lexNaturalisDistinctaASynderesi ∧
    M.disputatioEdge ⟨"I-II.q94.a1"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q94.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q94.a1"⟩ .res3 .obj3 .concededSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q94.a1"⟩ .res4 .sc1 .qualifiedSedContra := by
  have ⟨_, _, _, hIP204, _⟩ := hB.1
  have ⟨hNotSimp, hNotEss, hHab, hSyn, hR1, hR2, hR3, hR4⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hInSyn, hDist⟩ := hSyn hIP204
  have hDistinguo :=
    distinguo_simpliciter_secundumQuid M.estHabitusLegisNaturalis .lexNaturalis .habitualiter hNotSimp hHab
  exact ⟨hDistinguo.1, hNotEss, hDistinguo.2, hInSyn, hDist, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I-II.q94.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Ens", "Substantia", "PerSe", "PerSeNotum", "QuoadNos", "SecundumSe", "Ratio"]
@english_summary "By the speculative-practical analogy (IP-204), the first precept (bonum est faciendum et prosequendum, et malum vitandum) is per se notum both quoad se and quoad nos, grounding multiple precepts ordered to the threefold order of natural inclinations. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q94_a2 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    M.bonumFaciendumMalumVitandum ∧
    M.perSeNotumPrimumPraeceptum.quoadSe ∧
    M.perSeNotumPrimumPraeceptum.quoadNos ∧
    (∀ o : OrdoInclinatio, M.praeceptumExInclinatione o) ∧
    disputatio_3obj_refuted M "I-II.q94.a2" := by
  have ⟨_, _, _, hIP204, _⟩ := hB.1
  have ⟨hCore, hOrd, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hBon, hQS, hQN⟩ := hCore hIP204
  exact ⟨hBon, hQS, hQN, hOrd, hDisp⟩

/--
@provenance st_id="I-II.q94.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Ratio", "Natura", "Habitus"]
@english_summary "All virtuous acts belong to natural law under the aspect of virtuous (acting according to reason), whereas according to their proper species some are not immediately prescribed without rational inquiry. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q94_a3 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    M.praecipiturOmnesVirtutes .subRationeVirtuosi ∧
    ¬ M.praecipiturOmnesVirtutes .secundumPropriamSpeciem ∧
    M.virtusSpecificeRequiritInquisitionem ∧
    disputatio_3obj_refuted M "I-II.q94.a3" :=
  hB.2.2.2.2.2.2.2.2.2.2.2.2.2.1

/--
@provenance st_id="I-II.q94.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Ratio", "Simpliciter", "SecundumQuid", "PerSeNotum", "QuoadNos", "SecundumSe"]
@english_summary "Common principles of natural law are identical for all both in rectitude and in knowledge; proper secondary conclusions hold ut in pluribus but fail for some both in rectitude and knowledge. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q94_a4 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    M.idemApudOmnes .principiumCommune .secundumRectitudinem ∧
    M.idemApudOmnes .principiumCommune .secundumNotitiam ∧
    M.utInPluribus .conclusioPropria .secundumRectitudinem ∧
    M.utInPluribus .conclusioPropria .secundumNotitiam ∧
    ¬ M.idemApudOmnes .conclusioPropria .secundumRectitudinem ∧
    ¬ M.idemApudOmnes .conclusioPropria .secundumNotitiam ∧
    disputatio_3obj_refuted M "I-II.q94.a4" :=
  hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1

/--
@provenance st_id="I-II.q94.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "LexDivina", "LexHumana", "Simpliciter", "SecundumQuid"]
@english_summary "Natural law may be changed by way of addition; by way of subtraction it is altogether immutable in its common first principles, permitting rare exceptions only in secondary precepts (ut in paucioribus). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q94_a5 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    M.mutabilis .principiumCommune .perAdditionem ∧
    M.mutabilis .conclusioPropria .perAdditionem ∧
    ¬ M.mutabilis .principiumCommune .perSubtractionem ∧
    M.utInPaucioribusMutabilis .praeceptumSecundarium ∧
    M.mutabilis .praeceptumSecundarium .perSubtractionem ∧
    M.disputatioEdge ⟨"I-II.q94.a5"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q94.a5"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q94.a5"⟩ .res3 .obj3 .distinguishedSecundumQuid :=
  hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1

/--
@provenance st_id="I-II.q94.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNaturalis", "Ratio", "Habitus", "Simpliciter"]
@english_summary "The most general precepts of natural law cannot be blotted out from the human heart in universal, though particular application can be hindered by passion or corrupt habit; secondary precepts can be erased in universal. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q94_a6 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    ¬ M.deleriPotest .principiumCommune .inUniversali ∧
    M.deleriPotest .principiumCommune .inParticulariOperabili ∧
    M.hinderedByPassioVelHabitus .principiumCommune .inParticulariOperabili ∧
    M.deleriPotest .praeceptumSecundarium .inUniversali ∧
    disputatio_3obj_refuted M "I-II.q94.a6" :=
  hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2

/-! ## Landmark Many-to-Many *Disputatio* Resolution Theorems -/

/--
Landmark *Disputatio* resolution for `I-II.q90.a4`:
Unpacks all four essential conditions of `Kernel.estLexVera` (`estOrdinatioRationis`,
`adBonumCommune`, `aCuraCommunitatis`, `promulgatio`) for every genuine law species,
proves binding force, separates `lexFomitis` as failing `estLexVera`, and certifies
all three objection refutations.
-/
theorem disputatio_I_II_q90_a4_four_conditions (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    (∀ s, s ≠ .lexFomitis →
      (M.lexOf s).estOrdinatioRationis ∧
      (M.lexOf s).adBonumCommune ∧
      (M.lexOf s).aCuraCommunitatis ∧
      (M.lexOf s).promulgatio ∧
      M.habetVimObligandi s) ∧
    ¬ estLexVera (M.lexOf .lexFomitis) ∧
    disputatio_3obj_refuted M "I-II.q90.a4" := by
  have ⟨hVeraAll, _, _, _, hDisp⟩ := thm_I_II_q90_a4 M hB
  have hNotFom := (thm_I_II_q91_a6 M hB).2.1
  refine ⟨fun s hs => ?_, hNotFom, hDisp⟩
  have ⟨⟨hOrd, hCom, hCur, hPro⟩, hObl⟩ := hVeraAll s hs
  exact ⟨hOrd, hCom, hCur, hPro, hObl⟩

/--
Physics-invariance corollary for `I-II.q90.a4`:
Every non-fomes species satisfies `estLexVera` under any `PhysicalCosmology` instance
(including `ModernDetachedCosmology`), invoking `estLexVera_independent_of_physical_cosmology`.
-/
theorem disputatio_I_II_q90_a4_physics_invariant
    [C : PhysicalCosmology]
    (Pphys : @PhysicalCosmologyPremisesI_II_Q90_Q91_Q94 C)
    (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M)
    (s : SpeciesLegis) (hs : s ≠ .lexFomitis) :
    estLexVera (M.lexOf s) := by
  have ⟨⟨hOrd, hCom, hCur, hPro⟩, _⟩ := (thm_I_II_q90_a4 M hB).1 s hs
  exact estLexVera_independent_of_physical_cosmology Pphys (M.lexOf s) hOrd hCom hCur hPro

/--
Landmark *Disputatio* resolution for `I-II.q91.a1`–`a4`:
Establishes the fourfold Thomistic hierarchy `LexAeterna -> LexNaturalis -> LexHumana`
together with `LexDivina` as necessary *ex suppositione* (preserving modal separation
via `lexDivina_suppositional_bridge`), and verifies the dialectical edges including the
`RES_3 -> OBJ_3 : DISTINGUISHED_SECUNDUM_QUID` nuance at `I-II.q91.a1`.
-/
theorem disputatio_I_II_q91_a1_a4_hierarchy (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    (estLexVera (M.lexOf .lexAeterna) ∧
      M.estRatioGubernationisDivinae .lexAeterna ∧
      M.estAbAeterno .lexAeterna ∧
      M.gubernatUniversum .lexAeterna) ∧
    (estLexVera (M.lexOf .lexNaturalis) ∧
      M.lexNaturalisParticipatAeternam ∧
      M.lexQualificata.secundumQuid .participativeRegulata .lexNaturalis) ∧
    (estLexVera (M.lexOf .lexHumana) ∧
      M.estLexHumanaLegitima ∧
      (M.lexHumanaDerivatExNaturali .conclusioExPrincipiis ∨
       M.lexHumanaDerivatExNaturali .determinatio)) ∧
    (estLexVera (M.lexOf .lexDivina) ∧
      M.modalis.necessariumExSuppositione (estLexVera (M.lexOf .lexDivina)) ∧
      M.modalis.possibile (estLexVera (M.lexOf .lexDivina)) ∧
      (∀ r : RatioNecessitatisDivinae, M.causaNecessitatisDivinae r)) ∧
    M.disputatioEdge ⟨"I-II.q91.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
    disputatio_3obj_refuted M "I-II.q91.a2" ∧
    disputatio_3obj_refuted M "I-II.q91.a3" ∧
    disputatio_3obj_refuted M "I-II.q91.a4" := by
  have ⟨hAE, hAERat, hAEAet, hAEGub, _, _, hAEEdge3⟩ := thm_I_II_q91_a1 M hB
  have ⟨hNat, hNatPart, _, hNatMode, hNatDisp⟩ := thm_I_II_q91_a2 M hB
  have ⟨hHum, hHumLeg, hHumDer, hHumDisp⟩ := thm_I_II_q91_a3 M hB
  have ⟨hDiv, hDivReasons, hDivSupp, hDivPoss, hDivDisp⟩ := thm_I_II_q91_a4 M hB
  exact ⟨⟨hAE, hAERat, hAEAet, hAEGub⟩,
         ⟨hNat, hNatPart, hNatMode⟩,
         ⟨hHum, hHumLeg, hHumDer⟩,
         ⟨hDiv, hDivSupp, hDivPoss, hDivReasons⟩,
         hAEEdge3, hNatDisp, hHumDisp, hDivDisp⟩

/--
Landmark non-bijective *Disputatio* resolution for `I-II.q94.a1`:
Certifies that natural law is NOT a `habitus` *simpliciter* or *essentialiter*, that
`OBJ_3` is conceded *secundum quid* (*habitualiter* in *synderesis*), and that `RES_4`
explicitly qualifies `SC_1`.
-/
theorem disputatio_I_II_q94_a1_non_bijective (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    ¬ M.estHabitusLegisNaturalis.simpliciter .lexNaturalis ∧
    ¬ M.estHabitusLegisNaturalis.secundumQuid .essentialiter .lexNaturalis ∧
    M.estHabitusLegisNaturalis.secundumQuid .habitualiter .lexNaturalis ∧
    M.primumPraeceptumInSynderesi ∧
    M.lexNaturalisDistinctaASynderesi ∧
    M.disputatioEdge ⟨"I-II.q94.a1"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q94.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q94.a1"⟩ .res3 .obj3 .concededSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q94.a1"⟩ .res4 .sc1 .qualifiedSedContra :=
  thm_I_II_q94_a1 M hB

/-- Aggregate certificate tying all 16 article theorems of `I_II_Q90_Q91_Q94_LexAeternaEtNaturalis` together. -/
theorem thm_cluster_all_16 (M : I_II_Q90_Q91_Q94State) (hB : RespondeoBody M) :
    M.estImperiumFormaliterRationis ∧
    M.beatitudoImplBonumCommune ∧
    ¬ M.personaPrivataPotestCondereLegem ∧
    (∀ s, s ≠ .lexFomitis → estLexVera (M.lexOf s)) ∧
    M.estAbAeterno .lexAeterna ∧
    M.lexNaturalisParticipatAeternam ∧
    M.estLexHumanaLegitima ∧
    M.modalis.necessariumExSuppositione (estLexVera (M.lexOf .lexDivina)) ∧
    M.lexVetusImperfectaRespectuNovae ∧
    ¬ estLexVera (M.lexOf .lexFomitis) ∧
    (¬ M.estHabitusLegisNaturalis.simpliciter .lexNaturalis ∧
      M.estHabitusLegisNaturalis.secundumQuid .habitualiter .lexNaturalis) ∧
    M.bonumFaciendumMalumVitandum ∧
    (M.praecipiturOmnesVirtutes .subRationeVirtuosi ∧
      ¬ M.praecipiturOmnesVirtutes .secundumPropriamSpeciem) ∧
    (M.idemApudOmnes .principiumCommune .secundumRectitudinem ∧
      ¬ M.idemApudOmnes .conclusioPropria .secundumNotitiam) ∧
    (M.mutabilis .principiumCommune .perAdditionem ∧
      ¬ M.mutabilis .principiumCommune .perSubtractionem) ∧
    (¬ M.deleriPotest .principiumCommune .inUniversali ∧
      M.deleriPotest .principiumCommune .inParticulariOperabili) := by
  exact ⟨(thm_I_II_q90_a1 M hB).2.2.2.1,
         (thm_I_II_q90_a2 M hB).1,
         (thm_I_II_q90_a3 M hB).2.2.1,
         fun s hs => ((thm_I_II_q90_a4 M hB).1 s hs).1,
         (thm_I_II_q91_a1 M hB).2.2.1,
         (thm_I_II_q91_a2 M hB).2.1,
         (thm_I_II_q91_a3 M hB).2.1,
         (thm_I_II_q91_a4 M hB).2.2.1,
         (thm_I_II_q91_a5 M hB).2.2.2.2.1,
         (thm_I_II_q91_a6 M hB).2.1,
         ⟨(thm_I_II_q94_a1 M hB).1, (thm_I_II_q94_a1 M hB).2.2.1⟩,
         (thm_I_II_q94_a2 M hB).1,
         ⟨(thm_I_II_q94_a3 M hB).1, (thm_I_II_q94_a3 M hB).2.1⟩,
         ⟨(thm_I_II_q94_a4 M hB).1, (thm_I_II_q94_a4 M hB).2.2.2.2.2.1⟩,
         ⟨(thm_I_II_q94_a5 M hB).1, (thm_I_II_q94_a5 M hB).2.2.1⟩,
         ⟨(thm_I_II_q94_a6 M hB).1, (thm_I_II_q94_a6 M hB).2.1⟩⟩

end FormalSumma.Adjudicated.I_II_Q90_Q91_Q94
