import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.I_II_Q16_Q18_DeActibusHumanis

/-!
@provenance st_id="I-II.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "UltimusFinis", "Electio", "Ratio", "Imperium", "Habitus", "Virtus", "Simpliciter", "SecundumQuid", "Ens", "Esse", "Substantia", "Accidens", "Motus", "Conveniens", "PerSe", "PerAccidens", "Natura", "Circumstantia"]
@english_summary "Adjudicated Lean 4 formalization of Summa Theologiae I-II, qq. 16-18 (De usu, De imperio, and De bonitate et malitia humanorum actuum in generali; 24 articles, S3_ACTION_LAW_VIRTUE), reconciling BlindA and BlindB specifications against the Aquinas corpus and ImplicitPremises IP-0161..IP-0165, with explicit non-bijective Disputatio encodings for I-II.q17.a6 and I-II.q17.a8."

## Adjudication Record (BlindA vs. BlindB)
1. `I-II.q17.a4` (Unity vs. distinction of `imperium` and commanded act):
   - BlindA asserts `¬ distinctioActuum.idemRe i a ∧ distinctioActuum.differensRatione i a`,
     matching `ImplicitPremises.bridge_ip_0162_imperium_unity_and_distinction`.
   - BlindB asserts `idemRe c a ∧ differensRatione c a`.
   - Adjudicated in favor of BlindA + IP-0162: command and the commanded act are distinct acts
     of diverse powers (not identical *re*), yet form one *totum* *in genere moris* as form and
     matter, retaining BlindB's `RespectusUnitatisImperii` qualification.
2. `I-II.q18.a7` (Subordination of moral species when object is *per se* ordered to end):
   - BlindA asserts `perSe → contineturSubGenere (speciesExObiecto a) (speciesExFine a)`,
     matching `ImplicitPremises` IP-0165 and ST I-II, q. 18, a. 7 *respondeo* ("the specific
     difference derived from the end, is more general; and that the difference derived from an
     object which of itself is ordained to that end, is a specific difference in relation to the
     former").
   - BlindB inverts the direction (`subsumiturUtSubGenere sF sO`).
   - Adjudicated in favor of BlindA + IP-0165: `speciesExObiecto` is contained under
     `speciesExFine` under *per se* ordination; under *per accidens* ordination neither species
     is contained under the other.
3. `I-II.q16.a4` vs. `I-II.q17.a3` (Disambiguation of `usus`):
   - Executive use (`ususInPotentiaExecutiva`) follows both `electio` and `imperium`, whereas
     referring use in reason (`ususInRationeReferente`) precedes `imperium`, keeping both
     orderings jointly consistent.
4. `I-II.q17.a9` (External members):
   - Combines BlindA's organic-impediment qualification with BlindB's `despoticus` organ-obedience
     contrast (referencing *Politics* I.2/I.5 as cited in q. 17, a. 7), restricted to unimpeded
     voluntary acts of motive-power organs.
5. `I-II.q17.a6` and `I-II.q17.a8` (Non-bijective Disputatio):
   - Encodes both exact inductive maps (`mappaDisputatioQ17A6`, `directRespQ17A6`,
     `mappaDisputatioQ17A8`) and state-level soundness propositions for `sc`, `obj`, `res`, and
     direct *respondeo* resolution.
-/

namespace FormalSumma.Adjudicated.I_II_Q16_Q18_DeActibusHumanis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q16_Q18_DeActibusHumanis

/-! ### Domain Taxonomies (Reconciled from BlindA & BlindB) -/

/-- Qualifying respects (*respectus*) for *usus* (`ST I-II, q. 16`). -/
inductive RespectusUsus where
  | secundumPropriamRationem
  | secundumInstinctumNaturalem
  | secundumFinemIntermedium
  | secundumFinemUltimumPerSe
  | secundumOrdinationemRationis
  deriving DecidableEq, Repr

/-- Qualifying respects (*respectus*) for *imperium* (`ST I-II, q. 17`). -/
inductive RespectusImperii where
  | secundumOrdinationemRationis
  | secundumVirtutemMoventemVoluntatis
  | secundumUsusInRationeReferente
  | secundumUsusInPotentiaExecutiva
  | secundumTotumMorale
  | secundumPartesPotentiarum
  | secundumExercitiumActus
  | secundumAssensumEvidentem
  | secundumAssensumNonEvidentem
  | secundumActumNaturalemSineApprehensione
  | secundumDispositionemExteriorem
  | secundumImpedimentumOrgani
  deriving DecidableEq, Repr

/-- Respects qualifying the unity and distinction of command and commanded act (`ST I-II, q. 17, a. 4`). -/
inductive RespectusUnitatisImperii where
  | secundumFormamEtMateriamActusHumani
  | secundumDiversasPotentias
  deriving DecidableEq, Repr

/-- Qualifying respects (*respectus*) for moral goodness and malice (`ST I-II, q. 18`). -/
inductive RespectusBonitatis where
  | secundumEsseActuale
  | secundumPlenitudinemEssendi
  | secundumObiectum
  | secundumCircumstantiam
  | secundumFinem
  | secundumSpeciem
  | secundumIndividuum
  deriving DecidableEq, Repr

/-- Soul powers involved in *usus* and *imperium*. -/
inductive FacultasActus where
  | ratio
  | voluntas
  | appetitusSensitivus
  | animaVegetabilis
  | potentiaMotivaExterna
  deriving DecidableEq, Repr

/-- Distinction of appetite (*appetitus naturalis*, *animalis*, *rationalis*) (`ST I-II, q. 17, a. 8`). -/
inductive ModusAppetitus where
  | appetitusNaturalis
  | appetitusAnimalis
  | appetitusRationalis
  deriving DecidableEq, Repr

/-- Mode of governance distinguishing despotic from politic/royal supremacy (`ST I-II, q. 17, aa. 7, 9`). -/
inductive ModusPrincipatus where
  | despoticus
  | politicusEtRegalis
  deriving DecidableEq, Repr

/-- Twofold relation of the will to the thing willed (`ST I-II, q. 16, a. 4`). -/
inductive HabitudoVoluntatis where
  | proportioInternaAdRem
  | realisAssecutioVelExsecutio
  deriving DecidableEq, Repr

/-- Two senses of *usus* compared to *imperium* (`ST I-II, q. 17, a. 3`). -/
inductive RatioUsusAdImperium where
  | ususInRationeReferente
  | ususPotentiaeExsecutivae
  deriving DecidableEq, Repr

/-- Moral qualification of an action (`bonum`, `malum`, `indifferens`). -/
inductive QualitasMoralis where
  | bonum
  | malum
  | indifferens
  deriving DecidableEq, Repr

/-- Relation of an act's object to the order of *ratio* (`ST I-II, q. 18, aa. 2, 5, 8`). -/
inductive ConditioObiecti where
  | conveniensRationi
  | repugnansRationi
  | neuterAdRationem
  deriving DecidableEq, Repr

/-- Effect of a circumstance on moral species versus degree (`ST I-II, q. 18, aa. 10-11`). -/
inductive ConditioCircumstantiae where
  | mutatOrdinemRationisSpecialem
  | augetQuantitatemTantum
  deriving DecidableEq, Repr

/-! ### Explicit Non-Bijective Disputatio Maps (`I-II.q17.a6` & `I-II.q17.a8`) -/

/-- Disputatio reply taxonomy matching the packet map. -/
inductive ModusResponsionis where
  | refutatioPraemissae
  | distinctioSecundumQuid
  | responsioDirectaInCorpore
  deriving DecidableEq, Repr

/-- Objections of `I-II.q17.a6` (3 OBJ, 1 SC, 2 RES; `obj3` answered directly in *respondeo*). -/
inductive ObiectioQ17A6 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Dedicated *ad* replies of `I-II.q17.a6` (`RES_1`, `RES_2`). -/
inductive ResponsioQ17A6 where
  | res1
  | res2
  deriving DecidableEq, Repr

/-- Exact non-bijective *ad*-reply map for `I-II.q17.a6`:
`[RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE]`. -/
def mappaDisputatioQ17A6 : ResponsioQ17A6 → ObiectioQ17A6 × ModusResponsionis
  | ResponsioQ17A6.res1 => (ObiectioQ17A6.obj1, ModusResponsionis.refutatioPraemissae)
  | ResponsioQ17A6.res2 => (ObiectioQ17A6.obj2, ModusResponsionis.refutatioPraemissae)

/-- Direct-response indicator for `I-II.q17.a6`: `OBJ_3` is answered directly in *respondeo*. -/
def directRespQ17A6 : ObiectioQ17A6 → Bool
  | ObiectioQ17A6.obj3 => true
  | _ => false

/-- Proof that `I-II.q17.a6` has a non-bijective (non-surjective) *ad*-reply map whose missing
objection `obj3` is resolved directly in the *respondeo*. -/
theorem mappaDisputatioQ17A6_non_bijective :
    mappaDisputatioQ17A6 .res1 = (.obj1, .refutatioPraemissae) ∧
    mappaDisputatioQ17A6 .res2 = (.obj2, .refutatioPraemissae) ∧
    (∀ r : ResponsioQ17A6, (mappaDisputatioQ17A6 r).1 ≠ .obj3) ∧
    directRespQ17A6 .obj3 = true ∧
    directRespQ17A6 .obj1 = false ∧
    directRespQ17A6 .obj2 = false := by
  refine ⟨rfl, rfl, ?_, rfl, rfl, rfl⟩
  intro r
  cases r <;> decide

/-- Objections of `I-II.q17.a8` (3 OBJ, 1 SC, 3 RES, many-to-many relation). -/
inductive ObiectioQ17A8 where
  | obj1
  | obj2
  | obj3
  deriving DecidableEq, Repr

/-- Dedicated *ad* replies of `I-II.q17.a8` (`RES_1`, `RES_2`, `RES_3`). -/
inductive ResponsioQ17A8 where
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Exact many-to-many Disputatio map for `I-II.q17.a8`:
`[RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_1,OBJ_2,OBJ_3:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]`. -/
def mappaDisputatioQ17A8 : ResponsioQ17A8 → ObiectioQ17A8 → Option ModusResponsionis
  | ResponsioQ17A8.res1, ObiectioQ17A8.obj1 => some ModusResponsionis.refutatioPraemissae
  | ResponsioQ17A8.res2, ObiectioQ17A8.obj1 => some ModusResponsionis.distinctioSecundumQuid
  | ResponsioQ17A8.res2, ObiectioQ17A8.obj2 => some ModusResponsionis.distinctioSecundumQuid
  | ResponsioQ17A8.res2, ObiectioQ17A8.obj3 => some ModusResponsionis.distinctioSecundumQuid
  | ResponsioQ17A8.res3, ObiectioQ17A8.obj3 => some ModusResponsionis.refutatioPraemissae
  | _, _ => none

/-- Proof characterizing the exact many-to-many (non-bijective) structure of `I-II.q17.a8`:
all 5 active links, all 4 absent links, `res2` covering all 3 objections, and `obj1`/`obj3`
each receiving 2 distinct replies. -/
theorem mappaDisputatioQ17A8_many_to_many :
    mappaDisputatioQ17A8 .res1 .obj1 = some .refutatioPraemissae ∧
    mappaDisputatioQ17A8 .res2 .obj1 = some .distinctioSecundumQuid ∧
    mappaDisputatioQ17A8 .res2 .obj2 = some .distinctioSecundumQuid ∧
    mappaDisputatioQ17A8 .res2 .obj3 = some .distinctioSecundumQuid ∧
    mappaDisputatioQ17A8 .res3 .obj3 = some .refutatioPraemissae ∧
    mappaDisputatioQ17A8 .res1 .obj2 = none ∧
    mappaDisputatioQ17A8 .res1 .obj3 = none ∧
    mappaDisputatioQ17A8 .res3 .obj1 = none ∧
    mappaDisputatioQ17A8 .res3 .obj2 = none ∧
    (∃ (r : ResponsioQ17A8) (o1 o2 : ObiectioQ17A8),
      o1 ≠ o2 ∧ (mappaDisputatioQ17A8 r o1).isSome ∧ (mappaDisputatioQ17A8 r o2).isSome) ∧
    (∃ (o : ObiectioQ17A8) (r1 r2 : ResponsioQ17A8),
      r1 ≠ r2 ∧ (mappaDisputatioQ17A8 r1 o).isSome ∧ (mappaDisputatioQ17A8 r2 o).isSome) := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, ?_, ?_⟩
  · exact ⟨.res2, .obj1, .obj2, by decide, rfl, rfl⟩
  · exact ⟨.obj1, .res1, .res2, by decide, rfl, rfl⟩

/-! ### Open Adjudicated State Record & Restrictive `RespondeoBody` -/

/--
Open, clean record representing the doctrinal state of `ST I-II, qq. 16-18` (24 articles)
together with the isolated Scholastic bridge premises (`IP-0161`..`IP-0165`). Individual `Prop`
fields can be instantiated over `Ω₀` or flipped independently to construct counterfeit-satisfiable
mutants without modifying this module.
-/
structure I_II_Q16_Q18_DeActibusHumanisState where
  /-- Isolated unstated Scholastic/Aristotelian/Patristic bridge premises (`IP-0161`..`IP-0165`). -/
  ip : ImplicitPremisesI_II_Q16_Q18_DeActibusHumanis
  -- ST I-II, q. 16 (De usu)
  q16_a1_usus_est_actus_voluntatis             : Prop
  q16_a1_usus_applicat_ad_operationem          : Prop
  q16_a1_usus_praesupponit_rationem            : Prop
  q16_a1_usus_movet_potentias_executivas       : Prop
  q16_a2_bruta_non_cognoscunt_proportionem     : Prop
  q16_a2_bruta_non_utuntur_simpliciter         : Prop
  q16_a2_bruta_usus_secundum_instinctum        : Prop
  q16_a2_rationalia_utuntur_simpliciter        : Prop
  q16_a3_ultimus_finis_non_sub_usu_simpliciter : Prop
  q16_a3_ultimus_finis_sub_fruitione           : Prop
  q16_a3_ad_finem_sub_usu_simpliciter          : Prop
  q16_a3_finis_intermedius_secundum_quid       : Prop
  q16_a4_electio_proportio_interna             : Prop
  q16_a4_usus_exec_assecutio_realis            : Prop
  q16_a4_electio_praecedit_usum_exec           : Prop
  q16_a4_usus_exec_non_praecedit_electionem    : Prop
  -- ST I-II, q. 17 (De imperio)
  q17_a1_imperium_essentialiter_rationis       : Prop
  q17_a1_imperium_ordinat_cum_intimatione      : Prop
  q17_a1_imperium_praesupponit_voluntatem      : Prop
  q17_a1_imperium_vis_motiva_secundum_quid     : Prop
  q17_a2_bruta_non_habent_rationem_nec_imp     : Prop
  q17_a2_bruta_agunt_impetu_naturali           : Prop
  q17_a2_imperare_exigit_rationem_et_volunt    : Prop
  q17_a3_usus_referens_praecedit_imperium      : Prop
  q17_a3_imperium_praecedit_usum_exec          : Prop
  q17_a3_imperium_non_praecedit_usus_ref       : Prop
  q17_a4_unum_in_genere_moris_totum            : Prop
  q17_a4_materia_forma_unitas                  : Prop
  q17_a4_non_idem_re_diversae_potentiae        : Prop
  q17_a4_differens_ratione                     : Prop
  q17_a5_voluntas_imperatur_in_potestate       : Prop
  q17_a5_primus_motus_non_imperatur            : Prop
  q17_a5_existit_primus_motus_uncommanded      : Prop
  q17_a6_ratio_reflectitur_exercitium_imp      : Prop
  q17_a6_assensus_evidens_non_imperatur        : Prop
  q17_a6_assensus_non_evidens_imperatur        : Prop
  q17_a6_disputatio_sc_et_directResp           : Prop
  q17_a7_appetitus_sensitivus_animalis         : Prop
  q17_a7_principatus_politicus_et_regalis      : Prop
  q17_a7_principatus_non_despoticus            : Prop
  q17_a7_resistentia_motus_praevenientis       : Prop
  q17_a8_vegetabile_appetitus_naturalis        : Prop
  q17_a8_vegetabile_non_imperatur_simpliciter  : Prop
  q17_a8_vegetabile_dispositio_secundum_quid   : Prop
  q17_a8_disputatio_multi_to_multi             : Prop
  q17_a9_membra_organa_potentiae_motivae       : Prop
  q17_a9_membra_voluntaria_despotice_imp       : Prop
  q17_a9_membra_impedita_vel_involunt_exempta  : Prop
  -- ST I-II, q. 18 (De bonitate et malitia humanorum actuum in generali)
  q18_a1_bonitas_secundum_esse_actuale         : Prop
  q18_a1_plenitudo_bonum_defectus_malum        : Prop
  q18_a1_existit_actus_humanus_malus           : Prop
  q18_a2_bonitas_malitia_ex_obiecto_ratione    : Prop
  q18_a3_circumstantia_analoga_accidenti       : Prop
  q18_a3_defectus_circumstantiae_inducit_malum : Prop
  q18_a4_bonitas_malitia_ex_fine               : Prop
  q18_a4_bonum_ex_integra_causa_iff            : Prop
  q18_a5_species_ex_obiecto_ratione            : Prop
  q18_a5_existunt_bona_et_mala_in_specie       : Prop
  q18_a6_species_ex_fine_formalis_interior     : Prop
  q18_a6_species_ex_obiecto_materialis_ext     : Prop
  q18_a7_per_se_obiectum_sub_fine              : Prop
  q18_a7_per_accidens_neutra_sub_altera        : Prop
  q18_a8_existit_indifferens_in_specie         : Prop
  q18_a9_nullus_actus_humanus_indifferens      : Prop
  q18_a9_actus_hominis_potest_esse_indifferens : Prop
  q18_a10_circumstantia_speciem_iff_ratio      : Prop
  q18_a10_existit_circumstantia_specificans    : Prop
  q18_a11_existit_augmentum_sine_nova_specie   : Prop
  q18_a11_non_omne_augmentum_mutat_speciem     : Prop

/-- Conjunction of the adjudicated `ST I-II, q. 16` propositions (*De usu*). -/
def RespondeoQ16 (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  M.q16_a1_usus_est_actus_voluntatis ∧
  M.q16_a1_usus_applicat_ad_operationem ∧
  M.q16_a1_usus_praesupponit_rationem ∧
  M.q16_a1_usus_movet_potentias_executivas ∧
  M.q16_a2_bruta_non_cognoscunt_proportionem ∧
  M.q16_a2_bruta_non_utuntur_simpliciter ∧
  M.q16_a2_bruta_usus_secundum_instinctum ∧
  M.q16_a2_rationalia_utuntur_simpliciter ∧
  M.q16_a3_ultimus_finis_non_sub_usu_simpliciter ∧
  M.q16_a3_ultimus_finis_sub_fruitione ∧
  M.q16_a3_ad_finem_sub_usu_simpliciter ∧
  M.q16_a3_finis_intermedius_secundum_quid ∧
  M.q16_a4_electio_proportio_interna ∧
  M.q16_a4_usus_exec_assecutio_realis ∧
  M.q16_a4_electio_praecedit_usum_exec ∧
  M.q16_a4_usus_exec_non_praecedit_electionem

/-- Conjunction of the adjudicated `ST I-II, q. 17` propositions (*De imperio*). -/
def RespondeoQ17 (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  M.q17_a1_imperium_essentialiter_rationis ∧
  M.q17_a1_imperium_ordinat_cum_intimatione ∧
  M.q17_a1_imperium_praesupponit_voluntatem ∧
  M.q17_a1_imperium_vis_motiva_secundum_quid ∧
  M.q17_a2_bruta_non_habent_rationem_nec_imp ∧
  M.q17_a2_bruta_agunt_impetu_naturali ∧
  M.q17_a2_imperare_exigit_rationem_et_volunt ∧
  M.q17_a3_usus_referens_praecedit_imperium ∧
  M.q17_a3_imperium_praecedit_usum_exec ∧
  M.q17_a3_imperium_non_praecedit_usus_ref ∧
  M.q17_a4_unum_in_genere_moris_totum ∧
  M.q17_a4_materia_forma_unitas ∧
  M.q17_a4_non_idem_re_diversae_potentiae ∧
  M.q17_a4_differens_ratione ∧
  M.q17_a5_voluntas_imperatur_in_potestate ∧
  M.q17_a5_primus_motus_non_imperatur ∧
  M.q17_a5_existit_primus_motus_uncommanded ∧
  M.q17_a6_ratio_reflectitur_exercitium_imp ∧
  M.q17_a6_assensus_evidens_non_imperatur ∧
  M.q17_a6_assensus_non_evidens_imperatur ∧
  M.q17_a7_appetitus_sensitivus_animalis ∧
  M.q17_a7_principatus_politicus_et_regalis ∧
  M.q17_a7_principatus_non_despoticus ∧
  M.q17_a7_resistentia_motus_praevenientis ∧
  M.q17_a8_vegetabile_appetitus_naturalis ∧
  M.q17_a8_vegetabile_non_imperatur_simpliciter ∧
  M.q17_a8_vegetabile_dispositio_secundum_quid ∧
  M.q17_a9_membra_organa_potentiae_motivae ∧
  M.q17_a9_membra_voluntaria_despotice_imp ∧
  M.q17_a9_membra_impedita_vel_involunt_exempta

/-- Conjunction of the adjudicated `ST I-II, q. 18` propositions (*De bonitate et malitia*). -/
def RespondeoQ18 (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  M.q18_a1_bonitas_secundum_esse_actuale ∧
  M.q18_a1_plenitudo_bonum_defectus_malum ∧
  M.q18_a1_existit_actus_humanus_malus ∧
  M.q18_a2_bonitas_malitia_ex_obiecto_ratione ∧
  M.q18_a3_circumstantia_analoga_accidenti ∧
  M.q18_a3_defectus_circumstantiae_inducit_malum ∧
  M.q18_a4_bonitas_malitia_ex_fine ∧
  M.q18_a4_bonum_ex_integra_causa_iff ∧
  M.q18_a5_species_ex_obiecto_ratione ∧
  M.q18_a5_existunt_bona_et_mala_in_specie ∧
  M.q18_a6_species_ex_fine_formalis_interior ∧
  M.q18_a6_species_ex_obiecto_materialis_ext ∧
  M.q18_a7_per_se_obiectum_sub_fine ∧
  M.q18_a7_per_accidens_neutra_sub_altera ∧
  M.q18_a8_existit_indifferens_in_specie ∧
  M.q18_a9_nullus_actus_humanus_indifferens ∧
  M.q18_a9_actus_hominis_potest_esse_indifferens ∧
  M.q18_a10_circumstantia_speciem_iff_ratio ∧
  M.q18_a10_existit_circumstantia_specificans ∧
  M.q18_a11_existit_augmentum_sine_nova_specie ∧
  M.q18_a11_non_omne_augmentum_mutat_speciem

/-- Non-bijective Disputatio soundness for `I-II.q17.a6` and `I-II.q17.a8`. -/
def RespondeoDisputatio (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  M.q17_a6_disputatio_sc_et_directResp ∧
  (∀ r : ResponsioQ17A6, (mappaDisputatioQ17A6 r).1 ≠ .obj3) ∧
  directRespQ17A6 .obj3 = true ∧
  M.q17_a8_disputatio_multi_to_multi ∧
  mappaDisputatioQ17A8 .res1 .obj1 = some .refutatioPraemissae ∧
  mappaDisputatioQ17A8 .res2 .obj1 = some .distinctioSecundumQuid ∧
  mappaDisputatioQ17A8 .res2 .obj2 = some .distinctioSecundumQuid ∧
  mappaDisputatioQ17A8 .res2 .obj3 = some .distinctioSecundumQuid ∧
  mappaDisputatioQ17A8 .res3 .obj3 = some .refutatioPraemissae

/-- Conjunction of the five unstated Scholastic/Aristotelian/Patristic bridge premises. -/
def RespondeoIP (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  M.ip.ip_0161_augustinian_uti_frui_and_faculty_coordination ∧
  M.ip.ip_0162_imperium_synergy_and_hylomorphic_act_unity ∧
  M.ip.ip_0163_non_regress_self_reflexivity_and_politic_rule ∧
  M.ip.ip_0164_ens_bonum_convertibility_and_integra_causa ∧
  M.ip.ip_0165_formal_object_specification_and_ratio_measure

/-- Restrictive `RespondeoBody` conjoining all key doctrinal theses of `ST I-II, qq. 16-18`,
explicit non-bijective Disputatio soundness for `I-II.q17.a6` and `I-II.q17.a8`, and
`IP-0161`..`IP-0165` (never vacuous). -/
def RespondeoBody (M : I_II_Q16_Q18_DeActibusHumanisState) : Prop :=
  RespondeoQ16 M ∧ RespondeoQ17 M ∧ RespondeoQ18 M ∧ RespondeoDisputatio M ∧ RespondeoIP M

/-! ### 24 Adjudicated Article Theorems (`I-II.q16.a1` .. `I-II.q18.a11`) -/

/--
@provenance st_id="I-II.q16.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "Voluntas", "Ratio", "ActusHumanus", "Motus"]
@english_summary "Use (uti) implies applying a thing to an operation and is primarily an act of the will moving executive powers, presupposing a directing act of reason."
-/
theorem thm_I_II_q16_a1 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q16_a1_usus_est_actus_voluntatis ∧
    M.q16_a1_usus_applicat_ad_operationem ∧
    M.q16_a1_usus_praesupponit_rationem ∧
    M.q16_a1_usus_movet_potentias_executivas ∧
    M.ip.ip_0161_augustinian_uti_frui_and_faculty_coordination ∧
    FacultasActus.voluntas ≠ FacultasActus.ratio := by
  rcases hB with ⟨h16, _, _, _, hIP⟩
  exact ⟨h16.1, h16.2.1, h16.2.2.1, h16.2.2.2.1, hIP.1, fun h => FacultasActus.noConfusion h⟩

/--
@provenance st_id="I-II.q16.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "Ratio", "Substantia", "Simpliciter", "SecundumQuid", "Natura"]
@english_summary "Proper use simpliciter belongs only to rational creatures apprehending the proportion of means to end; irrational animals lack use simpliciter and exhibit only a likeness of use secundum quid by natural instinct."
-/
theorem thm_I_II_q16_a2 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q16_a2_bruta_non_cognoscunt_proportionem ∧
    M.q16_a2_bruta_non_utuntur_simpliciter ∧
    M.q16_a2_bruta_usus_secundum_instinctum ∧
    M.q16_a2_rationalia_utuntur_simpliciter ∧
    (∀ {α : Type} (P : QualifiedPred α RespectusUsus) (x : α),
      ¬ P.simpliciter x →
      P.secundumQuid RespectusUsus.secundumInstinctumNaturalem x →
      ¬ P.simpliciter x ∧ P.secundumQuid RespectusUsus.secundumInstinctumNaturalem x) ∧
    (∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.substantiaCompositaRationalis →
      O.gradus x ≠ GradusEntis.substantiaCorporeaBruta) := by
  rcases hB with ⟨h16, _, _, _, hIP⟩
  have hBr := M.ip.bridge_ip_0161_uti_frui_and_grades hIP.1
  rcases h16 with ⟨_, _, _, _, hNP, hNS, hSec, hRat, _⟩
  exact ⟨hNP, hNS, hSec, hRat,
    fun P x hN hS => hBr.1 P x RespectusUsus.secundumInstinctumNaturalem hN hS,
    hBr.2⟩

/--
@provenance st_id="I-II.q16.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "UltimusFinis", "Simpliciter", "SecundumQuid"]
@english_summary "By the Augustinian uti/frui distinction, strict use regards only things ordered to the end (ea quae sunt ad finem), not the ultimus finis (which is enjoyed rather than used); intermediate ends admit use secundum quid insofar as ordered further."
-/
theorem thm_I_II_q16_a3 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q16_a3_ultimus_finis_non_sub_usu_simpliciter ∧
    M.q16_a3_ultimus_finis_sub_fruitione ∧
    M.q16_a3_ad_finem_sub_usu_simpliciter ∧
    M.q16_a3_finis_intermedius_secundum_quid ∧
    M.ip.ip_0161_augustinian_uti_frui_and_faculty_coordination ∧
    RespectusUsus.secundumFinemIntermedium ≠ RespectusUsus.secundumFinemUltimumPerSe := by
  rcases hB with ⟨h16, _, _, _, hIP⟩
  rcases h16 with ⟨_, _, _, _, _, _, _, _, hU1, hU2, hU3, hU4, _⟩
  exact ⟨hU1, hU2, hU3, hU4, hIP.1, fun h => RespectusUsus.noConfusion h⟩

/--
@provenance st_id="I-II.q16.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Usus", "Electio", "ActusHumanus", "Motus"]
@english_summary "Choice (electio) terminates in the will's internal proportion to the means, whereas executive use (usus) applies powers to real execution; therefore choice precedes executive use and not conversely."
-/
theorem thm_I_II_q16_a4 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q16_a4_electio_proportio_interna ∧
    M.q16_a4_usus_exec_assecutio_realis ∧
    M.q16_a4_electio_praecedit_usum_exec ∧
    M.q16_a4_usus_exec_non_praecedit_electionem ∧
    HabitudoVoluntatis.proportioInternaAdRem ≠ HabitudoVoluntatis.realisAssecutioVelExsecutio := by
  rcases hB with ⟨h16, _, _, _, _⟩
  rcases h16 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hE1, hE2, hE3, hE4⟩
  exact ⟨hE1, hE2, hE3, hE4, fun h => HabitudoVoluntatis.noConfusion h⟩

/--
@provenance st_id="I-II.q17.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "Simpliciter", "SecundumQuid", "Motus"]
@english_summary "Command (imperium) is essentially an act of reason ordering with a motion of intimation, presupposing a prior act of the will from which it retains motive efficacy secundum quid."
-/
theorem thm_I_II_q17_a1 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q17_a1_imperium_essentialiter_rationis ∧
    M.q17_a1_imperium_ordinat_cum_intimatione ∧
    M.q17_a1_imperium_praesupponit_voluntatem ∧
    M.q17_a1_imperium_vis_motiva_secundum_quid ∧
    (∀ {α : Type} (P : QualifiedPred α RespectusImperii) (i : α),
      P.simpliciter i →
      P.secundumQuid RespectusImperii.secundumVirtutemMoventemVoluntatis i →
      P.simpliciter i ∧
      P.secundumQuid RespectusImperii.secundumVirtutemMoventemVoluntatis i) := by
  rcases hB with ⟨_, h17, _, _, hIP⟩
  have hBr := M.ip.bridge_ip_0162_imperium_unity_and_distinction hIP.2.1
  rcases h17 with ⟨h1, h2, h3, h4, _⟩
  exact ⟨h1, h2, h3, h4,
    fun P i hS hSec => hBr.2 P i RespectusImperii.secundumVirtutemMoventemVoluntatis hS hSec⟩

/--
@provenance st_id="I-II.q17.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "Substantia", "Natura"]
@english_summary "Because command intimates an ordered direction belonging to reason, irrational animals lack command and act by natural impulse, separating rational and brute grades of being."
-/
theorem thm_I_II_q17_a2 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q17_a2_bruta_non_habent_rationem_nec_imp ∧
    M.q17_a2_bruta_agunt_impetu_naturali ∧
    M.q17_a2_imperare_exigit_rationem_et_volunt ∧
    (∀ {U : Type} (O : OntologiaPrima U) (x : U),
      O.gradus x = GradusEntis.substantiaCompositaRationalis →
      O.gradus x ≠ GradusEntis.substantiaCorporeaBruta) := by
  rcases hB with ⟨_, h17, _, _, hIP⟩
  have hBr := M.ip.bridge_ip_0161_uti_frui_and_grades hIP.1
  rcases h17 with ⟨_, _, _, _, h5, h6, h7, _⟩
  exact ⟨h5, h6, h7, hBr.2⟩

/--
@provenance st_id="I-II.q17.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "Electio", "SecundumQuid"]
@english_summary "Use in reason referring means to the end precedes command, whereas command precedes executive use in the commanded power, harmonizing with I-II.q16.a4's ordering of choice before executive use."
-/
theorem thm_I_II_q17_a3 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q17_a3_usus_referens_praecedit_imperium ∧
    M.q17_a3_imperium_praecedit_usum_exec ∧
    M.q17_a3_imperium_non_praecedit_usus_ref ∧
    M.q16_a4_electio_praecedit_usum_exec ∧
    RatioUsusAdImperium.ususInRationeReferente ≠ RatioUsusAdImperium.ususPotentiaeExsecutivae := by
  rcases hB with ⟨h16, h17, _, _, _⟩
  rcases h16 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hE3, _⟩
  rcases h17 with ⟨_, _, _, _, _, _, _, h8, h9, h10, _⟩
  exact ⟨h8, h9, h10, hE3, fun h => RatioUsusAdImperium.noConfusion h⟩

/--
@provenance st_id="I-II.q17.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Adjudicated with BlindA and IP-0162: command (form) and the commanded act (matter) are one whole in genere moris while remaining really distinct (not idemRe) and conceptually distinct (differensRatione) acts of diverse powers."
-/
theorem thm_I_II_q17_a4 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q17_a4_unum_in_genere_moris_totum ∧
    M.q17_a4_materia_forma_unitas ∧
    M.q17_a4_non_idem_re_diversae_potentiae ∧
    M.q17_a4_differens_ratione ∧
    (∀ {α : Type} (D : DistinctioReEtRatione α) (i a : α),
      ¬ D.idemRe i a → D.differensRatione i a → ¬ D.idemRe i a ∧ D.differensRatione i a) ∧
    RespectusUnitatisImperii.secundumFormamEtMateriamActusHumani ≠
      RespectusUnitatisImperii.secundumDiversasPotentias := by
  rcases hB with ⟨_, h17, _, _, hIP⟩
  have hBr := M.ip.bridge_ip_0162_imperium_unity_and_distinction hIP.2.1
  rcases h17 with ⟨_, _, _, _, _, _, _, _, _, _, h11, h12, h13, h14, _⟩
  exact ⟨h11, h12, h13, h14, hBr.1, fun h => RespectusUnitatisImperii.noConfusion h⟩

/--
@provenance st_id="I-II.q17.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "Natura", "ActusHumanus"]
@english_summary "Acts of the will in our power are subject to command, while an uncommanded first natural motion of the will halts infinite regress."
-/
theorem thm_I_II_q17_a5 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q17_a5_voluntas_imperatur_in_potestate ∧
    M.q17_a5_primus_motus_non_imperatur ∧
    M.q17_a5_existit_primus_motus_uncommanded ∧
    M.ip.ip_0163_non_regress_self_reflexivity_and_politic_rule := by
  rcases hB with ⟨_, h17, _, _, hIP⟩
  rcases h17 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, h15, h16, h17_, _⟩
  exact ⟨h15, h16, h17_, hIP.2.2.1⟩

/--
@provenance st_id="I-II.q17.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "SecundumQuid", "Conveniens"]
@english_summary "Reason reflects upon itself and commands its own exercise and non-evident voluntary assent, though not assent to evidently necessitated truth. Disputatio is explicitly non-bijective: 3 OBJ, 1 SC, 2 RES (res1->obj1, res2->obj2 refuting premises), and obj3 answered directly in respondeo."
-/
theorem thm_I_II_q17_a6 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q17_a6_ratio_reflectitur_exercitium_imp ∧
    M.q17_a6_assensus_evidens_non_imperatur ∧
    M.q17_a6_assensus_non_evidens_imperatur ∧
    M.q17_a6_disputatio_sc_et_directResp ∧
    mappaDisputatioQ17A6 .res1 = (.obj1, .refutatioPraemissae) ∧
    mappaDisputatioQ17A6 .res2 = (.obj2, .refutatioPraemissae) ∧
    (∀ r : ResponsioQ17A6, (mappaDisputatioQ17A6 r).1 ≠ .obj3) ∧
    directRespQ17A6 .obj3 = true ∧
    (∃ (Om : OrdoModalis) (p : Prop), Om.conveniens p ∧ ¬ Om.necessariumAbsolute p) := by
  rcases hB with ⟨_, h17, _, hDisp, hIP⟩
  have hMod := M.ip.bridge_ip_0163_modal_separation_of_assent_and_rule hIP.2.2.1
  rcases h17 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h18, h19, h20, _⟩
  exact ⟨h18, h19, h20, hDisp.1, rfl, rfl, hDisp.2.1, hDisp.2.2.1, hMod.1⟩

/--
@provenance st_id="I-II.q17.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Ratio", "Motus", "Virtus", "SecundumQuid", "Conveniens"]
@english_summary "The sensitive appetite is commanded by reason under a politic and royal (not despotic) governance through particular reason, admitting antecedent resistance secundum quid."
-/
theorem thm_I_II_q17_a7 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q17_a7_appetitus_sensitivus_animalis ∧
    M.q17_a7_principatus_politicus_et_regalis ∧
    M.q17_a7_principatus_non_despoticus ∧
    M.q17_a7_resistentia_motus_praevenientis ∧
    ModusPrincipatus.politicusEtRegalis ≠ ModusPrincipatus.despoticus ∧
    (∃ (Om : OrdoModalis) (p : Prop), Om.conveniens p ∧ ¬ Om.necessariumAbsolute p) := by
  rcases hB with ⟨_, h17, _, _, hIP⟩
  have hMod := M.ip.bridge_ip_0163_modal_separation_of_assent_and_rule hIP.2.2.1
  rcases h17 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h21, h22, h23, h24, _⟩
  exact ⟨h21, h22, h23, h24, fun h => ModusPrincipatus.noConfusion h, hMod.1⟩

/--
@provenance st_id="I-II.q17.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Acts of the vegetal soul proceed from natural appetite and are not commanded simpliciter, though external dispositions affecting them can be ordered secundum quid. Disputatio is explicitly many-to-many: res1->obj1 (refuted), res2->obj1,obj2,obj3 (distinguished secundum quid), res3->obj3 (refuted)."
-/
theorem thm_I_II_q17_a8 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q17_a8_vegetabile_appetitus_naturalis ∧
    M.q17_a8_vegetabile_non_imperatur_simpliciter ∧
    M.q17_a8_vegetabile_dispositio_secundum_quid ∧
    M.q17_a8_disputatio_multi_to_multi ∧
    mappaDisputatioQ17A8 .res1 .obj1 = some .refutatioPraemissae ∧
    mappaDisputatioQ17A8 .res2 .obj1 = some .distinctioSecundumQuid ∧
    mappaDisputatioQ17A8 .res2 .obj2 = some .distinctioSecundumQuid ∧
    mappaDisputatioQ17A8 .res2 .obj3 = some .distinctioSecundumQuid ∧
    mappaDisputatioQ17A8 .res3 .obj3 = some .refutatioPraemissae ∧
    (∃ (r : ResponsioQ17A8) (o1 o2 : ObiectioQ17A8),
      o1 ≠ o2 ∧ (mappaDisputatioQ17A8 r o1).isSome ∧ (mappaDisputatioQ17A8 r o2).isSome) ∧
    (∀ {α : Type} (P : QualifiedPred α RespectusImperii) (a : α),
      ¬ P.simpliciter a →
      P.secundumQuid RespectusImperii.secundumDispositionemExteriorem a →
      ¬ P.simpliciter a ∧
      P.secundumQuid RespectusImperii.secundumDispositionemExteriorem a) := by
  rcases hB with ⟨_, h17, _, hDisp, hIP⟩
  have hBr := M.ip.bridge_ip_0161_uti_frui_and_grades hIP.1
  rcases h17 with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h25, h26, h27, _⟩
  rcases hDisp with ⟨_, _, _, hD8, he1, he2, he3, he4, he5⟩
  exact ⟨h25, h26, h27, hD8, he1, he2, he3, he4, he5,
    ⟨.res2, .obj1, .obj2, by decide, rfl, rfl⟩,
    fun P a hN hS => hBr.1 P a RespectusImperii.secundumDispositionemExteriorem hN hS⟩

/--
@provenance st_id="I-II.q17.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Imperium", "Motus", "SecundumQuid"]
@english_summary "External bodily members are organs of the soul's motive power: unimpeded voluntary movements are commanded simpliciter (despotically), whereas involuntary or organically impeded movements are exempt."
-/
theorem thm_I_II_q17_a9 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q17_a9_membra_organa_potentiae_motivae ∧
    M.q17_a9_membra_voluntaria_despotice_imp ∧
    M.q17_a9_membra_impedita_vel_involunt_exempta ∧
    M.q17_a7_principatus_non_despoticus ∧
    ModusPrincipatus.despoticus ≠ ModusPrincipatus.politicusEtRegalis := by
  rcases hB with ⟨_, h17, _, _, _⟩
  rcases h17 with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h23, _, _, _, _, h28, h29, h30⟩
  exact ⟨h28, h29, h30, h23, fun h => ModusPrincipatus.noConfusion h⟩

/--
@provenance st_id="I-II.q18.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ens", "Esse", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Every action possesses goodness secundum quid insofar as it has esse, yet not every human action is good simpliciter: any defect in due fullness of being renders it evil."
-/
theorem thm_I_II_q18_a1 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q18_a1_bonitas_secundum_esse_actuale ∧
    M.q18_a1_plenitudo_bonum_defectus_malum ∧
    M.q18_a1_existit_actus_humanus_malus ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    (∀ {α : Type} (P : QualifiedPred α RespectusBonitatis) (a : α),
      ¬ P.simpliciter a →
      P.secundumQuid RespectusBonitatis.secundumEsseActuale a →
      ¬ P.simpliciter a ∧ P.secundumQuid RespectusBonitatis.secundumEsseActuale a) := by
  rcases hB with ⟨_, _, h18, _, hIP⟩
  have hG := M.ip.bridge_ip_0164_integra_causa_and_genus_actus hIP.2.2.2.1
  have hQ := M.ip.bridge_ip_0161_uti_frui_and_grades hIP.1
  exact ⟨h18.1, h18.2.1, h18.2.2.1, hG.1,
    fun P a hN hS => hQ.1 P a RespectusBonitatis.secundumEsseActuale hN hS⟩

/--
@provenance st_id="I-II.q18.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Conveniens", "Ratio", "SecundumQuid"]
@english_summary "The primary moral goodness or malice of a human action derives from its object insofar as the object is conveniens or repugnans to reason."
-/
theorem thm_I_II_q18_a2 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q18_a2_bonitas_malitia_ex_obiecto_ratione ∧
    ConditioObiecti.conveniensRationi ≠ ConditioObiecti.repugnansRationi ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis) := by
  rcases hB with ⟨_, _, h18, _, hIP⟩
  have hSp := M.ip.bridge_ip_0165_specification_and_causalitas hIP.2.2.2.2
  exact ⟨h18.2.2.2.1, fun h => ConditioObiecti.noConfusion h, hSp.2⟩

/--
@provenance st_id="I-II.q18.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Substantia", "Accidens", "ActusHumanus", "SecundumQuid"]
@english_summary "Analogously to accidents perfecting a substance, circumstances add moral goodness or malice to a human action, and an unfitting circumstance induces a defect of due perfection."
-/
theorem thm_I_II_q18_a3 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q18_a3_circumstantia_analoga_accidenti ∧
    M.q18_a3_defectus_circumstantiae_inducit_malum ∧
    (∀ (bonObj bonCirc bonFin : Prop),
      ¬ bonCirc → ¬ (bonObj ∧ bonCirc ∧ bonFin)) := by
  rcases hB with ⟨_, _, h18, _, hIP⟩
  have hD := M.ip.bridge_ip_0164_integra_causa_and_genus_actus hIP.2.2.2.1
  rcases h18 with ⟨_, _, _, _, h3a, h3b, _⟩
  exact ⟨h3a, h3b, fun bonObj bonCirc bonFin hNC => hD.2 bonObj bonCirc bonFin (Or.inr (Or.inl hNC))⟩

/--
@provenance st_id="I-II.q18.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Esse", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "A human action derives goodness or malice from its end, and by the Dionysian principle (bonum ex integra causa, malum ex quocumque defectu) unqualified goodness requires integrity of object, due circumstances, and end."
-/
theorem thm_I_II_q18_a4 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q18_a4_bonitas_malitia_ex_fine ∧
    M.q18_a4_bonum_ex_integra_causa_iff ∧
    (∀ (bonObj bonCirc bonFin : Prop),
      (¬ bonObj ∨ ¬ bonCirc ∨ ¬ bonFin) → ¬ (bonObj ∧ bonCirc ∧ bonFin)) := by
  rcases hB with ⟨_, _, h18, _, hIP⟩
  have hD := M.ip.bridge_ip_0164_integra_causa_and_genus_actus hIP.2.2.2.1
  rcases h18 with ⟨_, _, _, _, _, _, h4a, h4b, _⟩
  exact ⟨h4a, h4b, hD.2⟩

/--
@provenance st_id="I-II.q18.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ratio", "Conveniens"]
@english_summary "Human actions are specified as morally good or evil by their object's conformity or repugnance to reason, and both good-in-species and evil-in-species human actions exist."
-/
theorem thm_I_II_q18_a5 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q18_a5_species_ex_obiecto_ratione ∧
    M.q18_a5_existunt_bona_et_mala_in_specie ∧
    QualitasMoralis.bonum ≠ QualitasMoralis.malum ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis) := by
  rcases hB with ⟨_, _, h18, _, hIP⟩
  have hSp := M.ip.bridge_ip_0165_specification_and_causalitas hIP.2.2.2.2
  rcases h18 with ⟨_, _, _, _, _, _, _, _, h5a, h5b, _⟩
  exact ⟨h5a, h5b, fun h => QualitasMoralis.noConfusion h, hSp.2⟩

/--
@provenance st_id="I-II.q18.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "UltimusFinis", "Ratio"]
@english_summary "The end is the proper object of the interior act of the will and confers the formal moral species, while the object of the exterior act confers the material moral species."
-/
theorem thm_I_II_q18_a6 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q18_a6_species_ex_fine_formalis_interior ∧
    M.q18_a6_species_ex_obiecto_materialis_ext ∧
    M.ip.ip_0165_formal_object_specification_and_ratio_measure := by
  rcases hB with ⟨_, _, h18, _, hIP⟩
  rcases h18 with ⟨_, _, _, _, _, _, _, _, _, _, h6a, h6b, _⟩
  exact ⟨h6a, h6b, hIP.2.2.2.2⟩

/--
@provenance st_id="I-II.q18.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "ActusHumanus"]
@english_summary "Adjudicated with BlindA, IP-0165, and ST I-II, q. 18, a. 7 respondeo: when the exterior object is ordered per se to the end, the object-species is contained under the more general end-species as under a genus; when ordered per accidens, neither species is contained under the other."
-/
theorem thm_I_II_q18_a7 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q18_a7_per_se_obiectum_sub_fine ∧
    M.q18_a7_per_accidens_neutra_sub_altera ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.ip.ip_0165_formal_object_specification_and_ratio_measure := by
  rcases hB with ⟨_, _, h18, _, hIP⟩
  have hSp := M.ip.bridge_ip_0165_specification_and_causalitas hIP.2.2.2.2
  rcases h18 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, h7a, h7b, _⟩
  exact ⟨h7a, h7b, hSp.1, hIP.2.2.2.2⟩

/--
@provenance st_id="I-II.q18.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ratio", "SecundumQuid"]
@english_summary "There exist human actions indifferent in their species, whose objects bear neither conformity nor repugnance to the order of reason."
-/
theorem thm_I_II_q18_a8 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q18_a8_existit_indifferens_in_specie ∧
    ConditioObiecti.neuterAdRationem ≠ ConditioObiecti.conveniensRationi ∧
    ConditioObiecti.neuterAdRationem ≠ ConditioObiecti.repugnansRationi ∧
    QualitasMoralis.indifferens ≠ QualitasMoralis.bonum ∧
    QualitasMoralis.indifferens ≠ QualitasMoralis.malum := by
  rcases hB with ⟨_, _, h18, _, _⟩
  rcases h18 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, h8, _⟩
  exact ⟨h8,
    fun h => ConditioObiecti.noConfusion h,
    fun h => ConditioObiecti.noConfusion h,
    fun h => QualitasMoralis.noConfusion h,
    fun h => QualitasMoralis.noConfusion h⟩

/--
@provenance st_id="I-II.q18.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Circumstantia", "UltimusFinis"]
@english_summary "No individual deliberate actus humanus is morally indifferent (each is ordered to a due end or deflected from it), whereas a non-deliberate actus hominis may be indifferent."
-/
theorem thm_I_II_q18_a9 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q18_a9_nullus_actus_humanus_indifferens ∧
    M.q18_a9_actus_hominis_potest_esse_indifferens ∧
    M.q18_a8_existit_indifferens_in_specie ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis := by
  rcases hB with ⟨_, _, h18, _, hIP⟩
  have hG := M.ip.bridge_ip_0164_integra_causa_and_genus_actus hIP.2.2.2.1
  rcases h18 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, h8, h9a, h9b, _⟩
  exact ⟨h9a, h9b, h8, hG.1⟩

/--
@provenance st_id="I-II.q18.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Ratio", "ActusHumanus"]
@english_summary "A circumstance places a moral action in a species of good or evil precisely when it introduces a special new relation of conformity or repugnance to reason."
-/
theorem thm_I_II_q18_a10 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q18_a10_circumstantia_speciem_iff_ratio ∧
    M.q18_a10_existit_circumstantia_specificans ∧
    (∀ {Actus : Type} (l : Lex Actus), estLexVera l → l.estOrdinatioRationis) := by
  rcases hB with ⟨_, _, h18, _, hIP⟩
  have hSp := M.ip.bridge_ip_0165_specification_and_causalitas hIP.2.2.2.2
  rcases h18 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h10a, h10b, _⟩
  exact ⟨h10a, h10b, hSp.2⟩

/--
@provenance st_id="I-II.q18.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumstantia", "Ratio", "Virtus", "Habitus", "ActusHumanus"]
@english_summary "Not every circumstance increasing goodness or malice places a moral action in a new species; some merely intensify degree within the same order of reason without constituting a new species."
-/
theorem thm_I_II_q18_a11 (M : I_II_Q16_Q18_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.q18_a10_circumstantia_speciem_iff_ratio ∧
    M.q18_a11_existit_augmentum_sine_nova_specie ∧
    M.q18_a11_non_omne_augmentum_mutat_speciem ∧
    ConditioCircumstantiae.augetQuantitatemTantum ≠
      ConditioCircumstantiae.mutatOrdinemRationisSpecialem ∧
    (∀ (mutatSpeciem constituitSpeciem augetGradum : Prop),
      (mutatSpeciem ↔ constituitSpeciem) →
      (augetGradum ∧ ¬ mutatSpeciem) →
      augetGradum ∧ ¬ constituitSpeciem ∧ ¬ (augetGradum → constituitSpeciem)) := by
  rcases hB with ⟨_, _, h18, _, _⟩
  rcases h18 with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h10a, _, h11a, h11b⟩
  refine ⟨h10a, h11a, h11b, fun h => ConditioCircumstantiae.noConfusion h, ?_⟩
  intro mutatSpeciem constituitSpeciem augetGradum hIff ⟨hAug, hNotMut⟩
  have hNotConst : ¬ constituitSpeciem := fun hC => hNotMut (hIff.mpr hC)
  exact ⟨hAug, hNotConst, fun hImp => hNotConst (hImp hAug)⟩

end FormalSumma.Adjudicated.I_II_Q16_Q18_DeActibusHumanis
