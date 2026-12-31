import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.I_II_Q19_Q21_DeActibusHumanis

/-!
@provenance st_id="I-II.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "Ratio", "Conscientia", "Intentio", "Lex", "LexAeterna", "BonumCommune", "Iustitia", "Motus", "Virtus", "Persona", "Esse", "Accidens", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "SecundumSe", "IdemRe", "DifferensRatione"]
@english_summary "Adjudicated Lean 4 formalization of cluster I_II_Q19_Q21_DeActibusHumanis (20 articles, ST I-II qq. 19-21) over a non-vacuous carrier state with explicit IP-0191..IP-0195 premises, Kernel distinctions, and full bijective and non-bijective Disputatio resolution proofs."
-/

namespace FormalSumma.Adjudicated.I_II_Q19_Q21_DeActibusHumanis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q19_Q21_DeActibusHumanis

/-! ## Adjudicated Cluster Vocabulary -/

/-- Respectus qualifying how goodness of the will depends on its object vs. circumstances (`ST I-II, q. 19, a. 2`). -/
inductive RespectusBonitatisVoluntatis where
  | exObiectoEssentialiter
  | exCircumstantiisAccidentaliter
  deriving DecidableEq, Repr

/-- Kinds of ignorance governing whether abiding by erring reason excuses (`ST I-II, q. 19, a. 6`). -/
inductive GenusIgnorantiae where
  | ignorantiaInvincibilisCircumstantiae
  | ignorantiaVoluntariaVelIuris
  deriving DecidableEq, Repr

/-- Formal vs. material conformity of the human will to the Divine will (`ST I-II, q. 19, a. 10`). -/
inductive ModusConformitatisDivinae where
  | formaliterInRationeVolendi
  | materialiterInOmniVolito
  deriving DecidableEq, Repr

/-- Twofold source of goodness/malice in the external human act (`ST I-II, q. 20, aa. 1-2`). -/
inductive RatioBonitatisActusExterioris where
  | secundumDebitamMateriamEtCircumstantias
  | secundumOrdinemAdFinem
  deriving DecidableEq, Repr

/-- Interior act of the will vs. commanded external execution (`ST I-II, q. 20, a. 3`). -/
inductive ParsActusHumani where
  | actusInterior
  | actusExterior
  deriving DecidableEq, Repr

/-- Twofold source of goodness/malice in the external act when compared to the interior will (`ST I-II, q. 20, a. 3`). -/
inductive ModusBonitatisComparataeQ20A3 where
  | bonitasExFineTantum
  | bonitasExMateriaEtCircumstantiis
  deriving DecidableEq, Repr

/-- Foreseen / *per se* vs. unforeseen / *per accidens* consequences (`ST I-II, q. 20, a. 5`). -/
inductive ModusEventusSequentis where
  | praecogitatusVelPerSe
  | nonPraecogitatusEtPerAccidens
  deriving DecidableEq, Repr

/-- Structural loci within an article's Scholastic *Disputatio* (including direct Respondeo resolution). -/
inductive LocusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | sc1
  | sc2
  | sc3
  | respondeo
  | res1
  | res2
  | res3
  | res4
  | res5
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
Open, universe-free carrier state for cluster `I_II_Q19_Q21_DeActibusHumanis`.
Every thesis is exposed as an independent `Prop` field (or Kernel `Prop`-valued predicate)
alongside `ip : ImplicitPremisesI_II_Q19_Q21_DeActibusHumanis`, enabling both faithful
instantiation over `Ω₀` and single-field counterfactual mutant refutation.
-/
structure I_II_Q19_Q21_DeActibusHumanisState where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-0191`..`IP-0195`). -/
  ip : ImplicitPremisesI_II_Q19_Q21_DeActibusHumanis
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  /-- Moral order boundary separating deliberate `actusHumanus` from non-deliberate `actusHominis`. -/
  subiacetOrdiniMorali : GenusActus → Prop
  -- Q19 aa. 1-4: Object, circumstances, reason, and eternal law
  bonitasMalitiaDifferentiaEssentialisVoluntatis : Prop
  bonitasVoluntatisExObiecto : Prop
  bonitasExSoloObiecto : QualifiedPred Unit RespectusBonitatisVoluntatis
  bonitasExCircumstantiisAccidentaliter : Prop
  obiectumVoluntatisProponiturARatione : Prop
  bonitasVoluntatisDependetExRatione : Prop
  ratioHumanaRegulaturALegeAeterna : Prop
  bonitasVoluntatisDependetPlusExLegeAeterna : Prop
  -- Q19 aa. 5-6: Erring reason / conscience
  conscientiaEstDictamenRationis : Prop
  voluntasContraRationemErrantemEstMala : Prop
  bonumExIntegraCausaMalumExQuocumqueDefectu : Prop
  concordiaCumRationeErranteExcusat : GenusIgnorantiae → Prop
  -- Q19 aa. 7-10: Intention, degree, and conformity to Divine will
  bonitasMediorumDependetExIntentioneFinis : Prop
  intentioBonaExcusatMediumIntrinseceMalum : Prop
  quantitasBonitatisSequensIntentionem : Prop
  intensioActusPotestSuperaddere : Prop
  bonitasVoluntatisConformitasAdDivinam : Prop
  conformitasVoluntatiDivinae : ModusConformitatisDivinae → Prop
  -- Q20 aa. 1-6: Goodness and malice of external human acts
  bonitasActusExterioris : RatioBonitatisActusExterioris → Prop
  bonitasExFinePerPriusInVoluntate : Prop
  totaBonitasExteriorisExVoluntateSimpliciter : Prop
  bonitasExteriorisExFineTotaliterExVoluntate : Prop
  distinctioActusInteriorisEtExterioris : DistinctioReEtRatione ParsActusHumani
  eademBonitasInteriorisEtExterioris : ModusBonitatisComparataeQ20A3 → Prop
  bonitasExteriorisOrdinataAdIntentionem : Prop
  actusExteriorAdditExFinePerSe : Prop
  actusExteriorAdditPerfectionemExMateria : Prop
  eventusSequensAdditBonitatemVelMalitiam : ModusEventusSequentis → Prop
  idemActusMoralisSimulBonusEtMalus : Prop
  unusMotusNaturalisPluresActusMorales : Prop
  -- Q21 aa. 1-4: Rectitude/sin, praise/blame, merit/demerit
  malumLatiusQuamPeccatum : Prop
  actusHumanusBonusRectusMalusPeccatum : Prop
  peccatumLatiusQuamCulpa : Prop
  actusHumanusLaudabilisVelCulpabilis : Prop
  relatioMeritiEtIustitiae : RelatioIurisEtLegis Unit Unit
  actusHumanusHabetMeritumVelDemeritum : Prop
  actusHumanusMeritoriusApudDeum : Prop

/-! ## Shared Disputatio Pattern Helper -/

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q19_Q21_DeActibusHumanisState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-! ## Article-Level Clauses Composing `RespondeoBody` -/

/-- `I-II.q19.a1` core doctrinal clause: goodness of the will depends essentially on its object (`IP-0191`). -/
def clause_q19_a1 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0191_obiectum_ratio_et_subordinatio_legi_aeternae →
    M.bonitasMalitiaDifferentiaEssentialisVoluntatis ∧
    M.bonitasVoluntatisExObiecto) ∧
  M.disputatioEdge ⟨"I-II.q19.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q19.a1"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q19.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q19.a2` core doctrinal clause: goodness depends on object alone *essentialiter*, not *simpliciter* (`IP-0191`). -/
def clause_q19_a2 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0191_obiectum_ratio_et_subordinatio_legi_aeternae →
    ¬ M.bonitasExSoloObiecto.simpliciter () ∧
    M.bonitasExSoloObiecto.secundumQuid .exObiectoEssentialiter () ∧
    ¬ M.bonitasExSoloObiecto.secundumQuid .exCircumstantiisAccidentaliter () ∧
    M.bonitasExCircumstantiisAccidentaliter) ∧
  M.disputatioEdge ⟨"I-II.q19.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q19.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q19.a2"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q19.a3` core doctrinal clause: goodness of the will depends on reason proposing the object (`IP-0191`). -/
def clause_q19_a3 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0191_obiectum_ratio_et_subordinatio_legi_aeternae →
    M.obiectumVoluntatisProponiturARatione ∧
    M.bonitasVoluntatisDependetExRatione) ∧
  M.disputatioEdge ⟨"I-II.q19.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q19.a3"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q19.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q19.a4` core doctrinal clause: goodness of the will depends much more on the eternal law (`IP-0191`). -/
def clause_q19_a4 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0191_obiectum_ratio_et_subordinatio_legi_aeternae →
    M.ratioHumanaRegulaturALegeAeterna ∧
    M.bonitasVoluntatisDependetPlusExLegeAeterna) ∧
  disputatio_3obj_refuted M "I-II.q19.a4"

/-- `I-II.q19.a5` core doctrinal clause: the will is evil when at variance with erring reason (`IP-0192`). -/
def clause_q19_a5 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0192_conscientia_errans_et_bonum_ex_integra_causa →
    M.conscientiaEstDictamenRationis ∧
    M.voluntasContraRationemErrantemEstMala) ∧
  disputatio_3obj_refuted M "I-II.q19.a5"

/-- `I-II.q19.a6` core doctrinal clause: erring reason excuses only under invincible ignorance of circumstance (`IP-0192`). -/
def clause_q19_a6 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0192_conscientia_errans_et_bonum_ex_integra_causa →
    M.bonumExIntegraCausaMalumExQuocumqueDefectu ∧
    M.concordiaCumRationeErranteExcusat .ignorantiaInvincibilisCircumstantiae ∧
    ¬ M.concordiaCumRationeErranteExcusat .ignorantiaVoluntariaVelIuris) ∧
  disputatio_3obj_refuted M "I-II.q19.a6"

/-- `I-II.q19.a7` core doctrinal clause: goodness of willing means depends on intention of the end (`IP-0193`). -/
def clause_q19_a7 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0193_intentio_finis_et_conformitas_voluntati_divinae →
    M.bonitasMediorumDependetExIntentioneFinis ∧
    ¬ M.intentioBonaExcusatMediumIntrinseceMalum) ∧
  disputatio_3obj_refuted M "I-II.q19.a7"

/-- `I-II.q19.a8` core doctrinal clause: degree of goodness/malice follows intention in objective and intensive measure (`IP-0193`). -/
def clause_q19_a8 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0193_intentio_finis_et_conformitas_voluntati_divinae →
    M.quantitasBonitatisSequensIntentionem ∧
    M.intensioActusPotestSuperaddere) ∧
  disputatio_3obj_refuted M "I-II.q19.a8"

/-- `I-II.q19.a9` core doctrinal clause (non-bijective *Disputatio*): goodness depends on conformity to Divine will (`IP-0193`). -/
def clause_q19_a9 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0193_intentio_finis_et_conformitas_voluntati_divinae →
    M.bonitasVoluntatisConformitasAdDivinam) ∧
  M.disputatioEdge ⟨"I-II.q19.a9"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q19.a9"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q19.a9"⟩ .respondeo .obj3 .directRespondeo ∧
  (∀ r ∈ [LocusDisputationis.res1, .res2, .res3, .res4, .res5],
    ¬ M.disputatioEdge ⟨"I-II.q19.a9"⟩ r .obj2 .refutedPremise) ∧
  (∀ r ∈ [LocusDisputationis.res1, .res2, .res3, .res4, .res5],
    ¬ M.disputatioEdge ⟨"I-II.q19.a9"⟩ r .obj3 .refutedPremise)

/-- `I-II.q19.a10` core doctrinal clause (non-bijective *Disputatio*): formal vs. material conformity to Divine will (`IP-0193`). -/
def clause_q19_a10 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0193_intentio_finis_et_conformitas_voluntati_divinae →
    M.conformitasVoluntatiDivinae .formaliterInRationeVolendi ∧
    ¬ M.conformitasVoluntatiDivinae .materialiterInOmniVolito) ∧
  M.disputatioEdge ⟨"I-II.q19.a10"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q19.a10"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q19.a10"⟩ .respondeo .obj3 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q19.a10"⟩ .res3 .sc1 .qualifiedSedContra ∧
  M.disputatioEdge ⟨"I-II.q19.a10"⟩ .res4 .sc2 .qualifiedSedContra ∧
  M.disputatioEdge ⟨"I-II.q19.a10"⟩ .res5 .sc3 .qualifiedSedContra ∧
  (∀ r ∈ [LocusDisputationis.res1, .res2, .res3, .res4, .res5],
    ¬ M.disputatioEdge ⟨"I-II.q19.a10"⟩ r .obj3 .refutedPremise)

/-- `I-II.q20.a1` core doctrinal clause: priority of interior will vs. matter/circumstances in external act (`IP-0194`). -/
def clause_q20_a1 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0194_unio_actus_interioris_et_exterioris_et_eventus →
    M.bonitasActusExterioris .secundumDebitamMateriamEtCircumstantias ∧
    M.bonitasActusExterioris .secundumOrdinemAdFinem ∧
    M.bonitasExFinePerPriusInVoluntate) ∧
  disputatio_3obj_refuted M "I-II.q20.a1"

/-- `I-II.q20.a2` core doctrinal clause: external act's goodness depends wholly on will as to end, not as to matter (`IP-0194`). -/
def clause_q20_a2 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0194_unio_actus_interioris_et_exterioris_et_eventus →
    ¬ M.totaBonitasExteriorisExVoluntateSimpliciter ∧
    M.bonitasExteriorisExFineTotaliterExVoluntate) ∧
  disputatio_3obj_refuted M "I-II.q20.a2"

/-- `I-II.q20.a3` core doctrinal clause: single goodness when external act has goodness/malice solely from its ordering to the end (`bonitasExFineTantum`), vs. distinct goodness ordered to the will's intention when external act has goodness/malice according to matter and circumstances (`bonitasExMateriaEtCircumstantiis`), grounded in hylomorphic unity (`IP-0194`). -/
def clause_q20_a3 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0194_unio_actus_interioris_et_exterioris_et_eventus →
    M.distinctioActusInteriorisEtExterioris.idemRe .actusInterior .actusExterior ∧
    M.distinctioActusInteriorisEtExterioris.differensRatione .actusInterior .actusExterior ∧
    M.eademBonitasInteriorisEtExterioris .bonitasExFineTantum ∧
    ¬ M.eademBonitasInteriorisEtExterioris .bonitasExMateriaEtCircumstantiis ∧
    M.bonitasExteriorisOrdinataAdIntentionem) ∧
  disputatio_3obj_refuted M "I-II.q20.a3"

/-- `I-II.q20.a4` core doctrinal clause (non-bijective *Disputatio*): external act adds perfection ex materia (`IP-0194`). -/
def clause_q20_a4 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0194_unio_actus_interioris_et_exterioris_et_eventus →
    ¬ M.actusExteriorAdditExFinePerSe ∧
    M.actusExteriorAdditPerfectionemExMateria) ∧
  M.disputatioEdge ⟨"I-II.q20.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q20.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q20.a4"⟩ .respondeo .obj3 .directRespondeo ∧
  (∀ r ∈ [LocusDisputationis.res1, .res2, .res3, .res4, .res5],
    ¬ M.disputatioEdge ⟨"I-II.q20.a4"⟩ r .obj3 .refutedPremise)

/-- `I-II.q20.a5` core doctrinal clause: foreseen / *per se* consequences add to moral weight (`IP-0194`). -/
def clause_q20_a5 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0194_unio_actus_interioris_et_exterioris_et_eventus →
    M.eventusSequensAdditBonitatemVelMalitiam .praecogitatusVelPerSe ∧
    ¬ M.eventusSequensAdditBonitatemVelMalitiam .nonPraecogitatusEtPerAccidens) ∧
  M.disputatioEdge ⟨"I-II.q20.a5"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q20.a5"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q20.a5"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q20.a5"⟩ .res4 .obj4 .refutedPremise

/-- `I-II.q20.a6` core doctrinal clause: one moral act cannot be both good and evil, though one natural motion may (`IP-0194`). -/
def clause_q20_a6 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0194_unio_actus_interioris_et_exterioris_et_eventus →
    ¬ M.idemActusMoralisSimulBonusEtMalus ∧
    M.unusMotusNaturalisPluresActusMorales) ∧
  disputatio_3obj_refuted M "I-II.q20.a6"

/-- `I-II.q21.a1` core doctrinal clause: good/evil human act has ratio of rectitude/sin (`IP-0195`). -/
def clause_q21_a1 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0195_rectitudo_culpa_et_meritum_secundum_iustitiam →
    M.subiacetOrdiniMorali .actusHumanus ∧
    ¬ M.subiacetOrdiniMorali .actusHominis ∧
    M.malumLatiusQuamPeccatum ∧
    M.actusHumanusBonusRectusMalusPeccatum) ∧
  M.disputatioEdge ⟨"I-II.q21.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q21.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q21.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q21.a2` core doctrinal clause: good/evil human act deserves praise/blame (`IP-0195`). -/
def clause_q21_a2 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0195_rectitudo_culpa_et_meritum_secundum_iustitiam →
    M.peccatumLatiusQuamCulpa ∧
    M.actusHumanusLaudabilisVelCulpabilis) ∧
  M.disputatioEdge ⟨"I-II.q21.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q21.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q21.a2"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q21.a3` core doctrinal clause: merit/demerit grounded in justice and alterity (`IP-0195`). -/
def clause_q21_a3 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0195_rectitudo_culpa_et_meritum_secundum_iustitiam →
    M.relatioMeritiEtIustitiae.ipsaResIusta () ∧
    M.relatioMeritiEtIustitiae.estAlteritas () ∧
    M.actusHumanusHabetMeritumVelDemeritum) ∧
  disputatio_3obj_refuted M "I-II.q21.a3"

/-- `I-II.q21.a4` core doctrinal clause (non-bijective *Disputatio*): merit/demerit before God (`IP-0195`). -/
def clause_q21_a4 (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0195_rectitudo_culpa_et_meritum_secundum_iustitiam →
    M.actusHumanusMeritoriusApudDeum) ∧
  M.disputatioEdge ⟨"I-II.q21.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q21.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q21.a4"⟩ .res3 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q21.a4"⟩ .res3 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q21.a4"⟩ .res3 .obj3 .refutedPremise

/-! ## Master Cluster Body (`RespondeoBody`) -/

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 20 articles of
`ST I-II, qq. 19-21` together with explicit `IP-0191..IP-0195` bridge premises and full
bijective and non-bijective *Disputatio* soundness.
Negating any individual conjunct yields a counterfeit-satisfiable mutant (`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q19_Q21_DeActibusHumanisState) : Prop :=
  allNonPhysicalIP M.ip ∧
  clause_q19_a1 M ∧
  clause_q19_a2 M ∧
  clause_q19_a3 M ∧
  clause_q19_a4 M ∧
  clause_q19_a5 M ∧
  clause_q19_a6 M ∧
  clause_q19_a7 M ∧
  clause_q19_a8 M ∧
  clause_q19_a9 M ∧
  clause_q19_a10 M ∧
  clause_q20_a1 M ∧
  clause_q20_a2 M ∧
  clause_q20_a3 M ∧
  clause_q20_a4 M ∧
  clause_q20_a5 M ∧
  clause_q20_a6 M ∧
  clause_q21_a1 M ∧
  clause_q21_a2 M ∧
  clause_q21_a3 M ∧
  clause_q21_a4 M

/-! ## Question 19: De bonitate et malitia interioris actus voluntatis (`I-II.q19.a1` – `I-II.q19.a10`) -/

/--
@provenance st_id="I-II.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "PerSe", "Esse"]
@english_summary "Good and evil are essential (per se) differences of the act of the will because the will's act receives its moral species from its object as natural substances receive species from form (IP-0191). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q19_a1 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.bonitasMalitiaDifferentiaEssentialisVoluntatis ∧
    M.bonitasVoluntatisExObiecto ∧
    M.disputatioEdge ⟨"I-II.q19.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q19.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q19.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1
  have ⟨hDiff, hOb⟩ := hCore hIP
  exact ⟨hDiff, hOb, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q19.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "Accidens", "Simpliciter", "SecundumQuid"]
@english_summary "The goodness of the will depends on the object alone essentially (secundum quid exObiectoEssentialiter), not simpliciter, because accidental circumstances also contribute secondary moral goodness (IP-0191). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q19_a2 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    ¬ M.bonitasExSoloObiecto.simpliciter () ∧
    M.bonitasExSoloObiecto.secundumQuid .exObiectoEssentialiter () ∧
    ¬ M.bonitasExSoloObiecto.secundumQuid .exCircumstantiisAccidentaliter () ∧
    M.bonitasExCircumstantiisAccidentaliter ∧
    M.disputatioEdge ⟨"I-II.q19.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q19.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q19.a2"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.1
  have ⟨hNSimp, hEss, hNAcc, hCirc⟩ := hCore hIP
  have hDist :=
    distinguo_simpliciter_secundumQuid M.bonitasExSoloObiecto () .exObiectoEssentialiter hNSimp hEss
  exact ⟨hDist.1, hDist.2, hNAcc, hCirc, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q19.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Because the goodness of the will depends properly on its object and the object is apprehended and proposed to the will by reason (Ratio), the goodness of the will depends on reason (IP-0191). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q19_a3 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.obiectumVoluntatisProponiturARatione ∧
    M.bonitasVoluntatisDependetExRatione ∧
    M.disputatioEdge ⟨"I-II.q19.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q19.a3"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q19.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.1
  have ⟨hProp, hDep⟩ := hCore hIP
  exact ⟨hProp, hDep, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q19.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "LexAeterna", "Lex"]
@english_summary "Because human reason is a subordinate, measured rule governed by Divine Reason, the goodness of the human will depends far more on the eternal law (LexAeterna) than on human reason (IP-0191). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q19_a4 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.ratioHumanaRegulaturALegeAeterna ∧
    M.bonitasVoluntatisDependetPlusExLegeAeterna ∧
    disputatio_3obj_refuted M "I-II.q19.a4" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1
  have ⟨hReg, hPlus⟩ := hCore hIP
  exact ⟨hReg, hPlus, hDisp⟩

/--
@provenance st_id="I-II.q19.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conscientia", "Ratio", "PerAccidens"]
@english_summary "Since conscience is a dictate of reason applying knowledge to a particular act, the will is always evil when it acts at variance with even an erring reason or conscience (IP-0192). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q19_a5 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.conscientiaEstDictamenRationis ∧
    M.voluntasContraRationemErrantemEstMala ∧
    disputatio_3obj_refuted M "I-II.q19.a5" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.1
  have ⟨hCon, hMal⟩ := hCore hIP
  exact ⟨hCon, hMal, hDisp⟩

/--
@provenance st_id="I-II.q19.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conscientia", "Ratio", "Lex"]
@english_summary "By bonum ex integra causa, malum ex quocumque defectu, abiding by erring reason excuses and leaves the will good only under involuntary invincible ignorance of a circumstance, not under voluntary or legal ignorance (IP-0192). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q19_a6 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.bonumExIntegraCausaMalumExQuocumqueDefectu ∧
    M.concordiaCumRationeErranteExcusat .ignorantiaInvincibilisCircumstantiae ∧
    ¬ M.concordiaCumRationeErranteExcusat .ignorantiaVoluntariaVelIuris ∧
    disputatio_3obj_refuted M "I-II.q19.a6" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.1
  have ⟨hInt, hInv, hVol⟩ := hCore hIP
  exact ⟨hInt, hInv, hVol, hDisp⟩

/--
@provenance st_id="I-II.q19.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "Ratio", "ActusHumanus"]
@english_summary "The goodness of the will in willing means depends on the intention of the end, yet a good intention never excuses an intrinsically evil means (IP-0193). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q19_a7 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.bonitasMediorumDependetExIntentioneFinis ∧
    ¬ M.intentioBonaExcusatMediumIntrinseceMalum ∧
    disputatio_3obj_refuted M "I-II.q19.a7" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.1
  have ⟨hDep, hNoExc⟩ := hCore hIP
  exact ⟨hDep, hNoExc, hDisp⟩

/--
@provenance st_id="I-II.q19.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "ActusHumanus"]
@english_summary "The degree of goodness or malice in the will tracks the degree of good or evil in the intention both by objective magnitude of the intended end and by intensive intensity of the act (IP-0193). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q19_a8 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.quantitasBonitatisSequensIntentionem ∧
    M.intensioActusPotestSuperaddere ∧
    disputatio_3obj_refuted M "I-II.q19.a8" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.1
  have ⟨hQuant, hInt⟩ := hCore hIP
  exact ⟨hQuant, hInt, hDisp⟩

/--
@provenance st_id="I-II.q19.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "BonumCommune"]
@english_summary "Because the ultimate end of the human will is God, the goodness of the human will depends on its conformity to the Divine will (IP-0193). Non-bijective Disputatio: RES_1 refutes OBJ_1 while OBJ_2 and OBJ_3 are answered directly in the Respondeo. [RES_1->OBJ_1:REFUTED_PREMISE; DirectResp:OBJ_2,OBJ_3]"
-/
theorem thm_I_II_q19_a9 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.bonitasVoluntatisConformitasAdDivinam ∧
    M.disputatioEdge ⟨"I-II.q19.a9"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q19.a9"⟩ .respondeo .obj2 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q19.a9"⟩ .respondeo .obj3 .directRespondeo ∧
    (∀ r ∈ [LocusDisputationis.res1, .res2, .res3, .res4, .res5],
      ¬ M.disputatioEdge ⟨"I-II.q19.a9"⟩ r .obj2 .refutedPremise) ∧
    (∀ r ∈ [LocusDisputationis.res1, .res2, .res3, .res4, .res5],
      ¬ M.disputatioEdge ⟨"I-II.q19.a9"⟩ r .obj3 .refutedPremise) := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hD2, hD3, hN2, hN3⟩ := hB.2.2.2.2.2.2.2.2.2.1
  exact ⟨hCore hIP, hR1, hD2, hD3, hN2, hN3⟩

/--
@provenance st_id="I-II.q19.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "BonumCommune", "Intentio"]
@english_summary "Good human willing requires conformity to the Divine will formally in the universal ratio of the common good, not materially in every particular volitum (IP-0193). Non-bijective Disputatio: 3 OBJ, 3 SC, 5 RES where RES_1 and RES_2 refute OBJ_1 and OBJ_2, OBJ_3 is answered directly in the Respondeo, and RES_3, RES_4, RES_5 qualify SC_1, SC_2, SC_3. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; DirectResp:OBJ_3; RES_3->SC_1:QUALIFIED_SED_CONTRA; RES_4->SC_2:QUALIFIED_SED_CONTRA; RES_5->SC_3:QUALIFIED_SED_CONTRA]"
-/
theorem thm_I_II_q19_a10 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.conformitasVoluntatiDivinae .formaliterInRationeVolendi ∧
    ¬ M.conformitasVoluntatiDivinae .materialiterInOmniVolito ∧
    M.disputatioEdge ⟨"I-II.q19.a10"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q19.a10"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q19.a10"⟩ .respondeo .obj3 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q19.a10"⟩ .res3 .sc1 .qualifiedSedContra ∧
    M.disputatioEdge ⟨"I-II.q19.a10"⟩ .res4 .sc2 .qualifiedSedContra ∧
    M.disputatioEdge ⟨"I-II.q19.a10"⟩ .res5 .sc3 .qualifiedSedContra ∧
    (∀ r ∈ [LocusDisputationis.res1, .res2, .res3, .res4, .res5],
      ¬ M.disputatioEdge ⟨"I-II.q19.a10"⟩ r .obj3 .refutedPremise) := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hR2, hD3, hR3, hR4, hR5, hN3⟩ := hB.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hForm, hNMat⟩ := hCore hIP
  exact ⟨hForm, hNMat, hR1, hR2, hD3, hR3, hR4, hR5, hN3⟩

/-! ## Question 20: De bonitate et malitia exteriorum actuum humanorum (`I-II.q20.a1` – `I-II.q20.a6`) -/

/--
@provenance st_id="I-II.q20.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ratio", "Intentio"]
@english_summary "External actions possess twofold goodness or malice: from due matter and circumstances (apprehended by reason) and from order to the end, the latter belonging per prius to the interior act of the will (IP-0194). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q20_a1 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.bonitasActusExterioris .secundumDebitamMateriamEtCircumstantias ∧
    M.bonitasActusExterioris .secundumOrdinemAdFinem ∧
    M.bonitasExFinePerPriusInVoluntate ∧
    disputatio_3obj_refuted M "I-II.q20.a1" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hMat, hFin, hPri⟩ := hCore hIP
  exact ⟨hMat, hFin, hPri, hDisp⟩

/--
@provenance st_id="I-II.q20.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ratio", "Simpliciter"]
@english_summary "The whole goodness of an external action does not depend on the will simpliciter (since due matter and circumstances depend on reason), though its goodness ex fine depends wholly on the will (IP-0194). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q20_a2 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    ¬ M.totaBonitasExteriorisExVoluntateSimpliciter ∧
    M.bonitasExteriorisExFineTotaliterExVoluntate ∧
    disputatio_3obj_refuted M "I-II.q20.a2" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hNSimp, hFin⟩ := hCore hIP
  exact ⟨hNSimp, hFin, hDisp⟩

/--
@provenance st_id="I-II.q20.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "IdemRe", "DifferensRatione", "Intentio"]
@english_summary "When the external act has goodness or malice solely from its ordering to the end (bonitasExFineTantum), interior and exterior acts have a single goodness; when considered in itself according to matter and circumstances (bonitasExMateriaEtCircumstantiis), the external act's goodness is distinct from the will's intention yet ordered to it (IP-0194). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q20_a3 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.distinctioActusInteriorisEtExterioris.idemRe .actusInterior .actusExterior ∧
    M.distinctioActusInteriorisEtExterioris.differensRatione .actusInterior .actusExterior ∧
    M.eademBonitasInteriorisEtExterioris .bonitasExFineTantum ∧
    ¬ M.eademBonitasInteriorisEtExterioris .bonitasExMateriaEtCircumstantiis ∧
    M.bonitasExteriorisOrdinataAdIntentionem ∧
    disputatio_3obj_refuted M "I-II.q20.a3" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hIdem, hDiff, hFin, hMat, hOrd⟩ := hCore hIP
  exact ⟨hIdem, hDiff, hFin, hMat, hOrd, hDisp⟩

/--
@provenance st_id="I-II.q20.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Esse", "PerSe"]
@english_summary "On the part of the end, external execution does not per se add goodness unless the will is intensified, yet on the part of matter it adds moral perfection as the terminus of the will's act (IP-0194). Non-bijective Disputatio: RES_1..RES_2 refute OBJ_1..OBJ_2 while OBJ_3 is answered directly in Respondeo. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; DirectResp:OBJ_3]"
-/
theorem thm_I_II_q20_a4 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    ¬ M.actusExteriorAdditExFinePerSe ∧
    M.actusExteriorAdditPerfectionemExMateria ∧
    M.disputatioEdge ⟨"I-II.q20.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q20.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q20.a4"⟩ .respondeo .obj3 .directRespondeo ∧
    (∀ r ∈ [LocusDisputationis.res1, .res2, .res3, .res4, .res5],
      ¬ M.disputatioEdge ⟨"I-II.q20.a4"⟩ r .obj3 .refutedPremise) := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hR1, hR2, hD3, hN3⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hNFin, hMat⟩ := hCore hIP
  exact ⟨hNFin, hMat, hR1, hR2, hD3, hN3⟩

/--
@provenance st_id="I-II.q20.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Accidens", "SecundumQuid"]
@english_summary "Foreseen or per se (ut in pluribus) consequences increase the goodness or malice of an external action, whereas unforeseen per accidens events do not (IP-0194). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q20_a5 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.eventusSequensAdditBonitatemVelMalitiam .praecogitatusVelPerSe ∧
    ¬ M.eventusSequensAdditBonitatemVelMalitiam .nonPraecogitatusEtPerAccidens ∧
    M.disputatioEdge ⟨"I-II.q20.a5"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q20.a5"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q20.a5"⟩ .res3 .obj3 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q20.a5"⟩ .res4 .obj4 .refutedPremise := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hPerSe, hNPerAcc⟩ := hCore hIP
  exact ⟨hPerSe, hNPerAcc, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I-II.q20.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "ActusHumanus", "Intentio"]
@english_summary "One and the same moral act cannot be simultaneously good and evil, though one continuous natural motion (Motus) can ground multiple distinct moral acts ordered to different ends (IP-0194). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q20_a6 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    ¬ M.idemActusMoralisSimulBonusEtMalus ∧
    M.unusMotusNaturalisPluresActusMorales ∧
    disputatio_3obj_refuted M "I-II.q20.a6" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hNSim, hMot⟩ := hCore hIP
  exact ⟨hNSim, hMot, hDisp⟩

/-! ## Question 21: De consequentiis actuum humanorum (`I-II.q21.a1` – `I-II.q21.a4`) -/

/--
@provenance st_id="I-II.q21.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "Ratio", "LexAeterna", "SecundumQuid"]
@english_summary "Although evil is wider than sin, every deliberate human act (actusHumanus, distinct from actusHominis) is right insofar as good and sinful insofar as evil by conformity or deviation from reason and eternal law (IP-0195). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q21_a1 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.subiacetOrdiniMorali .actusHumanus ∧
    ¬ M.subiacetOrdiniMorali .actusHominis ∧
    M.malumLatiusQuamPeccatum ∧
    M.actusHumanusBonusRectusMalusPeccatum ∧
    M.disputatioEdge ⟨"I-II.q21.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q21.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q21.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hHum, hHom, hLat, hRec⟩ := hCore hIP
  exact ⟨hHum, hHom, hLat, hRec, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q21.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "SecundumQuid", "Virtus"]
@english_summary "Although sin is wider than culpa (blame), a human act is voluntary and in the agent's power and thus deserves praise when good and blame when evil (IP-0195). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q21_a2 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.peccatumLatiusQuamCulpa ∧
    M.actusHumanusLaudabilisVelCulpabilis ∧
    M.disputatioEdge ⟨"I-II.q21.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q21.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q21.a2"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hLat, hCul⟩ := hCore hIP
  exact ⟨hLat, hCul, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q21.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "BonumCommune", "Persona", "ActusHumanus"]
@english_summary "Merit and demerit presuppose justice (ipsaResIusta) and alterity (estAlteritas), so a good or evil human act acquires merit or demerit insofar as it is ordered to another person or the common good (IP-0195). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q21_a3 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.relatioMeritiEtIustitiae.ipsaResIusta () ∧
    M.relatioMeritiEtIustitiae.estAlteritas () ∧
    M.actusHumanusHabetMeritumVelDemeritum ∧
    disputatio_3obj_refuted M "I-II.q21.a3" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hIus, hAlt, hMer⟩ := hCore hIP
  exact ⟨hIus, hAlt, hMer, hDisp⟩

/--
@provenance st_id="I-II.q21.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "BonumCommune", "Persona", "ActusHumanus"]
@english_summary "A good or evil human act is meritorious or demeritorious before God (apud Deum) insofar as God is the ultimate end and governor of the common good of the entire universe (IP-0195). Non-bijective Disputatio: RES_3 resolves OBJ_1, OBJ_2, and OBJ_3 together. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_1,OBJ_2,OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q21_a4 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.actusHumanusMeritoriusApudDeum ∧
    M.disputatioEdge ⟨"I-II.q21.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q21.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q21.a4"⟩ .res3 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q21.a4"⟩ .res3 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q21.a4"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hR31, hR32, hR33⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
  exact ⟨hCore hIP, hR1, hR2, hR31, hR32, hR33⟩

/-! ## Landmark Non-Bijective Disputatio & Cluster Certificates -/

/--
Landmark certificate bundling all four non-bijective *Disputatio* resolutions in
`I_II_Q19_Q21_DeActibusHumanis`: `I-II.q19.a9` (`DirectResp:OBJ_2,OBJ_3`),
`I-II.q19.a10` (`DirectResp:OBJ_3`, `RES_3..5->SC_1..3:QUALIFIED_SED_CONTRA`),
`I-II.q20.a4` (`DirectResp:OBJ_3`), and `I-II.q21.a4` (`RES_3->OBJ_1,OBJ_2,OBJ_3`).
-/
theorem disputatio_non_bijective_all_4 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    (M.disputatioEdge ⟨"I-II.q19.a9"⟩ .respondeo .obj2 .directRespondeo ∧
      M.disputatioEdge ⟨"I-II.q19.a9"⟩ .respondeo .obj3 .directRespondeo) ∧
    (M.disputatioEdge ⟨"I-II.q19.a10"⟩ .respondeo .obj3 .directRespondeo ∧
      M.disputatioEdge ⟨"I-II.q19.a10"⟩ .res3 .sc1 .qualifiedSedContra ∧
      M.disputatioEdge ⟨"I-II.q19.a10"⟩ .res4 .sc2 .qualifiedSedContra ∧
      M.disputatioEdge ⟨"I-II.q19.a10"⟩ .res5 .sc3 .qualifiedSedContra) ∧
    M.disputatioEdge ⟨"I-II.q20.a4"⟩ .respondeo .obj3 .directRespondeo ∧
    (M.disputatioEdge ⟨"I-II.q21.a4"⟩ .res3 .obj1 .refutedPremise ∧
      M.disputatioEdge ⟨"I-II.q21.a4"⟩ .res3 .obj2 .refutedPremise ∧
      M.disputatioEdge ⟨"I-II.q21.a4"⟩ .res3 .obj3 .refutedPremise) := by
  obtain ⟨_, _, h9_d2, h9_d3, _⟩ := thm_I_II_q19_a9 M hB
  obtain ⟨_, _, _, _, h10_d3, h10_sc1, h10_sc2, h10_sc3, _⟩ := thm_I_II_q19_a10 M hB
  obtain ⟨_, _, _, _, h20_d3, _⟩ := thm_I_II_q20_a4 M hB
  have h21_4 := thm_I_II_q21_a4 M hB
  exact ⟨⟨h9_d2, h9_d3⟩,
         ⟨h10_d3, h10_sc1, h10_sc2, h10_sc3⟩,
         h20_d3,
         ⟨h21_4.2.2.2.1, h21_4.2.2.2.2.1, h21_4.2.2.2.2.2⟩⟩

/-- Aggregate certificate tying all 20 article theorems of `I_II_Q19_Q21_DeActibusHumanis` together. -/
theorem thm_cluster_all_20 (M : I_II_Q19_Q21_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.bonitasVoluntatisExObiecto ∧
    (¬ M.bonitasExSoloObiecto.simpliciter () ∧
      M.bonitasExSoloObiecto.secundumQuid .exObiectoEssentialiter ()) ∧
    M.bonitasVoluntatisDependetExRatione ∧
    M.bonitasVoluntatisDependetPlusExLegeAeterna ∧
    M.voluntasContraRationemErrantemEstMala ∧
    (M.concordiaCumRationeErranteExcusat .ignorantiaInvincibilisCircumstantiae ∧
      ¬ M.concordiaCumRationeErranteExcusat .ignorantiaVoluntariaVelIuris) ∧
    (M.bonitasMediorumDependetExIntentioneFinis ∧
      ¬ M.intentioBonaExcusatMediumIntrinseceMalum) ∧
    M.quantitasBonitatisSequensIntentionem ∧
    M.bonitasVoluntatisConformitasAdDivinam ∧
    (M.conformitasVoluntatiDivinae .formaliterInRationeVolendi ∧
      ¬ M.conformitasVoluntatiDivinae .materialiterInOmniVolito) ∧
    M.bonitasExFinePerPriusInVoluntate ∧
    (¬ M.totaBonitasExteriorisExVoluntateSimpliciter ∧
      M.bonitasExteriorisExFineTotaliterExVoluntate) ∧
    (M.distinctioActusInteriorisEtExterioris.idemRe .actusInterior .actusExterior ∧
      M.distinctioActusInteriorisEtExterioris.differensRatione .actusInterior .actusExterior ∧
      M.eademBonitasInteriorisEtExterioris .bonitasExFineTantum ∧
      ¬ M.eademBonitasInteriorisEtExterioris .bonitasExMateriaEtCircumstantiis ∧
      M.bonitasExteriorisOrdinataAdIntentionem) ∧
    (¬ M.actusExteriorAdditExFinePerSe ∧
      M.actusExteriorAdditPerfectionemExMateria) ∧
    (M.eventusSequensAdditBonitatemVelMalitiam .praecogitatusVelPerSe ∧
      ¬ M.eventusSequensAdditBonitatemVelMalitiam .nonPraecogitatusEtPerAccidens) ∧
    (¬ M.idemActusMoralisSimulBonusEtMalus ∧
      M.unusMotusNaturalisPluresActusMorales) ∧
    (M.subiacetOrdiniMorali .actusHumanus ∧
      ¬ M.subiacetOrdiniMorali .actusHominis ∧
      M.actusHumanusBonusRectusMalusPeccatum) ∧
    M.actusHumanusLaudabilisVelCulpabilis ∧
    M.actusHumanusHabetMeritumVelDemeritum ∧
    M.actusHumanusMeritoriusApudDeum := by
  exact ⟨(thm_I_II_q19_a1 M hB).2.1,
         ⟨(thm_I_II_q19_a2 M hB).1, (thm_I_II_q19_a2 M hB).2.1⟩,
         (thm_I_II_q19_a3 M hB).2.1,
         (thm_I_II_q19_a4 M hB).2.1,
         (thm_I_II_q19_a5 M hB).2.1,
         ⟨(thm_I_II_q19_a6 M hB).2.1, (thm_I_II_q19_a6 M hB).2.2.1⟩,
         ⟨(thm_I_II_q19_a7 M hB).1, (thm_I_II_q19_a7 M hB).2.1⟩,
         (thm_I_II_q19_a8 M hB).1,
         (thm_I_II_q19_a9 M hB).1,
         ⟨(thm_I_II_q19_a10 M hB).1, (thm_I_II_q19_a10 M hB).2.1⟩,
         (thm_I_II_q20_a1 M hB).2.2.1,
         ⟨(thm_I_II_q20_a2 M hB).1, (thm_I_II_q20_a2 M hB).2.1⟩,
         ⟨(thm_I_II_q20_a3 M hB).1, (thm_I_II_q20_a3 M hB).2.1,
           (thm_I_II_q20_a3 M hB).2.2.1, (thm_I_II_q20_a3 M hB).2.2.2.1,
           (thm_I_II_q20_a3 M hB).2.2.2.2.1⟩,
         ⟨(thm_I_II_q20_a4 M hB).1, (thm_I_II_q20_a4 M hB).2.1⟩,
         ⟨(thm_I_II_q20_a5 M hB).1, (thm_I_II_q20_a5 M hB).2.1⟩,
         ⟨(thm_I_II_q20_a6 M hB).1, (thm_I_II_q20_a6 M hB).2.1⟩,
         ⟨(thm_I_II_q21_a1 M hB).1, (thm_I_II_q21_a1 M hB).2.1, (thm_I_II_q21_a1 M hB).2.2.2.1⟩,
         (thm_I_II_q21_a2 M hB).2.1,
         (thm_I_II_q21_a3 M hB).2.2.1,
         (thm_I_II_q21_a4 M hB).1⟩

end FormalSumma.Adjudicated.I_II_Q19_Q21_DeActibusHumanis
