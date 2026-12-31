import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q59_Q63_DeIustitia

/-!
@provenance st_id="II-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Vitium", "BonumCommune", "Ius", "IusNaturale", "IusPositivum", "Lex", "IustitiaParticularis", "IustitiaDistributiva", "Persona", "Ratio", "Simpliciter", "Voluntarium", "Participatio", "Consilium", "Consensus", "Virtus", "Habitus", "Accidens", "PerSe", "PerAccidens", "SecundumSe", "PeccatumMortale", "Determinatio"]
@english_summary "Constructive witness model for ST II-II qq. 59-63 (De Iustitia) grounded in the canonical Thomistic universe Ω₀, with distinct rational agents petrusViator ≠ paulusViator and exact encoding of all 26 Disputatio resolution graphs (including the 6 non-bijective structures)."
-/

namespace FormalSumma.Models.II_II_Q59_Q63_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q59_Q63_DeIustitia
open FormalSumma.Adjudicated.II_II_Q59_Q63_DeIustitia

/-- Canonical universe witness bound to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact binding of `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Certifies that the witness domain `|D| > 1`: `petrusViator` and `paulusViator` are
distinct rational agents in `Ω₀` (`personId 1` vs `personId 2`).
-/
theorem witness_distinct_agents : petrusViator ≠ paulusViator :=
  omega0_non_trivial_agents

/-- Explicit domain cardinality witness (`|witnessUniverse.agents| > 1`). -/
theorem witness_domain_gt_one : witnessUniverse.agents.length > 1 := by
  decide

/-- Distinct ontological entities witnessing non-triviality of `omega0Ontologia`. -/
theorem witness_distinct_entitates :
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia ∧
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto :=
  omega0_non_trivial_entitates

/-! ### Grounded `Ω₀` Propositions and Kernel Structures -/

/-- Grounded positive fact over `Ω₀` (distinctness of agents and Petrus's acquired justice). -/
def factumIustitiae : Prop :=
  petrusViator.graceAndHabits.acquiredJustice = true ∧ petrusViator ≠ paulusViator

/-- Grounded false fact over `Ω₀` (collapsing two distinct rational agents into one). -/
def factumFalseum : Prop :=
  petrusViator = paulusViator

theorem factumIustitiae_holds : factumIustitiae :=
  ⟨rfl, omega0_non_trivial_agents⟩

theorem not_factumFalseum : ¬ factumFalseum :=
  omega0_non_trivial_agents

/-- Concrete `ImplicitPremisesII_II_Q59_Q63_DeIustitia` witness grounded in `Ω₀`. -/
def witnessIP : ImplicitPremisesII_II_Q59_Q63_DeIustitia where
  ip0591_illegalitas_bonum_commune         := ratioLegalis ≠ ratioParticularis
  ip0592_volenti_non_fit_iniuria           := petrusViator.personId ≠ paulusViator.personId
  ip0593_epikeia_defectus_legis_universalis := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  ip0594_commensurabilitas_medii_rei       := petrusViator.graceAndHabits.synderesis = true
  ip0595_restitutio_dominium_salus         := paulusViator.statusViae = .inVia
  bridge_ip0591_illegalitas                := fun _ => ⟨⟨fun _ _ => True, fun a b => a ≠ b⟩, by decide⟩
  bridge_ip0592_volenti                    := fun _ =>
    ⟨by decide, ⟨⟨fun _ => False, fun c _ => c = CausalitasModus.perAccidens⟩, id, rfl⟩⟩
  bridge_ip0593_epikeia                    := fun _ => ⟨by decide, by decide⟩
  bridge_ip0594_commensurabilitas          := fun _ => by decide
  bridge_ip0595_restitutio                 := fun _ =>
    ⟨fun O _ h => O.supp_impl_poss _ h,
     ⟨{ necessariumAbsolute := fun _ => False
        necessariumExSuppositione := fun p => p
        conveniens := fun p => p
        possibile := fun p => p
        abs_impl_supp := fun _ h => False.elim h
        supp_impl_poss := fun _ h => h
        conv_impl_poss := fun _ h => h }, True, trivial, id⟩⟩

/-- Canonical `OrdoModalis` separating suppositional necessity from absolute necessity via `Ω₀`. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ petrusViator = paulusViator
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h.1
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Valid human law ordered to the common good (`ST I-II, q. 90, a. 4`). -/
def witnessLexHumana : Lex Ratio where
  estOrdinatioRationis := factumIustitiae
  adBonumCommune       := petrusViator.graceAndHabits.acquiredJustice = true
  aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
  promulgatio          := paulusViator.statusViae = .inVia
  praecipit            := fun r => r = ratioLegalis ∨ r = ratioParticularis

/-- Conceptual distinction (`idem re, differens ratione`) between legal and particular injustice. -/
def witnessDistRatio : DistinctioReEtRatione Ratio where
  idemRe           := fun _ _ => factumIustitiae
  differensRatione := fun r₁ r₂ => r₁ ≠ r₂

/-- Relation between right (`ius`, *ipsa res iusta*) and law (`lex`, *ratio iuris*). -/
def witnessRelatioIurisLegis : RelatioIurisEtLegis Ratio Ratio where
  ipsaResIusta := fun r => r = ratioParticularis
  ratioIuris   := fun l r => l = ratioLegalis ∧ r = ratioParticularis
  species      := fun _ => .iusNaturale
  estAlteritas := fun _ => petrusViator.personId ≠ paulusViator.personId

/-! ### Exact Disputatio Topology Functions (All 26 Articles) -/

/-- Exact objection counts for `ST II-II, qq. 59-63`. -/
def witnessNumObj (a : ArticulusId) : Nat :=
  match a.stId with
  | "II-II.q60.a1" | "II-II.q60.a6" | "II-II.q62.a2" | "II-II.q63.a2" => 4
  | "II-II.q61.a1" | "II-II.q62.a5" => 5
  | _ => 3

/-- Exact `Sed Contra` counts (1 per article). -/
def witnessNumSc (_ : ArticulusId) : Nat := 1

/-- Exact `Respondeo ad` reply counts (encoding non-bijective gaps at q60.a5, q61.a3, q62.a3, q62.a4, q63.a3). -/
def witnessNumRes (a : ArticulusId) : Nat :=
  match a.stId with
  | "II-II.q60.a5" => 2
  | "II-II.q61.a3" => 0
  | "II-II.q62.a3" => 2
  | "II-II.q62.a4" => 1
  | "II-II.q63.a3" => 0
  | _ => witnessNumObj a

/-- Exact `estArticulusNonBijectivus` predicate matching the 6 non-bijective landmarks. -/
def witnessNonBijective (a : ArticulusId) : Bool :=
  match a.stId with
  | "II-II.q59.a1" | "II-II.q60.a5" | "II-II.q61.a3"
  | "II-II.q62.a3" | "II-II.q62.a4" | "II-II.q63.a3" => true
  | _ => false

/-- Exact set of the 26 canonical article IDs in `ST II-II, qq. 59-63`. -/
def witnessIsArticle26 (a : ArticulusId) : Bool :=
  match a.stId with
  | "II-II.q59.a1" | "II-II.q59.a2" | "II-II.q59.a3" | "II-II.q59.a4"
  | "II-II.q60.a1" | "II-II.q60.a2" | "II-II.q60.a3" | "II-II.q60.a4" | "II-II.q60.a5" | "II-II.q60.a6"
  | "II-II.q61.a1" | "II-II.q61.a2" | "II-II.q61.a3" | "II-II.q61.a4"
  | "II-II.q62.a1" | "II-II.q62.a2" | "II-II.q62.a3" | "II-II.q62.a4"
  | "II-II.q62.a5" | "II-II.q62.a6" | "II-II.q62.a7" | "II-II.q62.a8"
  | "II-II.q63.a1" | "II-II.q63.a2" | "II-II.q63.a3" | "II-II.q63.a4" => true
  | _ => false

/-- Exact `resolvit` relation matching every link across all 26 Disputatio predicates. -/
def witnessResolvitB (a : ArticulusId) (r o : Nat) (m : ModusResolutionis) : Bool :=
  match a.stId, r, o, m with
  -- q59.a1 (many-to-many)
  | "II-II.q59.a1", 1, 1, .refutedPremise => true
  | "II-II.q59.a1", 2, 1, .refutedPremise => true
  | "II-II.q59.a1", 2, 2, .refutedPremise => true
  | "II-II.q59.a1", 2, 3, .refutedPremise => true
  | "II-II.q59.a1", 3, 1, .refutedPremise => true
  | "II-II.q59.a1", 3, 2, .refutedPremise => true
  | "II-II.q59.a1", 3, 3, .refutedPremise => true
  -- q59.a2
  | "II-II.q59.a2", 1, 1, .distinguishedSecundumQuid => true
  | "II-II.q59.a2", 2, 2, .distinguishedSecundumQuid => true
  | "II-II.q59.a2", 3, 3, .distinguishedSecundumQuid => true
  -- q59.a3
  | "II-II.q59.a3", 1, 1, .refutedPremise => true
  | "II-II.q59.a3", 2, 2, .distinguishedSecundumQuid => true
  | "II-II.q59.a3", 3, 3, .distinguishedSecundumQuid => true
  -- q59.a4
  | "II-II.q59.a4", 1, 1, .distinguishedSecundumQuid => true
  | "II-II.q59.a4", 2, 2, .refutedPremise => true
  | "II-II.q59.a4", 3, 3, .refutedPremise => true
  -- q60.a1
  | "II-II.q60.a1", 1, 1, .refutedPremise => true
  | "II-II.q60.a1", 2, 2, .refutedPremise => true
  | "II-II.q60.a1", 3, 3, .refutedPremise => true
  | "II-II.q60.a1", 4, 4, .refutedPremise => true
  -- q60.a2
  | "II-II.q60.a2", 1, 1, .distinguishedSecundumQuid => true
  | "II-II.q60.a2", 2, 2, .refutedPremise => true
  | "II-II.q60.a2", 3, 3, .refutedPremise => true
  -- q60.a3
  | "II-II.q60.a3", 1, 1, .refutedPremise => true
  | "II-II.q60.a3", 2, 2, .refutedPremise => true
  | "II-II.q60.a3", 3, 3, .refutedPremise => true
  -- q60.a4
  | "II-II.q60.a4", 1, 1, .refutedPremise => true
  | "II-II.q60.a4", 2, 2, .refutedPremise => true
  | "II-II.q60.a4", 3, 3, .distinguishedSecundumQuid => true
  -- q60.a5 (non-bijective, DirectResp 3)
  | "II-II.q60.a5", 1, 1, .distinguishedSecundumQuid => true
  | "II-II.q60.a5", 2, 2, .refutedPremise => true
  -- q60.a6
  | "II-II.q60.a6", 1, 1, .refutedPremise => true
  | "II-II.q60.a6", 2, 2, .refutedPremise => true
  | "II-II.q60.a6", 3, 3, .refutedPremise => true
  | "II-II.q60.a6", 4, 4, .refutedPremise => true
  -- q61.a1
  | "II-II.q61.a1", 1, 1, .refutedPremise => true
  | "II-II.q61.a1", 2, 2, .refutedPremise => true
  | "II-II.q61.a1", 3, 3, .refutedPremise => true
  | "II-II.q61.a1", 4, 4, .refutedPremise => true
  | "II-II.q61.a1", 5, 5, .distinguishedSecundumQuid => true
  -- q61.a2
  | "II-II.q61.a2", 1, 1, .refutedPremise => true
  | "II-II.q61.a2", 2, 2, .refutedPremise => true
  | "II-II.q61.a2", 3, 3, .refutedPremise => true
  -- q61.a3 (0 RES, DirectResp 1..3)
  -- q61.a4
  | "II-II.q61.a4", 1, 1, .refutedPremise => true
  | "II-II.q61.a4", 2, 2, .refutedPremise => true
  | "II-II.q61.a4", 3, 3, .distinguishedSecundumQuid => true
  -- q62.a1
  | "II-II.q62.a1", 1, 1, .refutedPremise => true
  | "II-II.q62.a1", 2, 2, .refutedPremise => true
  | "II-II.q62.a1", 3, 3, .refutedPremise => true
  -- q62.a2
  | "II-II.q62.a2", 1, 1, .refutedPremise => true
  | "II-II.q62.a2", 2, 2, .distinguishedSecundumQuid => true
  | "II-II.q62.a2", 3, 3, .refutedPremise => true
  | "II-II.q62.a2", 4, 4, .distinguishedSecundumQuid => true
  -- q62.a3 (shifted, DirectResp 1)
  | "II-II.q62.a3", 1, 2, .refutedPremise => true
  | "II-II.q62.a3", 2, 3, .refutedPremise => true
  -- q62.a4 (shifted, DirectResp 1..2)
  | "II-II.q62.a4", 1, 3, .refutedPremise => true
  -- q62.a5
  | "II-II.q62.a5", 1, 1, .refutedPremise => true
  | "II-II.q62.a5", 2, 2, .distinguishedSecundumQuid => true
  | "II-II.q62.a5", 3, 3, .refutedPremise => true
  | "II-II.q62.a5", 4, 4, .refutedPremise => true
  | "II-II.q62.a5", 5, 5, .distinguishedSecundumQuid => true
  -- q62.a6
  | "II-II.q62.a6", 1, 1, .refutedPremise => true
  | "II-II.q62.a6", 2, 2, .refutedPremise => true
  | "II-II.q62.a6", 3, 3, .refutedPremise => true
  -- q62.a7
  | "II-II.q62.a7", 1, 1, .distinguishedSecundumQuid => true
  | "II-II.q62.a7", 2, 2, .refutedPremise => true
  | "II-II.q62.a7", 3, 3, .refutedPremise => true
  -- q62.a8
  | "II-II.q62.a8", 1, 1, .refutedPremise => true
  | "II-II.q62.a8", 2, 2, .distinguishedSecundumQuid => true
  | "II-II.q62.a8", 3, 3, .refutedPremise => true
  -- q63.a1
  | "II-II.q63.a1", 1, 1, .refutedPremise => true
  | "II-II.q63.a1", 2, 2, .distinguishedSecundumQuid => true
  | "II-II.q63.a1", 3, 3, .distinguishedSecundumQuid => true
  -- q63.a2
  | "II-II.q63.a2", 1, 1, .distinguishedSecundumQuid => true
  | "II-II.q63.a2", 2, 2, .refutedPremise => true
  | "II-II.q63.a2", 3, 3, .distinguishedSecundumQuid => true
  | "II-II.q63.a2", 4, 4, .refutedPremise => true
  -- q63.a3 (0 RES, DirectResp 1..3)
  -- q63.a4
  | "II-II.q63.a4", 1, 1, .distinguishedSecundumQuid => true
  | "II-II.q63.a4", 2, 2, .refutedPremise => true
  | "II-II.q63.a4", 3, 3, .refutedPremise => true
  | _, _, _, _ => false

/-- Exact `directeResponsus` flags for objections resolved directly in the `Respondeo`. -/
def witnessDirecteResponsusB (a : ArticulusId) (o : Nat) : Bool :=
  match a.stId, o with
  | "II-II.q60.a5", 3 => true
  | "II-II.q61.a3", 1 | "II-II.q61.a3", 2 | "II-II.q61.a3", 3 => true
  | "II-II.q62.a3", 1 => true
  | "II-II.q62.a4", 1 | "II-II.q62.a4", 2 => true
  | "II-II.q63.a3", 1 | "II-II.q63.a3", 2 | "II-II.q63.a3", 3 => true
  | _, _ => false

/-- Exact `obiectioRefutata` flags matching the Disputatio predicates. -/
def witnessObiectioRefutataB (a : ArticulusId) (o : Nat) : Bool :=
  match a.stId, o with
  | "II-II.q59.a1", 1 | "II-II.q59.a1", 2 | "II-II.q59.a1", 3 => true
  | "II-II.q60.a5", 3 => true
  | "II-II.q61.a3", 1 | "II-II.q61.a3", 2 | "II-II.q61.a3", 3 => true
  | "II-II.q62.a3", 1 => true
  | "II-II.q62.a4", 1 | "II-II.q62.a4", 2 => true
  | "II-II.q63.a3", 1 | "II-II.q63.a3", 2 | "II-II.q63.a3", 3 => true
  | _, _ => false

/-- Exact `concessumSecundumQuid` flags matching `q59.a2`. -/
def witnessConcessumB (a : ArticulusId) (o : Nat) : Bool :=
  match a.stId, o with
  | "II-II.q59.a2", 1 | "II-II.q59.a2", 2 | "II-II.q59.a2", 3 => true
  | _, _ => false

/-! ### Canonical Witness State (`witnessState`) -/

/--
@non_trivial_witness
Complete constructive instantiation of `II_II_Q59_Q63_DeIustitiaState` grounded in `Ω₀`,
`petrusViator`, `paulusViator`, and `omega0Ontologia`.
-/
def witnessState : II_II_Q59_Q63_DeIustitiaState where
  ip := witnessIP

  ordoModalis             := witnessOrdoModalis
  lexHumana               := witnessLexHumana
  distRatioIniustitiae    := witnessDistRatio
  relatioIurisLegis       := witnessRelatioIurisLegis
  derivatioLegisHumanae   := .conclusioExPrincipiis
  genusActusIudicii       := .actusHumanus
  genusActusIniustitiae   := .actusHumanus
  causalitasExHabitu      := .perSe
  causalitasSineHabitu    := .perAccidens
  mediumCommutativae      := .mediumRei
  mediumDistributivae     := .mediumRei
  proportionalitasComm    := .arithmetica
  proportionalitasDist    := .geometrica
  qualIniusteAgere        := ⟨fun r => r = ratioParticularis, fun _ _ => factumIustitiae⟩
  qualPatiVolens          := ⟨fun _ => factumFalseum, fun _ _ => factumIustitiae⟩
  qualIniustitiaMortale   := ⟨fun r => r = ratioParticularis, fun _ _ => factumIustitiae⟩
  qualContrapassum        := ⟨fun _ => factumFalseum, fun _ _ => factumIustitiae⟩
  qualRestitutioImmediata := ⟨fun r => r = ratioParticularis, fun _ _ => factumIustitiae⟩

  -- Q59
  q59_a1_iniustitiaEstVitiumAdAlterum                := factumIustitiae
  q59_a1_iniustitiaParticularisEstVitiumSpeciale     := factumIustitiae
  q59_a1_iniustitiaLegalisEstVitiumGenerale          := factumIustitiae
  q59_a1_iniustitiaLegalisContemnitBonumCommune      := factumIustitiae
  q59_a1_iniustitiaTantumGenerale                    := factumFalseum
  q59_a1_modusParticularis                           := .vitiumSpeciale
  q59_a1_modusLegalis                                := .vitiumGenerale

  q59_a2_voluntariumExElectioneEtHabituEstIniustusSimp := factumIustitiae
  q59_a2_sineElectioneVelHabituEstIniustusPerAccidens  := factumIustitiae
  q59_a2_omnisQuiAgitIniustumHabetHabitum              := factumFalseum

  q59_a3_nemoPatiturIniustumVolensSimpliciter        := factumIustitiae
  q59_a3_patiNocumentumVolensEstPerAccidens          := factumIustitiae
  q59_a3_patiIniustumContraVoluntatem                := factumIustitiae
  q59_a3_aliquisPatiturIniustumVolensSimpliciter     := factumFalseum

  q59_a4_iniustitiaExGenereEstPeccatumMortale        := factumIustitiae
  q59_a4_iniustitiaOpponiturCaritatiEtAequalitati    := factumIustitiae
  q59_a4_parvitasMateriaeRedditVeniale               := factumIustitiae
  q59_a4_imperfectioActusRedditVeniale               := factumIustitiae
  q59_a4_omnisIniustitiaSemperActuMortale            := factumFalseum

  -- Q60
  q60_a1_iudiciumEstActusRationis                    := factumIustitiae
  q60_a1_iudiciumDeterminatIus                       := factumIustitiae
  q60_a1_iudiciumRectumExInclinationeIustitiae       := factumIustitiae
  q60_a1_iudiciumPropriePertinetAdIustitiam          := factumIustitiae

  q60_a2_iudiciumLicitumExTribusCondicionibus        := factumIustitiae
  q60_a2_defectusInclinationisFacitIniquum           := factumIustitiae
  q60_a2_defectusAuctoritatisFacitUsurpatum          := factumIustitiae
  q60_a2_defectusPrudentiaeFacitTemerarium           := factumIustitiae
  q60_a2_statusDefectusInclinationis                 := .iudiciumIniquum
  q60_a2_statusDefectusAuctoritatis                  := .iudiciumUsurpatum
  q60_a2_statusDefectusPrudentiae                    := .iudiciumTemerarium
  q60_a2_iudicareSemperIllicitum                     := factumFalseum

  q60_a3_iudiciumExSuspicioneEstTemerarium           := factumIustitiae
  q60_a3_iudiciumExSuspicioneEstIllicitumEtIniustum  := factumIustitiae
  q60_a3_iudiciumRectumExigitIndiciaCerta            := factumIustitiae
  q60_a3_statusSuspicionis                           := .iudiciumTemerarium

  q60_a4_dubiaInMelioremPartemInterpretanda          := factumIustitiae
  q60_a4_sineIndiciisContrariisLaeditFamam           := factumIustitiae
  q60_a4_cautioPracticaNonEstIudiciumDefinitivum     := factumIustitiae

  q60_a5_secundumLegemScriptamIustamIudicandum       := factumIustitiae
  q60_a5_contraIusNaturaleNonEstLexVera              := factumIustitiae
  q60_a5_epikeiaInDefectuLegisUniversalis            := factumIustitiae
  q60_a5_semperSecundumLitteramEtiamContraIus        := factumFalseum

  q60_a6_iudiciumUsurpatumEstPerversum               := factumIustitiae
  q60_a6_iudiciumUsurpatumCarensAuctoritatePublica   := factumIustitiae
  q60_a6_iudiciumUsurpatumNonObligatEtEstIniustum    := factumIustitiae
  q60_a6_etiamMaterialiterVerumEstIllicitum          := factumIustitiae

  -- Q61
  q61_a1_duaeSpeciesIustitiaeParticularis            := factumIustitiae
  q61_a1_commutativaOrdinatPartemAdPartem            := factumIustitiae
  q61_a1_distributivaOrdinatTotumAdPartem            := factumIustitiae
  q61_a1_speciesCommutativa                          := .iustitiaCommutativa
  q61_a1_speciesDistributiva                         := .iustitiaDistributiva

  q61_a2_commutativaAequalitasArithmetica            := factumIustitiae
  q61_a2_distributivaAequalitasGeometrica            := factumIustitiae
  q61_a2_utraqueObservatMediumRei                    := factumIustitiae

  q61_a3_materiaRemotaCommunisResPersonaeActus       := factumIustitiae
  q61_a3_materiaProximaCommutativaVoluntariaEtInvol  := factumIustitiae
  q61_a3_materiaProximaDistributivaBonaCommunia      := factumIustitiae
  q61_a3_materiaProximaEademOmnino                   := factumFalseum

  q61_a4_iustumNonEstSimpliciterContrapassum         := factumIustitiae
  q61_a4_contrapassumNonHabetLocumInDistributiva     := factumIustitiae
  q61_a4_contrapassumAequivalensInCommutativaSecQuid := factumIustitiae
  q61_a4_iustumEstSimpliciterContrapassum            := factumFalseum

  -- Q62
  q62_a1_restitutioEstActusCommutativae              := factumIustitiae
  q62_a1_restitutioReinstauratAequalitatemRei        := factumIustitiae
  q62_a1_restitutioEstActusDistributivae             := factumFalseum
  q62_a1_actusPertinetAd                             := .iustitiaCommutativa

  q62_a2_restitutioNecessariaAdSalutemExSuppositione := factumIustitiae
  q62_a2_remissioDominiTollitNecessitatem            := factumIustitiae
  q62_a2_inImpossibilitateSufficitVotumRestituendi   := factumIustitiae
  q62_a2_restitutioNecessariaAbsolute                := factumFalseum

  q62_a3_restitutioSimplexSufficitIustitiae          := factumIustitiae
  q62_a3_restitutioMultiplicataEstPoenaIudicialis    := factumIustitiae
  q62_a3_multiplicatumSemperDebeturSineSententia     := factumFalseum
  q62_a3_modusRestitutionisDebitae                   := .restitutioSimplex
  q62_a3_modusPoenaeIudicialis                       := .restitutioMultiplicataPoenalis

  q62_a4_teneturQuiCausavitDamnumSineAcceptione      := factumIustitiae
  q62_a4_compensatioAequivalensExDamno               := factumIustitiae
  q62_a4_sineAcceptioneEtSineDamnoNonTenetur         := factumIustitiae
  q62_a4_modusCompensationis                         := .compensatioAequivalens

  q62_a5_regulariterReddendumVeroDomino              := factumIustitiae
  q62_a5_inPericuloGraviRetinendumVelPiiUsus         := factumIustitiae

  q62_a6_ablatorEtPossessorTenenturRestituere        := factumIustitiae
  q62_a6_obligatioRationeReiVelAcceptionisIniustae   := factumIustitiae

  q62_a7_cooperatioPositivaObligat                   := fun _ => factumIustitiae
  q62_a7_cooperatioNegativaExOfficioObligat          := fun _ => factumIustitiae
  q62_a7_solaOmissioSineOfficioNonObligat            := factumIustitiae
  q62_a7_obligatioCooperatorisEstSubsidiaria         := factumIustitiae
  q62_a7_plenaRestitutioUniusLiberatAlios            := factumIustitiae

  q62_a8_restitutioDebeturStatim                     := factumIustitiae
  q62_a8_excusaturDilatioPerCondiciones              := fun _ => factumIustitiae
  q62_a8_dilatioIniustaAggravatDamnum                := factumIustitiae

  -- Q63
  q63_a1_acceptioPersonarumEstPeccatum               := factumIustitiae
  q63_a1_opponiturIustitiaeDistributivae             := factumIustitiae
  q63_a1_exCondicioneIrrelevanti                     := factumIustitiae
  q63_a1_liberalitasExPropriisNonEstAcceptio         := factumIustitiae
  q63_a1_causaAcceptionis                            := .condicioIrrelevans

  q63_a2_inSpiritualibusLocumHabetAcceptio           := factumIustitiae
  q63_a2_praeferreMinusDignumEstPeccatum             := factumIustitiae
  q63_a2_sacramentaIdoneoEtGratiaNonSuntAcceptio     := factumIustitiae
  q63_a2_speciesBoni                                 := .bonumSpirituale

  q63_a3_honorRationeVirtutisAutOfficiiNonEstAcceptio := factumIustitiae
  q63_a3_honorExCondicioneExtrinsecaEstAcceptio       := factumIustitiae
  q63_a3_speciesBoni                                  := .honor
  q63_a3_causaDebitaHonoris                           := .virtusEtOfficium

  q63_a4_inIudiciisLocumHabetAcceptio                := factumIustitiae
  q63_a4_praeterMeritaCausaeEstPeccatum              := factumIustitiae
  q63_a4_corrompitDistributivamEtCommutativam        := factumIustitiae
  q63_a4_sententiaAcceptaEstIniquaEtPerversa         := factumIustitiae
  q63_a4_speciesBoni                                 := .sententiaIudicialis
  q63_a4_statusSententiae                            := .iudiciumIniquum

  -- Carrier tokens & IP-0591..IP-0595 predicates
  sampleToken           := ratioParticularis
  sampleLexToken        := ratioLegalis
  estVoluntarium        := fun r => r = ratioParticularis
  deficitInCasu         := fun l r => l = ratioLegalis ∧ r = ratioParticularis
  estCommutatio         := fun r => r = ratioParticularis
  estDistributio        := fun r => r = ratioLegalis
  aequalitasArithmetica := fun r => r = ratioParticularis
  aequalitasGeometrica  := fun r => r = ratioLegalis
  mediumOf              := fun _ => .mediumRei
  ablatumRetentum       := fun r => r = ratioParticularis
  nonRemissum           := fun r => r = ratioParticularis
  restitutioAdSalutem   := fun r => r = ratioParticularis

  -- Disputatio topology
  numObiectiones            := witnessNumObj
  numSedContra              := witnessNumSc
  numResponsiones           := witnessNumRes
  resolvit                  := fun a r o m => witnessResolvitB a r o m = true
  directeResponsus          := fun a o => witnessDirecteResponsusB a o = true
  estArticulusNonBijectivus := fun a => witnessNonBijective a = true
  sedContraValida           := fun a => witnessIsArticle26 a = true
  respondeoValida           := fun a => witnessIsArticle26 a = true
  obiectioRefutata          := fun a o => witnessObiectioRefutataB a o = true
  concessumSecundumQuid     := fun a o => witnessConcessumB a o = true

/-! ### Satisfaction Proofs -/

theorem witness_satisfies_Q59 : Q59Doctrine witnessState := by
  have hf : factumIustitiae := factumIustitiae_holds
  have hnf : ¬ factumFalseum := not_factumFalseum
  have hDist : ratioLegalis ≠ ratioParticularis := by decide
  refine ⟨⟨hf, rfl, rfl, rfl⟩, rfl, hDist,
    hf, hf, hf, hf, hnf, rfl, rfl,
    hf, hf, hnf, rfl, rfl, rfl, hf,
    hf, hf, hf, hnf, hnf, hf,
    hf, hf, hf, hf, hnf, rfl, rfl, hf, hf⟩

theorem witness_satisfies_Q60 : Q60Doctrine witnessState := by
  have hf : factumIustitiae := factumIustitiae_holds
  have hnf : ¬ factumFalseum := not_factumFalseum
  refine ⟨rfl, hf, hf, hf, hf,
    hf, hf, hf, hf, rfl, rfl, rfl, hnf,
    hf, hf, hf, rfl,
    hf, hf, hf,
    Or.inl rfl, hf, hf, hf, hnf,
    hf, hf, hf, hf⟩

theorem witness_satisfies_Q61 : Q61Doctrine witnessState := by
  have hf : factumIustitiae := factumIustitiae_holds
  have hnf : ¬ factumFalseum := not_factumFalseum
  refine ⟨hf, hf, hf, rfl, rfl,
    rfl, rfl, rfl, rfl, hf, hf, hf,
    hf, hf, hf, hnf,
    hf, hf, hf, hnf, hnf, hf⟩

theorem witness_satisfies_Q62 : Q62Doctrine witnessState := by
  have hf : factumIustitiae := factumIustitiae_holds
  have hnf : ¬ factumFalseum := not_factumFalseum
  have hNotAbs : ¬ witnessState.ordoModalis.necessariumAbsolute
      (witnessState.restitutioAdSalutem witnessState.sampleToken) := by
    intro h
    exact hnf h.2
  refine ⟨hf, hf, hnf, rfl,
    hf, hf, hf, hnf, rfl, hNotAbs,
    hf, hf, hnf, rfl, rfl,
    hf, hf, hf, rfl,
    hf, hf,
    hf, hf,
    hf, hf, hf, hf, hf, hf,
    hf, hf, hf, hf, hf, hf,
    hf, hf, hf, hf, hf, hf, rfl, hf⟩

theorem witness_satisfies_Q63 : Q63Doctrine witnessState := by
  have hf : factumIustitiae := factumIustitiae_holds
  refine ⟨hf, hf, hf, hf, rfl,
    hf, hf, hf, rfl,
    hf, hf, rfl, rfl,
    hf, hf, hf, hf, rfl, rfl⟩

theorem witness_satisfies_disputatio : DisputatioSoundness witnessState := by
  repeat' constructor

theorem witness_satisfies_implicit_premises : ImplicitPremisesApplied witnessState := by
  have hNe : ratioLegalis ≠ ratioParticularis := by decide
  have hIdNe : petrusViator.personId ≠ paulusViator.personId := by decide
  have hPotPet : omega0Ontologia.habetPotentiamPass (.homo petrusViator) := by
    simp [omega0Ontologia]
  refine ⟨hNe, hIdNe, hPotPet, rfl, rfl,
    fun _ _ _ => hNe,
    fun _ _ h => not_factumFalseum h,
    fun _ _ _ => rfl,
    fun _ => ⟨fun _ => ⟨rfl, rfl⟩, fun h => False.elim (hNe h.symm)⟩,
    fun _ _ _ => rfl⟩

/--
@non_trivial_witness
Main soundness theorem proving that `witnessState` grounded in `Ω₀` satisfies the full
adjudicated `RespondeoBody` of `ST II-II, qq. 59-63`.
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q59_Q63_DeIustitia.RespondeoBody witnessState :=
  ⟨witness_satisfies_Q59,
   witness_satisfies_Q60,
   witness_satisfies_Q61,
   witness_satisfies_Q62,
   witness_satisfies_Q63,
   witness_satisfies_disputatio,
   witness_satisfies_implicit_premises⟩

end FormalSumma.Models.II_II_Q59_Q63_DeIustitiaModel
