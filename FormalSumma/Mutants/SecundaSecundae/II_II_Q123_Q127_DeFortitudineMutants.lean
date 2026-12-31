import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q123_Q127_DeFortitudine

/-!
@provenance st_id="II-II.q123.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "VirtusCardinalis", "Fortitudo", "Timor", "Audacia", "Sustinere", "Aggredi", "Martyrium", "Caritas", "Fides", "Intimiditas", "PeccatumMortale", "PeccatumVeniale", "Voluntarium", "BonumCommune", "Beatitudo", "Habitus", "Habitualiter", "Imperium", "Ratio", "Simpliciter", "SecundumSe", "Vitium", "Iustitia", "MediumRationis", "MediumRei"]
@english_summary "Wave 5B.1 D3_FIRST_ORDER_DEEP adversarial mutant suite for ST II-II, qq. 123–127 (De Fortitudine), defining 8 independent first-order structural countermodels over EntitasUniversi (Ω₀, omega0Ontologia, omega0OrdoModalis) with zero bare-Prop flips and zero Model import, each dual-proven refuted by RespondeoBody and counterfeit-satisfiable."
-/
namespace FormalSumma.Mutants.II_II_Q123_Q127_DeFortitudineMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q123_Q127_DeFortitudine
open FormalSumma.Adjudicated.II_II_Q123_Q127_DeFortitudine

/-! ### Self-Contained Counterfeit Base State over `EntitasUniversi` (Zero `*Model` Import) -/

private def baseOrdo : CardinalVirtue → Nat
  | .prudentia   => 1
  | .iustitia    => 2
  | .fortitudo   => 3
  | .temperantia => 4

private def counterLexDivina : Lex EntitasUniversi where
  estOrdinatioRationis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  adBonumCommune       := petrusViator ∈ Ω₀.agents ∧ paulusViator ∈ Ω₀.agents
  aCuraCommunitatis    := petrusViator.characters.baptism = true
  promulgatio          := paulusViator.graceAndHabits.synderesis = true
  praecipit            := fun a => a = .homo petrusViator

private def counterBase : II_II_Q123_Q127_DeFortitudineState EntitasUniversi where
  ip          := defaultIP
  ontologia   := omega0Ontologia
  ordoModalis := omega0OrdoModalis
  lexDivina   := counterLexDivina
  regestum    := RegestumLogicum.S3_ACTION_LAW_VIRTUE

  numObjections   := canonNumObjections
  numSedContra    := canonNumSedContra
  numResponsiones := canonNumResponsiones
  disputatioEdge  := canonDisputatioEdge
  directRespondeo := canonDirectRespondeo

  habitusFortitudinisInfusus    := .habitusQualitasInhaerens
  habitusFortitudinisAcquisitus := .albedoInhaerens
  habitusIustitiaeCardinalis    := .panisSubstantia
  habitusCaritatisImperans      := .speciesEucharisticaSineSubiecto
  estHabitusFortitudinis        := fun h => h = .habitusQualitasInhaerens ∨ h = .albedoInhaerens
  habitusCorridor := fun h =>
    match h with
    | .albedoInhaerens =>
      { subiectum       := .homo paulusViator
        facultas        := .appetitusIrascibilis
        ratioFormalis   := ⟨"fortitudoCounter"⟩
        origo           := .acquisitusPerActus
        medium          := .mediumRationis
        habetCaritatem  := false
        habetPrudentiam := false }
    | .panisSubstantia =>
      { subiectum       := .homo paulusViator
        facultas        := .voluntas
        ratioFormalis   := ⟨"iustitiaCounter"⟩
        origo           := .acquisitusPerActus
        medium          := .mediumRei
        habetCaritatem  := false
        habetPrudentiam := false }
    | .speciesEucharisticaSineSubiecto =>
      { subiectum       := .homo petrusViator
        facultas        := .voluntas
        ratioFormalis   := ⟨"caritasCounter"⟩
        origo           := .infususADeo
        medium          := .mediumRationis
        habetCaritatem  := true
        habetPrudentiam := true }
    | _ =>
      { subiectum       := .homo petrusViator
        facultas        := .appetitusIrascibilis
        ratioFormalis   := ⟨"fortitudoCounter"⟩
        origo           := .infususADeo
        medium          := .mediumRationis
        habetCaritatem  := true
        habetPrudentiam := true }

  actusSustinendiBellicus     := .homo petrusViator
  actusAggrediendiModeratus   := .angelusMichael
  actusMartyriiConsummatus    := .homo christusComprehensorHumanitas
  passioConfessorisSineMorte  := .corpusNaturaleLapideum
  actusTransgressionisExMetu  := .homo paulusViator
  actusTimorisVenialis        := .albedoInhaerens
  actusExMetuTollenteRationem := .animalIrrationaleBrutum
  actusIntimiditatisSuperbae  := .panisSubstantia
  actusFiduciaeSpei           := .habitusQualitasInhaerens
  actusAudaciaeExcessivae     := .speciesEucharisticaSineSubiecto
  actusCorridor := fun a =>
    match a with
    | .homo s =>
      if s == paulusViator then
        { agens                := .homo paulusViator
          genus                := .actusHumanus
          obiectumExterius     := .transgressioLegisDivinaeExMetuMortis
          finisOperantis       := .evasioMortisCorporalis
          qualObiecti          := .malum
          qualCircumstantiae   := .bonum
          qualFinis            := .bonum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := false }
      else
        { agens                := .homo petrusViator
          genus                := .actusHumanus
          obiectumExterius     := .sustinentiaPericuliMortisBoniCommunis
          finisOperantis       := .bonumHabitusEtBeatitudoDivina
          qualObiecti          := .bonum
          qualCircumstantiae   := .bonum
          qualFinis            := .bonum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := true }
    | .animalIrrationaleBrutum =>
      { agens                := .homo paulusViator
        genus                := .actusHominis
        obiectumExterius     := .recessusInordinatusCitraLegem
        finisOperantis       := .evasioMortisCorporalis
        qualObiecti          := .indifferensInSpecie
        qualCircumstantiae   := .indifferensInSpecie
        qualFinis            := .indifferensInSpecie
        modusEffectus        := .praeterIntentionem
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := false }
    | .panisSubstantia | .speciesEucharisticaSineSubiecto =>
      { agens                := .homo paulusViator
        genus                := .actusHumanus
        obiectumExterius     := .incursusTemerariusUltraRationem
        finisOperantis       := .ostentatioSuperbiaeVelPraesumptio
        qualObiecti          := .malum
        qualCircumstantiae   := .malum
        qualFinis            := .malum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := false }
    | _ =>
      { agens                := .homo petrusViator
        genus                := .actusHumanus
        obiectumExterius     := .aggressioModerataHostis
        finisOperantis       := .bonumHabitusEtBeatitudoDivina
        qualObiecti          := .bonum
        qualCircumstantiae   := .bonum
        qualFinis            := .bonum
        modusEffectus        := .perSeIntentum
        conscientia          := .recta
        sequiturConscientiam := true
        proportioDebita      := true }

  firmitasAnimiInBonoRationis := fun _ => True
  bonumFacitHabentemEtOpus    := fun _ => True
  fortitudoPraedicata :=
    { simpliciter  := fun h => h = .habitusQualitasInhaerens ∨ h = .albedoInhaerens
      secundumQuid := fun _ _ => True }
  periculumMortis     := .corpusNaturaleLapideum
  malumCorporaleMinus := .albedoInhaerens
  circaPericulaModo := fun _ p m =>
    match m with
    | .perSe       => p = .corpusNaturaleLapideum
    | .perAccidens => p = .albedoInhaerens
  principaliterCircaPassio := fun _ p => p = .timor
  secundarioCircaPassio    := fun _ p => p = .audacia
  ambitusBellicusQual :=
    { simpliciter  := fun a => a = .homo petrusViator
      secundumQuid := fun _ _ => True }
  actusPericuliPrivati    := .albedoInhaerens
  ordinaturAdBonumCommune := fun a => a = .homo petrusViator

  estActusFortitudinis := fun a => a = .homo petrusViator ∨ a = .angelusMichael
  speciesActusFortitudinis := fun a =>
    match a with
    | .homo _         => some .sustinere
    | .angelusMichael => some .aggredi
    | _               => none
  praecipuusActusSpeciei := fun s => s = .sustinere
  difficiliusEtNobilius  := fun a b => a = .homo petrusViator ∧ b = .angelusMichael
  finisActus := fun _ o f =>
    match o with
    | .finisProximus => f = .habitusQualitasInhaerens
    | .finisUltimus  => f = .deusActusPurus
  estBonumPropriumHabitus := fun f => f = .habitusQualitasInhaerens
  estDeusIpse             := fun f => f = .deusActusPurus
  estBeatitudoUltima      := fun f => f = .deusActusPurus
  distinctioActusEtFinis  := { idemRe := fun a b => a = b, differensRatione := fun a b => a ≠ b }
  habetDelectationemSpiritualem := fun _ => True
  patiturDoloremCorporalem      := fun _ => True
  delectatioVincitTristitiam    := fun _ => True
  impeditFruitionemSensibilem   := fun _ => True
  operatioRepentina             := .homo petrusViator
  operatioPraemeditata          := .angelusMichael
  sinePraemeditatione           := fun x => x = .homo petrusViator
  exDeliberataElectione         := fun x => x = .angelusMichael
  valetSubAspectuRepentino      := fun _ _ => True
  manifestatHabitumPraeexistentem := fun _ => True
  praeparatioAnimi                := fun _ => True
  secundumRationemRectam          := fun _ => True
  passioIraeModeratae   := .habitusQualitasInhaerens
  passioIraeImmoderatae := .panisSubstantia
  estIraModerataRatione := fun i => i = .habitusQualitasInhaerens
  subImperioRationis    := fun a i => a = .angelusMichael ∧ i = .habitusQualitasInhaerens
  utiturIraInstrumentali := fun a i => a = .angelusMichael ∧ i = .habitusQualitasInhaerens

  estVirtusCardinalis            := fun _ => True
  ordoCardinalium                := baseOrdo
  habetDirectionemRationis       := fun c => c = .prudentia
  habetOrdinationemAdBonumCommune := fun c => c = .iustitia
  excellitCardinalisSubiectum :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r s =>
        r = Ratio.mk "firmitasContraTimoremMortis" ∧
        s = SubiectumFortitudinis.mk "fortitudoExcellitOmnesVirtutes" }

  estActusMartyrii     := fun m => m = .homo christusComprehensorHumanitas
  eliciturAFortitudine := fun m => m = .homo christusComprehensorHumanitas
  imperaturACaritate   := fun m => m = .homo christusComprehensorHumanitas
  distinctioRationum   := { idemRe := fun a b => a = b, differensRatione := fun a b => a ≠ b }
  perfectioMartyriiAxis := fun _ _ => True
  praestatCaritatiSubiectum :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r s =>
        r = Ratio.mk "excellensGenusActusFortitudinis" ∧
        s = SubiectumFortitudinis.mk "martyriumPraestatCaritati" }
  martyriumSecundumMortem :=
    { simpliciter  := fun m => m = .homo christusComprehensorHumanitas
      secundumQuid := fun _ _ => True }
  habetMortemActualem       := fun m => m = .homo christusComprehensorHumanitas
  causaVeritatisFideiAdDeum := fun _ => True

  passioTimorisOrdinati        := .habitusQualitasInhaerens
  passioTimorisMortalis        := .panisSubstantia
  passioTimorisVenialis        := .albedoInhaerens
  passioTimorisTollensRationem := .animalIrrationaleBrutum
  estPassioTimoris := fun t =>
    t = .habitusQualitasInhaerens ∨ t = .panisSubstantia ∨
    t = .albedoInhaerens ∨ t = .animalIrrationaleBrutum
  estInordinatusContraRationem := fun t => t = .panisSubstantia ∨ t = .albedoInhaerens
  estPeccatumPassioVelActus := fun x =>
    x = .panisSubstantia ∨ x = .albedoInhaerens ∨
    x = .homo paulusViator ∨ x = .speciesEucharisticaSineSubiecto
  opponiturFortitudiniSubAxe := fun _ _ => True
  gravitasTimorisActus := fun a =>
    match a with
    | .homo _          => some .mortaleContraCaritatemEtLegem
    | .albedoInhaerens => some .venialeCitraLegemDivinam
    | _                => none
  agiturExMetu := fun act t =>
    (act = .homo paulusViator ∧ t = .panisSubstantia) ∨
    (act = .animalIrrationaleBrutum ∧ t = .animalIrrationaleBrutum)
  voluntariumExMetu :=
    { simpliciter  := fun a => a = .homo paulusViator
      secundumQuid := fun _ a => a = .homo paulusViator }
  excusatAPeccatoExMetu :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r a => r = .cumTollitUsumRationis ∧ a = .animalIrrationaleBrutum }
  diminuitVoluntarium := fun a => a = .homo paulusViator
  diminuitPeccatum    := fun a => a = .homo paulusViator
  tollitUsumRationis  := fun t => t = .animalIrrationaleBrutum

  causaIntimiditatisActus := fun a =>
    match a with
    | .panisSubstantia          => some .superbiaPraesumptuosa
    | .habitusQualitasInhaerens => some .fiduciaSpeiDivinae
    | _                         => none
  passioAudaciaeSecundumSe := .corpusNaturaleLapideum
  estPassioAudaciae        := fun p => p = .corpusNaturaleLapideum
  audaciaPeccatumSubiectum :=
    { simpliciter  := fun _ => False
      secundumQuid := fun r s =>
        r = Ratio.mk "excessusUltraMediumRationis" ∧
        s = SubiectumFortitudinis.mk "audaciaPassioEstPeccatum" }

/-! ### Mutant 1: Confusing Fortitude's `mediumRationis` with Justice's `mediumRei` (`ST II-II, q. 123, aa. 1–2`) -/

def MUT_q123_a1_mediumReiProMediumRationis {U : Type}
    (M : II_II_Q123_Q127_DeFortitudineState U) : Prop :=
  (M.habitusCorridor M.habitusFortitudinisInfusus).medium = .mediumRei

theorem MUT_q123_a1_mediumReiProMediumRationis_refuted {U : Type} :
    ∀ (M : II_II_Q123_Q127_DeFortitudineState U), RespondeoBody M →
      ¬ MUT_q123_a1_mediumReiProMediumRationis M := by
  intro M hB hMut
  have hMed := (thm_II_II_q123_a1 M hB).2.2.2.1
  change (M.habitusCorridor M.habitusFortitudinisInfusus).medium = .mediumRei at hMut
  rw [hMed] at hMut
  cases hMut

theorem MUT_q123_a1_mediumReiProMediumRationis_counterfeit_sat :
    ∃ (M_c : II_II_Q123_Q127_DeFortitudineState EntitasUniversi),
      MUT_q123_a1_mediumReiProMediumRationis M_c ∧ ¬ RespondeoBody M_c := by
  let M_c : II_II_Q123_Q127_DeFortitudineState EntitasUniversi :=
    { counterBase with
      habitusCorridor := fun _ =>
        { subiectum       := .homo petrusViator
          facultas        := .appetitusIrascibilis
          ratioFormalis   := ⟨"fortitudoMediumRei"⟩
          origo           := .infususADeo
          medium          := .mediumRei
          habetCaritatem  := true
          habetPrudentiam := true } }
  have hMut : MUT_q123_a1_mediumReiProMediumRationis M_c := rfl
  exact ⟨M_c, hMut, fun hB => MUT_q123_a1_mediumReiProMediumRationis_refuted M_c hB hMut⟩

/-! ### Mutant 2: Attack (`aggredi`) as Chief and Harder Act Over Endurance (`ST II-II, q. 123, a. 6, obj. 1–3`) -/

def OBJ_q123_a6_aggrediPraecipuusQuamSustinere {U : Type}
    (M : II_II_Q123_Q127_DeFortitudineState U) : Prop :=
  M.praecipuusActusSpeciei .aggredi ∧
  M.difficiliusEtNobilius M.actusAggrediendiModeratus M.actusSustinendiBellicus

theorem OBJ_q123_a6_aggrediPraecipuusQuamSustinere_refuted {U : Type} :
    ∀ (M : II_II_Q123_Q127_DeFortitudineState U), RespondeoBody M →
      ¬ OBJ_q123_a6_aggrediPraecipuusQuamSustinere M := by
  intro M hB ⟨hAgg, _⟩
  exact (thm_II_II_q123_a6 M hB).2.1 hAgg

theorem OBJ_q123_a6_aggrediPraecipuusQuamSustinere_counterfeit_sat :
    ∃ (M_c : II_II_Q123_Q127_DeFortitudineState EntitasUniversi),
      OBJ_q123_a6_aggrediPraecipuusQuamSustinere M_c ∧ ¬ RespondeoBody M_c := by
  let M_c : II_II_Q123_Q127_DeFortitudineState EntitasUniversi :=
    { counterBase with
      praecipuusActusSpeciei := fun s => s = .aggredi
      difficiliusEtNobilius := fun a b => a = .angelusMichael ∧ b = .homo petrusViator }
  have hMut : OBJ_q123_a6_aggrediPraecipuusQuamSustinere M_c := ⟨rfl, ⟨rfl, rfl⟩⟩
  exact ⟨M_c, hMut, fun hB => OBJ_q123_a6_aggrediPraecipuusQuamSustinere_refuted M_c hB hMut⟩

/-! ### Mutant 3: Unmoderated or Endurance-Mode Instrumental Anger (`ST II-II, q. 123, a. 10`) -/

def OBJ_q123_a10_iraInSustinereEtImmoderata {U : Type}
    (M : II_II_Q123_Q127_DeFortitudineState U) : Prop :=
  M.utiturIraInstrumentali M.actusSustinendiBellicus M.passioIraeModeratae ∧
  M.utiturIraInstrumentali M.actusAggrediendiModeratus M.passioIraeImmoderatae

theorem OBJ_q123_a10_iraInSustinereEtImmoderata_refuted {U : Type} :
    ∀ (M : II_II_Q123_Q127_DeFortitudineState U), RespondeoBody M →
      ¬ OBJ_q123_a10_iraInSustinereEtImmoderata M := by
  intro M hB ⟨hSust, _⟩
  exact (thm_II_II_q123_a10 M hB).2.2.2.2.1 hSust

theorem OBJ_q123_a10_iraInSustinereEtImmoderata_counterfeit_sat :
    ∃ (M_c : II_II_Q123_Q127_DeFortitudineState EntitasUniversi),
      OBJ_q123_a10_iraInSustinereEtImmoderata M_c ∧ ¬ RespondeoBody M_c := by
  let M_c : II_II_Q123_Q127_DeFortitudineState EntitasUniversi :=
    { counterBase with
      utiturIraInstrumentali := fun a _ => a = .homo petrusViator ∨ a = .angelusMichael }
  have hMut : OBJ_q123_a10_iraInSustinereEtImmoderata M_c := ⟨Or.inl rfl, Or.inr rfl⟩
  exact ⟨M_c, hMut, fun hB => OBJ_q123_a10_iraInSustinereEtImmoderata_refuted M_c hB hMut⟩

/-! ### Mutant 4: Fortitude Above Justice *Simpliciter* & Collapsed Multi-`SC` `q123.a12` (`ST II-II, q. 123, a. 12`) -/

def OBJ_q123_a12_fortitudoPraestatIustitiaeEtMultiScCollapsus {U : Type}
    (M : II_II_Q123_Q127_DeFortitudineState U) : Prop :=
  M.ordoCardinalium .fortitudo ≤ M.ordoCardinalium .iustitia ∧
  M.disputatioEdge .q123_a12 4 (.sc 2) = none

theorem OBJ_q123_a12_fortitudoPraestatIustitiaeEtMultiScCollapsus_refuted {U : Type} :
    ∀ (M : II_II_Q123_Q127_DeFortitudineState U), RespondeoBody M →
      ¬ OBJ_q123_a12_fortitudoPraestatIustitiaeEtMultiScCollapsus M := by
  intro M hB ⟨hLe, _⟩
  have hLt := (thm_II_II_q123_a12 M hB).2.1
  omega

theorem OBJ_q123_a12_fortitudoPraestatIustitiaeEtMultiScCollapsus_counterfeit_sat :
    ∃ (M_c : II_II_Q123_Q127_DeFortitudineState EntitasUniversi),
      OBJ_q123_a12_fortitudoPraestatIustitiaeEtMultiScCollapsus M_c ∧ ¬ RespondeoBody M_c := by
  let flippedOrdo : CardinalVirtue → Nat
    | .prudentia   => 1
    | .fortitudo   => 2
    | .iustitia    => 3
    | .temperantia => 4
  let M_c : II_II_Q123_Q127_DeFortitudineState EntitasUniversi :=
    { counterBase with
      ordoCardinalium := flippedOrdo
      numSedContra := fun _ => 1
      disputatioEdge := fun a r t =>
        if a == .q123_a12 && r == 4 then none else canonDisputatioEdge a r t }
  have hMut : OBJ_q123_a12_fortitudoPraestatIustitiaeEtMultiScCollapsus M_c := ⟨by decide, rfl⟩
  exact ⟨M_c, hMut, fun hB =>
    OBJ_q123_a12_fortitudoPraestatIustitiaeEtMultiScCollapsus_refuted M_c hB hMut⟩

/-! ### Mutant 5: Martyrdom Surpassing Charity *Simpliciter* (`ST II-II, q. 124, a. 3, obj. 1–3`) -/

def OBJ_q124_a3_martyriumPraestatCaritatiSimpliciter {U : Type}
    (M : II_II_Q123_Q127_DeFortitudineState U) : Prop :=
  M.praestatCaritatiSubiectum.simpliciter (SubiectumFortitudinis.mk "martyriumPraestatCaritati")

theorem OBJ_q124_a3_martyriumPraestatCaritatiSimpliciter_refuted {U : Type} :
    ∀ (M : II_II_Q123_Q127_DeFortitudineState U), RespondeoBody M →
      ¬ OBJ_q124_a3_martyriumPraestatCaritatiSimpliciter M := by
  intro M hB hMut
  exact (thm_II_II_q124_a3 M hB).2.2.1.1 hMut

theorem OBJ_q124_a3_martyriumPraestatCaritatiSimpliciter_counterfeit_sat :
    ∃ (M_c : II_II_Q123_Q127_DeFortitudineState EntitasUniversi),
      OBJ_q124_a3_martyriumPraestatCaritatiSimpliciter M_c ∧ ¬ RespondeoBody M_c := by
  let M_c : II_II_Q123_Q127_DeFortitudineState EntitasUniversi :=
    { counterBase with
      praestatCaritatiSubiectum :=
        { simpliciter  := fun s => s = SubiectumFortitudinis.mk "martyriumPraestatCaritati"
          secundumQuid := fun _ s => s = SubiectumFortitudinis.mk "martyriumPraestatCaritati" } }
  have hMut : OBJ_q124_a3_martyriumPraestatCaritatiSimpliciter M_c := rfl
  exact ⟨M_c, hMut, fun hB => OBJ_q124_a3_martyriumPraestatCaritatiSimpliciter_refuted M_c hB hMut⟩

/-! ### Mutant 6: Martyrdom *Simpliciter* Without Actual Death (`ST II-II, q. 124, a. 4, obj. 1–4`) -/

def OBJ_q124_a4_martyriumSimpliciterSineMorteActuali {U : Type}
    (M : II_II_Q123_Q127_DeFortitudineState U) : Prop :=
  M.martyriumSecundumMortem.simpliciter M.passioConfessorisSineMorte ∧
  ¬ M.habetMortemActualem M.passioConfessorisSineMorte

theorem OBJ_q124_a4_martyriumSimpliciterSineMorteActuali_refuted {U : Type} :
    ∀ (M : II_II_Q123_Q127_DeFortitudineState U), RespondeoBody M →
      ¬ OBJ_q124_a4_martyriumSimpliciterSineMorteActuali M := by
  intro M hB ⟨hSimp, _⟩
  exact (thm_II_II_q124_a4 M hB).2.1.1 hSimp

theorem OBJ_q124_a4_martyriumSimpliciterSineMorteActuali_counterfeit_sat :
    ∃ (M_c : II_II_Q123_Q127_DeFortitudineState EntitasUniversi),
      OBJ_q124_a4_martyriumSimpliciterSineMorteActuali M_c ∧ ¬ RespondeoBody M_c := by
  let M_c : II_II_Q123_Q127_DeFortitudineState EntitasUniversi :=
    { counterBase with
      martyriumSecundumMortem :=
        { simpliciter  := fun m => m = .homo christusComprehensorHumanitas ∨ m = .corpusNaturaleLapideum
          secundumQuid := fun _ _ => True } }
  have hMut : OBJ_q124_a4_martyriumSimpliciterSineMorteActuali M_c :=
    ⟨Or.inr rfl, fun h => by cases h⟩
  exact ⟨M_c, hMut, fun hB => OBJ_q124_a4_martyriumSimpliciterSineMorteActuali_refuted M_c hB hMut⟩

/-! ### Mutant 7: Fear Excusing Transgression of Divine Law *Simpliciter* (`ST II-II, q. 125, a. 4, obj. 1–3`) -/

def OBJ_q125_a4_timorExcusatTransgressionemSimpliciter {U : Type}
    (M : II_II_Q123_Q127_DeFortitudineState U) : Prop :=
  estActusBonusSimpliciter (M.actusCorridor M.actusTransgressionisExMetu) ∧
  M.excusatAPeccatoExMetu.simpliciter M.actusTransgressionisExMetu

theorem OBJ_q125_a4_timorExcusatTransgressionemSimpliciter_refuted {U : Type} :
    ∀ (M : II_II_Q123_Q127_DeFortitudineState U), RespondeoBody M →
      ¬ OBJ_q125_a4_timorExcusatTransgressionemSimpliciter M := by
  intro M hB ⟨hBon, _⟩
  exact (thm_II_II_q125_a4 M hB).2.2.1.2 hBon

theorem OBJ_q125_a4_timorExcusatTransgressionemSimpliciter_counterfeit_sat :
    ∃ (M_c : II_II_Q123_Q127_DeFortitudineState EntitasUniversi),
      OBJ_q125_a4_timorExcusatTransgressionemSimpliciter M_c ∧ ¬ RespondeoBody M_c := by
  let M_c : II_II_Q123_Q127_DeFortitudineState EntitasUniversi :=
    { counterBase with
      actusCorridor := fun _ =>
        { agens                := .homo paulusViator
          genus                := .actusHumanus
          obiectumExterius     := .transgressioLegisDivinaeExMetuMortis
          finisOperantis       := .evasioMortisCorporalis
          qualObiecti          := .bonum
          qualCircumstantiae   := .bonum
          qualFinis            := .bonum
          modusEffectus        := .perSeIntentum
          conscientia          := .recta
          sequiturConscientiam := true
          proportioDebita      := true }
      excusatAPeccatoExMetu :=
        { simpliciter  := fun a => a = .homo paulusViator
          secundumQuid := fun _ a => a = .homo paulusViator } }
  have hBon : estActusBonusSimpliciter (M_c.actusCorridor M_c.actusTransgressionisExMetu) :=
    ⟨rfl, by decide, by decide, rfl, rfl, Or.inl rfl⟩
  have hMut : OBJ_q125_a4_timorExcusatTransgressionemSimpliciter M_c := ⟨hBon, rfl⟩
  exact ⟨M_c, hMut, fun hB =>
    OBJ_q125_a4_timorExcusatTransgressionemSimpliciter_refuted M_c hB hMut⟩

/-! ### Mutant 8: Stoic Condemnation of Daring Passion *Simpliciter* (`ST II-II, q. 127, a. 1, obj. 1–3`) -/

def OBJ_q127_a1_audaciaPassioMalaSimpliciter {U : Type}
    (M : II_II_Q123_Q127_DeFortitudineState U) : Prop :=
  M.audaciaPeccatumSubiectum.simpliciter (SubiectumFortitudinis.mk "audaciaPassioEstPeccatum") ∧
  M.estPeccatumPassioVelActus M.passioAudaciaeSecundumSe

theorem OBJ_q127_a1_audaciaPassioMalaSimpliciter_refuted {U : Type} :
    ∀ (M : II_II_Q123_Q127_DeFortitudineState U), RespondeoBody M →
      ¬ OBJ_q127_a1_audaciaPassioMalaSimpliciter M := by
  intro M hB ⟨hSimp, _⟩
  exact (thm_II_II_q127_a1 M hB).2.2.2.2.1.1 hSimp

theorem OBJ_q127_a1_audaciaPassioMalaSimpliciter_counterfeit_sat :
    ∃ (M_c : II_II_Q123_Q127_DeFortitudineState EntitasUniversi),
      OBJ_q127_a1_audaciaPassioMalaSimpliciter M_c ∧ ¬ RespondeoBody M_c := by
  let M_c : II_II_Q123_Q127_DeFortitudineState EntitasUniversi :=
    { counterBase with
      estPeccatumPassioVelActus := fun _ => True
      audaciaPeccatumSubiectum :=
        { simpliciter  := fun s => s = SubiectumFortitudinis.mk "audaciaPassioEstPeccatum"
          secundumQuid := fun _ s => s = SubiectumFortitudinis.mk "audaciaPassioEstPeccatum" } }
  have hMut : OBJ_q127_a1_audaciaPassioMalaSimpliciter M_c := ⟨rfl, trivial⟩
  exact ⟨M_c, hMut, fun hB => OBJ_q127_a1_audaciaPassioMalaSimpliciter_refuted M_c hB hMut⟩

end FormalSumma.Mutants.II_II_Q123_Q127_DeFortitudineMutants
