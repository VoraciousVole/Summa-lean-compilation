import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q106_Q108_DeLegeNova

/-!
@provenance st_id="I-II.q106.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Virtus", "Lex", "LexNova", "Gratia", "Ratio", "Motus", "LexVetus", "BonumCommune", "SecundumSe", "Determinatio", "Intentio", "Simpliciter", "SecundumQuid", "Possibile", "Beatitudo", "Consilium", "Conveniens", "PerSe", "PerAccidens", "ActusHumanus", "CausaPrincipalis", "CausaInstrumentalis"]
@english_summary "Canonical model instantiation of I_II_Q106_Q108_DeLegeNova grounded in the orthogonal Thomistic universe Ω₀ (petrusViator, paulusViator, omega0Ontologia) proving consistency of RespondeoBody and all 12 article theorems without sorry or vacuous axioms."
-/

namespace FormalSumma.Models.I_II_Q106_Q108_DeLegeNovaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q106_Q108_DeLegeNova
open FormalSumma.Adjudicated.I_II_Q106_Q108_DeLegeNova

/-- Canonical universe witness pinned directly to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity linking `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Non-triviality of domain cardinality (`|D| > 1`): `witnessUniverse` contains at least two
distinct rational agents (`petrusViator ≠ paulusViator`) with distinct grace, character,
and ecclesial-bond ledgers, alongside distinct ontological grades in `omega0Ontologia`.
-/
theorem witness_domain_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia :=
  ⟨omega0_non_trivial_agents, by decide, omega0_non_trivial_entitates.1⟩

/-- Authentic Thomistic *Disputatio* edge predicate for `ST I-II, qq. 106-108` (including non-bijective `I-II.q108.a4`). -/
def authenticDisputatioFlag (id : ArticulusId) (r o : LocusDisputationis) (rel : DisputatioRelatio) : Bool :=
  match id.stId, r, o, rel with
  -- I-II.q106.a1
  | "I-II.q106.a1", .res1, .obj1, .refutedPremise            => true
  | "I-II.q106.a1", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q106.a1", .res3, .obj3, .refutedPremise            => true
  -- I-II.q106.a2
  | "I-II.q106.a2", .res1, .obj1, .refutedPremise            => true
  | "I-II.q106.a2", .res2, .obj2, .refutedPremise            => true
  | "I-II.q106.a2", .res3, .obj3, .refutedPremise            => true
  -- I-II.q106.a3
  | "I-II.q106.a3", .res1, .obj1, .refutedPremise            => true
  | "I-II.q106.a3", .res2, .obj2, .refutedPremise            => true
  | "I-II.q106.a3", .res3, .obj3, .refutedPremise            => true
  -- I-II.q106.a4
  | "I-II.q106.a4", .res1, .obj1, .refutedPremise            => true
  | "I-II.q106.a4", .res2, .obj2, .refutedPremise            => true
  | "I-II.q106.a4", .res3, .obj3, .refutedPremise            => true
  | "I-II.q106.a4", .res4, .obj4, .distinguishedSecundumQuid => true
  -- I-II.q107.a1
  | "I-II.q107.a1", .res1, .obj1, .refutedPremise            => true
  | "I-II.q107.a1", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q107.a1", .res3, .obj3, .refutedPremise            => true
  -- I-II.q107.a2
  | "I-II.q107.a2", .res1, .obj1, .refutedPremise            => true
  | "I-II.q107.a2", .res2, .obj2, .refutedPremise            => true
  | "I-II.q107.a2", .res3, .obj3, .refutedPremise            => true
  | "I-II.q107.a2", .res4, .obj4, .refutedPremise            => true
  -- I-II.q107.a3
  | "I-II.q107.a3", .res1, .obj1, .refutedPremise            => true
  | "I-II.q107.a3", .res2, .obj2, .refutedPremise            => true
  | "I-II.q107.a3", .res3, .obj3, .refutedPremise            => true
  -- I-II.q107.a4
  | "I-II.q107.a4", .res1, .obj1, .refutedPremise            => true
  | "I-II.q107.a4", .res2, .obj2, .refutedPremise            => true
  | "I-II.q107.a4", .res3, .obj3, .refutedPremise            => true
  -- I-II.q108.a1
  | "I-II.q108.a1", .res1, .obj1, .refutedPremise            => true
  | "I-II.q108.a1", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q108.a1", .res3, .obj3, .refutedPremise            => true
  -- I-II.q108.a2
  | "I-II.q108.a2", .res1, .obj1, .refutedPremise            => true
  | "I-II.q108.a2", .res2, .obj2, .refutedPremise            => true
  | "I-II.q108.a2", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q108.a2", .res4, .obj4, .refutedPremise            => true
  -- I-II.q108.a3
  | "I-II.q108.a3", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q108.a3", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q108.a3", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q108.a3", .res4, .obj4, .refutedPremise            => true
  | "I-II.q108.a3", .res5, .obj5, .refutedPremise            => true
  | "I-II.q108.a3", .res6, .obj6, .refutedPremise            => true
  -- I-II.q108.a4 (non-bijective Disputatio: RES_1 addresses OBJ_1..OBJ_4)
  | "I-II.q108.a4", .res1, .obj1, .refutedPremise            => true
  | "I-II.q108.a4", .res1, .obj2, .refutedPremise            => true
  | "I-II.q108.a4", .res1, .obj3, .refutedPremise            => true
  | "I-II.q108.a4", .res1, .obj4, .refutedPremise            => true
  | "I-II.q108.a4", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q108.a4", .res3, .obj3, .refutedPremise            => true
  | "I-II.q108.a4", .res4, .obj4, .distinguishedSecundumQuid => true
  | _, _, _, _ => false

/-- Three-tier Thomistic modality instance grounded in `Ω₀` (`petrusViator ∈ Ω₀.agents`). -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun p => p ∧ Ω₀.eucharistia = false
  necessariumExSuppositione := fun p => p ∧ Ω₀.eucharistia = true
  conveniens                := fun p => p ∧ petrusViator ∈ Ω₀.agents
  possibile                 := fun p => p
  abs_impl_supp             := fun _ ⟨_, h⟩ => Bool.noConfusion h
  supp_impl_poss            := fun _ ⟨hp, _⟩ => hp
  conv_impl_poss            := fun _ ⟨hp, _⟩ => hp

/-- `Ω₀`-grounded witness state instantiating `I_II_Q106_Q108_DeLegeNovaState`. -/
def witnessState : I_II_Q106_Q108_DeLegeNovaState where
  ip := defaultIP
  lexNova := {
    estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
    adBonumCommune       := Ω₀.agents.length > 1
    aCuraCommunitatis    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    promulgatio          := petrusViator ∈ Ω₀.agents
    praecipit            := fun _ => petrusViator.graceAndHabits.charity = true
  }
  lexVetus := {
    estOrdinatioRationis := paulusViator.graceAndHabits.synderesis = true
    adBonumCommune       := Ω₀.agents.length > 1
    aCuraCommunitatis    := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    promulgatio          := paulusViator ∈ Ω₀.agents
    praecipit            := fun _ => paulusViator.statusViae = .inVia
  }
  ordoModalis := witnessOrdoModalis
  disputatioEdge := fun id r o rel =>
    authenticDisputatioFlag id r o rel = true ∧ petrusViator ≠ paulusViator
  -- Q106 a.1
  denominatioAPotissimo :=
    omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  lexNovaEstIndita := {
    simpliciter := fun f => match f with
      | .lexInditaGratiaSpiritusSancti => petrusViator.graceAndHabits.sanctifyingGrace = true
      | .lexScriptaLitteraEvangelii   => paulusViator.graceAndHabits.sanctifyingGrace = true
    secundumQuid := fun _ f => match f with
      | .lexInditaGratiaSpiritusSancti => petrusViator.graceAndHabits.sanctifyingGrace = true
      | .lexScriptaLitteraEvangelii   => Ω₀.eucharistia = true
  }
  -- Q106 a.2
  gratiaEstPrincipaleElementumLegisNovae :=
    petrusViator.graceAndHabits.sanctifyingGrace = true
  iustificatEffective := {
    simpliciter := fun f => match f with
      | .lexInditaGratiaSpiritusSancti => petrusViator.graceAndHabits.sanctifyingGrace = true
      | .lexScriptaLitteraEvangelii   => paulusViator.graceAndHabits.sanctifyingGrace = true
    secundumQuid := fun _ f => match f with
      | .lexInditaGratiaSpiritusSancti => petrusViator.graceAndHabits.sanctifyingGrace = true
      | .lexScriptaLitteraEvangelii   => Ω₀.eucharistia = true
  }
  -- Q106 a.3
  tempusDationis := fun t => match t with
    | .aPrincipioMundi                  => paulusViator.graceAndHabits.infusedVirtues = true
    | .inPlenitudineTemporisPostVeterem => petrusViator.graceAndHabits.infusedVirtues = true
  imperfectumPraeceditPerfectumInEodemSubiecto :=
    paulusViator.graceAndHabits.sanctifyingGrace = false
  homoDebuitCognoscerePropriamInsufficientiam :=
    paulusViator.graceAndHabits.acquiredJustice = false
  -- Q106 a.4
  lexNovaDuratUsqueAdFinemMundi := petrusViator.statusViae = .inVia
  mutabilitasStatusMundi := fun m => match m with
    | .successioAliaLexInVia             => petrusViator = paulusViator
    | .diversitasParticipationisGratiae =>
        petrusViator.graceAndHabits.sanctifyingGrace ≠ paulusViator.graceAndHabits.sanctifyingGrace
  ordinatioDirectaAdFinemUltimum :=
    omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  -- Q107 a.1
  distinctioLegis := {
    simpliciter := fun c => match c with
      | .aliaLexSecundumSpeciemEtFinemProximum => petrusViator ≠ paulusViator
      | .eademLexOmnino                        => petrusViator = paulusViator
    secundumQuid := fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  }
  distinctioRationeEtRe := {
    idemRe           := fun _ _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
    differensRatione := fun _ _ => petrusViator ≠ paulusViator
  }
  lexVetusOrdinatPerTimoremAdSensibilia  := paulusViator.graceAndHabits.charity = false
  lexNovaOrdinatPerCaritatemAdIntelligibilia := petrusViator.graceAndHabits.charity = true
  -- Q107 a.2
  lexNovaImpletVeterem := fun _ => petrusViator.graceAndHabits.infusedVirtues = true
  caeremoniaeVeteresCessantPostImpletionem := Ω₀.eucharistia = true
  -- Q107 a.3
  contineturInVeteri := {
    simpliciter := fun _ => petrusViator = paulusViator
    secundumQuid := fun m _ => match m with
      | .inActu                  => paulusViator.graceAndHabits.sanctifyingGrace = true
      | .inVirtuteUtSemenArborem => paulusViator ∈ Ω₀.agents
  }
  promissioEtFiguraInVeteri := paulusViator ∈ Ω₀.agents
  -- Q107 a.4
  lexNovaGraviorSimpliciter := petrusViator = paulusViator
  difficultasLegisNovae := fun r => match r with
    | .exParteOperumExteriorum         => paulusViator.graceAndHabits.charity = true
    | .exParteActuumInteriorumSineGratia => paulusViator.graceAndHabits.sanctifyingGrace = false
    | .exParteActuumInteriorumCumGratia  => petrusViator.graceAndHabits.sanctifyingGrace = false
  gratiaEtCaritasRedduntLegemSuavem :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧
    petrusViator.graceAndHabits.charity = true
  -- Q108 a.1
  debetPraecipereVelProhibereExterius := fun g => match g with
    | .sacramentaEtPraeceptaMoraliaNecessaria => Ω₀.eucharistia = true
    | .caeremoniaeIndifferentesContingentes   => Ω₀.eucharistia = false
  homoPerSensibiliaManuduciturAdSpiritualia :=
    omega0Ontologia.formaSubstantialis (.homo petrusViator)
  -- Q108 a.2
  sufficientiaOrdinationisExterioris :=
    Ω₀.eucharistia = true ∧ Ω₀.dimensioSust = true
  lexNovaEstLexLibertatis :=
    petrusViator.graceAndHabits.charity = true
  particulariaExternaRelinquunturDeterminationiHumanae :=
    petrusViator.ecclesialBonds.jurisdiction = true
  -- Q108 a.3
  sufficientiaInstitutionisInteriorisInSermoneDomini := fun _ =>
    petrusViator.graceAndHabits.synderesis = true
  lexNovaCohibetMotusInterioresAnimi :=
    petrusViator.graceAndHabits.synderesis = true
  -- Q108 a.4
  praeceptumImportatNecessitatemFinis :=
    petrusViator.characters.baptism = true
  consiliumEstLiberumEtExpeditiusAdPerfectionem := fun _ =>
    petrusViator.ecclesialBonds.vows = true

/-- Proof that the `Ω₀`-grounded `witnessState` satisfies the entire `RespondeoBody` of `ST I-II, qq. 106-108`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ?_, ?_, ?_⟩
  · -- Q106
    refine ⟨?_, ?_, ?_, ?_⟩
    · refine ⟨fun _ => ?_, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩⟩
      exact ⟨⟨rfl, by simp [witnessState, Ω₀], rfl, by simp [witnessState, Ω₀]⟩, rfl, rfl, fun h => Bool.noConfusion h, rfl⟩
    · refine ⟨fun _ => ?_, ⟨⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩⟩⟩
      exact ⟨rfl, rfl, fun h => Bool.noConfusion h, rfl⟩
    · refine ⟨fun _ => ?_, ⟨⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩⟩⟩
      exact ⟨fun h => Bool.noConfusion h, rfl, ⟨rfl, by simp [witnessState, Ω₀]⟩, rfl, rfl⟩
    · refine ⟨fun _ => ?_, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩⟩
      exact ⟨rfl, rfl, omega0_non_trivial_agents, fun h => Bool.noConfusion h⟩
  · -- Q107
    refine ⟨?_, ?_, ?_, ?_⟩
    · refine ⟨fun _ => ?_, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩⟩
      exact ⟨⟨rfl, by simp [witnessState, Ω₀], rfl, by simp [witnessState, Ω₀]⟩, omega0_non_trivial_agents, omega0_non_trivial_agents, rfl, rfl, omega0_non_trivial_agents, rfl, rfl⟩
    · refine ⟨fun _ => ?_, ⟨⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩⟩⟩
      exact ⟨fun _ => rfl, rfl⟩
    · refine ⟨fun _ => ?_, ⟨⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩⟩⟩
      exact ⟨omega0_non_trivial_agents, fun h => Bool.noConfusion h, by simp [witnessState, Ω₀], by simp [witnessState, Ω₀]⟩
    · refine ⟨fun _ => ?_, ⟨⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩⟩⟩
      exact ⟨omega0_non_trivial_agents, fun h => Bool.noConfusion h, rfl, fun h => Bool.noConfusion h, ⟨rfl, rfl⟩⟩
  · -- Q108
    refine ⟨?_, ?_, ?_, ?_⟩
    · refine ⟨fun _ => ?_, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩⟩
      exact ⟨trivial, rfl, fun h => Bool.noConfusion h⟩
    · refine ⟨fun _ => ?_, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩⟩
      exact ⟨⟨rfl, rfl⟩, rfl, rfl⟩
    · refine ⟨fun _ => ?_, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩⟩
      exact ⟨fun _ => rfl, rfl⟩
    · refine ⟨fun _ => ?_, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩, ⟨rfl, omega0_non_trivial_agents⟩⟩
      exact ⟨rfl, ⟨rfl, rfl⟩, fun _ => rfl, fun _ => ⟨rfl, by simp [witnessState, Ω₀]⟩⟩

/-- Aggregate certificate exported for the `Ω₀`-grounded model: all 12 articles hold on `witnessState`. -/
theorem witness_satisfies_all_12 :
    (witnessState.lexNovaEstIndita.simpliciter .lexInditaGratiaSpiritusSancti ∧
      ¬ witnessState.lexNovaEstIndita.simpliciter .lexScriptaLitteraEvangelii) ∧
    witnessState.iustificatEffective.simpliciter .lexInditaGratiaSpiritusSancti ∧
    (¬ witnessState.tempusDationis .aPrincipioMundi ∧
      witnessState.tempusDationis .inPlenitudineTemporisPostVeterem) ∧
    (witnessState.lexNovaDuratUsqueAdFinemMundi ∧
      ¬ witnessState.mutabilitasStatusMundi .successioAliaLexInVia) ∧
    (witnessState.distinctioLegis.simpliciter .aliaLexSecundumSpeciemEtFinemProximum ∧
      witnessState.distinctioLegis.secundumQuid .secundumOrdinemAdUnumFinemUltimum .eademLexOmnino) ∧
    (∀ g : GenusPraeceptiVeteris, witnessState.lexNovaImpletVeterem g) ∧
    (¬ witnessState.contineturInVeteri.simpliciter () ∧
      witnessState.contineturInVeteri.secundumQuid .inVirtuteUtSemenArborem ()) ∧
    (¬ witnessState.lexNovaGraviorSimpliciter ∧ witnessState.gratiaEtCaritasRedduntLegemSuavem) ∧
    (witnessState.debetPraecipereVelProhibereExterius .sacramentaEtPraeceptaMoraliaNecessaria ∧
      ¬ witnessState.debetPraecipereVelProhibereExterius .caeremoniaeIndifferentesContingentes) ∧
    (witnessState.sufficientiaOrdinationisExterioris ∧ witnessState.lexNovaEstLexLibertatis) ∧
    (∀ a : AspectusFormationisInterioris,
      witnessState.sufficientiaInstitutionisInteriorisInSermoneDomini a) ∧
    (witnessState.praeceptumImportatNecessitatemFinis ∧
      ∀ c : GenusConsiliiEvangelici,
        witnessState.consiliumEstLiberumEtExpeditiusAdPerfectionem c) :=
  thm_cluster_all_12 witnessState witness_satisfies_body

end FormalSumma.Models.I_II_Q106_Q108_DeLegeNovaModel
