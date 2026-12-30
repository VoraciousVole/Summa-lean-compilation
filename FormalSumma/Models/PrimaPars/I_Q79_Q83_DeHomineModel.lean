import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaPars.I_Q79_Q83_DeHomine

/-!
@provenance st_id="I.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "PotentiaActiva", "PotentiaPassiva", "Ratio", "Synderesis", "Conscientia", "Appetitus", "Sensualitas", "Voluntas", "LiberumArbitrium", "Electio", "Beatitudo", "Simpliciter", "SecundumQuid", "ActusPurus", "Essentia", "Esse", "Imperium", "Voluntarium"]
@english_summary "Canonical Ω₀ witness model for ST I, qq. 79-83 (I_Q79_Q83_DeHomine, 27 articles). Instantiates I_Q79_Q83_DeHomineState directly over EntitasUniversi, petrusViator, paulusViator, and omega0Ontologia, proving RespondeoBody satisfiability and non-trivial domain cardinality (|D| > 1)."
-/

namespace FormalSumma.Models.I_Q79_Q83_DeHomineModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_Q79_Q83_DeHomine
open FormalSumma.Adjudicated.I_Q79_Q83_DeHomine

/-- Canonical universe witness fixed to the orthogonal Thomistic product universe `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Certifies that `witnessUniverse` equals `Ω₀` definitionally. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Certifies `|D| > 1` for the `Ω₀`-grounded carrier: `petrusViator` and `paulusViator` are distinct
rational agents, inducing distinct `EntitasUniversi.homo` inhabitants alongside distinct
ontological grades (`actusPurusDeus` vs. `substantiaCorporeaBruta`).
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧
    EntitasUniversi.homo petrusViator ≠ EntitasUniversi.homo paulusViator ∧
    EntitasUniversi.deusActusPurus ≠ EntitasUniversi.panisSubstantia ∧
    witnessUniverse.agents.length = 2 := by
  refine ⟨omega0_non_trivial_agents, ?_, omega0_non_trivial_entitates.1, rfl⟩
  intro h
  injection h with hEq
  exact omega0_non_trivial_agents hEq

/-- Modal ordering witness separating suppositional necessity from absolute necessity. -/
def witnessOrdoModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Real-vs-conceptual distinction table over `FaciesPotentiae` matching `ST I, qq. 79-83`. -/
def witnessDistinctioFacierum : DistinctioReEtRatione FaciesPotentiae where
  idemRe := fun a b =>
    a = b ∨
    (a = .memoriaIntellectiva ∧ b = .intellectusPossibilis) ∨
    (a = .intellectusPossibilis ∧ b = .memoriaIntellectiva) ∨
    (a = .ratio ∧ b = .intellectusPossibilis) ∨
    (a = .intellectusPossibilis ∧ b = .ratio) ∨
    (a = .ratioSuperior ∧ b = .ratioInferior) ∨
    (a = .ratioInferior ∧ b = .ratioSuperior) ∨
    (a = .intellectusSpeculativus ∧ b = .intellectusPracticus) ∨
    (a = .intellectusPracticus ∧ b = .intellectusSpeculativus) ∨
    (a = .sensualitas ∧ b = .appetitusSensitivus) ∨
    (a = .appetitusSensitivus ∧ b = .sensualitas) ∨
    (a = .liberumArbitrium ∧ b = .voluntas) ∨
    (a = .voluntas ∧ b = .liberumArbitrium)
  differensRatione := fun a b => a ≠ b

/--
Canonical `Ω₀`-grounded witness state instantiating `I_Q79_Q83_DeHomineState` over
`EntitasUniversi`, `omega0Ontologia`, `petrusViator`, and `paulusViator`.
The canonical `substantiaCorporeaBruta` entity `EntitasUniversi.panisSubstantia` occupies the
non-rational corporeal slot required by `ontologia.gradus animalBrutum = substantiaCorporeaBruta`.
-/
def witnessState : FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.I_Q79_Q83_DeHomineState where
  ip := defaultIP
  U := EntitasUniversi
  ontologia := omega0Ontologia
  ordoModalis := witnessOrdoModalis
  distinctioFacierum := witnessDistinctioFacierum
  deus := .deusActusPurus
  animaHumana := .homo petrusViator
  animaHumanaAltera := .homo paulusViator
  animalBrutum := .panisSubstantia
  intellectusAgensProprius := fun e => e
  statusInAnima := fun f => match f with
    | .intelligentia => .actus
    | .conscientia   => .actus
    | .synderesis    => .habitusNaturalis
    | _              => .potentia
  estPotentiaDistincta := fun a b =>
    (a = .appetitusSensitivus ∧ b = .voluntas) ∨
    (a = .concupiscibilis ∧ b = .irascibilis)
  ratioPotentiae := fun f => match f with
    | .intellectusPossibilis   => ⟨"ratioIntelligendi"⟩
    | .ratio                   => ⟨"ratioDiscurrendi"⟩
    | .ratioSuperior           => ⟨"ratioAeternorum"⟩
    | .ratioInferior           => ⟨"ratioTemporalium"⟩
    | .intellectusSpeculativus => ⟨"ratioVeri"⟩
    | .intellectusPracticus    => ⟨"ratioOperis"⟩
    | .liberumArbitrium        => ⟨"ratioElectionis"⟩
    | _                        => ⟨"ratioVoluntatis"⟩
  passivitasIntellectus := {
    simpliciter  := fun _ => False
    secundumQuid := fun r e => r = .receptioPerfectivaSineCorruptione ∧ e ≠ .deusActusPurus
  }
  intellectusAgensIntrinsicus := {
    simpliciter  := fun _ => False
    secundumQuid := fun r e =>
      (r = .causaUniversalisSeparataDeus ∧ e = .deusActusPurus) ∨
      (r = .virtusParticipataInAnima ∧ ∃ s, e = .homo s)
  }
  memoriaInIntellectu := {
    simpliciter  := fun _ => False
    secundumQuid := fun r e =>
      r = .conservatioSpecierumIntelligibilium ∧ ∃ s, e = .homo s
  }
  obedientiaSensitivaRationi := {
    simpliciter  := fun f => f = .concupiscibilis ∨ f = .irascibilis
    secundumQuid := fun r f => r = .resistentiaPropria ∧ (f = .concupiscibilis ∨ f = .irascibilis)
  }
  eminentiaVoluntatisSupraIntellect := {
    simpliciter  := fun _ => False
    secundumQuid := fun r e =>
      r = .comparatioAdObiectumSuperiusUtDeus ∧ ∃ s, e = .homo s
  }
  divisioIrascConcInVoluntate := {
    simpliciter  := fun _ => False
    secundumQuid := fun r e => r = .metaphoriceDictum ∧ ∃ s, e = .homo s
  }
  imperiumRationis := fun _ => .politicusEtRegalis
  necessitasVoluntatis := fun g => g = .naturalisFinis
  movetPotentiam := fun a b m =>
    (a = .intellectusPossibilis ∧ b = .voluntas ∧ m = .perModumFinisEtSpecificationis) ∨
    (a = .voluntas ∧ b = .intellectusPossibilis ∧ m = .perModumAgentisEtExercitii)
  modusIudiciiHominis := .iudiciumRationisCollativum
  modusIudiciiAnimalis := .iudiciumNaturaleInstinctus
  genusActusElectionis := GenusActus.actusHumanus
  hasObjection := fun a o => o.toNat ≤ (disputatioOf a).objectionCount
  hasSedContra := fun a s => s.toNat ≤ (disputatioOf a).sedContraCount
  hasReply := fun a r => r.toNat ≤ (disputatioOf a).replyCount
  replyResolves := fun a r t m => (r, t, m) ∈ (disputatioOf a).replyMappings
  directRespondeoResolves := fun a o => o ∈ (disputatioOf a).directRespObjs
  inDeoIntellectusEstEssentia := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  inAnimaIntellectusEstEssentia := omega0Ontologia.esseIdemCumEssentia (.homo petrusViator)
  intellectusPossibilisInPotentiaAdIntellig := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  resMaterialesInPotentiaIntelligibiles := omega0Ontologia.materiaPrima .panisSubstantia
  habetIntellectumAgentem := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  abstractioExPhantasmatibus := omega0Ontologia.formaSubstantialis .panisSubstantia
  intellectusAgensUnusOmnium := petrusViator = paulusViator
  memoriaInIntellectuConservatSpecies := omega0Ontologia.formaSubstantialis (.homo paulusViator)
  memoriaIntellectivaApprehenditPraeteritum := omega0Ontologia.aptitudoAdSubiectum (.homo petrusViator)
  speculativusOrdinaturAdVerum := petrusViator.graceAndHabits.synderesis = true
  practicusOrdinaturAdOpus := paulusViator.graceAndHabits.synderesis = true
  synderesisPrincipiaPracticaNaturalia :=
    petrusViator.graceAndHabits.synderesis = true ∧ paulusViator.graceAndHabits.synderesis = true
  conscientiaApplicatScientiamAdActum := petrusViator.statusViae = .inVia
  appetitusElicitusSequiturApprehensionem := paulusViator.statusViae = .inVia
  appetitusTenditInRemInSe := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  appetitusEstPotentiaCognitiva := omega0Ontologia.esseIdemCumEssentia (.homo paulusViator)
  bonumSensibileObiectumAppetitusSensitivi := omega0Ontologia.materiaPrima (.homo petrusViator)
  bonumUniversaleObiectumVoluntatis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  sensualitasAppetitivaTantum := omega0Ontologia.materiaPrima (.homo paulusViator)
  sensualitasEstPotentiaCognitiva := omega0Ontologia.inhaerentiaActualis (.homo petrusViator)
  bonumSensibileObiectumConcupiscibilis := omega0Ontologia.materiaPrima .panisSubstantia
  bonumArduumObiectumIrascibilis := omega0Ontologia.habetPotentiamPass (.homo paulusViator)
  obedientiaCorporalisExigeOrganum := fun C =>
    C.corpusCaelesteIncorruptibile ∧ C.motusOrbiumCaelestium ∧ C.elementaQuattuorLocusNat
  voluntasVultFinemUltimumExNecessitate := witnessUniverse.eucharistia = true
  necessitasFinisExSuppositione := witnessUniverse.dimensioSust = true
  voluntasVultOmniaExNecessitate := omega0Ontologia.esseIdemCumEssentia .panisSubstantia
  bonumParticulareSineConnexioneNecessaria := omega0Ontologia.habetPotentiamPass .panisSubstantia
  bonumParticulareNecessitateAbsoluta := omega0Ontologia.esseIdemCumEssentia .panisSubstantia
  homoHabetLiberumArbitrium := omega0Ontologia.formaSubstantialis (.homo petrusViator)
  animalBrutumHabetLiberumArbitrium := omega0Ontologia.esseIdemCumEssentia .panisSubstantia
  liberumArbitriumEssentialiterAppetitivum := omega0Ontologia.habetPotentiamPass (.homo petrusViator)
  liberumArbitriumEstCognitivum := omega0Ontologia.inhaerentiaActualis (.homo paulusViator)
  liberumArbitriumPraesupponitConsilium := petrusViator.statusViae = .inVia
  electioActusPropriusLiberiArbitrii := paulusViator.statusViae = .inVia

/-- Grounding lemma: the two human-soul inhabitants of `witnessState` are distinct `Ω₀` agents. -/
theorem witnessState_distinct_souls :
    witnessState.animaHumana ≠ witnessState.animaHumanaAltera :=
  witness_non_trivial_domain.2.1

/-- Grounding lemma: `witnessState` carries `omega0Ontologia` over `EntitasUniversi`. -/
theorem witnessState_uses_omega0 :
    witnessState.U = EntitasUniversi ∧
    witnessState.ontologia = omega0Ontologia :=
  ⟨rfl, rfl⟩

/-- Fast kernel-decidable coverage lemma for all 27 articles in `disputatioOf`. -/
private theorem witness_disputatio_cover (a : ArticulusCluster) (o : ObjectionTag) :
    o.toNat ≤ (disputatioOf a).objectionCount →
    (∃ r m, r.toNat ≤ (disputatioOf a).replyCount ∧ (r, .obj o, m) ∈ (disputatioOf a).replyMappings) ∨
    o ∈ (disputatioOf a).directRespObjs := by
  intro hO
  cases a <;> cases o <;>
    first
    | exact absurd hO (by decide)
    | exact Or.inr (by decide)
    | exact Or.inl ⟨.res1, .refutedPremise, by decide, by decide⟩
    | exact Or.inl ⟨.res1, .distinguishedSecundumQuid, by decide, by decide⟩
    | exact Or.inl ⟨.res2, .refutedPremise, by decide, by decide⟩
    | exact Or.inl ⟨.res2, .distinguishedSecundumQuid, by decide, by decide⟩
    | exact Or.inl ⟨.res3, .refutedPremise, by decide, by decide⟩
    | exact Or.inl ⟨.res3, .distinguishedSecundumQuid, by decide, by decide⟩
    | exact Or.inl ⟨.res4, .refutedPremise, by decide, by decide⟩
    | exact Or.inl ⟨.res4, .distinguishedSecundumQuid, by decide, by decide⟩
    | exact Or.inl ⟨.res5, .refutedPremise, by decide, by decide⟩

/--
@provenance st_id="I.q79.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Intellectus", "Voluntas", "LiberumArbitrium", "Simpliciter", "SecundumQuid"]
@english_summary "Proves that the Ω₀-grounded witnessState jointly satisfies ImplicitPremisesActive, DisputatioWellFormed (including non-bijective I.q82.a5), and all doctrinal bundles for ST I, qq. 79-83."
-/
theorem witness_satisfies_body :
    FormalSumma.Adjudicated.I_Q79_Q83_DeHomine.RespondeoBody witnessState := by
  refine ⟨defaultIP_conjunction, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- DisputatioWellFormed
    refine ⟨witness_disputatio_cover, (fun _ _ _ _ => Iff.rfl), (fun _ _ => Iff.rfl),
      (fun _ _ => Iff.rfl), (fun _ _ => Iff.rfl), (fun _ _ => Iff.rfl), ?_⟩
    refine ⟨(by show 1 ≤ 3; decide), (by show 2 ≤ 3; decide), (by show 3 ≤ 3; decide),
      (by show 1 ≤ 1; decide), (by show 1 ≤ 2; decide), (by show 2 ≤ 2; decide),
      (by show ¬ 3 ≤ 2; decide),
      List.Mem.head _,
      List.Mem.tail _ (List.Mem.head _),
      List.Mem.head _,
      (by intro h; cases List.mem_cons.mp h with | inl h1 => cases h1 | inr h2 => cases h2),
      (by intro h; cases List.mem_cons.mp h with | inl h1 => cases h1 | inr h2 => cases h2),
      ?_⟩
    intro r m h
    rcases List.mem_cons.mp h with h1 | h2
    · cases h1
    · rcases List.mem_cons.mp h2 with h2' | h3
      · cases h2'
      · cases h3
  · -- CoreQ79_DePotentiisIntellectivis
    refine ⟨⟨rfl, rfl, rfl, rfl, witness_non_trivial_domain.2.1, rfl, ?_, rfl⟩,
      ⟨id, id, ?_, ?_, ?_⟩,
      ⟨trivial, trivial, trivial⟩,
      ⟨?_, ?_, rfl⟩,
      ⟨omega0_non_trivial_agents, witness_non_trivial_domain.2.1⟩,
      ⟨trivial, id, ?_, ?_⟩,
      ⟨?_, (by intro h; cases h), ?_⟩,
      ⟨?_, (by intro h; cases h), ?_, (by decide)⟩,
      ⟨?_, (by intro h; cases h), ?_, (by decide)⟩,
      ⟨rfl, (by intro h; cases h), ?_⟩,
      ⟨rfl, rfl, ?_, (by intro h; cases h), ?_, (by decide)⟩,
      ⟨rfl, (by intro h; cases h), ⟨rfl, rfl⟩⟩,
      ⟨rfl, (by intro h; cases h), (by intro h; cases h), rfl⟩⟩
    · intro h; cases h
    · rintro ⟨h, _⟩; cases h
    · exact ⟨rfl, by intro h; cases h⟩
    · intro h; cases h
    · exact Or.inl ⟨rfl, rfl⟩
    · exact Or.inr ⟨rfl, petrusViator, rfl⟩
    · rintro ⟨h, _⟩; cases h
    · exact ⟨rfl, petrusViator, rfl⟩
    · exact Or.inr (Or.inl ⟨rfl, rfl⟩)
    · rintro (⟨h, _⟩ | ⟨h, _⟩) <;> cases h
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))
    · rintro (⟨h, _⟩ | ⟨h, _⟩) <;> cases h
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))))
    · rintro (⟨h, _⟩ | ⟨h, _⟩) <;> cases h
    · rintro (⟨h, _⟩ | ⟨h, _⟩) <;> cases h
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))))))
    · rintro (⟨h, _⟩ | ⟨h, _⟩) <;> cases h
  · -- CoreQ80_DePotentiisAppetitivis
    refine ⟨⟨rfl, rfl, trivial, ?_⟩,
      ⟨?_, (by intro h; cases h), ?_, trivial, rfl⟩⟩
    · intro h; cases h
    · rintro (h | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩ | ⟨h, h'⟩) <;>
        first | (cases h; done) | cases h'
    · exact Or.inl ⟨rfl, rfl⟩
  · -- CoreQ81_DeSensualitate
    refine ⟨⟨trivial, ?_, rfl, ?_⟩,
      ⟨?_, (by intro h; cases h), ?_, rfl, rfl, trivial, ?_⟩,
      ⟨Or.inl rfl, Or.inr rfl, ⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr rfl⟩,
        rfl, rfl, (by intro h; cases h), (by intro h; cases h), (fun _ _ => rfl)⟩⟩
    · intro h; cases h
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))))))))
    · rintro (h | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩) <;> cases h
    · exact Or.inr ⟨rfl, rfl⟩
    · intro h; cases h
  · -- CoreQ82_DeVoluntate
    refine ⟨⟨?_, rfl, rfl, rfl⟩,
      ⟨?_, ?_, id⟩,
      ⟨id, ?_, ?_, ?_⟩,
      ⟨Or.inl ⟨rfl, rfl, rfl⟩, Or.inr ⟨rfl, rfl, rfl⟩⟩,
      ⟨id, ⟨rfl, petrusViator, rfl⟩⟩⟩
    · intro h; cases h
    · intro h; cases h
    · intro h; cases h
    · rintro ⟨h, _⟩; cases h
    · rintro ⟨h, _⟩; cases h
    · exact ⟨rfl, petrusViator, rfl⟩
  · -- CoreQ83_DeLiberoArbitrio
    refine ⟨⟨trivial, rfl, rfl, ?_, rfl⟩,
      ⟨rfl, (by intro h; cases h), (by intro h; cases h)⟩,
      ⟨?_, ?_, rfl, rfl⟩,
      ⟨?_, (by intro h; cases h), ?_, (by decide)⟩⟩
    · intro h; cases h
    · intro h; cases h
    · intro h; cases h
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))))))))))
    · rintro (⟨h, _⟩ | ⟨h, _⟩) <;> cases h

/-- Corollary: `witnessState` certifies non-vacuousness of the physics-invariant `I.q81.a3` ruling
    under both `AristotelianPtolemaicCosmology` and `ModernDetachedCosmology`. -/
theorem witness_phys_invariant_q81_a3 :
    witnessState.imperiumRationis .concupiscibilis = .politicusEtRegalis ∧
    witnessState.imperiumRationis .irascibilis = .politicusEtRegalis ∧
    (witnessState.obedientiaCorporalisExigeOrganum AristotelianPtolemaicCosmology →
      witnessState.imperiumRationis .irascibilis = .politicusEtRegalis) ∧
    (witnessState.obedientiaCorporalisExigeOrganum ModernDetachedCosmology →
      witnessState.imperiumRationis .irascibilis = .politicusEtRegalis) :=
  thm_I_q81_a3_phys_invariant witnessState witness_satisfies_body

end FormalSumma.Models.I_Q79_Q83_DeHomineModel
