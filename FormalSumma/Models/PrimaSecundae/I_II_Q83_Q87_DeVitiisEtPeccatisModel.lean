import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q83_Q87_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Natura", "Ratio", "Habitus", "Vitium", "PerSe", "Possibile", "Iustitia", "Ens", "PeccatumMortale", "Accidens", "PerAccidens", "Beatitudo", "Virtus", "Motus", "UltimusFinis", "Simpliciter", "SecundumQuid"]
@english_summary "Canonical witness model for Summa Theologiae Prima Secundae, Questions 83-87 (I_II_Q83_Q87_DeVitiisEtPeccatis), instantiating I_II_Q83_Q87_DeVitiisEtPeccatisState over Ω₀ (petrusViator, paulusViator, omega0Ontologia) and proving RespondeoBody witnessState across all 24 articles and 5 non-bijective Disputatio structures."
-/

namespace FormalSumma.Models.I_II_Q83_Q87_DeVitiisEtPeccatisModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q83_Q87_DeVitiisEtPeccatis
open FormalSumma.Adjudicated.I_II_Q83_Q87_DeVitiisEtPeccatis

/-- Canonical Thomistic witness universe `Ω₀` for `ST I-II, qq. 83-87`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Definitional identity equating `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness
Non-triviality of the witness domain (`|D| > 1`): `witnessUniverse` (`Ω₀`) carries two distinct
rational agents (`petrusViator` in sanctifying grace vs. `paulusViator` deprived of grace)
together with distinct ontological grades in `omega0Ontologia`
(`GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.actusPurusDeus`).
-/
theorem witness_domain_non_trivial :
    witnessUniverse.agents.length > 1 ∧
    petrusViator ≠ paulusViator ∧
    omega0Ontologia.gradus (.homo petrusViator) ≠ omega0Ontologia.gradus .deusActusPurus :=
  ⟨Nat.lt_succ_self 1, omega0_non_trivial_agents, fun h => GradusEntis.noConfusion h⟩

/-- Faithful *Disputatio* edge relation covering all 19 bijective and 5 non-bijective articles of `qq. 83-87`. -/
def witnessDisputatioEdge (a : ArticulusId) (src tgt : LocusDisputationis) (rel : DisputatioRelatio) : Prop :=
  match src, tgt, rel with
  | .respondeo, .obj1, .directRespondeo => a.stId = "I-II.q84.a2"
  | .respondeo, .obj2, .directRespondeo => a.stId = "I-II.q85.a4" ∨ a.stId = "I-II.q85.a6"
  | .respondeo, .obj3, .directRespondeo =>
      a.stId = "I-II.q85.a6" ∨ a.stId = "I-II.q87.a2" ∨ a.stId = "I-II.q87.a5"
  | .res1, .obj1, .refutedPremise => a.stId ≠ "I-II.q84.a2"
  | .res1, .obj1, .distinguishedSecundumQuid =>
      a.stId = "I-II.q84.a3" ∨ a.stId = "I-II.q85.a5" ∨ a.stId = "I-II.q87.a1" ∨ a.stId = "I-II.q87.a4"
  | .res1, .obj2, .refutedPremise => a.stId = "I-II.q84.a2"
  | .res2, .obj2, .refutedPremise =>
      a.stId ≠ "I-II.q84.a2" ∧ a.stId ≠ "I-II.q85.a4"
  | .res2, .obj2, .distinguishedSecundumQuid => a.stId = "I-II.q87.a6"
  | .res2, .obj3, .refutedPremise => a.stId = "I-II.q84.a2" ∨ a.stId = "I-II.q85.a4"
  | .res3, .obj3, .refutedPremise => True
  | .res3, .obj3, .distinguishedSecundumQuid =>
      a.stId = "I-II.q83.a3" ∨ a.stId = "I-II.q85.a2" ∨ a.stId = "I-II.q85.a5"
  | .res4, .obj4, .refutedPremise => True
  | .res4, .obj4, .distinguishedSecundumQuid =>
      a.stId = "I-II.q85.a1" ∨ a.stId = "I-II.q87.a3"
  | .res5, .obj5, .refutedPremise => True
  | _, _, _ => False

/--
@provenance st_id="I-II.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Natura", "Ratio", "Habitus", "Vitium", "PerSe", "PerAccidens", "Iustitia", "PeccatumMortale", "UltimusFinis", "Simpliciter", "SecundumQuid"]
@english_summary "Canonical witness state for I_II_Q83_Q87_DeVitiisEtPeccatis grounded in Ω₀, petrusViator, paulusViator, omega0Ontologia, and defaultIP."
-/
def witnessState : I_II_Q83_Q87_DeVitiisEtPeccatisState where
  ip := defaultIP
  disputatioEdge := witnessDisputatioEdge
  -- Q83 aa. 1-4
  modusInessendiOriginalis := fun m => match m with
    | .causaPrincipalisInAdam      => petrusViator ≠ paulusViator
    | .causaInstrumentalisInSemine => omega0Ontologia.habetPotentiamPass (.homo paulusViator)
    | .subiectumCulpaeInAnima      => omega0Ontologia.formaSubstantialis (.homo paulusViator)
    | .subiectumCulpaeInCarne      => False
    | .subiectumPoenaeInCarne      => omega0Ontologia.materiaPrima (.homo paulusViator)
  caroSubiectumOriginalis :=
    { simpliciter  := fun _ => omega0Ontologia.esseIdemCumEssentia (.homo paulusViator)
      secundumQuid := fun r _ =>
        r = .subiectumPoenaeInCarne ∧ omega0Ontologia.materiaPrima (.homo paulusViator) }
  subiectumInAnimaEstEssentiaPerOriginem     := omega0Ontologia.formaSubstantialis (.homo paulusViator)
  essentiaAnimaeSubiectumAntePotentias       :=
    omega0Ontologia.gradus (.homo paulusViator) = .substantiaCompositaRationalis
  potentiaeSuntSubiectaPeccatorumPersonalium := omega0Ontologia.aptitudoAdSubiectum .albedoInhaerens
  voluntasPrimoInficiturInclinandoAdActum    :=
    paulusViator.statusViae = .inVia ∧ paulusViator.graceAndHabits.sanctifyingGrace = false
  intellectusPraeceditObiectiveVoluntasMotivo := paulusViator.graceAndHabits.synderesis = true
  potentiaSpecialiterInfecta := fun p => match p with
    | .potentiaGenerativa | .visConcupiscibilis | .sensusTactus =>
        omega0Ontologia.materiaPrima (.homo paulusViator)
    | _ => False
  -- Q84 aa. 1-4
  cupiditasEstRadixOmniumPeccatorumUtInPluribus := paulusViator.graceAndHabits.charity = false
  cupiditasEstRadixNonExNecessitate             := petrusViator.graceAndHabits.charity = true
  caritasEstRadixVirtutum                       :=
    petrusViator.graceAndHabits.sanctifyingGrace = true ∧ petrusViator.graceAndHabits.charity = true
  superbiaEstInitiumOmnisPeccatiInIntentione     :=
    omega0Ontologia.gradus (.homo paulusViator) ≠ .actusPurusDeus
  distinctioIntentionisEtExecutionis :=
    { idemRe          := fun _ _ => paulusViator.statusViae = .inVia
      differensRatione := fun x y => x ≠ y }
  superbiaEtAmorSuiCoinciduntInFine := paulusViator.personId = 2
  vitiumCapitaleSecundumSensum      := fun s => s = .principiumDirectivumFinis
  aliaVitiaSpecialiaPraeterSuperbiamEtAvaritiamSuntCapitalia := witnessUniverse.agents.length = 2
  estVitiumCapitale := fun _ => paulusViator.statusViae = .inVia
  superbiaEstReginaNonEnumerataInterSeptem := petrusViator.personId ≠ paulusViator.personId
  -- Q85 aa. 1-6
  bonumNaturaeDiminuitur := fun b => b = .inclinatioNaturalisAdVirtutem
  bonumNaturaeTotaliterAblatum := fun b =>
    b = .donumOriginalisIustitiae ∧ paulusViator.graceAndHabits.sanctifyingGrace = false
  inclinatioAdVirtutemDiminuibilis :=
    { simpliciter  := fun _ => paulusViator.graceAndHabits.synderesis = false
      secundumQuid := fun r _ => r = .exParteTerminiPerImpedimentum }
  radixRationalisManetEtiamInDamnatis := paulusViator.graceAndHabits.synderesis = true
  vulnusNaturaeConsequens := fun _ => paulusViator.graceAndHabits.infusedVirtues = false
  modusSpeciesOrdoPrivatur := fun g =>
    g = .virtusEtGratia ∧ paulusViator.graceAndHabits.sanctifyingGrace = false
  modusSpeciesOrdoDiminuitur := fun g => g = .inclinatioNaturalis
  privatioModiSpecieiOrdinisActusEstPeccatum := paulusViator.graceAndHabits.acquiredJustice = false
  morsEtDefectusCorporalesEffectusPerAccidens := omega0Ontologia.materiaPrima (.homo paulusViator)
  morsEtDefectusCorporalesEffectusPerSe :=
    omega0Ontologia.esseIdemCumEssentia (.homo paulusViator)
  morsEstPoenaOriginalisRemovensProhibens :=
    (stepMors paulusViator .damnatus).personId = paulusViator.personId
  corruptibilitasHominis := fun r =>
    r = .secundumNaturamMateriaeExContrariis ∧ omega0Ontologia.materiaPrima (.homo paulusViator)
  iustitiaOriginalisSupplevitDefectumMateriae :=
    omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  -- Q86 aa. 1-2
  maculaAnimaeEstEffectusPeccati := paulusViator.graceAndHabits.sanctifyingGrace = false
  maculaSecundumAspectum := fun a => a = .privatioNitorisInOrdineAdCausam
  lexRationisEtDivinaMensuraNitoris :=
    { estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
      adBonumCommune       := Ω₀.eucharistia = true
      aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
      promulgatio          := Ω₀.dimensioSust = true
      praecipit            := fun _ => petrusViator.statusViae = .inVia }
  maculaRemanetPostActumPeccati :=
    (stepActus paulusViator false true).graceAndHabits.sanctifyingGrace = false
  maculaTolliturPerMotumContrariumSubGratia :=
    (stepGratia paulusViator).graceAndHabits.sanctifyingGrace = true
  -- Q87 aa. 1-8
  reatusPoenaeEstDirecteEffectusPeccati :=
    (stepActus petrusViator false true).graceAndHabits.charity = false
  poenaIncurriturInOrdine := fun _ => petrusViator.statusViae = .inVia
  peccatumEstPoenaPeccatiModo := fun m => m ≠ .perSeExVoluntate
  peccatumAvertensAUltimoFineIncurritPoenamAeternam := StatusViae.inVia ≠ StatusViae.damnatus
  corruptioPrincipiiOrdinisEstExSeIrreparabilis :=
    (stepActus petrusViator false true).graceAndHabits.sanctifyingGrace = false
  poenaAeternaProportionatur := fun _ =>
    omega0Ontologia.gradus .deusActusPurus ≠ .substantiaCompositaRationalis
  poenaSensusEstInfinitaSecundumQuantitatem :=
    omega0Ontologia.esseIdemCumEssentia (.homo paulusViator)
  omnePeccatumIncurritPoenamAeternam := petrusViator = paulusViator
  peccatumVenialeIncurritPoenamTemporalem := petrusViator.statusViae = .inVia
  reatusPostMaculamRemissam :=
    { simpliciter  := fun _ => petrusViator.graceAndHabits.sanctifyingGrace = false
      secundumQuid := fun s _ =>
        s = .poenaSatisfactoriaVoluntaria ∧ petrusViator.statusViae = .inVia }
  poenaSatisfactoriaRestituitAequalitatemIustitiae :=
    petrusViator.graceAndHabits.acquiredJustice = true
  relatioIustitiaePoenalis :=
    { ipsaResIusta := fun _ => petrusViator.graceAndHabits.acquiredJustice = true
      ratioIuris   := fun _ _ => petrusViator.statusViae = .inVia
      species      := fun _ => .iusNaturale
      estAlteritas := fun _ => petrusViator ≠ paulusViator }
  poenaSimpliciterOrdinaturAdCulpamPropriam := petrusViator.personId = 1
  poenaMedicinalisInMinoriBonoNonSimpliciterMalum :=
    petrusViator.graceAndHabits.sanctifyingGrace = true
  puniturQuisProPeccatoAlterius := fun s => match s with
    | .poenaSatisfactoriaVoluntaria | .poenaMedicinalisInBonisTemporalibus =>
        petrusViator.statusViae = .inVia
    | _ => False

private theorem witness_q83 : RespondeoBodyQ83 witnessState := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro _
    exact ⟨omega0_non_trivial_agents,
      fun h => EntitasUniversi.noConfusion h,
      trivial, id, trivial,
      fun h => EntitasUniversi.noConfusion h,
      ⟨rfl, trivial⟩⟩
  · exact ⟨by dsimp [witnessState, witnessDisputatioEdge]; decide,
      by dsimp [witnessState, witnessDisputatioEdge]; decide,
      trivial, trivial, trivial⟩
  · intro _
    exact ⟨trivial, rfl, trivial⟩
  · exact ⟨by dsimp [witnessState, witnessDisputatioEdge]; decide,
      by dsimp [witnessState, witnessDisputatioEdge]; decide,
      trivial, trivial⟩
  · intro _
    exact ⟨⟨rfl, rfl⟩, rfl⟩
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · exact Or.inl rfl
  · intro _
    exact ⟨trivial, trivial, trivial, id⟩
  · exact ⟨by dsimp [witnessState, witnessDisputatioEdge]; decide,
      by dsimp [witnessState, witnessDisputatioEdge]; decide,
      trivial⟩

private theorem witness_q84 : RespondeoBodyQ84 witnessState := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro _
    exact ⟨rfl, rfl, ⟨rfl, rfl⟩⟩
  · exact ⟨by dsimp [witnessState, witnessDisputatioEdge]; decide,
      by dsimp [witnessState, witnessDisputatioEdge]; decide,
      trivial⟩
  · intro _
    exact ⟨fun h => GradusEntis.noConfusion h, rfl,
      fun h => OrdoActusVoluntarii.noConfusion h, rfl⟩
  · rfl
  · rfl
  · exact Or.inl rfl
  · intro _
    exact ⟨rfl, fun h => SensumCapitalis.noConfusion h, rfl⟩
  · exact Or.inl rfl
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · trivial
  · intro _
    exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, by dsimp [witnessState]; decide⟩
  · exact ⟨by dsimp [witnessState, witnessDisputatioEdge]; decide,
      by dsimp [witnessState, witnessDisputatioEdge]; decide,
      trivial, trivial, trivial⟩

private theorem witness_q85 : RespondeoBodyQ85 witnessState := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩,
          ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩
  · intro _
    exact ⟨fun h => TriplexBonumNaturae.noConfusion h, rfl, ⟨rfl, rfl⟩⟩
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · trivial
  · exact Or.inl rfl
  · intro _
    exact ⟨fun h => Bool.noConfusion h, rfl,
      fun h => RespectusDiminutionis.noConfusion h, rfl⟩
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · exact Or.inr (Or.inl rfl)
  · intro _
    exact ⟨rfl, rfl, rfl, rfl⟩
  · exact ⟨by dsimp [witnessState, witnessDisputatioEdge]; decide,
      by dsimp [witnessState, witnessDisputatioEdge]; decide,
      trivial, trivial, trivial⟩
  · intro _
    exact ⟨fun h => GradusBoniModusSpeciesOrdo.noConfusion h.1,
      fun h => GradusBoniModusSpeciesOrdo.noConfusion h,
      rfl,
      fun h => GradusBoniModusSpeciesOrdo.noConfusion h.1,
      ⟨rfl, rfl⟩, rfl⟩
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · exact Or.inl rfl
  · exact Or.inr rfl
  · intro _
    exact ⟨trivial, fun h => EntitasUniversi.noConfusion h,
      stepMors_preserves_personId paulusViator .damnatus⟩
  · exact Or.inr (Or.inl rfl)
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · exact Or.inr (Or.inr rfl)
  · intro _
    exact ⟨fun h => RespectusCorruptibilitatisHominis.noConfusion h.1,
      fun h => RespectusCorruptibilitatisHominis.noConfusion h.1,
      ⟨rfl, trivial⟩, rfl⟩
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · exact Or.inr rfl
  · exact Or.inl rfl

private theorem witness_q86 : RespondeoBodyQ86 witnessState := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro _
    exact ⟨rfl,
      fun h => AspectusMaculae.noConfusion h,
      fun h => AspectusMaculae.noConfusion h,
      rfl,
      ⟨rfl, rfl, rfl, rfl⟩⟩
  · exact ⟨by dsimp [witnessState, witnessDisputatioEdge]; decide,
      by dsimp [witnessState, witnessDisputatioEdge]; decide,
      trivial⟩
  · intro _
    exact ⟨rfl, rfl⟩
  · exact ⟨by dsimp [witnessState, witnessDisputatioEdge]; decide,
      by dsimp [witnessState, witnessDisputatioEdge]; decide,
      trivial⟩

private theorem witness_q87 : RespondeoBodyQ87 witnessState := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩,
          ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro _
    exact ⟨rfl, rfl, rfl, rfl⟩
  · exact Or.inr (Or.inr (Or.inl rfl))
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · trivial
  · intro _
    exact ⟨fun h => h rfl,
      fun h => ModusPoenaeExPeccato.noConfusion h,
      fun h => ModusPoenaeExPeccato.noConfusion h,
      fun h => ModusPoenaeExPeccato.noConfusion h⟩
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · exact Or.inr (Or.inl rfl)
  · intro _
    exact ⟨fun h => StatusViae.noConfusion h, rfl⟩
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · trivial
  · exact Or.inr rfl
  · intro _
    exact ⟨fun h => GradusEntis.noConfusion h,
      fun h => GradusEntis.noConfusion h,
      fun h => EntitasUniversi.noConfusion h⟩
  · exact Or.inr (Or.inr (Or.inr rfl))
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · trivial
  · intro _
    exact ⟨omega0_non_trivial_agents, rfl⟩
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · exact Or.inr (Or.inr rfl)
  · intro _
    exact ⟨fun h => Bool.noConfusion h, ⟨rfl, rfl⟩, rfl, rfl, omega0_non_trivial_agents⟩
  · dsimp [witnessState, witnessDisputatioEdge]; decide
  · rfl
  · trivial
  · intro _
    exact ⟨rfl, rfl⟩
  · exact ⟨by dsimp [witnessState, witnessDisputatioEdge]; decide,
      by dsimp [witnessState, witnessDisputatioEdge]; decide,
      trivial⟩
  · intro _
    exact ⟨id, id, rfl, rfl⟩
  · exact ⟨by dsimp [witnessState, witnessDisputatioEdge]; decide,
      by dsimp [witnessState, witnessDisputatioEdge]; decide,
      trivial⟩

/-- Main model-soundness theorem: `witnessState` satisfies `RespondeoBody` across all 24 articles of `ST I-II, qq. 83-87`. -/
theorem witness_satisfies_body : RespondeoBody witnessState :=
  ⟨defaultIP_all_hold, witness_q83, witness_q84, witness_q85, witness_q86, witness_q87⟩

/-- All 24 article theorems hold for `witnessState` via `thm_cluster_all_24`. -/
theorem witness_satisfies_all_24_articles :
    (witnessState.modusInessendiOriginalis .subiectumCulpaeInAnima ∧
     ¬ witnessState.modusInessendiOriginalis .subiectumCulpaeInCarne) ∧
    witnessState.subiectumInAnimaEstEssentiaPerOriginem ∧
    witnessState.voluntasPrimoInficiturInclinandoAdActum ∧
    witnessState.potentiaSpecialiterInfecta .potentiaGenerativa ∧
    witnessState.cupiditasEstRadixOmniumPeccatorumUtInPluribus ∧
    witnessState.superbiaEstInitiumOmnisPeccatiInIntentione ∧
    witnessState.vitiumCapitaleSecundumSensum .principiumDirectivumFinis ∧
    witnessState.superbiaEstReginaNonEnumerataInterSeptem ∧
    witnessState.bonumNaturaeDiminuitur .inclinatioNaturalisAdVirtutem ∧
    witnessState.radixRationalisManetEtiamInDamnatis ∧
    witnessState.vulnusNaturaeConsequens .ignorantiaInRatione ∧
    witnessState.privatioModiSpecieiOrdinisActusEstPeccatum ∧
    witnessState.morsEstPoenaOriginalisRemovensProhibens ∧
    witnessState.corruptibilitasHominis .secundumNaturamMateriaeExContrariis ∧
    witnessState.maculaAnimaeEstEffectusPeccati ∧
    witnessState.maculaRemanetPostActumPeccati ∧
    witnessState.reatusPoenaeEstDirecteEffectusPeccati ∧
    (¬ witnessState.peccatumEstPoenaPeccatiModo .perSeExVoluntate ∧
     witnessState.peccatumEstPoenaPeccatiModo .perAccidensPerRemotionemGratiae) ∧
    witnessState.peccatumAvertensAUltimoFineIncurritPoenamAeternam ∧
    (witnessState.poenaAeternaProportionatur .poenaDamniInfinitaExAversione ∧
     ¬ witnessState.poenaSensusEstInfinitaSecundumQuantitatem) ∧
    witnessState.peccatumVenialeIncurritPoenamTemporalem ∧
    witnessState.reatusPostMaculamRemissam.secundumQuid .poenaSatisfactoriaVoluntaria () ∧
    witnessState.poenaSimpliciterOrdinaturAdCulpamPropriam ∧
    (¬ witnessState.puniturQuisProPeccatoAlterius .poenaSpiritualisInBonisAnimae ∧
     witnessState.puniturQuisProPeccatoAlterius .poenaSatisfactoriaVoluntaria) :=
  thm_cluster_all_24 witnessState witness_satisfies_body

end FormalSumma.Models.I_II_Q83_Q87_DeVitiisEtPeccatisModel
