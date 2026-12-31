import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.I_II_Q68_Q70_DeHabitibusEtVirtutibus

/-!
@provenance st_id="I-II.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "Motus", "Ratio", "Consilium", "Imperium", "Beatitudo", "UltimusFinis", "ActusSecundus", "Voluntarium", "Iustitia", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "Esse", "Natura"]
@english_summary "Adjudicated Stage 2 formalization of Summa Theologiae Prima Secundae, Questions 68-70 (I_II_Q68_Q70_DeHabitibusEtVirtutibus, 16 articles): Gifts of the Holy Spirit (q. 68), Beatitudes (q. 69), and Fruits of the Holy Spirit (q. 70). Imports Kernel interfaces and ImplicitPremisesI_II_Q68_Q70_DeHabitibusEtVirtutibus (IP-0681..IP-0685), explicitly models all 3 non-bijective Disputatio articles (I-II.q68.a8, I-II.q69.a3, I-II.q70.a3), and exposes open Prop fields for mutant verification."
-/

namespace FormalSumma.Adjudicated.I_II_Q68_Q70_DeHabitibusEtVirtutibus

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q68_Q70_DeHabitibusEtVirtutibus

/-! ## Adjudicated Cluster Vocabulary -/

/-- Two moving principles of human action (`ST I-II, q. 68, a. 1`). -/
inductive PrincipiumMotivusHominis where
  | ratioHumanaPerVirtutes
  | instinctusSpiritusSanctiPerDona
  deriving DecidableEq, Repr

/-- The seven Gifts of the Holy Spirit enumerated in Isaiah 11:2-3 (`ST I-II, q. 68, a. 4`). -/
inductive DonumSpiritusSancti where
  | sapientia
  | intellectus
  | scientia
  | consilium
  | pietas
  | fortitudo
  | timor
  deriving DecidableEq, Repr

/-- Modes in which the Gifts remain in heavenly glory (`ST I-II, q. 68, a. 6`). -/
inductive ModusManendiInPatria where
  | secundumEssentiamFormalem
  | secundumMateriamImperfectam
  deriving DecidableEq, Repr

/-- Aspects under which the dignity of the Gifts is compared (`ST I-II, q. 68, a. 7`). -/
inductive RespectusDignitatisDonorum where
  | simpliciterPerComparationemAdActus
  | secundumQuidPerComparationemAdMateriam
  deriving DecidableEq, Repr

/-- Comparison classes of virtues vis-a-vis the Gifts (`ST I-II, q. 68, a. 8`). -/
inductive GenusVirtutisComparandum where
  | virtusTheologica
  | virtusMoralisEtIntellectualis
  deriving DecidableEq, Repr

/-- Earthly inchoate vs. heavenly consummate possession of beatitude rewards (`ST I-II, q. 69, a. 2`). -/
inductive GradusPraemiiBeatitudinis where
  | inchoativeInVia
  | consummateInPatria
  deriving DecidableEq, Repr

/-- Threefold life-taxonomy organizing the seven/eight beatitudes (`ST I-II, q. 69, a. 3`). -/
inductive GenusVitaeBeatitudinis where
  | vitaVoluptuosaRefutanda
  | vitaActivaOrdinanda
  | vitaContemplativaPerficienda
  deriving DecidableEq, Repr

/-- Threefold ordering of the soul by the twelve Fruits of the Spirit (`ST I-II, q. 70, a. 3`). -/
inductive OrdoAnimusFructuum where
  | adSeIpsamInBonoEtMalo
  | adProximum
  | adInferioraCorporalia
  deriving DecidableEq, Repr

/-- Generical vs. 1-to-1 specific contrariety between fruits of the Spirit and works of the flesh (`ST I-II, q. 70, a. 4`). -/
inductive ModusContrarietatisFructuum where
  | inGenereSecundumPrincipium
  | inSpeciePerBijectionemNumericam
  deriving DecidableEq, Repr

/-- Structural loci within an article's Scholastic *Disputatio*. -/
inductive LocusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  | sc1
  | sc2
  | respondeo
  | res1
  | res2
  | res3
  | res4
  | res5
  | res6
  deriving DecidableEq, Repr

/-- Dialectical relation tagging each many-to-many *Disputatio* edge. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-! ### Explicit Finite Indices for the 3 Non-Bijective Disputatio Articles -/

/-- Target loci (objections and *Sed Contra*) for `I-II.q68.a8` (`3 OBJ`). -/
inductive Target_q68_a8 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Reply indices (`RES_1`..`RES_3`) for `I-II.q68.a8`. -/
inductive Res3 where
  | res1 | res2 | res3
  deriving DecidableEq, Repr

/-- Canonical reply-to-target map for `I-II.q68.a8` (non-bijective via `CONCEDED_SECUNDUM_QUID` on `RES_1 -> OBJ_1`). -/
def disputatioTarget_q68_a8 : Res3 → Target_q68_a8
  | .res1 => .obj1
  | .res2 => .obj2
  | .res3 => .obj3

/-- Target loci (`OBJ_1`..`OBJ_4`, `SC_1`, `SC_2`) for `I-II.q69.a3` (`4 OBJ, 2 SC, 6 RES`). -/
inductive Target_q69_a3 where
  | obj1 | obj2 | obj3 | obj4 | sc1 | sc2
  deriving DecidableEq, Repr

/-- Reply indices (`RES_1`..`RES_6`) for `I-II.q69.a3`. -/
inductive Res6 where
  | res1 | res2 | res3 | res4 | res5 | res6
  deriving DecidableEq, Repr

/-- Canonical non-bijective reply map for `I-II.q69.a3`: `RES_5` qualifies `SC_1` and `RES_6` qualifies `SC_2`. -/
def disputatioTarget_q69_a3 : Res6 → Target_q69_a3
  | .res1 => .obj1
  | .res2 => .obj2
  | .res3 => .obj3
  | .res4 => .obj4
  | .res5 => .sc1
  | .res6 => .sc2

/-- Target loci (`OBJ_1`..`OBJ_3`, `SC_1`) for `I-II.q70.a3` (`3 OBJ, 1 SC, 4 RES`). -/
inductive Target_q70_a3 where
  | obj1 | obj2 | obj3 | sc1
  deriving DecidableEq, Repr

/-- Reply indices (`RES_1`..`RES_4`) for `I-II.q70.a3`. -/
inductive Res4 where
  | res1 | res2 | res3 | res4
  deriving DecidableEq, Repr

/-- Canonical non-bijective reply map for `I-II.q70.a3`: `RES_4` qualifies `SC_1`. -/
def disputatioTarget_q70_a3 : Res4 → Target_q70_a3
  | .res1 => .obj1
  | .res2 => .obj2
  | .res3 => .obj3
  | .res4 => .sc1

/-! ## Canonical Adjudicated State -/

/--
Open, universe-free carrier state for cluster `I_II_Q68_Q70_DeHabitibusEtVirtutibus`.
Every doctrinal thesis across ST I-II, qq. 68-70 is exposed as an independent `Prop` field
(or Kernel `Prop`-valued predicate) alongside
`ip : ImplicitPremisesI_II_Q68_Q70_DeHabitibusEtVirtutibus`,
enabling faithful instantiation over `Ω₀` and single-field counterfactual mutant refutation.
-/
structure I_II_Q68_Q70_DeHabitibusEtVirtutibusState where
  /-- Explicit Scholastic, Aristotelian, and Patristic bridge premises (`IP-0681`..`IP-0685`). -/
  ip : ImplicitPremisesI_II_Q68_Q70_DeHabitibusEtVirtutibus
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Q68 aa. 1-8: Gifts of the Holy Spirit
  donaDifferuntAVirtutibus                        : Prop
  principiumMotivusDistinguitHabitum              : PrincipiumMotivusHominis → Prop
  donaNecessariaAdSalutem                         : Prop
  ratioHumanaImperfecteMovetAdFinemSupernaturalem : Prop
  donaSuntHabitusPermanentes                      : Prop
  donaPerficiuntAdPrompteObediendumSpiritui       : Prop
  septemDonaExhaustivePerficiuntPotentias         : DonumSpiritusSancti → Prop
  enumeratioSeptemDonorumConveniens               : Prop
  donaSuntConnexaInCaritate                       : Prop
  habitusConnexiPerPrincipiumRegulans             : Prop
  donaInPatriaManent                              : StatusViae → ModusManendiInPatria → Prop
  donaEssentiaViaEtPatria                         : DistinctioReEtRatione ModusManendiInPatria
  dignitasDonorumCognitivaSupraAppetitivam       : QualifiedPred Unit RespectusDignitatisDonorum
  ordoIsaiaeSecundumDignitatemConveniens          : Prop
  sapientiaSupremumInterDona                      : Prop
  virtutesSupraDona                               : QualifiedPred Unit GenusVirtutisComparandum
  donaPraeferunturMoralibusEtIntellectualibus     : Prop
  -- Q69 aa. 1-4: Beatitudes
  beatitudinesSuntActusNonHabitus                 : Prop
  beatitudinesDistinguunturAVirtutibusEtDonis     : Prop
  praemiaPertinentAdHancVitam                     : QualifiedPred Unit GradusPraemiiBeatitudinis
  praemiaConsummataInPatria                       : Prop
  enumeratioBeatitudinumConveniens                : Prop
  beatitudinesSecundumTriplicemVitam              : GenusVitaeBeatitudinis → Prop
  octavaBeatitudoConfirmatSeptem                  : Prop
  praemiaBeatitudinumConvenienterAssignantur      : Prop
  praemiaProportionataMeritisExIustitia           : Prop
  -- Q70 aa. 1-4: Fruits of the Holy Spirit
  fructusSuntActusDelectabiles                    : Prop
  analogiaFructusSpiritualis                      : AnalogiaEntis → Prop
  plusRequiriturAdBeatitudinemQuamAdFructum       : Prop
  omnisBeatitudoEstFructusNonEConverso            : Prop
  duodecimFructusConvenienterEnumerantur          : Prop
  fructusOrdinantAnimamTripliciter                : OrdoAnimusFructuum → Prop
  contrarietasFructuumEtOperumCarnis              : ModusContrarietatisFructuum → Prop
  bonumExIntegraCausaMalumExDefectu               : Prop

/-! ## Shared Disputatio & IP Helpers -/

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-- Standard 4-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_4obj_refuted (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (stId : String) : Prop :=
  disputatio_3obj_refuted M stId ∧
  M.disputatioEdge ⟨stId⟩ .res4 .obj4 .refutedPremise

/-- Standard 5-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_5obj_refuted (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (stId : String) : Prop :=
  disputatio_4obj_refuted M stId ∧
  M.disputatioEdge ⟨stId⟩ .res5 .obj5 .refutedPremise

/-- Shared `RES_1 -> OBJ_1: REFUTED_PREMISE`, `RES_2 -> OBJ_2: DISTINGUISHED_SECUNDUM_QUID`, `RES_3 -> OBJ_3: REFUTED_PREMISE` pattern (`q70.a1`, `q70.a2`, `q70.a4`). -/
def disputatio_3obj_r2_dist (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-- Conjunction of all five Scholastic, Aristotelian, and Patristic bridge premises (`IP-0681`..`IP-0685`). -/
def allCoreIP (ip : ImplicitPremisesI_II_Q68_Q70_DeHabitibusEtVirtutibus) : Prop :=
  ip.ip_0681_motio_divina_et_habitus_obedientiae ∧
  ip.ip_0682_connexio_in_caritate_et_ordo_dignitatis ∧
  ip.ip_0683_beatitudo_ut_actus_secundus_et_inchoatio_in_via ∧
  ip.ip_0684_triplex_vita_et_convenientia_praemiorum ∧
  ip.ip_0685_fructus_ut_actus_delectabilis_et_asymmetry_mali

/-! ## Article-Level Clauses Composing `RespondeoBody` -/

/-- `I-II.q68.a1` core doctrinal clause: Gifts differ from virtues by their divine moving principle (`IP-0681`). -/
def clause_q68_a1 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0681_motio_divina_et_habitus_obedientiae →
    M.donaDifferuntAVirtutibus ∧
    M.principiumMotivusDistinguitHabitum .ratioHumanaPerVirtutes ∧
    M.principiumMotivusDistinguitHabitum .instinctusSpiritusSanctiPerDona) ∧
  disputatio_4obj_refuted M "I-II.q68.a1"

/-- `I-II.q68.a2` core doctrinal clause: Gifts are necessary for salvation due to human reason's imperfection (`IP-0681`). -/
def clause_q68_a2 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0681_motio_divina_et_habitus_obedientiae →
    M.donaNecessariaAdSalutem ∧
    M.ratioHumanaImperfecteMovetAdFinemSupernaturalem) ∧
  disputatio_3obj_refuted M "I-II.q68.a2"

/-- `I-II.q68.a3` core doctrinal clause: Gifts are permanent `habitus` disposing to prompt obedience to the Spirit (`IP-0681`). -/
def clause_q68_a3 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0681_motio_divina_et_habitus_obedientiae →
    M.donaSuntHabitusPermanentes ∧
    M.donaPerficiuntAdPrompteObediendumSpiritui) ∧
  disputatio_3obj_refuted M "I-II.q68.a3"

/-- `I-II.q68.a4` core doctrinal clause: the seven Gifts exhaustively perfect all cognitive and appetitive powers (`IP-0682`). -/
def clause_q68_a4 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0682_connexio_in_caritate_et_ordo_dignitatis →
    M.enumeratioSeptemDonorumConveniens ∧
    M.septemDonaExhaustivePerficiuntPotentias .sapientia ∧
    M.septemDonaExhaustivePerficiuntPotentias .intellectus ∧
    M.septemDonaExhaustivePerficiuntPotentias .scientia ∧
    M.septemDonaExhaustivePerficiuntPotentias .consilium ∧
    M.septemDonaExhaustivePerficiuntPotentias .pietas ∧
    M.septemDonaExhaustivePerficiuntPotentias .fortitudo ∧
    M.septemDonaExhaustivePerficiuntPotentias .timor) ∧
  disputatio_5obj_refuted M "I-II.q68.a4"

/-- `I-II.q68.a5` core doctrinal clause: the Gifts are mutually connected in charity (`IP-0682`). -/
def clause_q68_a5 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0682_connexio_in_caritate_et_ordo_dignitatis →
    M.donaSuntConnexaInCaritate ∧
    M.habitusConnexiPerPrincipiumRegulans) ∧
  M.disputatioEdge ⟨"I-II.q68.a5"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q68.a5"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q68.a5"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q68.a6` core doctrinal clause: the Gifts persist in glory formally as to essence (`IP-0683`). -/
def clause_q68_a6 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0683_beatitudo_ut_actus_secundus_et_inchoatio_in_via →
    M.donaInPatriaManent .comprehensorBeatus .secundumEssentiamFormalem ∧
    ¬ M.donaInPatriaManent .comprehensorBeatus .secundumMateriamImperfectam ∧
    M.donaEssentiaViaEtPatria.idemRe .secundumEssentiamFormalem .secundumEssentiamFormalem ∧
    M.donaEssentiaViaEtPatria.differensRatione .secundumEssentiamFormalem .secundumMateriamImperfectam) ∧
  disputatio_3obj_refuted M "I-II.q68.a6"

/-- `I-II.q68.a7` core doctrinal clause: Isaiah's order reflects the dignity of the Gifts (`IP-0682`). -/
def clause_q68_a7 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0682_connexio_in_caritate_et_ordo_dignitatis →
    M.dignitasDonorumCognitivaSupraAppetitivam.simpliciter () ∧
    M.dignitasDonorumCognitivaSupraAppetitivam.secundumQuid .simpliciterPerComparationemAdActus () ∧
    M.ordoIsaiaeSecundumDignitatemConveniens ∧
    M.sapientiaSupremumInterDona) ∧
  disputatio_4obj_refuted M "I-II.q68.a7"

/-- `I-II.q68.a8` [NON-BIJ]: theological virtues excel Gifts *simpliciter*; Gifts excel human virtues (`IP-0682`). -/
def clause_q68_a8 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0682_connexio_in_caritate_et_ordo_dignitatis →
    ¬ M.virtutesSupraDona.simpliciter () ∧
    M.virtutesSupraDona.secundumQuid .virtusTheologica () ∧
    ¬ M.virtutesSupraDona.secundumQuid .virtusMoralisEtIntellectualis () ∧
    M.donaPraeferunturMoralibusEtIntellectualibus) ∧
  M.disputatioEdge ⟨"I-II.q68.a8"⟩ .res1 .obj1 .concededSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q68.a8"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q68.a8"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q69.a1` core doctrinal clause: beatitudes are acts (`actus secundus`), distinct from habits (`IP-0683`). -/
def clause_q69_a1 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0683_beatitudo_ut_actus_secundus_et_inchoatio_in_via →
    M.beatitudinesSuntActusNonHabitus ∧
    M.beatitudinesDistinguunturAVirtutibusEtDonis) ∧
  disputatio_3obj_refuted M "I-II.q69.a1"

/-- `I-II.q69.a2` core doctrinal clause: rewards belong *simpliciter* to glory and inchoately to this life (`IP-0683`). -/
def clause_q69_a2 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0683_beatitudo_ut_actus_secundus_et_inchoatio_in_via →
    ¬ M.praemiaPertinentAdHancVitam.simpliciter () ∧
    M.praemiaPertinentAdHancVitam.secundumQuid .inchoativeInVia () ∧
    M.praemiaConsummataInPatria) ∧
  disputatio_3obj_refuted M "I-II.q69.a2"

/-- `I-II.q69.a3` [NON-BIJ]: `4 OBJ, 2 SC, 6 RES` with `RES_5 -> SC_1` and `RES_6 -> SC_2 : QUALIFIED_SED_CONTRA` (`IP-0684`). -/
def clause_q69_a3 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0684_triplex_vita_et_convenientia_praemiorum →
    M.enumeratioBeatitudinumConveniens ∧
    M.beatitudinesSecundumTriplicemVitam .vitaVoluptuosaRefutanda ∧
    M.beatitudinesSecundumTriplicemVitam .vitaActivaOrdinanda ∧
    M.beatitudinesSecundumTriplicemVitam .vitaContemplativaPerficienda ∧
    M.octavaBeatitudoConfirmatSeptem) ∧
  M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res4 .obj4 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res5 .sc1 .qualifiedSedContra ∧
  M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res6 .sc2 .qualifiedSedContra

/-- `I-II.q69.a4` core doctrinal clause: rewards are fittingly (`conveniens`) proportionate to beatitudes (`IP-0684`). -/
def clause_q69_a4 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0684_triplex_vita_et_convenientia_praemiorum →
    M.praemiaBeatitudinumConvenienterAssignantur ∧
    M.praemiaProportionataMeritisExIustitia) ∧
  M.disputatioEdge ⟨"I-II.q69.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q69.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q69.a4"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q70.a1` core doctrinal clause: Fruits of the Spirit are delightful ultimate acts by proportional analogy (`IP-0685`). -/
def clause_q70_a1 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0685_fructus_ut_actus_delectabilis_et_asymmetry_mali →
    M.fructusSuntActusDelectabiles ∧
    M.analogiaFructusSpiritualis .analogiaProportionalitatis ∧
    ¬ M.analogiaFructusSpiritualis .univocum) ∧
  disputatio_3obj_r2_dist M "I-II.q70.a1"

/-- `I-II.q70.a2` core doctrinal clause: every beatitude is a fruit, not conversely (`IP-0685`). -/
def clause_q70_a2 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0685_fructus_ut_actus_delectabilis_et_asymmetry_mali →
    M.plusRequiriturAdBeatitudinemQuamAdFructum ∧
    M.omnisBeatitudoEstFructusNonEConverso) ∧
  disputatio_3obj_r2_dist M "I-II.q70.a2"

/-- `I-II.q70.a3` [NON-BIJ]: `3 OBJ, 1 SC, 4 RES` with `RES_4 -> SC_1 : QUALIFIED_SED_CONTRA` (`IP-0685`). -/
def clause_q70_a3 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0685_fructus_ut_actus_delectabilis_et_asymmetry_mali →
    M.duodecimFructusConvenienterEnumerantur ∧
    M.fructusOrdinantAnimamTripliciter .adSeIpsamInBonoEtMalo ∧
    M.fructusOrdinantAnimamTripliciter .adProximum ∧
    M.fructusOrdinantAnimamTripliciter .adInferioraCorporalia) ∧
  disputatio_3obj_r2_dist M "I-II.q70.a3" ∧
  M.disputatioEdge ⟨"I-II.q70.a3"⟩ .res4 .sc1 .qualifiedSedContra

/-- `I-II.q70.a4` core doctrinal clause: fruits and works of the flesh are contrary *in genere*, not 1-to-1 *in specie* (`IP-0685`). -/
def clause_q70_a4 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0685_fructus_ut_actus_delectabilis_et_asymmetry_mali →
    M.contrarietasFructuumEtOperumCarnis .inGenereSecundumPrincipium ∧
    ¬ M.contrarietasFructuumEtOperumCarnis .inSpeciePerBijectionemNumericam ∧
    M.bonumExIntegraCausaMalumExDefectu) ∧
  disputatio_3obj_r2_dist M "I-II.q70.a4"

/-! ## Master Cluster Body (`RespondeoBody`) -/

/-- Question 68 sub-conjunction (`I-II.q68.a1` – `I-II.q68.a8`). -/
def RespondeoBodyQ68 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  clause_q68_a1 M ∧ clause_q68_a2 M ∧ clause_q68_a3 M ∧ clause_q68_a4 M ∧
  clause_q68_a5 M ∧ clause_q68_a6 M ∧ clause_q68_a7 M ∧ clause_q68_a8 M

/-- Question 69 sub-conjunction (`I-II.q69.a1` – `I-II.q69.a4`). -/
def RespondeoBodyQ69 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  clause_q69_a1 M ∧ clause_q69_a2 M ∧ clause_q69_a3 M ∧ clause_q69_a4 M

/-- Question 70 sub-conjunction (`I-II.q70.a1` – `I-II.q70.a4`). -/
def RespondeoBodyQ70 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  clause_q70_a1 M ∧ clause_q70_a2 M ∧ clause_q70_a3 M ∧ clause_q70_a4 M

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 16 articles of
`ST I-II, qq. 68-70` together with explicit `IP-0681..IP-0685` bridge premises and full
bijective and non-bijective *Disputatio* soundness.
Negating any individual conjunct yields a counterfeit-satisfiable mutant (`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) : Prop :=
  allCoreIP M.ip ∧
  RespondeoBodyQ68 M ∧
  RespondeoBodyQ69 M ∧
  RespondeoBodyQ70 M

/-! ## Question 68: De donis Spiritus Sancti (`I-II.q68.a1` – `I-II.q68.a8`) -/

/--
@provenance st_id="I-II.q68.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Motus", "Ratio", "PerSe"]
@english_summary "The Gifts differ from human virtues because virtues perfect man to obey intrinsic human reason (humano modo), whereas the Gifts dispose man to be promptly moved by divine instinct (instinctus Spiritus Sancti, supra humanum modum) (IP-0681). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q68_a1 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
      CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    M.donaDifferuntAVirtutibus ∧
    M.principiumMotivusDistinguitHabitum .ratioHumanaPerVirtutes ∧
    M.principiumMotivusDistinguitHabitum .instinctusSpiritusSanctiPerDona ∧
    disputatio_4obj_refuted M "I-II.q68.a1" := by
  have hIP := hB.1.1
  have hBridge := M.ip.bridge_ip_0681_actus_et_motus hIP
  have ⟨hCore, hDisp⟩ := hB.2.1.1
  have ⟨hDiff, hRat, hInst⟩ := hCore hIP
  exact ⟨hBridge, hDiff, hRat, hInst, hDisp⟩

/--
@provenance st_id="I-II.q68.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "UltimusFinis", "Virtus", "Motus"]
@english_summary "The Gifts are necessary for salvation because human reason, even perfected by theological virtues, apprehends and moves imperfectly toward the supernatural ultimate end (UltimusFinis) and thus requires the special motion of the Holy Spirit (IP-0681). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q68_a2 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.donaNecessariaAdSalutem ∧
    M.ratioHumanaImperfecteMovetAdFinemSupernaturalem ∧
    disputatio_3obj_refuted M "I-II.q68.a2" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.1
  have ⟨hNec, hImp⟩ := hCore hIP
  exact ⟨hNec, hImp, hDisp⟩

/--
@provenance st_id="I-II.q68.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Motus", "Virtus"]
@english_summary "The Gifts of the Holy Spirit are permanent habits (Habitus) perfecting the soul's powers so that man obeys the divine mover promptly and delightfully, analogous to how moral virtues dispose the appetite to reason (IP-0681). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q68_a3 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.donaSuntHabitusPermanentes ∧
    M.donaPerficiuntAdPrompteObediendumSpiritui ∧
    disputatio_3obj_refuted M "I-II.q68.a3" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.1
  have ⟨hHab, hProm⟩ := hCore hIP
  exact ⟨hHab, hProm, hDisp⟩

/--
@provenance st_id="I-II.q68.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Ratio", "Consilium"]
@english_summary "The seven Gifts (wisdom, understanding, knowledge, counsel, piety, fortitude, fear) are suitably enumerated because they exhaustively perfect the speculative intellect, practical intellect, and appetitive powers under the Spirit's motion (IP-0682). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE; RES_5->OBJ_5:REFUTED_PREMISE]"
-/
theorem thm_I_II_q68_a4 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.enumeratioSeptemDonorumConveniens ∧
    M.septemDonaExhaustivePerficiuntPotentias .sapientia ∧
    M.septemDonaExhaustivePerficiuntPotentias .intellectus ∧
    M.septemDonaExhaustivePerficiuntPotentias .scientia ∧
    M.septemDonaExhaustivePerficiuntPotentias .consilium ∧
    M.septemDonaExhaustivePerficiuntPotentias .pietas ∧
    M.septemDonaExhaustivePerficiuntPotentias .fortitudo ∧
    M.septemDonaExhaustivePerficiuntPotentias .timor ∧
    disputatio_5obj_refuted M "I-II.q68.a4" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.1
  have ⟨hEnum, hSap, hInt, hSci, hCon, hPie, hFor, hTim⟩ := hCore hIP
  exact ⟨hEnum, hSap, hInt, hSci, hCon, hPie, hFor, hTim, hDisp⟩

/--
@provenance st_id="I-II.q68.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "SecundumQuid", "Virtus"]
@english_summary "All seven Gifts of the Holy Spirit are mutually connected in charity (connexa in caritate), just as moral virtues are connected in prudence, because the Spirit indwells the soul by charity (IP-0682). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q68_a5 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.donaSuntConnexaInCaritate ∧
    M.habitusConnexiPerPrincipiumRegulans ∧
    M.disputatioEdge ⟨"I-II.q68.a5"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q68.a5"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q68.a5"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.2.2.2.1
  have ⟨hConn, hPrinc⟩ := hCore hIP
  exact ⟨hConn, hPrinc, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q68.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "ComprehensorBeatus", "StatusViae", "IdemRe", "DifferensRatione"]
@english_summary "All seven Gifts remain in heaven (comprehensorBeatus) as to their formal essence perfecting human powers to follow God, whereas imperfect material conditions (doubt in counsel, fear of separation) cease (IP-0683). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q68_a6 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    M.donaInPatriaManent .comprehensorBeatus .secundumEssentiamFormalem ∧
    ¬ M.donaInPatriaManent .comprehensorBeatus .secundumMateriamImperfectam ∧
    M.donaEssentiaViaEtPatria.idemRe .secundumEssentiamFormalem .secundumEssentiamFormalem ∧
    M.donaEssentiaViaEtPatria.differensRatione .secundumEssentiamFormalem .secundumMateriamImperfectam ∧
    disputatio_3obj_refuted M "I-II.q68.a6" := by
  have hIP := hB.1.2.2.1
  have hBridge := M.ip.bridge_ip_0683_status_viae_et_distinctio hIP
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.2.2.1
  have ⟨hMan, hNImp, hIdem, hDiff⟩ := hCore hIP
  have hDist := hBridge.2 M.donaEssentiaViaEtPatria
    .secundumEssentiamFormalem .secundumMateriamImperfectam
  have hIdemDiff : M.donaEssentiaViaEtPatria.idemRe .secundumEssentiamFormalem .secundumEssentiamFormalem ∧
      M.donaEssentiaViaEtPatria.differensRatione .secundumEssentiamFormalem .secundumMateriamImperfectam :=
    ⟨hIdem, hDiff⟩
  exact ⟨hBridge.1, hMan, hNImp, hIdemDiff.1, hIdemDiff.2, hDisp⟩

/--
@provenance st_id="I-II.q68.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "Imperium", "Ratio"]
@english_summary "Considered simpliciter by comparison to their proper acts, cognitive gifts excel appetitive gifts and wisdom stands supreme; Isaiah's enumeration appropriately reflects the Gifts' order of dignity (IP-0682). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q68_a7 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.dignitasDonorumCognitivaSupraAppetitivam.simpliciter () ∧
    M.dignitasDonorumCognitivaSupraAppetitivam.secundumQuid .simpliciterPerComparationemAdActus () ∧
    M.ordoIsaiaeSecundumDignitatemConveniens ∧
    M.sapientiaSupremumInterDona ∧
    disputatio_4obj_refuted M "I-II.q68.a7" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.2.2.2.1
  have ⟨hSimp, hSec, hOrd, hSap⟩ := hCore hIP
  exact ⟨hSimp, hSec, hOrd, hSap, hDisp⟩

/--
@provenance st_id="I-II.q68.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Simpliciter", "SecundumQuid", "UltimusFinis"]
@english_summary "Theological virtues excel the Gifts simpliciter because they unite man directly to the ultimate end (UltimusFinis), whereas the Gifts surpass moral and intellectual virtues by disposing man to divine motion (IP-0682). Non-bijective Disputatio: RES_1->OBJ_1 is CONCEDED_SECUNDUM_QUID for theological virtues. [RES_1->OBJ_1:CONCEDED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q68_a8 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    ¬ M.virtutesSupraDona.simpliciter () ∧
    M.virtutesSupraDona.secundumQuid .virtusTheologica () ∧
    ¬ M.virtutesSupraDona.secundumQuid .virtusMoralisEtIntellectualis () ∧
    M.donaPraeferunturMoralibusEtIntellectualibus ∧
    M.disputatioEdge ⟨"I-II.q68.a8"⟩ .res1 .obj1 .concededSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q68.a8"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q68.a8"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.1
  have hBridge := M.ip.bridge_ip_0682_dignitas_distinguo hIP
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.2.2.2.2.2.2
  have ⟨hNSimp, hTheol, hNMor, hDona⟩ := hCore hIP
  have hDist := hBridge.2 M.virtutesSupraDona () .virtusTheologica hNSimp hTheol
  exact ⟨hBridge.1, hDist.1, hDist.2, hNMor, hDona, hR1, hR2, hR3⟩

/-! ## Question 69: De beatitudinibus (`I-II.q69.a1` – `I-II.q69.a4`) -/

/--
@provenance st_id="I-II.q69.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "UltimusFinis", "ActusSecundus", "Habitus", "Virtus"]
@english_summary "Beatitudes differ from virtues and Gifts because beatitude as ultimate end consists formally in operation (actus secundus), not habitus; hence the beatitudes are excellent acts proceeding from the Gifts (IP-0683). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q69_a1 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.beatitudinesSuntActusNonHabitus ∧
    M.beatitudinesDistinguunturAVirtutibusEtDonis ∧
    disputatio_3obj_refuted M "I-II.q69.a1" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.1
  have ⟨hAct, hDist⟩ := hCore hIP
  exact ⟨hAct, hDist, hDisp⟩

/--
@provenance st_id="I-II.q69.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "StatusViae", "InVia", "ComprehensorBeatus", "Simpliciter", "SecundumQuid"]
@english_summary "The rewards of the beatitudes belong consummately and simpliciter to heavenly glory (comprehensorBeatus), while beginning inchoately secundum quid in this life (inVia) by grace and spiritual consolation (IP-0683). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q69_a2 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.praemiaPertinentAdHancVitam.simpliciter () ∧
    M.praemiaPertinentAdHancVitam.secundumQuid .inchoativeInVia () ∧
    M.praemiaConsummataInPatria ∧
    disputatio_3obj_refuted M "I-II.q69.a2" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.1
  have ⟨hNSimp, hInch, hCons⟩ := hCore hIP
  exact ⟨hNSimp, hInch, hCons, hDisp⟩

/--
@provenance st_id="I-II.q69.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Iustitia", "Conveniens"]
@english_summary "The beatitudes are suitably enumerated by the threefold taxonomy of life: removing false sensual happiness (poor in spirit, meek, mourning), ordering the active life (hungering for justice, merciful), and perfecting the contemplative life (clean of heart, peacemakers), confirmed by the eighth (IP-0684). Non-bijective Disputatio: 4 OBJ, 2 SC, 6 RES with RES_5 qualifying SC_1 and RES_6 qualifying SC_2. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID; RES_4->OBJ_4:REFUTED_PREMISE; RES_5->SC_1:QUALIFIED_SED_CONTRA; RES_6->SC_2:QUALIFIED_SED_CONTRA]"
-/
theorem thm_I_II_q69_a3 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.enumeratioBeatitudinumConveniens ∧
    M.beatitudinesSecundumTriplicemVitam .vitaVoluptuosaRefutanda ∧
    M.beatitudinesSecundumTriplicemVitam .vitaActivaOrdinanda ∧
    M.beatitudinesSecundumTriplicemVitam .vitaContemplativaPerficienda ∧
    M.octavaBeatitudoConfirmatSeptem ∧
    M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res4 .obj4 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res5 .sc1 .qualifiedSedContra ∧
    M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res6 .sc2 .qualifiedSedContra := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4, hR5, hR6⟩ := hB.2.2.1.2.2.1
  have ⟨hEnum, hVol, hAct, hCon, hOct⟩ := hCore hIP
  exact ⟨hEnum, hVol, hAct, hCon, hOct, hR1, hR2, hR3, hR4, hR5, hR6⟩

/--
@provenance st_id="I-II.q69.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conveniens", "Iustitia", "Beatitudo", "PerSe"]
@english_summary "The rewards of the beatitudes are fittingly (conveniens, distinct from absolute necessity) assigned by divine justice in proportion to each beatitude's formal merit (IP-0684). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q69_a4 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    (∃ (OM : OrdoModalis) (p : Prop), OM.conveniens p ∧ ¬ OM.necessariumAbsolute p) ∧
    (∀ (OM : OrdoModalis) (p : Prop), OM.conveniens p → OM.possibile p) ∧
    M.praemiaBeatitudinumConvenienterAssignantur ∧
    M.praemiaProportionataMeritisExIustitia ∧
    M.disputatioEdge ⟨"I-II.q69.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q69.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q69.a4"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.2.1
  have ⟨hConv, hPoss⟩ := M.ip.bridge_ip_0684_praemia_convenientia hIP
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.1.2.2.2
  have ⟨hAss, hProp⟩ := hCore hIP
  exact ⟨hConv, hPoss, hAss, hProp, hR1, hR2, hR3⟩

/-! ## Question 70: De fructibus Spiritus Sancti (`I-II.q70.a1` – `I-II.q70.a4`) -/

/--
@provenance st_id="I-II.q70.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusSecundus", "Virtus", "Natura", "Conveniens"]
@english_summary "Transferred by proportional analogy (not univocally) from bodily trees to spiritual life, the Fruits of the Holy Spirit are ultimate virtuous operations (actus secundus) carrying connatural spiritual delight (IP-0685). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q70_a1 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    (AnalogiaEntis.analogiaProportionalitatis ≠ AnalogiaEntis.univocum) ∧
    M.fructusSuntActusDelectabiles ∧
    M.analogiaFructusSpiritualis .analogiaProportionalitatis ∧
    ¬ M.analogiaFructusSpiritualis .univocum ∧
    disputatio_3obj_r2_dist M "I-II.q70.a1" := by
  have hIP := hB.1.2.2.2.2
  have hBridge := (M.ip.bridge_ip_0685_analogia_fructus hIP).1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1
  have ⟨hAct, hAnal, hNUniv⟩ := hCore hIP
  exact ⟨hBridge, hAct, hAnal, hNUniv, hDisp⟩

/--
@provenance st_id="I-II.q70.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Ratio", "ActusSecundus"]
@english_summary "More is required for the ratio of a beatitude (a supreme perfect act exceeding human measure) than for a fruit (any delightful virtuous act); hence all beatitudes are fruits, but not all fruits are beatitudes (IP-0685). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q70_a2 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.plusRequiriturAdBeatitudinemQuamAdFructum ∧
    M.omnisBeatitudoEstFructusNonEConverso ∧
    disputatio_3obj_r2_dist M "I-II.q70.a2" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1
  have ⟨hPlus, hSub⟩ := hCore hIP
  exact ⟨hPlus, hSub, hDisp⟩

/--
@provenance st_id="I-II.q70.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Conveniens", "Virtus"]
@english_summary "The twelve Fruits enumerated by the Apostle (Gal. 5) suitably order the soul in itself toward good and evil, toward neighbor, and toward lower bodily things (IP-0685). Non-bijective Disputatio: 3 OBJ, 1 SC, 4 RES with RES_4 qualifying SC_1. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->SC_1:QUALIFIED_SED_CONTRA]"
-/
theorem thm_I_II_q70_a3 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.duodecimFructusConvenienterEnumerantur ∧
    M.fructusOrdinantAnimamTripliciter .adSeIpsamInBonoEtMalo ∧
    M.fructusOrdinantAnimamTripliciter .adProximum ∧
    M.fructusOrdinantAnimamTripliciter .adInferioraCorporalia ∧
    disputatio_3obj_r2_dist M "I-II.q70.a3" ∧
    M.disputatioEdge ⟨"I-II.q70.a3"⟩ .res4 .sc1 .qualifiedSedContra := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp, hSC⟩ := hB.2.2.2.2.2.1
  have ⟨hEnum, hSe, hProx, hInf⟩ := hCore hIP
  exact ⟨hEnum, hSe, hProx, hInf, hDisp, hSC⟩

/--
@provenance st_id="I-II.q70.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Voluntarium", "ActusSecundus"]
@english_summary "Fruits of the Spirit are contrary to works of the flesh in genere according to their moving principle (Spirit vs. concupiscence), not via a 1-to-1 numerical bijection in specie, since good requires an integral cause while evil arises from any defect (IP-0685). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q70_a4 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.contrarietasFructuumEtOperumCarnis .inGenereSecundumPrincipium ∧
    ¬ M.contrarietasFructuumEtOperumCarnis .inSpeciePerBijectionemNumericam ∧
    M.bonumExIntegraCausaMalumExDefectu ∧
    disputatio_3obj_r2_dist M "I-II.q70.a4" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2
  have ⟨hGen, hNSpec, hAsym⟩ := hCore hIP
  exact ⟨hGen, hNSpec, hAsym, hDisp⟩

/-! ## Explicit Non-Bijective Disputatio Soundness & Cluster Summary -/

/-- Explicit certification of all 3 non-bijective *Disputatio* signatures (`I-II.q68.a8`, `I-II.q69.a3`, `I-II.q70.a3`). -/
theorem thm_non_bijective_disputatio_soundness (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState)
    (hB : RespondeoBody M) :
    (M.disputatioEdge ⟨"I-II.q68.a8"⟩ .res1 .obj1 .concededSecundumQuid ∧
     M.disputatioEdge ⟨"I-II.q68.a8"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
     M.disputatioEdge ⟨"I-II.q68.a8"⟩ .res3 .obj3 .refutedPremise) ∧
    (M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res2 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
     M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res4 .obj4 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res5 .sc1 .qualifiedSedContra ∧
     M.disputatioEdge ⟨"I-II.q69.a3"⟩ .res6 .sc2 .qualifiedSedContra) ∧
    (M.disputatioEdge ⟨"I-II.q70.a3"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q70.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
     M.disputatioEdge ⟨"I-II.q70.a3"⟩ .res3 .obj3 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q70.a3"⟩ .res4 .sc1 .qualifiedSedContra) := by
  have h68_8 := thm_I_II_q68_a8 M hB
  have h69_3 := thm_I_II_q69_a3 M hB
  have h70_3 := thm_I_II_q70_a3 M hB
  exact ⟨⟨h68_8.2.2.2.2.2.1, h68_8.2.2.2.2.2.2.1, h68_8.2.2.2.2.2.2.2⟩,
         ⟨h69_3.2.2.2.2.2.1, h69_3.2.2.2.2.2.2.1, h69_3.2.2.2.2.2.2.2.1,
          h69_3.2.2.2.2.2.2.2.2.1, h69_3.2.2.2.2.2.2.2.2.2.1, h69_3.2.2.2.2.2.2.2.2.2.2⟩,
         ⟨h70_3.2.2.2.2.1.1, h70_3.2.2.2.2.1.2.1, h70_3.2.2.2.2.1.2.2, h70_3.2.2.2.2.2⟩⟩

/-- Aggregate certificate tying all 16 article theorems of `I_II_Q68_Q70_DeHabitibusEtVirtutibus` together. -/
theorem thm_cluster_all_16 (M : I_II_Q68_Q70_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.donaDifferuntAVirtutibus ∧
    M.donaNecessariaAdSalutem ∧
    M.donaSuntHabitusPermanentes ∧
    M.enumeratioSeptemDonorumConveniens ∧
    M.donaSuntConnexaInCaritate ∧
    M.donaInPatriaManent .comprehensorBeatus .secundumEssentiamFormalem ∧
    M.sapientiaSupremumInterDona ∧
    (M.virtutesSupraDona.secundumQuid .virtusTheologica () ∧
      M.donaPraeferunturMoralibusEtIntellectualibus) ∧
    M.beatitudinesSuntActusNonHabitus ∧
    M.praemiaConsummataInPatria ∧
    M.enumeratioBeatitudinumConveniens ∧
    M.praemiaBeatitudinumConvenienterAssignantur ∧
    M.fructusSuntActusDelectabiles ∧
    M.omnisBeatitudoEstFructusNonEConverso ∧
    M.duodecimFructusConvenienterEnumerantur ∧
    (M.contrarietasFructuumEtOperumCarnis .inGenereSecundumPrincipium ∧
      ¬ M.contrarietasFructuumEtOperumCarnis .inSpeciePerBijectionemNumericam) :=
  ⟨(thm_I_II_q68_a1 M hB).2.1,
   (thm_I_II_q68_a2 M hB).1,
   (thm_I_II_q68_a3 M hB).1,
   (thm_I_II_q68_a4 M hB).1,
   (thm_I_II_q68_a5 M hB).1,
   (thm_I_II_q68_a6 M hB).2.1,
   (thm_I_II_q68_a7 M hB).2.2.2.1,
   ⟨(thm_I_II_q68_a8 M hB).2.2.1, (thm_I_II_q68_a8 M hB).2.2.2.2.1⟩,
   (thm_I_II_q69_a1 M hB).1,
   (thm_I_II_q69_a2 M hB).2.2.1,
   (thm_I_II_q69_a3 M hB).1,
   (thm_I_II_q69_a4 M hB).2.2.1,
   (thm_I_II_q70_a1 M hB).2.1,
   (thm_I_II_q70_a2 M hB).2.1,
   (thm_I_II_q70_a3 M hB).1,
   ⟨(thm_I_II_q70_a4 M hB).1, (thm_I_II_q70_a4 M hB).2.1⟩⟩

end FormalSumma.Adjudicated.I_II_Q68_Q70_DeHabitibusEtVirtutibus
