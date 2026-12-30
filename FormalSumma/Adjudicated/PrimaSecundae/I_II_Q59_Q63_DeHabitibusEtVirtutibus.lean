import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.I_II_Q59_Q63_DeHabitibusEtVirtutibus

/-!
@provenance st_id="I-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "Motus", "Ratio", "Imperium", "Iustitia", "Gratia", "Natura", "Beatitudo", "LexDivina", "Simpliciter", "SecundumQuid", "SecundumSe", "Possibile", "Esse", "MediumRationis", "MediumRei"]
@english_summary "Adjudicated Stage 2 formalization of Summa Theologiae Prima Secundae, Questions 59-63 (I_II_Q59_Q63_DeHabitibusEtVirtutibus, 23 articles): Moral Virtue in Relation to Passion (q. 59), Distinction of Moral Virtues (q. 60), Cardinal Virtues (q. 61), Theological Virtues (q. 62), and Cause of Virtues (q. 63). Imports Kernel interfaces and ImplicitPremisesI_II_Q59_Q63_DeHabitibusEtVirtutibus (IP-0591..IP-0595) and explicitly represents all 7 non-bijective Disputatio articles (I-II.q60.a2, I-II.q61.a3, I-II.q61.a4, I-II.q61.a5, I-II.q62.a4, I-II.q63.a1, I-II.q63.a2)."
-/

namespace FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q59_Q63_DeHabitibusEtVirtutibus

/-! ## Adjudicated Cluster Vocabulary & Disputatio Types -/

/-- Stoic vs. Peripatetic senses of passion (`ST I-II, q. 59, aa. 2, 5`). -/
inductive SensusPassionis where
  | inordinataDeliberata
  | moderataARatione
  deriving DecidableEq, Repr

/-- Target of sorrow in relation to virtue (`ST I-II, q. 59, a. 3`). -/
inductive ObiectumTristitiae where
  | deHisQuaeConveniuntVirtuti
  | moderataDeMaloRepugnanteVirtuti
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for moral virtues being about passions (`ST I-II, q. 59, a. 4`). -/
inductive RespectusPassionisInVirtute where
  | utPropriaMateria
  | utConsequensDelectatioEtTristitia
  deriving DecidableEq, Repr

/-- Moral virtues about passions vs. operations (`ST I-II, q. 59, a. 5; q. 60, a. 2`). -/
inductive MateriaVirtutisMoralis where
  | circaPassiones
  | circaOperationes
  deriving DecidableEq, Repr

/-- Special kinds of *debitum* differentiating operational virtues (`ST I-II, q. 60, a. 3`). -/
inductive RatioDebiti where
  | religioDeo
  | pietasParentibusEtPatriae
  | gratiaBenefactoribus
  | iustitiaInterAequales
  deriving DecidableEq, Repr

/-- Groups of passions with respect to moral virtue unification vs. diversification (`ST I-II, q. 60, a. 4`). -/
inductive OrdoPassionum where
  | contrariaeEiusdemVirtutis
  | concupiscibilesUniusOrdinis
  | irascibilesDiversorumOrdinum
  deriving DecidableEq, Repr

/-- Four cardinal virtues (`ST I-II, q. 61, aa. 2-4`). -/
inductive VirtusCardinalis where
  | prudentia
  | iustitia
  | fortitudo
  | temperantia
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for principal rank among cardinal virtues (`ST I-II, q. 61, a. 2`). -/
inductive RespectusPrincipalitatis where
  | inSuoGenere
  deriving DecidableEq, Repr

/-- Fourfold Plotinian-Macrobian grades of the cardinal virtues (`ST I-II, q. 61, a. 5`). -/
inductive GradusVirtutisCardinalis where
  | politicae
  | purgatoriae
  | purgatiAnimi
  | exemplares
  deriving DecidableEq, Repr

/-- Two ways human nature relates to theological virtues (`ST I-II, q. 62, a. 1`). -/
inductive RespectusNaturaeTheologicae where
  | essentialiterSupraNaturam
  | participativeConsorsDivinaeNaturae
  deriving DecidableEq, Repr

/-- The three theological virtues (`ST I-II, q. 62, aa. 3-4`). -/
inductive VirtusTheologica where
  | fides
  | spes
  | caritas
  deriving DecidableEq, Repr

/-- Twofold order among the theological virtues (`ST I-II, q. 62, a. 4`). -/
inductive OrdoTheologicarum where
  | ordoGenerationis
  | ordoPerfectionis
  deriving DecidableEq, Repr

/-- Modes in which virtue can be said to be in us by nature (`ST I-II, q. 63, a. 1`). -/
inductive ModusInexistentiaeNaturalis where
  | secundumAptitudinemSpecieiEtIndividui
  | secundumPerfectionem
  | theologicaTotaliterAbExtrinseco
  deriving DecidableEq, Repr

/-- Twofold rule measuring human good and differentiating acquired vs. infused virtue (`ST I-II, q. 63, aa. 2, 4`). -/
inductive RegulaVirtutis where
  | ratioHumana
  | lexDivina
  deriving DecidableEq, Repr

/-- Structural loci within a Scholastic *Disputatio* (including direct *Respondeo* resolution). -/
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

/-- Dialectical relation tagging each *Disputatio* edge. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-! ### Explicit Finite Indices for All 7 Non-Bijective Disputatio Articles -/

/-- Three-objection index (`OBJ_1`..`OBJ_3`). -/
inductive Obj3 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Four-objection index for `I-II.q61.a5` (`OBJ_1`..`OBJ_4`). -/
inductive Obj4 where
  | obj1 | obj2 | obj3 | obj4
  deriving DecidableEq, Repr

/-- Empty reply index for `0 RES` articles (`I-II.q60.a2`, `I-II.q61.a3`, `I-II.q63.a1`). -/
inductive Res0 where
  deriving DecidableEq, Repr

/-- Two-reply index (`RES_1`, `RES_2`) for non-bijective articles leaving one objection to `DirectResp`. -/
inductive Res2 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Four-reply index (`RES_1`..`RES_4`) for 4-objection article `I-II.q61.a5`. -/
inductive Res4 where
  | res1 | res2 | res3 | res4
  deriving DecidableEq, Repr

/-- Canonical vacuous reply-to-objection map for `0 RES` articles (`I-II.q60.a2`, `I-II.q61.a3`, `I-II.q63.a1`). -/
def disputatioTarget_Res0 : Res0 → Obj3 :=
  fun r => nomatch r

/-- Canonical non-surjective reply map for `I-II.q61.a4` (`RES_1->OBJ_1`, `RES_2->OBJ_3`, `DirectResp: OBJ_2`). -/
def disputatioTarget_q61_a4 : Res2 → Obj3
  | .res1 => .obj1
  | .res2 => .obj3

/-- Canonical non-surjective reply map for `I-II.q62.a4` and `I-II.q63.a2` (`RES_1->OBJ_2`, `RES_2->OBJ_3`, `DirectResp: OBJ_1`). -/
def disputatioTarget_q62_a4_q63_a2 : Res2 → Obj3
  | .res1 => .obj2
  | .res2 => .obj3

/-- Canonical 4-reply bijection with conceded `RES_3->OBJ_3` for `I-II.q61.a5`. -/
def disputatioTarget_q61_a5 : Res4 → Obj4
  | .res1 => .obj1
  | .res2 => .obj2
  | .res3 => .obj3
  | .res4 => .obj4

/-! ## Canonical Adjudicated State -/

/--
Open, universe-free carrier state for cluster `I_II_Q59_Q63_DeHabitibusEtVirtutibus`.
Every key Thomistic thesis across ST I-II, qq. 59-63 is exposed as an independent `Prop`
field (or Kernel `Prop`-valued predicate) alongside `ip : ImplicitPremisesI_II_Q59_Q63_DeHabitibusEtVirtutibus`,
supporting faithful instantiation over `Ω₀` as well as single-field counterfactual mutants.
-/
structure I_II_Q59_Q63_DeHabitibusEtVirtutibusState where
  /-- Explicit Scholastic, Aristotelian, and Patristic bridge premises (`IP-0591`..`IP-0595`). -/
  ip : ImplicitPremisesI_II_Q59_Q63_DeHabitibusEtVirtutibus
  /-- *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Q59 aa. 1-5: Moral virtue in relation to passion
  virtusMoralisEstPassio : Prop
  virtusEstHabitusPrincipiumMotus : Prop
  virtusCumPassione : SensusPassionis → Prop
  tristitiaCompatibilisCumVirtute : ObiectumTristitiae → Prop
  omnisVirtusMoralisCircaPassionem : QualifiedPred Unit RespectusPassionisInVirtute
  iustitiaCircaOperationesNonPassiones : Prop
  virtusSinePassione : MateriaVirtutisMoralis → Prop
  redundantiaGaudiiAdAppetitumSensitivum : Prop
  -- Q60 aa. 1-5: Distinction of moral virtues
  tantumUnaVirtusMoralis : Prop
  virtutesMoralesSpecieDiversae : Prop
  mediumOperationumVsPassionum : MateriaVirtutisMoralis → MediumVirtutis → Prop
  unaTantumVirtusCircaOperationes : Prop
  diversaVirtusSecundumDebitum : RatioDebiti → Prop
  unaVirtusCircaOmnesPassiones : Prop
  unificatioVelDistinctioPassionum : OrdoPassionum → Prop
  virtutesDistinctaeSecundumObiectaAdRationem : Prop
  undecimVirtutesMoralesAristotelis : Prop
  -- Q61 aa. 1-5: Cardinal virtues
  virtutesMoralesDicunturCardinales : Prop
  virtusHumanaPerficiensAppetitum : Prop
  quattuorVirtutesCardinales : Prop
  principalitasCardinalis : QualifiedPred VirtusCardinalis RespectusPrincipalitatis
  nullaeAliaePraeferendaeCardinalibus : Prop
  cardinalesHabitusSpecieDistincti : DistinctioReEtRatione VirtusCardinalis
  divisioQuadruplexCardinalis : GradusVirtutisCardinalis → Prop
  analogiaCardinalis : AnalogiaEntis → Prop
  -- Q62 aa. 1-4: Theological virtues
  duplexBeatitudoNaturalisEtSupernaturalis : Prop
  virtutesTheologicaeInfusae : Prop
  proportioNaturaeTheologicae : QualifiedPred Unit RespectusNaturaeTheologicae
  theologicaeDistinctaeSpecieAbHumanis : Prop
  obiectumTheologicarumIpseDeus : Prop
  tresVirtutesTheologicae : VirtusTheologica → Prop
  ordoTheologicarum : OrdoTheologicarum → Prop
  -- Q63 aa. 1-4: Cause of virtues
  virtusANatura : ModusInexistentiaeNaturalis → Prop
  virtusExAssuetudine : RegulaVirtutis → Prop
  virtutesMoralesInfusaeNecessariae : Prop
  effectusProportionanturPrincipiis : Prop
  acquisitaEtInfusaEiusdemSpeciei : Prop
  distinctioSpecificaExRegulaEtFine : Prop

/-! ## Shared Disputatio Helpers & Article Clauses -/

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-- Conjunction of all five non-physical Scholastic bridge premises (`IP-0591`..`IP-0595`). -/
def allCoreIP (ip : ImplicitPremisesI_II_Q59_Q63_DeHabitibusEtVirtutibus) : Prop :=
  ip.ip_0591_tripartitio_animae_et_passio_moderata_per_rationem ∧
  ip.ip_0592_specificatio_habituum_per_obiecta_et_rationem ∧
  ip.ip_0593_quattuor_virtutes_cardinales_et_gradus_exemplares ∧
  ip.ip_0594_duplex_beatitudo_et_virtutes_theologicae ∧
  ip.ip_0595_causa_virtutum_natura_assuetudo_et_infusio

/-! ### Question 59 Clauses (`I-II.q59.a1` – `I-II.q59.a5`) -/

def clause_q59_a1 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0591_tripartitio_animae_et_passio_moderata_per_rationem →
    ¬ M.virtusMoralisEstPassio ∧
    M.virtusEstHabitusPrincipiumMotus) ∧
  disputatio_3obj_refuted M "I-II.q59.a1"

def clause_q59_a2 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0591_tripartitio_animae_et_passio_moderata_per_rationem →
    ¬ M.virtusCumPassione .inordinataDeliberata ∧
    M.virtusCumPassione .moderataARatione) ∧
  disputatio_3obj_refuted M "I-II.q59.a2"

def clause_q59_a3 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0591_tripartitio_animae_et_passio_moderata_per_rationem →
    ¬ M.tristitiaCompatibilisCumVirtute .deHisQuaeConveniuntVirtuti ∧
    M.tristitiaCompatibilisCumVirtute .moderataDeMaloRepugnanteVirtuti) ∧
  disputatio_3obj_refuted M "I-II.q59.a3"

def clause_q59_a4 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0591_tripartitio_animae_et_passio_moderata_per_rationem →
    ¬ M.omnisVirtusMoralisCircaPassionem.simpliciter () ∧
    ¬ M.omnisVirtusMoralisCircaPassionem.secundumQuid .utPropriaMateria () ∧
    M.omnisVirtusMoralisCircaPassionem.secundumQuid .utConsequensDelectatioEtTristitia () ∧
    M.iustitiaCircaOperationesNonPassiones) ∧
  M.disputatioEdge ⟨"I-II.q59.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q59.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q59.a4"⟩ .res3 .obj3 .refutedPremise

def clause_q59_a5 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0591_tripartitio_animae_et_passio_moderata_per_rationem →
    ¬ M.virtusSinePassione .circaPassiones ∧
    M.virtusSinePassione .circaOperationes ∧
    M.redundantiaGaudiiAdAppetitumSensitivum) ∧
  disputatio_3obj_refuted M "I-II.q59.a5"

/-! ### Question 60 Clauses (`I-II.q60.a1` – `I-II.q60.a5`) -/

def clause_q60_a1 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0592_specificatio_habituum_per_obiecta_et_rationem →
    ¬ M.tantumUnaVirtusMoralis ∧
    M.virtutesMoralesSpecieDiversae) ∧
  disputatio_3obj_refuted M "I-II.q60.a1"

/-- `I-II.q60.a2` [NON-BIJ]: `3 OBJ, 1 SC, 0 RES [] | DirectResp: OBJ_1, OBJ_2, OBJ_3`. -/
def clause_q60_a2 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0592_specificatio_habituum_per_obiecta_et_rationem →
    M.mediumOperationumVsPassionum .circaOperationes .mediumRei ∧
    M.mediumOperationumVsPassionum .circaPassiones .mediumRationis) ∧
  M.disputatioEdge ⟨"I-II.q60.a2"⟩ .respondeo .obj1 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q60.a2"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q60.a2"⟩ .respondeo .obj3 .directRespondeo

def clause_q60_a3 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0592_specificatio_habituum_per_obiecta_et_rationem →
    ¬ M.unaTantumVirtusCircaOperationes ∧
    M.diversaVirtusSecundumDebitum .religioDeo ∧
    M.diversaVirtusSecundumDebitum .pietasParentibusEtPatriae ∧
    M.diversaVirtusSecundumDebitum .gratiaBenefactoribus ∧
    M.diversaVirtusSecundumDebitum .iustitiaInterAequales) ∧
  disputatio_3obj_refuted M "I-II.q60.a3"

def clause_q60_a4 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0592_specificatio_habituum_per_obiecta_et_rationem →
    ¬ M.unaVirtusCircaOmnesPassiones ∧
    M.unificatioVelDistinctioPassionum .contrariaeEiusdemVirtutis ∧
    M.unificatioVelDistinctioPassionum .concupiscibilesUniusOrdinis ∧
    M.unificatioVelDistinctioPassionum .irascibilesDiversorumOrdinum) ∧
  disputatio_3obj_refuted M "I-II.q60.a4"

def clause_q60_a5 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0592_specificatio_habituum_per_obiecta_et_rationem →
    M.virtutesDistinctaeSecundumObiectaAdRationem ∧
    M.undecimVirtutesMoralesAristotelis) ∧
  M.disputatioEdge ⟨"I-II.q60.a5"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q60.a5"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q60.a5"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q60.a5"⟩ .res4 .obj4 .refutedPremise

/-! ### Question 61 Clauses (`I-II.q61.a1` – `I-II.q61.a5`) -/

def clause_q61_a1 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0593_quattuor_virtutes_cardinales_et_gradus_exemplares →
    M.virtutesMoralesDicunturCardinales ∧
    M.virtusHumanaPerficiensAppetitum) ∧
  disputatio_3obj_refuted M "I-II.q61.a1"

def clause_q61_a2 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0593_quattuor_virtutes_cardinales_et_gradus_exemplares →
    M.quattuorVirtutesCardinales ∧
    M.principalitasCardinalis.simpliciter .prudentia ∧
    ¬ M.principalitasCardinalis.simpliciter .iustitia ∧
    M.principalitasCardinalis.secundumQuid .inSuoGenere .iustitia ∧
    M.principalitasCardinalis.secundumQuid .inSuoGenere .fortitudo ∧
    M.principalitasCardinalis.secundumQuid .inSuoGenere .temperantia) ∧
  M.disputatioEdge ⟨"I-II.q61.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q61.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q61.a2"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q61.a3` [NON-BIJ]: `3 OBJ, 1 SC, 0 RES [] | DirectResp: OBJ_1, OBJ_2, OBJ_3`. -/
def clause_q61_a3 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0593_quattuor_virtutes_cardinales_et_gradus_exemplares →
    M.nullaeAliaePraeferendaeCardinalibus) ∧
  M.disputatioEdge ⟨"I-II.q61.a3"⟩ .respondeo .obj1 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q61.a3"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q61.a3"⟩ .respondeo .obj3 .directRespondeo

/-- `I-II.q61.a4` [NON-BIJ]: `3 OBJ, 1 SC, 2 RES [RES_1->OBJ_1, RES_2->OBJ_3] | DirectResp: OBJ_2`. -/
def clause_q61_a4 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0593_quattuor_virtutes_cardinales_et_gradus_exemplares →
    ¬ M.cardinalesHabitusSpecieDistincti.idemRe .iustitia .temperantia ∧
    M.cardinalesHabitusSpecieDistincti.differensRatione .iustitia .temperantia ∧
    ¬ M.cardinalesHabitusSpecieDistincti.idemRe .fortitudo .temperantia ∧
    M.cardinalesHabitusSpecieDistincti.differensRatione .fortitudo .temperantia) ∧
  M.disputatioEdge ⟨"I-II.q61.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q61.a4"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q61.a4"⟩ .res2 .obj3 .refutedPremise

/-- `I-II.q61.a5` [NON-BIJ]: `4 OBJ, 1 SC, 4 RES` including `RES_3->OBJ_3:CONCEDED_SECUNDUM_QUID`. -/
def clause_q61_a5 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0593_quattuor_virtutes_cardinales_et_gradus_exemplares →
    M.divisioQuadruplexCardinalis .politicae ∧
    M.divisioQuadruplexCardinalis .purgatoriae ∧
    M.divisioQuadruplexCardinalis .purgatiAnimi ∧
    M.divisioQuadruplexCardinalis .exemplares ∧
    M.analogiaCardinalis .analogiaAttributionis ∧
    ¬ M.analogiaCardinalis .univocum) ∧
  M.disputatioEdge ⟨"I-II.q61.a5"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q61.a5"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q61.a5"⟩ .res3 .obj3 .concededSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q61.a5"⟩ .res4 .obj4 .refutedPremise

/-! ### Question 62 Clauses (`I-II.q62.a1` – `I-II.q62.a4`) -/

def clause_q62_a1 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0594_duplex_beatitudo_et_virtutes_theologicae →
    M.duplexBeatitudoNaturalisEtSupernaturalis ∧
    M.virtutesTheologicaeInfusae ∧
    ¬ M.proportioNaturaeTheologicae.simpliciter () ∧
    ¬ M.proportioNaturaeTheologicae.secundumQuid .essentialiterSupraNaturam () ∧
    M.proportioNaturaeTheologicae.secundumQuid .participativeConsorsDivinaeNaturae ()) ∧
  M.disputatioEdge ⟨"I-II.q62.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q62.a1"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q62.a1"⟩ .res3 .obj3 .refutedPremise

def clause_q62_a2 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0594_duplex_beatitudo_et_virtutes_theologicae →
    M.theologicaeDistinctaeSpecieAbHumanis ∧
    M.obiectumTheologicarumIpseDeus) ∧
  disputatio_3obj_refuted M "I-II.q62.a2"

def clause_q62_a3 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0594_duplex_beatitudo_et_virtutes_theologicae →
    M.tresVirtutesTheologicae .fides ∧
    M.tresVirtutesTheologicae .spes ∧
    M.tresVirtutesTheologicae .caritas) ∧
  disputatio_3obj_refuted M "I-II.q62.a3"

/-- `I-II.q62.a4` [NON-BIJ]: `3 OBJ, 1 SC, 2 RES [RES_1->OBJ_2, RES_2->OBJ_3] | DirectResp: OBJ_1`. -/
def clause_q62_a4 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0594_duplex_beatitudo_et_virtutes_theologicae →
    M.ordoTheologicarum .ordoGenerationis ∧
    M.ordoTheologicarum .ordoPerfectionis) ∧
  M.disputatioEdge ⟨"I-II.q62.a4"⟩ .respondeo .obj1 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q62.a4"⟩ .res1 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q62.a4"⟩ .res2 .obj3 .refutedPremise

/-! ### Question 63 Clauses (`I-II.q63.a1` – `I-II.q63.a4`) -/

/-- `I-II.q63.a1` [NON-BIJ]: `3 OBJ, 1 SC, 0 RES [] | DirectResp: OBJ_1, OBJ_2, OBJ_3`. -/
def clause_q63_a1 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0595_causa_virtutum_natura_assuetudo_et_infusio →
    M.virtusANatura .secundumAptitudinemSpecieiEtIndividui ∧
    ¬ M.virtusANatura .secundumPerfectionem ∧
    M.virtusANatura .theologicaTotaliterAbExtrinseco) ∧
  M.disputatioEdge ⟨"I-II.q63.a1"⟩ .respondeo .obj1 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q63.a1"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q63.a1"⟩ .respondeo .obj3 .directRespondeo

/-- `I-II.q63.a2` [NON-BIJ]: `3 OBJ, 1 SC, 2 RES [RES_1->OBJ_2, RES_2->OBJ_3] | DirectResp: OBJ_1`. -/
def clause_q63_a2 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0595_causa_virtutum_natura_assuetudo_et_infusio →
    M.virtusExAssuetudine .ratioHumana ∧
    ¬ M.virtusExAssuetudine .lexDivina) ∧
  M.disputatioEdge ⟨"I-II.q63.a2"⟩ .respondeo .obj1 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q63.a2"⟩ .res1 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q63.a2"⟩ .res2 .obj3 .refutedPremise

def clause_q63_a3 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0595_causa_virtutum_natura_assuetudo_et_infusio →
    M.effectusProportionanturPrincipiis ∧
    M.virtutesMoralesInfusaeNecessariae) ∧
  disputatio_3obj_refuted M "I-II.q63.a3"

def clause_q63_a4 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  (M.ip.ip_0595_causa_virtutum_natura_assuetudo_et_infusio →
    ¬ M.acquisitaEtInfusaEiusdemSpeciei ∧
    M.distinctioSpecificaExRegulaEtFine) ∧
  disputatio_3obj_refuted M "I-II.q63.a4"

/-! ## Master Cluster Body (`RespondeoBody`) -/

/-- Question-level grouping blocks forming `RespondeoBody`. -/
def blockQ59 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  clause_q59_a1 M ∧ clause_q59_a2 M ∧ clause_q59_a3 M ∧ clause_q59_a4 M ∧ clause_q59_a5 M

def blockQ60 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  clause_q60_a1 M ∧ clause_q60_a2 M ∧ clause_q60_a3 M ∧ clause_q60_a4 M ∧ clause_q60_a5 M

def blockQ61 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  clause_q61_a1 M ∧ clause_q61_a2 M ∧ clause_q61_a3 M ∧ clause_q61_a4 M ∧ clause_q61_a5 M

def blockQ62 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  clause_q62_a1 M ∧ clause_q62_a2 M ∧ clause_q62_a3 M ∧ clause_q62_a4 M

def blockQ63 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  clause_q63_a1 M ∧ clause_q63_a2 M ∧ clause_q63_a3 M ∧ clause_q63_a4 M

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 23 articles of
`ST I-II, qq. 59-63` together with explicit `IP-0591..IP-0595` bridge premises and full
bijective and non-bijective *Disputatio* soundness.
Negating any individual thesis or *Disputatio* edge yields a counterfeit-satisfiable mutant
(`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) : Prop :=
  allCoreIP M.ip ∧
  blockQ59 M ∧
  blockQ60 M ∧
  blockQ61 M ∧
  blockQ62 M ∧
  blockQ63 M

/-! ## Question 59: De comparatione virtutis moralis ad passionem (`I-II.q59.a1` – `I-II.q59.a5`) -/

/--
@provenance st_id="I-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Motus", "Ratio"]
@english_summary "Moral virtue cannot be a passion: passion is a sensitive-appetite movement (motus) indifferent in itself to good or evil and moving from appetite to reason, whereas moral virtue is a habitus ordered solely to good and moving from reason to appetite (IP-0591). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q59_a1 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.virtusMoralisEstPassio ∧
    M.virtusEstHabitusPrincipiumMotus ∧
    disputatio_3obj_refuted M "I-II.q59.a1" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.1
  have ⟨hNotPass, hHab⟩ := hCore hIP
  exact ⟨hNotPass, hHab, hDisp⟩

/--
@provenance st_id="I-II.q59.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Imperium", "Motus"]
@english_summary "Moral virtue cannot coexist with deliberate inordinate passion (the Stoic sense), yet coexists with sensitive-appetite passions moderated and ordered by reason (the Peripatetic sense) (IP-0591). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q59_a2 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.virtusCumPassione .inordinataDeliberata ∧
    M.virtusCumPassione .moderataARatione ∧
    disputatio_3obj_refuted M "I-II.q59.a2" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.1
  have ⟨hNoInord, hMod⟩ := hCore hIP
  exact ⟨hNoInord, hMod, hDisp⟩

/--
@provenance st_id="I-II.q59.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Motus"]
@english_summary "Although sorrow over what pertains to virtue is incompatible with moral virtue, moderate sorrow ordered by reason over evils thwarting virtue is compatible with moral virtue and helps avoid evil (IP-0591). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q59_a3 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.tristitiaCompatibilisCumVirtute .deHisQuaeConveniuntVirtuti ∧
    M.tristitiaCompatibilisCumVirtute .moderataDeMaloRepugnanteVirtuti ∧
    disputatio_3obj_refuted M "I-II.q59.a3" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.1
  have ⟨hNoVirt, hModEvil⟩ := hCore hIP
  exact ⟨hNoVirt, hModEvil, hDisp⟩

/--
@provenance st_id="I-II.q59.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Iustitia", "Simpliciter", "SecundumQuid"]
@english_summary "Not all moral virtues are about passions simpliciter or as proper matter (justice directs operations of the will, which is not a subject of passion), though all are accompanied by pleasure or sorrow secundum quid as a consequence (IP-0591). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q59_a4 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.omnisVirtusMoralisCircaPassionem.simpliciter () ∧
    ¬ M.omnisVirtusMoralisCircaPassionem.secundumQuid .utPropriaMateria () ∧
    M.omnisVirtusMoralisCircaPassionem.secundumQuid .utConsequensDelectatioEtTristitia () ∧
    M.iustitiaCircaOperationesNonPassiones ∧
    M.disputatioEdge ⟨"I-II.q59.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q59.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q59.a4"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.2.2.1
  have ⟨hNSimp, hNProp, hCons, hIust⟩ := hCore hIP
  have hDist :=
    distinguo_simpliciter_secundumQuid M.omnisVirtusMoralisCircaPassionem () .utConsequensDelectatioEtTristitia hNSimp hCons
  exact ⟨hDist.1, hNProp, hDist.2, hIust, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q59.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Iustitia", "Imperium", "PerSe"]
@english_summary "Moral virtues about passions cannot exist without sensitive passions (else the sensitive appetite would be idle), whereas virtues about operations such as justice can exist without sensitive passion per se, though perfected justice causes joy overflowing into lower powers (IP-0591). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q59_a5 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.virtusSinePassione .circaPassiones ∧
    M.virtusSinePassione .circaOperationes ∧
    M.redundantiaGaudiiAdAppetitumSensitivum ∧
    disputatio_3obj_refuted M "I-II.q59.a5" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.2
  have ⟨hNPass, hOp, hRed⟩ := hCore hIP
  exact ⟨hNPass, hOp, hRed, hDisp⟩

/-! ## Question 60: De distinctione virtutum moralium ad invicem (`I-II.q60.a1` – `I-II.q60.a5`) -/

/--
@provenance st_id="I-II.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "Ratio", "Imperium"]
@english_summary "There is not only one moral virtue: because appetite receives reason's impression not univocally but by participation, appetible goods diversify specifically according to their diverse relations to reason (IP-0592). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q60_a1 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.tantumUnaVirtusMoralis ∧
    M.virtutesMoralesSpecieDiversae ∧
    disputatio_3obj_refuted M "I-II.q60.a1" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.1
  have ⟨hNotOne, hDiv⟩ := hCore hIP
  exact ⟨hNotOne, hDiv, hDisp⟩

/--
@provenance st_id="I-II.q60.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Iustitia", "MediumRei", "MediumRationis"]
@english_summary "Moral virtues about operations (measured by mediumRei and ratio debiti ad alterum, such as justice) differ specifically from moral virtues about passions (measured by mediumRationis relative to the agent) (IP-0592). Non-bijective Disputatio: 0 RES, all 3 objections answered directly in the Respondeo. [DirectResp:OBJ_1,OBJ_2,OBJ_3]"
-/
theorem thm_I_II_q60_a2 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.mediumOperationumVsPassionum .circaOperationes .mediumRei ∧
    M.mediumOperationumVsPassionum .circaPassiones .mediumRationis ∧
    M.disputatioEdge ⟨"I-II.q60.a2"⟩ .respondeo .obj1 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q60.a2"⟩ .respondeo .obj2 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q60.a2"⟩ .respondeo .obj3 .directRespondeo := by
  have hIP := hB.1.2.1
  have ⟨hCore, hD1, hD2, hD3⟩ := hB.2.2.1.2.1
  have ⟨hOp, hPass⟩ := hCore hIP
  exact ⟨hOp, hPass, hD1, hD2, hD3⟩

/--
@provenance st_id="I-II.q60.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Iustitia", "Ratio"]
@english_summary "There is not only one moral virtue about operations: although all share a general character of justice, diverse kinds of debt (to God, parents/country, benefactors, equals) specify distinct virtues such as religion, piety, gratitude, and special justice (IP-0592). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q60_a3 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.unaTantumVirtusCircaOperationes ∧
    M.diversaVirtusSecundumDebitum .religioDeo ∧
    M.diversaVirtusSecundumDebitum .pietasParentibusEtPatriae ∧
    M.diversaVirtusSecundumDebitum .gratiaBenefactoribus ∧
    M.diversaVirtusSecundumDebitum .iustitiaInterAequales ∧
    disputatio_3obj_refuted M "I-II.q60.a3" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.1
  have ⟨hNotOne, hRel, hPiet, hGrat, hIust⟩ := hCore hIP
  exact ⟨hNotOne, hRel, hPiet, hGrat, hIust, hDisp⟩

/--
@provenance st_id="I-II.q60.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Motus"]
@english_summary "There is not a single virtue about all passions (concupiscible and irascible differ), yet contrary passions and ordered concupiscible passions share one virtue while irascible passions of distinct orders require distinct virtues (IP-0592). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q60_a4 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.unaVirtusCircaOmnesPassiones ∧
    M.unificatioVelDistinctioPassionum .contrariaeEiusdemVirtutis ∧
    M.unificatioVelDistinctioPassionum .concupiscibilesUniusOrdinis ∧
    M.unificatioVelDistinctioPassionum .irascibilesDiversorumOrdinum ∧
    disputatio_3obj_refuted M "I-II.q60.a4" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.1
  have ⟨hNotOne, hContr, hConc, hIrasc⟩ := hCore hIP
  exact ⟨hNotOne, hContr, hConc, hIrasc, hDisp⟩

/--
@provenance st_id="I-II.q60.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Iustitia"]
@english_summary "Moral virtues about passions differ specifically according to the objects of the passions insofar as those objects stand in diverse relations to reason, yielding Aristotle's ten passion-virtues plus justice (eleven in all) (IP-0592). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q60_a5 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.virtutesDistinctaeSecundumObiectaAdRationem ∧
    M.undecimVirtutesMoralesAristotelis ∧
    M.disputatioEdge ⟨"I-II.q60.a5"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q60.a5"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q60.a5"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q60.a5"⟩ .res4 .obj4 .refutedPremise := by
  have hIP := hB.1.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.2.1.2.2.2.2
  have ⟨hDist, hUnd⟩ := hCore hIP
  exact ⟨hDist, hUnd, hR1, hR2, hR3, hR4⟩

/-! ## Question 61: De virtutibus cardinalibus (`I-II.q61.a1` – `I-II.q61.a5`) -/

/--
@provenance st_id="I-II.q61.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Simpliciter", "Ratio"]
@english_summary "Because human virtue simpliciter implies rectitude of appetite (causing both the faculty and good use), moral virtues together with prudence are fittingly called cardinal or principal virtues (IP-0593). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q61_a1 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.virtutesMoralesDicunturCardinales ∧
    M.virtusHumanaPerficiensAppetitum ∧
    disputatio_3obj_refuted M "I-II.q61.a1" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.1
  have ⟨hCard, hPerf⟩ := hCore hIP
  exact ⟨hCard, hPerf, hDisp⟩

/--
@provenance st_id="I-II.q61.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "Iustitia", "Simpliciter", "SecundumQuid"]
@english_summary "Both by formal principle and by fourfold subject (ratio, voluntas, concupiscibilis, irascibilis) there are four cardinal virtues: prudence (principal simpliciter), justice, fortitude, and temperance (each principal secundum quid in its genus) (IP-0593). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q61_a2 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.quattuorVirtutesCardinales ∧
    M.principalitasCardinalis.simpliciter .prudentia ∧
    ¬ M.principalitasCardinalis.simpliciter .iustitia ∧
    M.principalitasCardinalis.secundumQuid .inSuoGenere .iustitia ∧
    M.principalitasCardinalis.secundumQuid .inSuoGenere .fortitudo ∧
    M.principalitasCardinalis.secundumQuid .inSuoGenere .temperantia ∧
    M.disputatioEdge ⟨"I-II.q61.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q61.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q61.a2"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.1.2.1
  have ⟨hQuat, hPru, hNIust, hIust, hFort, hTemp⟩ := hCore hIP
  have hDist :=
    distinguo_simpliciter_secundumQuid M.principalitasCardinalis .iustitia .inSuoGenere hNIust hIust
  exact ⟨hQuat, hPru, hDist.1, hDist.2, hFort, hTemp, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q61.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Imperium", "Iustitia"]
@english_summary "No other virtues should be reckoned principal rather than prudence, justice, fortitude, and temperance, whether taken as general formal conditions or as special virtues denominated from their foremost matter (IP-0593). Non-bijective Disputatio: 0 RES, all 3 objections answered directly in the Respondeo. [DirectResp:OBJ_1,OBJ_2,OBJ_3]"
-/
theorem thm_I_II_q61_a3 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.nullaeAliaePraeferendaeCardinalibus ∧
    M.disputatioEdge ⟨"I-II.q61.a3"⟩ .respondeo .obj1 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q61.a3"⟩ .respondeo .obj2 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q61.a3"⟩ .respondeo .obj3 .directRespondeo := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hD1, hD2, hD3⟩ := hB.2.2.2.1.2.2.1
  exact ⟨hCore hIP, hD1, hD2, hD3⟩

/--
@provenance st_id="I-II.q61.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "Iustitia"]
@english_summary "Properly taken as determined to special determinate matters, the four cardinal virtues are really distinct habits differentiated by their objects rather than mere general conditions of one habit (IP-0593). Non-bijective Disputatio: 2 RES refute OBJ_1 and OBJ_3 while OBJ_2 is answered directly in the Respondeo. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_3:REFUTED_PREMISE; DirectResp:OBJ_2]"
-/
theorem thm_I_II_q61_a4 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.cardinalesHabitusSpecieDistincti.idemRe .iustitia .temperantia ∧
    M.cardinalesHabitusSpecieDistincti.differensRatione .iustitia .temperantia ∧
    ¬ M.cardinalesHabitusSpecieDistincti.idemRe .fortitudo .temperantia ∧
    M.cardinalesHabitusSpecieDistincti.differensRatione .fortitudo .temperantia ∧
    M.disputatioEdge ⟨"I-II.q61.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q61.a4"⟩ .respondeo .obj2 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q61.a4"⟩ .res2 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hD2, hR2⟩ := hB.2.2.2.1.2.2.2.1
  have ⟨hNI, hDI, hNF, hDF⟩ := hCore hIP
  exact ⟨hNI, hDI, hNF, hDF, hR1, hD2, hR2⟩

/--
@provenance st_id="I-II.q61.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Natura", "Beatitudo", "SecundumQuid"]
@english_summary "The cardinal virtues are fittingly divided analogically into social (politicae), perfecting (purgatoriae), perfect (purgati animi), and divine exemplar virtues (exemplares) (IP-0593). Non-bijective Disputatio: 4 OBJ and 4 RES with RES_3->OBJ_3 conceded secundum quid. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:CONCEDED_SECUNDUM_QUID; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q61_a5 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.divisioQuadruplexCardinalis .politicae ∧
    M.divisioQuadruplexCardinalis .purgatoriae ∧
    M.divisioQuadruplexCardinalis .purgatiAnimi ∧
    M.divisioQuadruplexCardinalis .exemplares ∧
    M.analogiaCardinalis .analogiaAttributionis ∧
    ¬ M.analogiaCardinalis .univocum ∧
    M.disputatioEdge ⟨"I-II.q61.a5"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q61.a5"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q61.a5"⟩ .res3 .obj3 .concededSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q61.a5"⟩ .res4 .obj4 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.2.2.1.2.2.2.2
  have ⟨hPol, hPurg, hPurgi, hEx, hAna, hNUniv⟩ := hCore hIP
  exact ⟨hPol, hPurg, hPurgi, hEx, hAna, hNUniv, hR1, hR2, hR3, hR4⟩

/-! ## Question 62: De virtutibus theologicis (`I-II.q62.a1` – `I-II.q62.a4`) -/

/--
@provenance st_id="I-II.q62.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Beatitudo", "Natura", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Because man's beatitude is twofold (connatural vs. supernatural participation in the divine nature), God infuses theological virtues surpassing human nature essentially yet proportionate participatively to direct man to God (IP-0594). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q62_a1 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.duplexBeatitudoNaturalisEtSupernaturalis ∧
    M.virtutesTheologicaeInfusae ∧
    ¬ M.proportioNaturaeTheologicae.simpliciter () ∧
    ¬ M.proportioNaturaeTheologicae.secundumQuid .essentialiterSupraNaturam () ∧
    M.proportioNaturaeTheologicae.secundumQuid .participativeConsorsDivinaeNaturae () ∧
    M.disputatioEdge ⟨"I-II.q62.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q62.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q62.a1"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.1.1
  have ⟨hDup, hInf, hNSimp, hNEss, hPart⟩ := hCore hIP
  have hDist :=
    distinguo_simpliciter_secundumQuid M.proportioNaturaeTheologicae () .participativeConsorsDivinaeNaturae hNSimp hPart
  exact ⟨hDup, hInf, hDist.1, hNEss, hDist.2, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q62.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "Ratio"]
@english_summary "Theological virtues are specifically distinct from intellectual and moral virtues because their formal object is God Himself as surpassing human reason, whereas intellectual and moral virtues regard objects comprehensible to human reason (IP-0594). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q62_a2 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.theologicaeDistinctaeSpecieAbHumanis ∧
    M.obiectumTheologicarumIpseDeus ∧
    disputatio_3obj_refuted M "I-II.q62.a2" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1.2.1
  have ⟨hDist, hDeus⟩ := hCore hIP
  exact ⟨hDist, hDeus, hDisp⟩

/--
@provenance st_id="I-II.q62.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Beatitudo", "Possibile", "Ratio"]
@english_summary "Faith, hope, and charity are fittingly reckoned as the three theological virtues: faith supplies supernatural principles to the intellect, while hope (intention toward the attainable end) and charity (spiritual union) direct the will (IP-0594). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q62_a3 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.tresVirtutesTheologicae .fides ∧
    M.tresVirtutesTheologicae .spes ∧
    M.tresVirtutesTheologicae .caritas ∧
    disputatio_3obj_refuted M "I-II.q62.a3" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1.2.2.1
  have ⟨hF, hS, hC⟩ := hCore hIP
  exact ⟨hF, hS, hC, hDisp⟩

/--
@provenance st_id="I-II.q62.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "SecundumSe"]
@english_summary "In the order of generation (as to acts, though the habits are infused simultaneously), faith precedes hope and hope charity; in the order of perfection, charity precedes faith and hope as their form and root (IP-0594). Non-bijective Disputatio: 2 RES refute OBJ_2 and OBJ_3 while OBJ_1 is answered directly in the Respondeo. [RES_1->OBJ_2:REFUTED_PREMISE; RES_2->OBJ_3:REFUTED_PREMISE; DirectResp:OBJ_1]"
-/
theorem thm_I_II_q62_a4 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.ordoTheologicarum .ordoGenerationis ∧
    M.ordoTheologicarum .ordoPerfectionis ∧
    M.disputatioEdge ⟨"I-II.q62.a4"⟩ .respondeo .obj1 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q62.a4"⟩ .res1 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q62.a4"⟩ .res2 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hD1, hR1, hR2⟩ := hB.2.2.2.2.1.2.2.2
  have ⟨hGen, hPerf⟩ := hCore hIP
  exact ⟨hGen, hPerf, hD1, hR1, hR2⟩

/-! ## Question 63: De causa virtutum (`I-II.q63.a1` – `I-II.q63.a4`) -/

/--
@provenance st_id="I-II.q63.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Virtus", "Ratio"]
@english_summary "Intellectual and moral virtues are in us by nature inchoatively according to aptitude (in rational principles and individual bodily disposition), not in perfection, whereas theological virtues are wholly from without (IP-0595). Non-bijective Disputatio: 0 RES, all 3 objections answered directly in the Respondeo. [DirectResp:OBJ_1,OBJ_2,OBJ_3]"
-/
theorem thm_I_II_q63_a1 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.virtusANatura .secundumAptitudinemSpecieiEtIndividui ∧
    ¬ M.virtusANatura .secundumPerfectionem ∧
    M.virtusANatura .theologicaTotaliterAbExtrinseco ∧
    M.disputatioEdge ⟨"I-II.q63.a1"⟩ .respondeo .obj1 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q63.a1"⟩ .respondeo .obj2 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q63.a1"⟩ .respondeo .obj3 .directRespondeo := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hD1, hD2, hD3⟩ := hB.2.2.2.2.2.1
  have ⟨hApt, hNPerf, hTheo⟩ := hCore hIP
  exact ⟨hApt, hNPerf, hTheo, hD1, hD2, hD3⟩

/--
@provenance st_id="I-II.q63.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Ratio", "LexDivina", "Habitus"]
@english_summary "Human virtue directed to good measured by human reason can be caused by habituation of human acts, whereas virtue directing man to good measured by the Divine Law cannot be caused by human acts but by God alone (IP-0595). Non-bijective Disputatio: 2 RES refute OBJ_2 and OBJ_3 while OBJ_1 is answered directly in the Respondeo. [RES_1->OBJ_2:REFUTED_PREMISE; RES_2->OBJ_3:REFUTED_PREMISE; DirectResp:OBJ_1]"
-/
theorem thm_I_II_q63_a2 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.virtusExAssuetudine .ratioHumana ∧
    ¬ M.virtusExAssuetudine .lexDivina ∧
    M.disputatioEdge ⟨"I-II.q63.a2"⟩ .respondeo .obj1 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q63.a2"⟩ .res1 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q63.a2"⟩ .res2 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hD1, hR1, hR2⟩ := hB.2.2.2.2.2.2.1
  have ⟨hHum, hNDiv⟩ := hCore hIP
  exact ⟨hHum, hNDiv, hD1, hR1, hR2⟩

/--
@provenance st_id="I-II.q63.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Gratia"]
@english_summary "Because effects must be proportionate to their causes and principles, God infuses moral and intellectual virtues proportionate to the theological virtues so that the soul is perfected regarding created things in order to God (IP-0595). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q63_a3 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    M.effectusProportionanturPrincipiis ∧
    M.virtutesMoralesInfusaeNecessariae ∧
    disputatio_3obj_refuted M "I-II.q63.a3" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.1
  have ⟨hProp, hInf⟩ := hCore hIP
  exact ⟨hProp, hInf, hDisp⟩

/--
@provenance st_id="I-II.q63.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Ratio", "LexDivina"]
@english_summary "Acquired moral virtue and infused moral virtue are not of the same species: they differ both in the formal rule of their object (human reason vs. Divine Law) and in the end to which they order man (human affairs vs. fellowship with the saints) (IP-0595). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q63_a4 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    ¬ M.acquisitaEtInfusaEiusdemSpeciei ∧
    M.distinctioSpecificaExRegulaEtFine ∧
    disputatio_3obj_refuted M "I-II.q63.a4" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2
  have ⟨hNSpec, hDist⟩ := hCore hIP
  exact ⟨hNSpec, hDist, hDisp⟩

/-! ## Landmark Non-Bijective Disputatio & Cluster Certificates -/

/-- Structural non-surjectivity witnesses for the finite-index non-bijective *Disputatio* maps. -/
theorem disputatio_finite_non_bijective :
    (∀ o : Obj3, ¬ ∃ r : Res0, disputatioTarget_Res0 r = o) ∧
    (¬ ∃ r : Res2, disputatioTarget_q61_a4 r = .obj2) ∧
    (¬ ∃ r : Res2, disputatioTarget_q62_a4_q63_a2 r = .obj1) ∧
    (disputatioTarget_q61_a5 .res3 = .obj3) := by
  refine ⟨?_, ?_, ?_, rfl⟩
  · intro _ ⟨r, _⟩
    exact nomatch r
  · rintro ⟨r, hr⟩
    cases r <;> cases hr
  · rintro ⟨r, hr⟩
    cases r <;> cases hr

/--
Landmark certificate bundling all seven non-bijective *Disputatio* resolutions in
`I_II_Q59_Q63_DeHabitibusEtVirtutibus`: `I-II.q60.a2` (`DirectResp:OBJ_1,OBJ_2,OBJ_3`),
`I-II.q61.a3` (`DirectResp:OBJ_1,OBJ_2,OBJ_3`), `I-II.q61.a4` (`DirectResp:OBJ_2`),
`I-II.q61.a5` (`4 OBJ / 4 RES`, `RES_3->OBJ_3:CONCEDED_SECUNDUM_QUID`),
`I-II.q62.a4` (`DirectResp:OBJ_1`), `I-II.q63.a1` (`DirectResp:OBJ_1,OBJ_2,OBJ_3`),
and `I-II.q63.a2` (`DirectResp:OBJ_1`).
-/
theorem disputatio_non_bijective_all_7 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    (M.disputatioEdge ⟨"I-II.q60.a2"⟩ .respondeo .obj1 .directRespondeo ∧
      M.disputatioEdge ⟨"I-II.q60.a2"⟩ .respondeo .obj2 .directRespondeo ∧
      M.disputatioEdge ⟨"I-II.q60.a2"⟩ .respondeo .obj3 .directRespondeo) ∧
    (M.disputatioEdge ⟨"I-II.q61.a3"⟩ .respondeo .obj1 .directRespondeo ∧
      M.disputatioEdge ⟨"I-II.q61.a3"⟩ .respondeo .obj2 .directRespondeo ∧
      M.disputatioEdge ⟨"I-II.q61.a3"⟩ .respondeo .obj3 .directRespondeo) ∧
    (M.disputatioEdge ⟨"I-II.q61.a4"⟩ .res1 .obj1 .refutedPremise ∧
      M.disputatioEdge ⟨"I-II.q61.a4"⟩ .respondeo .obj2 .directRespondeo ∧
      M.disputatioEdge ⟨"I-II.q61.a4"⟩ .res2 .obj3 .refutedPremise) ∧
    (M.disputatioEdge ⟨"I-II.q61.a5"⟩ .res3 .obj3 .concededSecundumQuid ∧
      M.disputatioEdge ⟨"I-II.q61.a5"⟩ .res4 .obj4 .refutedPremise) ∧
    (M.disputatioEdge ⟨"I-II.q62.a4"⟩ .respondeo .obj1 .directRespondeo ∧
      M.disputatioEdge ⟨"I-II.q62.a4"⟩ .res1 .obj2 .refutedPremise ∧
      M.disputatioEdge ⟨"I-II.q62.a4"⟩ .res2 .obj3 .refutedPremise) ∧
    (M.disputatioEdge ⟨"I-II.q63.a1"⟩ .respondeo .obj1 .directRespondeo ∧
      M.disputatioEdge ⟨"I-II.q63.a1"⟩ .respondeo .obj2 .directRespondeo ∧
      M.disputatioEdge ⟨"I-II.q63.a1"⟩ .respondeo .obj3 .directRespondeo) ∧
    (M.disputatioEdge ⟨"I-II.q63.a2"⟩ .respondeo .obj1 .directRespondeo ∧
      M.disputatioEdge ⟨"I-II.q63.a2"⟩ .res1 .obj2 .refutedPremise ∧
      M.disputatioEdge ⟨"I-II.q63.a2"⟩ .res2 .obj3 .refutedPremise) := by
  have h60_2 := thm_I_II_q60_a2 M hB
  have h61_3 := thm_I_II_q61_a3 M hB
  have h61_4 := thm_I_II_q61_a4 M hB
  have h61_5 := thm_I_II_q61_a5 M hB
  have h62_4 := thm_I_II_q62_a4 M hB
  have h63_1 := thm_I_II_q63_a1 M hB
  have h63_2 := thm_I_II_q63_a2 M hB
  exact ⟨⟨h60_2.2.2.1, h60_2.2.2.2.1, h60_2.2.2.2.2⟩,
         ⟨h61_3.2.1, h61_3.2.2.1, h61_3.2.2.2⟩,
         ⟨h61_4.2.2.2.2.1, h61_4.2.2.2.2.2.1, h61_4.2.2.2.2.2.2⟩,
         ⟨h61_5.2.2.2.2.2.2.2.2.1, h61_5.2.2.2.2.2.2.2.2.2⟩,
         ⟨h62_4.2.2.1, h62_4.2.2.2.1, h62_4.2.2.2.2⟩,
         ⟨h63_1.2.2.2.1, h63_1.2.2.2.2.1, h63_1.2.2.2.2.2⟩,
         ⟨h63_2.2.2.1, h63_2.2.2.2.1, h63_2.2.2.2.2⟩⟩

/-- Aggregate certificate tying all 23 article theorems of `I_II_Q59_Q63_DeHabitibusEtVirtutibus` together. -/
theorem thm_cluster_all_23 (M : I_II_Q59_Q63_DeHabitibusEtVirtutibusState) (hB : RespondeoBody M) :
    (¬ M.virtusMoralisEstPassio ∧ M.virtusEstHabitusPrincipiumMotus) ∧
    (¬ M.virtusCumPassione .inordinataDeliberata ∧ M.virtusCumPassione .moderataARatione) ∧
    M.tristitiaCompatibilisCumVirtute .moderataDeMaloRepugnanteVirtuti ∧
    (¬ M.omnisVirtusMoralisCircaPassionem.simpliciter () ∧ M.iustitiaCircaOperationesNonPassiones) ∧
    (¬ M.virtusSinePassione .circaPassiones ∧ M.virtusSinePassione .circaOperationes) ∧
    (¬ M.tantumUnaVirtusMoralis ∧ M.virtutesMoralesSpecieDiversae) ∧
    (M.mediumOperationumVsPassionum .circaOperationes .mediumRei ∧
      M.mediumOperationumVsPassionum .circaPassiones .mediumRationis) ∧
    ¬ M.unaTantumVirtusCircaOperationes ∧
    ¬ M.unaVirtusCircaOmnesPassiones ∧
    M.undecimVirtutesMoralesAristotelis ∧
    M.virtutesMoralesDicunturCardinales ∧
    (M.quattuorVirtutesCardinales ∧ M.principalitasCardinalis.simpliciter .prudentia) ∧
    M.nullaeAliaePraeferendaeCardinalibus ∧
    ¬ M.cardinalesHabitusSpecieDistincti.idemRe .iustitia .temperantia ∧
    M.divisioQuadruplexCardinalis .exemplares ∧
    (M.duplexBeatitudoNaturalisEtSupernaturalis ∧ M.virtutesTheologicaeInfusae) ∧
    M.theologicaeDistinctaeSpecieAbHumanis ∧
    (M.tresVirtutesTheologicae .fides ∧ M.tresVirtutesTheologicae .spes ∧ M.tresVirtutesTheologicae .caritas) ∧
    (M.ordoTheologicarum .ordoGenerationis ∧ M.ordoTheologicarum .ordoPerfectionis) ∧
    (M.virtusANatura .secundumAptitudinemSpecieiEtIndividui ∧ ¬ M.virtusANatura .secundumPerfectionem) ∧
    (M.virtusExAssuetudine .ratioHumana ∧ ¬ M.virtusExAssuetudine .lexDivina) ∧
    M.virtutesMoralesInfusaeNecessariae ∧
    ¬ M.acquisitaEtInfusaEiusdemSpeciei := by
  exact ⟨⟨(thm_I_II_q59_a1 M hB).1, (thm_I_II_q59_a1 M hB).2.1⟩,
         ⟨(thm_I_II_q59_a2 M hB).1, (thm_I_II_q59_a2 M hB).2.1⟩,
         (thm_I_II_q59_a3 M hB).2.1,
         ⟨(thm_I_II_q59_a4 M hB).1, (thm_I_II_q59_a4 M hB).2.2.2.1⟩,
         ⟨(thm_I_II_q59_a5 M hB).1, (thm_I_II_q59_a5 M hB).2.1⟩,
         ⟨(thm_I_II_q60_a1 M hB).1, (thm_I_II_q60_a1 M hB).2.1⟩,
         ⟨(thm_I_II_q60_a2 M hB).1, (thm_I_II_q60_a2 M hB).2.1⟩,
         (thm_I_II_q60_a3 M hB).1,
         (thm_I_II_q60_a4 M hB).1,
         (thm_I_II_q60_a5 M hB).2.1,
         (thm_I_II_q61_a1 M hB).1,
         ⟨(thm_I_II_q61_a2 M hB).1, (thm_I_II_q61_a2 M hB).2.1⟩,
         (thm_I_II_q61_a3 M hB).1,
         (thm_I_II_q61_a4 M hB).1,
         (thm_I_II_q61_a5 M hB).2.2.2.1,
         ⟨(thm_I_II_q62_a1 M hB).1, (thm_I_II_q62_a1 M hB).2.1⟩,
         (thm_I_II_q62_a2 M hB).1,
         ⟨(thm_I_II_q62_a3 M hB).1, (thm_I_II_q62_a3 M hB).2.1, (thm_I_II_q62_a3 M hB).2.2.1⟩,
         ⟨(thm_I_II_q62_a4 M hB).1, (thm_I_II_q62_a4 M hB).2.1⟩,
         ⟨(thm_I_II_q63_a1 M hB).1, (thm_I_II_q63_a1 M hB).2.1⟩,
         ⟨(thm_I_II_q63_a2 M hB).1, (thm_I_II_q63_a2 M hB).2.1⟩,
         (thm_I_II_q63_a3 M hB).2.1,
         (thm_I_II_q63_a4 M hB).1⟩

end FormalSumma.Adjudicated.I_II_Q59_Q63_DeHabitibusEtVirtutibus
