import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.I_II_Q64_Q67_DeHabitibusEtVirtutibus

/-!
@provenance st_id="I-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Motus", "Virtus", "Simpliciter", "SecundumSe", "Iustitia", "MediumRei", "MediumRationis", "Esse", "Accidens", "PerAccidens", "Natura", "Habitus", "SecundumQuid", "PeccatumMortale", "Substantia", "PerSe", "Beatitudo", "Fruitio", "StatusViae", "InVia", "ComprehensorBeatus", "AnimaSeparataBeata"]
@english_summary "Adjudicated Stage 2 formalization of Summa Theologiae Prima Secundae, Questions 64-67 (I_II_Q64_Q67_DeHabitibusEtVirtutibus, 21 articles): Mean of Virtue (q. 64), Connection of Virtues (q. 65), Equality and Comparison of Virtues (q. 66), and Eschatological Duration of Virtues (q. 67). Imports Kernel interfaces and ImplicitPremisesI_II_Q64_Q67_DeHabitibusEtVirtutibus (IP-0641..IP-0645), explicitly models all 4 non-bijective Disputatio articles (I-II.q64.a2, I-II.q65.a1, I-II.q66.a2, I-II.q67.a1), and exposes open Prop fields for mutant verification."
-/

namespace FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q64_Q67_DeHabitibusEtVirtutibus

/-! ## Adjudicated Cluster Vocabulary -/

/-- Subject matter of moral virtue: interior passions vs. external operations (`Iustitia`) (`ST I-II, q. 64, a. 2`). -/
inductive GenusVirtutisMor where
  | cumPassionibus
  | iustitiaCumOperationibus
  deriving DecidableEq, Repr

/-- Respectus qualifying how theological virtues admit a mean (`ST I-II, q. 64, a. 4`). -/
inductive RespectusMediiTheol where
  | perSeExParteObiecti
  | perAccidensQuoadNos
  deriving DecidableEq, Repr

/-- Perfect (prudential/charitable) vs. imperfect (temperamental/unformed) moral virtue (`ST I-II, q. 65, a. 1`). -/
inductive GenusConnexionisVirtutis where
  | perfectaCumPrudentiaVelCaritate
  | imperfectaSinePrudentia
  deriving DecidableEq, Repr

/-- Origin of moral virtue: acquired by human acts vs. divinely infused with charity (`ST I-II, q. 65, aa. 2-3`). -/
inductive OrigoVirtutisMoralis where
  | acquisita
  | infusa
  deriving DecidableEq, Repr

/-- Respectus of greatness in virtue: formal/specific proximity to `Ratio` vs. intensive participation (`ST I-II, q. 66, a. 1`). -/
inductive RespectusMagnitudinis where
  | formaliterExSpecieVelRatione
  | intensiveInSubiecto
  deriving DecidableEq, Repr

/-- Sense in which virtues in the same subject are equal (`ST I-II, q. 66, a. 2`). -/
inductive ModusAequalitatisVirtutum where
  | aequalitasProportionis
  | aequalitasMaterialisVelAbsoluta
  deriving DecidableEq, Repr

/-- Respectus comparing moral and intellectual virtues (`ST I-II, q. 66, a. 3`). -/
inductive RespectusComparationisVirtutum where
  | secundumDignitatemObiecti
  | secundumMotumAppetitusAdActum
  deriving DecidableEq, Repr

/-- Formal vs. material aspect of moral virtue after this life (`ST I-II, q. 67, a. 1`). -/
inductive ParsVirtutisPostMortem where
  | formaliterSecundumRectitudinemRationis
  | materialiterSecundumPassionesEtCommutationes
  deriving DecidableEq, Repr

/-- The three theological virtues (`ST I-II, q. 66, a. 6`; `q. 67, aa. 3-6`). -/
inductive GenusVirtutisTheol where
  | fides
  | spes
  | caritas
  deriving DecidableEq, Repr

/-- Charity in earthly pilgrimage vs. heavenly glory (`ST I-II, q. 67, a. 6`). -/
inductive HabitusCaritatis where
  | caritasInVia
  | caritasInGloria
  deriving DecidableEq, Repr

/-- Structural loci within an article's Scholastic *Disputatio* (including direct Respondeo resolution). -/
inductive LocusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | sc1
  | respondeo
  | res1
  | res2
  | res3
  | res4
  deriving DecidableEq, Repr

/-- Dialectical relation tagging each many-to-many *Disputatio* edge. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-! ## Canonical Adjudicated State -/

/--
Open, universe-free carrier state for cluster `I_II_Q64_Q67_DeHabitibusEtVirtutibus`.
Every doctrinal thesis is exposed as an independent `Prop` field (or Kernel `Prop`-valued
predicate) alongside `ip : ImplicitPremisesI_II_Q64_Q67_DeHabitibusEtVirtutibus`, enabling
faithful instantiation over `Ω₀` and single-field counterfactual mutant refutation.
-/
structure I_II_Q64_Q67_DeHabitibusEtVirtutibusState where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-0641`..`IP-0645`). -/
  ip : ImplicitPremisesI_II_Q64_Q67_DeHabitibusEtVirtutibus
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Q64 aa. 1-4: Mean of virtues
  virtusMoralisConsistitInMedio               : Prop
  bonumVirtutisConformitasAdRegulamRationis   : Prop
  mediumVirtutisMoralis                       : GenusVirtutisMor → MediumVirtutis → Prop
  virtusIntellectualisSpeculativaInMedioVeritatis : Prop
  prudentiaMensuraturAReEtRegulatMorales      : Prop
  theologicaeInMedio                          : QualifiedPred Unit RespectusMediiTheol
  -- Q65 aa. 1-5: Connection of virtues
  virtutesMoralesConnexae                     : QualifiedPred GenusConnexionisVirtutis Unit
  scientiaeEtArtesNonConnexae                 : Prop
  moralesSineCaritate                         : QualifiedPred OrigoVirtutisMoralis Unit
  peccatumMortaleTollitOmnesInfusas           : Prop
  caritasInfusaCumOmnibusMoralibus            : Prop
  fidesEtSpesInformesSineCaritate             : Prop
  fidesEtSpesPerfectaeExiguntCaritatem        : Prop
  caritasSineFideEtSpeInVia                   : Prop
  -- Q66 aa. 1-6: Equality and comparison of virtues
  virtusMaiorVelMinor                         : RespectusMagnitudinis → Prop
  virtusInSuaRationeFormaliEstMaximum         : Prop
  virtutesInEodemAequales                     : ModusAequalitatisVirtutum → Prop
  intellectualisNobiliorMoraliSimpliciter     : Prop
  moralisNobiliorIntellectuali                : QualifiedPred Unit RespectusComparationisVirtutum
  relatioIustitiae                            : RelatioIurisEtLegis Unit Unit
  iustitiaPraecipuaInterMoralesSimpliciter    : Prop
  fortitudoEtTemperantiaPostIustitiam         : Prop
  sapientiaMaximaIntellectualium              : Prop
  sapientiaContemplatCausaAltissimaEtIudicatPrincipia : Prop
  caritasMaximaTheologicarum                  : Prop
  amorSuperatCognitionemInHisQuaeSuntSupraHominem : Prop
  -- Q67 aa. 1-6: Duration of virtues after this life
  virtusMoralisPostMortem                     : StatusViae → ParsVirtutisPostMortem → Prop
  virtusIntellectualisManetInIntellectuPossibili : Prop
  phantasmataCorruptibiliaNonManent           : Prop
  virtusTheologicaManetInGloria               : StatusViae → GenusVirtutisTheol → Prop
  desideriumGloriaeCorporisSineSpeArdua       : Prop
  fidesEtSpesIdenticeEvacuanturInGloria       : Prop
  imperfectioCaritatisInViaEstPerAccidens     : Prop
  caritasViaEtGloria                          : DistinctioReEtRatione HabitusCaritatis

/-! ## Shared Disputatio Pattern Helpers -/

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-! ## Article-Level Clauses Composing `RespondeoBody` -/

/-- `I-II.q64.a1` core doctrinal clause: moral virtue observes the mean of right reason (`IP-0641`). -/
def clause_q64_a1 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0641_regula_et_mensura_virtutum_et_triplex_medium →
    M.virtusMoralisConsistitInMedio ∧
    M.bonumVirtutisConformitasAdRegulamRationis) ∧
  disputatio_3obj_refuted M "I-II.q64.a1"

/-- `I-II.q64.a2` core doctrinal clause (non-bijective *Disputatio*): `mediumRationis` vs. `mediumRei` (`IP-0641`). -/
def clause_q64_a2 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0641_regula_et_mensura_virtutum_et_triplex_medium →
    M.mediumVirtutisMoralis .cumPassionibus .mediumRationis ∧
    ¬ M.mediumVirtutisMoralis .cumPassionibus .mediumRei ∧
    M.mediumVirtutisMoralis .iustitiaCumOperationibus .mediumRationis ∧
    M.mediumVirtutisMoralis .iustitiaCumOperationibus .mediumRei) ∧
  M.disputatioEdge ⟨"I-II.q64.a2"⟩ .respondeo .obj1 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q64.a2"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q64.a2"⟩ .respondeo .obj3 .directRespondeo

/-- `I-II.q64.a3` core doctrinal clause: intellectual virtues observe the mean of truth and rule (`IP-0641`). -/
def clause_q64_a3 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0641_regula_et_mensura_virtutum_et_triplex_medium →
    M.virtusIntellectualisSpeculativaInMedioVeritatis ∧
    M.prudentiaMensuraturAReEtRegulatMorales) ∧
  disputatio_3obj_refuted M "I-II.q64.a3"

/-- `I-II.q64.a4` core doctrinal clause: theological virtues have no mean *per se*, only *per accidens* *quoad nos* (`IP-0641`). -/
def clause_q64_a4 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0641_regula_et_mensura_virtutum_et_triplex_medium →
    ¬ M.theologicaeInMedio.simpliciter () ∧
    ¬ M.theologicaeInMedio.secundumQuid .perSeExParteObiecti () ∧
    M.theologicaeInMedio.secundumQuid .perAccidensQuoadNos ()) ∧
  M.disputatioEdge ⟨"I-II.q64.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q64.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q64.a4"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q65.a1` core doctrinal clause (non-bijective *Disputatio*): perfect moral virtues are connected via prudence (`IP-0642`). -/
def clause_q65_a1 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0642_connexio_virtutum_per_prudentiam_et_caritatem →
    M.virtutesMoralesConnexae.simpliciter .perfectaCumPrudentiaVelCaritate ∧
    ¬ M.virtutesMoralesConnexae.simpliciter .imperfectaSinePrudentia ∧
    M.virtutesMoralesConnexae.secundumQuid () .imperfectaSinePrudentia ∧
    M.scientiaeEtArtesNonConnexae) ∧
  M.disputatioEdge ⟨"I-II.q65.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q65.a1"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q65.a1"⟩ .res2 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q65.a1"⟩ .res3 .obj4 .refutedPremise

/-- `I-II.q65.a2` core doctrinal clause: acquired moral virtues can exist without charity *secundum quid*, infused cannot (`IP-0642`). -/
def clause_q65_a2 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0642_connexio_virtutum_per_prudentiam_et_caritatem →
    ¬ M.moralesSineCaritate.simpliciter .acquisita ∧
    M.moralesSineCaritate.secundumQuid () .acquisita ∧
    ¬ M.moralesSineCaritate.simpliciter .infusa ∧
    ¬ M.moralesSineCaritate.secundumQuid () .infusa ∧
    M.peccatumMortaleTollitOmnesInfusas) ∧
  disputatio_3obj_refuted M "I-II.q65.a2"

/-- `I-II.q65.a3` core doctrinal clause: charity cannot be without the infused moral virtues (`IP-0642`). -/
def clause_q65_a3 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0642_connexio_virtutum_per_prudentiam_et_caritatem →
    M.caritasInfusaCumOmnibusMoralibus) ∧
  M.disputatioEdge ⟨"I-II.q65.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q65.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q65.a3"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q65.a4` core doctrinal clause: faith and hope can be unformed without charity, not perfect virtues (`IP-0642`). -/
def clause_q65_a4 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0642_connexio_virtutum_per_prudentiam_et_caritatem →
    M.fidesEtSpesInformesSineCaritate ∧
    M.fidesEtSpesPerfectaeExiguntCaritatem) ∧
  disputatio_3obj_refuted M "I-II.q65.a4"

/-- `I-II.q65.a5` core doctrinal clause: charity cannot exist without faith and hope in via (`IP-0642`). -/
def clause_q65_a5 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0642_connexio_virtutum_per_prudentiam_et_caritatem →
    ¬ M.caritasSineFideEtSpeInVia) ∧
  disputatio_3obj_refuted M "I-II.q65.a5"

/-- `I-II.q66.a1` core doctrinal clause: virtue varies by species and intensively in subject (`IP-0643`). -/
def clause_q66_a1 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0643_magnitudo_virtutum_aequalitas_proportionalis_et_simpliciter_secundum_quid →
    M.virtusMaiorVelMinor .formaliterExSpecieVelRatione ∧
    M.virtusMaiorVelMinor .intensiveInSubiecto ∧
    M.virtusInSuaRationeFormaliEstMaximum) ∧
  disputatio_3obj_refuted M "I-II.q66.a1"

/-- `I-II.q66.a2` core doctrinal clause (non-bijective *Disputatio*): virtues in one subject are proportionally equal (`IP-0643`). -/
def clause_q66_a2 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0643_magnitudo_virtutum_aequalitas_proportionalis_et_simpliciter_secundum_quid →
    M.virtutesInEodemAequales .aequalitasProportionis ∧
    ¬ M.virtutesInEodemAequales .aequalitasMaterialisVelAbsoluta) ∧
  M.disputatioEdge ⟨"I-II.q66.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q66.a2"⟩ .res1 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q66.a2"⟩ .res1 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q66.a2"⟩ .res2 .obj2 .refutedPremise

/-- `I-II.q66.a3` core doctrinal clause: intellectual virtues excel *simpliciter*, moral virtues *secundum quid* (`IP-0643`). -/
def clause_q66_a3 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0643_magnitudo_virtutum_aequalitas_proportionalis_et_simpliciter_secundum_quid →
    M.intellectualisNobiliorMoraliSimpliciter ∧
    ¬ M.moralisNobiliorIntellectuali.simpliciter () ∧
    M.moralisNobiliorIntellectuali.secundumQuid .secundumMotumAppetitusAdActum () ∧
    ¬ M.moralisNobiliorIntellectuali.secundumQuid .secundumDignitatemObiecti ()) ∧
  M.disputatioEdge ⟨"I-II.q66.a3"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q66.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q66.a3"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q66.a4` core doctrinal clause: `Iustitia` is the chief moral virtue *simpliciter* (`IP-0644`). -/
def clause_q66_a4 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0644_primatus_iustitiae_sapientiae_et_caritatis →
    M.relatioIustitiae.ipsaResIusta () ∧
    M.relatioIustitiae.estAlteritas () ∧
    M.iustitiaPraecipuaInterMoralesSimpliciter ∧
    M.fortitudoEtTemperantiaPostIustitiam) ∧
  M.disputatioEdge ⟨"I-II.q66.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q66.a4"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q66.a4"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q66.a5` core doctrinal clause: wisdom is the greatest intellectual virtue (`IP-0644`). -/
def clause_q66_a5 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0644_primatus_iustitiae_sapientiae_et_caritatis →
    M.sapientiaMaximaIntellectualium ∧
    M.sapientiaContemplatCausaAltissimaEtIudicatPrincipia) ∧
  M.disputatioEdge ⟨"I-II.q66.a5"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q66.a5"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q66.a5"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q66.a5"⟩ .res4 .obj4 .refutedPremise

/-- `I-II.q66.a6` core doctrinal clause: charity is the greatest theological virtue (`IP-0644`). -/
def clause_q66_a6 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0644_primatus_iustitiae_sapientiae_et_caritatis →
    M.caritasMaximaTheologicarum ∧
    M.amorSuperatCognitionemInHisQuaeSuntSupraHominem) ∧
  disputatio_3obj_refuted M "I-II.q66.a6"

/-- `I-II.q67.a1` core doctrinal clause (non-bijective *Disputatio*): moral virtues remain formally in glory, cease materially (`IP-0645`). -/
def clause_q67_a1 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0645_permanencia_formalis_virtutum_et_evacuatio_fidei_et_spei →
    M.virtusMoralisPostMortem .comprehensorBeatus .formaliterSecundumRectitudinemRationis ∧
    ¬ M.virtusMoralisPostMortem .comprehensorBeatus .materialiterSecundumPassionesEtCommutationes ∧
    M.virtusMoralisPostMortem .animaSeparataBeata .formaliterSecundumRectitudinemRationis ∧
    ¬ M.virtusMoralisPostMortem .animaSeparataBeata .materialiterSecundumPassionesEtCommutationes) ∧
  M.disputatioEdge ⟨"I-II.q67.a1"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q67.a1"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q67.a1"⟩ .res2 .obj3 .distinguishedSecundumQuid

/-- `I-II.q67.a2` core doctrinal clause: intellectual virtues remain formally in the possible intellect (`IP-0645`). -/
def clause_q67_a2 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0645_permanencia_formalis_virtutum_et_evacuatio_fidei_et_spei →
    M.virtusIntellectualisManetInIntellectuPossibili ∧
    M.phantasmataCorruptibiliaNonManent) ∧
  disputatio_3obj_refuted M "I-II.q67.a2"

/-- `I-II.q67.a3` core doctrinal clause: faith does not remain in glory (`IP-0645`). -/
def clause_q67_a3 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0645_permanencia_formalis_virtutum_et_evacuatio_fidei_et_spei →
    ¬ M.virtusTheologicaManetInGloria .comprehensorBeatus .fides) ∧
  disputatio_3obj_refuted M "I-II.q67.a3"

/-- `I-II.q67.a4` core doctrinal clause: hope does not remain in glory (`IP-0645`). -/
def clause_q67_a4 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0645_permanencia_formalis_virtutum_et_evacuatio_fidei_et_spei →
    ¬ M.virtusTheologicaManetInGloria .comprehensorBeatus .spes ∧
    M.desideriumGloriaeCorporisSineSpeArdua) ∧
  M.disputatioEdge ⟨"I-II.q67.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q67.a4"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q67.a4"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q67.a5` core doctrinal clause: nothing of faith or hope remains identically in glory (`IP-0645`). -/
def clause_q67_a5 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0645_permanencia_formalis_virtutum_et_evacuatio_fidei_et_spei →
    M.fidesEtSpesIdenticeEvacuanturInGloria ∧
    ¬ M.virtusTheologicaManetInGloria .comprehensorBeatus .fides ∧
    ¬ M.virtusTheologicaManetInGloria .comprehensorBeatus .spes) ∧
  disputatio_3obj_refuted M "I-II.q67.a5"

/-- `I-II.q67.a6` core doctrinal clause: charity remains identically the same in glory (`IP-0645`). -/
def clause_q67_a6 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0645_permanencia_formalis_virtutum_et_evacuatio_fidei_et_spei →
    M.virtusTheologicaManetInGloria .comprehensorBeatus .caritas ∧
    M.imperfectioCaritatisInViaEstPerAccidens ∧
    M.caritasViaEtGloria.idemRe .caritasInVia .caritasInGloria ∧
    M.caritasViaEtGloria.differensRatione .caritasInVia .caritasInGloria) ∧
  M.disputatioEdge ⟨"I-II.q67.a6"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q67.a6"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q67.a6"⟩ .res3 .obj3 .refutedPremise

/-! ## Master Cluster Body (`RespondeoBody`) -/

/-- Question 64 sub-conjunction (`I-II.q64.a1` – `I-II.q64.a4`). -/
def RespondeoBodyQ64 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  clause_q64_a1 M ∧ clause_q64_a2 M ∧ clause_q64_a3 M ∧ clause_q64_a4 M

/-- Question 65 sub-conjunction (`I-II.q65.a1` – `I-II.q65.a5`). -/
def RespondeoBodyQ65 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  clause_q65_a1 M ∧ clause_q65_a2 M ∧ clause_q65_a3 M ∧ clause_q65_a4 M ∧ clause_q65_a5 M

/-- Question 66 sub-conjunction (`I-II.q66.a1` – `I-II.q66.a6`). -/
def RespondeoBodyQ66 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  clause_q66_a1 M ∧ clause_q66_a2 M ∧ clause_q66_a3 M ∧
  clause_q66_a4 M ∧ clause_q66_a5 M ∧ clause_q66_a6 M

/-- Question 67 sub-conjunction (`I-II.q67.a1` – `I-II.q67.a6`). -/
def RespondeoBodyQ67 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  clause_q67_a1 M ∧ clause_q67_a2 M ∧ clause_q67_a3 M ∧
  clause_q67_a4 M ∧ clause_q67_a5 M ∧ clause_q67_a6 M

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 21 articles of
`ST I-II, qq. 64-67` together with explicit `IP-0641..IP-0645` bridge premises and full
bijective and non-bijective *Disputatio* soundness.
Negating any individual conjunct yields a counterfeit-satisfiable mutant (`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) : Prop :=
  allNonPhysicalIP M.ip ∧
  RespondeoBodyQ64 M ∧
  RespondeoBodyQ65 M ∧
  RespondeoBodyQ66 M ∧
  RespondeoBodyQ67 M

/-! ## Question 64: De medio virtutum (`I-II.q64.a1` – `I-II.q64.a4`) -/

/--
@provenance st_id="I-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Habitus"]
@english_summary "Moral virtue consists in a mean because its good lies in conformity to the rule and measure of right reason (Ratio), avoiding excess and deficiency (IP-0641). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q64_a1 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.virtusMoralisConsistitInMedio ∧
    M.bonumVirtutisConformitasAdRegulamRationis ∧
    disputatio_3obj_refuted M "I-II.q64.a1" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.1
  have ⟨hMed, hConf⟩ := hCore hIP
  exact ⟨hMed, hConf, hDisp⟩

/--
@provenance st_id="I-II.q64.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRei", "MediumRationis", "Iustitia", "Ratio"]
@english_summary "The mean of moral virtue governing passions is purely the rational mean (mediumRationis), distinct from mediumRei, whereas in justice (Iustitia) governing external operations the rational mean coincides with mediumRei (IP-0641). Non-bijective Disputatio: 0 RES, all 3 OBJ answered directly in the Respondeo. [DirectResp:OBJ_1,OBJ_2,OBJ_3]"
-/
theorem thm_I_II_q64_a2 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    M.mediumVirtutisMoralis .cumPassionibus .mediumRationis ∧
    ¬ M.mediumVirtutisMoralis .cumPassionibus .mediumRei ∧
    M.mediumVirtutisMoralis .iustitiaCumOperationibus .mediumRationis ∧
    M.mediumVirtutisMoralis .iustitiaCumOperationibus .mediumRei ∧
    M.disputatioEdge ⟨"I-II.q64.a2"⟩ .respondeo .obj1 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q64.a2"⟩ .respondeo .obj2 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q64.a2"⟩ .respondeo .obj3 .directRespondeo := by
  have hIP := hB.1.1
  have hSep := (M.ip.bridge_ip_0641_medium_virtutis hIP).1
  have ⟨hCore, hD1, hD2, hD3⟩ := hB.2.1.2.1
  have ⟨hPRat, hNPRei, hIRat, hIRei⟩ := hCore hIP
  exact ⟨hSep, hPRat, hNPRei, hIRat, hIRei, hD1, hD2, hD3⟩

/--
@provenance st_id="I-II.q64.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "PerSe", "Esse"]
@english_summary "Intellectual virtues observe a mean of truth measured per se by reality itself (affirming what is and denying what is not), while prudence is measured by things and in turn rules moral virtues (IP-0641). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q64_a3 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.virtusIntellectualisSpeculativaInMedioVeritatis ∧
    M.prudentiaMensuraturAReEtRegulatMorales ∧
    disputatio_3obj_refuted M "I-II.q64.a3" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.1
  have ⟨hSpec, hPrud⟩ := hCore hIP
  exact ⟨hSpec, hPrud, hDisp⟩

/--
@provenance st_id="I-II.q64.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Theological virtues have God Himself as their uncreated measure and thus admit no mean per se or simpliciter, observing a mean only per accidens and secundum quid quoad nos (e.g., hope between presumption and despair) (IP-0641). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q64_a4 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.theologicaeInMedio.simpliciter () ∧
    ¬ M.theologicaeInMedio.secundumQuid .perSeExParteObiecti () ∧
    M.theologicaeInMedio.secundumQuid .perAccidensQuoadNos () ∧
    M.disputatioEdge ⟨"I-II.q64.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q64.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q64.a4"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.2.2
  have ⟨hNSimp, hNPerSe, hPerAcc⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0641_medium_virtutis hIP).2
    M.theologicaeInMedio () .perAccidensQuoadNos hNSimp hPerAcc
  exact ⟨hDist.1, hNPerSe, hDist.2, hR1, hR2, hR3⟩

/-! ## Question 65: De connexione virtutum (`I-II.q65.a1` – `I-II.q65.a5`) -/

/--
@provenance st_id="I-II.q65.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Imperfect moral virtues are unconnected, whereas perfect moral virtues are mutually connected simpliciter through prudence (and infused virtues through charity), unlike sciences and arts (IP-0642). Non-bijective Disputatio: 3 RES map to OBJ_1, OBJ_3, OBJ_4 while OBJ_2 is answered directly in the Respondeo. [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_3:REFUTED_PREMISE; RES_3->OBJ_4:REFUTED_PREMISE; DirectResp:OBJ_2]"
-/
theorem thm_I_II_q65_a1 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.virtutesMoralesConnexae.simpliciter .perfectaCumPrudentiaVelCaritate ∧
    ¬ M.virtutesMoralesConnexae.simpliciter .imperfectaSinePrudentia ∧
    M.virtutesMoralesConnexae.secundumQuid () .imperfectaSinePrudentia ∧
    M.scientiaeEtArtesNonConnexae ∧
    M.disputatioEdge ⟨"I-II.q65.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q65.a1"⟩ .respondeo .obj2 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q65.a1"⟩ .res2 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q65.a1"⟩ .res3 .obj4 .refutedPremise := by
  have hIP := hB.1.2.1
  have ⟨hCore, hR1, hD2, hR2, hR3⟩ := hB.2.2.1.1
  have ⟨hPerf, hNImp, hImpSec, hSci⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0642_connexio_et_modalitas hIP).1
    M.virtutesMoralesConnexae .imperfectaSinePrudentia () hNImp hImpSec
  exact ⟨hPerf, hDist.1, hDist.2, hSci, hR1, hD2, hR2, hR3⟩

/--
@provenance st_id="I-II.q65.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Simpliciter", "SecundumQuid", "Beatitudo", "PeccatumMortale"]
@english_summary "Acquired moral virtues ordered to human civil good can exist without charity secundum quid (not as virtues simpliciter ordered to beatitude), whereas infused moral virtues cannot exist without charity and are forfeited together by PeccatumMortale (IP-0642). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q65_a2 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.moralesSineCaritate.simpliciter .acquisita ∧
    M.moralesSineCaritate.secundumQuid () .acquisita ∧
    ¬ M.moralesSineCaritate.simpliciter .infusa ∧
    ¬ M.moralesSineCaritate.secundumQuid () .infusa ∧
    M.peccatumMortaleTollitOmnesInfusas ∧
    disputatio_3obj_refuted M "I-II.q65.a2" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.1
  have ⟨hNAcqS, hAcqSec, hNInfS, hNInfSec, hMort⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0642_connexio_et_modalitas hIP).1
    M.moralesSineCaritate .acquisita () hNAcqS hAcqSec
  exact ⟨hDist.1, hDist.2, hNInfS, hNInfSec, hMort, hDisp⟩

/--
@provenance st_id="I-II.q65.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Natura"]
@english_summary "Charity cannot exist without the moral virtues because all moral virtues are infused simultaneously together with charity as its executive habits (IP-0642). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q65_a3 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.caritasInfusaCumOmnibusMoralibus ∧
    M.disputatioEdge ⟨"I-II.q65.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q65.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q65.a3"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.1.2.2.1
  exact ⟨hCore hIP, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q65.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Simpliciter"]
@english_summary "Faith and hope can exist in an unformed state without charity, yet they cannot possess the perfection of virtue simpliciter without charity, which is the form of all virtues (IP-0642). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q65_a4 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.fidesEtSpesInformesSineCaritate ∧
    M.fidesEtSpesPerfectaeExiguntCaritatem ∧
    disputatio_3obj_refuted M "I-II.q65.a4" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.1
  have ⟨hInf, hPerf⟩ := hCore hIP
  exact ⟨hInf, hPerf, hDisp⟩

/--
@provenance st_id="I-II.q65.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Beatitudo", "StatusViae", "InVia"]
@english_summary "Charity cannot exist without faith and hope in StatusViae.inVia because charity is friendship with God (amicitia Dei), presupposing both knowledge of fellowship through faith and expectation of beatitude through hope (IP-0642). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q65_a5 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.caritasSineFideEtSpeInVia ∧
    disputatio_3obj_refuted M "I-II.q65.a5" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.2
  exact ⟨hCore hIP, hDisp⟩

/-! ## Question 66: De aequalitate virtutum (`I-II.q66.a1` – `I-II.q66.a6`) -/

/--
@provenance st_id="I-II.q66.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Habitus"]
@english_summary "One virtue can be greater or less than another both specifically by proximity to Ratio and intensively in the subject (by habituation, disposition, discernment, or grace), though virtue's formal ratio is a maximum of extension (IP-0643). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q66_a1 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.virtusMaiorVelMinor .formaliterExSpecieVelRatione ∧
    M.virtusMaiorVelMinor .intensiveInSubiecto ∧
    M.virtusInSuaRationeFormaliEstMaximum ∧
    disputatio_3obj_refuted M "I-II.q66.a1" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.1
  have ⟨hForm, hInt, hMax⟩ := hCore hIP
  exact ⟨hForm, hInt, hMax, hDisp⟩

/--
@provenance st_id="I-II.q66.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Habitus"]
@english_summary "All virtues coexisting in the same subject are equal by equality of proportion (formally via prudence or charity), not by material or absolute equality (IP-0643). Non-bijective Disputatio: 2 RES resolve 3 OBJ with RES_1 covering OBJ_1..3 and RES_2 additionally addressing OBJ_2. [RES_1->OBJ_1,OBJ_2,OBJ_3:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE]"
-/
theorem thm_I_II_q66_a2 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.virtutesInEodemAequales .aequalitasProportionis ∧
    ¬ M.virtutesInEodemAequales .aequalitasMaterialisVelAbsoluta ∧
    M.disputatioEdge ⟨"I-II.q66.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q66.a2"⟩ .res1 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q66.a2"⟩ .res1 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q66.a2"⟩ .res2 .obj2 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, h11, h12, h13, h22⟩ := hB.2.2.2.1.2.1
  have ⟨hProp, hNMat⟩ := hCore hIP
  exact ⟨hProp, hNMat, h11, h12, h13, h22⟩

/--
@provenance st_id="I-II.q66.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "Intellectual virtues surpass moral virtues simpliciter by the dignity of their universal object, whereas moral virtues surpass intellectual virtues secundum quid in moving the appetite to good operation (IP-0643). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q66_a3 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    M.intellectualisNobiliorMoraliSimpliciter ∧
    ¬ M.moralisNobiliorIntellectuali.simpliciter () ∧
    M.moralisNobiliorIntellectuali.secundumQuid .secundumMotumAppetitusAdActum () ∧
    ¬ M.moralisNobiliorIntellectuali.secundumQuid .secundumDignitatemObiecti () ∧
    M.disputatioEdge ⟨"I-II.q66.a3"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q66.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q66.a3"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have hBridge := M.ip.bridge_ip_0643_comparatio_virtutum hIP
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.1.2.2.1
  have ⟨hIntS, hNMSimp, hMSec, hNMDign⟩ := hCore hIP
  have hDist := hBridge.1 M.moralisNobiliorIntellectuali () .secundumMotumAppetitusAdActum hNMSimp hMSec
  exact ⟨hBridge.2, hIntS, hDist.1, hDist.2, hNMDign, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q66.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "Justice (Iustitia) is the chief moral virtue simpliciter because it resides in the rational appetite (will) and orders operations ad alterum around ipsa res iusta, followed by fortitude and temperance (IP-0644). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q66_a4 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.relatioIustitiae.ipsaResIusta () ∧
    M.relatioIustitiae.estAlteritas () ∧
    M.iustitiaPraecipuaInterMoralesSimpliciter ∧
    M.fortitudoEtTemperantiaPostIustitiam ∧
    M.disputatioEdge ⟨"I-II.q66.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q66.a4"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q66.a4"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.1.2.2.2.1
  have ⟨hRes, hAlt, hChief, hPost⟩ := hCore hIP
  have hRel := (M.ip.bridge_ip_0644_primatus_et_actus_purus hIP).1 M.relatioIustitiae () hRes hAlt
  exact ⟨hRel.1, hRel.2, hChief, hPost, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q66.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Simpliciter", "ActusPurus"]
@english_summary "Wisdom (sapientia) is the greatest of the intellectual virtues simpliciter because it contemplates the Supreme Cause (ActusPurus) and thereby judges and defends even the first principles of understanding (IP-0644). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q66_a5 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.sapientiaMaximaIntellectualium ∧
    M.sapientiaContemplatCausaAltissimaEtIudicatPrincipia ∧
    M.disputatioEdge ⟨"I-II.q66.a5"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q66.a5"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q66.a5"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q66.a5"⟩ .res4 .obj4 .refutedPremise := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.2.2.1.2.2.2.2.1
  have ⟨hMax, hAlt⟩ := hCore hIP
  exact ⟨hMax, hAlt, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I-II.q66.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Simpliciter", "ActusPurus"]
@english_summary "Charity is the greatest of the theological virtues because it attains God immediately as indwelling beloved, whereas faith and hope imply distance; for realities above man, love surpasses knowledge (IP-0644). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q66_a6 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.caritasMaximaTheologicarum ∧
    M.amorSuperatCognitionemInHisQuaeSuntSupraHominem ∧
    disputatio_3obj_refuted M "I-II.q66.a6" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.2.2.2.2.2
  have ⟨hMax, hAmor⟩ := hCore hIP
  exact ⟨hMax, hAmor, hDisp⟩

/-! ## Question 67: De duratione virtutum post hanc vitam (`I-II.q67.a1` – `I-II.q67.a6`) -/

/--
@provenance st_id="I-II.q67.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "StatusViae", "ComprehensorBeatus", "AnimaSeparataBeata"]
@english_summary "Moral virtues cease after this life as to their material element (passions and temporal commutations) yet remain most perfectly as to their formal element (rectitude of Ratio in the incorruptible will) (IP-0645). Non-bijective Disputatio: RES_1->OBJ_1, RES_2->OBJ_3, OBJ_2 answered directly in the Respondeo. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_3:DISTINGUISHED_SECUNDUM_QUID; DirectResp:OBJ_2]"
-/
theorem thm_I_II_q67_a1 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.virtusMoralisPostMortem .comprehensorBeatus .formaliterSecundumRectitudinemRationis ∧
    ¬ M.virtusMoralisPostMortem .comprehensorBeatus .materialiterSecundumPassionesEtCommutationes ∧
    M.virtusMoralisPostMortem .animaSeparataBeata .formaliterSecundumRectitudinemRationis ∧
    ¬ M.virtusMoralisPostMortem .animaSeparataBeata .materialiterSecundumPassionesEtCommutationes ∧
    M.disputatioEdge ⟨"I-II.q67.a1"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q67.a1"⟩ .respondeo .obj2 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q67.a1"⟩ .res2 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hD2, hR2⟩ := hB.2.2.2.2.1
  have ⟨hCF, hCM, hAF, hAM⟩ := hCore hIP
  exact ⟨hCF, hCM, hAF, hAM, hR1, hD2, hR2⟩

/--
@provenance st_id="I-II.q67.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Substantia"]
@english_summary "Intellectual virtues cease materially as to bodily phantasms yet remain permanently and immovably as intelligible species preserved in the incorruptible possible intellect (IP-0645). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q67_a2 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.virtusIntellectualisManetInIntellectuPossibili ∧
    M.phantasmataCorruptibiliaNonManent ∧
    disputatio_3obj_refuted M "I-II.q67.a2" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.1
  have ⟨hMan, hNPh⟩ := hCore hIP
  exact ⟨hMan, hNPh, hDisp⟩

/--
@provenance st_id="I-II.q67.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "StatusViae", "ComprehensorBeatus"]
@english_summary "Faith does not remain in the state of glory (StatusViae.comprehensorBeatus) because non-vision belongs to faith's specific ratio and is directly incompatible with Beatific Vision (IP-0645). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q67_a3 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.virtusTheologicaManetInGloria .comprehensorBeatus .fides ∧
    disputatio_3obj_refuted M "I-II.q67.a3" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.1
  exact ⟨hCore hIP, hDisp⟩

/--
@provenance st_id="I-II.q67.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Motus", "Fruitio", "Beatitudo", "ComprehensorBeatus"]
@english_summary "Hope does not remain in glory because arduous movement toward an unpossessed good is excluded by Fruitio; desire for bodily glory persists without hope's arduous distance (IP-0645). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q67_a4 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.virtusTheologicaManetInGloria .comprehensorBeatus .spes ∧
    M.desideriumGloriaeCorporisSineSpeArdua ∧
    M.disputatioEdge ⟨"I-II.q67.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q67.a4"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q67.a4"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.2.2.1
  have ⟨hNSpes, hDes⟩ := hCore hIP
  exact ⟨hNSpes, hDes, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q67.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "StatusViae", "InVia", "ComprehensorBeatus"]
@english_summary "Nothing of faith or hope remains numerically or specifically identical in glory because removing the specific difference (non-vision, unpossessed arduousness) destroys the species (IP-0645). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q67_a5 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    M.fidesEtSpesIdenticeEvacuanturInGloria ∧
    ¬ M.virtusTheologicaManetInGloria .comprehensorBeatus .fides ∧
    ¬ M.virtusTheologicaManetInGloria .comprehensorBeatus .spes ∧
    disputatio_3obj_refuted M "I-II.q67.a5" := by
  have hIP := hB.1.2.2.2.2
  have hStat := (M.ip.bridge_ip_0645_status_viae_et_gloria hIP).1.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.1
  have ⟨hEvac, hNFid, hNSpes⟩ := hCore hIP
  exact ⟨hStat, hEvac, hNFid, hNSpes, hDisp⟩

/--
@provenance st_id="I-II.q67.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Accidens", "PerAccidens", "IdemRe", "DifferensRatione", "ComprehensorBeatus"]
@english_summary "Charity remains identically the same in glory (idemRe across in via and in gloria, differing only accidentally in status), because its earthly imperfection is merely per accidens (IP-0645). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q67_a6 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.virtusTheologicaManetInGloria .comprehensorBeatus .caritas ∧
    M.imperfectioCaritatisInViaEstPerAccidens ∧
    M.caritasViaEtGloria.idemRe .caritasInVia .caritasInGloria ∧
    M.caritasViaEtGloria.differensRatione .caritasInVia .caritasInGloria ∧
    M.disputatioEdge ⟨"I-II.q67.a6"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q67.a6"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q67.a6"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.2.2.2.2
  have ⟨hCar, hAcc, hId, hDiff⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0645_status_viae_et_gloria hIP).2
    M.caritasViaEtGloria .caritasInVia .caritasInGloria hId hDiff
  exact ⟨hCar, hAcc, hDist.1, hDist.2, hR1, hR2, hR3⟩

/-! ## Explicit Non-Bijective Disputatio Soundness & Cluster Summary -/

/-- Explicit certification of all 4 non-bijective *Disputatio* signatures (`I-II.q64.a2`, `I-II.q65.a1`, `I-II.q66.a2`, `I-II.q67.a1`). -/
theorem thm_non_bijective_disputatio_soundness (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState)
    (hB : RespondeoBody M) :
    (M.disputatioEdge ⟨"I-II.q64.a2"⟩ .respondeo .obj1 .directRespondeo ∧
     M.disputatioEdge ⟨"I-II.q64.a2"⟩ .respondeo .obj2 .directRespondeo ∧
     M.disputatioEdge ⟨"I-II.q64.a2"⟩ .respondeo .obj3 .directRespondeo) ∧
    (M.disputatioEdge ⟨"I-II.q65.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
     M.disputatioEdge ⟨"I-II.q65.a1"⟩ .respondeo .obj2 .directRespondeo ∧
     M.disputatioEdge ⟨"I-II.q65.a1"⟩ .res2 .obj3 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q65.a1"⟩ .res3 .obj4 .refutedPremise) ∧
    (M.disputatioEdge ⟨"I-II.q66.a2"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q66.a2"⟩ .res1 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q66.a2"⟩ .res1 .obj3 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q66.a2"⟩ .res2 .obj2 .refutedPremise) ∧
    (M.disputatioEdge ⟨"I-II.q67.a1"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q67.a1"⟩ .respondeo .obj2 .directRespondeo ∧
     M.disputatioEdge ⟨"I-II.q67.a1"⟩ .res2 .obj3 .distinguishedSecundumQuid) := by
  have h64_2 := thm_I_II_q64_a2 M hB
  have h65_1 := thm_I_II_q65_a1 M hB
  have h66_2 := thm_I_II_q66_a2 M hB
  have h67_1 := thm_I_II_q67_a1 M hB
  exact ⟨⟨h64_2.2.2.2.2.2.1, h64_2.2.2.2.2.2.2.1, h64_2.2.2.2.2.2.2.2⟩,
         ⟨h65_1.2.2.2.2.1, h65_1.2.2.2.2.2.1, h65_1.2.2.2.2.2.2.1, h65_1.2.2.2.2.2.2.2⟩,
         ⟨h66_2.2.2.1, h66_2.2.2.2.1, h66_2.2.2.2.2.1, h66_2.2.2.2.2.2⟩,
         ⟨h67_1.2.2.2.2.1, h67_1.2.2.2.2.2.1, h67_1.2.2.2.2.2.2⟩⟩

/-- Aggregate certificate tying all 21 article theorems of `I_II_Q64_Q67_DeHabitibusEtVirtutibus` together. -/
theorem thm_cluster_all_21 (M : I_II_Q64_Q67_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.virtusMoralisConsistitInMedio ∧
    (M.mediumVirtutisMoralis .cumPassionibus .mediumRationis ∧
      ¬ M.mediumVirtutisMoralis .cumPassionibus .mediumRei ∧
      M.mediumVirtutisMoralis .iustitiaCumOperationibus .mediumRei) ∧
    M.prudentiaMensuraturAReEtRegulatMorales ∧
    (¬ M.theologicaeInMedio.simpliciter () ∧
      M.theologicaeInMedio.secundumQuid .perAccidensQuoadNos ()) ∧
    M.virtutesMoralesConnexae.simpliciter .perfectaCumPrudentiaVelCaritate ∧
    (M.moralesSineCaritate.secundumQuid () .acquisita ∧
      ¬ M.moralesSineCaritate.secundumQuid () .infusa) ∧
    M.caritasInfusaCumOmnibusMoralibus ∧
    M.fidesEtSpesPerfectaeExiguntCaritatem ∧
    ¬ M.caritasSineFideEtSpeInVia ∧
    M.virtusMaiorVelMinor .intensiveInSubiecto ∧
    (M.virtutesInEodemAequales .aequalitasProportionis ∧
      ¬ M.virtutesInEodemAequales .aequalitasMaterialisVelAbsoluta) ∧
    (M.intellectualisNobiliorMoraliSimpliciter ∧
      M.moralisNobiliorIntellectuali.secundumQuid .secundumMotumAppetitusAdActum ()) ∧
    M.iustitiaPraecipuaInterMoralesSimpliciter ∧
    M.sapientiaMaximaIntellectualium ∧
    M.caritasMaximaTheologicarum ∧
    (M.virtusMoralisPostMortem .comprehensorBeatus .formaliterSecundumRectitudinemRationis ∧
      ¬ M.virtusMoralisPostMortem .comprehensorBeatus .materialiterSecundumPassionesEtCommutationes) ∧
    M.virtusIntellectualisManetInIntellectuPossibili ∧
    ¬ M.virtusTheologicaManetInGloria .comprehensorBeatus .fides ∧
    ¬ M.virtusTheologicaManetInGloria .comprehensorBeatus .spes ∧
    M.fidesEtSpesIdenticeEvacuanturInGloria ∧
    M.virtusTheologicaManetInGloria .comprehensorBeatus .caritas :=
  ⟨(thm_I_II_q64_a1 M hB).1,
   ⟨(thm_I_II_q64_a2 M hB).2.1, (thm_I_II_q64_a2 M hB).2.2.1, (thm_I_II_q64_a2 M hB).2.2.2.2.1⟩,
   (thm_I_II_q64_a3 M hB).2.1,
   ⟨(thm_I_II_q64_a4 M hB).1, (thm_I_II_q64_a4 M hB).2.2.1⟩,
   (thm_I_II_q65_a1 M hB).1,
   ⟨(thm_I_II_q65_a2 M hB).2.1, (thm_I_II_q65_a2 M hB).2.2.2.1⟩,
   (thm_I_II_q65_a3 M hB).1,
   (thm_I_II_q65_a4 M hB).2.1,
   (thm_I_II_q65_a5 M hB).1,
   (thm_I_II_q66_a1 M hB).2.1,
   ⟨(thm_I_II_q66_a2 M hB).1, (thm_I_II_q66_a2 M hB).2.1⟩,
   ⟨(thm_I_II_q66_a3 M hB).2.1, (thm_I_II_q66_a3 M hB).2.2.2.1⟩,
   (thm_I_II_q66_a4 M hB).2.2.1,
   (thm_I_II_q66_a5 M hB).1,
   (thm_I_II_q66_a6 M hB).1,
   ⟨(thm_I_II_q67_a1 M hB).1, (thm_I_II_q67_a1 M hB).2.1⟩,
   (thm_I_II_q67_a2 M hB).1,
   (thm_I_II_q67_a3 M hB).1,
   (thm_I_II_q67_a4 M hB).1,
   (thm_I_II_q67_a5 M hB).2.1,
   (thm_I_II_q67_a6 M hB).1⟩

end FormalSumma.Adjudicated.I_II_Q64_Q67_DeHabitibusEtVirtutibus
