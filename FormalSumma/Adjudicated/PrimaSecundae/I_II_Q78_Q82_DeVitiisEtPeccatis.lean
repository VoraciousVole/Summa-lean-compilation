import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.I_II_Q78_Q82_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "Esse", "Ratio", "PerSe", "Conveniens", "Habitus", "Natura", "SecundumSe", "Motus", "Iustitia", "Ens", "Gratia", "Voluntarium", "Persona", "Essentia", "PerAccidens", "SecundumQuid", "IdemRe", "DifferensRatione", "ActusPurus", "ActusHumanus", "ActusHominis", "GradusEntis", "AnalogiaEntis", "NecessariumAbsolute", "Possibile"]
@english_summary "Adjudicated Stage 2 formalization of Summa Theologiae Prima Secundae, Questions 78-82 (I_II_Q78_Q82_DeVitiisEtPeccatis, 21 articles): Sin from Certain Malice (q. 78), External Cause of Sin on God's Part (q. 79), Diabolical Temptation (q. 80), Transmission of Original Sin by Origin (q. 81), and Essence of Original Sin (q. 82). Imports Kernel interfaces and ImplicitPremisesI_II_Q78_Q82_DeVitiisEtPeccatis (IP-0781..IP-0785), explicitly models all 4 non-bijective Disputatio articles (I-II.q78.a3, I-II.q79.a4, I-II.q80.a2, I-II.q81.a3), and exposes open Prop fields for mutant verification."
-/

namespace FormalSumma.Adjudicated.I_II_Q78_Q82_DeVitiisEtPeccatis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q78_Q82_DeVitiisEtPeccatis

/-! ## Adjudicated Cluster Vocabulary -/

/-- Respectus qualifying how evil is willed in sinning *ex certa malitia* (`ST I-II, q. 78, a. 1`). -/
inductive RespectusMalitiae where
  | perSeUtObiectumPrimarium
  | perAccidensPropterBonumTemporaleConiunctum
  deriving DecidableEq, Repr

/-- Mode in which one possessing a vicious habit commits a sin (`ST I-II, q. 78, a. 2`). -/
inductive ModusPeccandiHabentisHabit where
  | exIpsoHabitu
  | habensHabitummSedExPassioneVelIgnorantia
  deriving DecidableEq, Repr

/-- Aspect under which spiritual blindness and hardness of heart relate to divine causality (`ST I-II, q. 79, a. 3`). -/
inductive RespectusExcaecationis where
  | motusMentisAdhaerentisMalo
  | substractioGratiaeIusta
  deriving DecidableEq, Repr

/-- Ordering of divine *substractio gratiae* relative to predestined vs. reprobate (`ST I-II, q. 79, a. 4`). -/
inductive OrdoSalutisReproborum where
  | praedestinatiAdSalutem
  | reprobiAdManifestationemIustitiae
  deriving DecidableEq, Repr

/-- Respectus qualifying voluntariness of original sin (`ST I-II, q. 81, a. 1`). -/
inductive RespectusVoluntariiOriginis where
  | secundumPersonamProli
  | secundumRationemNaturaeInCapite
  deriving DecidableEq, Repr

/-- Sense of *habitus* applicable to original sin (`ST I-II, q. 82, a. 1`). -/
inductive GenusHabitusOriginale where
  | habitusOperativus
  | habitudoInordinataNaturae
  deriving DecidableEq, Repr

/-- Formal vs. material aspect of original sin (`ST I-II, q. 82, a. 3`). -/
inductive AspectusPeccatiOriginalis where
  | privatioIustitiaeOriginalisFormalis
  | concupiscentiaHabitualisMaterialis
  deriving DecidableEq, Repr

/-- Structural loci within an article's Scholastic *Disputatio* (including direct Respondeo and Sed Contra resolution). -/
inductive LocusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  | sc1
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
  | qualifiedSedContra
  | directRespondeo
  deriving DecidableEq, Repr

/-! ## Canonical Adjudicated State -/

/--
Open, universe-free carrier state for cluster `I_II_Q78_Q82_DeVitiisEtPeccatis`.
Every doctrinal thesis is exposed as an independent `Prop` field (or Kernel `Prop`-valued
predicate) alongside `ip : ImplicitPremisesI_II_Q78_Q82_DeVitiisEtPeccatis`, enabling
faithful instantiation over `Ω₀` and single-field counterfactual mutant refutation.
-/
structure I_II_Q78_Q82_DeVitiisEtPeccatisState where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-0781`..`IP-0785`). -/
  ip : ImplicitPremisesI_II_Q78_Q82_DeVitiisEtPeccatis
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Q78 aa. 1-4: Sin from certain malice
  homoPotestPeccareExCertaMalitia                 : Prop
  malumEligiturInMalitia                          : QualifiedPred Unit RespectusMalitiae
  malitiaPraefertBonumCommutabileBonoSpirituali   : Prop
  peccansExHabituPeccatExMalitia                  : ModusPeccandiHabentisHabit → Prop
  peccansExMalitiaSemperExHabitu                  : Prop
  malitiaSineHabituPerDispositionemVelRemotionem  : Prop
  malitiaGraviusPassioneSecundumSe                : Prop
  malitiaCorruptioPrincipiiInFine                 : Prop
  -- Q79 aa. 1-4: God and the cause of sin
  deusEstCausaPeccati                             : Prop
  deusNonTeneturImpedireOmnePeccatum              : Prop
  actusPeccatiEsseEtDeformitas                    : DistinctioReEtRatione Bool
  actusPeccatiADeoQuoadEsse                       : Prop
  deformitasPeccatiExLiberoArbitrioNonADeo        : Prop
  deusCausaExcaecationis                          : QualifiedPred Unit RespectusExcaecationis
  substractioOrdinaturAdSalutem                   : OrdoSalutisReproborum → Prop
  peccatumPerSeOrdinaturAdDamnationem             : Prop
  -- Q80 aa. 1-4: The devil as cause of sin
  diabolusDirecteCausaPeccati                     : Prop
  diabolusIndirectePerModumSuadentis              : Prop
  motioInteriorVoluntatisSoliDeoEtVoluntati       : Prop
  diabolusMovetDirecteIntellectum                 : Prop
  diabolusPersuadetInteriusPerPhantasmataEtPassiones : Prop
  diabolusInducitNecessitatemPeccandi             : Prop
  ligatioTotalisRationisExcluditPeccatumActumHumanum : Prop
  diabolusCausaOccasionalisOmniumPeccatorum       : Prop
  omniaPeccataExImmediataSuggestioneDiaboli       : Prop
  -- Q81 aa. 1-5: Transmission of original sin by origin
  primumPeccatumDerivaturPerOriginem              : Prop
  voluntariumPeccatiOriginalis                    : QualifiedPred Unit RespectusVoluntariiOriginis
  aliaPeccataParentumDerivataPerOriginem          : Prop
  aliaPeccataSuntActusPersonaeNonNaturae          : Prop
  peccatumOriginaleAdOmnesPerViamSeminis          : Prop
  christusImmunisAPeccatoOriginali                : Prop
  formatusMiraculoseExCarneContrahitOriginale     : Prop
  transmissioExigitRationemSeminalemActivam       : Prop
  siSolaFeminaPeccassetNonTransmitteretur         : Prop
  siSolusVirPeccassetTransmitteretur            : Prop
  -- Q82 aa. 1-4: Essence of original sin
  peccatumOriginaleEstHabitus                     : GenusHabitusOriginale → Prop
  unumTantumOriginaleInUnoHomine                  : Prop
  unitasExUnicoPrincipioSubiectionisAdDeum        : Prop
  elementaPeccatiOriginalis                       : DistinctioReEtRatione AspectusPeccatiOriginalis
  originaleFormaliterPrivatioMaterialiterConcupiscentia : Prop
  originaleAequaliterInOmnibus                    : Prop
  privatioTotiusNonRecipitMagisEtMinus            : Prop
  inequalitasComplexionisEstPerAccidens           : Prop

/-! ## Shared IP & Disputatio Pattern Helpers -/

/-- Conjunction of all five non-physical bridge premises (`IP-0781`..`IP-0785`). -/
def allCoreIP (ip : ImplicitPremisesI_II_Q78_Q82_DeVitiisEtPeccatis) : Prop :=
  ip.ip_0781_malitia_electio_boni_minoris_et_corruptio_principii ∧
  ip.ip_0782_actus_peccati_a_deo_defectus_a_creatura_et_substractio ∧
  ip.ip_0783_motio_interior_voluntatis_soli_deo_et_persuasio_diaboli ∧
  ip.ip_0784_natura_communis_ex_adam_et_traductio_seminalis ∧
  ip.ip_0785_peccatum_originale_habitudo_naturae_et_unitas_privationis

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-! ## Article-Level Clauses Composing `RespondeoBody` -/

/-- `I-II.q78.a1` core doctrinal clause: sinning *ex certa malitia* chooses a lesser good with spiritual deformity (`IP-0781`). -/
def clause_q78_a1 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0781_malitia_electio_boni_minoris_et_corruptio_principii →
    M.homoPotestPeccareExCertaMalitia ∧
    ¬ M.malumEligiturInMalitia.simpliciter () ∧
    ¬ M.malumEligiturInMalitia.secundumQuid .perSeUtObiectumPrimarium () ∧
    M.malumEligiturInMalitia.secundumQuid .perAccidensPropterBonumTemporaleConiunctum () ∧
    M.malitiaPraefertBonumCommutabileBonoSpirituali) ∧
  M.disputatioEdge ⟨"I-II.q78.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q78.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q78.a1"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q78.a2` core doctrinal clause: sinning *ex habitu* entails malice, unlike incidental sins of a habit-possessor (`IP-0781`). -/
def clause_q78_a2 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0781_malitia_electio_boni_minoris_et_corruptio_principii →
    M.peccansExHabituPeccatExMalitia .exIpsoHabitu ∧
    ¬ M.peccansExHabituPeccatExMalitia .habensHabitummSedExPassioneVelIgnorantia) ∧
  M.disputatioEdge ⟨"I-II.q78.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q78.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q78.a2"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q78.a3` core doctrinal clause (non-bijective *Disputatio*): one can sin *ex certa malitia* without habit (`IP-0781`). -/
def clause_q78_a3 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0781_malitia_electio_boni_minoris_et_corruptio_principii →
    ¬ M.peccansExMalitiaSemperExHabitu ∧
    M.malitiaSineHabituPerDispositionemVelRemotionem) ∧
  M.disputatioEdge ⟨"I-II.q78.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q78.a3"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q78.a3"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q78.a3"⟩ .res4 .sc1 .qualifiedSedContra

/-- `I-II.q78.a4` core doctrinal clause: sinning from malice is *secundum se* more grievous than from passion (`IP-0781`). -/
def clause_q78_a4 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0781_malitia_electio_boni_minoris_et_corruptio_principii →
    M.malitiaGraviusPassioneSecundumSe ∧
    M.malitiaCorruptioPrincipiiInFine) ∧
  disputatio_3obj_refuted M "I-II.q78.a4"

/-- `I-II.q79.a1` core doctrinal clause: God is in no way the cause of sin (`IP-0782`). -/
def clause_q79_a1 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0782_actus_peccati_a_deo_defectus_a_creatura_et_substractio →
    ¬ M.deusEstCausaPeccati ∧
    M.deusNonTeneturImpedireOmnePeccatum) ∧
  disputatio_3obj_refuted M "I-II.q79.a1" ∧
  M.disputatioEdge ⟨"I-II.q79.a1"⟩ .res4 .obj4 .refutedPremise

/-- `I-II.q79.a2` core doctrinal clause: the physical act and *esse* of sin are from God, the defect from created will (`IP-0782`). -/
def clause_q79_a2 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0782_actus_peccati_a_deo_defectus_a_creatura_et_substractio →
    M.actusPeccatiADeoQuoadEsse ∧
    M.deformitasPeccatiExLiberoArbitrioNonADeo ∧
    M.actusPeccatiEsseEtDeformitas.idemRe true false ∧
    M.actusPeccatiEsseEtDeformitas.differensRatione true false) ∧
  M.disputatioEdge ⟨"I-II.q79.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q79.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q79.a2"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q79.a3` core doctrinal clause: God causes blindness/hardness only as just *substractio gratiae* (`IP-0782`). -/
def clause_q79_a3 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0782_actus_peccati_a_deo_defectus_a_creatura_et_substractio →
    ¬ M.deusCausaExcaecationis.simpliciter () ∧
    ¬ M.deusCausaExcaecationis.secundumQuid .motusMentisAdhaerentisMalo () ∧
    M.deusCausaExcaecationis.secundumQuid .substractioGratiaeIusta ()) ∧
  disputatio_3obj_refuted M "I-II.q79.a3"

/-- `I-II.q79.a4` core doctrinal clause (non-bijective *Disputatio*): *substractio* is ordered to salvation of the elect, not reprobate (`IP-0782`). -/
def clause_q79_a4 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0782_actus_peccati_a_deo_defectus_a_creatura_et_substractio →
    M.substractioOrdinaturAdSalutem .praedestinatiAdSalutem ∧
    ¬ M.substractioOrdinaturAdSalutem .reprobiAdManifestationemIustitiae ∧
    M.peccatumPerSeOrdinaturAdDamnationem) ∧
  disputatio_3obj_refuted M "I-II.q79.a4" ∧
  M.disputatioEdge ⟨"I-II.q79.a4"⟩ .res4 .sc1 .qualifiedSedContra

/-- `I-II.q80.a1` core doctrinal clause: the devil is not directly the cause of sin, only indirectly by persuasion (`IP-0783`). -/
def clause_q80_a1 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0783_motio_interior_voluntatis_soli_deo_et_persuasio_diaboli →
    ¬ M.diabolusDirecteCausaPeccati ∧
    M.diabolusIndirectePerModumSuadentis ∧
    M.motioInteriorVoluntatisSoliDeoEtVoluntati) ∧
  disputatio_3obj_refuted M "I-II.q80.a1"

/-- `I-II.q80.a2` core doctrinal clause (non-bijective *Disputatio*): internal persuasion via sensitive *phantasmata* and passions (`IP-0783`). -/
def clause_q80_a2 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0783_motio_interior_voluntatis_soli_deo_et_persuasio_diaboli →
    ¬ M.diabolusMovetDirecteIntellectum ∧
    M.diabolusPersuadetInteriusPerPhantasmataEtPassiones) ∧
  M.disputatioEdge ⟨"I-II.q80.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q80.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q80.a2"⟩ .respondeo .obj3 .directRespondeo

/-- `I-II.q80.a3` core doctrinal clause: the devil cannot induce necessity of sinning (`IP-0783`). -/
def clause_q80_a3 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0783_motio_interior_voluntatis_soli_deo_et_persuasio_diaboli →
    ¬ M.diabolusInducitNecessitatemPeccandi ∧
    M.ligatioTotalisRationisExcluditPeccatumActumHumanum) ∧
  M.disputatioEdge ⟨"I-II.q80.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q80.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q80.a3"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q80.a4` core doctrinal clause: the devil is occasional cause of all sins, not immediate suggester of every sin (`IP-0783`). -/
def clause_q80_a4 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0783_motio_interior_voluntatis_soli_deo_et_persuasio_diaboli →
    M.diabolusCausaOccasionalisOmniumPeccatorum ∧
    ¬ M.omniaPeccataExImmediataSuggestioneDiaboli) ∧
  disputatio_3obj_refuted M "I-II.q80.a4"

/-- `I-II.q81.a1` core doctrinal clause: Adam's first sin is contracted by origin as voluntary *secundum rationem naturae* (`IP-0784`). -/
def clause_q81_a1 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0784_natura_communis_ex_adam_et_traductio_seminalis →
    M.primumPeccatumDerivaturPerOriginem ∧
    ¬ M.voluntariumPeccatiOriginalis.simpliciter () ∧
    ¬ M.voluntariumPeccatiOriginalis.secundumQuid .secundumPersonamProli () ∧
    M.voluntariumPeccatiOriginalis.secundumQuid .secundumRationemNaturaeInCapite ()) ∧
  disputatio_3obj_refuted M "I-II.q81.a1" ∧
  M.disputatioEdge ⟨"I-II.q81.a1"⟩ .res4 .obj4 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q81.a1"⟩ .res5 .obj5 .refutedPremise

/-- `I-II.q81.a2` core doctrinal clause: subsequent sins of Adam or nearer parents are personal and not transmitted (`IP-0784`). -/
def clause_q81_a2 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0784_natura_communis_ex_adam_et_traductio_seminalis →
    ¬ M.aliaPeccataParentumDerivataPerOriginem ∧
    M.aliaPeccataSuntActusPersonaeNonNaturae) ∧
  disputatio_3obj_refuted M "I-II.q81.a2"

/-- `I-II.q81.a3` core doctrinal clause (non-bijective *Disputatio*): transmitted to all generated *per viam seminis*, Christ excepted (`IP-0784`). -/
def clause_q81_a3 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0784_natura_communis_ex_adam_et_traductio_seminalis →
    M.peccatumOriginaleAdOmnesPerViamSeminis ∧
    M.christusImmunisAPeccatoOriginali) ∧
  M.disputatioEdge ⟨"I-II.q81.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q81.a3"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q81.a3"⟩ .res3 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q81.a3"⟩ .res3 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q81.a3"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q81.a4` core doctrinal clause: one formed miraculously from human flesh without seminal principle does not contract it (`IP-0784`). -/
def clause_q81_a4 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0784_natura_communis_ex_adam_et_traductio_seminalis →
    ¬ M.formatusMiraculoseExCarneContrahitOriginale ∧
    M.transmissioExigitRationemSeminalemActivam) ∧
  disputatio_3obj_refuted M "I-II.q81.a4"

/-- `I-II.q81.a5` core doctrinal clause: transmission follows the active paternal seminal principle, not maternal matter alone (`IP-0784`). -/
def clause_q81_a5 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0784_natura_communis_ex_adam_et_traductio_seminalis →
    M.siSolaFeminaPeccassetNonTransmitteretur ∧
    M.siSolusVirPeccassetTransmitteretur) ∧
  disputatio_3obj_refuted M "I-II.q81.a5"

/-- `I-II.q82.a1` core doctrinal clause: original sin is an analogical *habitus* (*habitudo naturae*), not operative (`IP-0785`). -/
def clause_q82_a1 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0785_peccatum_originale_habitudo_naturae_et_unitas_privationis →
    ¬ M.peccatumOriginaleEstHabitus .habitusOperativus ∧
    M.peccatumOriginaleEstHabitus .habitudoInordinataNaturae) ∧
  M.disputatioEdge ⟨"I-II.q82.a1"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q82.a1"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q82.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q82.a2` core doctrinal clause: there is strictly one original sin in each human being (`IP-0785`). -/
def clause_q82_a2 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0785_peccatum_originale_habitudo_naturae_et_unitas_privationis →
    M.unumTantumOriginaleInUnoHomine ∧
    M.unitasExUnicoPrincipioSubiectionisAdDeum) ∧
  M.disputatioEdge ⟨"I-II.q82.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q82.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q82.a2"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q82.a3` core doctrinal clause: original sin is formally privation of original justice, materially concupiscence (`IP-0785`). -/
def clause_q82_a3 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0785_peccatum_originale_habitudo_naturae_et_unitas_privationis →
    M.originaleFormaliterPrivatioMaterialiterConcupiscentia ∧
    M.elementaPeccatiOriginalis.idemRe
      .privatioIustitiaeOriginalisFormalis .concupiscentiaHabitualisMaterialis ∧
    M.elementaPeccatiOriginalis.differensRatione
      .privatioIustitiaeOriginalisFormalis .concupiscentiaHabitualisMaterialis) ∧
  disputatio_3obj_refuted M "I-II.q82.a3"

/-- `I-II.q82.a4` core doctrinal clause: original sin is equally in all as a total privation (`IP-0785`). -/
def clause_q82_a4 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0785_peccatum_originale_habitudo_naturae_et_unitas_privationis →
    M.originaleAequaliterInOmnibus ∧
    M.privatioTotiusNonRecipitMagisEtMinus ∧
    M.inequalitasComplexionisEstPerAccidens) ∧
  M.disputatioEdge ⟨"I-II.q82.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q82.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q82.a4"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-! ## Master Cluster Body (`RespondeoBody`) -/

/-- Question 78 sub-conjunction (`I-II.q78.a1` – `I-II.q78.a4`). -/
def RespondeoBodyQ78 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  clause_q78_a1 M ∧ clause_q78_a2 M ∧ clause_q78_a3 M ∧ clause_q78_a4 M

/-- Question 79 sub-conjunction (`I-II.q79.a1` – `I-II.q79.a4`). -/
def RespondeoBodyQ79 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  clause_q79_a1 M ∧ clause_q79_a2 M ∧ clause_q79_a3 M ∧ clause_q79_a4 M

/-- Question 80 sub-conjunction (`I-II.q80.a1` – `I-II.q80.a4`). -/
def RespondeoBodyQ80 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  clause_q80_a1 M ∧ clause_q80_a2 M ∧ clause_q80_a3 M ∧ clause_q80_a4 M

/-- Question 81 sub-conjunction (`I-II.q81.a1` – `I-II.q81.a5`). -/
def RespondeoBodyQ81 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  clause_q81_a1 M ∧ clause_q81_a2 M ∧ clause_q81_a3 M ∧ clause_q81_a4 M ∧ clause_q81_a5 M

/-- Question 82 sub-conjunction (`I-II.q82.a1` – `I-II.q82.a4`). -/
def RespondeoBodyQ82 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  clause_q82_a1 M ∧ clause_q82_a2 M ∧ clause_q82_a3 M ∧ clause_q82_a4 M

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 21 articles of
`ST I-II, qq. 78-82` together with explicit `IP-0781..IP-0785` bridge premises and full
bijective and non-bijective *Disputatio* soundness.
Negating any individual conjunct yields a counterfeit-satisfiable mutant (`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) : Prop :=
  allCoreIP M.ip ∧
  RespondeoBodyQ78 M ∧
  RespondeoBodyQ79 M ∧
  RespondeoBodyQ80 M ∧
  RespondeoBodyQ81 M ∧
  RespondeoBodyQ82 M

/-! ## Question 78: De causa peccati quae est malitia (`I-II.q78.a1` – `I-II.q78.a4`) -/

/--
@provenance st_id="I-II.q78.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ens", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Voluntarium"]
@english_summary "A person can sin ex certa malitia not by willing evil per se as primary object, but per accidens by knowingly choosing a temporal mutable good whose coniunctum is spiritual deformity (IP-0781). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q78_a1 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    M.homoPotestPeccareExCertaMalitia ∧
    ¬ M.malumEligiturInMalitia.simpliciter () ∧
    ¬ M.malumEligiturInMalitia.secundumQuid .perSeUtObiectumPrimarium () ∧
    M.malumEligiturInMalitia.secundumQuid .perAccidensPropterBonumTemporaleConiunctum () ∧
    M.malitiaPraefertBonumCommutabileBonoSpirituali ∧
    M.disputatioEdge ⟨"I-II.q78.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q78.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q78.a1"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.1
  have hBridge := M.ip.bridge_ip_0781_malitia_et_causalitas hIP
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.1
  have ⟨hPot, hNSimp, hNPerSe, hPerAcc, hPraef⟩ := hCore hIP
  have hDist := hBridge.2 M.malumEligiturInMalitia () .perAccidensPropterBonumTemporaleConiunctum hNSimp hPerAcc
  exact ⟨hBridge.1, hPot, hDist.1, hNPerSe, hDist.2, hPraef, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q78.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Natura", "Conveniens", "SecundumQuid"]
@english_summary "Everyone who sins ex habitu sins ex certa malitia because the habit inclines the will per modum naturae to an evil end as conveniens; however, one who possesses a habit can still sin from sudden passion or ignorance rather than from the habit (IP-0781). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q78_a2 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.peccansExHabituPeccatExMalitia .exIpsoHabitu ∧
    ¬ M.peccansExHabituPeccatExMalitia .habensHabitummSedExPassioneVelIgnorantia ∧
    M.disputatioEdge ⟨"I-II.q78.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q78.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q78.a2"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.1
  have ⟨hExHab, hNPas⟩ := hCore hIP
  exact ⟨hExHab, hNPas, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q78.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Natura", "Voluntarium"]
@english_summary "Not everyone who sins ex certa malitia sins ex habitu: the will can choose evil deliberately without an acquired habit through a corrupt disposition or the removal of a moral restraint (IP-0781). Non-bijective Disputatio: 3 OBJ, 1 SC, 4 RES with RES_4 qualifying SC_1. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->SC_1:QUALIFIED_SED_CONTRA]"
-/
theorem thm_I_II_q78_a3 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.peccansExMalitiaSemperExHabitu ∧
    M.malitiaSineHabituPerDispositionemVelRemotionem ∧
    M.disputatioEdge ⟨"I-II.q78.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q78.a3"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q78.a3"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q78.a3"⟩ .res4 .sc1 .qualifiedSedContra := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.1.2.2.1
  have ⟨hNHab, hDisp⟩ := hCore hIP
  exact ⟨hNHab, hDisp, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I-II.q78.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "SecundumSe", "Ratio", "Habitus"]
@english_summary "Sinning ex certa malitia is secundum se more grievous than sinning from passion because the voluntary movement is unfettered, enduring, and corrupts the very principle of moral reasoning (the end) (IP-0781). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q78_a4 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.malitiaGraviusPassioneSecundumSe ∧
    M.malitiaCorruptioPrincipiiInFine ∧
    disputatio_3obj_refuted M "I-II.q78.a4" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2
  have ⟨hGrav, hPrinc⟩ := hCore hIP
  exact ⟨hGrav, hPrinc, hDisp⟩

/-! ## Question 79: De causis exterioribus peccati ex parte Dei (`I-II.q79.a1` – `I-II.q79.a4`) -/

/--
@provenance st_id="I-II.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusPurus", "Gratia", "Ratio"]
@english_summary "God is in no way the cause of sin, neither directly by inclining the will to evil nor indirectly by withholding unmerited preventive grace according to the order of divine wisdom (IP-0782). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q79_a1 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.deusEstCausaPeccati ∧
    M.deusNonTeneturImpedireOmnePeccatum ∧
    disputatio_3obj_refuted M "I-II.q79.a1" ∧
    M.disputatioEdge ⟨"I-II.q79.a1"⟩ .res4 .obj4 .refutedPremise := by
  have hIP := hB.1.2.1
  have ⟨hCore, hD3, hR4⟩ := hB.2.2.1.1
  have ⟨hNCausa, hNImp⟩ := hCore hIP
  exact ⟨hNCausa, hNImp, hD3, hR4⟩

/--
@provenance st_id="I-II.q79.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusPurus", "Esse", "IdemRe", "DifferensRatione", "SecundumQuid"]
@english_summary "The physical act of sin as being and action derives from God (ActusPurus and First Cause of esse), whereas its moral deformity derives solely from the deficient created free will (IP-0782). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q79_a2 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    M.actusPeccatiADeoQuoadEsse ∧
    M.deformitasPeccatiExLiberoArbitrioNonADeo ∧
    M.actusPeccatiEsseEtDeformitas.idemRe true false ∧
    M.actusPeccatiEsseEtDeformitas.differensRatione true false ∧
    M.disputatioEdge ⟨"I-II.q79.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q79.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q79.a2"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.1
  have hBridge := M.ip.bridge_ip_0782_actus_et_defectus hIP
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.1.2.1
  have ⟨hEsse, hDef, hId, hDiff⟩ := hCore hIP
  have hDist := hBridge.2 M.actusPeccatiEsseEtDeformitas true false hId hDiff
  exact ⟨hBridge.1, hEsse, hDef, hDist.1, hDist.2, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q79.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Simpliciter", "SecundumQuid"]
@english_summary "God is not the cause of spiritual blindness and hardness of heart as to the mind's adherence to evil, but only as to the just withdrawal of unmerited grace (substractio gratiae) (IP-0782). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q79_a3 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.deusCausaExcaecationis.simpliciter () ∧
    ¬ M.deusCausaExcaecationis.secundumQuid .motusMentisAdhaerentisMalo () ∧
    M.deusCausaExcaecationis.secundumQuid .substractioGratiaeIusta () ∧
    disputatio_3obj_refuted M "I-II.q79.a3" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.1
  have ⟨hNSimp, hNMot, hSub⟩ := hCore hIP
  exact ⟨hNSimp, hNMot, hSub, hDisp⟩

/--
@provenance st_id="I-II.q79.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "PerSe", "PerAccidens", "Iustitia"]
@english_summary "Divine withdrawal of grace leading to blindness and hardness is ordered by providence to the medicinal salvation of the predestined elect, not to the salvation of the reprobate (IP-0782). Non-bijective Disputatio: 3 OBJ, 1 SC, 4 RES with RES_4 qualifying SC_1. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->SC_1:QUALIFIED_SED_CONTRA]"
-/
theorem thm_I_II_q79_a4 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.substractioOrdinaturAdSalutem .praedestinatiAdSalutem ∧
    ¬ M.substractioOrdinaturAdSalutem .reprobiAdManifestationemIustitiae ∧
    M.peccatumPerSeOrdinaturAdDamnationem ∧
    disputatio_3obj_refuted M "I-II.q79.a4" ∧
    M.disputatioEdge ⟨"I-II.q79.a4"⟩ .res4 .sc1 .qualifiedSedContra := by
  have hIP := hB.1.2.1
  have ⟨hCore, hD3, hR4⟩ := hB.2.2.1.2.2.2
  have ⟨hEl, hNRep, hDam⟩ := hCore hIP
  exact ⟨hEl, hNRep, hDam, hD3, hR4⟩

/-! ## Question 80: De causa peccati ex parte diaboli (`I-II.q80.a1` – `I-II.q80.a4`) -/

/--
@provenance st_id="I-II.q80.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Motus", "PerSe"]
@english_summary "The devil is not directly the cause of human sin because only the will itself and God as Creator can move the will's interior inclination directly; the devil acts only indirectly by persuasion (IP-0783). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q80_a1 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.diabolusDirecteCausaPeccati ∧
    M.diabolusIndirectePerModumSuadentis ∧
    M.motioInteriorVoluntatisSoliDeoEtVoluntati ∧
    disputatio_3obj_refuted M "I-II.q80.a1" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.1
  have ⟨hNDir, hInd, hMot⟩ := hCore hIP
  exact ⟨hNDir, hInd, hMot, hDisp⟩

/--
@provenance st_id="I-II.q80.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Natura", "Ratio"]
@english_summary "The devil cannot move the intellect or will directly from within, yet he can persuade internally via the sensitive appetite by stirring bodily spirits and presenting phantasms and passions (IP-0783). Non-bijective Disputatio: 3 OBJ, 2 RES with OBJ_3 answered directly in the Respondeo. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; DirectResp:OBJ_3]"
-/
theorem thm_I_II_q80_a2 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.diabolusMovetDirecteIntellectum ∧
    M.diabolusPersuadetInteriusPerPhantasmataEtPassiones ∧
    M.disputatioEdge ⟨"I-II.q80.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q80.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q80.a2"⟩ .respondeo .obj3 .directRespondeo := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hR2, hD3⟩ := hB.2.2.2.1.2.1
  have ⟨hNInt, hPhant⟩ := hCore hIP
  exact ⟨hNInt, hPhant, hR1, hR2, hD3⟩

/--
@provenance st_id="I-II.q80.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["NecessariumAbsolute", "Conveniens", "ActusHumanus", "ActusHominis", "Voluntarium"]
@english_summary "The devil cannot impose necessity of sinning upon free choice; even if God permitted him to bind reason totally, the resulting acts would be non-deliberate actusHominis rather than formal sin (IP-0783). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q80_a3 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (∃ (Om : OrdoModalis) (p : Prop), Om.conveniens p ∧ ¬ Om.necessariumAbsolute p) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    ¬ M.diabolusInducitNecessitatemPeccandi ∧
    M.ligatioTotalisRationisExcluditPeccatumActumHumanum ∧
    M.disputatioEdge ⟨"I-II.q80.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q80.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q80.a3"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have hBridge := M.ip.bridge_ip_0783_persuasio_et_libertas hIP
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.1.2.2.1
  have ⟨hNNec, hLig⟩ := hCore hIP
  exact ⟨hBridge.1, hBridge.2, hNNec, hLig, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q80.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerAccidens", "Voluntarium", "Natura"]
@english_summary "The devil is the occasional and indirect cause of all human sins via the corruption induced by the first fall, yet not every individual human sin stems from an immediate diabolical suggestion (IP-0783). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q80_a4 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.diabolusCausaOccasionalisOmniumPeccatorum ∧
    ¬ M.omniaPeccataExImmediataSuggestioneDiaboli ∧
    disputatio_3obj_refuted M "I-II.q80.a4" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.2.2.2
  have ⟨hOcc, hNImm⟩ := hCore hIP
  exact ⟨hOcc, hNImm, hDisp⟩

/-! ## Question 81: De causa peccati ex parte hominis (`I-II.q81.a1` – `I-II.q81.a5`) -/

/--
@provenance st_id="I-II.q81.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Persona", "Voluntarium", "Simpliciter", "SecundumQuid", "GradusEntis"]
@english_summary "The first sin of Adam is contracted by his descendants by way of origin because all share a single corporate human nature from Adam, rendering original sin voluntary secundum rationem naturae though not by personal will (IP-0784). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:DISTINGUISHED_SECUNDUM_QUID; RES_5->OBJ_5:REFUTED_PREMISE]"
-/
theorem thm_I_II_q81_a1 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.substantiaCorporeaBruta) ∧
    M.primumPeccatumDerivaturPerOriginem ∧
    ¬ M.voluntariumPeccatiOriginalis.simpliciter () ∧
    ¬ M.voluntariumPeccatiOriginalis.secundumQuid .secundumPersonamProli () ∧
    M.voluntariumPeccatiOriginalis.secundumQuid .secundumRationemNaturaeInCapite () ∧
    disputatio_3obj_refuted M "I-II.q81.a1" ∧
    M.disputatioEdge ⟨"I-II.q81.a1"⟩ .res4 .obj4 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q81.a1"⟩ .res5 .obj5 .refutedPremise := by
  have hIP := hB.1.2.2.2.1
  have hBridge := M.ip.bridge_ip_0784_natura_et_gradus hIP
  have ⟨hCore, hD3, hR4, hR5⟩ := hB.2.2.2.2.1.1
  have ⟨hOrig, hNSimp, hNPers, hNat⟩ := hCore hIP
  have hDist := hBridge.1 M.voluntariumPeccatiOriginalis () .secundumRationemNaturaeInCapite hNSimp hNat
  exact ⟨hBridge.2, hOrig, hDist.1, hNPers, hDist.2, hD3, hR4, hR5⟩

/--
@provenance st_id="I-II.q81.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "Natura", "Iustitia"]
@english_summary "Subsequent sins of Adam or of nearer ancestors are not transmitted by origin because they are purely personal acts (actus personae) and cannot strip human nature of original justice already lost (IP-0784). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q81_a2 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.aliaPeccataParentumDerivataPerOriginem ∧
    M.aliaPeccataSuntActusPersonaeNonNaturae ∧
    disputatio_3obj_refuted M "I-II.q81.a2" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1.2.1
  have ⟨hNAlia, hPers⟩ := hCore hIP
  exact ⟨hNAlia, hPers, hDisp⟩

/--
@provenance st_id="I-II.q81.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Gratia"]
@english_summary "Original sin is transmitted by origin to all human beings generated from Adam per viam seminis, Christ alone excepted because He did not descend by seminal generation (IP-0784). Non-bijective Disputatio: 3 OBJ, 3 RES with RES_3 addressing OBJ_1, OBJ_2, and OBJ_3 together. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_1,OBJ_2,OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q81_a3 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.peccatumOriginaleAdOmnesPerViamSeminis ∧
    M.christusImmunisAPeccatoOriginali ∧
    M.disputatioEdge ⟨"I-II.q81.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q81.a3"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q81.a3"⟩ .res3 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q81.a3"⟩ .res3 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q81.a3"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, h11, h22, h31, h32, h33⟩ := hB.2.2.2.2.1.2.2.1
  have ⟨hOmnes, hChr⟩ := hCore hIP
  exact ⟨hOmnes, hChr, h11, h22, h31, h32, h33⟩

/--
@provenance st_id="I-II.q81.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Ratio"]
@english_summary "A human being formed miraculously from human flesh without active seminal generation from Adam would not contract original sin, lacking inclusion in Adam secundum rationem seminalem (IP-0784). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q81_a4 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.formatusMiraculoseExCarneContrahitOriginale ∧
    M.transmissioExigitRationemSeminalemActivam ∧
    disputatio_3obj_refuted M "I-II.q81.a4" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1.2.2.2.1
  have ⟨hNMir, hSem⟩ := hCore hIP
  exact ⟨hNMir, hSem, hDisp⟩

/--
@provenance st_id="I-II.q81.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Ratio"]
@english_summary "If Eve had sinned and Adam had not, children would not have contracted original sin because transmission attaches to the active generative principle (virtus activa) rather than passive maternal matter (IP-0784). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q81_a5 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.siSolaFeminaPeccassetNonTransmitteretur ∧
    M.siSolusVirPeccassetTransmitteretur ∧
    disputatio_3obj_refuted M "I-II.q81.a5" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1.2.2.2.2
  have ⟨hFem, hVir⟩ := hCore hIP
  exact ⟨hFem, hVir, hDisp⟩

/-! ## Question 82: De essentia peccati originalis (`I-II.q82.a1` – `I-II.q82.a4`) -/

/--
@provenance st_id="I-II.q82.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Natura", "AnalogiaEntis", "SecundumQuid"]
@english_summary "Original sin is not an operative habitus univocally, yet is analogically a habitus (analogiaAttributionis) as an inordinate disposition (habitudo) of human nature following the loss of original justice (IP-0785). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q82_a1 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum) ∧
    ¬ M.peccatumOriginaleEstHabitus .habitusOperativus ∧
    M.peccatumOriginaleEstHabitus .habitudoInordinataNaturae ∧
    M.disputatioEdge ⟨"I-II.q82.a1"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q82.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q82.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.2.2
  have hAnal := (M.ip.bridge_ip_0785_analogia_et_compositio hIP).1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.1
  have ⟨hNOp, hHab⟩ := hCore hIP
  exact ⟨hAnal, hNOp, hHab, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q82.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Ratio", "SecundumQuid"]
@english_summary "There is strictly one original sin in each human being by unity of its single root in Adam's first sin and the single removed formal principle of subiectio mentis ad Deum (IP-0785). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q82_a2 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.unumTantumOriginaleInUnoHomine ∧
    M.unitasExUnicoPrincipioSubiectionisAdDeum ∧
    M.disputatioEdge ⟨"I-II.q82.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q82.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q82.a2"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.2.1
  have ⟨hUnum, hSub⟩ := hCore hIP
  exact ⟨hUnum, hSub, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q82.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IdemRe", "DifferensRatione", "Essentia"]
@english_summary "Original sin is formally the privation of original justice and materially habitual concupiscence, united in one composite reality yet distinct in formal vs. material ratio (IP-0785). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q82_a3 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.originaleFormaliterPrivatioMaterialiterConcupiscentia ∧
    M.elementaPeccatiOriginalis.idemRe
      .privatioIustitiaeOriginalisFormalis .concupiscentiaHabitualisMaterialis ∧
    M.elementaPeccatiOriginalis.differensRatione
      .privatioIustitiaeOriginalisFormalis .concupiscentiaHabitualisMaterialis ∧
    disputatio_3obj_refuted M "I-II.q82.a3" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.1
  have ⟨hComp, hId, hDiff⟩ := hCore hIP
  have hDist := (M.ip.bridge_ip_0785_analogia_et_compositio hIP).2
    M.elementaPeccatiOriginalis
    .privatioIustitiaeOriginalisFormalis .concupiscentiaHabitualisMaterialis hId hDiff
  exact ⟨hComp, hDist.1, hDist.2, hDisp⟩

/--
@provenance st_id="I-II.q82.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "PerAccidens", "Natura", "SecundumQuid"]
@english_summary "Original sin is equally in all descendants because a total privation (privatio totius) admits no degrees of more or less, even though individual bodily temperaments vary per accidens in proneness to actual passion (IP-0785). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q82_a4 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.originaleAequaliterInOmnibus ∧
    M.privatioTotiusNonRecipitMagisEtMinus ∧
    M.inequalitasComplexionisEstPerAccidens ∧
    M.disputatioEdge ⟨"I-II.q82.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q82.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q82.a4"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.2.2.2
  have ⟨hAeq, hPriv, hComp⟩ := hCore hIP
  exact ⟨hAeq, hPriv, hComp, hR1, hR2, hR3⟩

/-! ## Explicit Non-Bijective Disputatio Soundness & Cluster Summary -/

/-- Explicit certification of all 4 non-bijective *Disputatio* signatures (`I-II.q78.a3`, `I-II.q79.a4`, `I-II.q80.a2`, `I-II.q81.a3`). -/
theorem thm_non_bijective_disputatio_soundness (M : I_II_Q78_Q82_DeVitiisEtPeccatisState)
    (hB : RespondeoBody M) :
    (M.disputatioEdge ⟨"I-II.q78.a3"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q78.a3"⟩ .res2 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q78.a3"⟩ .res3 .obj3 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q78.a3"⟩ .res4 .sc1 .qualifiedSedContra) ∧
    (M.disputatioEdge ⟨"I-II.q79.a4"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q79.a4"⟩ .res2 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q79.a4"⟩ .res3 .obj3 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q79.a4"⟩ .res4 .sc1 .qualifiedSedContra) ∧
    (M.disputatioEdge ⟨"I-II.q80.a2"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q80.a2"⟩ .res2 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q80.a2"⟩ .respondeo .obj3 .directRespondeo) ∧
    (M.disputatioEdge ⟨"I-II.q81.a3"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q81.a3"⟩ .res2 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q81.a3"⟩ .res3 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q81.a3"⟩ .res3 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q81.a3"⟩ .res3 .obj3 .refutedPremise) := by
  have h78_3 := thm_I_II_q78_a3 M hB
  have h79_4 := thm_I_II_q79_a4 M hB
  have h80_2 := thm_I_II_q80_a2 M hB
  have h81_3 := thm_I_II_q81_a3 M hB
  exact ⟨⟨h78_3.2.2.1, h78_3.2.2.2.1, h78_3.2.2.2.2.1, h78_3.2.2.2.2.2⟩,
         ⟨h79_4.2.2.2.1.1, h79_4.2.2.2.1.2.1, h79_4.2.2.2.1.2.2, h79_4.2.2.2.2⟩,
         ⟨h80_2.2.2.1, h80_2.2.2.2.1, h80_2.2.2.2.2⟩,
         ⟨h81_3.2.2.1, h81_3.2.2.2.1, h81_3.2.2.2.2.1, h81_3.2.2.2.2.2.1, h81_3.2.2.2.2.2.2⟩⟩

/-- Aggregate certificate tying all 21 article theorems of `I_II_Q78_Q82_DeVitiisEtPeccatis` together. -/
theorem thm_cluster_all_21 (M : I_II_Q78_Q82_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.homoPotestPeccareExCertaMalitia ∧
    M.peccansExHabituPeccatExMalitia .exIpsoHabitu ∧
    ¬ M.peccansExMalitiaSemperExHabitu ∧
    M.malitiaGraviusPassioneSecundumSe ∧
    ¬ M.deusEstCausaPeccati ∧
    (M.actusPeccatiADeoQuoadEsse ∧ M.deformitasPeccatiExLiberoArbitrioNonADeo) ∧
    (¬ M.deusCausaExcaecationis.simpliciter () ∧
      M.deusCausaExcaecationis.secundumQuid .substractioGratiaeIusta ()) ∧
    (M.substractioOrdinaturAdSalutem .praedestinatiAdSalutem ∧
      ¬ M.substractioOrdinaturAdSalutem .reprobiAdManifestationemIustitiae) ∧
    (¬ M.diabolusDirecteCausaPeccati ∧ M.diabolusIndirectePerModumSuadentis) ∧
    (¬ M.diabolusMovetDirecteIntellectum ∧ M.diabolusPersuadetInteriusPerPhantasmataEtPassiones) ∧
    ¬ M.diabolusInducitNecessitatemPeccandi ∧
    (M.diabolusCausaOccasionalisOmniumPeccatorum ∧ ¬ M.omniaPeccataExImmediataSuggestioneDiaboli) ∧
    (M.primumPeccatumDerivaturPerOriginem ∧
      M.voluntariumPeccatiOriginalis.secundumQuid .secundumRationemNaturaeInCapite ()) ∧
    ¬ M.aliaPeccataParentumDerivataPerOriginem ∧
    (M.peccatumOriginaleAdOmnesPerViamSeminis ∧ M.christusImmunisAPeccatoOriginali) ∧
    ¬ M.formatusMiraculoseExCarneContrahitOriginale ∧
    M.siSolaFeminaPeccassetNonTransmitteretur ∧
    (¬ M.peccatumOriginaleEstHabitus .habitusOperativus ∧
      M.peccatumOriginaleEstHabitus .habitudoInordinataNaturae) ∧
    M.unumTantumOriginaleInUnoHomine ∧
    M.originaleFormaliterPrivatioMaterialiterConcupiscentia ∧
    M.originaleAequaliterInOmnibus :=
  ⟨(thm_I_II_q78_a1 M hB).2.1,
   (thm_I_II_q78_a2 M hB).1,
   (thm_I_II_q78_a3 M hB).1,
   (thm_I_II_q78_a4 M hB).1,
   (thm_I_II_q79_a1 M hB).1,
   ⟨(thm_I_II_q79_a2 M hB).2.1, (thm_I_II_q79_a2 M hB).2.2.1⟩,
   ⟨(thm_I_II_q79_a3 M hB).1, (thm_I_II_q79_a3 M hB).2.2.1⟩,
   ⟨(thm_I_II_q79_a4 M hB).1, (thm_I_II_q79_a4 M hB).2.1⟩,
   ⟨(thm_I_II_q80_a1 M hB).1, (thm_I_II_q80_a1 M hB).2.1⟩,
   ⟨(thm_I_II_q80_a2 M hB).1, (thm_I_II_q80_a2 M hB).2.1⟩,
   (thm_I_II_q80_a3 M hB).2.2.1,
   ⟨(thm_I_II_q80_a4 M hB).1, (thm_I_II_q80_a4 M hB).2.1⟩,
   ⟨(thm_I_II_q81_a1 M hB).2.1, (thm_I_II_q81_a1 M hB).2.2.2.2.1⟩,
   (thm_I_II_q81_a2 M hB).1,
   ⟨(thm_I_II_q81_a3 M hB).1, (thm_I_II_q81_a3 M hB).2.1⟩,
   (thm_I_II_q81_a4 M hB).1,
   (thm_I_II_q81_a5 M hB).1,
   ⟨(thm_I_II_q82_a1 M hB).2.1, (thm_I_II_q82_a1 M hB).2.2.1⟩,
   (thm_I_II_q82_a2 M hB).1,
   (thm_I_II_q82_a3 M hB).1,
   (thm_I_II_q82_a4 M hB).1⟩

end FormalSumma.Adjudicated.I_II_Q78_Q82_DeVitiisEtPeccatis
