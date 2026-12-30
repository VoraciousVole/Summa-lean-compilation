import FormalSumma.Models.CanonicalUniverse
import FormalSumma.Adjudicated.PrimaSecundae.I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana

/-!
@provenance st_id="I-II.q92.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "PerSe", "Intentio", "Virtus", "Lex", "BonumCommune", "Ratio", "Esse", "LexAeterna", "Substantia", "Participatio", "Motus", "Natura", "Habitus", "Iustitia", "Determinatio", "Conveniens", "LexDivina", "LexHumana", "Ius", "IusPositivum", "IusGentium"]
@english_summary "Adversarial verification suite for I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana: defines five distinct Thomistic objection and historical counter-position mutants (OBJ_Q92A1, OBJ_Q93A2, OBJ_Q93A4, MUT_Q93A6, MUT_Q95A4), proving both universal refutation under RespondeoBody and explicit counterfeit satisfiability over Ω₀-grounded counter-states."
-/

namespace FormalSumma.Mutants.I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaMutants

open FormalSumma.Kernel
open FormalSumma.Models
open FormalSumma.ImplicitPremises.I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana
open FormalSumma.Adjudicated.I_II_Q92_Q93_Q95_EffectusLegisEtLexHumana

/-! ## Local Counter-State Scaffold (Independent of the Model File) -/

private def mutantOntologia : OntologiaPrima Unit where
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

private def mutantModalis : OrdoModalis where
  necessariumAbsolute       := fun _ => False
  necessariumExSuppositione := fun p => p
  conveniens                := fun p => p
  possibile                 := fun p => p
  abs_impl_supp             := fun _ h => False.elim h
  supp_impl_poss            := fun _ h => h
  conv_impl_poss            := fun _ h => h

private def baseLexRecta : Lex Unit where
  estOrdinatioRationis := True
  adBonumCommune       := True
  aCuraCommunitatis    := True
  promulgatio          := True
  praecipit            := fun _ => True

private def baseLexIniqua : Lex Unit where
  estOrdinatioRationis := False
  adBonumCommune       := False
  aCuraCommunitatis    := True
  promulgatio          := True
  praecipit            := fun _ => False

private def baselineCounterState : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState where
  ip           := defaultIP
  modalis      := mutantModalis
  ontologia    := mutantOntologia
  deusExemplar := ()
  disputatioEdge := fun _ _ _ _ => True
  lexRecta     := baseLexRecta
  lexTyrannica := baseLexIniqua
  effectusFacereBonos :=
    { simpliciter  := fun g => g = .lexRectaAdBonumCommune
      secundumQuid := fun r g => r = .inOrdineAdRegimenTyranni ∧ g = .lexTyrannicaAdBonumPrivatum }
  assuetudoCausatVirtutem := True
  actusLegisProGenere := fun g a =>
    (g = .actusVirtuosus ∧ a = .imperare) ∨
    (g = .actusVitiosus ∧ a = .vetare) ∨
    (g = .actusIndifferens ∧ a = .permittere)
  punirePerTimoremPoenae      := fun a => a = .punire
  coactioPropriaLegisMinistro  := True
  praemiareNonEstPropriumLegis := True
  lexAeterna                            := baseLexRecta
  lexAeternaEstRatioDivinaeSapientiae   := True
  lexAeternaEstUnaOrdineAdFinem         := True
  lexAeternaAppropriaturFilio           := True
  intellectusDivinusEstMensuraRerum     := True
  cognitioLegisAeternae := fun s m =>
    (s = .comprehensorBeatus ∧ m = .inSeipsa) ∨
    (s = .inVia ∧ m = .inSuoEffectuPerIrradiationem)
  omnisCreaturaRationalisCognoscitPrincipia := True
  homoNonIudicatDeLegeAeterna               := True
  lexHumanaRecta                     := baseLexRecta
  lexIniqua                          := baseLexIniqua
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
  omnesResHumanaeSubiiciunturLegiAeternae   := True
  boniNonSubServituteLegis                  := True
  peccatumNonTollitTotumBonumNaturae        := True
  homoHabetAptitudinemNaturalemAdVirtutem := True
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

/-! ## Mutant 1: `OBJ_Q92A1_TyrannicalLawMakesGoodSimpliciter` -/

/-- Objection mutant (`ST I-II, q. 92, a. 1, obj. 4` / positivist flattening): collapses *secundum quid* civic obedience into unqualified *simpliciter* goodness under tyrannical law. -/
def OBJ_Q92A1_TyrannicalLawMakesGoodSimpliciter
    (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  M.effectusFacereBonos.simpliciter .lexTyrannicaAdBonumPrivatum

theorem OBJ_Q92A1_TyrannicalLawMakesGoodSimpliciter_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q92A1_TyrannicalLawMakesGoodSimpliciter M := by
  intro M hB hMut
  have hNSimp := (hB.2.1.1.1 hB.1.1).2.2.2.1
  exact hNSimp hMut

theorem OBJ_Q92A1_TyrannicalLawMakesGoodSimpliciter_counterfeit_sat :
    ∃ M_counter, OBJ_Q92A1_TyrannicalLawMakesGoodSimpliciter M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState :=
    { baselineCounterState with
      effectusFacereBonos :=
        { simpliciter  := fun _ => True
          secundumQuid := fun r g =>
            r = .inOrdineAdRegimenTyranni ∧ g = .lexTyrannicaAdBonumPrivatum } }
  have hMut : OBJ_Q92A1_TyrannicalLawMakesGoodSimpliciter M_counter := trivial
  exact ⟨M_counter, hMut, fun hB =>
    OBJ_Q92A1_TyrannicalLawMakesGoodSimpliciter_refuted M_counter hB hMut⟩

/-! ## Mutant 2: `OBJ_Q93A2_ViatorKnowsEternalLawInSeipsa` -/

/-- Objection mutant (`ST I-II, q. 93, a. 2, obj. 1` / ontologism): claims earthly wayfarers (`inVia`) know the eternal law directly *in seipsa* rather than only *in suo effectu per irradiationem*. -/
def OBJ_Q93A2_ViatorKnowsEternalLawInSeipsa
    (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  M.cognitioLegisAeternae .inVia .inSeipsa

theorem OBJ_Q93A2_ViatorKnowsEternalLawInSeipsa_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q93A2_ViatorKnowsEternalLawInSeipsa M := by
  intro M hB hMut
  have hNVia := (hB.2.2.1.2.1.1 hB.1.2.1).2.1
  exact hNVia hMut

theorem OBJ_Q93A2_ViatorKnowsEternalLawInSeipsa_counterfeit_sat :
    ∃ M_counter, OBJ_Q93A2_ViatorKnowsEternalLawInSeipsa M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState :=
    { baselineCounterState with
      cognitioLegisAeternae := fun _ _ => True }
  have hMut : OBJ_Q93A2_ViatorKnowsEternalLawInSeipsa M_counter := trivial
  exact ⟨M_counter, hMut, fun hB =>
    OBJ_Q93A2_ViatorKnowsEternalLawInSeipsa_refuted M_counter hB hMut⟩

/-! ## Mutant 3: `OBJ_Q93A4_DivinePersonsSubjectToEternalLaw` -/

/-- Objection mutant (`ST I-II, q. 93, a. 4, obj. 1–2`): subjects the divine essence and Persons to the eternal law rather than identifying them with the eternal law itself. -/
def OBJ_Q93A4_DivinePersonsSubjectToEternalLaw
    (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  M.subiectumLegiAeternae .resDivinaeEtPersonae

theorem OBJ_Q93A4_DivinePersonsSubjectToEternalLaw_refuted :
    ∀ M, RespondeoBody M → ¬ OBJ_Q93A4_DivinePersonsSubjectToEternalLaw M := by
  intro M hB hMut
  have hNDiv := (hB.2.2.1.2.2.2.1.1 hB.1.2.2.1).1
  exact hNDiv hMut

theorem OBJ_Q93A4_DivinePersonsSubjectToEternalLaw_counterfeit_sat :
    ∃ M_counter, OBJ_Q93A4_DivinePersonsSubjectToEternalLaw M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState :=
    { baselineCounterState with
      subiectumLegiAeternae := fun _ => True }
  have hMut : OBJ_Q93A4_DivinePersonsSubjectToEternalLaw M_counter := trivial
  exact ⟨M_counter, hMut, fun hB =>
    OBJ_Q93A4_DivinePersonsSubjectToEternalLaw_refuted M_counter hB hMut⟩

/-! ## Mutant 4: `MUT_Q93A6_WickedSubjectByRationalAction` -/

/-- Counter-position mutant (`ST I-II, q. 93, a. 6`): collapses the distinction between virtuous active obedience and penal subjection by asserting the wicked are subject *per modum cognitionis et actionis*. -/
def MUT_Q93A6_WickedSubjectByRationalAction
    (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  M.subiectioPerModum .rationalisMalus .perModumCognitionisEtActionis

theorem MUT_Q93A6_WickedSubjectByRationalAction_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q93A6_WickedSubjectByRationalAction M := by
  intro M hB hMut
  have hNCog := (hB.2.2.1.2.2.2.2.2.1 hB.1.2.2.1).2.2.2.2.1
  exact hNCog hMut

theorem MUT_Q93A6_WickedSubjectByRationalAction_counterfeit_sat :
    ∃ M_counter, MUT_Q93A6_WickedSubjectByRationalAction M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState :=
    { baselineCounterState with
      subiectioPerModum := fun _ _ => True }
  have hMut : MUT_Q93A6_WickedSubjectByRationalAction M_counter := trivial
  exact ⟨M_counter, hMut, fun hB =>
    MUT_Q93A6_WickedSubjectByRationalAction_refuted M_counter hB hMut⟩

/-! ## Mutant 5: `MUT_Q95A4_TyrannyIsLegitimateRegime` -/

/-- Counter-position mutant (`ST I-II, q. 93, a. 3` & `q. 95, a. 4` / pure legal positivism): legitimizes tyranny as a constitutional regime and treats unjust enacted statutes as genuine law (`estLexVera`). -/
def MUT_Q95A4_TyrannyIsLegitimateRegime
    (M : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState) : Prop :=
  M.regimenCivitatisLegitimum .tyrannis ∧ estLexVera M.lexIniqua

theorem MUT_Q95A4_TyrannyIsLegitimateRegime_refuted :
    ∀ M, RespondeoBody M → ¬ MUT_Q95A4_TyrannyIsLegitimateRegime M := by
  intro M hB hMut
  have hNTyr := (hB.2.2.2.2.2.2.1 hB.1.2.2.2.2).2.2.2.2
  exact hNTyr hMut.1

theorem MUT_Q95A4_TyrannyIsLegitimateRegime_counterfeit_sat :
    ∃ M_counter, MUT_Q95A4_TyrannyIsLegitimateRegime M_counter ∧
      ¬ RespondeoBody M_counter := by
  let M_counter : I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaState :=
    { baselineCounterState with
      lexIniqua := baseLexRecta
      regimenCivitatisLegitimum := fun _ => True }
  have hMut : MUT_Q95A4_TyrannyIsLegitimateRegime M_counter :=
    ⟨trivial, ⟨trivial, trivial, trivial, trivial⟩⟩
  exact ⟨M_counter, hMut, fun hB =>
    MUT_Q95A4_TyrannyIsLegitimateRegime_refuted M_counter hB hMut⟩

end FormalSumma.Mutants.I_II_Q92_Q93_Q95_EffectusLegisEtLexHumanaMutants
