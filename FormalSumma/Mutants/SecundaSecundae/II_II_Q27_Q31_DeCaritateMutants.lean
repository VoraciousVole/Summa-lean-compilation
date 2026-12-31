import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q27_Q31_DeCaritate

/-!
@provenance st_id="II-II.q27.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Caritas", "Amare", "Amari", "Gaudium", "Pax", "Concordia", "Misericordia", "Beneficentia", "Virtus", "Simpliciter", "SecundumQuid", "PerSe", "MediumRei"]
@english_summary "Adversarial objection and historical counter-position mutants for ST II-II qq. 27-31 (De Caritate), each dual-proven refuted by RespondeoBody and counterfeit-satisfiable without importing the Model file."
-/

namespace FormalSumma.Mutants.II_II_Q27_Q31_DeCaritateMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q27_Q31_DeCaritate
open FormalSumma.Adjudicated.II_II_Q27_Q31_DeCaritate

private def omega0Pos : Prop :=
  petrusViator.statusViae = .inVia ∧ petrusViator ≠ paulusViator

private def omega0Neg : Prop :=
  petrusViator = paulusViator

/-- Self-contained `Ω₀`-grounded baseline state (no Model import) for counterfeit mutant construction. -/
private def baseCounterState : II_II_Q27_Q31_DeCaritateState where
  ip := defaultIP
  actusCaritatisPrior := .amareActivum
  genusActusCaritatis := .actusHumanus
  causaPropterDeum := .causaFinalisEtFormalis
  modusAttingendiDeumVoluntate := .immediatePerVoluntatem
  modusAttingendiDeumIntellectu := .mediatePerSpeciesIntellectus
  distAmareEtBenevolentia := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualDiligereTotaliter := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x => r = ratio_QuoadTotumPosseAmantis ∧ x = .amorDei
  }
  qualModusInAmandoDeum := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x => r = ratio_ExParteDiligentis ∧ x = .amorDei
  }
  qualMeritumInimici := {
    simpliciter := fun x => x = .amorAmici
    secundumQuid := fun r x => r = ratio_PropterSuperationemArdoris ∧ x = .amorInimici
  }
  causalitasAmorisInimici := .perAccidens
  qualGaudiumCumTristitia := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x => r = ratio_InViaExDefectu ∧ x = .gaudiumSpirituale
  }
  qualPlenitudoGaudii := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x => r = ratio_ExParteSubiectiInPatria ∧ x = .gaudiumSpirituale
  }
  statusPatriae := (stepMors petrusViator .comprehensorBeatus).statusViae
  statusViaePraesens := petrusViator.statusViae
  distPaxEtConcordia := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualPaxOmnium := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x => r = ratio_PaxApparensEtImperfecta ∧ x = .paxInternaEtExterna
  }
  qualMaximaVirtutum := {
    simpliciter := fun x => x = .amorDei
    secundumQuid := fun r x => r = ratio_QuoadNosInOperibus ∧ x = .misericordiaVirtus
  }
  qualBeneficentiaOmnibus := {
    simpliciter := fun _ => omega0Neg
    secundumQuid := fun r x => r = ratio_PraeparatioAnimi ∧ x = .beneficentiaActus
  }
  mediumBeneficentiae := .mediumRationis
  ordoModalis := omega0OrdoModalis
  amareMagisPropriumCaritatisQuamAmari := omega0Pos
  amariMagisPropriumCaritatisQuamAmare := omega0Neg
  virtusPerficiturPerPropriumActum := omega0Pos
  amareCaritatisIdemQuodSolaBenevolentia := omega0Neg
  amareAdditUnionemAffectuumEtHabitualem := omega0Pos
  deusPropterSeipsumAmandus := omega0Pos
  deusAmandusPropterAliudUtFinisUltimus := omega0Neg
  mercesMaterialiterVelDispositiveMovet := omega0Pos
  deusInHacVitaImmediateAmariPotest := omega0Pos
  voluntasTenditImmediateInRemDei := omega0Pos
  intellectusInViaCognoscitMediate := omega0Pos
  deusAmariPotestTotaliterQuoadAequalitatem := omega0Neg
  deusAmariPotestTotaliterQuoadObiectumEtPosse := omega0Pos
  dilectioDeiHabetModumExParteObiecti := omega0Neg
  dilectioDeiSineModoExParteObiecti := omega0Pos
  dilectioDeiHabetModumExParteDiligentis := omega0Pos
  diligereInimicumMeliusSimpliciter := omega0Neg
  diligereAmicumMeliusSimpliciter := omega0Pos
  diligereInimicumManifestatArdoremSecundumQuid := omega0Pos
  diligereProximumMeliusQuamDeum := omega0Neg
  diligereDeumMeliusEtMeritoriusQuamProximum := omega0Pos
  dilectioDeiIncluditDilectionemProximi := omega0Pos
  gaudiumEstEffectusCaritatis := omega0Pos
  gaudiumExPraesentiaDeiAmati := omega0Pos
  gaudiumCaritatisCompatiturTristitiamInVia := omega0Pos
  gaudiumInPatriaCompatiturTristitiam := omega0Neg
  gaudiumPlenumExParteObiectiPossibile := omega0Neg
  gaudiumPlenumExParteSubiectiInPatria := omega0Pos
  gaudiumEstVirtusDistincta := omega0Neg
  gaudiumEstActusProcedensACaritate := omega0Pos
  paxEstIdemAdaequateQuodConcordia := omega0Neg
  paxIncluditConcordiamEtQuietemAppetitus := omega0Pos
  omniaAppetuntPacem := omega0Pos
  maliAppetuntVeramPacemSimpliciter := omega0Neg
  paxEstPropriusEffectusCaritatis := omega0Pos
  iustitiaDisponitAdPacemPerAccidens := omega0Pos
  paxEstVirtusSpecialis := omega0Neg
  paxEstEffectusEtActusCaritatis := omega0Pos
  malumPoenaeInvoluntariumCausaMisericordiae := omega0Pos
  malumSolumBonumCausaMisericordiae := omega0Neg
  unioAffectivaEtRealisRatioMiserendi := omega0Pos
  deusMisertusEstCumPassioneTristitiae := omega0Neg
  misericordiaRegulataRationeEstVirtus := omega0Pos
  misericordiaEstPassioSineElectione := omega0Neg
  misericordiaMaximaSimpliciterQuoadDeum := omega0Neg
  caritasMaximaSimpliciterSecundumSe := omega0Pos
  misericordiaMaximaQuoadNosInOperibus := omega0Pos
  beneficentiaEstActusCaritatis := omega0Pos
  beneficentiaEstExSolaIustitiaDebiti := omega0Neg
  omnibusBenefaciendumSecundumPraeparationem := omega0Pos
  singulisInActuBenefaciendumSimpliciter := omega0Neg
  magisConiunctisMagisBenefaciendumCeterisParibus := omega0Pos
  gratiaEtVirtusImitanturOrdinemNaturae := omega0Pos
  beneficentiaEstVirtusSpecialis := omega0Neg
  beneficentiaNonHabetNovamRationemObiecti := omega0Pos
  numObiectiones := fun aid =>
    if aid = id_II_II_q29_a2 ∨ aid = id_II_II_q30_a3 ∨ aid = id_II_II_q31_a3 then 4 else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q29_a2 ∨ aid = id_II_II_q30_a3 ∨ aid = id_II_II_q31_a3 then 4
    else if aid = id_II_II_q27_a7 ∨ aid = id_II_II_q29_a4 ∨ aid = id_II_II_q31_a4 then 2
    else if aid = id_II_II_q27_a5 then 0
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q27_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a7 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q27_a8 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q28_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q28_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q28_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q28_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q29_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q29_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q29_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q29_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q30_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q30_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q30_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q30_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q31_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q31_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q31_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q31_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise)))
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q27_a5 ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)) ∨
    (aid = id_II_II_q27_a7 ∧ obj = 3) ∨
    (aid = id_II_II_q29_a4 ∧ obj = 2) ∨
    (aid = id_II_II_q31_a4 ∧ obj = 3)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q27_a5 ∨ aid = id_II_II_q27_a7 ∨
    aid = id_II_II_q29_a4 ∨ aid = id_II_II_q31_a4

/-- Objection mutant (`II-II.q27.a1` obj. 1-3): claims passive reception (*amari*) is more proper to charity than active loving (*amare*). -/
def OBJ_q27_a1_amari_potius_quam_amare (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.amariMagisPropriumCaritatisQuamAmare ∧
  M.actusCaritatisPrior = .amariPassivum

theorem OBJ_q27_a1_amari_potius_quam_amare_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q27_a1_amari_potius_quam_amare M := by
  intro M hB hMut
  exact (thm_II_II_q27_a1 M hB).2.2.1 hMut.1

theorem OBJ_q27_a1_amari_potius_quam_amare_counterfeit_sat :
    ∃ M_counter, OBJ_q27_a1_amari_potius_quam_amare M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
            amariMagisPropriumCaritatisQuamAmare := petrusViator.statusViae = .inVia
            actusCaritatisPrior := .amariPassivum }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q27_a1 _ hB).2.2.1 rfl

/-- Objection mutant (`II-II.q27.a7` obj. 1-3): claims loving an enemy is better *simpliciter* and *per se* than loving a friend. -/
def OBJ_q27_a7_inimicum_diligere_melius_simpliciter (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.diligereInimicumMeliusSimpliciter ∧
  M.causalitasAmorisInimici = .perSe

theorem OBJ_q27_a7_inimicum_diligere_melius_simpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q27_a7_inimicum_diligere_melius_simpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q27_a7 M hB).2.1 hMut.1

theorem OBJ_q27_a7_inimicum_diligere_melius_simpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_q27_a7_inimicum_diligere_melius_simpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
            diligereInimicumMeliusSimpliciter := petrusViator.statusViae = .inVia
            causalitasAmorisInimici := .perSe }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q27_a7 _ hB).2.1 rfl

/-- Counter-position mutant (`II-II.q28.a4` obj. 1-3): claims spiritual joy (*gaudium*) is a distinct virtue rather than an act/effect proceeding from charity. -/
def MUT_q28_a4_gaudium_virtus_distincta (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.gaudiumEstVirtusDistincta ∧
  ¬ M.gaudiumEstActusProcedensACaritate

theorem MUT_q28_a4_gaudium_virtus_distincta_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q28_a4_gaudium_virtus_distincta M := by
  intro M hB hMut
  exact (thm_II_II_q28_a4 M hB).2.1 hMut.1

theorem MUT_q28_a4_gaudium_virtus_distincta_counterfeit_sat :
    ∃ M_counter, MUT_q28_a4_gaudium_virtus_distincta M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
            gaudiumEstVirtusDistincta := petrusViator.statusViae = .inVia
            gaudiumEstActusProcedensACaritate := petrusViator = paulusViator },
          ⟨rfl, omega0_non_trivial_agents⟩, ?_⟩
  intro hB
  exact (thm_II_II_q28_a4 _ hB).2.1 rfl

/-- Counter-position mutant (`II-II.q29.a1` & `q29.a4` obj.): collapses peace into bare concord and posits peace as a distinct special virtue. -/
def MUT_q29_a1_pax_idem_quod_concordia (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.paxEstIdemAdaequateQuodConcordia ∧
  M.paxEstVirtusSpecialis

theorem MUT_q29_a1_pax_idem_quod_concordia_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q29_a1_pax_idem_quod_concordia M := by
  intro M hB hMut
  exact (thm_II_II_q29_a1 M hB).2.1 hMut.1

theorem MUT_q29_a1_pax_idem_quod_concordia_counterfeit_sat :
    ∃ M_counter, MUT_q29_a1_pax_idem_quod_concordia M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
            paxEstIdemAdaequateQuodConcordia := petrusViator.statusViae = .inVia
            paxEstVirtusSpecialis := paulusViator.statusViae = .inVia }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q29_a1 _ hB).2.1 rfl

/-- Objection mutant (`II-II.q30.a4` obj. 1-3): claims mercy is the greatest virtue *simpliciter* even in comparison with charity's union with God. -/
def OBJ_q30_a4_misericordia_maxima_simpliciter (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.misericordiaMaximaSimpliciterQuoadDeum ∧
  M.qualMaximaVirtutum.simpliciter .misericordiaVirtus

theorem OBJ_q30_a4_misericordia_maxima_simpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_q30_a4_misericordia_maxima_simpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q30_a4 M hB).2.1 hMut.1

theorem OBJ_q30_a4_misericordia_maxima_simpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_q30_a4_misericordia_maxima_simpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
            misericordiaMaximaSimpliciterQuoadDeum := petrusViator.statusViae = .inVia
            qualMaximaVirtutum := {
              simpliciter := fun x => x = .misericordiaVirtus
              secundumQuid := fun r x => r = ratio_QuoadNosInOperibus ∧ x = .misericordiaVirtus
            } }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q30_a4 _ hB).2.1 rfl

/-- Counter-position mutant (`II-II.q31.a4` obj. 1-3): claims beneficence is a special virtue distinct from charity with an objective `mediumRei`. -/
def MUT_q31_a4_beneficentia_virtus_specialis (M : II_II_Q27_Q31_DeCaritateState) : Prop :=
  M.beneficentiaEstVirtusSpecialis ∧
  M.mediumBeneficentiae = .mediumRei

theorem MUT_q31_a4_beneficentia_virtus_specialis_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_q31_a4_beneficentia_virtus_specialis M := by
  intro M hB hMut
  exact (thm_II_II_q31_a4 M hB).2.1 hMut.1

theorem MUT_q31_a4_beneficentia_virtus_specialis_counterfeit_sat :
    ∃ M_counter, MUT_q31_a4_beneficentia_virtus_specialis M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baseCounterState with
            beneficentiaEstVirtusSpecialis := petrusViator.statusViae = .inVia
            mediumBeneficentiae := .mediumRei }, ⟨rfl, rfl⟩, ?_⟩
  intro hB
  exact (thm_II_II_q31_a4 _ hB).2.1 rfl

end FormalSumma.Mutants.II_II_Q27_Q31_DeCaritateMutants
