import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q54_Q58_DeHabitibusEtVirtutibus

/-!
@provenance st_id="I-II.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "PotentiaPassiva", "Natura", "Ratio", "Simpliciter", "SecundumQuid", "Iustitia", "Electio", "Imperium", "MediumRationis", "MediumRei"]
@english_summary "Independent adversarial mutant suite for deepened ST I-II, qq. 54-58 (De habitibus et virtutibus), completely replacing cloned baselines with distinct semantic Ω₀ domain predicates and proving universal refutation plus counterfeit satisfiability across 8 rich semantic mutants without importing the canonical model file."
-/

namespace FormalSumma.Mutants.I_II_Q54_Q58_DeHabitibusEtVirtutibusMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q54_Q58_DeHabitibusEtVirtutibus
open FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus

/-! ### Self-Contained Semantic `Ω₀` Counterfeit Baseline (Zero `*Model` Import, Zero Cloned Fields) -/

private inductive MutHabitus where
  | sanitasEntitativa
  | vitiumIniustitiae
  | dispositioCogitativae
  | habitusIntellectus
  | habitusScientiae
  | habitusSapientiae
  | habitusArtis
  | virtusPrudentiae
  | virtusEubuliae
  | virtusSynesis
  | virtusGnomes
  | virtusIustitiaeAcquisita
  | virtusIustitiaeInfusa
  | virtusFortitudinis
  | virtusTemperantiae
  | virtusCaritatis
  deriving DecidableEq, Repr

private inductive MutPotentia where
  | potEssentiaAnimae
  | potIntellectusSpeculativus
  | potIntellectusPracticus
  | potVoluntas
  | potIrascibilisHumana
  | potConcupiscibilisHumana
  | potIrascibilisBrutiSecundumSe
  | potSensitivaInterior
  | potSensitivaExterior
  | potNaturalisAdUnum
  deriving DecidableEq, Repr

private def mutRatioOf : MutHabitus → Ratio
  | .sanitasEntitativa         => ⟨"proportio_entitativa"⟩
  | .vitiumIniustitiae         => ⟨"inordinatio_iniusta"⟩
  | .dispositioCogitativae     => ⟨"ministratio_sensitiva"⟩
  | .habitusIntellectus        => ⟨"verum_per_se_notum"⟩
  | .habitusScientiae          => ⟨"verum_in_genere"⟩
  | .habitusSapientiae         => ⟨"verum_altissimum"⟩
  | .habitusArtis              => ⟨"recta_ratio_factibilium"⟩
  | .virtusPrudentiae          => ⟨"recta_ratio_agibilium"⟩
  | .virtusEubuliae            => ⟨"rectum_consilium"⟩
  | .virtusSynesis             => ⟨"rectum_iudicium_commune"⟩
  | .virtusGnomes              => ⟨"rectum_iudicium_altius"⟩
  | .virtusIustitiaeAcquisita  => ⟨"ius_acquisitum"⟩
  | .virtusIustitiaeInfusa     => ⟨"ius_infusum"⟩
  | .virtusFortitudinis        => ⟨"medium_ardui"⟩
  | .virtusTemperantiae        => ⟨"medium_concupiscentiae"⟩
  | .virtusCaritatis           => ⟨"caritas_divina"⟩

private def mutPowerOf : MutHabitus → MutPotentia
  | .sanitasEntitativa         => .potNaturalisAdUnum
  | .vitiumIniustitiae         => .potVoluntas
  | .dispositioCogitativae     => .potSensitivaInterior
  | .habitusIntellectus        => .potIntellectusSpeculativus
  | .habitusScientiae          => .potIntellectusSpeculativus
  | .habitusSapientiae         => .potIntellectusSpeculativus
  | .habitusArtis              => .potIntellectusPracticus
  | .virtusPrudentiae          => .potIntellectusPracticus
  | .virtusEubuliae            => .potIntellectusPracticus
  | .virtusSynesis             => .potIntellectusPracticus
  | .virtusGnomes              => .potIntellectusPracticus
  | .virtusIustitiaeAcquisita  => .potVoluntas
  | .virtusIustitiaeInfusa     => .potVoluntas
  | .virtusFortitudinis        => .potIrascibilisHumana
  | .virtusTemperantiae        => .potConcupiscibilisHumana
  | .virtusCaritatis           => .potVoluntas

private def mutVirtSimp : MutHabitus → Bool
  | .virtusPrudentiae         => true
  | .virtusEubuliae           => true
  | .virtusSynesis            => true
  | .virtusGnomes             => true
  | .virtusIustitiaeAcquisita => true
  | .virtusIustitiaeInfusa    => true
  | .virtusFortitudinis       => true
  | .virtusTemperantiae       => true
  | .virtusCaritatis          => true
  | _                         => false

private def mutSpeciesPot : MutPotentia → SpeciesPotentiaeAnimae
  | .potEssentiaAnimae             => .essentiaAnimae
  | .potIntellectusSpeculativus    => .intellectusSpeculativus
  | .potIntellectusPracticus       => .intellectusPracticus
  | .potVoluntas                   => .voluntas
  | .potIrascibilisHumana          => .irascibilis
  | .potConcupiscibilisHumana      => .concupiscibilis
  | .potIrascibilisBrutiSecundumSe => .irascibilis
  | .potSensitivaInterior          => .apprehensivaSensitivaInterior
  | .potSensitivaExterior          => .apprehensivaSensitivaExterior
  | .potNaturalisAdUnum            => .potentiaNaturalisAdUnum

private def mutOrigo : MutHabitus → Option OrigoVirtutis
  | .virtusIustitiaeInfusa    => some .infusaADeo
  | .virtusCaritatis          => some .infusaADeo
  | .habitusIntellectus       => some .acquisitaPerActus
  | .habitusScientiae         => some .acquisitaPerActus
  | .habitusSapientiae        => some .acquisitaPerActus
  | .habitusArtis             => some .acquisitaPerActus
  | .virtusPrudentiae         => some .acquisitaPerActus
  | .virtusEubuliae           => some .acquisitaPerActus
  | .virtusSynesis            => some .acquisitaPerActus
  | .virtusGnomes             => some .acquisitaPerActus
  | .virtusIustitiaeAcquisita => some .acquisitaPerActus
  | .virtusFortitudinis       => some .acquisitaPerActus
  | .virtusTemperantiae       => some .acquisitaPerActus
  | _                         => none

private def mutGenusVirt : MutHabitus → Option GenusVirtutis
  | .habitusIntellectus       => some .intellectualis
  | .habitusScientiae         => some .intellectualis
  | .habitusSapientiae        => some .intellectualis
  | .habitusArtis             => some .intellectualis
  | .virtusPrudentiae         => some .intellectualis
  | .virtusEubuliae           => some .intellectualis
  | .virtusSynesis            => some .intellectualis
  | .virtusGnomes             => some .intellectualis
  | .virtusIustitiaeAcquisita => some .moralis
  | .virtusIustitiaeInfusa    => some .moralis
  | .virtusFortitudinis       => some .moralis
  | .virtusTemperantiae       => some .moralis
  | .virtusCaritatis          => some .theologica
  | _                         => none

private def mutBaselineState :
    I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia where
  ip                := defaultIP
  ontologia         := omega0Ontologia
  modalis           := omega0OrdoModalis
  distinctioHabituum := {
    idemRe           := fun h₁ h₂ => h₁ = h₂
    differensRatione := fun h₁ h₂ => mutRatioOf h₁ ≠ mutRatioOf h₂
  }
  compositusExHabitibus := {
    simpliciter  := fun h => h = .sanitasEntitativa ∧ h = .vitiumIniustitiae
    secundumQuid := fun r h => r = .ordinatioAdPluraObiecta ∧ h = .habitusScientiae
  }
  estVirtusPred := {
    simpliciter  := fun c =>
      match c with
      | .habitus h => mutVirtSimp h = true
      | _          => Ω₀.agents.length = 0
    secundumQuid := fun r c =>
      match r, c with
      | .denominatioPotentiaeVelActus, .potentia p => p = .potIntellectusPracticus
      | .denominatioPotentiaeVelActus, .actus g    => g = .actusHumanus
      | .habitusEntitativus, .habitus h            => h = .sanitasEntitativa
      | .mediantePotentia, .habitus h              => mutVirtSimp h = true
      | .secundumOrdinemAdPrincipalem, .habitus h  => h = .virtusIustitiaeAcquisita
      | .ministerRationis, .habitus h              => h = .dispositioCogitativae
      | .facultasBonaeOperationis, .habitus h      =>
          h = .habitusIntellectus ∨ h = .habitusScientiae ∨
          h = .habitusSapientiae ∨ h = .habitusArtis
      | _, _ => Ω₀.agents.length = 0
  }
  definitioVirtutisPred := {
    simpliciter  := fun h => mutOrigo h = some .infusaADeo
    secundumQuid := fun r h => r = .virtusAcquisita ∧ mutOrigo h = some .acquisitaPerActus
  }
  ensHabitus := fun h =>
    match h with
    | .sanitasEntitativa => .albedoInhaerens
    | _                  => .habitusQualitasInhaerens
  modusHabitus := fun h =>
    match h with
    | .sanitasEntitativa => .entitativus
    | _                  => .operativus
  qualitasHabitus := fun h =>
    match h with
    | .vitiumIniustitiae => .malus
    | _                  => .bonus
  speciesPotentiae        := mutSpeciesPot
  potentiaIndeterminata   := fun p =>
    p = .potIntellectusSpeculativus ∨ p = .potIntellectusPracticus ∨
    p = .potVoluntas ∨ p = .potIrascibilisHumana ∨ p = .potConcupiscibilisHumana
  determinataAdUnum       := fun p =>
    p = .potIrascibilisBrutiSecundumSe ∨ p = .potSensitivaExterior ∨ p = .potNaturalisAdUnum
  inestIn                 := fun h p => mutPowerOf h = p
  perfectioPotentiae      := fun h p => mutPowerOf h = p ∧ h ≠ .vitiumIniustitiae
  causalitasSubiecti      := fun h p m =>
    m = .perSe ∧ mutPowerOf h = p ∧ mutSpeciesPot p ≠ .essentiaAnimae
  extenditurExAequo       := fun _ p₁ p₂ => p₁ = p₂
  estPrincipalisSubiectum := fun p h => mutPowerOf h = p
  participatInOrdine      := fun p h => p = .potIrascibilisHumana ∧ h = .virtusIustitiaeAcquisita
  habetRatioFormalis      := fun h r => mutRatioOf h = r
  habetObiectumMateriale  := fun h u =>
    ((h = .habitusScientiae ∨ h = .habitusSapientiae) ∧ u = .corpusNaturaleLapideum) ∨
    (h = .habitusScientiae ∧ u = .animalIrrationaleBrutum)
  principiumActivumHabitus := fun h =>
    match mutOrigo h with
    | some .infusaADeo => ⟨"infusio_divina"⟩
    | _                => ⟨"operatio_humana"⟩
  causaSpeciei            := fun _ => .perSe
  eiusdemSpeciei          := fun h₁ h₂ => mutRatioOf h₁ = mutRatioOf h₂ ∧ h₁ = h₂
  naturaSubiecti          := fun _ => ⟨.homo petrusViator⟩
  conveniensNaturae       := fun h u => h ≠ .vitiumIniustitiae ∧ u = .homo petrusViator
  repugnansNaturae        := fun h u => h = .vitiumIniustitiae ∧ u = .homo petrusViator
  qualitasSimplex         := fun h => h ≠ .sanitasEntitativa
  ordinaturAdGenusActus   := fun h g => h ≠ .sanitasEntitativa ∧ g = .actusHumanus
  esseSubiecti            := fun _ => ⟨.homo petrusViator⟩
  ordinaturAdEsse         := fun h e => h = .sanitasEntitativa ∧ e = .homo petrusViator
  estVitium               := fun h => h = .vitiumIniustitiae
  origoVirtutis           := mutOrigo
  satisfacitCausam        := fun h c =>
    match mutOrigo h, c with
    | some .infusaADeo, _ => petrusViator.personId = 1
    | some .acquisitaPerActus, .efficiensDeusSineNobis => Ω₀.agents.length = 0
    | some .acquisitaPerActus, _ => petrusViator.personId = 1
    | none, _ => Ω₀.agents.length = 0
  facultasBonaeOp := fun h => h ≠ .vitiumIniustitiae ∧ h ≠ .sanitasEntitativa
  bonusUsus       := fun h => mutVirtSimp h = true
  secundumSe      := fun p => p = .potIrascibilisBrutiSecundumSe
  perParticipationemRationis := fun p =>
    p = .potIrascibilisHumana ∨ p = .potConcupiscibilisHumana ∨ p = .potVoluntas
  imperaturARatione := fun p =>
    p = .potIrascibilisHumana ∨ p = .potConcupiscibilisHumana ∨ p = .potSensitivaInterior
  estHabitusDispositivus := fun h => h = .dispositioCogitativae
  genusVirtutis          := mutGenusVirt
  genusMoralis           := fun h =>
    match h with
    | .virtusIustitiaeAcquisita => some .iustitia
    | .virtusIustitiaeInfusa    => some .iustitia
    | .virtusFortitudinis       => some .fortitudo
    | .virtusTemperantiae       => some .temperantia
    | _                         => none
  mediumVirtutis         := fun h =>
    match h with
    | .virtusIustitiaeAcquisita => some .mediumRei
    | .virtusIustitiaeInfusa    => some .mediumRei
    | .virtusFortitudinis       => some .mediumRationis
    | .virtusTemperantiae       => some .mediumRationis
    | _                         => none
  ordinaturAdBonum := fun h u =>
    ((h = .virtusIustitiaeAcquisita ∨ h = .virtusIustitiaeInfusa) ∧ u = .homo paulusViator) ∨
    (h = .virtusCaritatis ∧ u = .deusActusPurus)
  estBonumAlteriusVelCommune := fun u => u = .homo paulusViator
  estIus                     := fun u => u = .homo paulusViator
  estBonumDivinum            := fun u => u = .deusActusPurus
  speciesIntellectualis      := fun h =>
    match h with
    | .habitusIntellectus => some .intellectusPrincipiorum
    | .habitusScientiae   => some .scientia
    | .habitusSapientiae  => some .sapientia
    | .habitusArtis       => some .ars
    | .virtusPrudentiae   => some .prudentia
    | _                   => none
  modusSpeculativus := fun sp =>
    match sp with
    | .intellectusPrincipiorum => some .perSeNotumQuoadSeEtQuoadNos
    | .scientia                => some .perAliudUltimaInGenere
    | .sapientia               => some .perAliudUltimaSimpliciter
    | .ars                     => none
    | .prudentia               => none
  estPerSeNotum := fun h =>
    { quoadSe := h = .habitusIntellectus, quoadNos := h = .habitusIntellectus }
  estCognitaPerAliud       := fun h => h = .habitusScientiae ∨ h = .habitusSapientiae
  estVeritasUltimaInGenere := fun h => h = .habitusScientiae
  estVeritasUltimaOmnium   := fun h => h = .habitusSapientiae
  ordoOperationis          := fun h =>
    match h with
    | .habitusArtis     => some .factibileTransiens
    | .virtusPrudentiae => some .agibileImmanens
    | _                 => none
  requiritRectitudinemAppetitus := fun h => mutVirtSimp h = true
  parsPrudentiae := fun h =>
    match h with
    | .virtusEubuliae => some .eubulia
    | .virtusSynesis  => some .synesis
    | .virtusGnomes   => some .gnome
    | _               => none
  ordinaturAdActumPrudentiae := fun h act =>
    (h = .virtusPrudentiae ∧ act = .imperium) ∨
    (h = .virtusEubuliae ∧ act = .consilium) ∨
    (h = .virtusSynesis ∧ act = .iudiciumSecundumLegesCommunes) ∨
    (h = .virtusGnomes ∧ act = .iudiciumSecundumAltioraPrincipia)
  exInclinationeMoris := fun h => mutGenusVirt h = some .moralis
  ordoImperii         := fun p =>
    match p with
    | .potIrascibilisHumana    => some .politicusEtRegalis
    | .potConcupiscibilisHumana => some .politicusEtRegalis
    | _                        => none
  modusParticipandi := fun p =>
    match p with
    | .potIntellectusSpeculativus => .essentialiter
    | .potIntellectusPracticus    => .essentialiter
    | .potVoluntas                => .perParticipationem
    | .potIrascibilisHumana       => .perParticipationem
    | .potConcupiscibilisHumana   => .perParticipationem
    | .potSensitivaInterior       => .perParticipationem
    | _                           => .nonParticipans
  errorSocraticus    := fun h => h = .sanitasEntitativa ∧ h = .vitiumIniustitiae
  estAgensRationalis := fun u => gradusOf u = .substantiaCompositaRationalis
  statusViaeAgentis  := fun u =>
    match u with
    | .homo s => some s.statusViae
    | _       => none
  beneVivere              := fun u =>
    ∃ s : RationalAgentState, u = .homo s ∧ s.graceAndHabits.acquiredJustice = true
  estElectioRecta         := fun u =>
    ∃ s : RationalAgentState, u = .homo s ∧ s.graceAndHabits.acquiredJustice = true
  habetIntentioFinisRecta := fun u =>
    ∃ s : RationalAgentState, u = .homo s ∧ s.graceAndHabits.acquiredJustice = true
  habetRectaRatioMediorum := fun u =>
    ∃ s : RationalAgentState, u = .homo s ∧ s.graceAndHabits.acquiredJustice = true
  habetVirtutemMoralem    := fun u =>
    ∃ s : RationalAgentState, u = .homo s ∧ s.graceAndHabits.acquiredJustice = true
  habetVirtutemIntellectualem := fun u sp =>
    ∃ s : RationalAgentState, u = .homo s ∧
      ((s.graceAndHabits.acquiredJustice = true ∧
        (sp = .prudentia ∨ sp = .intellectusPrincipiorum)) ∨
       (s.graceAndHabits.acquiredJustice = false ∧ sp = .intellectusPrincipiorum))
  habetAppetitumRectificatum := fun u =>
    ∃ s : RationalAgentState, u = .homo s ∧ s.graceAndHabits.acquiredJustice = true
  corruptioAestimationisFinis := fun u =>
    ∃ s : RationalAgentState, u = .homo s ∧ s.graceAndHabits.acquiredJustice = false
  disputatio     := defaultDisputatio
  disputatioEdge := fun art e => e ∈ (defaultDisputatio art).nexus

/-! ### 1. Mutant (`ST I-II, q. 54, a. 2`): Material Object Identity Collapses Habit Species -/

def MUT_q54_a2_material_object_collapses_species {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  ∀ (h₁ h₂ : Habitus) (m : U),
    M.modusHabitus h₁ = .operativus →
    M.modusHabitus h₂ = .operativus →
    M.habetObiectumMateriale h₁ m →
    M.habetObiectumMateriale h₂ m →
      M.eiusdemSpeciei h₁ h₂

theorem MUT_q54_a2_material_object_collapses_species_refuted :
    ∀ {U Habitus Potentia : Type}
      (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia),
      RespondeoBody M → ¬ MUT_q54_a2_material_object_collapses_species M := by
  intro U Habitus Potentia M hB hMut
  rcases (thm_I_II_q54_a2 M hB).1.2.2.2.2.1 with
    ⟨h₁, h₂, m, _, _, hOp₁, hOp₂, hMat₁, hMat₂, _, _, _, hNotSpec⟩
  exact hNotSpec (hMut h₁ h₂ m hOp₁ hOp₂ hMat₁ hMat₂)

theorem MUT_q54_a2_material_object_collapses_species_counterfeit_sat :
    ∃ M_counter : I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia,
      MUT_q54_a2_material_object_collapses_species M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia :=
    { mutBaselineState with
      eiusdemSpeciei := fun h₁ h₂ =>
        mutBaselineState.modusHabitus h₁ = .operativus ∧
        mutBaselineState.modusHabitus h₂ = .operativus }
  have hMut : MUT_q54_a2_material_object_collapses_species M_counter :=
    fun _ _ _ h₁ h₂ _ _ => ⟨h₁, h₂⟩
  exact ⟨M_counter, hMut, fun hB =>
    MUT_q54_a2_material_object_collapses_species_refuted M_counter hB hMut⟩

/-! ### 2. Mutant (`ST I-II, q. 55, a. 1`): Virtue Simpliciter in Power Determinata Ad Unum -/

def OBJ_q55_a1_virtue_in_determinata_ad_unum {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  ∃ (p : Potentia) (v : Habitus),
    M.determinataAdUnum p ∧ M.inestIn v p ∧ M.estVirtusPred.simpliciter (.habitus v)

theorem OBJ_q55_a1_virtue_in_determinata_ad_unum_refuted :
    ∀ {U Habitus Potentia : Type}
      (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia),
      RespondeoBody M → ¬ OBJ_q55_a1_virtue_in_determinata_ad_unum M := by
  rintro U Habitus Potentia M hB ⟨p, v, hDet, hIn, hSimp⟩
  exact ((thm_I_II_q55_a1 M hB).2.2.2.2.1 p hDet).2 ⟨v, hIn, hSimp⟩

theorem OBJ_q55_a1_virtue_in_determinata_ad_unum_counterfeit_sat :
    ∃ M_counter : I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia,
      OBJ_q55_a1_virtue_in_determinata_ad_unum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia :=
    { mutBaselineState with
      inestIn := fun h p => h = .virtusFortitudinis ∧ p = .potNaturalisAdUnum }
  have hMut : OBJ_q55_a1_virtue_in_determinata_ad_unum M_counter :=
    ⟨.potNaturalisAdUnum, .virtusFortitudinis, Or.inr (Or.inr rfl), ⟨rfl, rfl⟩, rfl⟩
  exact ⟨M_counter, hMut, fun hB =>
    OBJ_q55_a1_virtue_in_determinata_ad_unum_refuted M_counter hB hMut⟩

/-! ### 3. Mutant (`ST I-II, q. 55, a. 2`): Entitative Habit Treated as Virtue Simpliciter -/

def OBJ_q55_a2_entitative_virtue_simpliciter {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  ∃ h : Habitus, M.modusHabitus h = .entitativus ∧ M.estVirtusPred.simpliciter (.habitus h)

theorem OBJ_q55_a2_entitative_virtue_simpliciter_refuted :
    ∀ {U Habitus Potentia : Type}
      (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia),
      RespondeoBody M → ¬ OBJ_q55_a2_entitative_virtue_simpliciter M := by
  rintro U Habitus Potentia M hB ⟨h, hEnt, hSimp⟩
  exact ((thm_I_II_q55_a2 M hB).1.2.2.1 h hEnt).1 hSimp

theorem OBJ_q55_a2_entitative_virtue_simpliciter_counterfeit_sat :
    ∃ M_counter : I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia,
      OBJ_q55_a2_entitative_virtue_simpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia :=
    { mutBaselineState with
      estVirtusPred := {
        mutBaselineState.estVirtusPred with
        simpliciter := fun c => c = .habitus .sanitasEntitativa
      } }
  have hMut : OBJ_q55_a2_entitative_virtue_simpliciter M_counter :=
    ⟨.sanitasEntitativa, rfl, rfl⟩
  exact ⟨M_counter, hMut, fun hB =>
    OBJ_q55_a2_entitative_virtue_simpliciter_refuted M_counter hB hMut⟩

/-! ### 4. Mutant (`ST I-II, q. 55, a. 4`): Pelagian Denial of Sine Nobis Clause for Infused Virtue -/

def OBJ_q55_a4_omits_sine_nobis_for_infused {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  ∃ v : Habitus,
    M.origoVirtutis v = some .infusaADeo ∧ ¬ M.satisfacitCausam v .efficiensDeusSineNobis

theorem OBJ_q55_a4_omits_sine_nobis_for_infused_refuted :
    ∀ {U Habitus Potentia : Type}
      (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia),
      RespondeoBody M → ¬ OBJ_q55_a4_omits_sine_nobis_for_infused M := by
  rintro U Habitus Potentia M hB ⟨v, hInf, hNotEff⟩
  exact hNotEff ((thm_I_II_q55_a4 M hB).1.2.1 v hInf).2.2.2.2

theorem OBJ_q55_a4_omits_sine_nobis_for_infused_counterfeit_sat :
    ∃ M_counter : I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia,
      OBJ_q55_a4_omits_sine_nobis_for_infused M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia :=
    { mutBaselineState with
      satisfacitCausam := fun _ c => c ≠ .efficiensDeusSineNobis }
  have hMut : OBJ_q55_a4_omits_sine_nobis_for_infused M_counter :=
    ⟨.virtusCaritatis, rfl, fun h => h rfl⟩
  exact ⟨M_counter, hMut, fun hB =>
    OBJ_q55_a4_omits_sine_nobis_for_infused_refuted M_counter hB hMut⟩

/-! ### 5. Mutant (`ST I-II, q. 56, a. 4`): Brute Sensitive Appetite Secundum Se Housing Human Virtue -/

def OBJ_q56_a4_brute_appetite_secundum_se_virtue {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  ∃ (p : Potentia) (v : Habitus),
    (M.speciesPotentiae p = .irascibilis ∨ M.speciesPotentiae p = .concupiscibilis) ∧
    M.secundumSe p ∧ ¬ M.perParticipationemRationis p ∧
    M.inestIn v p ∧ M.estVirtusPred.simpliciter (.habitus v)

theorem OBJ_q56_a4_brute_appetite_secundum_se_virtue_refuted :
    ∀ {U Habitus Potentia : Type}
      (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia),
      RespondeoBody M → ¬ OBJ_q56_a4_brute_appetite_secundum_se_virtue M := by
  rintro U Habitus Potentia M hB ⟨p, v, hp, hSec, hNotPart, hIn, hSimp⟩
  exact (((thm_I_II_q56_a4 M hB).1.2.1 p hp).1 ⟨hSec, hNotPart⟩) ⟨v, hIn, hSimp⟩

theorem OBJ_q56_a4_brute_appetite_secundum_se_virtue_counterfeit_sat :
    ∃ M_counter : I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia,
      OBJ_q56_a4_brute_appetite_secundum_se_virtue M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia :=
    { mutBaselineState with
      inestIn := fun h p => h = .virtusFortitudinis ∧ p = .potIrascibilisBrutiSecundumSe }
  have hMut : OBJ_q56_a4_brute_appetite_secundum_se_virtue M_counter :=
    ⟨.potIrascibilisBrutiSecundumSe, .virtusFortitudinis, Or.inl rfl, rfl,
     (by rintro (h | h | h) <;> cases h), ⟨rfl, rfl⟩, rfl⟩
  exact ⟨M_counter, hMut, fun hB =>
    OBJ_q56_a4_brute_appetite_secundum_se_virtue_refuted M_counter hB hMut⟩

/-! ### 6. Mutant (`ST I-II, q. 57, a. 4`): Collapsing Prudence Into Art (Same Species) -/

def MUT_q57_a4_collapses_prudence_into_art {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  ∃ vP vA : Habitus,
    M.speciesIntellectualis vP = some .prudentia ∧
    M.speciesIntellectualis vA = some .ars ∧
    M.eiusdemSpeciei vP vA

theorem MUT_q57_a4_collapses_prudence_into_art_refuted :
    ∀ {U Habitus Potentia : Type}
      (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia),
      RespondeoBody M → ¬ MUT_q57_a4_collapses_prudence_into_art M := by
  rintro U Habitus Potentia M hB ⟨vP, vA, hP, hA, hSame⟩
  exact ((thm_I_II_q57_a4 M hB).2.1 vP vA hP hA).2.2.2.2.2.2.2 hSame

theorem MUT_q57_a4_collapses_prudence_into_art_counterfeit_sat :
    ∃ M_counter : I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia,
      MUT_q57_a4_collapses_prudence_into_art M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia :=
    { mutBaselineState with
      eiusdemSpeciei := fun h₁ h₂ => h₁ = .virtusPrudentiae ∧ h₂ = .habitusArtis }
  have hMut : MUT_q57_a4_collapses_prudence_into_art M_counter :=
    ⟨.virtusPrudentiae, .habitusArtis, rfl, rfl, ⟨rfl, rfl⟩⟩
  exact ⟨M_counter, hMut, fun hB =>
    MUT_q57_a4_collapses_prudence_into_art_refuted M_counter hB hMut⟩

/-! ### 7. Mutant (`ST I-II, q. 58, a. 2`): Socratic Intellectualism & Despotic Rule -/

def MUT_q58_a2_socratic_intellectualism {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  ∃ (vM vI : Habitus) (pM pI : Potentia),
    M.genusVirtutis vM = some .moralis ∧
    M.genusVirtutis vI = some .intellectualis ∧
    M.inestIn vM pM ∧ M.inestIn vI pI ∧
    (M.distinctioHabituum.idemRe vM vI ∨ M.errorSocraticus vM)

theorem MUT_q58_a2_socratic_intellectualism_refuted :
    ∀ {U Habitus Potentia : Type}
      (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia),
      RespondeoBody M → ¬ MUT_q58_a2_socratic_intellectualism M := by
  rintro U Habitus Potentia M hB ⟨vM, vI, pM, pI, hM, hI, hInM, hInI, hDisj⟩
  have hRes := (thm_I_II_q58_a2 M hB).1.2.1 vM vI pM pI hM hI hInM hInI
  rcases hDisj with hIdem | hSoc
  · exact hRes.2.2.2.1 hIdem
  · exact hRes.2.2.2.2.2 hSoc

theorem MUT_q58_a2_socratic_intellectualism_counterfeit_sat :
    ∃ M_counter : I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia,
      MUT_q58_a2_socratic_intellectualism M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia :=
    { mutBaselineState with
      errorSocraticus := fun h => h = .virtusFortitudinis }
  have hMut : MUT_q58_a2_socratic_intellectualism M_counter :=
    ⟨.virtusFortitudinis, .virtusPrudentiae, .potIrascibilisHumana, .potIntellectusPracticus,
     rfl, rfl, rfl, rfl, Or.inr rfl⟩
  exact ⟨M_counter, hMut, fun hB =>
    MUT_q58_a2_socratic_intellectualism_refuted M_counter hB hMut⟩

/-! ### 8. Mutant (`ST I-II, q. 58, a. 5` & `M-05`): Prudence With Corrupted Estimate of End & Spurious Disputatio Edge -/

def MUT_q58_a5_prudence_with_corrupted_end_and_spurious_edge {U Habitus Potentia : Type}
    (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia) : Prop :=
  (∃ a : U, M.estAgensRationalis a ∧
    M.habetVirtutemIntellectualem a .prudentia ∧ M.corruptioAestimationisFinis a) ∧
  M.disputatioEdge ⟨"I-II.q58.a2"⟩
    { res := some ⟨3⟩, obj := ⟨3⟩, modus := .refutedPremise }

theorem MUT_q58_a5_prudence_with_corrupted_end_and_spurious_edge_refuted :
    ∀ {U Habitus Potentia : Type}
      (M : I_II_Q54_Q58_DeHabitibusEtVirtutibusState U Habitus Potentia),
      RespondeoBody M → ¬ MUT_q58_a5_prudence_with_corrupted_end_and_spurious_edge M := by
  rintro U Habitus Potentia M hB ⟨⟨a, ha, hPrud, hCorr⟩, _⟩
  exact ((thm_I_II_q58_a5 M hB).1.2.2.2.2.1 a ha hPrud).2.1 hCorr

theorem MUT_q58_a5_prudence_with_corrupted_end_and_spurious_edge_counterfeit_sat :
    ∃ M_counter : I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia,
      MUT_q58_a5_prudence_with_corrupted_end_and_spurious_edge M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi MutHabitus MutPotentia :=
    { mutBaselineState with
      corruptioAestimationisFinis := fun u => u = .homo petrusViator
      disputatioEdge := fun _ e => e.obj.index = 3 }
  have hMut : MUT_q58_a5_prudence_with_corrupted_end_and_spurious_edge M_counter :=
    ⟨⟨.homo petrusViator, rfl, ⟨petrusViator, rfl, Or.inl ⟨rfl, Or.inl rfl⟩⟩, rfl⟩, rfl⟩
  exact ⟨M_counter, hMut, fun hB =>
    MUT_q58_a5_prudence_with_corrupted_end_and_spurious_edge_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.I_II_Q54_Q58_DeHabitibusEtVirtutibusMutants
