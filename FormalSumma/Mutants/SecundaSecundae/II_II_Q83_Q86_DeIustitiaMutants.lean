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

/-- Baseline counterfeit state grounded in `Ω₀` used to witness counterfactual mutant satisfiability. -/
def baselineCounterState : II_II_Q83_Q86_DeIustitiaState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens                := fun p => p
    possibile                 := fun p => p
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  lexNaturalisCultus := {
    estOrdinatioRationis := True
    adBonumCommune       := True
    aCuraCommunitatis    := True
    promulgatio          := True
    praecipit            := fun _ => True
  }
  qualOratioAppetitus        := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  qualPetitioTemporalia      := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  qualOratioProInimicis      := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  qualOratioDiuturna         := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  qualLocusAdorationis       := { simpliciter := fun _ => False, secundumQuid := fun _ _ => False }
  distAdoratio               := { idemRe := fun _ _ => True, differensRatione := fun m1 m2 => m1 ≠ m2 }
  locusAdorationisQuoadSe    := { quoadSe := True, quoadNos := False }
  oratioEstActusRationisPracticae          := True
  oratioEstActusAppetitivaeSimpliciter     := False
  oratioInterpretaDesideriumVoluntatis     := True
  orareEstConveniens                       := True
  oratioMutatDivinamProvidentiam           := False
  oratioEstCausaSecundaDispositiva         := True
  modusCausalitatisOrationis               := .perSe
  oratioEstActusReligionis                 := True
  oratioProfiteturDeumAuctoremBonorum      := True
  solusDeusOrandusUtPrincipalis            := True
  sanctiOrandiUtIntercessores              := True
  aliquidDeterminatePetendumInOratione     := True
  oratioDeterminataSequensDesiderium       := True
  temporaliaPetendaUtInstrumentaAdBeatitudinem := True
  temporaliaPetendaUtFinisUltimus          := False
  proAliisOrandumExCaritate                := True
  proInimicisOrandumInCommuni              := True
  proSingulisInimicisSemperSpecialiter     := False
  septemPetitionesConvenientes             := fun _ => True
  orarePropriumRationalisCreaturae         := fun _ => True
  sanctiInPatriaOrentProNobis              := fun _ => True
  oratioCommunisDebetEsseVocalis           := True
  oratioPrivataVocalisPropterDevotionem    := True
  oratioSemperExNecessitateVocalis         := False
  attentioRequiriturPerSeAdOrationem       := True
  intentioVirtualisSufficitInVia           := True
  genusActusOrationisAttentae              := .actusHumanus
  oratioDiuturnaSimpliciterCumTaedio       := False
  oratioDiuturnaSecundumDevotionemLicita   := True
  oratioExCaritateEstMeritoria             := True
  oratioEstEfficaxAdImpetrandum            := True
  peccatoresMerenturDeCondigno             := False
  peccatoresImpetrantExMisericordiaEtFide  := True
  quattuorSpeciesOrationisConvenientes     := fun _ => True
  adoratioEstActusLatriae                  := True
  adoratioExprimitReverentiamDeo           := True
  adoratioEstActusInteriorPrincipaliter    := True
  adoratioImportatSignumCorporaleExterius  := True
  adoratioRequiritLocusDeterminatumQuoadDeum := False
  locusSacrusEstConveniensQuoadNos         := True
  sacrificiumEstDeIureNaturaliInCommuni    := True
  speciesIurisSacrificiiCommunis           := .iusNaturale
  determinatioRitusExLegePositivaVelDivina := .determinatio
  sacrificiumSoliDeoOfferendum             := True
  sacrificiumExteriusEstActusSpecialisReligionis := True
  sacrificiumInteriusAdOmnemVirtutemPertinet := True
  omnesTenenturAdSacrificiumInterius       := True
  omnesTenenturAdIdemSacrificiumExterius   := False
  oblationesInCommuniDeNecessitatePraecepti := True
  oblationesVoluntariaeSinePraeceptoSpeciali := True
  oblationesDebenturSacerdotibusUtMinistris := True
  oblationesPossuntDispensariPauperibusSecundumQuid := True
  oblatioExigitDominiumIustumMediumRei     := True
  licetOfferreDeRebusIniusteAcquisitis     := False
  mediumIustitiaeInOblatione               := .mediumRei
  primitiaeExLegeVeteriPerDeterminationem  := True
  primitiaeInSpecieDeIureNaturaliImmutabili := False
  sustentatioMinistrorumRemanetDeIureNaturali := True
  numObiectiones              := fun _ => 3
  numSedContra                := fun _ => 1
  numResponsiones             := fun _ => 3
  resolvit                    := fun _ _ _ _ => True
  resolvitSedContra           := fun _ _ _ _ => True
  estArticulusNonBijectivus   := fun _ => False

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
  refine ⟨{ baselineCounterState with oratioMutatDivinamProvidentiam := True }, trivial, ?_⟩
  intro hB
  exact (thm_II_II_q83_a2 _ hB).2.2.2.2.1 trivial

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
  refine ⟨{ baselineCounterState with temporaliaPetendaUtFinisUltimus := True }, trivial, ?_⟩
  intro hB
  exact (thm_II_II_q83_a6 _ hB).2.2.1 trivial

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
  refine ⟨{ baselineCounterState with peccatoresMerenturDeCondigno := True }, trivial, ?_⟩
  intro hB
  exact (thm_II_II_q83_a16 _ hB).2.1 trivial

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
  refine ⟨{ baselineCounterState with omnesTenenturAdIdemSacrificiumExterius := True }, trivial, ?_⟩
  intro hB
  exact (thm_II_II_q85_a4 _ hB).2.2.1 trivial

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
  refine ⟨{ baselineCounterState with licetOfferreDeRebusIniusteAcquisitis := True }, trivial, ?_⟩
  intro hB
  exact (thm_II_II_q86_a3 _ hB).2.2.1 trivial

end FormalSumma.Mutants.II_II_Q83_Q86_DeIustitiaMutants
