import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q83_Q86_DeIustitia

/-!
@provenance st_id="II-II.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oratio", "Religio", "Latria", "Ratio", "Intentio", "Attentio", "Beatitudo", "Adoratio", "Sacrificium", "Oblatio", "Primitiae", "IusNaturale", "Determinatio", "Iustitia", "Simpliciter", "SecundumQuid", "PerSe", "StatusViae"]
@english_summary "Canonical universe model witness for ST II-II qq. 83-86 grounded in Ω₀, petrusViator, paulusViator, and omega0Ontologia, certifying simultaneous satisfaction of all 28 articles (including non-bijective II-II.q83.a14) and IP-0831..IP-0861."
-/

namespace FormalSumma.Models.II_II_Q83_Q86_DeIustitiaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q83_Q86_DeIustitia
open FormalSumma.Adjudicated.II_II_Q83_Q86_DeIustitia

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity linking `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Distinct rational agents (`|D| > 1`) in `witnessUniverse` (`Ω₀`) grounding the communal
prayer and worship predicates of `II_II_Q83_Q86_DeIustitiaState`.
-/
theorem witnessUniverse_distinct_agents :
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 := by
  exact ⟨omega0_non_trivial_agents, by decide⟩

/-- Distinctness of ontological grades in `omega0Ontologia` (`|Gradus| > 1`). -/
theorem witnessUniverse_distinct_gradus :
    omega0Ontologia.gradus (.homo petrusViator) ≠ omega0Ontologia.gradus .deusActusPurus ∧
    omega0Ontologia.gradus (.homo paulusViator) ≠ omega0Ontologia.gradus .panisSubstantia := by
  decide

/-- Three-tier modal order witness separating `conveniens` and `necessariumExSuppositione` from `necessariumAbsolute`. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Natural-law cultic precept witness grounded in `petrusViator`, `paulusViator`, and `Ω₀`. -/
def witnessLexNaturalisCultus : Lex GenusOblationis where
  estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
  adBonumCommune       := Ω₀.agents.length > 1
  aCuraCommunitatis    := petrusViator ∈ Ω₀.agents
  promulgatio          := paulusViator ∈ Ω₀.agents
  praecipit            := fun g => g = .oblatioExNecessitatePraecepti

/-- Decidable resolution relation matching all 27 bijective articles of `II_II_Q83_Q86_DeIustitia`. -/
def witnessResolvit (aid : ArticulusId) (r o : Nat) (m : ModusResolutionis) : Prop :=
  r = o ∧
  if (aid = id_II_II_q83_a1 ∧ r = 2) ∨
     (aid = id_II_II_q83_a8 ∧ r = 1) ∨
     (aid = id_II_II_q84_a2 ∧ r = 3) ∨
     (aid = id_II_II_q86_a2 ∧ r = 2) ∨
     (aid = id_II_II_q86_a3 ∧ r = 3)
  then m = .distinguishedSecundumQuid
  else m = .refutedPremise

/-- Concrete model state grounded in `Ω₀`, `petrusViator`, `paulusViator`, and `omega0Ontologia`. -/
def witnessState : II_II_Q83_Q86_DeIustitiaState where
  ip := defaultIP
  ordoModalis := witnessOrdoModalis
  lexNaturalisCultus := witnessLexNaturalisCultus
  qualOratioAppetitus := {
    simpliciter  := fun r => r = ratio_DeusPrincipalis
    secundumQuid := fun resp r =>
      (resp = .propterDevotionemExcitatam ∧ r = ratio_OratioAppetitus) ∨
      (resp = .utIntercessorSecundarius ∧ r = ratio_SanctusIntercessor)
  }
  qualPetitioTemporalia := {
    simpliciter  := fun _ => False
    secundumQuid := fun resp r => resp = .utInstrumentumAdSalute ∧ r = ratio_BonaTemporalia
  }
  qualOratioProInimicis := {
    simpliciter  := fun _ => False
    secundumQuid := fun resp r => resp = .utInstrumentumAdSalute ∧ r = ratio_Inimicus
  }
  qualOratioDiuturna := {
    simpliciter  := fun _ => False
    secundumQuid := fun resp r => resp = .propterDevotionemExcitatam ∧ r = ratio_OratioDiuturna
  }
  qualLocusAdorationis := {
    simpliciter  := fun _ => False
    secundumQuid := fun resp r => resp = .propterDevotionemExcitatam ∧ r = ratio_LocusConsecratus
  }
  distAdoratio := {
    idemRe          := fun _ _ => True
    differensRatione := fun m1 m2 => m1 ≠ m2
  }
  locusAdorationisQuoadSe := {
    quoadSe  := True
    quoadNos := False
  }

  -- Quaestio 83
  oratioEstActusRationisPracticae          := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  oratioEstActusAppetitivaeSimpliciter     := False
  oratioInterpretaDesideriumVoluntatis     := petrusViator ∈ Ω₀.agents
  orareEstConveniens                       := petrusViator.statusViae = .inVia
  oratioMutatDivinamProvidentiam           := False
  oratioEstCausaSecundaDispositiva         := paulusViator.statusViae = .inVia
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
  orarePropriumRationalisCreaturae         := fun g => g = .substantiaCompositaRationalis ∨ g = .substantiaSeparataAngelus
  sanctiInPatriaOrentProNobis              := fun s => s = .comprehensorBeatus ∨ s = .animaSeparataBeata
  oratioCommunisDebetEsseVocalis           := True
  oratioPrivataVocalisPropterDevotionem    := True
  oratioSemperExNecessitateVocalis         := False
  attentioRequiriturPerSeAdOrationem       := True
  intentioVirtualisSufficitInVia           := petrusViator.statusViae = .inVia
  genusActusOrationisAttentae              := .actusHumanus
  oratioDiuturnaSimpliciterCumTaedio       := False
  oratioDiuturnaSecundumDevotionemLicita   := True
  oratioExCaritateEstMeritoria             := petrusViator.graceAndHabits.charity = true
  oratioEstEfficaxAdImpetrandum            := True
  peccatoresMerenturDeCondigno             := False
  peccatoresImpetrantExMisericordiaEtFide  := paulusViator ∈ Ω₀.agents
  quattuorSpeciesOrationisConvenientes     := fun _ => True

  -- Quaestio 84
  adoratioEstActusLatriae                  := True
  adoratioExprimitReverentiamDeo           := True
  adoratioEstActusInteriorPrincipaliter    := True
  adoratioImportatSignumCorporaleExterius  := True
  adoratioRequiritLocusDeterminatumQuoadDeum := False
  locusSacrusEstConveniensQuoadNos         := True

  -- Quaestio 85
  sacrificiumEstDeIureNaturaliInCommuni    := True
  speciesIurisSacrificiiCommunis           := .iusNaturale
  determinatioRitusExLegePositivaVelDivina := .determinatio
  sacrificiumSoliDeoOfferendum             := True
  sacrificiumExteriusEstActusSpecialisReligionis := True
  sacrificiumInteriusAdOmnemVirtutemPertinet := True
  omnesTenenturAdSacrificiumInterius       := True
  omnesTenenturAdIdemSacrificiumExterius   := False

  -- Quaestio 86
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

  -- Disputatio graph (27 bijective + non-bijective II-II.q83.a14)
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
  resolvit := witnessResolvit
  resolvitSedContra := fun aid r sc m =>
    aid = id_II_II_q83_a14 ∧ r = 4 ∧ sc = 1 ∧ m = .qualifiedSedContra
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q83_a14

/-- Proof that `witnessState` satisfies `RespondeoBody` across all 28 articles and `IP-0831..IP-0861`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.II_II_Q83_Q86_DeIustitia.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_⟩
  · -- RespondeoBodyQ83
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · -- clause_q83_a1
      exact ⟨rfl, id, by simp only [witnessState]; decide,
        by simp only [witnessState, ratio_OratioAppetitus, ratio_DeusPrincipalis]; decide,
        Or.inl ⟨rfl, rfl⟩,
        by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩
    · -- clause_q83_a2
      exact ⟨rfl, rfl, id, rfl, rfl, rfl, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩
    · -- clause_q83_a3
      exact ⟨trivial, trivial, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩
    · -- clause_q83_a4
      exact ⟨trivial, trivial, rfl, by simp only [witnessState, ratio_SanctusIntercessor, ratio_DeusPrincipalis]; decide,
        Or.inr ⟨rfl, rfl⟩, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩
    · -- clause_q83_a5
      exact ⟨trivial, trivial, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩
    · -- clause_q83_a6
      exact ⟨trivial, id, id, ⟨rfl, rfl⟩, by simp only [disputatio_4obj_1sc_refuted, witnessState, witnessResolvit]; decide⟩
    · -- clause_q83_a7
      exact ⟨trivial, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩
    · -- clause_q83_a8
      exact ⟨trivial, id, id, ⟨rfl, rfl⟩, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩
    · -- clause_q83_a9
      exact ⟨fun _ => trivial, fun _ => trivial, by simp only [disputatio_5obj_1sc_refuted, witnessState, witnessResolvit]; decide⟩
    · -- clause_q83_a10
      exact ⟨Or.inl rfl, Or.inr rfl, by simp only [witnessState]; decide, by simp only [witnessState]; decide,
        by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩
    · -- clause_q83_a11
      exact ⟨Or.inl rfl, Or.inr rfl, by simp only [witnessState]; decide,
        by simp only [disputatio_5obj_1sc_refuted, witnessState, witnessResolvit]; decide⟩
    · -- clause_q83_a12
      exact ⟨trivial, trivial, id, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩
    · -- clause_q83_a13
      exact ⟨trivial, rfl, rfl, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩
    · -- clause_q83_a14
      exact ⟨id, trivial, id, ⟨rfl, rfl⟩, by simp only [disputatio_q83_a14, witnessState, witnessResolvit]; decide⟩
    · -- clause_q83_a15
      exact ⟨rfl, trivial, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩
    · -- clause_q83_a16
      exact ⟨id, by simp only [witnessState]; decide, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩
    · -- clause_q83_a17
      exact ⟨fun _ => trivial, fun _ => trivial, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩
  · -- RespondeoBodyQ84
    exact ⟨⟨trivial, trivial, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩,
           ⟨trivial, trivial, trivial, by simp only [witnessState]; decide,
            by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩,
           ⟨id, trivial, id, ⟨rfl, rfl⟩, trivial, id,
            by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩⟩
  · -- RespondeoBodyQ85
    exact ⟨⟨trivial, rfl, rfl, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩,
           ⟨trivial, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩,
           ⟨trivial, trivial, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩,
           ⟨trivial, id, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩⟩
  · -- RespondeoBodyQ86
    exact ⟨⟨by simp only [estLexVera, witnessState, witnessLexNaturalisCultus]; decide, trivial, trivial,
            by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩,
           ⟨trivial, trivial, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩,
           ⟨trivial, id, rfl, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩,
           ⟨trivial, id, trivial, by simp only [disputatio_3obj_1sc, witnessState, witnessResolvit]; decide⟩⟩

end FormalSumma.Models.II_II_Q83_Q86_DeIustitiaModel
