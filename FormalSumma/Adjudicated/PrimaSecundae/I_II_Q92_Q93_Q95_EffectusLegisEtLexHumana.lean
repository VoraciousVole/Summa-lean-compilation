import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana

/-!
@provenance st_id="I-II.q92.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "PerSe", "Intentio", "Virtus", "Lex", "BonumCommune", "Ratio", "Esse", "LexAeterna", "Substantia", "Participatio", "Motus", "Natura", "Habitus", "Iustitia", "Determinatio", "Conveniens", "LexDivina", "LexHumana", "Ius", "IusPositivum", "IusGentium"]
@english_summary "Adjudicated Stage 2 formalization of Summa Theologiae Prima Secundae, Questions 92, 93, and 95 (I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana, 12 articles): Effects of Law (q. 92), Eternal Law (q. 93), and Human Law (q. 95). Imports Kernel interfaces and ImplicitPremisesI_II_Q92_Q93_Q95_EffectusLegisEtLexHumana (IP-0921..IP-0925), explicitly models all 4 non-bijective Disputatio articles (I-II.q93.a4, I-II.q95.a2, I-II.q95.a3, I-II.q95.a4), and exposes open Prop fields for mutant verification."
-/

namespace FormalSumma.Adjudicated.I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana

/-! ## Adjudicated Cluster Vocabulary -/

/-- Intention of the lawgiver distinguishing true law from tyrannical law (`ST I-II, q. 92, a. 1`). -/
inductive GenusLegisLatoris where
  | lexRectaAdBonumCommune
  | lexTyrannicaAdBonumPrivatum
  deriving DecidableEq, Repr

/-- Respectus qualifying relative goodness induced by a corrupt regime (`ST I-II, q. 92, a. 1`). -/
inductive RespectusBonitatisLegis where
  | inOrdineAdRegimenTyranni
  deriving DecidableEq, Repr

/-- The four proper acts or effects of law (`ST I-II, q. 92, a. 2`). -/
inductive ActusLegis where
  | imperare
  | vetare
  | permittere
  | punire
  deriving DecidableEq, Repr

/-- Generic moral division of deliberate human acts (`ST I-II, q. 92, a. 2`). -/
inductive GenusActusMoralisExGenere where
  | actusVirtuosus
  | actusVitiosus
  | actusIndifferens
  deriving DecidableEq, Repr

/-- Modes of knowing the eternal law: in itself vs. in its effect by irradiation (`ST I-II, q. 93, a. 2`). -/
inductive ModusCognitionisAeternae where
  | inSeipsa
  | inSuoEffectuPerIrradiationem
  deriving DecidableEq, Repr

/-- Classes of beings evaluated for subjection to the eternal law (`ST I-II, q. 93, aa. 4-6`). -/
inductive GenusEntisSubiecti where
  | resDivinaeEtPersonae
  | necessariaCreata
  | contingentiaNaturalia
  | rationalisBonus
  | rationalisMalus
  deriving DecidableEq, Repr

/-- Modes of subjection to the eternal law (`ST I-II, q. 93, aa. 5-6`). -/
inductive ModusSubiectionisAeternae where
  | perModumCognitionisEtActionis
  | perModumPrincipiiIntrinseci
  | perModumPassionisPoenae
  deriving DecidableEq, Repr

/-- Modes of human moral discipline requiring human laws (`ST I-II, q. 95, a. 1`). -/
inductive GenusDisciplinaeHumanae where
  | monitioPaterna
  | coactioLegisPerTimoremPoenae
  deriving DecidableEq, Repr

/-- Three Aristotelian reasons favoring general written law over ad hoc judicial discretion (`ST I-II, q. 95, a. 1, ad 2`). -/
inductive RatioLegisGeneralis where
  | paucitasSapientum
  | longumTempusDeliberationis
  | iudiciumInUniversaliEtFuturo
  deriving DecidableEq, Repr

/-- Isidore's qualities of positive human law (`ST I-II, q. 95, a. 3`). -/
inductive QualitasIsidori where
  | honesta
  | iusta
  | possibilis
  | secundumConsuetudinem
  | locoTemporiqueConveniens
  | necessaria
  | utilis
  | manifesta
  | proCommuniUtilitate
  deriving DecidableEq, Repr

/-- Four *per se* principles dividing human law (`ST I-II, q. 95, a. 4`). -/
inductive PrincipiumDivisionisPerSe where
  | perDerivationemANaturali
  | perOrdinationemAdBonumCommune
  | perRegimenCivitatis
  | perMateriamActuum
  deriving DecidableEq, Repr

/-- Constitutional regimes dividing human law vs. corrupt tyranny (`ST I-II, q. 95, a. 4`). -/
inductive SpeciesRegiminis where
  | regnumMonarchia
  | aristocratia
  | oligarchia
  | democratia
  | regimenCommixtum
  | tyrannis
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
  | concededSecundumQuid
  | qualifiedSedContra
  | directRespondeo
  deriving DecidableEq, Repr

/-! ## Canonical Adjudicated State -/

/--
Open, universe-free carrier state for cluster `I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana`.
Every doctrinal thesis is exposed as an independent `Prop` field (or Kernel `Prop`-valued
predicate) alongside `ip : ImplicitPremisesI_II_Q92_Q93_Q95_EffectusLegisEtLexHumana`, enabling
faithful instantiation over `Ω₀` and single-field counterfactual mutant refutation.
-/
structure I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-0921`..`IP-0925`). -/
  ip : ImplicitPremisesI_II_Q92_Q93_Q95_EffectusLegisEtLexHumana
  /-- Three-tier Thomistic modality separating absolute, suppositional, and fittingness claims. -/
  modalis : OrdoModalis
  /-- Core ontology witness anchoring divine simplicity (`ActusPurus`). -/
  ontologia : OntologiaPrima Unit
  /-- Representative unit token designating God as exemplar and sovereign ruler. -/
  deusExemplar : Unit
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Q92 aa. 1-2: Effects of law
  lexRecta                                    : Lex Unit
  lexTyrannica                                : Lex Unit
  effectusFacereBonos                         : QualifiedPred GenusLegisLatoris RespectusBonitatisLegis
  assuetudoCausatVirtutem                     : Prop
  actusLegisProGenere                         : GenusActusMoralisExGenere → ActusLegis → Prop
  punirePerTimoremPoenae                      : ActusLegis → Prop
  coactioPropriaLegisMinistro                 : Prop
  praemiareNonEstPropriumLegis                : Prop
  -- Q93 aa. 1-6: Eternal law
  lexAeterna                                  : Lex Unit
  lexAeternaEstRatioDivinaeSapientiae         : Prop
  lexAeternaEstUnaOrdineAdFinem               : Prop
  lexAeternaAppropriaturFilio                 : Prop
  intellectusDivinusEstMensuraRerum           : Prop
  cognitioLegisAeternae                       : StatusViae → ModusCognitionisAeternae → Prop
  omnisCreaturaRationalisCognoscitPrincipia   : Prop
  homoNonIudicatDeLegeAeterna                 : Prop
  lexHumanaRecta                              : Lex Unit
  lexIniqua                                   : Lex Unit
  omnisLexVeraDerivaturALegeAeterna           : Prop
  lexIniquaEstViolentia                       : Prop
  potestasIniquaeLegisADeo                    : Prop
  subiectumLegiAeternae                       : GenusEntisSubiecti → Prop
  resDivinaeSuntIpsaLexAeterna                : Prop
  necessariaCreataHabentCausamNecessitatis    : Prop
  deusImprimitPrincipiaIntrinsecaNaturae      : Prop
  subiectioPerModum                           : GenusEntisSubiecti → ModusSubiectionisAeternae → Prop
  defectusNaturalesSubProvidentiaUniversali   : Prop
  omnesResHumanaeSubiiciunturLegiAeternae     : Prop
  boniNonSubServituteLegis                    : Prop
  peccatumNonTollitTotumBonumNaturae          : Prop
  -- Q95 aa. 1-4: Human law
  homoHabetAptitudinemNaturalemAdVirtutem     : Prop
  necessariaDisciplinaHumana                  : GenusDisciplinaeHumanae → Prop
  lexGeneralisMeliorArbitrioIudicum           : RatioLegisGeneralis → Prop
  lexHumanaVimHabetExIustitiaNaturali         : Prop
  lexIniquaEstCorruptioLegis                  : Prop
  derivatioLegisHumanae                       : DerivatioLegis → Prop
  conclusioRetinetVigoremExNaturali           : Prop
  determinatioHabetVigoremExSolaHumana        : Prop
  formaLegisProportionataFiniEtRegulae        : Prop
  qualitasIsidoriConveniens                   : QualitasIsidori → Prop
  divisioPerSeExRationeLegisHumanae           : PrincipiumDivisionisPerSe → Prop
  distinctioIusGentiumEtPositivum             : SpeciesIuris → Prop
  regimenCivitatisLegitimum                   : SpeciesRegiminis → Prop

/-! ## Shared Disputatio Pattern Helper -/

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-! ## Article-Level Clauses Composing `RespondeoBody` -/

/-- `I-II.q92.a1` core doctrinal clause: law makes men good *simpliciter* or *secundum quid* (`IP-0921`). -/
def clause_q92_a1 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  (M.ip.ip_0921_virtue_obedience_and_acts_of_law →
    estLexVera M.lexRecta ∧
    ¬ estLexVera M.lexTyrannica ∧
    M.effectusFacereBonos.simpliciter .lexRectaAdBonumCommune ∧
    ¬ M.effectusFacereBonos.simpliciter .lexTyrannicaAdBonumPrivatum ∧
    M.effectusFacereBonos.secundumQuid .inOrdineAdRegimenTyranni .lexTyrannicaAdBonumPrivatum ∧
    M.assuetudoCausatVirtutem) ∧
  M.disputatioEdge ⟨"I-II.q92.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q92.a1"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q92.a1"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q92.a1"⟩ .res4 .obj4 .distinguishedSecundumQuid

/-- `I-II.q92.a2` core doctrinal clause: the four acts of law (`imperare`, `vetare`, `permittere`, `punire`) (`IP-0921`). -/
def clause_q92_a2 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  (M.ip.ip_0921_virtue_obedience_and_acts_of_law →
    M.actusLegisProGenere .actusVirtuosus .imperare ∧
    M.actusLegisProGenere .actusVitiosus .vetare ∧
    M.actusLegisProGenere .actusIndifferens .permittere ∧
    M.punirePerTimoremPoenae .punire ∧
    M.coactioPropriaLegisMinistro ∧
    M.praemiareNonEstPropriumLegis) ∧
  M.disputatioEdge ⟨"I-II.q92.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q92.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q92.a2"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q92.a2"⟩ .res4 .obj4 .refutedPremise

/-- `I-II.q93.a1` core doctrinal clause: `LexAeterna` is the sovereign *ratio* of divine wisdom (`IP-0922`). -/
def clause_q93_a1 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  (M.ip.ip_0922_divine_exemplarism_and_participatory_knowledge →
    M.ontologia.gradus M.deusExemplar = GradusEntis.actusPurusDeus ∧
    estLexVera M.lexAeterna ∧
    M.lexAeternaEstRatioDivinaeSapientiae ∧
    M.lexAeternaEstUnaOrdineAdFinem ∧
    M.lexAeternaAppropriaturFilio ∧
    M.intellectusDivinusEstMensuraRerum) ∧
  disputatio_3obj_refuted M "I-II.q93.a1"

/-- `I-II.q93.a2` core doctrinal clause: `LexAeterna` is known *in seipsa* by the blessed, *in effectu* by all (`IP-0922`). -/
def clause_q93_a2 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  (M.ip.ip_0922_divine_exemplarism_and_participatory_knowledge →
    M.cognitioLegisAeternae .comprehensorBeatus .inSeipsa ∧
    ¬ M.cognitioLegisAeternae .inVia .inSeipsa ∧
    M.cognitioLegisAeternae .inVia .inSuoEffectuPerIrradiationem ∧
    M.omnisCreaturaRationalisCognoscitPrincipia ∧
    M.homoNonIudicatDeLegeAeterna) ∧
  M.disputatioEdge ⟨"I-II.q93.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q93.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q93.a2"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q93.a3` core doctrinal clause: every genuine law derives from the eternal law (`IP-0923`). -/
def clause_q93_a3 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  (M.ip.ip_0923_ordered_movers_and_universal_subjection →
    estLexVera M.lexHumanaRecta ∧
    ¬ estLexVera M.lexIniqua ∧
    M.omnisLexVeraDerivaturALegeAeterna ∧
    M.lexIniquaEstViolentia ∧
    M.potestasIniquaeLegisADeo) ∧
  disputatio_3obj_refuted M "I-II.q93.a3"

/-- `I-II.q93.a4` core doctrinal clause (non-bijective *Disputatio*): divine essence vs. created *necessaria* (`IP-0923`). -/
def clause_q93_a4 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  (M.ip.ip_0923_ordered_movers_and_universal_subjection →
    ¬ M.subiectumLegiAeternae .resDivinaeEtPersonae ∧
    M.resDivinaeSuntIpsaLexAeterna ∧
    M.subiectumLegiAeternae .necessariaCreata ∧
    M.necessariaCreataHabentCausamNecessitatis ∧
    M.modalis.necessariumExSuppositione (M.subiectumLegiAeternae .necessariaCreata)) ∧
  M.disputatioEdge ⟨"I-II.q93.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q93.a4"⟩ .res2 .obj2 .concededSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q93.a4"⟩ .res3 .sc1 .qualifiedSedContra ∧
  M.disputatioEdge ⟨"I-II.q93.a4"⟩ .respondeo .obj3 .directRespondeo

/-- `I-II.q93.a5` core doctrinal clause: natural contingents are subject via imprinted intrinsic principles (`IP-0923`). -/
def clause_q93_a5 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  (M.ip.ip_0923_ordered_movers_and_universal_subjection →
    M.subiectumLegiAeternae .contingentiaNaturalia ∧
    M.deusImprimitPrincipiaIntrinsecaNaturae ∧
    M.subiectioPerModum .contingentiaNaturalia .perModumPrincipiiIntrinseci ∧
    ¬ M.subiectioPerModum .contingentiaNaturalia .perModumCognitionisEtActionis ∧
    M.defectusNaturalesSubProvidentiaUniversali) ∧
  disputatio_3obj_refuted M "I-II.q93.a5"

/-- `I-II.q93.a6` core doctrinal clause: all human affairs—good and wicked—are subject to eternal law (`IP-0923`). -/
def clause_q93_a6 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  (M.ip.ip_0923_ordered_movers_and_universal_subjection →
    M.omnesResHumanaeSubiiciunturLegiAeternae ∧
    M.subiectumLegiAeternae .rationalisBonus ∧
    M.subiectumLegiAeternae .rationalisMalus ∧
    M.subiectioPerModum .rationalisBonus .perModumCognitionisEtActionis ∧
    ¬ M.subiectioPerModum .rationalisMalus .perModumCognitionisEtActionis ∧
    M.subiectioPerModum .rationalisMalus .perModumPassionisPoenae ∧
    M.boniNonSubServituteLegis ∧
    M.peccatumNonTollitTotumBonumNaturae) ∧
  M.disputatioEdge ⟨"I-II.q93.a6"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q93.a6"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q93.a6"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q95.a1` core doctrinal clause: utility and necessity of human laws for discipline and rule (`IP-0924`). -/
def clause_q95_a1 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  (M.ip.ip_0924_pedagogical_necessity_and_dual_derivation →
    M.homoHabetAptitudinemNaturalemAdVirtutem ∧
    (∀ d : GenusDisciplinaeHumanae, M.necessariaDisciplinaHumana d) ∧
    (∀ r : RatioLegisGeneralis, M.lexGeneralisMeliorArbitrioIudicum r) ∧
    estLexVera M.lexHumanaRecta) ∧
  disputatio_3obj_refuted M "I-II.q95.a1"

/-- `I-II.q95.a2` core doctrinal clause (non-bijective *Disputatio*): twofold derivation from natural law (`IP-0924`). -/
def clause_q95_a2 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  (M.ip.ip_0924_pedagogical_necessity_and_dual_derivation →
    M.lexHumanaVimHabetExIustitiaNaturali ∧
    M.lexIniquaEstCorruptioLegis ∧
    M.derivatioLegisHumanae .conclusioExPrincipiis ∧
    M.derivatioLegisHumanae .determinatio ∧
    M.conclusioRetinetVigoremExNaturali ∧
    M.determinatioHabetVigoremExSolaHumana) ∧
  M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res3 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res3 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res3 .obj4 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res4 .obj4 .refutedPremise

/-- `I-II.q95.a3` core doctrinal clause (non-bijective *Disputatio*): Isidore's qualities of positive law (`IP-0925`). -/
def clause_q95_a3 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  (M.ip.ip_0925_teleological_form_and_per_se_division →
    M.formaLegisProportionataFiniEtRegulae ∧
    (∀ q : QualitasIsidori, M.qualitasIsidoriConveniens q)) ∧
  M.disputatioEdge ⟨"I-II.q95.a3"⟩ .respondeo .obj1 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q95.a3"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q95.a3"⟩ .respondeo .obj3 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q95.a3"⟩ .respondeo .obj4 .directRespondeo

/-- `I-II.q95.a4` core doctrinal clause (non-bijective *Disputatio*): *per se* division of human laws (`IP-0925`). -/
def clause_q95_a4 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  (M.ip.ip_0925_teleological_form_and_per_se_division →
    (∀ p : PrincipiumDivisionisPerSe, M.divisioPerSeExRationeLegisHumanae p) ∧
    M.distinctioIusGentiumEtPositivum .iusGentium ∧
    M.distinctioIusGentiumEtPositivum .iusPositivum ∧
    (∀ r : SpeciesRegiminis, r ≠ .tyrannis → M.regimenCivitatisLegitimum r) ∧
    ¬ M.regimenCivitatisLegitimum .tyrannis) ∧
  M.disputatioEdge ⟨"I-II.q95.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q95.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q95.a4"⟩ .respondeo .obj3 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q95.a4"⟩ .respondeo .obj4 .directRespondeo

/-! ## Master Cluster Body (`RespondeoBody`) -/

/-- Question 92 sub-conjunction (`I-II.q92.a1` – `I-II.q92.a2`). -/
def RespondeoBodyQ92 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  clause_q92_a1 M ∧ clause_q92_a2 M

/-- Question 93 sub-conjunction (`I-II.q93.a1` – `I-II.q93.a6`). -/
def RespondeoBodyQ93 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  clause_q93_a1 M ∧ clause_q93_a2 M ∧ clause_q93_a3 M ∧
  clause_q93_a4 M ∧ clause_q93_a5 M ∧ clause_q93_a6 M

/-- Question 95 sub-conjunction (`I-II.q95.a1` – `I-II.q95.a4`). -/
def RespondeoBodyQ95 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  clause_q95_a1 M ∧ clause_q95_a2 M ∧ clause_q95_a3 M ∧ clause_q95_a4 M

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 12 articles of
`ST I-II, qq. 92, 93, 95` together with explicit `IP-0921..IP-0925` bridge premises and full
bijective and non-bijective *Disputatio* soundness.
Negating any individual conjunct yields a counterfeit-satisfiable mutant (`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  allNonPhysicalIP M.ip ∧
  RespondeoBodyQ92 M ∧
  RespondeoBodyQ93 M ∧
  RespondeoBodyQ95 M

/-! ## Question 92: De effectibus legis (`I-II.q92.a1` – `I-II.q92.a2`) -/

/--
@provenance st_id="I-II.q92.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Virtus", "BonumCommune", "Intentio", "Simpliciter", "SecundumQuid", "Habitus"]
@english_summary "The proper effect of law is to make subjects good: upright law directed to the common good under divine justice makes men good simpliciter, whereas tyrannical law makes men good only secundum quid relative to that regime (IP-0921). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q92_a1 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) (hB : RespondeoBody M) :
    estLexVera M.lexRecta ∧
    ¬ estLexVera M.lexTyrannica ∧
    M.effectusFacereBonos.simpliciter .lexRectaAdBonumCommune ∧
    ¬ M.effectusFacereBonos.simpliciter .lexTyrannicaAdBonumPrivatum ∧
    M.effectusFacereBonos.secundumQuid .inOrdineAdRegimenTyranni .lexTyrannicaAdBonumPrivatum ∧
    M.assuetudoCausatVirtutem ∧
    M.disputatioEdge ⟨"I-II.q92.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q92.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q92.a1"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q92.a1"⟩ .res4 .obj4 .distinguishedSecundumQuid := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.1.1
  have ⟨hRect, hTyr, hSimp, hNSimp, hSec, hAss⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0921_effectus_legis hIP).1
    M.effectusFacereBonos .lexTyrannicaAdBonumPrivatum .inOrdineAdRegimenTyranni hNSimp hSec
  exact ⟨hRect, hTyr, hSimp, hDist.1, hDist.2, hAss, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I-II.q92.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Virtus", "ActusHumanus", "Ratio"]
@english_summary "The acts of law are suitably assigned as commanding (imperare) virtuous acts, forbidding (vetare) vicious acts, permitting (permittere) indifferent acts, and punishing (punire) via fear of penalty, with deliberate human acts separated from non-deliberate acts of man (IP-0921). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q92_a2 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) (hB : RespondeoBody M) :
    M.actusLegisProGenere .actusVirtuosus .imperare ∧
    M.actusLegisProGenere .actusVitiosus .vetare ∧
    M.actusLegisProGenere .actusIndifferens .permittere ∧
    M.punirePerTimoremPoenae .punire ∧
    M.coactioPropriaLegisMinistro ∧
    M.praemiareNonEstPropriumLegis ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    M.disputatioEdge ⟨"I-II.q92.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q92.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q92.a2"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q92.a2"⟩ .res4 .obj4 .refutedPremise := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.1.2
  have ⟨hImp, hVet, hPerm, hPun, hCoa, hPra⟩ := hCore hIP
  have hGen := (M.ip.bridge_ip_0921_effectus_legis hIP).2
  exact ⟨hImp, hVet, hPerm, hPun, hCoa, hPra, hGen, hR1, hR2, hR3, hR4⟩

/-! ## Question 93: De lege aeterna (`I-II.q93.a1` – `I-II.q93.a6`) -/

/--
@provenance st_id="I-II.q93.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexAeterna", "Ratio", "Esse", "ActusPurus"]
@english_summary "The eternal law is the sovereign exemplar (Ratio) of divine wisdom moving all things to their due end, grounded in God's simple ActusPurus nature without passive potency or prime matter and measuring all things (IP-0922). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q93_a1 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) (hB : RespondeoBody M) :
    estLexVera M.lexAeterna ∧
    M.lexAeternaEstRatioDivinaeSapientiae ∧
    M.lexAeternaEstUnaOrdineAdFinem ∧
    M.lexAeternaAppropriaturFilio ∧
    M.intellectusDivinusEstMensuraRerum ∧
    M.ontologia.esseIdemCumEssentia M.deusExemplar ∧
    ¬ M.ontologia.habetPotentiamPass M.deusExemplar ∧
    ¬ M.ontologia.materiaPrima M.deusExemplar ∧
    disputatio_3obj_refuted M "I-II.q93.a1" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.1
  have ⟨hGrad, hLex, hRat, hUna, hFil, hMens⟩ := hCore hIP
  have hSimp := (M.ip.bridge_ip_0922_cognitio_legis_aeternae hIP).2 M.ontologia M.deusExemplar hGrad
  exact ⟨hLex, hRat, hUna, hFil, hMens, hSimp.1, hSimp.2.1, hSimp.2.2, hDisp⟩

/--
@provenance st_id="I-II.q93.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexAeterna", "Participatio", "StatusViae", "InVia", "ComprehensorBeatus"]
@english_summary "The eternal law is known in itself only by the blessed (comprehensorBeatus) and not by earthly wayfarers (inVia), yet every rational creature knows some irradiation of it through its effects in the common principles of natural law without judging over it (IP-0922). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q93_a2 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) (hB : RespondeoBody M) :
    M.cognitioLegisAeternae .comprehensorBeatus .inSeipsa ∧
    ¬ M.cognitioLegisAeternae .inVia .inSeipsa ∧
    M.cognitioLegisAeternae .inVia .inSuoEffectuPerIrradiationem ∧
    M.omnisCreaturaRationalisCognoscitPrincipia ∧
    M.homoNonIudicatDeLegeAeterna ∧
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus) ∧
    M.disputatioEdge ⟨"I-II.q93.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q93.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q93.a2"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.1.2.1
  have ⟨hBeat, hNVia, hIrr, hRat, hNonIud⟩ := hCore hIP
  have hStat := (M.ip.bridge_ip_0922_cognitio_legis_aeternae hIP).1
  exact ⟨hBeat, hNVia, hIrr, hRat, hNonIud, hStat, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q93.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexAeterna", "Lex", "Ratio", "BonumCommune"]
@english_summary "Every true law insofar as it partakes of right reason and the common good derives from the eternal law as secondary movers derive from the first mover; unjust law is violence, though its coercive power still derives from God (IP-0923). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q93_a3 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) (hB : RespondeoBody M) :
    estLexVera M.lexHumanaRecta ∧
    M.lexHumanaRecta.estOrdinatioRationis ∧
    M.lexHumanaRecta.adBonumCommune ∧
    ¬ estLexVera M.lexIniqua ∧
    M.omnisLexVeraDerivaturALegeAeterna ∧
    M.lexIniquaEstViolentia ∧
    M.potestasIniquaeLegisADeo ∧
    disputatio_3obj_refuted M "I-II.q93.a3" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.1
  have ⟨hVera, hNIniq, hDer, hViol, hPot⟩ := hCore hIP
  have ⟨hOrd, hCom⟩ := (M.ip.bridge_ip_0923_derivatio_et_subiectio hIP).1 M.lexHumanaRecta hVera
  exact ⟨hVera, hOrd, hCom, hNIniq, hDer, hViol, hPot, hDisp⟩

/--
@provenance st_id="I-II.q93.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexAeterna", "NecessariumExSuppositione", "Possibile"]
@english_summary "Divine essence and Persons are the eternal law itself and not subject to it, whereas created necessary things have a cause of their necessity and are subject to the eternal law under suppositional providential necessity (IP-0923). [NON-BIJECTIVE: RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:CONCEDED_SECUNDUM_QUID; RES_3->SC_1:QUALIFIED_SED_CONTRA | DirectResp:OBJ_3]"
-/
theorem thm_I_II_q93_a4 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) (hB : RespondeoBody M) :
    ¬ M.subiectumLegiAeternae .resDivinaeEtPersonae ∧
    M.resDivinaeSuntIpsaLexAeterna ∧
    M.subiectumLegiAeternae .necessariaCreata ∧
    M.necessariaCreataHabentCausamNecessitatis ∧
    M.modalis.necessariumExSuppositione (M.subiectumLegiAeternae .necessariaCreata) ∧
    M.modalis.possibile (M.subiectumLegiAeternae .necessariaCreata) ∧
    M.disputatioEdge ⟨"I-II.q93.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q93.a4"⟩ .res2 .obj2 .concededSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q93.a4"⟩ .res3 .sc1 .qualifiedSedContra ∧
    M.disputatioEdge ⟨"I-II.q93.a4"⟩ .respondeo .obj3 .directRespondeo := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hR2, hR3, hDir3⟩ := hB.2.2.1.2.2.2.1
  have ⟨hNDiv, hIpsa, hNec, hCaus, hSupp⟩ := hCore hIP
  have hPoss := (M.ip.bridge_ip_0923_derivatio_et_subiectio hIP).2
    M.modalis (M.subiectumLegiAeternae .necessariaCreata) hSupp
  exact ⟨hNDiv, hIpsa, hNec, hCaus, hSupp, hPoss, hR1, hR2, hR3, hDir3⟩

/--
@provenance st_id="I-II.q93.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexAeterna", "Natura", "Motus"]
@english_summary "Natural contingents are subject to the eternal law not by rational cognition of a precept, but because God imprints intrinsic active principles upon all of nature, even ordering natural defects under universal providence (IP-0923). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q93_a5 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) (hB : RespondeoBody M) :
    M.subiectumLegiAeternae .contingentiaNaturalia ∧
    M.deusImprimitPrincipiaIntrinsecaNaturae ∧
    M.subiectioPerModum .contingentiaNaturalia .perModumPrincipiiIntrinseci ∧
    ¬ M.subiectioPerModum .contingentiaNaturalia .perModumCognitionisEtActionis ∧
    M.defectusNaturalesSubProvidentiaUniversali ∧
    disputatio_3obj_refuted M "I-II.q93.a5" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2.2.1
  have ⟨hCont, hImp, hMod, hNCog, hDef⟩ := hCore hIP
  exact ⟨hCont, hImp, hMod, hNCog, hDef, hDisp⟩

/--
@provenance st_id="I-II.q93.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexAeterna", "Natura", "Participatio"]
@english_summary "All human affairs are subject to the eternal law: the virtuous perfectly by knowledge and inward inclination without servitude, and the wicked imperfectly through suffering just penalty while retaining natural good (IP-0923). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q93_a6 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) (hB : RespondeoBody M) :
    M.omnesResHumanaeSubiiciunturLegiAeternae ∧
    M.subiectumLegiAeternae .rationalisBonus ∧
    M.subiectumLegiAeternae .rationalisMalus ∧
    M.subiectioPerModum .rationalisBonus .perModumCognitionisEtActionis ∧
    ¬ M.subiectioPerModum .rationalisMalus .perModumCognitionisEtActionis ∧
    M.subiectioPerModum .rationalisMalus .perModumPassionisPoenae ∧
    M.boniNonSubServituteLegis ∧
    M.peccatumNonTollitTotumBonumNaturae ∧
    M.disputatioEdge ⟨"I-II.q93.a6"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q93.a6"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q93.a6"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.1.2.2.2.2.2
  have ⟨hOmn, hBon, hMal, hCogB, hNCogM, hPasM, hServ, hNat⟩ := hCore hIP
  exact ⟨hOmn, hBon, hMal, hCogB, hNCogM, hPasM, hServ, hNat, hR1, hR2, hR3⟩

/-! ## Question 95: De lege humana (`I-II.q95.a1` – `I-II.q95.a4`) -/

/--
@provenance st_id="I-II.q95.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "Virtus", "Natura", "Lex"]
@english_summary "Human law is useful and necessary because man has only a natural aptitude for virtue requiring paternal and coercive discipline via fear of punishment, and general promulgated laws surpass ad hoc judicial discretion (IP-0924). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q95_a1 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) (hB : RespondeoBody M) :
    M.homoHabetAptitudinemNaturalemAdVirtutem ∧
    (∀ d : GenusDisciplinaeHumanae, M.necessariaDisciplinaHumana d) ∧
    (∀ r : RatioLegisGeneralis, M.lexGeneralisMeliorArbitrioIudicum r) ∧
    estLexVera M.lexHumanaRecta ∧
    M.lexHumanaRecta.aCuraCommunitatis ∧
    M.lexHumanaRecta.promulgatio ∧
    disputatio_3obj_refuted M "I-II.q95.a1" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1
  have ⟨hApt, hDisc, hGen, hVera⟩ := hCore hIP
  have ⟨hCur, hPro⟩ := (M.ip.bridge_ip_0924_derivatio_duplici_modo hIP).2 M.lexHumanaRecta hVera
  exact ⟨hApt, hDisc, hGen, hVera, hCur, hPro, hDisp⟩

/--
@provenance st_id="I-II.q95.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "Iustitia", "Determinatio"]
@english_summary "Every human law has the force of law only insofar as it derives from natural law—either as conclusions from principles (retaining natural vigor) or as determinations of generalities (vigor from human law alone)—whereas unjust law is a corruption of law (IP-0924). [NON-BIJECTIVE: RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_1,OBJ_2,OBJ_3,OBJ_4:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q95_a2 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) (hB : RespondeoBody M) :
    M.lexHumanaVimHabetExIustitiaNaturali ∧
    M.lexIniquaEstCorruptioLegis ∧
    M.derivatioLegisHumanae .conclusioExPrincipiis ∧
    M.derivatioLegisHumanae .determinatio ∧
    M.conclusioRetinetVigoremExNaturali ∧
    M.determinatioHabetVigoremExSolaHumana ∧
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) ∧
    M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res3 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res3 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res3 .obj4 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res4 .obj4 .refutedPremise := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hR1, hR2, hR31, hR32, hR33, hR34, hR4⟩ := hB.2.2.2.2.1
  have ⟨hVim, hCorr, hConc, hDet, hVigNat, hVigHum⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0924_derivatio_duplici_modo hIP).1
  exact ⟨hVim, hCorr, hConc, hDet, hVigNat, hVigHum, hDist,
         hR1, hR2, hR31, hR32, hR33, hR34, hR4⟩

/--
@provenance st_id="I-II.q95.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "LexDivina", "BonumCommune", "Conveniens"]
@english_summary "Isidore's description of positive law is appropriate because a thing ordered to an end and ruled by higher measures must bear a proportionate form: fitting divine law (honesta), helping discipline (iusta, possibilis, secundum consuetudinem, loco temporique conveniens), and advancing common utility (necessaria, utilis, manifesta, pro communi utilitate) (IP-0925). [NON-BIJECTIVE: DirectResp:OBJ_1,OBJ_2,OBJ_3,OBJ_4]"
-/
theorem thm_I_II_q95_a3 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) (hB : RespondeoBody M) :
    M.formaLegisProportionataFiniEtRegulae ∧
    (∀ q : QualitasIsidori, M.qualitasIsidoriConveniens q) ∧
    M.disputatioEdge ⟨"I-II.q95.a3"⟩ .respondeo .obj1 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q95.a3"⟩ .respondeo .obj2 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q95.a3"⟩ .respondeo .obj3 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q95.a3"⟩ .respondeo .obj4 .directRespondeo := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hD1, hD2, hD3, hD4⟩ := hB.2.2.2.2.2.1
  have ⟨hForm, hQual⟩ := hCore hIP
  exact ⟨hForm, hQual, hD1, hD2, hD3, hD4⟩

/--
@provenance st_id="I-II.q95.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "PerSe", "IusGentium", "IusPositivum", "BonumCommune"]
@english_summary "Isidore's division of human laws is per se according to notes intrinsic to the ratio of human law: derivation into ius gentium and civil ius positivum, civic offices for the common good, legitimate constitutional regimes (excluding tyranny), and matter of directed acts (IP-0925). [NON-BIJECTIVE: RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE | DirectResp:OBJ_3,OBJ_4]"
-/
theorem thm_I_II_q95_a4 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) (hB : RespondeoBody M) :
    (∀ p : PrincipiumDivisionisPerSe, M.divisioPerSeExRationeLegisHumanae p) ∧
    M.distinctioIusGentiumEtPositivum .iusGentium ∧
    M.distinctioIusGentiumEtPositivum .iusPositivum ∧
    (∀ r : SpeciesRegiminis, r ≠ .tyrannis → M.regimenCivitatisLegitimum r) ∧
    ¬ M.regimenCivitatisLegitimum .tyrannis ∧
    (SpeciesIuris.iusGentium ≠ SpeciesIuris.iusPositivum) ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    M.disputatioEdge ⟨"I-II.q95.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q95.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q95.a4"⟩ .respondeo .obj3 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q95.a4"⟩ .respondeo .obj4 .directRespondeo := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hD3, hD4⟩ := hB.2.2.2.2.2.2
  have ⟨hDiv, hGent, hPos, hReg, hNTyr⟩ := hCore hIP
  have ⟨hIus, hCaus⟩ := M.ip.bridge_ip_0925_divisio_per_se_iuris hIP
  exact ⟨hDiv, hGent, hPos, hReg, hNTyr, hIus, hCaus, hR1, hR2, hD3, hD4⟩

/-! ## Explicit Non-Bijective Disputatio Soundness & Cluster Summary -/

/-- Explicit certification of all 4 non-bijective *Disputatio* signatures (`I-II.q93.a4`, `I-II.q95.a2`, `I-II.q95.a3`, `I-II.q95.a4`). -/
theorem thm_non_bijective_disputatio_soundness (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState)
    (hB : RespondeoBody M) :
    (M.disputatioEdge ⟨"I-II.q93.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
     M.disputatioEdge ⟨"I-II.q93.a4"⟩ .res2 .obj2 .concededSecundumQuid ∧
     M.disputatioEdge ⟨"I-II.q93.a4"⟩ .res3 .sc1 .qualifiedSedContra ∧
     M.disputatioEdge ⟨"I-II.q93.a4"⟩ .respondeo .obj3 .directRespondeo) ∧
    (M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res2 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res3 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res3 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res3 .obj3 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res3 .obj4 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q95.a2"⟩ .res4 .obj4 .refutedPremise) ∧
    (M.disputatioEdge ⟨"I-II.q95.a3"⟩ .respondeo .obj1 .directRespondeo ∧
     M.disputatioEdge ⟨"I-II.q95.a3"⟩ .respondeo .obj2 .directRespondeo ∧
     M.disputatioEdge ⟨"I-II.q95.a3"⟩ .respondeo .obj3 .directRespondeo ∧
     M.disputatioEdge ⟨"I-II.q95.a3"⟩ .respondeo .obj4 .directRespondeo) ∧
    (M.disputatioEdge ⟨"I-II.q95.a4"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q95.a4"⟩ .res2 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q95.a4"⟩ .respondeo .obj3 .directRespondeo ∧
     M.disputatioEdge ⟨"I-II.q95.a4"⟩ .respondeo .obj4 .directRespondeo) := by
  have h93_4 := thm_I_II_q93_a4 M hB
  have h95_2 := thm_I_II_q95_a2 M hB
  have h95_3 := thm_I_II_q95_a3 M hB
  have h95_4 := thm_I_II_q95_a4 M hB
  exact ⟨⟨h93_4.2.2.2.2.2.2.1, h93_4.2.2.2.2.2.2.2.1, h93_4.2.2.2.2.2.2.2.2.1, h93_4.2.2.2.2.2.2.2.2.2⟩,
         ⟨h95_2.2.2.2.2.2.2.2.1, h95_2.2.2.2.2.2.2.2.2.1, h95_2.2.2.2.2.2.2.2.2.2.1,
          h95_2.2.2.2.2.2.2.2.2.2.2.1, h95_2.2.2.2.2.2.2.2.2.2.2.2.1,
          h95_2.2.2.2.2.2.2.2.2.2.2.2.2.1, h95_2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩,
         ⟨h95_3.2.2.1, h95_3.2.2.2.1, h95_3.2.2.2.2.1, h95_3.2.2.2.2.2⟩,
         ⟨h95_4.2.2.2.2.2.2.2.1, h95_4.2.2.2.2.2.2.2.2.1,
          h95_4.2.2.2.2.2.2.2.2.2.1, h95_4.2.2.2.2.2.2.2.2.2.2⟩⟩

/-- Aggregate certificate tying all 12 article theorems of `I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana` together. -/
theorem thm_cluster_all_12 (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) (hB : RespondeoBody M) :
    (M.effectusFacereBonos.simpliciter .lexRectaAdBonumCommune ∧
      ¬ M.effectusFacereBonos.simpliciter .lexTyrannicaAdBonumPrivatum ∧
      M.effectusFacereBonos.secundumQuid .inOrdineAdRegimenTyranni .lexTyrannicaAdBonumPrivatum) ∧
    (M.actusLegisProGenere .actusVirtuosus .imperare ∧
      M.actusLegisProGenere .actusVitiosus .vetare ∧
      M.actusLegisProGenere .actusIndifferens .permittere ∧
      M.punirePerTimoremPoenae .punire) ∧
    (estLexVera M.lexAeterna ∧ M.lexAeternaEstRatioDivinaeSapientiae) ∧
    (M.cognitioLegisAeternae .comprehensorBeatus .inSeipsa ∧
      ¬ M.cognitioLegisAeternae .inVia .inSeipsa ∧
      M.cognitioLegisAeternae .inVia .inSuoEffectuPerIrradiationem) ∧
    (M.omnisLexVeraDerivaturALegeAeterna ∧ ¬ estLexVera M.lexIniqua) ∧
    (¬ M.subiectumLegiAeternae .resDivinaeEtPersonae ∧
      M.subiectumLegiAeternae .necessariaCreata) ∧
    (M.subiectumLegiAeternae .contingentiaNaturalia ∧
      M.subiectioPerModum .contingentiaNaturalia .perModumPrincipiiIntrinseci) ∧
    (M.omnesResHumanaeSubiiciunturLegiAeternae ∧
      M.subiectioPerModum .rationalisMalus .perModumPassionisPoenae) ∧
    (M.homoHabetAptitudinemNaturalemAdVirtutem ∧
      M.necessariaDisciplinaHumana .coactioLegisPerTimoremPoenae) ∧
    (M.derivatioLegisHumanae .conclusioExPrincipiis ∧
      M.derivatioLegisHumanae .determinatio) ∧
    (M.formaLegisProportionataFiniEtRegulae ∧
      M.qualitasIsidoriConveniens .proCommuniUtilitate) ∧
    (M.distinctioIusGentiumEtPositivum .iusGentium ∧
      M.distinctioIusGentiumEtPositivum .iusPositivum ∧
      ¬ M.regimenCivitatisLegitimum .tyrannis) :=
  ⟨⟨(thm_I_II_q92_a1 M hB).2.2.1, (thm_I_II_q92_a1 M hB).2.2.2.1, (thm_I_II_q92_a1 M hB).2.2.2.2.1⟩,
   ⟨(thm_I_II_q92_a2 M hB).1, (thm_I_II_q92_a2 M hB).2.1, (thm_I_II_q92_a2 M hB).2.2.1, (thm_I_II_q92_a2 M hB).2.2.2.1⟩,
   ⟨(thm_I_II_q93_a1 M hB).1, (thm_I_II_q93_a1 M hB).2.1⟩,
   ⟨(thm_I_II_q93_a2 M hB).1, (thm_I_II_q93_a2 M hB).2.1, (thm_I_II_q93_a2 M hB).2.2.1⟩,
   ⟨(thm_I_II_q93_a3 M hB).2.2.2.2.1, (thm_I_II_q93_a3 M hB).2.2.2.1⟩,
   ⟨(thm_I_II_q93_a4 M hB).1, (thm_I_II_q93_a4 M hB).2.2.1⟩,
   ⟨(thm_I_II_q93_a5 M hB).1, (thm_I_II_q93_a5 M hB).2.2.1⟩,
   ⟨(thm_I_II_q93_a6 M hB).1, (thm_I_II_q93_a6 M hB).2.2.2.2.2.1⟩,
   ⟨(thm_I_II_q95_a1 M hB).1, (thm_I_II_q95_a1 M hB).2.1 .coactioLegisPerTimoremPoenae⟩,
   ⟨(thm_I_II_q95_a2 M hB).2.2.1, (thm_I_II_q95_a2 M hB).2.2.2.1⟩,
   ⟨(thm_I_II_q95_a3 M hB).1, (thm_I_II_q95_a3 M hB).2.1 .proCommuniUtilitate⟩,
   ⟨(thm_I_II_q95_a4 M hB).2.1, (thm_I_II_q95_a4 M hB).2.2.1, (thm_I_II_q95_a4 M hB).2.2.2.2.1⟩⟩

end FormalSumma.Adjudicated.I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana
