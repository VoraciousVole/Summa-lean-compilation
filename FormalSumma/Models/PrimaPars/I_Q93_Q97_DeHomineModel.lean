import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q93_Q97_DeHomine

/-!
@provenance st_id="I.q93.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ImagoDei", "Similitudo", "Vestigium", "Mens", "Natura", "Ratio", "Esse", "Gratia", "Virtus", "Beatitudo", "Dominium", "BonumCommune", "Simpliciter", "SecundumQuid"]
@english_summary "Constructive CanonicalUniverse (Ω₀) witness model satisfying RespondeoBody for Summa Theologiae Prima Pars, qq. 93-97 (I_Q93_Q97_DeHomine), grounded in omega0Ontologia, petrusViator, and paulusViator with explicit non-triviality (|D| > 1) and all 8 non-bijective Disputatio topologies."
-/

namespace FormalSumma.Models.I_Q93_Q97_DeHomineModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q93_Q97_DeHomine
open FormalSumma.Adjudicated.I_Q93_Q97_DeHomine

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity linking `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Canonical `CanonicalThomisticUniverse` (`Ω₀`) and `EntitasUniversi` witness satisfy `|D| > 1`,
separating `petrusViator` from `paulusViator` as well as `deusActusPurus`, `angelusMichael`,
`homo petrusViator`, `homo paulusViator`, and `panisSubstantia`.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.angelusMichael ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.panisSubstantia := by
  refine ⟨omega0_non_trivial_agents, by decide, ?_, ?_, ?_⟩
  · intro h
    cases h
  · intro h
    injection h with hEq
    exact omega0_non_trivial_agents hEq
  · intro h
    cases h

/-- Canonical Trinitarian witness over `Unit` essence used by `witnessState`. -/
def witnessTrinitas : SystemaTrinitarium Unit where
  essentiaUnica := ()
  essentiaPersonae := fun _ => ()
  idemReCumEssentia := fun _ => rfl
  relatioConstitutiva := fun
    | .pater => .paternitas
    | .filius => .filiatio
    | .spiritusSanctus => .spiratioPassiva
  distinctioOppositione := fun p q hpq => by
    cases p <;> cases q <;> simp_all

/-- Canonical modal order instance used by `witnessState`. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens := fun p => p
  possibile := fun p => p
  abs_impl_supp := fun _ h => False.elim h
  supp_impl_poss := fun _ h => h
  conv_impl_poss := fun _ h => h

/-- Canonical political law witness ordered to the common good (`I.q96.a4`). -/
def witnessLexGovernance : Lex Unit where
  estOrdinatioRationis := True
  adBonumCommune := True
  aCuraCommunitatis := True
  promulgatio := True
  praecipit := fun _ => True

/-- Beatified rational agent derived from `petrusViator` via `stepMors` in `CanonicalUniverse`. -/
def witnessBeatusAgent : RationalAgentState :=
  stepMors petrusViator .comprehensorBeatus

/-- Constructive `I_Q93_Q97_DeHomineState` witness grounded in `Ω₀`, `petrusViator`, `paulusViator`, and `omega0Ontologia`. -/
def witnessState : FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.I_Q93_Q97_DeHomineState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  E := Unit
  trinitas := witnessTrinitas
  ordoModalis := witnessOrdoModalis
  Actus := Unit
  lexGovernance := witnessLexGovernance
  deus := .deusActusPurus
  angelus := .angelusMichael
  homoInnocentia := .homo petrusViator
  homoIustus := .homo petrusViator
  homoBeatus := .homo witnessBeatusAgent
  homoPeccator := .homo paulusViator
  creaturaIrrationalis := .panisSubstantia
  hasObjection := fun a o =>
    match a, o with
    | .I_q93_a4, .obj1 => True | .I_q93_a4, .obj2 => True | .I_q93_a4, .obj3 => True | .I_q93_a4, _ => False
    | .I_q93_a5, .obj1 => True | .I_q93_a5, .obj2 => True | .I_q93_a5, .obj3 => True | .I_q93_a5, .obj4 => True | .I_q93_a5, _ => False
    | .I_q94_a2, .obj1 => True | .I_q94_a2, .obj2 => True | .I_q94_a2, .obj3 => True | .I_q94_a2, _ => False
    | .I_q96_a2, .obj1 => True | .I_q96_a2, .obj2 => True | .I_q96_a2, .obj3 => True | .I_q96_a2, _ => False
    | .I_q96_a4, .obj1 => True | .I_q96_a4, .obj2 => True | .I_q96_a4, .obj3 => True | .I_q96_a4, _ => False
    | .I_q97_a1, .obj1 => True | .I_q97_a1, .obj2 => True | .I_q97_a1, .obj3 => True | .I_q97_a1, .obj4 => True | .I_q97_a1, _ => False
    | .I_q97_a2, .obj1 => True | .I_q97_a2, .obj2 => True | .I_q97_a2, .obj3 => True | .I_q97_a2, .obj4 => True | .I_q97_a2, _ => False
    | .I_q97_a4, .obj1 => True | .I_q97_a4, .obj2 => True | .I_q97_a4, .obj3 => True | .I_q97_a4, _ => False
    | _, _ => True
  hasSedContra := fun a s =>
    match a, s with
    | .I_q97_a4, _ => True
    | _, .sc1 => True
    | _, .sc2 => False
  hasReply := fun a r =>
    match a, r with
    | .I_q93_a4, .res1 => True | .I_q93_a4, .res2 => True | .I_q93_a4, _ => False
    | .I_q93_a5, .res1 => True | .I_q93_a5, .res2 => True | .I_q93_a5, _ => False
    | .I_q94_a2, .res1 => True | .I_q94_a2, .res2 => True | .I_q94_a2, _ => False
    | .I_q96_a2, _ => False
    | .I_q96_a4, _ => False
    | .I_q97_a1, .res1 => True | .I_q97_a1, .res2 => True | .I_q97_a1, .res3 => True | .I_q97_a1, _ => False
    | .I_q97_a2, .res1 => True | .I_q97_a2, .res2 => True | .I_q97_a2, _ => False
    | .I_q97_a4, _ => False
    | _, _ => True
  replyResolvesTarget := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  -- Question 93: Image of God in Man (aa. 1-9)
  estImagoDei := fun x => x = .angelusMichael ∨ ∃ s, x = .homo s
  estVestigiumDei := fun _ => True
  estSimilitudoDei := fun _ => True
  exemplarInfinitumExceditCopy := True
  imagoAdditOriginemExAlio := True
  imagoPerfectaExigitAequalitatem := True
  imagoInHomineEstAequalis := False
  imagoInHomineImperfectaAdDeum := True
  imagoRequiratSimilitudinemSpeciei := True
  similitudoInSolisGenericisSufficit := False
  gradusSimilitudinisCreaturae := fun
    | .panisSubstantia => .secundumEsse
    | .albedoInhaerens => .secundumEsse
    | _ => .secundumIntelligere
  imagoDeiProprieInCreaturaIntellectuali := fun x => x = .angelusMichael ∨ ∃ s, x = .homo s
  imagoDeiInIrrationali := False
  imagoDeiAngelusVsHomoQual :=
    ⟨fun x => x = .angelusMichael,
     fun r x => (r = .naturaIntellectualisPrincipaliter ∧ x = .angelusMichael) ∨
                (r = .accidentaliterCorporalia ∧ x = .homo petrusViator)⟩
  angelusMagisAdImaginemSimpliciter := True
  homoMagisAdImaginemAccidentaliter := True
  habetGradumImaginis := fun x g =>
    match x, g with
    | .homo s, .creationisAptitudoNaturalis => s = petrusViator ∨ s = paulusViator ∨ s = witnessBeatusAgent
    | .homo s, .recreationisGratia => s = petrusViator ∨ s = witnessBeatusAgent
    | .homo s, .similitudinisGloria => s = witnessBeatusAgent
    | _, _ => False
  omnisHomoHabetAptitudinemNaturalem := True
  imagoEstSecundumNaturamDivinam := fun x => x = .angelusMichael ∨ ∃ s, x = .homo s
  imagoEstSecundumTrinitatemPersonarum := fun x => x = .angelusMichael ∨ ∃ s, x = .homo s
  distinctioPersonarumSecundumOriginem := True
  imagoInHomineSecundumMentemTantum := fun x => x = .homo petrusViator
  vestigiumInPartibusInferioribus := fun x => x = .homo petrusViator
  imagoPrimoEtPrincipaliterInActibus := fun x => x = .homo petrusViator
  imagoSecundarioInPotentiisEtHabitibus := fun x => x = .homo petrusViator
  verbumCordisExNotitia := fun x => x = .homo petrusViator
  amorProcedensExVerbo := fun x => x = .homo petrusViator
  obiectumDiversificatSpeciemVerbiEtAmoris := True
  imagoAttingitDeumUtObiectum := fun x => x = .homo petrusViator
  imagoInConversioneAdSeTantumSineDeo := False
  similitudoDistinguiturAbImagine := True
  similitudoQual := ⟨fun _ => True, fun _ x => x = .homo petrusViator⟩
  -- Question 94: Intellect of the First Man (aa. 1-4)
  viditDeumPerEssentiamInStatuOrdinario := fun _ => False
  visioEssentiaeImmutabiliterFigitInBono := True
  modusCognitionisDei := fun _ => .perEffectusIntelligibiles
  cognovitDeumClariusQuamNosNunc := fun x => x = .homo petrusViator
  impediturASensibilibus := fun _ => False
  viditAngelosPerEssentiam := fun _ => False
  animaConiunctaIntelligitPerPhantasmata := fun x => x = .homo petrusViator
  gradusMotusContemplationis := fun _ => True
  perfectumPraeceditImperfectumInNatura := True
  primusHomoInstitutusUtPrincipiumAliorum := True
  habuitScientiamOmniumNaturalium := fun x => x = .homo petrusViator
  habuitScientiamSupernaturalemNecessariam := fun x => x = .homo petrusViator
  habuitScientiamCogitationumEtContingentium := fun _ => False
  potuitDecipiQual := ⟨fun _ => False, fun _ _ => False⟩
  falsumEstMalumIntellectus := True
  intellectusCircaPropriumObiectumSemperVerus := True
  -- Question 95: Grace, Passions, Virtues, Merit (aa. 1-4)
  creatusInGratia := fun x => x = .homo petrusViator
  rectitudoPrimiStatusTriumSubiectionum := True
  ratioSubiectaDeoCausaInferiorum := True
  subiectioInferiorumExNaturaTantum := False
  habuitPassionemAnimae := fun x p =>
    x = .homo petrusViator ∧ (p = .amor ∨ p = .gaudium ∨ p = .desiderium ∨ p = .spes)
  passionesSequebanturIudiciumRationis := fun x => x = .homo petrusViator
  passionesPraeveniebantRationem := fun _ => False
  habuitVirtutemInHabitu := fun x _ => x = .homo petrusViator
  habuitVirtutemInActu := fun x s =>
    x = .homo petrusViator ∧ s ≠ .cumImperfectioneIncompatibili
  virtutesInnocentiaeQual :=
    ⟨fun _ => False,
     fun r x => r = .cumImperfectioneIncompatibili ∧ x = .homo petrusViator⟩
  operaInnocentiaeMagisMeritoria := fun m => m ≠ .exQuantitateOperisProportionali
  gratiaInnocentiaeCopiosiorSineObstaculo := True
  -- Question 96: Mastership and Equality in Innocence (aa. 1-4)
  dominabaturAnimalibusOmnibus := fun x => x = .homo petrusViator
  imperfectumOrdinaturAdPerfectum := True
  prudentiaUniversalisHominisVsParticipata := True
  dominabaturAngelis := fun _ => False
  dominiumSuperCreaturasModus := fun x p m =>
    x = .homo petrusViator ∧
    ((p = .viresSensitivae ∧ m = .imperando) ∨
     (p = .viresNaturales ∧ m = .utendo) ∨
     (p = .corpusIpsum ∧ m = .utendo))
  homoContinetQuodammodoOmnia := True
  inaequalitasInInnocentia := fun _ => True
  omnesFuissentAequalesSimpliciter := False
  liberEstCausaSuiServusAdAlium := True
  analogiaDominii := .aequivocum
  dominiumServileInInnocentia := False
  dominiumDirectivumAdBonumCommune := True
  homoEstNaturaliterAnimalSociale := True
  -- Question 97: Preservation of the Individual (aa. 1-4)
  incorruptibilitasInInnocentiaModus := fun m => m = .exParteCausaeEfficientis
  immortalisExGratiaAnimamConservante := fun x => x = .homo petrusViator
  corpusHominisExSeDissolubile := True
  passibilisInInnocentia := fun s => s = .passioCommuniterPerficiens
  impassibilisQual :=
    ⟨fun _ => False,
     fun r x => r = .passioProprieTransmutans ∧ x = .homo petrusViator⟩
  statusVitaeInInnocentia := .vitaAnimalisInnocentiae
  indigebatCibisInInnocentia := fun x => x = .homo petrusViator
  indigebitCibisPostResurrectionem := False
  animaOperaturPerVegetativamInInnocentia := fun x => x = .homo petrusViator
  lignumVitaeCausabatImmortalitatemQual :=
    ⟨fun _ => False,
     fun r x => r = .exParteCausaeEfficientis ∧ x = .homo petrusViator⟩
  lignumVitaePraeservabatADefectioneHumidi := True
  virtusLigniVitaeFinitaAdTempusDeterminatum := True

/-- Confirms `witnessState` uses `omega0Ontologia` from `CanonicalUniverse`. -/
theorem witnessState_grounded_in_omega0 :
    witnessState.ontologia = omega0Ontologia := rfl

/-- Confirms `witnessState` satisfies the full `RespondeoBody` of `I_Q93_Q97_DeHomine`. -/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_Q93_Q97_DeHomine.RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    dsimp only [witnessState]
    refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, fun _ _ _ _ h => h, fun _ _ h => h, ?_⟩
    · exact ⟨trivial, trivial, trivial, id, trivial, id, trivial, trivial, id,
        by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, trivial, id, trivial, id, trivial, trivial, id,
        by decide, by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, id, trivial, id, trivial, trivial, id,
        by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, id, trivial, id, fun _ h => h,
        by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, id, trivial, id, fun _ h => h,
        by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, trivial, id, trivial, id, trivial, trivial, trivial, id,
        by decide, by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, trivial, id, trivial, id, trivial, trivial, id,
        by decide, by decide, by decide, by decide, rfl⟩
    · exact ⟨trivial, trivial, trivial, id, trivial, trivial, fun _ h => h,
        by decide, by decide, by decide, rfl⟩
    · intro a
      cases a <;> decide
  · -- CoreQ93_DeImagineDei
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨rfl, rfl, Or.inr ⟨petrusViator, rfl⟩, trivial, trivial, trivial, trivial, id, trivial⟩
    · refine ⟨rfl, rfl, trivial, id, rfl, rfl,
        Or.inl rfl, Or.inr ⟨petrusViator, rfl⟩, ?_, id⟩
      intro h
      rcases h with h1 | ⟨_, h2⟩
      · cases h1
      · cases h2
    · refine ⟨trivial, trivial, rfl, ?_, Or.inl ⟨rfl, rfl⟩, Or.inr ⟨rfl, rfl⟩⟩
      intro h
      cases h
    · refine ⟨trivial, Or.inr (Or.inl rfl), ?_, ?_,
        Or.inl rfl, Or.inl rfl, ?_,
        Or.inr (Or.inr rfl), Or.inr rfl, rfl⟩
      · intro h
        rcases h with h1 | h2
        · exact omega0_non_trivial_agents h1.symm
        · cases h2
      · intro h
        cases h
      · intro h
        cases h
    · exact ⟨trivial, Or.inr ⟨petrusViator, rfl⟩, Or.inr ⟨petrusViator, rfl⟩⟩
    · refine ⟨rfl, rfl, trivial, ?_⟩
      intro h
      rcases h with h1 | ⟨_, h2⟩
      · cases h1
      · cases h2
    · exact ⟨rfl, rfl, rfl, rfl⟩
    · exact ⟨trivial, rfl, id⟩
    · exact ⟨trivial, rfl, rfl⟩
  · -- CoreQ94_DeIntellectuPrimiHominis
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact ⟨trivial, id, rfl, rfl, id⟩
    · exact ⟨id, rfl, trivial, trivial, trivial⟩
    · exact ⟨trivial, trivial, rfl, rfl, id⟩
    · exact ⟨trivial, trivial, id, id, id⟩
  · -- CoreQ95_DeGratiaEtVirtutibus
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact ⟨rfl, trivial, trivial, id⟩
    · exact ⟨⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr (Or.inl rfl)⟩,
        ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩, ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩,
        (fun h => by rcases h.2 with h1 | h1 | h1 | h1 <;> cases h1),
        (fun h => by rcases h.2 with h1 | h1 | h1 | h1 <;> cases h1), rfl, id⟩
    · exact ⟨rfl, rfl, rfl, ⟨rfl, (fun h => by cases h)⟩, ⟨rfl, (fun h => by cases h)⟩, (fun h => h.2 rfl),
        id, ⟨rfl, rfl⟩⟩
    · exact ⟨trivial, (fun h => by cases h), (fun h => by cases h), (fun h => h rfl)⟩
  · -- CoreQ96_DeDominioInInnocentia
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact ⟨trivial, trivial, rfl⟩
    · exact ⟨trivial, id, ⟨rfl, Or.inl ⟨rfl, rfl⟩⟩, ⟨rfl, Or.inr (Or.inl ⟨rfl, rfl⟩)⟩,
        ⟨rfl, Or.inr (Or.inr ⟨rfl, rfl⟩)⟩,
        (fun h => by rcases h.2 with ⟨h1, _⟩ | ⟨_, h1⟩ | ⟨h1, _⟩ <;> cases h1)⟩
    · exact ⟨id, trivial, trivial, trivial, trivial⟩
    · exact ⟨(fun h => by cases h), trivial, trivial, ⟨trivial, trivial, trivial, trivial⟩, id, trivial⟩
  · -- CoreQ97_DeConservationeIndividui
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact ⟨trivial, rfl, rfl, (fun h => by cases h), (fun h => by cases h)⟩
    · exact ⟨(fun h => by cases h), rfl, ⟨rfl, rfl⟩, (fun h => by cases h.1)⟩
    · exact ⟨rfl, rfl, rfl, id⟩
    · exact ⟨trivial, trivial, id, ⟨rfl, rfl⟩⟩

end FormalSumma.Models.I_Q93_Q97_DeHomineModel
