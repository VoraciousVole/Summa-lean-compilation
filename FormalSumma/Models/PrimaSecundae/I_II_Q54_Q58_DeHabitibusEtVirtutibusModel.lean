import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q54_Q58_DeHabitibusEtVirtutibus

/-!
@provenance st_id="I-II.q54.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Habitus", "Virtus", "PotentiaPassiva", "Natura", "Ratio", "Conveniens", "Simpliciter", "SecundumQuid", "PerSe", "PerSeNotum", "QuoadNos", "Iustitia", "Electio", "Consilium", "Imperium", "MediumRationis", "MediumRei"]
@english_summary "Canonical non-trivial Ω₀ model witness for deepened ST I-II, qq. 54-58 (De habitibus et virtutibus; 25 articles) over EntitasUniversi, unified by rfl with Ω₀, omega0Ontologia, and omega0OrdoModalis."
-/

namespace FormalSumma.Models.I_II_Q54_Q58_DeHabitibusEtVirtutibusModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q54_Q58_DeHabitibusEtVirtutibus
open FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus

/-- Canonical Thomistic product-state universe anchoring this model witness. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact `rfl` unification tying `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/-- Sixteen distinct concrete habit exemplars populating all habit, vice, speculative, artistic, prudential, cardinal, and theological categories of `ST I-II, qq. 54-58`. -/
inductive ExemplarHabitus where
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

/-- Ten distinct soul-power and natural-power exemplars including brute sensitive appetite considered `secundumSe` and natural powers `determinataAdUnum`. -/
inductive ExemplarPotentiae where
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

/-- Distinct rational agent states in `EntitasUniversi` witnessing `q58.a4` and the four independent non-prudential witnesses of `q58.a5`. -/
def viatorMoralisSimplex : RationalAgentState := stepActus paulusViator true false
def viatorSapiensTantum  : RationalAgentState := { paulusViator with personId := 3 }
def viatorSciensTantum   : RationalAgentState := { paulusViator with personId := 4 }
def viatorArtifexTantum  : RationalAgentState := { paulusViator with personId := 5 }

def formalRatioOfHabitus : ExemplarHabitus → Ratio
  | .sanitasEntitativa         => ⟨"proportio_entitativa_corporis"⟩
  | .vitiumIniustitiae         => ⟨"inordinatio_contra_ius"⟩
  | .dispositioCogitativae     => ⟨"ministratio_particularis_rationi"⟩
  | .habitusIntellectus        => ⟨"verum_per_se_notum"⟩
  | .habitusScientiae          => ⟨"verum_demonstrabile_in_genere"⟩
  | .habitusSapientiae         => ⟨"verum_altissimae_causae"⟩
  | .habitusArtis              => ⟨"recta_ratio_factibilium"⟩
  | .virtusPrudentiae          => ⟨"recta_ratio_agibilium"⟩
  | .virtusEubuliae            => ⟨"rectum_consilium"⟩
  | .virtusSynesis             => ⟨"rectum_iudicium_commune"⟩
  | .virtusGnomes              => ⟨"rectum_iudicium_altius"⟩
  | .virtusIustitiaeAcquisita  => ⟨"bonum_debitum_alteri_acquisitum"⟩
  | .virtusIustitiaeInfusa     => ⟨"bonum_debitum_alteri_infusum"⟩
  | .virtusFortitudinis        => ⟨"medium_rationis_circa_ardua"⟩
  | .virtusTemperantiae        => ⟨"medium_rationis_circa_concupiscentias"⟩
  | .virtusCaritatis           => ⟨"amicitia_divina_supernaturalis"⟩

def powerOfHabitus : ExemplarHabitus → ExemplarPotentiae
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

def isVirtusSimpliciterHab : ExemplarHabitus → Bool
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

def speciesOfPotentia : ExemplarPotentiae → SpeciesPotentiaeAnimae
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

def isIndeterminataPot : ExemplarPotentiae → Bool
  | .potIntellectusSpeculativus => true
  | .potIntellectusPracticus    => true
  | .potVoluntas                => true
  | .potIrascibilisHumana       => true
  | .potConcupiscibilisHumana   => true
  | _                           => false

def isDeterminataAdUnumPot : ExemplarPotentiae → Bool
  | .potIrascibilisBrutiSecundumSe => true
  | .potSensitivaExterior          => true
  | .potNaturalisAdUnum            => true
  | _                              => false

def origoOfHabitus : ExemplarHabitus → Option OrigoVirtutis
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

def genusVirtutisOfHabitus : ExemplarHabitus → Option GenusVirtutis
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

def speciesIntellectOfHabitus : ExemplarHabitus → Option SpeciesHabitusIntellectualis
  | .habitusIntellectus => some .intellectusPrincipiorum
  | .habitusScientiae   => some .scientia
  | .habitusSapientiae  => some .sapientia
  | .habitusArtis       => some .ars
  | .virtusPrudentiae   => some .prudentia
  | _                   => none

def agentHasIntellectual (s : RationalAgentState) (sp : SpeciesHabitusIntellectualis) : Bool :=
  if s.graceAndHabits.acquiredJustice then
    match sp with
    | .prudentia               => true
    | .intellectusPrincipiorum => true
    | .sapientia               => s.graceAndHabits.infusedVirtues
    | .scientia                => s.graceAndHabits.infusedVirtues
    | .ars                     => false
  else
    match sp with
    | .prudentia               => false
    | .intellectusPrincipiorum => s.personId == 2
    | .sapientia               => s.personId == 3
    | .scientia                => s.personId == 4
    | .ars                     => s.personId == 5

/-- Canonical adjudicated state witness grounded in `Ω₀`, `omega0Ontologia`, and `omega0OrdoModalis`. -/
@[reducible] def witnessState :
    I_II_Q54_Q58_DeHabitibusEtVirtutibusState EntitasUniversi ExemplarHabitus ExemplarPotentiae where
  ip                := defaultIP
  ontologia         := omega0Ontologia
  modalis           := omega0OrdoModalis
  distinctioHabituum := {
    idemRe           := fun h₁ h₂ => h₁ = h₂
    differensRatione := fun h₁ h₂ => formalRatioOfHabitus h₁ ≠ formalRatioOfHabitus h₂
  }
  compositusExHabitibus := {
    simpliciter  := fun _ => petrusViator = paulusViator
    secundumQuid := fun r h => r = .ordinatioAdPluraObiecta ∧ h = .habitusScientiae
  }
  estVirtusPred := {
    simpliciter  := fun c =>
      match c with
      | .habitus h => isVirtusSimpliciterHab h = true
      | _          => petrusViator = paulusViator
    secundumQuid := fun r c =>
      match r, c with
      | .denominatioPotentiaeVelActus, .potentia p => isIndeterminataPot p = true
      | .denominatioPotentiaeVelActus, .actus g    => g = .actusHumanus
      | .habitusEntitativus, .habitus h            => h = .sanitasEntitativa
      | .mediantePotentia, .habitus h              => isVirtusSimpliciterHab h = true
      | .secundumOrdinemAdPrincipalem, .habitus h  => h = .virtusIustitiaeAcquisita
      | .ministerRationis, .habitus h              => h = .dispositioCogitativae
      | .facultasBonaeOperationis, .habitus h      =>
          h = .habitusIntellectus ∨ h = .habitusScientiae ∨
          h = .habitusSapientiae ∨ h = .habitusArtis
      | _, _ => petrusViator = paulusViator
  }
  definitioVirtutisPred := {
    simpliciter  := fun h => origoOfHabitus h = some .infusaADeo
    secundumQuid := fun r h => r = .virtusAcquisita ∧ origoOfHabitus h = some .acquisitaPerActus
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
  speciesPotentiae        := speciesOfPotentia
  potentiaIndeterminata   := fun p => isIndeterminataPot p = true
  determinataAdUnum       := fun p => isDeterminataAdUnumPot p = true
  inestIn                 := fun h p => powerOfHabitus h = p
  perfectioPotentiae      := fun h p => powerOfHabitus h = p ∧ h ≠ .vitiumIniustitiae
  causalitasSubiecti      := fun h p m =>
    m = .perSe ∧ powerOfHabitus h = p ∧ speciesOfPotentia p ≠ .essentiaAnimae
  extenditurExAequo       := fun _ p₁ p₂ => p₁ = p₂
  estPrincipalisSubiectum := fun p h => powerOfHabitus h = p
  participatInOrdine      := fun p h => p = .potIrascibilisHumana ∧ h = .virtusIustitiaeAcquisita
  habetRatioFormalis      := fun h r => formalRatioOfHabitus h = r
  habetObiectumMateriale  := fun h u =>
    ((h = .habitusScientiae ∨ h = .habitusSapientiae) ∧ u = .corpusNaturaleLapideum) ∨
    (h = .habitusScientiae ∧ u = .animalIrrationaleBrutum)
  principiumActivumHabitus := fun h =>
    match origoOfHabitus h with
    | some .infusaADeo => ⟨"operatio_divina_infusa"⟩
    | _                => ⟨"actus_humanus_vel_natura"⟩
  causaSpeciei            := fun _ => .perSe
  eiusdemSpeciei          := fun h₁ h₂ =>
    formalRatioOfHabitus h₁ = formalRatioOfHabitus h₂ ∧ h₁ = h₂
  naturaSubiecti          := fun _ => ⟨.homo petrusViator⟩
  conveniensNaturae       := fun h u => h ≠ .vitiumIniustitiae ∧ u = .homo petrusViator
  repugnansNaturae        := fun h u => h = .vitiumIniustitiae ∧ u = .homo petrusViator
  qualitasSimplex         := fun h => h ≠ .sanitasEntitativa

  ordinaturAdGenusActus   := fun h g => h ≠ .sanitasEntitativa ∧ g = .actusHumanus
  esseSubiecti            := fun _ => ⟨.homo petrusViator⟩
  ordinaturAdEsse         := fun h e => h = .sanitasEntitativa ∧ e = .homo petrusViator
  estVitium               := fun h => h = .vitiumIniustitiae
  origoVirtutis           := origoOfHabitus
  satisfacitCausam        := fun h c =>
    match origoOfHabitus h, c with
    | some .infusaADeo, _ => petrusViator.personId = 1
    | some .acquisitaPerActus, .efficiensDeusSineNobis => petrusViator = paulusViator
    | some .acquisitaPerActus, _ => petrusViator.personId = 1
    | none, _ => petrusViator = paulusViator

  facultasBonaeOp := fun h => h ≠ .vitiumIniustitiae ∧ h ≠ .sanitasEntitativa
  bonusUsus       := fun h => isVirtusSimpliciterHab h = true
  secundumSe      := fun p => p = .potIrascibilisBrutiSecundumSe
  perParticipationemRationis := fun p =>
    p = .potIrascibilisHumana ∨ p = .potConcupiscibilisHumana ∨ p = .potVoluntas
  imperaturARatione := fun p =>
    p = .potIrascibilisHumana ∨ p = .potConcupiscibilisHumana ∨ p = .potSensitivaInterior
  estHabitusDispositivus := fun h => h = .dispositioCogitativae
  genusVirtutis          := genusVirtutisOfHabitus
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

  speciesIntellectualis := speciesIntellectOfHabitus
  modusSpeculativus     := fun sp =>
    match sp with
    | .intellectusPrincipiorum => some .perSeNotumQuoadSeEtQuoadNos
    | .scientia                => some .perAliudUltimaInGenere
    | .sapientia               => some .perAliudUltimaSimpliciter
    | .ars                     => none
    | .prudentia               => none
  estPerSeNotum := fun h =>
    { quoadSe  := h = .habitusIntellectus
      quoadNos := h = .habitusIntellectus }
  estCognitaPerAliud       := fun h => h = .habitusScientiae ∨ h = .habitusSapientiae
  estVeritasUltimaInGenere := fun h => h = .habitusScientiae
  estVeritasUltimaOmnium   := fun h => h = .habitusSapientiae
  ordoOperationis          := fun h =>
    match h with
    | .habitusArtis     => some .factibileTransiens
    | .virtusPrudentiae => some .agibileImmanens
    | _                 => none
  requiritRectitudinemAppetitus := fun h => isVirtusSimpliciterHab h = true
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

  exInclinationeMoris := fun h => genusVirtutisOfHabitus h = some .moralis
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
  errorSocraticus    := fun _ => petrusViator = paulusViator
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
    ∃ s : RationalAgentState, u = .homo s ∧ agentHasIntellectual s sp = true
  habetAppetitumRectificatum := fun u =>
    ∃ s : RationalAgentState, u = .homo s ∧ s.graceAndHabits.acquiredJustice = true
  corruptioAestimationisFinis := fun u =>
    ∃ s : RationalAgentState, u = .homo s ∧ s.graceAndHabits.acquiredJustice = false

  disputatio     := defaultDisputatio
  disputatioEdge := fun art e => e ∈ (defaultDisputatio art).nexus

private theorem witness_disputatioVerified (stId : String) :
    disputatioVerified witnessState stId :=
  ⟨rfl, fun _ => Iff.rfl, fun _ hNot hIn => hNot hIn⟩

/-- `@non_trivial_witness`: `witnessUniverse` (`Ω₀`) and `witnessState` populate distinct rational agents
(`petrusViator ≠ paulusViator`), distinct accident exemplars (`albedoInhaerens ≠ habitusQualitasInhaerens`),
and distinct habit/power exemplars. -/
theorem witness_distinct_agents :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.habitusQualitasInhaerens ∧
    ExemplarHabitus.virtusPrudentiae ≠ ExemplarHabitus.habitusArtis ∧
    witnessUniverse = Ω₀ :=
  ⟨omega0_non_trivial_agents, by decide, by decide, by decide, rfl⟩

/-- External Spine Contract: proves `witnessState` satisfies the full restrictive `RespondeoBody` across all 25 articles. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_II_Q54_Q58_DeHabitibusEtVirtutibus.RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, defaultIP_all_hold⟩
  · -- RespondeoQ54 (q54.a1 .. q54.a4)
    refine ⟨?_, ?_, ?_, ?_⟩
    · -- q54.a1
      refine ⟨?_, ?_, ?_, ?_, witness_disputatioVerified _⟩
      · intro h; cases h <;> exact ⟨rfl, trivial, rfl⟩
      · exact ⟨.potIntellectusSpeculativus, .habitusScientiae, .habitusSapientiae,
          formalRatioOfHabitus .habitusScientiae, formalRatioOfHabitus .habitusSapientiae,
          by decide, by decide, rfl, rfl, rfl, rfl, rfl, by decide⟩
      · rintro p ⟨h₁, h₂, hNe, rfl, hEq⟩
        dsimp [witnessState] at hEq
        cases h₁ <;> cases h₂ <;> first | exact False.elim (hNe rfl) | (cases hEq; try rfl)
      · intro h₁ h₂ p r₁ r₂ _ _ _ _ hr₁ hr₂ hNe hSpec
        subst hr₁; subst hr₂
        exact hNe hSpec.1
    · -- q54.a2
      refine ⟨rfl, rfl, rfl, ?_, ?_, witness_disputatioVerified _⟩
      · intro h₁ h₂ r₁ r₂ _ _ hr₁ hr₂ hDisj hSpec
        subst hr₁; subst hr₂
        rcases hSpec with ⟨hRatEq, rfl⟩
        rcases hDisj with hNe | hNe | hNe
        · exact hNe hRatEq
        · exact hNe rfl
        · exact hNe rfl
      · exact ⟨.habitusScientiae, .habitusSapientiae, .corpusNaturaleLapideum,
          formalRatioOfHabitus .habitusScientiae, formalRatioOfHabitus .habitusSapientiae,
          rfl, rfl, Or.inl ⟨Or.inl rfl, rfl⟩, Or.inl ⟨Or.inr rfl, rfl⟩,
          rfl, rfl, by decide, by decide⟩
    · -- q54.a3
      refine ⟨?_, ?_, ⟨.virtusIustitiaeAcquisita, .vitiumIniustitiae, rfl, rfl, by decide⟩,
        witness_disputatioVerified _⟩
      · intro h; cases h <;> decide
      · intro h₁ h₂ hB₁ hM₂ ⟨_, hEq⟩
        subst hEq; rw [hB₁] at hM₂; cases hM₂
    · -- q54.a4
      refine ⟨?_, ?_, witness_disputatioVerified _⟩
      · intro h hOp
        cases h <;> try cases hOp
        all_goals exact ⟨by decide, omega0_non_trivial_agents⟩
      · exact ⟨.habitusScientiae, .corpusNaturaleLapideum, .animalIrrationaleBrutum,
          formalRatioOfHabitus .habitusScientiae, rfl, by decide,
          Or.inl ⟨Or.inl rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩, rfl,
          omega0_non_trivial_agents, ⟨rfl, rfl⟩⟩
  · -- RespondeoQ55 (q55.a1 .. q55.a4)
    refine ⟨?_, ?_, ?_, ?_⟩
    · -- q55.a1
      refine ⟨?_, ?_, ⟨.potIntellectusPracticus, rfl, rfl, rfl⟩,
        ⟨.potNaturalisAdUnum, rfl⟩, ?_, witness_disputatioVerified _⟩
      · intro x hSimp
        cases x with
        | habitus v =>
            refine ⟨v, powerOfHabitus v, rfl, rfl, ?_, ?_, rfl, ?_⟩
            · cases v <;> simp [isVirtusSimpliciterHab] at hSimp <;> rfl
            · cases v <;> simp [isVirtusSimpliciterHab] at hSimp <;> decide
            · cases v <;> simp [isVirtusSimpliciterHab] at hSimp <;> decide
        | potentia _ => exact False.elim (omega0_non_trivial_agents hSimp)
        | actus _    => exact False.elim (omega0_non_trivial_agents hSimp)
      · intro x hSec hSimp
        cases x with
        | habitus _  => exact omega0_non_trivial_agents hSec
        | potentia _ => exact omega0_non_trivial_agents hSimp
        | actus _    => exact omega0_non_trivial_agents hSimp
      · intro p hDet
        refine ⟨?_, ?_⟩
        · cases p <;> simp [isDeterminataAdUnumPot] at hDet <;> decide
        · rintro ⟨v, rfl, hSimp⟩
          cases v <;> simp [isVirtusSimpliciterHab] at hSimp <;>
            simp [powerOfHabitus, isDeterminataAdUnumPot] at hDet
    · -- q55.a2
      refine ⟨?_, ⟨.sanitasEntitativa, rfl, by decide, rfl⟩, ?_, witness_disputatioVerified _⟩
      · intro v hSimp
        cases v <;> simp [isVirtusSimpliciterHab] at hSimp <;> decide
      · intro h hEnt
        cases h <;> try cases hEnt
        exact ⟨by decide, ⟨.homo petrusViator, ⟨rfl, rfl⟩, rfl⟩, fun _ => rfl⟩
    · -- q55.a3
      refine ⟨?_, ?_, witness_disputatioVerified _⟩
      · intro v hSimp
        cases v <;> simp [isVirtusSimpliciterHab] at hSimp <;> decide
      · intro h hMal
        cases h <;> try cases hMal
        exact ⟨rfl, by decide⟩
    · -- q55.a4
      refine ⟨⟨.virtusIustitiaeInfusa, .virtusIustitiaeAcquisita, rfl, rfl⟩,
        ?_, ?_, witness_disputatioVerified _⟩
      · intro v hInf
        cases v <;> try cases hInf
        all_goals exact ⟨rfl, rfl, rfl, rfl, rfl⟩
      · intro v hAcq
        cases v <;> try cases hAcq
        all_goals exact ⟨by decide, ⟨rfl, rfl⟩, rfl, rfl, rfl, omega0_non_trivial_agents⟩
  · -- RespondeoQ56 (q56.a1 .. q56.a6)
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- q56.a1
      refine ⟨⟨.potEssentiaAnimae, rfl⟩, ?_, witness_disputatioVerified _⟩
      intro v hSimp
      refine ⟨⟨powerOfHabitus v, ?_, rfl, ⟨rfl, ?_⟩, rfl, rfl, ?_⟩, ?_⟩
      · cases v <;> simp [isVirtusSimpliciterHab] at hSimp <;> decide
      · cases v <;> simp [isVirtusSimpliciterHab] at hSimp <;> decide
      · cases v <;> simp [isVirtusSimpliciterHab] at hSimp <;> decide
      · intro e he
        exact ⟨fun hC => hC.2.2 he, hSimp⟩
    · -- q56.a2
      refine ⟨fun _ _ _ hNe hEq => hNe hEq,
        ⟨.virtusIustitiaeAcquisita, .potVoluntas, .potIrascibilisHumana,
          by decide, rfl, rfl, ⟨rfl, rfl⟩, rfl⟩,
        witness_disputatioVerified _⟩
    · -- q56.a3
      refine ⟨⟨.potIntellectusSpeculativus, .habitusScientiae,
          rfl, rfl, ⟨by decide, by decide⟩, by decide, Or.inr (Or.inl rfl), by decide⟩,
        ⟨.potIntellectusPracticus, .virtusPrudentiae,
          rfl, rfl, rfl, ⟨by decide, by decide⟩, rfl, rfl⟩,
        witness_disputatioVerified _⟩
    · -- q56.a4
      refine ⟨⟨.potIrascibilisBrutiSecundumSe, Or.inl rfl, rfl, by decide⟩,
        ?_,
        ⟨.potIrascibilisHumana, .potConcupiscibilisHumana, .virtusFortitudinis, .virtusTemperantiae,
          rfl, Or.inl rfl, Or.inl rfl, rfl, rfl, rfl, rfl,
          rfl, Or.inr (Or.inl rfl), Or.inr (Or.inl rfl), rfl, rfl, rfl, rfl⟩,
        witness_disputatioVerified _⟩
      intro p hp
      refine ⟨?_, ?_⟩
      · rintro ⟨rfl, _⟩ ⟨v, hIn, hSimp⟩
        cases v <;> simp [powerOfHabitus] at hIn <;>
          simp [isVirtusSimpliciterHab] at hSimp
      · rintro ⟨hPart, _⟩
        cases p <;> simp [speciesOfPotentia] at hp hPart
        · exact ⟨.virtusFortitudinis, rfl, rfl, rfl⟩
        · exact ⟨.virtusTemperantiae, rfl, rfl, rfl⟩
    · -- q56.a5
      refine ⟨?_,
        ⟨.potSensitivaInterior, .potSensitivaExterior, .dispositioCogitativae,
          rfl, rfl, Or.inr (Or.inr rfl), rfl, rfl, rfl⟩,
        witness_disputatioVerified _⟩
      intro p v hp hIn hSimp
      subst hIn
      cases v <;> simp [isVirtusSimpliciterHab] at hSimp <;>
        simp [powerOfHabitus, speciesOfPotentia] at hp
    · -- q56.a6
      exact ⟨⟨.potVoluntas, .virtusIustitiaeAcquisita, .virtusCaritatis, .homo paulusViator, .deusActusPurus,
        rfl, rfl, rfl, rfl, rfl, rfl, rfl, Or.inl ⟨Or.inl rfl, rfl⟩,
        rfl, rfl, rfl, rfl, rfl, Or.inr ⟨rfl, rfl⟩⟩,
        witness_disputatioVerified _⟩
  · -- RespondeoQ57 (q57.a1 .. q57.a6)
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- q57.a1
      refine ⟨?_, witness_disputatioVerified _⟩
      intro v sp hSp hSpec
      cases v <;> simp [speciesIntellectOfHabitus] at hSp
      all_goals
        subst hSp
        rcases hSpec with h | h | h <;> try cases h
        try exact ⟨⟨by decide, by decide⟩, by decide, by decide, by decide⟩
    · -- q57.a2
      refine ⟨rfl, rfl, rfl, rfl, rfl, ?_,
        ⟨.habitusIntellectus, .habitusScientiae, .habitusSapientiae,
          by decide, by decide, by decide, rfl, rfl, rfl⟩,
        witness_disputatioVerified _⟩
      intro v hSpec
      rcases hSpec with h | h | h <;> cases v <;> try cases h
      all_goals decide
    · -- q57.a3
      refine ⟨⟨.habitusArtis, rfl⟩, ?_, witness_disputatioVerified _⟩
      intro vA hArs
      cases vA <;> try cases hArs
      exact ⟨rfl, ⟨by decide, by decide⟩, by decide, by decide, Or.inr (Or.inr (Or.inr rfl)), by decide⟩
    · -- q57.a4
      refine ⟨⟨.virtusPrudentiae, .habitusArtis, rfl, rfl⟩, ?_, witness_disputatioVerified _⟩
      intro vP vA hP hA
      cases vP <;> try cases hP
      cases vA <;> try cases hA
      exact ⟨rfl, rfl, rfl, by decide, rfl, rfl, by decide, by decide⟩
    · -- q57.a5
      refine ⟨⟨.homo petrusViator, rfl, rfl, ⟨petrusViator, rfl, rfl⟩⟩, ?_, witness_disputatioVerified _⟩
      intro a ha _
      have hImp : witnessState.beneVivere a →
          witnessState.estElectioRecta a ∧ witnessState.habetVirtutemIntellectualem a .prudentia := by
        rintro ⟨s, rfl, hJ⟩
        refine ⟨⟨s, rfl, hJ⟩, ⟨s, rfl, ?_⟩⟩
        simp [agentHasIntellectual, hJ]
      exact ⟨hImp, id, hImp⟩
    · -- q57.a6
      exact ⟨⟨.virtusPrudentiae, .virtusEubuliae, .virtusSynesis, .virtusGnomes,
        by decide, by decide, by decide, by decide, by decide, by decide,
        rfl, Or.inl ⟨rfl, rfl⟩,
        rfl, Or.inr (Or.inl ⟨rfl, rfl⟩), by decide,
        rfl, Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)), by decide,
        rfl, Or.inr (Or.inr (Or.inr ⟨rfl, rfl⟩)), by decide⟩,
        witness_disputatioVerified _⟩
  · -- RespondeoQ58 (q58.a1 .. q58.a5)
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · -- q58.a1
      refine ⟨?_,
        ⟨.habitusScientiae, .potIntellectusSpeculativus, rfl, rfl, Or.inl rfl⟩,
        witness_disputatioVerified _⟩
      intro v hMor
      cases v <;> try cases hMor
      all_goals exact ⟨rfl, powerOfHabitus _, rfl, by decide⟩
    · -- q58.a2
      refine ⟨?_, ?_, witness_disputatioVerified _⟩
      · intro p hp hPart
        cases p <;> simp [speciesOfPotentia] at hp hPart <;> decide
      · intro vM vI pM pI hM hI hInM hInI
        subst hInM; subst hInI
        cases vM <;> try cases hM
        all_goals
          cases vI <;> try cases hI
          all_goals exact ⟨rfl, rfl, by decide, by decide, by decide, omega0_non_trivial_agents⟩
    · -- q58.a3
      refine ⟨?_, ?_, witness_disputatioVerified _⟩
      · intro v hAcq
        cases v <;> try cases hAcq
        all_goals decide
      · intro v hTh
        cases v <;> try cases hTh
        exact ⟨rfl, by decide, by decide⟩
    · -- q58.a4
      refine ⟨?_, ?_, ?_, witness_disputatioVerified _⟩
      · intro a _
        exact ⟨fun h => ⟨h, h⟩, fun h => h.1⟩
      · rintro a _ ⟨s, rfl, hJ⟩
        refine ⟨⟨s, rfl, hJ⟩, ⟨s, rfl, hJ⟩, ⟨s, rfl, hJ⟩, ⟨s, rfl, ?_⟩, ⟨s, rfl, ?_⟩⟩ <;>
          simp [agentHasIntellectual, hJ]
      · refine ⟨.homo viatorMoralisSimplex, rfl, ⟨viatorMoralisSimplex, rfl, rfl⟩, ?_, ?_, ?_⟩
        · rintro ⟨s, hs, hSp⟩; cases hs; cases hSp
        · rintro ⟨s, hs, hSp⟩; cases hs; cases hSp
        · rintro ⟨s, hs, hSp⟩; cases hs; cases hSp
    · -- q58.a5
      refine ⟨?_, ?_, ?_, ?_, ?_, witness_disputatioVerified _⟩
      · refine ⟨.homo viatorSapiensTantum, rfl, ?_, ⟨viatorSapiensTantum, rfl, rfl⟩⟩
        rintro ⟨s, hs, hJ⟩; cases hs; cases hJ
      · refine ⟨.homo viatorSciensTantum, rfl, ?_, ⟨viatorSciensTantum, rfl, rfl⟩⟩
        rintro ⟨s, hs, hJ⟩; cases hs; cases hJ
      · refine ⟨.homo paulusViator, rfl, ?_, ⟨paulusViator, rfl, rfl⟩⟩
        rintro ⟨s, hs, hJ⟩; cases hs; cases hJ
      · refine ⟨.homo viatorArtifexTantum, rfl, ?_, ⟨viatorArtifexTantum, rfl, rfl⟩⟩
        rintro ⟨s, hs, hJ⟩; cases hs; cases hJ
      · rintro a _ ⟨s, rfl, hPrud⟩
        have hJ : s.graceAndHabits.acquiredJustice = true := by
          dsimp [agentHasIntellectual] at hPrud
          cases h : s.graceAndHabits.acquiredJustice <;> simp [h] at hPrud
          rfl
        refine ⟨⟨s, rfl, hJ⟩, ?_, ⟨s, rfl, hJ⟩⟩
        rintro ⟨s', hs', hNotJ⟩
        cases hs'
        rw [hJ] at hNotJ
        cases hNotJ

/-- End-to-end physics-invariance instantiation certifying consistency of `witnessState` with `ModernDetachedCosmology`. -/
theorem witness_instantiates_physics_invariance :
    thesis_I_II_q54_a1 witnessState ∧
    thesis_I_II_q58_a5 witnessState ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q54_Q58_DeHabitibusEtVirtutibus.ip_phys_0541_elemental_bodily_disposition_analogy
      ModernDetachedCosmology detachedPhysIP :=
  respondeo_independent_of_phys_cosmology witnessState witness_satisfies_body

end FormalSumma.Models.I_II_Q54_Q58_DeHabitibusEtVirtutibusModel
