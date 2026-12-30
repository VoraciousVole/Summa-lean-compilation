import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana

/-!
@provenance st_id="I-II.q92.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "PerSe", "Intentio", "Virtus", "Lex", "BonumCommune", "Ratio", "Esse", "LexAeterna", "Substantia", "Participatio", "Motus", "Natura", "Habitus", "Iustitia", "Determinatio", "Conveniens", "LexDivina", "LexHumana", "Ius", "IusPositivum", "IusGentium"]
@english_summary "Canonical finite-state witness model grounded in Ω₀ (petrusViator, paulusViator, omega0Ontologia) proving non-vacuous satisfiability of RespondeoBody for I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana across all 12 articles of ST I-II, qq. 92, 93, and 95."
-/

namespace FormalSumma.Models.I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaModel

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana
open FormalSumma.Adjudicated.I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana

/-- Canonical Thomistic universe witness pinned to `Ω₀`. -/
def witnessUniverse : CanonicalThomisticUniverse := Ω₀

/-- Exact definitional identification of `witnessUniverse` with `Ω₀`. -/
theorem witnessUniverse_eq_omega0 : witnessUniverse = Ω₀ := rfl

/--
@non_trivial_witness: `witnessUniverse` (`Ω₀`) carries at least two distinct rational agents (`|D| > 1`, `petrusViator ≠ paulusViator`) alongside distinct ontological grades in `omega0Ontologia`.
-/
theorem witness_non_trivial_domain :
    petrusViator ≠ paulusViator ∧ witnessUniverse.agents.length > 1 :=
  ⟨omega0_non_trivial_agents, by decide⟩

/-- Projection of `omega0Ontologia` onto the divine exemplar token `()`. -/
def witnessOntologia : OntologiaPrima Unit where
  gradus               := fun _ => omega0Ontologia.gradus .deusActusPurus
  esseIdemCumEssentia  := fun _ => omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  habetPotentiamPass   := fun _ => omega0Ontologia.habetPotentiamPass .deusActusPurus
  materiaPrima         := fun _ => omega0Ontologia.materiaPrima .deusActusPurus
  formaSubstantialis   := fun _ => omega0Ontologia.formaSubstantialis .deusActusPurus
  aptitudoAdSubiectum  := fun _ => omega0Ontologia.aptitudoAdSubiectum .deusActusPurus
  inhaerentiaActualis  := fun _ => omega0Ontologia.inhaerentiaActualis .deusActusPurus
  actusPurus_simplicitas := fun _ _ =>
    omega0Ontologia.actusPurus_simplicitas .deusActusPurus rfl
  accidens_aptitudo := fun _ h => by
    rcases h with h | h <;> cases h
  inhaerens_actualis := fun _ h => by cases h
  species_sine_subiecto := fun _ h => by cases h

/-- Non-collapsing three-tier Thomistic modality preserving `conveniens` and `necessariumExSuppositione` distinct from `necessariumAbsolute`. -/
def witnessModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

/-- Boolean decision table encoding the exact bijective and non-bijective *Disputatio* edges across `ST I-II, qq. 92, 93, 95`. -/
def witnessDisputatioEdgeBool (st : ArticulusId)
    (src tgt : LocusDisputationis) (rel : DisputatioRelatio) : Bool :=
  match st.stId, src, tgt, rel with
  | "I-II.q92.a1", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q92.a1", .res2, .obj2, .refutedPremise            => true
  | "I-II.q92.a1", .res3, .obj3, .refutedPremise            => true
  | "I-II.q92.a1", .res4, .obj4, .distinguishedSecundumQuid => true
  | "I-II.q92.a2", .res1, .obj1, .refutedPremise            => true
  | "I-II.q92.a2", .res2, .obj2, .refutedPremise            => true
  | "I-II.q92.a2", .res3, .obj3, .refutedPremise            => true
  | "I-II.q92.a2", .res4, .obj4, .refutedPremise            => true
  | "I-II.q93.a1", .res1, .obj1, .refutedPremise            => true
  | "I-II.q93.a1", .res2, .obj2, .refutedPremise            => true
  | "I-II.q93.a1", .res3, .obj3, .refutedPremise            => true
  | "I-II.q93.a2", .res1, .obj1, .refutedPremise            => true
  | "I-II.q93.a2", .res2, .obj2, .refutedPremise            => true
  | "I-II.q93.a2", .res3, .obj3, .distinguishedSecundumQuid => true
  | "I-II.q93.a3", .res1, .obj1, .refutedPremise            => true
  | "I-II.q93.a3", .res2, .obj2, .refutedPremise            => true
  | "I-II.q93.a3", .res3, .obj3, .refutedPremise            => true
  | "I-II.q93.a4", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q93.a4", .res2, .obj2, .concededSecundumQuid      => true
  | "I-II.q93.a4", .res3, .sc1,  .qualifiedSedContra        => true
  | "I-II.q93.a4", .respondeo, .obj3, .directRespondeo      => true
  | "I-II.q93.a5", .res1, .obj1, .refutedPremise            => true
  | "I-II.q93.a5", .res2, .obj2, .refutedPremise            => true
  | "I-II.q93.a5", .res3, .obj3, .refutedPremise            => true
  | "I-II.q93.a6", .res1, .obj1, .distinguishedSecundumQuid => true
  | "I-II.q93.a6", .res2, .obj2, .refutedPremise            => true
  | "I-II.q93.a6", .res3, .obj3, .refutedPremise            => true
  | "I-II.q95.a1", .res1, .obj1, .refutedPremise            => true
  | "I-II.q95.a1", .res2, .obj2, .refutedPremise            => true
  | "I-II.q95.a1", .res3, .obj3, .refutedPremise            => true
  | "I-II.q95.a2", .res1, .obj1, .refutedPremise            => true
  | "I-II.q95.a2", .res2, .obj2, .refutedPremise            => true
  | "I-II.q95.a2", .res3, .obj1, .refutedPremise            => true
  | "I-II.q95.a2", .res3, .obj2, .refutedPremise            => true
  | "I-II.q95.a2", .res3, .obj3, .refutedPremise            => true
  | "I-II.q95.a2", .res3, .obj4, .refutedPremise            => true
  | "I-II.q95.a2", .res4, .obj4, .refutedPremise            => true
  | "I-II.q95.a3", .respondeo, .obj1, .directRespondeo      => true
  | "I-II.q95.a3", .respondeo, .obj2, .directRespondeo      => true
  | "I-II.q95.a3", .respondeo, .obj3, .directRespondeo      => true
  | "I-II.q95.a3", .respondeo, .obj4, .directRespondeo      => true
  | "I-II.q95.a4", .res1, .obj1, .refutedPremise            => true
  | "I-II.q95.a4", .res2, .obj2, .refutedPremise            => true
  | "I-II.q95.a4", .respondeo, .obj3, .directRespondeo      => true
  | "I-II.q95.a4", .respondeo, .obj4, .directRespondeo      => true
  | _, _, _, _                                              => false

/-- Upright true law witness grounded in `petrusViator`'s acquired justice and jurisdiction. -/
def witnessLexRecta : Lex Unit where
  estOrdinatioRationis := petrusViator.graceAndHabits.synderesis = true
  adBonumCommune       := petrusViator.graceAndHabits.charity = true
  aCuraCommunitatis    := petrusViator.ecclesialBonds.jurisdiction = true
  promulgatio          := True
  praecipit            := fun _ => petrusViator.graceAndHabits.acquiredJustice = true

/-- Tyrannical / unjust law witness failing ordination of reason and common good. -/
def witnessLexTyrannica : Lex Unit where
  estOrdinatioRationis := False
  adBonumCommune       := False
  aCuraCommunitatis    := True
  promulgatio          := True
  praecipit            := fun _ => False

/-- Eternal law witness grounded in divine simplicity (`omega0Ontologia`). -/
def witnessLexAeterna : Lex Unit where
  estOrdinatioRationis := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  adBonumCommune       := True
  aCuraCommunitatis    := True
  promulgatio          := True
  praecipit            := fun _ => True

/-- Canonical model state instantiating `I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState` over `Ω₀`. -/
def witnessState : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState where
  ip           := defaultIP
  modalis      := witnessModalis
  ontologia    := witnessOntologia
  deusExemplar := ()
  disputatioEdge := fun st src tgt rel => witnessDisputatioEdgeBool st src tgt rel = true
  -- Q92 aa. 1-2
  lexRecta     := witnessLexRecta
  lexTyrannica := witnessLexTyrannica
  effectusFacereBonos :=
    { simpliciter  := fun g => g = .lexRectaAdBonumCommune
      secundumQuid := fun r g => r = .inOrdineAdRegimenTyranni ∧ g = .lexTyrannicaAdBonumPrivatum }
  assuetudoCausatVirtutem := petrusViator.graceAndHabits.acquiredJustice = true
  actusLegisProGenere := fun g a =>
    (g = .actusVirtuosus ∧ a = .imperare) ∨
    (g = .actusVitiosus ∧ a = .vetare) ∨
    (g = .actusIndifferens ∧ a = .permittere)
  punirePerTimoremPoenae      := fun a => a = .punire
  coactioPropriaLegisMinistro  := petrusViator.ecclesialBonds.jurisdiction = true
  praemiareNonEstPropriumLegis := True
  -- Q93 aa. 1-6
  lexAeterna                            := witnessLexAeterna
  lexAeternaEstRatioDivinaeSapientiae   := omega0Ontologia.gradus .deusActusPurus = .actusPurusDeus
  lexAeternaEstUnaOrdineAdFinem         := True
  lexAeternaAppropriaturFilio           := True
  intellectusDivinusEstMensuraRerum     := omega0Ontologia.esseIdemCumEssentia .deusActusPurus
  cognitioLegisAeternae := fun s m =>
    (s = .comprehensorBeatus ∧ m = .inSeipsa) ∨
    (s = .inVia ∧ m = .inSuoEffectuPerIrradiationem)
  omnisCreaturaRationalisCognoscitPrincipia :=
    petrusViator.graceAndHabits.synderesis = true ∧ paulusViator.graceAndHabits.synderesis = true
  homoNonIudicatDeLegeAeterna :=
    petrusViator.statusViae = .inVia ∧ paulusViator.statusViae = .inVia
  lexHumanaRecta                     := witnessLexRecta
  lexIniqua                          := witnessLexTyrannica
  omnisLexVeraDerivaturALegeAeterna  := True
  lexIniquaEstViolentia              := True
  potestasIniquaeLegisADeo           := True
  subiectumLegiAeternae              := fun g => g ≠ .resDivinaeEtPersonae
  resDivinaeSuntIpsaLexAeterna       := True
  necessariaCreataHabentCausamNecessitatis := True
  deusImprimitPrincipiaIntrinsecaNaturae    := True
  subiectioPerModum := fun g m =>
    (g = .contingentiaNaturalia ∧ m = .perModumPrincipiiIntrinseci) ∨
    (g = .rationalisBonus ∧ m = .perModumCognitionisEtActionis) ∨
    (g = .rationalisMalus ∧ m = .perModumPassionisPoenae)
  defectusNaturalesSubProvidentiaUniversali := True
  omnesResHumanaeSubiiciunturLegiAeternae   := witnessUniverse.agents.length = 2
  boniNonSubServituteLegis                  := petrusViator.graceAndHabits.charity = true
  peccatumNonTollitTotumBonumNaturae        := paulusViator.graceAndHabits.synderesis = true
  -- Q95 aa. 1-4
  homoHabetAptitudinemNaturalemAdVirtutem := paulusViator.graceAndHabits.synderesis = true
  necessariaDisciplinaHumana              := fun _ => True
  lexGeneralisMeliorArbitrioIudicum       := fun _ => True
  lexHumanaVimHabetExIustitiaNaturali     := True
  lexIniquaEstCorruptioLegis              := True
  derivatioLegisHumanae                   := fun _ => True
  conclusioRetinetVigoremExNaturali       := True
  determinatioHabetVigoremExSolaHumana    := True
  formaLegisProportionataFiniEtRegulae    := True
  qualitasIsidoriConveniens               := fun _ => True
  divisioPerSeExRationeLegisHumanae       := fun _ => True
  distinctioIusGentiumEtPositivum         := fun s => s = .iusGentium ∨ s = .iusPositivum
  regimenCivitatisLegitimum               := fun r => r ≠ .tyrannis

/-- Non-vacuous witness proof: `witnessState` satisfies the full `RespondeoBody` of `I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana`. -/
theorem witness_satisfies_body :
    RespondeoBody witnessState := by
  refine ⟨defaultIP_all_hold, ⟨?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩
  · -- clause_q92_a1
    refine ⟨fun _ => ?_, rfl, rfl, rfl, rfl⟩
    refine ⟨⟨rfl, rfl, rfl, trivial⟩, fun h => h.1, rfl, ?_, ⟨rfl, rfl⟩, rfl⟩
    intro h
    cases h
  · -- clause_q92_a2
    refine ⟨fun _ => ?_, rfl, rfl, rfl, rfl⟩
    exact ⟨Or.inl ⟨rfl, rfl⟩, Or.inr (Or.inl ⟨rfl, rfl⟩), Or.inr (Or.inr ⟨rfl, rfl⟩),
      rfl, rfl, trivial⟩
  · -- clause_q93_a1
    refine ⟨fun _ => ?_, rfl, rfl, rfl⟩
    exact ⟨rfl, ⟨rfl, trivial, trivial, trivial⟩, rfl, trivial, trivial, rfl⟩
  · -- clause_q93_a2
    refine ⟨fun _ => ?_, rfl, rfl, rfl⟩
    refine ⟨Or.inl ⟨rfl, rfl⟩, ?_, Or.inr ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
    intro h
    rcases h with ⟨h1, _⟩ | ⟨_, h2⟩
    · cases h1
    · cases h2
  · -- clause_q93_a3
    refine ⟨fun _ => ?_, rfl, rfl, rfl⟩
    exact ⟨⟨rfl, rfl, rfl, trivial⟩, fun h => h.1, trivial, trivial, trivial⟩
  · -- clause_q93_a4
    refine ⟨fun _ => ?_, rfl, rfl, rfl, rfl⟩
    refine ⟨fun h => h rfl, trivial, ?_, trivial, ?_⟩
    · intro h; cases h
    · intro h; cases h
  · -- clause_q93_a5
    refine ⟨fun _ => ?_, rfl, rfl, rfl⟩
    refine ⟨?_, trivial, Or.inl ⟨rfl, rfl⟩, ?_, trivial⟩
    · intro h; cases h
    · intro h
      rcases h with ⟨_, h1⟩ | ⟨h1, _⟩ | ⟨h1, _⟩ <;> cases h1
  · -- clause_q93_a6
    refine ⟨fun _ => ?_, rfl, rfl, rfl⟩
    refine ⟨rfl, ?_, ?_, Or.inr (Or.inl ⟨rfl, rfl⟩), ?_, Or.inr (Or.inr ⟨rfl, rfl⟩), rfl, rfl⟩
    · intro h; cases h
    · intro h; cases h
    · intro h
      rcases h with ⟨h1, _⟩ | ⟨h1, _⟩ | ⟨_, h2⟩
      · cases h1
      · cases h1
      · cases h2
  · -- clause_q95_a1
    refine ⟨fun _ => ?_, rfl, rfl, rfl⟩
    exact ⟨rfl, fun _ => trivial, fun _ => trivial, ⟨rfl, rfl, rfl, trivial⟩⟩
  · -- clause_q95_a2
    refine ⟨fun _ => ?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    exact ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩
  · -- clause_q95_a3
    refine ⟨fun _ => ⟨trivial, fun _ => trivial⟩, rfl, rfl, rfl, rfl⟩
  · -- clause_q95_a4
    refine ⟨fun _ => ?_, rfl, rfl, rfl, rfl⟩
    exact ⟨fun _ => trivial, Or.inl rfl, Or.inr rfl, fun _ h => h, fun h => h rfl⟩

/-- Verification corollary: all 12 article theorems and non-bijective *Disputatio* soundness hold on `witnessState`. -/
theorem witness_cluster_all_12 :
    (witnessState.effectusFacereBonos.simpliciter .lexRectaAdBonumCommune ∧
      ¬ witnessState.effectusFacereBonos.simpliciter .lexTyrannicaAdBonumPrivatum ∧
      witnessState.effectusFacereBonos.secundumQuid .inOrdineAdRegimenTyranni .lexTyrannicaAdBonumPrivatum) ∧
    (witnessState.actusLegisProGenere .actusVirtuosus .imperare ∧
      witnessState.actusLegisProGenere .actusVitiosus .vetare ∧
      witnessState.actusLegisProGenere .actusIndifferens .permittere ∧
      witnessState.punirePerTimoremPoenae .punire) ∧
    (estLexVera witnessState.lexAeterna ∧ witnessState.lexAeternaEstRatioDivinaeSapientiae) ∧
    (witnessState.cognitioLegisAeternae .comprehensorBeatus .inSeipsa ∧
      ¬ witnessState.cognitioLegisAeternae .inVia .inSeipsa ∧
      witnessState.cognitioLegisAeternae .inVia .inSuoEffectuPerIrradiationem) ∧
    (witnessState.omnisLexVeraDerivaturALegeAeterna ∧ ¬ estLexVera witnessState.lexIniqua) ∧
    (¬ witnessState.subiectumLegiAeternae .resDivinaeEtPersonae ∧
      witnessState.subiectumLegiAeternae .necessariaCreata) ∧
    (witnessState.subiectumLegiAeternae .contingentiaNaturalia ∧
      witnessState.subiectioPerModum .contingentiaNaturalia .perModumPrincipiiIntrinseci) ∧
    (witnessState.omnesResHumanaeSubiiciunturLegiAeternae ∧
      witnessState.subiectioPerModum .rationalisMalus .perModumPassionisPoenae) ∧
    (witnessState.homoHabetAptitudinemNaturalemAdVirtutem ∧
      witnessState.necessariaDisciplinaHumana .coactioLegisPerTimoremPoenae) ∧
    (witnessState.derivatioLegisHumanae .conclusioExPrincipiis ∧
      witnessState.derivatioLegisHumanae .determinatio) ∧
    (witnessState.formaLegisProportionataFiniEtRegulae ∧
      witnessState.qualitasIsidoriConveniens .proCommuniUtilitate) ∧
    (witnessState.distinctioIusGentiumEtPositivum .iusGentium ∧
      witnessState.distinctioIusGentiumEtPositivum .iusPositivum ∧
      ¬ witnessState.regimenCivitatisLegitimum .tyrannis) :=
  thm_cluster_all_12 witnessState witness_satisfies_body

end FormalSumma.Models.I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaModel
