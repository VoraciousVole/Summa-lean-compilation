import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q06_Q10_DeActibusHumanis

/-!
@provenance st_id="I-II.q6.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Simpliciter", "SecundumQuid", "Circumstantia", "PerSe", "CorpusCaeleste", "Contingens", "Motus"]
@english_summary "Independent semantic mutant suite for Wave-4 Tier-1 deepened I_II_Q06_Q10_DeActibusHumanis (ST I-II, qq. 6-10) with zero *Model import. Dual-proves refutation under RespondeoBody and counterfeit satisfiability over rich Ω₀-grounded semantic counter-states across 8 distinct objection and historical counter-position mutants."
-/

namespace FormalSumma.Mutants.I_II_Q06_Q10_DeActibusHumanisMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q06_Q10_DeActibusHumanis
open FormalSumma.Adjudicated.I_II_Q06_Q10_DeActibusHumanis

/-! ### Self-Contained `Ω₀`-Grounded Semantic Baseline (Zero `*Model` Import) -/

private inductive LocalActus where
  | elicitusDeliberatus
  | imperatusExterior
  | exMetuActus
  | concupiscentiaSineRatione
  | ignorantiaConcomitansActus
  deriving DecidableEq, Repr

private inductive LocalObiectum where
  | bonumCompletum
  | bonumParticulare
  deriving DecidableEq, Repr

private def localMappaOrd (art : ArticulusQ06Q10) (r o : Nat) : Option ModusResponsionis :=
  if estArticulusBijectivus art && decide (r = o) then some .refutedPremise else none

/-- Private `Ω₀`-grounded baseline state over `EntitasUniversi`, `RationalAgentState`, `omega0Ontologia`, and `omega0OrdoModalis`. -/
private def baseState : I_II_Q06_Q10_DeActibusHumanisState where
  Entitas                     := EntitasUniversi
  Agens                       := RationalAgentState
  Voluntas                    := RationalAgentState
  Actus                       := LocalActus
  Obiectum                    := LocalObiectum
  CircumstantiaInst           := CircumstantiaSpecies
  ontologia                   := omega0Ontologia
  ordoModalis                 := omega0OrdoModalis
  ip                          := defaultIP
  voluntariumQual             := {
    simpliciter := fun a =>
      a = .elicitusDeliberatus ∨ a = .imperatusExterior ∨ a = .exMetuActus
    secundumQuid := fun _ _ => False
  }
  involuntariumQual           := {
    simpliciter := fun _ => False
    secundumQuid := fun r a => r = .abstracteSineCircumstantia ∧ a = .exMetuActus
  }
  distinctioMotionisVoluntatis := {
    idemRe := fun x y => x = y
    differensRatione := fun x y => x ≠ y
  }
  agensEntitas                           := fun ag => .homo ag
  statusViae                             := fun ag => ag.statusViae
  voluntasAgentis                        := id
  intellectusAgentis                     := fun _ => .habitusQualitasInhaerens
  appetitusSensitivusAgentis             := fun _ => .albedoInhaerens
  agensActus                             := fun _ => .homo petrusViator
  genusActus                             := fun a =>
    if a == .concupiscentiaSineRatione then .actusHominis else .actusHumanus
  principiumIntrinsecum                  := fun _ => true
  cognitioFinis                          := fun _ => .perfectaRatioFinis
  habetActumInteriorem                   := fun _ => true
  estOmissioAbsqueActu                   := fun _ => false
  potestAgere                            := fun _ => true
  debetAgere                             := fun _ => true
  modusVoluntariiCausalitas              := fun _ => some .perSe
  modusIgnorantiae                       := fun a =>
    if a == .ignorantiaConcomitansActus then some .concomitans else none
  ligatTotaliterRationem                 := fun a => a == .concupiscentiaSineRatione
  circumstantiaEntitas                   := fun _ => .albedoInhaerens
  speciesCircumstantiae                  := id
  attingitActumExtraSubstantiam          := fun _ _ => true
  pertinetAdBeatitudinemBonitatemMeritum := fun _ => (true, true, true)
  datSpeciemMoralemExFine                := fun s => s == .cur
  estObiectumMateriaActus                := fun s => s == .circaQuid
  movensObiecti                          := fun o =>
    match o with
    | .bonumCompletum   => .angelusMichael
    | .bonumParticulare => .habitusQualitasInhaerens
  naturaBoniObiecti                      := fun o =>
    match o with
    | .bonumCompletum   => .bonumUniversaleExOmniParte
    | .bonumParticulare => .bonumParticulareDeficiens
  ordinaturMediumAdFinem                 := fun m f =>
    (m == .bonumParticulare) && (f == .bonumCompletum)
  obiectumPotentiaeVoluntatis            := fun _ _ => true
  inclinatioNaturalisAdBonumInCommuni    := fun _ o => o == .bonumCompletum
  movetVoluntasPotentiamExercitio        := fun _ _ => true
  incipitVelleExPotentia                 := fun _ => true
  principiumExteriusExercitii            := fun _ => .deusActusPurus
  conservatNaturamVoluntatis             := fun e _ => e == .deusActusPurus
  directRespQ6A8                         := canonicalDirectRespQ6A8
  adReplyQ6A8                            := fun r => nomatch r
  mappaDisputatioQ8A1                    := canonicalMappaQ8A1
  mappaDisputatioQ8A3                    := canonicalMappaQ8A3
  mappaDisputatioOrdinaria               := localMappaOrd
  actusVoluntatisElicitus                := fun w a => w = petrusViator ∧ a = .elicitusDeliberatus
  actusVoluntatisImperatus               := fun w a => w = petrusViator ∧ a = .imperatusExterior
  patiturViolentiam                      := fun _ a => a = .imperatusExterior
  exViolentia                            := fun _ => False
  exMetu                                 := fun a => a = .exMetuActus
  exConcupiscentia                       := fun a => a = .concupiscentiaSineRatione
  habetUsumRationis                      := fun a => a ≠ .concupiscentiaSineRatione
  augetVoluntarium                       := fun _ => False
  nonVoluntarium                         := fun a => a = .ignorantiaConcomitansActus
  voluntariaIgnorantia                   := fun _ => False
  causaActusNonAliterFacturi             := fun _ => False
  vultObiectum                           := fun a o => a = .elicitusDeliberatus ∧ o = .bonumCompletum
  apprehenditurSubRationeBoni            := fun _ => True
  bonumVerum                             := fun _ => True
  bonumApparens                          := fun _ => False
  subRationeMaliPerSe                    := fun _ _ => False
  vultFinemPropterQuem                   := fun o => o = .bonumCompletum
  vultMediumUtAdFinem                    := fun o => o = .bonumParticulare
  actusPropriusVoluntatisCircaFinem      := fun _ o => o = .bonumCompletum
  electioCircaMedia                      := fun _ o => o = .bonumParticulare
  tenditAdActu                           := fun a _ => a = .elicitusDeliberatus
  potentiaImmaterialis                   := fun _ => True
  ensCorporeum                           := fun e => e = .corpusNaturaleLapideum
  corpusCaeleste                         := fun e => e = .corpusNaturaleLapideum
  movetDirecte                           := fun _ _ => False
  movetSecundumModum                     := fun e _ m =>
    m = .quoadSpecificationem ∧ (e = .angelusMichael ∨ e = .habitusQualitasInhaerens)
  movetPerModumCausalitatis              := fun _ _ cm => cm = .perAccidens
  necessitatVoluntatem                   := fun _ _ => False
  movetPerAccidensViaCorpusEtSensum      := fun e _ => e = .corpusNaturaleLapideum
  movetSeipsamRespectu                   := fun _ f m =>
    f = .bonumCompletum ∧ m = .bonumParticulare
  movetInteriusVoluntatemExercitio       := fun e _ => e = .deusActusPurus
  actualiterConsideratur                 := fun ag o =>
    ag = christusComprehensorHumanitas ∧ o = .bonumCompletum
  movetEfficaciterContingenter           := fun e w a =>
    e = .deusActusPurus ∧ w = petrusViator ∧ a = .elicitusDeliberatus
  q9a5_celestial_body_only_per_accidens_via_body_and_sense :=
    omega0Ontologia.materiaPrima (.homo petrusViator)

/-! ### Mutant 1: `OBJ_Q6_A4_ViolentiaInActuElicito` -/

/-- Objection counter-position (`ST I-II, q. 6, a. 4`, obj. 1–3): violence is modally possible upon an elicited act of the will. -/
def OBJ_Q6_A4_ViolentiaInActuElicito (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  ∃ w a, M.actusVoluntatisElicitus w a ∧ M.ordoModalis.possibile (M.patiturViolentiam w a)

theorem OBJ_Q6_A4_ViolentiaInActuElicito_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q6_A4_ViolentiaInActuElicito M := by
  intro M hB hMut
  exact (thm_I_II_q6_a4 M hB).2.2.1 hMut

theorem OBJ_Q6_A4_ViolentiaInActuElicito_counterfeit_sat :
    ∃ M_counter, OBJ_Q6_A4_ViolentiaInActuElicito M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q06_Q10_DeActibusHumanisState :=
    { baseState with patiturViolentiam := fun _ _ => True }
  have hSat : OBJ_Q6_A4_ViolentiaInActuElicito M_counter :=
    ⟨petrusViator, .elicitusDeliberatus, ⟨rfl, rfl⟩, trivial⟩
  exact ⟨M_counter, hSat, fun hB => OBJ_Q6_A4_ViolentiaInActuElicito_refuted M_counter hB hSat⟩

/-! ### Mutant 2: `OBJ_Q6_A6_MetusInvoluntariumSimpliciter` -/

/-- Objection counter-position (`ST I-II, q. 6, a. 6`, obj. 1–3): acts done from fear are violent or involuntary *simpliciter*. -/
def OBJ_Q6_A6_MetusInvoluntariumSimpliciter (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  ∃ a, M.exMetu a ∧ (M.exViolentia a ∨ M.involuntariumQual.simpliciter a)

theorem OBJ_Q6_A6_MetusInvoluntariumSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q6_A6_MetusInvoluntariumSimpliciter M := by
  intro M hB hMut
  exact (thm_I_II_q6_a6 M hB).2.2.1 hMut

theorem OBJ_Q6_A6_MetusInvoluntariumSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_Q6_A6_MetusInvoluntariumSimpliciter M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q06_Q10_DeActibusHumanisState :=
    { baseState with
      involuntariumQual := {
        simpliciter := fun a => a = .exMetuActus
        secundumQuid := fun _ _ => False
      } }
  have hSat : OBJ_Q6_A6_MetusInvoluntariumSimpliciter M_counter :=
    ⟨.exMetuActus, rfl, Or.inr rfl⟩
  exact ⟨M_counter, hSat, fun hB => OBJ_Q6_A6_MetusInvoluntariumSimpliciter_refuted M_counter hB hSat⟩

/-! ### Mutant 3: `OBJ_Q6_A7_ConcupiscentiaSineRationeActusHumanus` -/

/-- Counter-position (`ST I-II, q. 6, a. 7`, ad 3): concupiscence wholly removing the use of reason still yields an `actusHumanus`. -/
def OBJ_Q6_A7_ConcupiscentiaSineRationeActusHumanus (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  ∃ a, M.exConcupiscentia a ∧ ¬ M.habetUsumRationis a ∧ M.genusActus a = .actusHumanus

theorem OBJ_Q6_A7_ConcupiscentiaSineRationeActusHumanus_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q6_A7_ConcupiscentiaSineRationeActusHumanus M := by
  intro M hB hMut
  exact (thm_I_II_q6_a7 M hB).2.2.2.2.1 hMut

theorem OBJ_Q6_A7_ConcupiscentiaSineRationeActusHumanus_counterfeit_sat :
    ∃ M_counter, OBJ_Q6_A7_ConcupiscentiaSineRationeActusHumanus M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q06_Q10_DeActibusHumanisState :=
    { baseState with genusActus := fun _ => .actusHumanus }
  have hSat : OBJ_Q6_A7_ConcupiscentiaSineRationeActusHumanus M_counter :=
    ⟨.concupiscentiaSineRatione, rfl, fun h => h rfl, rfl⟩
  exact ⟨M_counter, hSat,
    fun hB => OBJ_Q6_A7_ConcupiscentiaSineRationeActusHumanus_refuted M_counter hB hSat⟩

/-! ### Mutant 4: `OBJ_Q6_A8_IgnorantiaConcomitansInvoluntarium` -/

/-- Counter-position (`ST I-II, q. 6, a. 8`): collapsing concomitant ignorance (`nonVoluntarium`) into `involuntariumQual.simpliciter`. -/
def OBJ_Q6_A8_IgnorantiaConcomitansInvoluntarium (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  ∃ a, M.modusIgnorantiae a = some .concomitans ∧ M.involuntariumQual.simpliciter a

theorem OBJ_Q6_A8_IgnorantiaConcomitansInvoluntarium_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q6_A8_IgnorantiaConcomitansInvoluntarium M := by
  intro M hB hMut
  exact (thm_I_II_q6_a8 M hB).2.2.2.1 hMut

theorem OBJ_Q6_A8_IgnorantiaConcomitansInvoluntarium_counterfeit_sat :
    ∃ M_counter, OBJ_Q6_A8_IgnorantiaConcomitansInvoluntarium M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q06_Q10_DeActibusHumanisState :=
    { baseState with
      involuntariumQual := {
        simpliciter := fun a => a = .ignorantiaConcomitansActus
        secundumQuid := fun _ _ => False
      } }
  have hSat : OBJ_Q6_A8_IgnorantiaConcomitansInvoluntarium M_counter :=
    ⟨.ignorantiaConcomitansActus, rfl, rfl⟩
  exact ⟨M_counter, hSat,
    fun hB => OBJ_Q6_A8_IgnorantiaConcomitansInvoluntarium_refuted M_counter hB hSat⟩

/-! ### Mutant 5: `MUT_Q8_A1_MalumPerSeVolitum` -/

/-- Historical counter-position (`ST I-II, q. 8, a. 1`, obj. 1–3): the will can tend to an object *sub ratione mali per se*. -/
def MUT_Q8_A1_MalumPerSeVolitum (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  ∃ a o, M.vultObiectum a o ∧ M.subRationeMaliPerSe a o

theorem MUT_Q8_A1_MalumPerSeVolitum_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q8_A1_MalumPerSeVolitum M := by
  intro M hB hMut
  exact (thm_I_II_q8_a1 M hB).2.2.1 hMut

theorem MUT_Q8_A1_MalumPerSeVolitum_counterfeit_sat :
    ∃ M_counter, MUT_Q8_A1_MalumPerSeVolitum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q06_Q10_DeActibusHumanisState :=
    { baseState with subRationeMaliPerSe := fun _ _ => True }
  have hSat : MUT_Q8_A1_MalumPerSeVolitum M_counter :=
    ⟨.elicitusDeliberatus, .bonumCompletum, ⟨rfl, rfl⟩, trivial⟩
  exact ⟨M_counter, hSat, fun hB => MUT_Q8_A1_MalumPerSeVolitum_refuted M_counter hB hSat⟩

/-! ### Mutant 6: `OBJ_Q8_A3_MediumSineFineVolitum` -/

/-- Counter-position (`ST I-II, q. 8, a. 3`): willing means *qua* means apart from willing any end. -/
def OBJ_Q8_A3_MediumSineFineVolitum (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  ∃ m, M.vultMediumUtAdFinem m ∧ ∀ f, ¬ M.vultFinemPropterQuem f

theorem OBJ_Q8_A3_MediumSineFineVolitum_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q8_A3_MediumSineFineVolitum M := by
  intro M hB hMut
  exact (thm_I_II_q8_a3 M hB).2.2.2.1 hMut

theorem OBJ_Q8_A3_MediumSineFineVolitum_counterfeit_sat :
    ∃ M_counter, OBJ_Q8_A3_MediumSineFineVolitum M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q06_Q10_DeActibusHumanisState :=
    { baseState with vultFinemPropterQuem := fun _ => False }
  have hSat : OBJ_Q8_A3_MediumSineFineVolitum M_counter :=
    ⟨.bonumParticulare, rfl, fun _ => id⟩
  exact ⟨M_counter, hSat, fun hB => OBJ_Q8_A3_MediumSineFineVolitum_refuted M_counter hB hSat⟩

/-! ### Mutant 7: `MUT_Q9_A5_AstrologicalCelestialDeterminism` -/

/-- Historical astrological determinism (`ST I-II, q. 9, a. 5`): corporeal heavenly bodies move directly or necessitate the immaterial human will. -/
def MUT_Q9_A5_AstrologicalCelestialDeterminism (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  ∃ c w, M.corpusCaeleste c ∧ M.potentiaImmaterialis w ∧
    (M.movetDirecte c w ∨ M.necessitatVoluntatem c w)

theorem MUT_Q9_A5_AstrologicalCelestialDeterminism_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q9_A5_AstrologicalCelestialDeterminism M := by
  intro M hB hMut
  exact (thm_I_II_q9_a5 M hB).2.1 hMut

theorem MUT_Q9_A5_AstrologicalCelestialDeterminism_counterfeit_sat :
    ∃ M_counter, MUT_Q9_A5_AstrologicalCelestialDeterminism M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q06_Q10_DeActibusHumanisState :=
    { baseState with necessitatVoluntatem := fun e _ => e = .corpusNaturaleLapideum }
  have hSat : MUT_Q9_A5_AstrologicalCelestialDeterminism M_counter :=
    ⟨.corpusNaturaleLapideum, petrusViator, rfl, trivial, Or.inr rfl⟩
  exact ⟨M_counter, hSat,
    fun hB => MUT_Q9_A5_AstrologicalCelestialDeterminism_refuted M_counter hB hSat⟩

/-! ### Mutant 8: `MUT_Q10_A2_ParticularGoodNecessariumAbsolute` -/

/-- Metaphysical determinism (`ST I-II, q. 10, a. 2`): particular deficient goods impose `necessariumAbsolute` *in statu viae*. -/
def MUT_Q10_A2_ParticularGoodNecessariumAbsolute (M : I_II_Q06_Q10_DeActibusHumanisState) : Prop :=
  ∃ ag o, M.statusViae ag = .inVia ∧
    M.naturaBoniObiecti o = .bonumParticulareDeficiens ∧
    M.ordoModalis.necessariumAbsolute
      (M.movetSecundumModum (M.movensObiecti o) (M.voluntasAgentis ag) .quoadSpecificationem)

theorem MUT_Q10_A2_ParticularGoodNecessariumAbsolute_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q10_A2_ParticularGoodNecessariumAbsolute M := by
  intro M hB hMut
  exact (thm_I_II_q10_a2 M hB).2.2.2.1 hMut

private def collapsedDeterministicModality : OrdoModalis where
  necessariumAbsolute       := fun p => p
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

theorem MUT_Q10_A2_ParticularGoodNecessariumAbsolute_counterfeit_sat :
    ∃ M_counter, MUT_Q10_A2_ParticularGoodNecessariumAbsolute M_counter ∧ ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q06_Q10_DeActibusHumanisState :=
    { baseState with ordoModalis := collapsedDeterministicModality }
  have hSat : MUT_Q10_A2_ParticularGoodNecessariumAbsolute M_counter :=
    ⟨petrusViator, .bonumParticulare, rfl, rfl, ⟨rfl, Or.inr rfl⟩⟩
  exact ⟨M_counter, hSat,
    fun hB => MUT_Q10_A2_ParticularGoodNecessariumAbsolute_refuted M_counter hB hSat⟩

end FormalSumma.Mutants.I_II_Q06_Q10_DeActibusHumanisMutants
