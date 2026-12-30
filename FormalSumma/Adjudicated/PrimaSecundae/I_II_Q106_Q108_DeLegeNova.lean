import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Sacraments
import FormalSumma.ImplicitPremises.I_II_Q106_Q108_DeLegeNova

/-!
@provenance st_id="I-II.q106.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Virtus", "Lex", "LexNova", "Gratia", "Ratio", "Motus", "LexVetus", "BonumCommune", "SecundumSe", "Determinatio", "Intentio", "Simpliciter", "SecundumQuid", "Possibile", "Beatitudo", "Consilium", "Conveniens", "PerSe", "PerAccidens", "ActusHumanus", "CausaPrincipalis", "CausaInstrumentalis"]
@english_summary "Adjudicated formalization of Summa Theologiae Prima Secundae, Questions 106-108 (I_II_Q106_Q108_DeLegeNova, 12 articles): De lege evangelica quae dicitur lex nova (q. 106), De comparatione legis novae ad veterem (q. 107), and De his quae continentur in lege nova (q. 108). Imports Kernel interfaces and ImplicitPremisesI_II_Q106_Q108_DeLegeNova (IP-1061..IP-1065), explicitly models the non-bijective Disputatio article I-II.q108.a4, and exposes open Prop fields for Ω₀ instantiation and counterfactual mutant verification."
-/

namespace FormalSumma.Adjudicated.I_II_Q106_Q108_DeLegeNova

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q106_Q108_DeLegeNova

/-! ## Adjudicated Cluster Vocabulary -/

/-- Twofold element of the New Law: interior infused grace vs. written Gospel letter (`ST I-II, q. 106, aa. 1-2`). -/
inductive FormaLegisNovae where
  | lexInditaGratiaSpiritusSancti
  | lexScriptaLitteraEvangelii
  deriving DecidableEq, Repr

/-- Respectus qualifying the secondary role of the written Gospel text and sacraments (`ST I-II, q. 106, aa. 1-2`). -/
inductive RespectusLegisScriptae where
  | dispositivePerInstructionemEtSacramenta
  deriving DecidableEq, Repr

/-- Historical moment proposed for the promulgation of the New Law (`ST I-II, q. 106, a. 3`). -/
inductive TempusDationisLegisNovae where
  | aPrincipioMundi
  | inPlenitudineTemporisPostVeterem
  deriving DecidableEq, Repr

/-- Two ways the state of the world can vary relative to the New Law (`ST I-II, q. 106, a. 4`). -/
inductive ModiMutabilitatisStatus where
  | successioAliaLexInVia
  | diversitasParticipationisGratiae
  deriving DecidableEq, Repr

/-- Comparison modes between the New Law and the Old Law (`ST I-II, q. 107, a. 1`). -/
inductive ComparatioLegisNovaeEtVeteris where
  | aliaLexSecundumSpeciemEtFinemProximum
  | eademLexOmnino
  deriving DecidableEq, Repr

/-- Respectus under which the Old and New Laws share unity (`ST I-II, q. 107, a. 1`). -/
inductive RespectusUnitatisLegum where
  | secundumOrdinemAdUnumFinemUltimum
  deriving DecidableEq, Repr

/-- Tripartite division of precepts of the Old Law fulfilled in Christ (`ST I-II, q. 107, a. 2`). -/
inductive GenusPraeceptiVeteris where
  | praeceptumMorale
  | praeceptumCaeremoniale
  | praeceptumIudiciale
  deriving DecidableEq, Repr

/-- Modes of containment: actual local containment vs. virtual seminal containment (`ST I-II, q. 107, a. 3`). -/
inductive ModusContinentiae where
  | inActu
  | inVirtuteUtSemenArborem
  deriving DecidableEq, Repr

/-- Aspects of difficulty in works of virtue comparing the New and Old Laws (`ST I-II, q. 107, a. 4`). -/
inductive RespectusDifficultatis where
  | exParteOperumExteriorum
  | exParteActuumInteriorumSineGratia
  | exParteActuumInteriorumCumGratia
  deriving DecidableEq, Repr

/-- Classes of external acts evaluated for prescription or prohibition in the New Law (`ST I-II, q. 108, aa. 1-2`). -/
inductive GenusOperisExterioris where
  | sacramentaEtPraeceptaMoraliaNecessaria
  | caeremoniaeIndifferentesContingentes
  deriving DecidableEq, Repr

/-- Dimensions of interior moral formation in the Sermon on the Mount (`ST I-II, q. 108, a. 3`). -/
inductive AspectusFormationisInterioris where
  | ordinatioMotuumAdDeumEtProximum
  | rectitudoIntentionisAdBeatitudinem
  | remotioHypocrisisEtSollicitudoSaeculi
  deriving DecidableEq, Repr

/-- The three evangelical counsels countering threefold concupiscence (`ST I-II, q. 108, a. 4`). -/
inductive GenusConsiliiEvangelici where
  | paupertas
  | castitas
  | oboedientia
  deriving DecidableEq, Repr

/-- Structural loci within an article's Scholastic *Disputatio* (supporting up to 6 objections/replies). -/
inductive LocusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  | obj6
  | sc1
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
  deriving DecidableEq, Repr

/-! ## Canonical Adjudicated State -/

/--
Open, universe-free carrier state for cluster `I_II_Q106_Q108_DeLegeNova` (`ST I-II, qq. 106-108`).
Every doctrinal thesis is exposed as an independent `Prop` field (or Kernel `Prop`-valued
structure/predicate) alongside `ip : ImplicitPremisesI_II_Q106_Q108_DeLegeNova`, enabling faithful
instantiation over `Ω₀` and single-field counterfactual mutant verification.
-/
structure I_II_Q106_Q108_DeLegeNovaState where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-1061`..`IP-1065`). -/
  ip : FormalSumma.ImplicitPremises.I_II_Q106_Q108_DeLegeNova.ImplicitPremisesI_II_Q106_Q108_DeLegeNova
  /-- Kernel four-condition `Lex` structure for `LexNova`. -/
  lexNova : Lex Unit
  /-- Kernel four-condition `Lex` structure for `LexVetus`. -/
  lexVetus : Lex Unit
  /-- Three-tier Thomistic modality separating absolute necessity, suppositional necessity, fittingness, and possibility. -/
  ordoModalis : OrdoModalis
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Q106 a.1: Whether the New Law is a written law
  denominatioAPotissimo : Prop
  lexNovaEstIndita : QualifiedPred FormaLegisNovae RespectusLegisScriptae
  -- Q106 a.2: Whether the New Law justifies
  gratiaEstPrincipaleElementumLegisNovae : Prop
  iustificatEffective : QualifiedPred FormaLegisNovae RespectusLegisScriptae
  -- Q106 a.3: Whether the New Law should have been given from the beginning of the world
  tempusDationis : TempusDationisLegisNovae → Prop
  imperfectumPraeceditPerfectumInEodemSubiecto : Prop
  homoDebuitCognoscerePropriamInsufficientiam : Prop
  -- Q106 a.4: Whether the New Law will last till the end of the world
  lexNovaDuratUsqueAdFinemMundi : Prop
  mutabilitasStatusMundi : ModiMutabilitatisStatus → Prop
  ordinatioDirectaAdFinemUltimum : Prop
  -- Q107 a.1: Whether the New Law is distinct from the Old Law
  distinctioLegis : QualifiedPred ComparatioLegisNovaeEtVeteris RespectusUnitatisLegum
  distinctioRationeEtRe : DistinctioReEtRatione ComparatioLegisNovaeEtVeteris
  lexVetusOrdinatPerTimoremAdSensibilia : Prop
  lexNovaOrdinatPerCaritatemAdIntelligibilia : Prop
  -- Q107 a.2: Whether the New Law fulfils the Old
  lexNovaImpletVeterem : GenusPraeceptiVeteris → Prop
  caeremoniaeVeteresCessantPostImpletionem : Prop
  -- Q107 a.3: Whether the New Law is contained in the Old
  contineturInVeteri : QualifiedPred Unit ModusContinentiae
  promissioEtFiguraInVeteri : Prop
  -- Q107 a.4: Whether the New Law is more burdensome than the Old
  lexNovaGraviorSimpliciter : Prop
  difficultasLegisNovae : RespectusDifficultatis → Prop
  gratiaEtCaritasRedduntLegemSuavem : Prop
  -- Q108 a.1: Whether the New Law ought to prescribe or prohibit external acts
  debetPraecipereVelProhibereExterius : GenusOperisExterioris → Prop
  homoPerSensibiliaManuduciturAdSpiritualia : Prop
  -- Q108 a.2: Whether the New Law made sufficient ordinations about external acts
  sufficientiaOrdinationisExterioris : Prop
  lexNovaEstLexLibertatis : Prop
  particulariaExternaRelinquunturDeterminationiHumanae : Prop
  -- Q108 a.3: Whether the New Law directed man sufficiently as regards interior actions
  sufficientiaInstitutionisInteriorisInSermoneDomini : AspectusFormationisInterioris → Prop
  lexNovaCohibetMotusInterioresAnimi : Prop
  -- Q108 a.4: Whether certain definite counsels are fittingly proposed in the New Law
  praeceptumImportatNecessitatemFinis : Prop
  consiliumEstLiberumEtExpeditiusAdPerfectionem : GenusConsiliiEvangelici → Prop

/-! ## Shared Disputatio Pattern Helpers -/

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q106_Q108_DeLegeNovaState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-- Standard 4-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_4obj_refuted (M : I_II_Q106_Q108_DeLegeNovaState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res4 .obj4 .refutedPremise

/-! ## Article-Level Clauses Composing `RespondeoBody` -/

/-- `I-II.q106.a1` core doctrinal clause: `LexNova` is primarily an interior indwelling law (*lex indita*) of grace and secondarily written (`IP-1061`). -/
def clause_q106_a1 (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  (M.ip.ip_1061_denominatio_a_potissimo_et_causalitas_gratiae →
    estLexVera M.lexNova ∧
    M.denominatioAPotissimo ∧
    M.lexNovaEstIndita.simpliciter .lexInditaGratiaSpiritusSancti ∧
    ¬ M.lexNovaEstIndita.simpliciter .lexScriptaLitteraEvangelii ∧
    M.lexNovaEstIndita.secundumQuid .dispositivePerInstructionemEtSacramenta .lexScriptaLitteraEvangelii) ∧
  M.disputatioEdge ⟨"I-II.q106.a1"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q106.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q106.a1"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q106.a2` core doctrinal clause: `LexNova` justifies principally through the grace of the Holy Spirit (`IP-1061`). -/
def clause_q106_a2 (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  (M.ip.ip_1061_denominatio_a_potissimo_et_causalitas_gratiae →
    M.gratiaEstPrincipaleElementumLegisNovae ∧
    M.iustificatEffective.simpliciter .lexInditaGratiaSpiritusSancti ∧
    ¬ M.iustificatEffective.simpliciter .lexScriptaLitteraEvangelii ∧
    M.iustificatEffective.secundumQuid .dispositivePerInstructionemEtSacramenta .lexScriptaLitteraEvangelii) ∧
  disputatio_3obj_refuted M "I-II.q106.a2"

/-- `I-II.q106.a3` core doctrinal clause: `LexNova` was not fittingly given from the beginning of the world (`IP-1062`). -/
def clause_q106_a3 (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  (M.ip.ip_1062_progressus_pedagogicus_et_finalitas_status_viae →
    ¬ M.tempusDationis .aPrincipioMundi ∧
    M.tempusDationis .inPlenitudineTemporisPostVeterem ∧
    M.ordoModalis.conveniens (M.tempusDationis .inPlenitudineTemporisPostVeterem) ∧
    M.imperfectumPraeceditPerfectumInEodemSubiecto ∧
    M.homoDebuitCognoscerePropriamInsufficientiam) ∧
  disputatio_3obj_refuted M "I-II.q106.a3"

/-- `I-II.q106.a4` core doctrinal clause: `LexNova` lasts until the end of the world without a succeeding law in this *status viae* (`IP-1062`). -/
def clause_q106_a4 (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  (M.ip.ip_1062_progressus_pedagogicus_et_finalitas_status_viae →
    M.lexNovaDuratUsqueAdFinemMundi ∧
    M.ordinatioDirectaAdFinemUltimum ∧
    ¬ M.mutabilitasStatusMundi .successioAliaLexInVia ∧
    M.mutabilitasStatusMundi .diversitasParticipationisGratiae) ∧
  M.disputatioEdge ⟨"I-II.q106.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q106.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q106.a4"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q106.a4"⟩ .res4 .obj4 .distinguishedSecundumQuid

/-- `I-II.q107.a1` core doctrinal clause: `LexNova` is specifically distinct from `LexVetus` by proximate end and mode, unified *secundum quid* in the ultimate end (`IP-1063`). -/
def clause_q107_a1 (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  (M.ip.ip_1063_specificatio_ex_fine_impletio_et_continentia_virtualis →
    estLexVera M.lexVetus ∧
    M.distinctioLegis.simpliciter .aliaLexSecundumSpeciemEtFinemProximum ∧
    ¬ M.distinctioLegis.simpliciter .eademLexOmnino ∧
    M.distinctioLegis.secundumQuid .secundumOrdinemAdUnumFinemUltimum .eademLexOmnino ∧
    M.distinctioRationeEtRe.idemRe .aliaLexSecundumSpeciemEtFinemProximum .eademLexOmnino ∧
    M.distinctioRationeEtRe.differensRatione .aliaLexSecundumSpeciemEtFinemProximum .eademLexOmnino ∧
    M.lexVetusOrdinatPerTimoremAdSensibilia ∧
    M.lexNovaOrdinatPerCaritatemAdIntelligibilia) ∧
  M.disputatioEdge ⟨"I-II.q107.a1"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q107.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q107.a1"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q107.a2` core doctrinal clause: `LexNova` fulfils `LexVetus` as the perfect fulfils the imperfect (`IP-1063`). -/
def clause_q107_a2 (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  (M.ip.ip_1063_specificatio_ex_fine_impletio_et_continentia_virtualis →
    (∀ g : GenusPraeceptiVeteris, M.lexNovaImpletVeterem g) ∧
    M.caeremoniaeVeteresCessantPostImpletionem) ∧
  disputatio_4obj_refuted M "I-II.q107.a2"

/-- `I-II.q107.a3` core doctrinal clause: `LexNova` is contained in `LexVetus` virtually (*in virtute*) rather than actually (*in actu*) (`IP-1063`). -/
def clause_q107_a3 (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  (M.ip.ip_1063_specificatio_ex_fine_impletio_et_continentia_virtualis →
    ¬ M.contineturInVeteri.simpliciter () ∧
    ¬ M.contineturInVeteri.secundumQuid .inActu () ∧
    M.contineturInVeteri.secundumQuid .inVirtuteUtSemenArborem () ∧
    M.promissioEtFiguraInVeteri) ∧
  disputatio_3obj_refuted M "I-II.q107.a3"

/-- `I-II.q107.a4` core doctrinal clause: `LexNova` is lighter *simpliciter* in external works and sweet in interior works through grace (`IP-1064`). -/
def clause_q107_a4 (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  (M.ip.ip_1064_duplex_difficultas_et_moderatio_actuum_exteriorum →
    ¬ M.lexNovaGraviorSimpliciter ∧
    ¬ M.difficultasLegisNovae .exParteOperumExteriorum ∧
    M.difficultasLegisNovae .exParteActuumInteriorumSineGratia ∧
    ¬ M.difficultasLegisNovae .exParteActuumInteriorumCumGratia ∧
    M.gratiaEtCaritasRedduntLegemSuavem) ∧
  disputatio_3obj_refuted M "I-II.q107.a4"

/-- `I-II.q108.a1` core doctrinal clause: `LexNova` prescribes/prohibits only external acts *per se* connected with grace (`IP-1064`). -/
def clause_q108_a1 (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  (M.ip.ip_1064_duplex_difficultas_et_moderatio_actuum_exteriorum →
    M.homoPerSensibiliaManuduciturAdSpiritualia ∧
    M.debetPraecipereVelProhibereExterius .sacramentaEtPraeceptaMoraliaNecessaria ∧
    ¬ M.debetPraecipereVelProhibereExterius .caeremoniaeIndifferentesContingentes) ∧
  M.disputatioEdge ⟨"I-II.q108.a1"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q108.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q108.a1"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q108.a2` core doctrinal clause: `LexNova` sufficiently ordained essential external acts as a law of liberty, leaving contingent particulars to human `Determinatio` (`IP-1064`). -/
def clause_q108_a2 (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  (M.ip.ip_1064_duplex_difficultas_et_moderatio_actuum_exteriorum →
    M.sufficientiaOrdinationisExterioris ∧
    M.lexNovaEstLexLibertatis ∧
    M.particulariaExternaRelinquunturDeterminationiHumanae) ∧
  M.disputatioEdge ⟨"I-II.q108.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q108.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q108.a2"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q108.a2"⟩ .res4 .obj4 .refutedPremise

/-- `I-II.q108.a3` core doctrinal clause: the Sermon on the Mount completely informs interior movements and `Intentio` (`IP-1065`). -/
def clause_q108_a3 (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  (M.ip.ip_1065_informatio_actuum_interiorum_et_distinctio_consilii →
    (∀ a : AspectusFormationisInterioris, M.sufficientiaInstitutionisInteriorisInSermoneDomini a) ∧
    M.lexNovaCohibetMotusInterioresAnimi) ∧
  M.disputatioEdge ⟨"I-II.q108.a3"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q108.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q108.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q108.a3"⟩ .res4 .obj4 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q108.a3"⟩ .res5 .obj5 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q108.a3"⟩ .res6 .obj6 .refutedPremise

/-- `I-II.q108.a4` core doctrinal clause (non-bijective *Disputatio*): definite counsels are fittingly superadded to precepts (`IP-1065`). -/
def clause_q108_a4 (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  (M.ip.ip_1065_informatio_actuum_interiorum_et_distinctio_consilii →
    M.praeceptumImportatNecessitatemFinis ∧
    M.ordoModalis.necessariumExSuppositione M.praeceptumImportatNecessitatemFinis ∧
    (∀ c : GenusConsiliiEvangelici, M.consiliumEstLiberumEtExpeditiusAdPerfectionem c) ∧
    (∀ c : GenusConsiliiEvangelici, M.ordoModalis.conveniens (M.consiliumEstLiberumEtExpeditiusAdPerfectionem c))) ∧
  M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res1 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res1 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res1 .obj4 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res4 .obj4 .distinguishedSecundumQuid

/-! ## Master Cluster Body (`RespondeoBody`) -/

/-- Question 106 sub-conjunction (`I-II.q106.a1` – `I-II.q106.a4`). -/
def RespondeoBodyQ106 (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  clause_q106_a1 M ∧ clause_q106_a2 M ∧ clause_q106_a3 M ∧ clause_q106_a4 M

/-- Question 107 sub-conjunction (`I-II.q107.a1` – `I-II.q107.a4`). -/
def RespondeoBodyQ107 (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  clause_q107_a1 M ∧ clause_q107_a2 M ∧ clause_q107_a3 M ∧ clause_q107_a4 M

/-- Question 108 sub-conjunction (`I-II.q108.a1` – `I-II.q108.a4`). -/
def RespondeoBodyQ108 (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  clause_q108_a1 M ∧ clause_q108_a2 M ∧ clause_q108_a3 M ∧ clause_q108_a4 M

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 12 articles of
`ST I-II, qq. 106-108` together with explicit `IP-1061..IP-1065` bridge premises and full
bijective and non-bijective (`I-II.q108.a4`) *Disputatio* soundness.
Negating any individual conjunct yields a counterfeit-satisfiable mutant (`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q106_Q108_DeLegeNovaState) : Prop :=
  allNonPhysicalIP M.ip ∧
  RespondeoBodyQ106 M ∧
  RespondeoBodyQ107 M ∧
  RespondeoBodyQ108 M

/-! ## Question 106: De lege evangelica quae dicitur lex nova (`I-II.q106.a1` – `I-II.q106.a4`) -/

/--
@provenance st_id="I-II.q106.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "Gratia", "Lex", "Simpliciter", "SecundumQuid", "Ratio"]
@english_summary "Each thing is denominated by what is predominant in it; since the New Law consists chiefly in the infused grace of the Holy Spirit given through faith in Christ and only secondarily in written instructions and sacraments, it is simpliciter an interior indwelling law (lex indita) and only secundum quid a written law (IP-1061). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q106_a1 (M : I_II_Q106_Q108_DeLegeNovaState) (hB : RespondeoBody M) :
    estLexVera M.lexNova ∧
    M.lexNova.estOrdinatioRationis ∧
    M.lexNova.promulgatio ∧
    M.denominatioAPotissimo ∧
    M.lexNovaEstIndita.simpliciter .lexInditaGratiaSpiritusSancti ∧
    ¬ M.lexNovaEstIndita.simpliciter .lexScriptaLitteraEvangelii ∧
    M.lexNovaEstIndita.secundumQuid .dispositivePerInstructionemEtSacramenta .lexScriptaLitteraEvangelii ∧
    M.disputatioEdge ⟨"I-II.q106.a1"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q106.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q106.a1"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.1
  have ⟨hVera, hDenom, hInd, hNScr, hSec⟩ := hCore hIP
  have hLex := (M.ip.bridge_ip_1061_causalitas_et_lex hIP).2 M.lexNova hVera
  exact ⟨hVera, hLex.1, hLex.2, hDenom, hInd, hNScr, hSec, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q106.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "Gratia", "CausaPrincipalis", "CausaInstrumentalis", "Simpliciter", "SecundumQuid"]
@english_summary "The New Law justifies effectively and principally through its chief element, the interior grace of the Holy Spirit, whereas the written letter alone does not justify simpliciter but only disposes or instructs secundum quid (IP-1061). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q106_a2 (M : I_II_Q106_Q108_DeLegeNovaState) (hB : RespondeoBody M) :
    (ModusCausalitatisSacramentalis.causaPrincipalis ≠
      ModusCausalitatisSacramentalis.causaInstrumentalis) ∧
    M.gratiaEstPrincipaleElementumLegisNovae ∧
    M.iustificatEffective.simpliciter .lexInditaGratiaSpiritusSancti ∧
    ¬ M.iustificatEffective.simpliciter .lexScriptaLitteraEvangelii ∧
    M.iustificatEffective.secundumQuid .dispositivePerInstructionemEtSacramenta .lexScriptaLitteraEvangelii ∧
    disputatio_3obj_refuted M "I-II.q106.a2" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.1
  have ⟨hPrin, hSimp, hNScr, hSec⟩ := hCore hIP
  have hCau := (M.ip.bridge_ip_1061_causalitas_et_lex hIP).1
  exact ⟨hCau, hPrin, hSimp, hNScr, hSec, hDisp⟩

/--
@provenance st_id="I-II.q106.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "Gratia", "Conveniens", "Possibile", "Motus"]
@english_summary "It was not fitting for the New Law to be given from the beginning of the world, because in divine pedagogy the imperfect precedes the perfect in the same subject so man might recognize his own insufficiency before receiving the fullness of grace (IP-1062). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q106_a3 (M : I_II_Q106_Q108_DeLegeNovaState) (hB : RespondeoBody M) :
    ¬ M.tempusDationis .aPrincipioMundi ∧
    M.tempusDationis .inPlenitudineTemporisPostVeterem ∧
    M.ordoModalis.possibile (M.tempusDationis .inPlenitudineTemporisPostVeterem) ∧
    M.imperfectumPraeceditPerfectumInEodemSubiecto ∧
    M.homoDebuitCognoscerePropriamInsufficientiam ∧
    disputatio_3obj_refuted M "I-II.q106.a3" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.1
  have ⟨hNInit, hPlen, hConv, hImp, hIns⟩ := hCore hIP
  have hPoss := (M.ip.bridge_ip_1062_status_et_modalitas hIP).2 M.ordoModalis
    (M.tempusDationis .inPlenitudineTemporisPostVeterem) hConv
  exact ⟨hNInit, hPlen, hPoss, hImp, hIns, hDisp⟩

/--
@provenance st_id="I-II.q106.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "Gratia", "Beatitudo", "Motus"]
@english_summary "Because the New Law directly ordains humanity to the ultimate end (Beatitudo), it endures until the end of the world with no succeeding law in this status viae, though participation in grace varies in degree across persons and times until beatific vision (IP-1062). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q106_a4 (M : I_II_Q106_Q108_DeLegeNovaState) (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    M.lexNovaDuratUsqueAdFinemMundi ∧
    M.ordinatioDirectaAdFinemUltimum ∧
    ¬ M.mutabilitasStatusMundi .successioAliaLexInVia ∧
    M.mutabilitasStatusMundi .diversitasParticipationisGratiae ∧
    M.disputatioEdge ⟨"I-II.q106.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q106.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q106.a4"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q106.a4"⟩ .res4 .obj4 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.1.2.2.2
  have ⟨hDur, hOrd, hNSuc, hDiv⟩ := hCore hIP
  have hStat := (M.ip.bridge_ip_1062_status_et_modalitas hIP).1
  exact ⟨hStat, hDur, hOrd, hNSuc, hDiv, hR1, hR2, hR3, hR4⟩

/-! ## Question 107: De comparatione legis novae ad veterem (`I-II.q107.a1` – `I-II.q107.a4`) -/

/--
@provenance st_id="I-II.q107.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "LexVetus", "Lex", "Simpliciter", "SecundumQuid"]
@english_summary "The New Law is specifically distinct from the Old Law because it ordains man directly through charity to intelligible heavenly goods rather than through fear to sensible earthly figures, while agreeing secundum quid in their one ultimate divine end (IP-1063). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q107_a1 (M : I_II_Q106_Q108_DeLegeNovaState) (hB : RespondeoBody M) :
    estLexVera M.lexVetus ∧
    M.distinctioLegis.simpliciter .aliaLexSecundumSpeciemEtFinemProximum ∧
    ¬ M.distinctioLegis.simpliciter .eademLexOmnino ∧
    M.distinctioLegis.secundumQuid .secundumOrdinemAdUnumFinemUltimum .eademLexOmnino ∧
    M.distinctioRationeEtRe.idemRe .aliaLexSecundumSpeciemEtFinemProximum .eademLexOmnino ∧
    M.distinctioRationeEtRe.differensRatione .aliaLexSecundumSpeciemEtFinemProximum .eademLexOmnino ∧
    M.lexVetusOrdinatPerTimoremAdSensibilia ∧
    M.lexNovaOrdinatPerCaritatemAdIntelligibilia ∧
    M.disputatioEdge ⟨"I-II.q107.a1"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q107.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q107.a1"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.1.1
  have ⟨hVet, hAlia, hNEad, hSecEad, hId, hDiff, hTim, hCar⟩ := hCore hIP
  have hBridge := M.ip.bridge_ip_1063_impletio_et_distinguo hIP
  have hDist := hBridge.1 M.distinctioRationeEtRe
    .aliaLexSecundumSpeciemEtFinemProximum .eademLexOmnino hId hDiff
  have hQual := hBridge.2 M.distinctioLegis .eademLexOmnino
    .secundumOrdinemAdUnumFinemUltimum hNEad hSecEad
  exact ⟨hVet, hAlia, hQual.1, hQual.2, hDist.1, hDist.2, hTim, hCar, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q107.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "LexVetus", "Virtus"]
@english_summary "As the perfect fulfils the imperfect, the New Law fulfils the Old Law across its moral, ceremonial, and judicial precepts, realizing the spiritual reality prefigured in the ancient ceremonies so literal ceremonial observance ceases (IP-1063). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q107_a2 (M : I_II_Q106_Q108_DeLegeNovaState) (hB : RespondeoBody M) :
    (∀ g : GenusPraeceptiVeteris, M.lexNovaImpletVeterem g) ∧
    M.caeremoniaeVeteresCessantPostImpletionem ∧
    disputatio_4obj_refuted M "I-II.q107.a2" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.1
  have ⟨hImp, hCess⟩ := hCore hIP
  exact ⟨hImp, hCess, hDisp⟩

/--
@provenance st_id="I-II.q107.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "LexVetus", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "The New Law is not contained actually (in actu) in the Old Law, but is contained virtually (in virtute / secundum quid) as a tree in its seed through promises and figures (IP-1063). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q107_a3 (M : I_II_Q106_Q108_DeLegeNovaState) (hB : RespondeoBody M) :
    ¬ M.contineturInVeteri.simpliciter () ∧
    ¬ M.contineturInVeteri.secundumQuid .inActu () ∧
    M.contineturInVeteri.secundumQuid .inVirtuteUtSemenArborem () ∧
    M.promissioEtFiguraInVeteri ∧
    disputatio_3obj_refuted M "I-II.q107.a3" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.1
  have ⟨hNSimp, hNAct, hVirt, hProm⟩ := hCore hIP
  have hQual := (M.ip.bridge_ip_1063_impletio_et_distinguo hIP).2 M.contineturInVeteri
    () .inVirtuteUtSemenArborem hNSimp hVirt
  exact ⟨hQual.1, hNAct, hQual.2, hProm, hDisp⟩

/--
@provenance st_id="I-II.q107.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "LexVetus", "Virtus", "Gratia", "Intentio", "Simpliciter"]
@english_summary "The New Law is lighter simpliciter than the Old Law in external precepts; although its interior perfection of intention is difficult for unassisted nature, infused grace and charity make it light and sweet (IP-1064). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q107_a4 (M : I_II_Q106_Q108_DeLegeNovaState) (hB : RespondeoBody M) :
    ¬ M.lexNovaGraviorSimpliciter ∧
    ¬ M.difficultasLegisNovae .exParteOperumExteriorum ∧
    M.difficultasLegisNovae .exParteActuumInteriorumSineGratia ∧
    ¬ M.difficultasLegisNovae .exParteActuumInteriorumCumGratia ∧
    M.gratiaEtCaritasRedduntLegemSuavem ∧
    disputatio_3obj_refuted M "I-II.q107.a4" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2
  have ⟨hNGrav, hNExt, hSine, hNCum, hSuav⟩ := hCore hIP
  exact ⟨hNGrav, hNExt, hSine, hNCum, hSuav, hDisp⟩

/-! ## Question 108: De his quae continentur in lege nova (`I-II.q108.a1` – `I-II.q108.a4`) -/

/--
@provenance st_id="I-II.q108.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "Gratia", "PerSe", "PerAccidens"]
@english_summary "Because human beings are led through sensible realities to spiritual things, the New Law ought to prescribe or prohibit external works that are per se connected with grace, without imposing indifferent external ceremonies per accidens (IP-1064). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q108_a1 (M : I_II_Q106_Q108_DeLegeNovaState) (hB : RespondeoBody M) :
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    M.homoPerSensibiliaManuduciturAdSpiritualia ∧
    M.debetPraecipereVelProhibereExterius .sacramentaEtPraeceptaMoraliaNecessaria ∧
    ¬ M.debetPraecipereVelProhibereExterius .caeremoniaeIndifferentesContingentes ∧
    M.disputatioEdge ⟨"I-II.q108.a1"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q108.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q108.a1"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.1
  have ⟨hSens, hSac, hNCaer⟩ := hCore hIP
  have hCau := (M.ip.bridge_ip_1064_exteriora_et_determinatio hIP).1
  exact ⟨hCau, hSens, hSac, hNCaer, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q108.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "Gratia", "Determinatio"]
@english_summary "The New Law made sufficient ordinations regarding external acts because, as a law of liberty, it commanded only the sacraments and moral precepts necessary for grace, leaving contingent external particulars to prudent human determinatio (IP-1064). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q108_a2 (M : I_II_Q106_Q108_DeLegeNovaState) (hB : RespondeoBody M) :
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) ∧
    M.sufficientiaOrdinationisExterioris ∧
    M.lexNovaEstLexLibertatis ∧
    M.particulariaExternaRelinquunturDeterminationiHumanae ∧
    M.disputatioEdge ⟨"I-II.q108.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q108.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q108.a2"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q108.a2"⟩ .res4 .obj4 .refutedPremise := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.2.2.2.1
  have ⟨hSuff, hLib, hDet⟩ := hCore hIP
  have hDer := (M.ip.bridge_ip_1064_exteriora_et_determinatio hIP).2
  exact ⟨hDer, hSuff, hLib, hDet, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I-II.q108.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "Intentio", "Beatitudo", "Motus", "ActusHumanus"]
@english_summary "The Sermon on the Mount sufficiently directs man regarding all interior actions by ordering interior movements toward God and neighbor, directing intention to Beatitudo, and removing hypocrisy in deliberate ActusHumanus (IP-1065). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID; RES_4->OBJ_4:REFUTED_PREMISE; RES_5->OBJ_5:REFUTED_PREMISE; RES_6->OBJ_6:REFUTED_PREMISE]"
-/
theorem thm_I_II_q108_a3 (M : I_II_Q106_Q108_DeLegeNovaState) (hB : RespondeoBody M) :
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∀ a : AspectusFormationisInterioris, M.sufficientiaInstitutionisInteriorisInSermoneDomini a) ∧
    M.lexNovaCohibetMotusInterioresAnimi ∧
    M.disputatioEdge ⟨"I-II.q108.a3"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q108.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q108.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q108.a3"⟩ .res4 .obj4 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q108.a3"⟩ .res5 .obj5 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q108.a3"⟩ .res6 .obj6 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hR3, hR4, hR5, hR6⟩ := hB.2.2.2.2.2.1
  have ⟨hSuff, hCoh⟩ := hCore hIP
  have hGen := (M.ip.bridge_ip_1065_interiora_et_consilium hIP).1
  exact ⟨hGen, hSuff, hCoh, hR1, hR2, hR3, hR4, hR5, hR6⟩

/--
@provenance st_id="I-II.q108.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexNova", "Consilium", "Beatitudo", "Conveniens", "Possibile"]
@english_summary "Definite counsels (poverty, chastity, obedience) are fittingly superadded to precepts in the New Law: whereas precepts import necessity toward Beatitudo, counsels are left to free choice as more expeditious means to perfection (IP-1065). Non-bijective Disputatio: 4 OBJ, 1 SC, 4 RES with RES_1 addressing OBJ_1..OBJ_4. [RES_1->OBJ_1,OBJ_2,OBJ_3,OBJ_4:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q108_a4 (M : I_II_Q106_Q108_DeLegeNovaState) (hB : RespondeoBody M) :
    M.praeceptumImportatNecessitatemFinis ∧
    M.ordoModalis.possibile M.praeceptumImportatNecessitatemFinis ∧
    (∀ c : GenusConsiliiEvangelici, M.consiliumEstLiberumEtExpeditiusAdPerfectionem c) ∧
    (∀ c : GenusConsiliiEvangelici, M.ordoModalis.possibile (M.consiliumEstLiberumEtExpeditiusAdPerfectionem c)) ∧
    M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res1 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res1 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res1 .obj4 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res4 .obj4 .distinguishedSecundumQuid := by
  have hIP2 := hB.1.2.1
  have hIP5 := hB.1.2.2.2.2
  have ⟨hCore, h11, h12, h13, h14, h22, h33, h44⟩ := hB.2.2.2.2.2.2
  have ⟨hPraec, hSupp, hCons, hConv⟩ := hCore hIP5
  have hPossPraec := (M.ip.bridge_ip_1065_interiora_et_consilium hIP5).2
    M.ordoModalis M.praeceptumImportatNecessitatemFinis hSupp
  have hPossCons : ∀ c : GenusConsiliiEvangelici,
      M.ordoModalis.possibile (M.consiliumEstLiberumEtExpeditiusAdPerfectionem c) :=
    fun c => (M.ip.bridge_ip_1062_status_et_modalitas hIP2).2 M.ordoModalis
      (M.consiliumEstLiberumEtExpeditiusAdPerfectionem c) (hConv c)
  exact ⟨hPraec, hPossPraec, hCons, hPossCons, h11, h12, h13, h14, h22, h33, h44⟩

/-! ## Explicit Non-Bijective Disputatio Soundness & Cluster Summary -/

/-- Explicit certification of the non-bijective *Disputatio* signature (`I-II.q108.a4`: 4 OBJ, 1 SC, 4 RES with `RES_1 -> OBJ_1..OBJ_4`). -/
theorem thm_non_bijective_disputatio_soundness (M : I_II_Q106_Q108_DeLegeNovaState)
    (hB : RespondeoBody M) :
    M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res1 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res1 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res1 .obj4 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q108.a4"⟩ .res4 .obj4 .distinguishedSecundumQuid := by
  have h108_4 := thm_I_II_q108_a4 M hB
  exact ⟨h108_4.2.2.2.2.1, h108_4.2.2.2.2.2.1, h108_4.2.2.2.2.2.2.1,
         h108_4.2.2.2.2.2.2.2.1, h108_4.2.2.2.2.2.2.2.2.1,
         h108_4.2.2.2.2.2.2.2.2.2.1, h108_4.2.2.2.2.2.2.2.2.2.2⟩

/-- Aggregate certificate tying all 12 article theorems of `I_II_Q106_Q108_DeLegeNova` together. -/
theorem thm_cluster_all_12 (M : I_II_Q106_Q108_DeLegeNovaState) (hB : RespondeoBody M) :
    (M.lexNovaEstIndita.simpliciter .lexInditaGratiaSpiritusSancti ∧
      ¬ M.lexNovaEstIndita.simpliciter .lexScriptaLitteraEvangelii) ∧
    M.iustificatEffective.simpliciter .lexInditaGratiaSpiritusSancti ∧
    (¬ M.tempusDationis .aPrincipioMundi ∧
      M.tempusDationis .inPlenitudineTemporisPostVeterem) ∧
    (M.lexNovaDuratUsqueAdFinemMundi ∧
      ¬ M.mutabilitasStatusMundi .successioAliaLexInVia) ∧
    (M.distinctioLegis.simpliciter .aliaLexSecundumSpeciemEtFinemProximum ∧
      M.distinctioLegis.secundumQuid .secundumOrdinemAdUnumFinemUltimum .eademLexOmnino) ∧
    (∀ g : GenusPraeceptiVeteris, M.lexNovaImpletVeterem g) ∧
    (¬ M.contineturInVeteri.simpliciter () ∧
      M.contineturInVeteri.secundumQuid .inVirtuteUtSemenArborem ()) ∧
    (¬ M.lexNovaGraviorSimpliciter ∧ M.gratiaEtCaritasRedduntLegemSuavem) ∧
    (M.debetPraecipereVelProhibereExterius .sacramentaEtPraeceptaMoraliaNecessaria ∧
      ¬ M.debetPraecipereVelProhibereExterius .caeremoniaeIndifferentesContingentes) ∧
    (M.sufficientiaOrdinationisExterioris ∧ M.lexNovaEstLexLibertatis) ∧
    (∀ a : AspectusFormationisInterioris, M.sufficientiaInstitutionisInteriorisInSermoneDomini a) ∧
    (M.praeceptumImportatNecessitatemFinis ∧
      ∀ c : GenusConsiliiEvangelici, M.consiliumEstLiberumEtExpeditiusAdPerfectionem c) :=
  ⟨⟨(thm_I_II_q106_a1 M hB).2.2.2.2.1, (thm_I_II_q106_a1 M hB).2.2.2.2.2.1⟩,
   (thm_I_II_q106_a2 M hB).2.2.1,
   ⟨(thm_I_II_q106_a3 M hB).1, (thm_I_II_q106_a3 M hB).2.1⟩,
   ⟨(thm_I_II_q106_a4 M hB).2.1, (thm_I_II_q106_a4 M hB).2.2.2.1⟩,
   ⟨(thm_I_II_q107_a1 M hB).2.1, (thm_I_II_q107_a1 M hB).2.2.2.1⟩,
   (thm_I_II_q107_a2 M hB).1,
   ⟨(thm_I_II_q107_a3 M hB).1, (thm_I_II_q107_a3 M hB).2.2.1⟩,
   ⟨(thm_I_II_q107_a4 M hB).1, (thm_I_II_q107_a4 M hB).2.2.2.2.1⟩,
   ⟨(thm_I_II_q108_a1 M hB).2.2.1, (thm_I_II_q108_a1 M hB).2.2.2.1⟩,
   ⟨(thm_I_II_q108_a2 M hB).2.1, (thm_I_II_q108_a2 M hB).2.2.1⟩,
   (thm_I_II_q108_a3 M hB).2.1,
   ⟨(thm_I_II_q108_a4 M hB).1, (thm_I_II_q108_a4 M hB).2.2.1⟩⟩

end FormalSumma.Adjudicated.I_II_Q106_Q108_DeLegeNova
