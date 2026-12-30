import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q120_Q122_DeIustitia

/-!
@provenance st_id="II-II.q120.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Epieikeia", "Aequitas", "Iustitia", "Ius", "Lex", "Determinatio", "BonumCommune", "Pietas", "DonumSpiritusSancti", "Beatitudo", "Decalogus", "PerSeNotum", "AnalogiaEntis", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "Possibile", "Conveniens", "UltimusFinis", "Esse", "Ratio", "Virtus", "Vitium"]
@english_summary "Constructive canonical Ω₀ model witness for ST II-II qq. 120-122 (De epikeia, de dono pietatis, et de praeceptis iustitiae / Decalogo, 10 articles), proving RespondeoBody satisfiability and domain non-triviality (|D| > 1) without axioms."
-/
namespace FormalSumma.Models.II_II_Q120_Q122_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q120_Q122_DeIustitia
open FormalSumma.Adjudicated.II_II_Q120_Q122_DeIustitia

/-- Canonical Thomistic product-state universe `Ω₀` instantiating the model witness. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Distinctness theorem certifying `|D| > 1` in `witnessUniverse` (`Ω₀`):
`petrusViator` and `paulusViator` are distinct rational agents in `Ω₀.agents`,
and `omega0Ontologia` distinguishes `ActusPurus` from created rational substances.
-/
theorem witnessUniverse_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    1 < witnessUniverse.agents.length ∧
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator) := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
  · decide
  · decide

/-- Canonical `Disputatio` resolution relation matching the 8 bijective and 2 non-bijective articles of qq. 120-122. -/
private def witnessResolvit (aid : ArticulusId) (res obj : Nat) (m : ModusResolutionis) : Prop :=
  match aid.stId, res, obj, m with
  | "II-II.q120.a1", 1, 1, .distinguishedSecundumQuid => True
  | "II-II.q120.a1", 2, 2, .refutedPremise            => True
  | "II-II.q120.a1", 3, 3, .refutedPremise            => True
  | "II-II.q120.a2", 1, 1, .distinguishedSecundumQuid => True
  | "II-II.q120.a2", 2, 2, .refutedPremise            => True
  | "II-II.q120.a2", 3, 3, .refutedPremise            => True
  | "II-II.q121.a1", 1, 1, .refutedPremise            => True
  | "II-II.q121.a1", 2, 2, .refutedPremise            => True
  | "II-II.q121.a1", 3, 1, .refutedPremise            => True
  | "II-II.q121.a1", 3, 2, .refutedPremise            => True
  | "II-II.q121.a1", 3, 3, .refutedPremise            => True
  | "II-II.q121.a2", 1, 2, .refutedPremise            => True
  | "II-II.q121.a2", 2, 3, .refutedPremise            => True
  | "II-II.q122.a1", 1, 1, .refutedPremise            => True
  | "II-II.q122.a1", 2, 2, .refutedPremise            => True
  | "II-II.q122.a1", 3, 3, .refutedPremise            => True
  | "II-II.q122.a1", 4, 4, .refutedPremise            => True
  | "II-II.q122.a2", 1, 1, .refutedPremise            => True
  | "II-II.q122.a2", 2, 2, .distinguishedSecundumQuid => True
  | "II-II.q122.a2", 3, 3, .refutedPremise            => True
  | "II-II.q122.a3", 1, 1, .refutedPremise            => True
  | "II-II.q122.a3", 2, 2, .refutedPremise            => True
  | "II-II.q122.a3", 3, 3, .refutedPremise            => True
  | "II-II.q122.a3", 4, 4, .refutedPremise            => True
  | "II-II.q122.a3", 5, 5, .refutedPremise            => True
  | "II-II.q122.a4", 1, 1, .refutedPremise            => True
  | "II-II.q122.a4", 2, 2, .refutedPremise            => True
  | "II-II.q122.a4", 3, 3, .refutedPremise            => True
  | "II-II.q122.a4", 4, 4, .refutedPremise            => True
  | "II-II.q122.a5", 1, 1, .refutedPremise            => True
  | "II-II.q122.a5", 2, 2, .refutedPremise            => True
  | "II-II.q122.a5", 3, 3, .distinguishedSecundumQuid => True
  | "II-II.q122.a5", 4, 4, .refutedPremise            => True
  | "II-II.q122.a6", 1, 1, .refutedPremise            => True
  | "II-II.q122.a6", 2, 2, .refutedPremise            => True
  | "II-II.q122.a6", 3, 3, .refutedPremise            => True
  | "II-II.q122.a6", 4, 4, .refutedPremise            => True
  | _, _, _, _                                        => False

/--
@provenance st_id="II-II.q120.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Epieikeia", "Iustitia", "Pietas", "DonumSpiritusSancti", "Decalogus", "PerSeNotum", "AnalogiaEntis"]
@english_summary "Constructive witness state for II_II_Q120_Q122_DeIustitiaState grounded in Ω₀, petrusViator, paulusViator, omega0Ontologia, and defaultIP."
-/
def witnessState : II_II_Q120_Q122_DeIustitiaState where
  ip := defaultIP

  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun _ => False
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => h
    supp_impl_poss := fun _ h => False.elim h
    conv_impl_poss := fun _ h => h
  }
  lexHumana := {
    estOrdinatioRationis := petrusViator ≠ paulusViator
    adBonumCommune       := 1 < witnessUniverse.agents.length
    aCuraCommunitatis    := petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
    promulgatio          := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
    praecipit            := fun r => r = ratio_Iustum
  }
  qualEpieikeia := {
    simpliciter := fun _ => False
    secundumQuid := fun s r => s = .iusPositivum ∧ r = ratio_PraetermissioVerborumLegis
  }
  distEpieikeiaLegalis := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  distPietasDonum := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  perSeNotumDecalogi := {
    quoadSe := petrusViator.graceAndHabits.synderesis = true
    quoadNos := False
  }
  qualSustentatioParentum := {
    simpliciter := fun _ => False
    secundumQuid := fun c r => c = .perAccidens ∧ r = ratio_SustentatioParentum
  }
  analogiaIustitiae := .analogiaAttributionis
  genusActusHumani := .actusHumanus
  statusComprehensoris := .comprehensorBeatus
  derivatioCaeremonialium := .determinatio

  -- Quaestio 120: De epikeia
  q120_a1_epieikeiaEstVirtus :=
    petrusViator.graceAndHabits.acquiredJustice = true ∧ petrusViator ≠ paulusViator
  q120_a1_legesDeficiuntInCasibusContingentibus :=
    1 < witnessUniverse.agents.length
  q120_a1_praetermittereLitteramInNecessitateManifesta :=
    petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents
  q120_a1_nonDeseritIustumSimpliciter :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  q120_a1_nonIudicatDeLegeSedDeCasu :=
    petrusViator.personId ≠ paulusViator.personId
  q120_a1_inDubiisRequiritInterpretatioPrincipis :=
    petrusViator.ecclesialBonds.jurisdiction = true
  q120_a1_semperServandaLitteraContraBonumCommune := False

  q120_a2_epieikeiaEstParsIustitiae :=
    petrusViator.graceAndHabits.acquiredJustice = true
  q120_a2_parsSubiectivaPerAnalogiamPriusEtPosterius :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus .panisSubstantia
  q120_a2_epieikeiaEstParsNobiliorIustitiaeLegalis :=
    petrusViator ≠ paulusViator
  q120_a2_epieikeiaDirectivaIustitiaeLegalisLitteralis :=
    paulusViator.graceAndHabits.synderesis = true
  q120_a2_distinguiturAModestiaTemperantiae :=
    petrusViator.characters ≠ paulusViator.characters
  q120_a2_parsEpieikeiae := .parsSubiectiva
  q120_a2_epieikeiaEstParsTemperantiae := False

  -- Quaestio 121: De dono pietatis
  q121_a1_pietasEstDonumSpiritusSancti :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧ petrusViator.graceAndHabits.infusedVirtues = true
  q121_a1_donaSuntDispositionesPromptaeMobilitatis :=
    petrusViator.graceAndHabits.charity = true
  q121_a1_donumPietatisHonoratDeumUtPatrem :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q121_a1_donumPietatisPraecellitReligionem :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  q121_a1_manetInPatriaSecundumPrincipalemActum :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = .comprehensorBeatus
  q121_a1_extenditurExConsequentiAdOmnesHominesInVia :=
    petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia
  q121_a1_pietasDonumNonDiffertAVirtute := False
  q121_a1_pietasNonManetInPatria := False

  q121_a2_secundaBeatitudoMitesRespondetPietati :=
    petrusViator.graceAndHabits.sanctifyingGrace = true
  q121_a2_duplexCongruitasOrdinisEtPropriaeRationis :=
    petrusViator ≠ paulusViator
  q121_a2_secundumOrdinemMitesRemovendoImpedimenta :=
    petrusViator.graceAndHabits.charity = true
  q121_a2_secundumPropriamRationemIustitiaEtMisericordia :=
    petrusViator.graceAndHabits.acquiredJustice = true
  q121_a2_fructusBonitasEtBenignitasRespondent :=
    petrusViator.graceAndHabits.infusedVirtues = true
  q121_a2_congruitasOrdinis := .secundumRationemOrdinis
  q121_a2_congruitasPropria := .secundumPropriamRationem
  q121_a2_solaUnaRatioAdaptationis := False

  -- Quaestio 122: De praeceptis iustitiae / Decalogo
  q122_a1_praeceptaDecalogiSuntPraeceptaIustitiae :=
    petrusViator.graceAndHabits.synderesis = true
  q122_a1_primaPrincipiaLegisQuibusRatioStatimAssentit :=
    paulusViator.graceAndHabits.synderesis = true
  q122_a1_ratioDebitiManifestissimaInIustitiaAdAlterum :=
    petrusViator ≠ paulusViator
  q122_a1_caeremonialiaEtIudicialiaExtraDecalogum :=
    1 < witnessUniverse.agents.length
  q122_a1_caeremonialiaEtIudicialiaInDecalogo := False

  q122_a2_primumPraeceptumConvenienterTraditur :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  q122_a2_lexOrdinaturSecundumOrdoGenerationisAdFinem :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q122_a2_impedimentaVeraeReligionisPrimoExcludenda :=
    petrusViator.graceAndHabits.charity = true
  q122_a2_excluditIdolatriamEtPactaCumDaemonibus :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus .angelusMichael
  q122_a2_primumPraeceptumNonExcluditSuperstitionem := False

  q122_a3_secundumPraeceptumConvenienterTraditur :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  q122_a3_prohibetIrreverentiamNominisDiviniEtPeriurium :=
    petrusViator.ecclesialBonds.vows = true
  q122_a3_protegitSingularemRemSignificatamNominisDei :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  q122_a3_secundumPraeceptumPermittitPeriurium := False

  q122_a4_tertiumPraeceptumSabbatiConvenienterTraditur :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  q122_a4_ordinatCultumExternumSubSignoCreationis :=
    omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  q122_a4_moraleQuoadTempusCultusDeputandum :=
    petrusViator.graceAndHabits.synderesis = true
  q122_a4_caeremonialeQuoadDeterminationemSeptimiDiei :=
    witnessUniverse.eucharistia = true
  q122_a4_succeditDiesDominicusInNovaLege :=
    petrusViator.characters.baptism = true
  q122_a4_speciesAspectusMoralis := .praeceptumMoraleDecalogi
  q122_a4_speciesAspectusCaeremonialis := .praeceptumCaeremoniale
  q122_a4_tertiumPraeceptumTotumCaeremonialeSineMorali := False

  q122_a5_quartumPraeceptumParentumConvenienterTraditur :=
    petrusViator ≠ paulusViator
  q122_a5_postDeumParentibusMaximeObligamurUtPrincipio :=
    omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  q122_a5_honorReverentialisDebeturPerSe :=
    petrusViator.graceAndHabits.acquiredJustice = true
  q122_a5_sustentatioCorporalisDebeturPerAccidens :=
    paulusViator.statusViae = .inVia
  q122_a5_promissioLongaevitatisMereturSecundumCongruentiam :=
    (stepMors petrusViator .comprehensorBeatus).statusViae = .comprehensorBeatus
  q122_a5_sustentatioPerSePriorHonore := False

  q122_a6_aliaSexPraeceptaIustitiaeCommunisConvenienter :=
    1 < witnessUniverse.agents.length
  q122_a6_prohibitionesNegativaePraeceduntAffirmativas :=
    petrusViator.graceAndHabits.synderesis = true
  q122_a6_damnaInProximumReducunturAdQuattuorGenera :=
    petrusViator ≠ paulusViator
  q122_a6_concupiscentiaProhibitaDeAdulterioEtFurto :=
    paulusViator.ecclesialBonds.matrimony = true
  q122_a6_homicidiumSecundumSeHabetHorrorem :=
    petrusViator.statusViae = .inVia
  q122_a6_genusConcupiscentiaeAdulterii := .bonumDelectabile
  q122_a6_genusConcupiscentiaeFurti := .bonumUtile
  q122_a6_genusHomicidii := .malumHorribile
  q122_a6_concupiscentiaDeHomicidioSimiliterInDecalogo := False

  -- Disputatio topology (8 bijective, 2 non-bijective: q121.a1, q121.a2)
  numObiectiones := fun aid =>
    match aid.stId with
    | "II-II.q120.a1" => 3
    | "II-II.q120.a2" => 3
    | "II-II.q121.a1" => 3
    | "II-II.q121.a2" => 3
    | "II-II.q122.a1" => 4
    | "II-II.q122.a2" => 3
    | "II-II.q122.a3" => 5
    | "II-II.q122.a4" => 4
    | "II-II.q122.a5" => 4
    | "II-II.q122.a6" => 4
    | _               => 0
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    match aid.stId with
    | "II-II.q120.a1" => 3
    | "II-II.q120.a2" => 3
    | "II-II.q121.a1" => 3
    | "II-II.q121.a2" => 2
    | "II-II.q122.a1" => 4
    | "II-II.q122.a2" => 3
    | "II-II.q122.a3" => 5
    | "II-II.q122.a4" => 4
    | "II-II.q122.a5" => 4
    | "II-II.q122.a6" => 4
    | _               => 0
  resolvit := witnessResolvit
  directeResponsus := fun aid obj => aid = id_II_II_q121_a2 ∧ obj = 1
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q121_a1 ∨ aid = id_II_II_q121_a2

/--
@provenance st_id="II-II.q120.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Epieikeia", "Iustitia", "Pietas", "Decalogus"]
@english_summary "Constructive proof that the Ω₀-grounded witnessState satisfies RespondeoBody across all 10 articles, IP-1201..IP-1205, and both bijective and non-bijective Disputatio structures."
-/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact ⟨defaultIP_1201_holds, defaultIP_1202_holds, defaultIP_1203_holds,
           defaultIP_1204_holds, defaultIP_1205_holds⟩
  · -- clause_q120_a1
    refine ⟨rfl, ⟨omega0_non_trivial_agents, witnessUniverse_non_trivial_domain.2.1, ⟨?_, ?_⟩, rfl⟩,
            ⟨rfl, omega0_non_trivial_agents⟩, witnessUniverse_non_trivial_domain.2.1,
            ⟨?_, ?_⟩, witnessUniverse_non_trivial_domain.2.2, ?_, rfl, id, id,
            ⟨rfl, rfl⟩, ⟨rfl, omega0_non_trivial_agents⟩, id, ?_⟩
    · simp [witnessUniverse, Ω₀]
    · simp [witnessUniverse, Ω₀]
    · simp [witnessUniverse, Ω₀]
    · simp [witnessUniverse, Ω₀]
    · dsimp only [witnessState]; decide
    · refine ⟨?_, rfl, rfl, rfl, trivial, trivial, trivial⟩
      simp [witnessState, id_II_II_q120_a1, id_II_II_q121_a1, id_II_II_q121_a2]
  · -- clause_q120_a2
    refine ⟨rfl, ?_, omega0_non_trivial_agents, rfl, ?_, rfl, rfl, rfl, ?_, id, ?_⟩
    · simp [witnessState, omega0Ontologia, gradusOf]
    · simp [witnessState, petrusViator, paulusViator]
    · dsimp only [witnessState]; decide
    · refine ⟨?_, rfl, rfl, rfl, trivial, trivial, trivial⟩
      simp [witnessState, id_II_II_q120_a2, id_II_II_q121_a1, id_II_II_q121_a2]
  · -- clause_q121_a1
    refine ⟨⟨rfl, rfl⟩, rfl, rfl, rfl, rfl, ⟨rfl, rfl⟩, rfl, rfl, ?_, id, id, ?_⟩
    · dsimp only [witnessState]; decide
    · exact ⟨Or.inl rfl, rfl, rfl, rfl, trivial, trivial, trivial, trivial, trivial⟩
  · -- clause_q121_a2
    refine ⟨rfl, omega0_non_trivial_agents, rfl, rfl, rfl, rfl, rfl, id, ?_⟩
    exact ⟨Or.inr rfl, rfl, rfl, rfl, ⟨rfl, rfl⟩, trivial, trivial⟩
  · -- clause_q122_a1
    refine ⟨rfl, rfl, omega0_non_trivial_agents, witnessUniverse_non_trivial_domain.2.1, id, rfl, rfl, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, trivial, trivial, trivial, trivial⟩
    simp [witnessState, id_II_II_q122_a1, id_II_II_q121_a1, id_II_II_q121_a2]
  · -- clause_q122_a2
    refine ⟨rfl, rfl, rfl, ?_, id, ?_⟩
    · simp [witnessState, omega0Ontologia, gradusOf]
    · refine ⟨?_, rfl, rfl, rfl, trivial, trivial, trivial⟩
      simp [witnessState, id_II_II_q122_a2, id_II_II_q121_a1, id_II_II_q121_a2]
  · -- clause_q122_a3
    refine ⟨rfl, rfl, rfl, id, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, trivial, trivial, trivial, trivial, trivial⟩
    simp [witnessState, id_II_II_q122_a3, id_II_II_q121_a1, id_II_II_q121_a2]
  · -- clause_q122_a4
    refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, id, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, trivial, trivial, trivial, trivial⟩
    simp [witnessState, id_II_II_q122_a4, id_II_II_q121_a1, id_II_II_q121_a2]
  · -- clause_q122_a5
    refine ⟨omega0_non_trivial_agents, witnessUniverse_non_trivial_domain.2.2,
            rfl, rfl, rfl, id, id, ⟨rfl, rfl⟩, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, trivial, trivial, trivial, trivial⟩
    simp [witnessState, id_II_II_q122_a5, id_II_II_q121_a1, id_II_II_q121_a2]
  · -- clause_q122_a6
    refine ⟨witnessUniverse_non_trivial_domain.2.1, rfl, omega0_non_trivial_agents,
            rfl, rfl, rfl, rfl, rfl, id, ?_⟩
    refine ⟨?_, rfl, rfl, rfl, trivial, trivial, trivial, trivial⟩
    simp [witnessState, id_II_II_q122_a6, id_II_II_q121_a1, id_II_II_q121_a2]

end FormalSumma.Models.II_II_Q120_Q122_DeIustitiaModel
