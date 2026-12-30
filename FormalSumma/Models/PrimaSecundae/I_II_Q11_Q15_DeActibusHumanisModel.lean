import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q11_Q15_DeActibusHumanis

/-!
@provenance st_id="I-II.q11.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fruitio", "UltimusFinis", "Beatitudo", "Intentio", "Electio", "Consilium", "Consensus", "Ratio", "Imperium", "Motus", "Natura", "Possibile", "Habitus", "Substantia", "Esse", "Simpliciter", "SecundumQuid", "SecundumSe", "PerSe"]
@english_summary "Faithful canonical model witness for cluster I_II_Q11_Q15_DeActibusHumanis (ST I-II, qq. 11-15) grounded in Ω₀, petrusViator, paulusViator, and omega0Ontologia, proving RespondeoBody witnessState and non-triviality (|D| > 1)."
-/

namespace FormalSumma.Models.I_II_Q11_Q15_DeActibusHumanisModel

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q11_Q15_DeActibusHumanis
open FormalSumma.Adjudicated.I_II_Q11_Q15_DeActibusHumanis
open FormalSumma.Models

/-- Canonical Thomistic universe witness `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity equating `witnessUniverse` to `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Non-triviality of domain `D`: `Ω₀` contains at least two distinct rational agents
(`petrusViator ≠ paulusViator`, `|D| > 1`) and distinct ontological grades in `omega0Ontologia`.
-/
theorem witness_domain_non_trivial :
    petrusViator ≠ paulusViator ∧
    witnessUniverse.agents.length > 1 ∧
    omega0Ontologia.gradus (.homo petrusViator) ≠ omega0Ontologia.gradus .panisSubstantia := by
  refine ⟨omega0_non_trivial_agents, ?_, ?_⟩
  · decide
  · simp [omega0Ontologia, gradusOf]

/-- Canonical `OrdoModalis` grounded in `Ω₀` separating absolute necessity, suppositional necessity, fittingness, and possibility. -/
def witnessModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p ∧ petrusViator ∈ Ω₀.agents
  conveniens                := fun p => p ∧ paulusViator ∈ Ω₀.agents
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h.1
  conv_impl_poss            := fun _ h => h.1

/-- Exact many-to-many *Disputatio* edge table across all 25 articles of `ST I-II, qq. 11-15`. -/
def witnessDisputatioBool (st : String) (src dst : LocusDisputationis) (rel : DisputatioRelatio) : Bool :=
  match st, src, dst, rel with
  | "I-II.q11.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q11.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q11.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q11.a2", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q11.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q11.a2", .res3, .obj3, .refutedPremise => true
  | "I-II.q11.a2", .res4, .sc1,  .qualifiedSedContra => true
  | "I-II.q11.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q11.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q11.a3", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q11.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q11.a4", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q11.a4", .res3, .obj3, .refutedPremise => true
  | "I-II.q12.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q12.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q12.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q12.a1", .res4, .obj4, .distinguishedSecundumQuid => true
  | "I-II.q12.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q12.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q12.a2", .res3, .obj3, .refutedPremise => true
  | "I-II.q12.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q12.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q12.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q12.a4", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q12.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q12.a4", .res3, .obj3, .refutedPremise => true
  | "I-II.q12.a5", .res1, .obj1, .refutedPremise => true
  | "I-II.q12.a5", .res2, .obj2, .refutedPremise => true
  | "I-II.q12.a5", .res3, .obj3, .refutedPremise => true
  | "I-II.q13.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q13.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q13.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q13.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q13.a2", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q13.a2", .res3, .obj3, .refutedPremise => true
  | "I-II.q13.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q13.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q13.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q13.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q13.a4", .res3, .obj3, .refutedPremise => true
  | "I-II.q13.a5", .res1, .obj1, .refutedPremise => true
  | "I-II.q13.a5", .res2, .obj2, .refutedPremise => true
  | "I-II.q13.a5", .res3, .obj3, .refutedPremise => true
  | "I-II.q13.a6", .res1, .obj1, .refutedPremise => true
  | "I-II.q13.a6", .res2, .obj2, .distinguishedSecundumQuid => true
  | "I-II.q13.a6", .res3, .obj3, .refutedPremise => true
  | "I-II.q14.a1", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q14.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q14.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q14.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q14.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q14.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q14.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q14.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q14.a3", .res4, .obj4, .distinguishedSecundumQuid => true
  | "I-II.q14.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q14.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q14.a4", .res3, .obj3, .refutedPremise => true
  | "I-II.q14.a5", .res1, .obj1, .refutedPremise => true
  | "I-II.q14.a5", .res2, .obj2, .refutedPremise => true
  | "I-II.q14.a5", .res3, .obj3, .refutedPremise => true
  | "I-II.q14.a6", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q14.a6", .res2, .obj2, .refutedPremise => true
  | "I-II.q14.a6", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q15.a1", .res1, .obj1, .refutedPremise => true
  | "I-II.q15.a1", .res2, .obj2, .refutedPremise => true
  | "I-II.q15.a1", .res3, .obj3, .refutedPremise => true
  | "I-II.q15.a2", .res1, .obj1, .refutedPremise => true
  | "I-II.q15.a2", .res2, .obj2, .refutedPremise => true
  | "I-II.q15.a2", .res3, .obj3, .refutedPremise => true
  | "I-II.q15.a3", .res1, .obj1, .refutedPremise => true
  | "I-II.q15.a3", .res2, .obj2, .refutedPremise => true
  | "I-II.q15.a3", .res3, .obj3, .refutedPremise => true
  | "I-II.q15.a4", .res1, .obj1, .refutedPremise => true
  | "I-II.q15.a4", .res2, .obj2, .refutedPremise => true
  | "I-II.q15.a4", .res3, .obj3, .refutedPremise => true
  | _, _, _, _ => false

/--
Canonical witness state for `I_II_Q11_Q15_DeActibusHumanisState` grounded in
`Ω₀`, `petrusViator`, `paulusViator`, and `omega0Ontologia`.
-/
def witnessState : I_II_Q11_Q15_DeActibusHumanisState where
  ip := defaultIP
  modalis := witnessModalis
  disputatioEdge := fun art src dst rel => witnessDisputatioBool art.stId src dst rel = true
  -- Q11: Fruitio
  fruitioPertinetAdAmoremEtDelectationem := petrusViator.graceAndHabits.charity = true ∧ paulusViator.graceAndHabits.synderesis = true
  bonumEtFinisEstObiectumAppetitus := omega0Ontologia.gradus (.homo petrusViator) = .substantiaCompositaRationalis
  fruitioEstActusPotentiae := fun p => p = .voluntasAppetitusRationalis ∧ petrusViator ∈ Ω₀.agents
  fruitioCreaturae :=
    { simpliciter  := fun c => c = .creaturaRationalis ∧ petrusViator ≠ paulusViator
      secundumQuid := fun m c => (m = .perfecte ∧ c = .creaturaRationalis) ∨ (m = .imperfecte ∧ c = .animalBrutum) }
  cognoscitUniversalemRationemFinis := fun c => c = .creaturaRationalis ∧ omega0Ontologia.formaSubstantialis (.homo petrusViator)
  imperatSibimetAdFinem := fun c => c = .creaturaRationalis ∧ petrusViator.statusViae = .inVia
  fruitioFinis :=
    { simpliciter  := fun o => o = .ultimusFinisBeatitudo ∧ omega0Ontologia.esseIdemCumEssentia .deusActusPurus
      secundumQuid := fun m o => m = .imperfecte ∧ o = .finisMedius }
  voluntasQuiescitSimpliciterInUltimoFine := Ω₀.agents.length > 1
  fruitioHabitualis :=
    { simpliciter  := fun mp => mp = .realiterInRe ∧ petrusViator ∈ Ω₀.agents
      secundumQuid := fun m mp => (m = .perfecte ∧ mp = .realiterInRe) ∨ (m = .imperfecte ∧ mp = .inIntentioneTantum) }
  -- Q12: Intentio
  intentioEstActusProprieVoluntatis := petrusViator ∈ Ω₀.agents
  intentioEstActusProprieIntellectus := petrusViator = paulusViator
  intentioPraesupponitOrdinationemRationis := petrusViator.graceAndHabits.synderesis = true
  voluntasMovetAliasViresAdFinem := paulusViator.graceAndHabits.synderesis = true
  intentioPotestEsseFinis := fun o => o = .ultimusFinisBeatitudo ∨ o = .finisMedius
  nonTantumUltimiFinisIntentio := paulusViator ∈ Ω₀.agents
  potestSimulDuoIntendere := fun m => m = .ordinataAdInvicem ∨ m = .nonOrdinataAdInvicem
  meliusQuodAdPluraValetEligitur := Ω₀.eucharistia = true
  motusVoluntatisEstUnusIdemque := fun m => m = .propterFinem ∧ petrusViator ≠ paulusViator
  finisEstRatioVolendiMedia := Ω₀.dimensioSust = true
  intentioBrutorum :=
    { simpliciter  := fun c => c = .creaturaRationalis
      secundumQuid := fun m c => m = .imperfecte ∧ c = .animalBrutum }
  -- Q13: Electio
  electioEstSubstantialiterVoluntatis := petrusViator.personId = 1
  electioEstMaterialiterVoluntatis := paulusViator.personId = 2
  electioEstFormaliterRationis := omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis
  substantiaActusEstUtMateriaRespectuOrdinis := omega0Ontologia.materiaPrima (.homo petrusViator)
  electioConvenitCreaturae := fun c => c = .creaturaRationalis
  appetitusSensitivusDeterminatusAdUnum := omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  voluntasIndeterminataRespectuParticularium := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  electioCaditSuper := fun o => o = .eaQuaeSuntAdFinem ∨ o = .finisMedius
  finisUtSicEstPrincipiumNonConclusio := petrusViator.statusViae = .inVia
  electioEstOperabilium := fun g => g = .eaQuaePerNosAguntur
  electioSemperEstHumanorumActuum := paulusViator.statusViae = .inVia
  electioSolumPossibilium := Ω₀.agents.length = 2
  electioCaditInImpossibile := EntitasUniversi.deusActusPurus = EntitasUniversi.panisSubstantia
  impossibilisConclusioNonSequiturExPossibili := EntitasUniversi.albedoInhaerens ≠ EntitasUniversi.speciesEucharisticaSineSubiecto
  electioMediaPossibiliaProponit := petrusViator ≠ paulusViator
  homoLibereEligit := petrusViator ∈ Ω₀.agents ∧ paulusViator ∈ Ω₀.agents
  homoExNecessitateEligit := petrusViator = paulusViator
  homoExNecessitateVultBeatitudinem := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  ratioApprehenditDefectumInBonisParticularibus := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  -- Q14: Consilium
  consiliumEstInquisitioRationis := paulusViator ∈ Ω₀.agents
  electioConsequiturIudiciumConsilii := petrusViator.characters.baptism = true
  actionesSuntCircaSingulariaContingentiaIncerta := paulusViator.characters.baptism = true
  consiliumCaditSuper := fun o => o = .eaQuaeSuntAdFinem ∨ o = .finisMedius
  finisUtPrincipiumSupponiturInConsilio := petrusViator.graceAndHabits.acquiredJustice = true
  consiliumEstOperabilium := fun g => g = .eaQuaePerNosAguntur ∨ g = .artesConiecturalesEtDubia
  consiliumPertinetAdContingentiaSingularia := petrusViator.statusViae = .inVia
  consiliumDeOmnibusQuaeAguntur := petrusViator = paulusViator
  consiliumExcluditResParvasEtDeterminatasArtes := omega0Ontologia.gradus (.homo petrusViator) ≠ .actusPurusDeus
  consiliumAdmittitArtesConiecturalesEtDubia := paulusViator.graceAndHabits.synderesis = true
  consiliumProceditOrdine := fun ord => ord = .resolutoriusAbIntentoAdAgendum
  finisEstPriorInIntentionePosteriusInEsse := petrusViator.personId < paulusViator.personId
  consiliumEstFinitumInActu := fun _ => Ω₀.agents.length = 2
  consiliumProceditInInfinitumInActu := petrusViator = paulusViator
  consiliumPotestEsseInfinitumPotentia := petrusViator ≠ paulusViator
  -- Q15: Consensus
  consensusEstActusPotentiae := fun p => p = .voluntasAppetitusRationalis
  consensusImportatApplicationemAppetitusCumComplacentia := petrusViator.graceAndHabits.charity = true
  consensusProprieConvenit := fun c => c = .creaturaRationalis
  brutaNonHabentPotestatemApplicandiMotum := omega0Ontologia.gradus .panisSubstantia = .substantiaCorporeaBruta
  consensusProprieCaditSuper := fun o => o = .eaQuaeSuntAdFinem
  applicatioAppetitusAdFinemEstSimplexVoluntas := petrusViator.graceAndHabits.infusedVirtues = true
  consensusPraesupponitDeterminationemConsilii := petrusViator.graceAndHabits.sanctifyingGrace = true
  consensusInActumPertinetAd := fun p => p = .ratioSuperior
  finalisSententiaPertinetAdRationemSuperiorem := petrusViator.ecclesialBonds.jurisdiction = true
  ratioSuperiorIncluditVoluntatemInConsensu := petrusViator ∈ Ω₀.agents

/-- Verification that `witnessState` satisfies every article clause of `RespondeoBody`. -/
theorem witness_satisfies_body : RespondeoBody witnessState := by
  refine ⟨defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_⟩
  · -- Q11Body
    refine ⟨?_, ?_, ?_, ?_⟩
    · refine ⟨fun _ => ?_, ⟨rfl, rfl, rfl⟩⟩
      refine ⟨⟨rfl, rfl⟩, rfl, ⟨rfl, ?_⟩, ?_⟩
      · exact List.Mem.head _
      · rintro ⟨h, _⟩
        exact PotentiaAnimae.noConfusion h
    · refine ⟨⟨rfl, omega0_non_trivial_agents⟩, Or.inl ⟨rfl, rfl⟩, ?_, Or.inr ⟨rfl, rfl⟩,
              ?_, ?_, ?_, ⟨rfl, trivial⟩, ?_, ⟨rfl, rfl⟩, ?_, rfl, rfl, rfl, rfl⟩
      · rintro ⟨h, _⟩; exact GradusCreaturae.noConfusion h
      · rintro ⟨h, _⟩; exact GradusCreaturae.noConfusion h
      · rintro (⟨_, h⟩ | ⟨_, h⟩) <;> exact GradusCreaturae.noConfusion h
      · rintro (⟨_, h⟩ | ⟨_, h⟩) <;> exact GradusCreaturae.noConfusion h
      · rintro ⟨h, _⟩; exact GradusCreaturae.noConfusion h
      · rintro ⟨h, _⟩; exact GradusCreaturae.noConfusion h
    · refine ⟨fun _ => ⟨⟨rfl, rfl⟩, ?_⟩, ?_, ⟨rfl, rfl⟩, ?_, ?_, rfl, rfl, rfl⟩
      · exact Nat.lt_succ_self 1
      · rintro ⟨h, _⟩; exact ObiectumFinis.noConfusion h
      · rintro ⟨h, _⟩; exact ObiectumFinis.noConfusion h
      · rintro ⟨_, h⟩; exact ObiectumFinis.noConfusion h
    · refine ⟨⟨rfl, List.Mem.head _⟩, Or.inl ⟨rfl, rfl⟩, ?_, Or.inr ⟨rfl, rfl⟩, rfl, rfl, rfl⟩
      rintro ⟨h, _⟩; exact ModusPossessionisFinis.noConfusion h
  · -- Q12Body
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · refine ⟨fun _ => ⟨List.Mem.head _, omega0_non_trivial_agents, rfl, rfl⟩, rfl, rfl, rfl, rfl⟩
    · refine ⟨Or.inl rfl, Or.inr rfl, ?_, ⟨rfl, rfl, rfl⟩⟩
      exact List.Mem.tail _ (List.Mem.head _)
    · exact ⟨Or.inl rfl, Or.inr rfl, rfl, ⟨rfl, rfl, rfl⟩⟩
    · refine ⟨fun _ => ⟨⟨rfl, omega0_non_trivial_agents⟩, ?_, rfl⟩, rfl, rfl, rfl⟩
      rintro ⟨h, _⟩; exact ModusMotusVoluntatis.noConfusion h
    · refine ⟨rfl, ?_, ⟨rfl, rfl⟩, ⟨rfl, rfl, rfl⟩⟩
      intro h; exact GradusCreaturae.noConfusion h
  · -- Q13Body
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · refine ⟨fun _ => ⟨rfl, rfl, rfl, trivial⟩, ⟨rfl, rfl, rfl⟩⟩
    · refine ⟨rfl, ?_, rfl, ?_, rfl, rfl, rfl⟩
      · intro h; exact GradusCreaturae.noConfusion h
      · intro h; exact EntitasUniversi.noConfusion h
    · refine ⟨Or.inl rfl, Or.inr rfl, ?_, rfl, rfl, rfl⟩
      rintro (h | h) <;> exact ObiectumFinis.noConfusion h
    · refine ⟨rfl, ?_, rfl, ⟨rfl, rfl, rfl⟩⟩
      intro h; exact GenusOperabilis.noConfusion h
    · refine ⟨fun _ => ⟨rfl, omega0_non_trivial_entitates.1, omega0_non_trivial_entitates.2,
              fun h => ⟨h, List.Mem.head _⟩⟩, omega0_non_trivial_agents, ⟨rfl, rfl, rfl⟩⟩
    · refine ⟨fun _ => ⟨⟨List.Mem.head _, List.Mem.tail _ (List.Mem.head _)⟩,
              omega0_non_trivial_agents, rfl, ?_⟩, rfl, rfl, rfl⟩
      intro h; exact EntitasUniversi.noConfusion h
  · -- Q14Body
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · refine ⟨fun _ => ⟨List.Mem.tail _ (List.Mem.head _), rfl, rfl⟩, rfl, rfl, rfl⟩
    · refine ⟨Or.inl rfl, Or.inr rfl, ?_, rfl, rfl, rfl⟩
      rintro (h | h) <;> exact ObiectumFinis.noConfusion h
    · refine ⟨Or.inl rfl, ?_, rfl, rfl, rfl, rfl, rfl⟩
      rintro (h | h) <;> exact GenusOperabilis.noConfusion h
    · refine ⟨omega0_non_trivial_agents, ?_, rfl, ?_, Or.inr rfl, ⟨rfl, rfl, rfl⟩⟩
      · intro h; exact GradusEntis.noConfusion h
      · rintro (h | h) <;> exact GenusOperabilis.noConfusion h
    · refine ⟨fun _ => ⟨rfl, ?_, ?_⟩, ⟨rfl, rfl, rfl⟩⟩
      · intro h; exact OrdoProcessusConsilii.noConfusion h
      · exact Nat.lt_succ_self 1
    · refine ⟨fun _ => ⟨rfl, rfl, omega0_non_trivial_agents, omega0_non_trivial_agents⟩,
              rfl, rfl, rfl⟩
  · -- Q15Body
    refine ⟨?_, ?_, ?_, ?_⟩
    · refine ⟨fun _ => ⟨rfl, ?_, rfl⟩, ⟨rfl, rfl, rfl⟩⟩
      intro h; exact PotentiaAnimae.noConfusion h
    · refine ⟨rfl, ?_, rfl, ⟨rfl, rfl, rfl⟩⟩
      intro h; exact GradusCreaturae.noConfusion h
    · refine ⟨rfl, ?_, rfl, rfl, ⟨rfl, rfl, rfl⟩⟩
      intro h; exact ObiectumFinis.noConfusion h
    · refine ⟨fun _ => ⟨rfl, ?_, rfl, List.Mem.head _⟩, ⟨rfl, rfl, rfl⟩⟩
      intro h; exact ParsRationis.noConfusion h

end FormalSumma.Models.I_II_Q11_Q15_DeActibusHumanisModel
