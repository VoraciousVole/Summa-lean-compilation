import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q141_Q145_DeTemperantia

/-!
@provenance st_id="II-II.q141.a1" locus="obiectio" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Temperantia", "Virtus", "MediumRei", "MediumRationis", "Tactus", "Visus", "Conveniens", "NecessariumAbsolute", "Insensibilitas", "Verecundia", "Honestum", "Utile", "DifferensRatione"]
@english_summary "Adversarial objection and historical counter-position mutants for ST II-II, qq. 141-145 (De Temperantia), grounded in Ω₀ (omega0OrdoModalis, omega0Ontologia) without importing the Model module, each dual-proven refuted by RespondeoBody and counterfeit-satisfiable."
-/

namespace FormalSumma.Mutants.II_II_Q141_Q145_DeTemperantiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q141_Q145_DeTemperantia
open FormalSumma.Adjudicated.II_II_Q141_Q145_DeTemperantia

/-- Collapsed modal structure in which fittingness (`conveniens`) and suppositional necessity
    collapse into absolute metaphysical necessity (`necessariumAbsolute`). -/
private def collapsedOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Independent baseline state over `EntitasUniversi` grounded in `Ω₀` and `omega0OrdoModalis`
    without importing `II_II_Q141_Q145_DeTemperantiaModel`. -/
private def baseCounterState : II_II_Q141_Q145_DeTemperantiaState EntitasUniversi where
  ip          := defaultIP
  ordoModalis := omega0OrdoModalis

  numObjections          := canonNumObjections
  numSedContra           := canonNumSedContra
  disputatioEdge         := canonDisputatioEdge
  disputatioQ141A1Status := disputatio_q141_a1_status

  estTemperantia             := fun x => x = .habitusQualitasInhaerens
  estVirtusQual := {
    simpliciter  := fun x => x = .habitusQualitasInhaerens
    secundumQuid := fun _ _ => petrusViator.statusViae = .inVia
  }
  estVirtusSpecialis         := fun x => x = .habitusQualitasInhaerens
  moderatMotusContraRationem := fun x => x = .habitusQualitasInhaerens
  inclinatAdBonumRationis    := fun x => x = .habitusQualitasInhaerens
  mediumVirtutis             := fun _ => .mediumRationis
  ordoPassionis := fun _ p =>
    match p with
    | .tristitiaExAbsentia => .indirecteExConsequenti
    | _                    => .directePerSe
  ordoSensus := fun s =>
    match s with
    | .tactus                    => .materiaPrincipalisPerSe
    | .gustusQuaTactus           => .materiaAdiunctaUtTactus
    | .gustusQuaDiscretorSaporum => .exclusaAMateriaPropria
    | _                          => .participatioSecundariaAdTactum
  regulaUsus := fun _ => .necessitasPraesentisVitae
  conservatVitamIndividuiEtSpeciei := fun r => r = .necessitasPraesentisVitae
  estCardinalis         := fun _ => true
  adBonumCommune        := fun c => c ≠ .temperantia
  adBonumPrivatum       := fun c => c = .temperantia
  minimaInterCardinales := fun c => c = .temperantia
  superatSimpliciter    := fun c1 c2 => c1 ≠ .temperantia ∧ c2 = .temperantia
  praecellentiaVirtutis := {
    simpliciter  := fun c => c ≠ .temperantia
    secundumQuid := fun _ _ => petrusViator.statusViae = .inVia
  }

  insensibilitas     := .corpusNaturaleLapideum
  intemperantia      := .animalIrrationaleBrutum
  timiditas          := .panisSubstantia
  estVitiumCulpae    := fun _ => paulusViator.graceAndHabits.sanctifyingGrace = false
  habetNotamVitii    := fun _ _ => paulusViator.graceAndHabits.charity = false
  graviusVitium := {
    simpliciter  := fun _ => omega0Ontologia.habetPotentiamPass .deusActusPurus
    secundumQuid := fun r x =>
      (r = .exParteMateriae ∧ x = .panisSubstantia) ∨
      (r = .exParteVoluntarii ∧ x = .animalIrrationaleBrutum)
  }
  estVoluntarium     := fun _ => paulusViator.graceAndHabits.synderesis = true
  magisVoluntarium   := fun v1 v2 => v1 = .animalIrrationaleBrutum ∧ v2 = .panisSubstantia
  fugaPericuliMaximi := fun x => x = .panisSubstantia

  genusPartis := canonicaGenusPartis

  verecundia                       := .albedoInhaerens
  estPassioLaudabilis              := fun x => x = .albedoInhaerens
  obiectumVerecundiaeGenus         := fun _ => .actusHumanus
  magisVerecundaturCoram           := fun g => g == .coniunctiEtSapientes
  estVirVirtuosus                  := fun x => x = .homo petrusViator
  habetActumTurpem                 := fun x => x = .homo paulusViator
  potestVerecundari := {
    simpliciter  := fun x => x = .homo paulusViator
    secundumQuid := fun _ x => x = .homo petrusViator
  }
  recederetATurpitudineSiAccideret := fun x => x = .homo petrusViator

  honestas                          := .angelusMichael
  estStatusHonorabilis              := fun x => x = .angelusMichael
  estDecorSpiritualis               := fun x => x = .angelusMichael
  consistitInProportioneEtClaritate := fun x => x = .angelusMichael
  distinctioHonestasVirtus := {
    idemRe           := fun _ _ => petrusViator.statusViae = .inVia
    differensRatione := fun x y => x ≠ y
  }
  analogiaHonestatis := .analogiaAttributionis
  distinctioBonorum := {
    idemRe           := fun _ _ => petrusViator.statusViae = paulusViator.statusViae
    differensRatione := fun a b => a ≠ b
  }
  estPerSeAppetendum            := fun r => r = .honestum
  estPropterAliudAppetendum     := fun r => r = .utile
  estQuietatioAppetitus         := fun r => r = .delectabile
  opponiturMaximeDecori         := fun x => x = .animalIrrationaleBrutum
  causaHonestatisAdTemperantiam := .perSe

/-! ### Mutant 1: `II-II.q141.a1` Collapse of `mediumRationis` into Justice's `mediumRei` -/

def MUT_q141_a1_MediumReiProRationis {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) : Prop :=
  ∃ t, M.estTemperantia t ∧ M.mediumVirtutis t = .mediumRei

theorem MUT_q141_a1_MediumReiProRationis_refuted {U : Type} :
    ∀ (M : II_II_Q141_Q145_DeTemperantiaState U), RespondeoBody M →
      ¬ MUT_q141_a1_MediumReiProRationis M := by
  intro M hB ⟨t, ht, hMed⟩
  exact ((thm_II_II_q141_a1 M hB).1 t ht).2.2.2.2 hMed

theorem MUT_q141_a1_MediumReiProRationis_counterfeit_sat :
    ∃ (M_counter : II_II_Q141_Q145_DeTemperantiaState EntitasUniversi),
      MUT_q141_a1_MediumReiProRationis M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q141_Q145_DeTemperantiaState EntitasUniversi :=
    { baseCounterState with mediumVirtutis := fun _ => .mediumRei }
  have hM : MUT_q141_a1_MediumReiProRationis M_counter :=
    ⟨.habitusQualitasInhaerens, rfl, rfl⟩
  exact ⟨M_counter, hM, fun hB => MUT_q141_a1_MediumReiProRationis_refuted M_counter hB hM⟩

/-! ### Mutant 2: `II-II.q141.a8` Objection (Temperance Excels *Simpliciter* as Greatest Virtue) -/

def OBJ_q141_a8_TemperantiaPotissimaSimpliciter {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) : Prop :=
  M.praecellentiaVirtutis.simpliciter .temperantia

theorem OBJ_q141_a8_TemperantiaPotissimaSimpliciter_refuted {U : Type} :
    ∀ (M : II_II_Q141_Q145_DeTemperantiaState U), RespondeoBody M →
      ¬ OBJ_q141_a8_TemperantiaPotissimaSimpliciter M := by
  intro M hB hM
  exact (thm_II_II_q141_a8 M hB).2.2.2.2.2.2.2.1 hM

theorem OBJ_q141_a8_TemperantiaPotissimaSimpliciter_counterfeit_sat :
    ∃ (M_counter : II_II_Q141_Q145_DeTemperantiaState EntitasUniversi),
      OBJ_q141_a8_TemperantiaPotissimaSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q141_Q145_DeTemperantiaState EntitasUniversi :=
    { baseCounterState with
      praecellentiaVirtutis := { baseCounterState.praecellentiaVirtutis with
        simpliciter := fun c => c = .temperantia } }
  have hM : OBJ_q141_a8_TemperantiaPotissimaSimpliciter M_counter := rfl
  exact ⟨M_counter, hM, fun hB => OBJ_q141_a8_TemperantiaPotissimaSimpliciter_refuted M_counter hB hM⟩

/-! ### Mutant 3: `II-II.q142.a3` Sharp Dichotomy Denying Voluntariness to Cowardice -/

def MUT_q142_a3_TimiditasNonEstVoluntaria {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) : Prop :=
  ¬ M.estVoluntarium M.timiditas

theorem MUT_q142_a3_TimiditasNonEstVoluntaria_refuted {U : Type} :
    ∀ (M : II_II_Q141_Q145_DeTemperantiaState U), RespondeoBody M →
      ¬ MUT_q142_a3_TimiditasNonEstVoluntaria M := by
  intro M hB hM
  exact hM (thm_II_II_q142_a3 M hB).1

theorem MUT_q142_a3_TimiditasNonEstVoluntaria_counterfeit_sat :
    ∃ (M_counter : II_II_Q141_Q145_DeTemperantiaState EntitasUniversi),
      MUT_q142_a3_TimiditasNonEstVoluntaria M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q141_Q145_DeTemperantiaState EntitasUniversi :=
    { baseCounterState with estVoluntarium := fun x => x = .animalIrrationaleBrutum }
  have hM : MUT_q142_a3_TimiditasNonEstVoluntaria M_counter :=
    fun h => EntitasUniversi.noConfusion h
  exact ⟨M_counter, hM, fun hB => MUT_q142_a3_TimiditasNonEstVoluntaria_refuted M_counter hB hM⟩

/-! ### Mutant 4: `II-II.q143.a1` Misclassification of *Humilitas* as Subjective Rather than Potential Part -/

def MUT_q143_a1_HumilitasParsSubiectiva {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) : Prop :=
  M.genusPartis .humilitas = .subiectiva

theorem MUT_q143_a1_HumilitasParsSubiectiva_refuted {U : Type} :
    ∀ (M : II_II_Q141_Q145_DeTemperantiaState U), RespondeoBody M →
      ¬ MUT_q143_a1_HumilitasParsSubiectiva M := by
  intro M hB hM
  dsimp only [MUT_q143_a1_HumilitasParsSubiectiva] at hM
  have hPot : M.genusPartis .humilitas = .potentialis :=
    (thm_II_II_q143_a1 M hB).2.2.1.2.1
  rw [hPot] at hM
  exact GenusPartisVirtutis.noConfusion hM

theorem MUT_q143_a1_HumilitasParsSubiectiva_counterfeit_sat :
    ∃ (M_counter : II_II_Q141_Q145_DeTemperantiaState EntitasUniversi),
      MUT_q143_a1_HumilitasParsSubiectiva M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q141_Q145_DeTemperantiaState EntitasUniversi :=
    { baseCounterState with genusPartis := fun _ => .subiectiva }
  have hM : MUT_q143_a1_HumilitasParsSubiectiva M_counter := rfl
  exact ⟨M_counter, hM, fun hB => MUT_q143_a1_HumilitasParsSubiectiva_refuted M_counter hB hM⟩

/-! ### Mutant 5: `II-II.q144.a4` Modal Collapse of Suppositional Recoil into Absolute Necessity -/

def MUT_q144_a4_SuppositioNecessariaAbsolute {U : Type} (M : II_II_Q141_Q145_DeTemperantiaState U) : Prop :=
  ∃ v, M.estVirVirtuosus v ∧
    M.ordoModalis.necessariumAbsolute (M.recederetATurpitudineSiAccideret v)

theorem MUT_q144_a4_SuppositioNecessariaAbsolute_refuted {U : Type} :
    ∀ (M : II_II_Q141_Q145_DeTemperantiaState U), RespondeoBody M →
      ¬ MUT_q144_a4_SuppositioNecessariaAbsolute M := by
  intro M hB ⟨v, hv, hAbs⟩
  exact ((thm_II_II_q144_a4 M hB).2.1 v hv).2.2.2.2.2 hAbs

theorem MUT_q144_a4_SuppositioNecessariaAbsolute_counterfeit_sat :
    ∃ (M_counter : II_II_Q141_Q145_DeTemperantiaState EntitasUniversi),
      MUT_q144_a4_SuppositioNecessariaAbsolute M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q141_Q145_DeTemperantiaState EntitasUniversi :=
    { baseCounterState with ordoModalis := collapsedOrdoModalis }
  have hM : MUT_q144_a4_SuppositioNecessariaAbsolute M_counter :=
    ⟨.homo petrusViator, rfl, rfl⟩
  exact ⟨M_counter, hM, fun hB => MUT_q144_a4_SuppositioNecessariaAbsolute_refuted M_counter hB hM⟩

/-! ### Mutant 6: `II-II.q145.a3` Conflating `utile` and `delectabile` Conceptually -/

def MUT_q145_a3_UtileDelectabileNonDifferensRatione {U : Type}
    (M : II_II_Q141_Q145_DeTemperantiaState U) : Prop :=
  ¬ M.distinctioBonorum.differensRatione .utile .delectabile

theorem MUT_q145_a3_UtileDelectabileNonDifferensRatione_refuted {U : Type} :
    ∀ (M : II_II_Q141_Q145_DeTemperantiaState U), RespondeoBody M →
      ¬ MUT_q145_a3_UtileDelectabileNonDifferensRatione M := by
  intro M hB hM
  exact hM (thm_II_II_q145_a3 M hB).2.2.2.1

theorem MUT_q145_a3_UtileDelectabileNonDifferensRatione_counterfeit_sat :
    ∃ (M_counter : II_II_Q141_Q145_DeTemperantiaState EntitasUniversi),
      MUT_q145_a3_UtileDelectabileNonDifferensRatione M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : II_II_Q141_Q145_DeTemperantiaState EntitasUniversi :=
    { baseCounterState with
      distinctioBonorum := { baseCounterState.distinctioBonorum with
        differensRatione := fun a b => a = b } }
  have hM : MUT_q145_a3_UtileDelectabileNonDifferensRatione M_counter :=
    fun h => RatioBoni.noConfusion h
  exact ⟨M_counter, hM, fun hB => MUT_q145_a3_UtileDelectabileNonDifferensRatione_refuted M_counter hB hM⟩

end FormalSumma.Mutants.II_II_Q141_Q145_DeTemperantiaMutants
