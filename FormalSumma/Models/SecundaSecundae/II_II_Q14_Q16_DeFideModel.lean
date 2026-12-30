import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.SecundaSecundae.II_II_Q14_Q16_DeFide

/-!
@provenance st_id="II-II.q14.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PersonaDivina", "EssentiaDivina", "Habitus", "PeccatumMortale", "Gratia", "StatusViae", "InVia", "Simpliciter", "SecundumQuid", "ActusHumanus", "ActusHominis", "QuodIntelligitur", "QuoIntelligitur", "PerSe", "PerAccidens", "Lex", "LexVetus", "LexNova", "Determinatio", "ConclusioExPrincipiis", "Conveniens", "Possibile", "Ratio", "Intentio"]
@english_summary "Canonical model witness for ST II-II qq. 14-16 (De peccato in Spiritum Sanctum, De caecitate mentis et hebetudine sensus, De praeceptis fidei, scientiae et intellectus) grounded in CanonicalThomisticUniverse (Ω₀, petrusViator, paulusViator, omega0Ontologia) satisfying RespondeoBody."
-/
namespace FormalSumma.Models.II_II_Q14_Q16_DeFideModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.II_II_Q14_Q16_DeFide
open FormalSumma.Adjudicated.II_II_Q14_Q16_DeFide

/-- Canonical Thomistic universe witness pinned to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity linking `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Non-triviality witness certifying `|D| > 1` via distinct rational agents (`petrusViator ≠ paulusViator`)
and distinct ontological grades inside `witnessUniverse` (`Ω₀`).
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia := by
  refine ⟨omega0_non_trivial_agents, ?_, omega0_non_trivial_entitates.1⟩
  decide

/-- Canonical `OrdoModalis` witness grounded in `Ω₀` (`petrusViator` / `paulusViator`). -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun P => P ∧ petrusViator.personId ≠ paulusViator.personId
  conveniens                := fun P => P ∧ petrusViator ∈ witnessUniverse.agents
  possibile                 := fun P => P
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h.1

/-- Canonical `SystemaTrinitarium` witness over `LocusDeFide` preserving unified essence and relational opposition. -/
def witnessSystemaTrinitarium : SystemaTrinitarium LocusDeFide where
  essentiaUnica    := .essentiaDivina
  essentiaPersonae := fun _ => .essentiaDivina
  idemReCumEssentia := fun _ => rfl
  relatioConstitutiva := fun
    | .pater          => .paternitas
    | .filius         => .filiatio
    | .spiritusSanctus => .spiratioPassiva
  distinctioOppositione := by
    intro p q hpq
    cases p <;> cases q <;> simp_all <;> decide

/-- Canonical `QualifiedPred` for malice (`simpliciter` contemptuous vs. `secundumQuid` habitual). -/
def witnessQualMalitia : QualifiedPred LocusDeFide Ratio where
  simpliciter  := fun l => l = .malitiaExContemptuDonorum
  secundumQuid := fun r l => r = ratio_ExHabitu ∧ l = .malitiaExHabitu

/-- Canonical `QualifiedPred` for irremissibility (`simpliciter` final impenitence vs. `secundumQuid` morbum/poenam). -/
def witnessQualIrremissibile : QualifiedPred LocusDeFide Ratio where
  simpliciter  := fun l => l = .impoenitentiaFinalis
  secundumQuid := fun r l =>
    (r = ratio_SecundumNaturamMorbi ∧ l = .malitiaExContemptuDonorum) ∨
    (r = ratio_QuoadPoenam ∧ l = .blasphemiaVerboInSpiritum)

/-- Canonical `QualifiedPred` for culpable vs. penal/organic blindness of mind. -/
def witnessQualCulpaVisionis : QualifiedPred LocusDeFide Ratio where
  simpliciter  := fun l => l = .caecitasMentisCulpa
  secundumQuid := fun r l =>
    (r = ratio_SecundumPoena ∧ l = .caecitasMentisPoena) ∨
    (r = ratio_ExDefectuOrganico ∧ l = .impedimentumOrganicumAmentiae)

/-- Canonical `Lex` instance for the Old Law grounded in `Ω₀`. -/
def witnessLexVetus : Lex LocusDeFide where
  estOrdinatioRationis := petrusViator.ecclesialBonds.jurisdiction = true
  adBonumCommune       := witnessUniverse.eucharistia = true
  aCuraCommunitatis    := petrusViator.personId ≠ paulusViator.personId
  promulgatio          := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  praecipit            := fun l =>
    l = .articuliFideiSubordinati ∨
    l = .praeceptumDocendiEtDiscendi ∨
    l = .praeceptumMeditandi ∨
    l = .signumMemorialeSensibile

/-- Canonical `Lex` instance for the New Law grounded in `Ω₀`. -/
def witnessLexNova : Lex LocusDeFide where
  estOrdinatioRationis := witnessUniverse = Ω₀
  adBonumCommune       := witnessUniverse.dimensioSust = true
  aCuraCommunitatis    := petrusViator.graceAndHabits.charity = true
  promulgatio          := omega0Ontologia.gradus .speciesEucharisticaSineSubiecto = .speciesSacramentalisSineSubiecto
  praecipit            := fun l => l ≠ .caecitasMentisCulpa

/-- Canonical `II_II_Q14_Q16_DeFideState` witness grounded in `Ω₀`, `petrusViator`, `paulusViator`, and `omega0Ontologia`. -/
def witnessState : II_II_Q14_Q16_DeFideState where
  ip                      := defaultIP
  ordoModalis             := witnessOrdoModalis
  systemaTrinitarium      := witnessSystemaTrinitarium
  qualMalitia             := witnessQualMalitia
  qualIrremissibile       := witnessQualIrremissibile
  qualCulpaVisionis       := witnessQualCulpaVisionis
  distBlasphemiaEtMalitia := { idemRe := fun a b => a = b, differensRatione := fun a b => a ≠ b }
  cognitioHebetudo        := { quodIntelligitur := .essentiaObiecti, quoIntelligitur := .mediumSigniEtEffectus }
  lexVetus                := witnessLexVetus
  lexNova                 := witnessLexNova

  -- q14.a1
  blasphemiaTripliciterAccipitur          := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  bonitasAppropriaturSpirituiSancto       := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  peccatumExMalitiaOpponiturBonitati      := petrusViator.personId ≠ paulusViator.personId
  malitiaExHabituEstGeneralePeccatum      := paulusViator.graceAndHabits.acquiredJustice = false
  malitiaExContemptuEstPeccatumInSpiritum := paulusViator.graceAndHabits.sanctifyingGrace = false

  -- q14.a2
  sexSpeciesConvenienterAssignantur        := witnessUniverse.agents.length > 1
  desperatioEtPraesumptioCircaIudicium     := petrusViator.statusViae = .inVia
  impugnatioVeritatisEtInvidentiaCircaDona := petrusViator.graceAndHabits.infusedVirtues = true
  impoenitentiaEtObstinatioCircaPeccatum   := paulusViator.statusViae = .inVia
  speciesCompletae                         := fun _ => witnessUniverse = Ω₀

  -- q14.a3
  impoenitentiaFinalisIrremissibilisSimpliciter  := (stepMors paulusViator .damnatus).statusViae = .damnatus
  blasphemiaIrremissibilisQuoadPoenam            := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  malitiaExContemptuIrremissibilisSecundumMorbum := (stepActus paulusViator false true).graceAndHabits.charity = false
  divinaMisericordiaPotestSanareExParteMedici    := (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  statusViaePeccatorisInVia                      := paulusViator.statusViae

  -- q14.a4
  malitiaExHabituPraesupponitActusPraecedentes := (stepActus paulusViator true false).graceAndHabits.acquiredJustice = true
  malitiaExContemptuPossibilisAPrincipio       := (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  contemptusAPrincipioVixAcciditInPerfectis    := petrusViator.graceAndHabits.charity = true

  -- q15.a1
  caecitasMentisEstPrivatioPrincipiiVisionis := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  lumenRationisNaturalisNunquamTollitur      := petrusViator.graceAndHabits.synderesis = true ∧ paulusViator.graceAndHabits.synderesis = true
  subtractioGratiaeEstPoenaNonCulpa          := (stepActus petrusViator false true).characters = petrusViator.characters
  aversioVoluntariaMentisEstCulpa            := petrusViator.personId = 1
  impedimentumOrganicumNonEstCulpa           := omega0Ontologia.materiaPrima (.homo paulusViator)
  genusActusAversionisMentis                 := .actusHumanus
  genusActusAmentiaeOrganicae                := .actusHominis

  -- q15.a2
  hebetudoSensusOpponiturAcuitatiPenetrandi := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  caecitasMentisPrivatTotaliterVisum        := omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis
  hebetudoSensusDistinctaACaecitateMentis   := LocusDeFide.hebetudoSensus ≠ LocusDeFide.caecitasMentisCulpa
  utraqueOpponiturDonoIntellectus           := petrusViator ∈ witnessUniverse.agents ∧ paulusViator ∈ witnessUniverse.agents

  -- q15.a3
  perfectioIntellectusExigitAbstractionem    := omega0Ontologia.gradus .angelusMichael = .substantiaSeparataAngelus
  delectatioTactusFixatIntentionem           := omega0Ontologia.inhaerentiaActualis .albedoInhaerens
  luxuriaCausatPraecipueCaecitatemMentis     := LocusDeFide.luxuria ≠ LocusDeFide.gula
  gulaCausatPraecipueHebetudinemSensus       := LocusDeFide.gula ≠ LocusDeFide.luxuria
  abstinentiaEtCastitasDisponuntAdSapientiam := petrusViator.ecclesialBonds.vows = true
  modusCausalitatisDelectationisCircaMentem  := .perSe

  -- q16.a1
  lexPraesupponitSubiectionemRecipientis  := petrusViator.ecclesialBonds.jurisdiction = true
  primaSubiectioDeoEstPerFidem            := omega0Ontologia.gradus .deusActusPurus ≠ omega0Ontologia.gradus (.homo petrusViator)
  fidesPraeambulaSupponiturAntePraecepta  := LocusDeFide.fidesPraeambulaSubiectionis ≠ LocusDeFide.articuliFideiSubordinati
  articuliSubordinatiFideiPraecipiuntur   := petrusViator.characters.baptism = true
  lexVetusTradiditPraeceptaFideiImplicite := paulusViator.characters.baptism = true

  -- q16.a2
  praeceptaScientiaeConvenienterTradita      := witnessUniverse.eucharistia = true
  acceptioScientiaePerDoctrinamEtDisciplinam := petrusViator.characters.orders = some .presbyter
  ususScientiaePerMeditationem               := paulusViator.characters.orders = none
  conservatioScientiaePerSignaSensibilia     := omega0Ontologia.gradus .speciesEucharisticaSineSubiecto = .speciesSacramentalisSineSubiecto
  modusDerivationisSignorumMemorialium       := .determinatio

  -- Disputatio topology (all 9 articles, including non-bijective II-II.q15.a2)
  numObiectiones := fun aid =>
    if aid = id_II_II_q14_a2 then 4
    else if aid = id_II_II_q16_a1 then 5
    else if aid = id_II_II_q16_a2 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q14_a2 then 4
    else if aid = id_II_II_q15_a2 then 0
    else if aid = id_II_II_q16_a1 then 5
    else if aid = id_II_II_q16_a2 then 4
    else 3
  resolvit := fun aid r o m =>
    if aid = id_II_II_q15_a1 ∧ r = 3 ∧ o = 3 then m = .distinguishedSecundumQuid
    else aid ≠ id_II_II_q15_a2 ∧ r = o ∧ m = .refutedPremise
  directeResponsus := fun aid o =>
    aid = id_II_II_q15_a2 ∧ (o = 1 ∨ o = 2 ∨ o = 3)
  estArticulusNonBijectivus := fun aid => aid = id_II_II_q15_a2

/-- Main consistency witness theorem proving `RespondeoBody witnessState`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- doctrina_q14_a1
    refine ⟨rfl, rfl, ?_, rfl, rfl, rfl, ?_, ⟨rfl, rfl⟩, ?_⟩
    · dsimp [witnessState]; decide
    · intro h; cases h
    · intro h; cases h
  · -- doctrina_q14_a2
    refine ⟨⟨by dsimp [witnessState, witnessUniverse]; decide, by dsimp [witnessState, witnessUniverse]; decide⟩,
      by dsimp [witnessState, witnessUniverse]; decide, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · -- doctrina_q14_a3
    refine ⟨rfl, ?_, rfl, rfl, rfl, rfl, ?_, ?_, ?_, ?_⟩
    · intro h; cases h
    · intro h; cases h
    · left; exact ⟨rfl, rfl⟩
    · right; exact ⟨rfl, rfl⟩
    · intro h
      rcases h with ⟨h1, _⟩ | ⟨h1, _⟩ <;>
        simp [ratio_SecundumNaturamMorbi, ratio_QuoadPoenam, ratio_ExParteMedici] at h1
  · -- doctrina_q14_a4
    refine ⟨rfl, ⟨rfl, by dsimp [witnessState, witnessUniverse]; decide⟩, rfl, rfl⟩
  · -- doctrina_q15_a1
    refine ⟨trivial, ⟨rfl, rfl⟩, rfl, rfl, trivial, rfl, rfl, rfl, ?_, ?_, ?_, ?_⟩
    · intro h; cases h
    · left; exact ⟨rfl, rfl⟩
    · intro h; cases h
    · right; exact ⟨rfl, rfl⟩
  · -- doctrina_q15_a2
    refine ⟨rfl, rfl, ?_, ⟨by dsimp [witnessState, witnessUniverse]; decide, by dsimp [witnessState, witnessUniverse]; decide⟩, rfl, rfl⟩
    intro h; cases h
  · -- doctrina_q15_a3
    refine ⟨rfl, rfl, ?_, ?_, rfl, rfl⟩
    · intro h; cases h
    · intro h; cases h
  · -- doctrina_q16_a1
    refine ⟨rfl, ?_, ?_, rfl, rfl, ⟨rfl, rfl, by dsimp [witnessState, witnessLexVetus]; decide, rfl⟩, ⟨rfl, rfl, rfl, rfl⟩, ?_, ?_⟩
    · intro h; cases h
    · intro h; cases h
    · left; rfl
    · intro h
      rcases h with h | h | h | h <;> cases h
  · -- doctrina_q16_a2
    refine ⟨⟨rfl, by dsimp [witnessState, witnessUniverse]; decide⟩, rfl, rfl, rfl, rfl, rfl, ?_, ?_, ?_⟩
    · right; left; rfl
    · right; right; left; rfl
    · right; right; right; rfl
  · -- disputatio_q14_a1
    refine ⟨?_, rfl, ?_, ?_, ?_, ?_⟩ <;>
      simp [witnessState, id_II_II_q14_a1, id_II_II_q14_a2, id_II_II_q15_a1, id_II_II_q15_a2, id_II_II_q16_a1, id_II_II_q16_a2]
  · -- disputatio_q14_a2
    refine ⟨?_, rfl, ?_, ?_, ?_, ?_, ?_⟩ <;>
      simp [witnessState, id_II_II_q14_a2, id_II_II_q15_a1, id_II_II_q15_a2]
  · -- disputatio_q14_a3
    refine ⟨?_, rfl, ?_, ?_, ?_, ?_⟩ <;>
      simp [witnessState, id_II_II_q14_a2, id_II_II_q14_a3, id_II_II_q15_a1, id_II_II_q15_a2, id_II_II_q16_a1, id_II_II_q16_a2]
  · -- disputatio_q14_a4
    refine ⟨?_, rfl, ?_, ?_, ?_, ?_⟩ <;>
      simp [witnessState, id_II_II_q14_a2, id_II_II_q14_a4, id_II_II_q15_a1, id_II_II_q15_a2, id_II_II_q16_a1, id_II_II_q16_a2]
  · -- disputatio_q15_a1
    refine ⟨?_, rfl, ?_, ?_, ?_, ?_⟩ <;>
      simp [witnessState, id_II_II_q14_a2, id_II_II_q15_a1, id_II_II_q15_a2, id_II_II_q16_a1, id_II_II_q16_a2]
  · -- disputatio_q15_a2
    refine ⟨rfl, ?_, rfl, ?_, ?_, ?_, ?_⟩ <;>
      simp [witnessState, id_II_II_q14_a2, id_II_II_q15_a2, id_II_II_q16_a1, id_II_II_q16_a2]
  · -- disputatio_q15_a3
    refine ⟨?_, rfl, ?_, ?_, ?_, ?_⟩ <;>
      simp [witnessState, id_II_II_q14_a2, id_II_II_q15_a1, id_II_II_q15_a2, id_II_II_q15_a3, id_II_II_q16_a1, id_II_II_q16_a2]
  · -- disputatio_q16_a1
    refine ⟨?_, rfl, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
      simp [witnessState, id_II_II_q14_a2, id_II_II_q15_a1, id_II_II_q15_a2, id_II_II_q16_a1]
  · -- disputatio_q16_a2
    refine ⟨?_, rfl, ?_, ?_, ?_, ?_, ?_⟩ <;>
      simp [witnessState, id_II_II_q14_a2, id_II_II_q15_a1, id_II_II_q15_a2, id_II_II_q16_a1, id_II_II_q16_a2]

end FormalSumma.Models.II_II_Q14_Q16_DeFideModel
