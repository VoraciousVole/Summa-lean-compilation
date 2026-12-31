import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q83_Q86_DeIustitia

/-!
@provenance st_id="II-II.q83.a2" locus="obiectio" authorship=OBJECTION_OR_COUNTERPOSITION register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Providentia", "Beatitudo", "Sacrificium", "Oblatio", "Iustitia", "MediumRei"]
@english_summary "Adversarial mutant suite for ST II-II qq. 83-86 verifying doctrinal refutation and counterfeit satisfiability for five historical counter-positions and objections without importing II_II_Q83_Q86_DeIustitiaModel."
-/

namespace FormalSumma.Mutants.II_II_Q83_Q86_DeIustitiaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q83_Q86_DeIustitia
open FormalSumma.Adjudicated.II_II_Q83_Q86_DeIustitia

private def omega0Pos : Prop :=
  petrusViator.statusViae = .inVia ∧ petrusViator ≠ paulusViator

private def omega0Neg : Prop :=
  petrusViator = paulusViator

/-- Self-contained `Disputatio` resolution relation matching all 27 bijective articles of `II_II_Q83_Q86_DeIustitia` (no Model import). -/
private def counterfeitResolvit (aid : ArticulusId) (r o : Nat) (m : ModusResolutionis) : Prop :=
  r = o ∧
  if (aid = id_II_II_q83_a1 ∧ r = 2) ∨
     (aid = id_II_II_q83_a8 ∧ r = 1) ∨
     (aid = id_II_II_q84_a2 ∧ r = 3) ∨
     (aid = id_II_II_q86_a2 ∧ r = 2) ∨
     (aid = id_II_II_q86_a3 ∧ r = 3)
  then m = .distinguishedSecundumQuid
  else m = .refutedPremise

/-- Baseline counterfeit state grounded in `Ω₀` used to witness counterfactual mutant satisfiability. -/
def baselineCounterState : II_II_Q83_Q86_DeIustitiaState where
  ip := defaultIP
  ordoModalis := omega0OrdoModalis
  lexNaturalisCultus := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune       := Ω₀.agents.length > 1
    aCuraCommunitatis    := petrusViator ∈ Ω₀.agents
    promulgatio          := paulusViator ∈ Ω₀.agents
    praecipit            := fun g => g = .oblatioExNecessitatePraecepti
  }
  qualOratioAppetitus        := { simpliciter := fun _ => omega0Neg, secundumQuid := fun _ _ => omega0Neg }
  qualPetitioTemporalia      := { simpliciter := fun _ => omega0Neg, secundumQuid := fun _ _ => omega0Neg }
  qualOratioProInimicis      := { simpliciter := fun _ => omega0Neg, secundumQuid := fun _ _ => omega0Neg }
  qualOratioDiuturna         := { simpliciter := fun _ => omega0Neg, secundumQuid := fun _ _ => omega0Neg }
  qualLocusAdorationis       := { simpliciter := fun _ => omega0Neg, secundumQuid := fun _ _ => omega0Neg }
  distAdoratio               := { idemRe := fun _ _ => omega0Pos, differensRatione := fun m1 m2 => m1 ≠ m2 }
  locusAdorationisQuoadSe    := { quoadSe := omega0Pos, quoadNos := omega0Neg }
  oratioEstActusRationisPracticae          := omega0Pos
  oratioEstActusAppetitivaeSimpliciter     := omega0Neg
  oratioInterpretaDesideriumVoluntatis     := omega0Pos
  orareEstConveniens                       := omega0Pos
  oratioMutatDivinamProvidentiam           := omega0Neg
  oratioEstCausaSecundaDispositiva         := omega0Pos
  modusCausalitatisOrationis               := .perSe
  oratioEstActusReligionis                 := omega0Pos
  oratioProfiteturDeumAuctoremBonorum      := omega0Pos
  solusDeusOrandusUtPrincipalis            := omega0Pos
  sanctiOrandiUtIntercessores              := omega0Pos
  aliquidDeterminatePetendumInOratione     := omega0Pos
  oratioDeterminataSequensDesiderium       := omega0Pos
  temporaliaPetendaUtInstrumentaAdBeatitudinem := omega0Pos
  temporaliaPetendaUtFinisUltimus          := omega0Neg
  proAliisOrandumExCaritate                := omega0Pos
  proInimicisOrandumInCommuni              := omega0Pos
  proSingulisInimicisSemperSpecialiter     := omega0Neg
  septemPetitionesConvenientes             := fun _ => omega0Pos
  orarePropriumRationalisCreaturae         := fun _ => omega0Pos
  sanctiInPatriaOrentProNobis              := fun _ => omega0Pos
  oratioCommunisDebetEsseVocalis           := omega0Pos
  oratioPrivataVocalisPropterDevotionem    := omega0Pos
  oratioSemperExNecessitateVocalis         := omega0Neg
  attentioRequiriturPerSeAdOrationem       := omega0Pos
  intentioVirtualisSufficitInVia           := omega0Pos
  genusActusOrationisAttentae              := .actusHumanus
  oratioDiuturnaSimpliciterCumTaedio       := omega0Neg
  oratioDiuturnaSecundumDevotionemLicita   := omega0Pos
  oratioExCaritateEstMeritoria             := omega0Pos
  oratioEstEfficaxAdImpetrandum            := omega0Pos
  peccatoresMerenturDeCondigno             := omega0Neg
  peccatoresImpetrantExMisericordiaEtFide  := omega0Pos
  quattuorSpeciesOrationisConvenientes     := fun _ => omega0Pos
  adoratioEstActusLatriae                  := omega0Pos
  adoratioExprimitReverentiamDeo           := omega0Pos
  adoratioEstActusInteriorPrincipaliter    := omega0Pos
  adoratioImportatSignumCorporaleExterius  := omega0Pos
  adoratioRequiritLocusDeterminatumQuoadDeum := omega0Neg
  locusSacrusEstConveniensQuoadNos         := omega0Pos
  sacrificiumEstDeIureNaturaliInCommuni    := omega0Pos
  speciesIurisSacrificiiCommunis           := .iusNaturale
  determinatioRitusExLegePositivaVelDivina := .determinatio
  sacrificiumSoliDeoOfferendum             := omega0Pos
  sacrificiumExteriusEstActusSpecialisReligionis := omega0Pos
  sacrificiumInteriusAdOmnemVirtutemPertinet := omega0Pos
  omnesTenenturAdSacrificiumInterius       := omega0Pos
  omnesTenenturAdIdemSacrificiumExterius   := omega0Neg
  oblationesInCommuniDeNecessitatePraecepti := omega0Pos
  oblationesVoluntariaeSinePraeceptoSpeciali := omega0Pos
  oblationesDebenturSacerdotibusUtMinistris := omega0Pos
  oblationesPossuntDispensariPauperibusSecundumQuid := omega0Pos
  oblatioExigitDominiumIustumMediumRei     := omega0Pos
  licetOfferreDeRebusIniusteAcquisitis     := omega0Neg
  mediumIustitiaeInOblatione               := .mediumRei
  primitiaeExLegeVeteriPerDeterminationem  := omega0Pos
  primitiaeInSpecieDeIureNaturaliImmutabili := omega0Neg
  sustentatioMinistrorumRemanetDeIureNaturali := omega0Pos
  numObiectiones := fun aid =>
    if aid = id_II_II_q83_a6 then 4
    else if aid = id_II_II_q83_a9 ∨ aid = id_II_II_q83_a11 then 5
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q83_a6 then 4
    else if aid = id_II_II_q83_a9 ∨ aid = id_II_II_q83_a11 then 5
    else if aid = id_II_II_q83_a14 then 4
    else 3
  resolvit := counterfeitResolvit
  resolvitSedContra := fun aid r sc m =>
    aid = id_II_II_q83_a14 ∧ r = 4 ∧ sc = 1 ∧ m = .qualifiedSedContra
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q83_a14

/-! ### Mutant 1: Prayer Alters Divine Providence (`II-II.q83.a2` Obj. 1-3) -/

/-- Objection asserting that prayer alters immutable divine Providence (`ST II-II, q. 83, a. 2`). -/
def OBJ_Prayer_Changes_Providence (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.oratioMutatDivinamProvidentiam

theorem OBJ_Prayer_Changes_Providence_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Prayer_Changes_Providence M := by
  intro M hB hMut
  exact (thm_II_II_q83_a2 M hB).2.2.2.2.1 hMut

theorem OBJ_Prayer_Changes_Providence_counterfeit_sat :
    ∃ M_counter, OBJ_Prayer_Changes_Providence M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baselineCounterState with oratioMutatDivinamProvidentiam := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q83_a2 _ hB).2.2.2.2.1 rfl

/-! ### Mutant 2: Temporal Goods Sought as Ultimate End (`II-II.q83.a6`) -/

/-- Counter-position asserting that temporal goods may be petitioned as an ultimate end (`ST II-II, q. 83, a. 6`). -/
def MUT_Temporal_Goods_Ultimate_End (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.temporaliaPetendaUtFinisUltimus

theorem MUT_Temporal_Goods_Ultimate_End_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Temporal_Goods_Ultimate_End M := by
  intro M hB hMut
  exact (thm_II_II_q83_a6 M hB).2.2.1 hMut

theorem MUT_Temporal_Goods_Ultimate_End_counterfeit_sat :
    ∃ M_counter, MUT_Temporal_Goods_Ultimate_End M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baselineCounterState with temporaliaPetendaUtFinisUltimus := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q83_a6 _ hB).2.2.1 rfl

/-! ### Mutant 3: Sinners Merit Condignly by Prayer (`II-II.q83.a16`) -/

/-- Pelagian-style counter-position claiming sinners lacking charity merit condignly (`ST II-II, q. 83, a. 16`). -/
def MUT_Sinners_Merit_De_Condigno (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.peccatoresMerenturDeCondigno

theorem MUT_Sinners_Merit_De_Condigno_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Sinners_Merit_De_Condigno M := by
  intro M hB hMut
  exact (thm_II_II_q83_a16 M hB).2.1 hMut

theorem MUT_Sinners_Merit_De_Condigno_counterfeit_sat :
    ∃ M_counter, MUT_Sinners_Merit_De_Condigno M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baselineCounterState with peccatoresMerenturDeCondigno := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q83_a16 _ hB).2.1 rfl

/-! ### Mutant 4: Uniform Exterior Sacrifice Obligatory on All (`II-II.q85.a4`) -/

/-- Objection claiming all human beings are bound to the same exterior sacrifice (`ST II-II, q. 85, a. 4`). -/
def OBJ_Uniform_Exterior_Sacrifice (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.omnesTenenturAdIdemSacrificiumExterius

theorem OBJ_Uniform_Exterior_Sacrifice_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Uniform_Exterior_Sacrifice M := by
  intro M hB hMut
  exact (thm_II_II_q85_a4 M hB).2.2.1 hMut

theorem OBJ_Uniform_Exterior_Sacrifice_counterfeit_sat :
    ∃ M_counter, OBJ_Uniform_Exterior_Sacrifice M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baselineCounterState with omnesTenenturAdIdemSacrificiumExterius := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q85_a4 _ hB).2.2.1 rfl

/-! ### Mutant 5: Lawful Oblations from Unjustly Acquired Goods (`II-II.q86.a3`) -/

/-- Objection claiming it is lawful to offer oblations from stolen or unjustly acquired goods (`ST II-II, q. 86, a. 3`). -/
def OBJ_Stolen_Goods_Lawful_Oblation (M : II_II_Q83_Q86_DeIustitiaState) : Prop :=
  M.licetOfferreDeRebusIniusteAcquisitis

theorem OBJ_Stolen_Goods_Lawful_Oblation_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Stolen_Goods_Lawful_Oblation M := by
  intro M hB hMut
  exact (thm_II_II_q86_a3 M hB).2.2.1 hMut

theorem OBJ_Stolen_Goods_Lawful_Oblation_counterfeit_sat :
    ∃ M_counter, OBJ_Stolen_Goods_Lawful_Oblation M_counter ∧ ¬ RespondeoBody M_counter := by
  refine ⟨{ baselineCounterState with licetOfferreDeRebusIniusteAcquisitis := petrusViator.statusViae = .inVia }, rfl, ?_⟩
  intro hB
  exact (thm_II_II_q86_a3 _ hB).2.2.1 rfl

end FormalSumma.Mutants.II_II_Q83_Q86_DeIustitiaMutants
