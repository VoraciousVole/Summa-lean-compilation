import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.ActionCorridor
import FormalSumma.ImplicitPremises.I_II_Q19_Q21_DeActibusHumanis

/-!
@provenance st_id="I-II.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "Ratio", "Conscientia", "Intentio", "Lex", "LexAeterna", "BonumCommune", "Iustitia", "Motus", "Virtus", "Persona", "Esse", "Accidens", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "SecundumSe", "IdemRe", "DifferensRatione"]
@english_summary "Phase 5 D3_FIRST_ORDER_DEEP Adjudicated Lean 4 formalization of cluster I_II_Q19_Q21_DeActibusHumanis (20 articles, ST I-II qq. 19-21) parameterized over a first-order typed carrier (U : Type), integrating FormalSumma.Kernel.ActionCorridor (contra_conscientiam_semper_malum, conscientia_erronea_vincibilis_non_excusat, malum_ex_obiecto_non_excusatur_fine), deductive bridge_ip_0191..0195 consumption across article theorems, Wave-2 single-vs-dual goodness in q20.a3, and a total negatively-guarded Option ModusResponsionis Disputatio table across all 20 articles."
-/

namespace FormalSumma.Adjudicated.I_II_Q19_Q21_DeActibusHumanis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q19_Q21_DeActibusHumanis

/-! ## Adjudicated Cluster Taxonomies -/

/-- Respectus qualifying how goodness of the will depends on its object vs. circumstances (`ST I-II, q. 19, a. 2`). -/
inductive RespectusBonitatisVoluntatis where
  | exObiectoEssentialiter
  | exCircumstantiisAccidentaliter
  deriving DecidableEq, Repr

/-- Twofold rule measuring the human will: proximate human reason vs. supreme eternal law (`ST I-II, q. 19, aa. 3–4`). -/
inductive OrdoRegulaeMoralis where
  | ratioHumanaRegulaProxima
  | lexAeternaRegulaSuprema
  deriving DecidableEq, Repr

/-- Respectus distinguishing an object's moral nature in itself from *per accidens* apprehension by erring conscience (`ST I-II, q. 19, a. 5`). -/
inductive RespectusApprehensionisConscientiae where
  | secundumNaturamObiecti
  | perAccidensExApprehensioneRationis
  deriving DecidableEq, Repr

/-- Kinds of ignorance governing whether abiding by erring reason excuses (`ST I-II, q. 19, a. 6`). -/
inductive GenusIgnorantiae where
  | ignorantiaInvincibilisCircumstantiae
  | ignorantiaVoluntariaVelIuris
  deriving DecidableEq, Repr

/-- Twofold measure of moral quantity in the will's act following intention (`ST I-II, q. 19, a. 8`). -/
inductive ModusQuantitatisBonitatis where
  | exMagnitudineFinis
  | exIntensioneActus
  deriving DecidableEq, Repr

/-- Formal vs. material conformity of the human will to the Divine will (`ST I-II, q. 19, a. 10`). -/
inductive ModusConformitatisDivinae where
  | formaliterInRationeVolendi
  | materialiterInOmniVolito
  deriving DecidableEq, Repr

/-- Twofold source of goodness/malice in the external human act (`ST I-II, q. 20, aa. 1–2`). -/
inductive RatioBonitatisActusExterioris where
  | secundumDebitamMateriamEtCircumstantias
  | secundumOrdinemAdFinem
  deriving DecidableEq, Repr

/-- Interior act of the will vs. commanded external execution (`ST I-II, q. 20, aa. 1, 3`). -/
inductive ParsActusHumani where
  | actusInterior
  | actusExterior
  deriving DecidableEq, Repr

/-- Wave-2 twofold comparison of goodness/malice in the external act relative to the interior will (`ST I-II, q. 20, aa. 3–4`). -/
inductive ModusBonitatisComparataeQ20A3 where
  | bonitasExFineTantum
  | bonitasExMateriaEtCircumstantiis
  deriving DecidableEq, Repr

/-- Foreseen / *per se* (*ut in pluribus*) vs. unforeseen / *per accidens* consequences (`ST I-II, q. 20, a. 5`). -/
inductive ModusEventusSequentis where
  | praecogitatusVelPerSe
  | nonPraecogitatusEtPerAccidens
  deriving DecidableEq, Repr

/-- Analogical split of justice between strict arithmetic equality among peers and proportional divine governance (`ST I-II, q. 21, a. 4 ad 1`). -/
inductive RespectusIustitiaeDivinae where
  | secundumAbsolutamAequalitatem
  | secundumProportionemGubernationisDivinae
  deriving DecidableEq, Repr

/-! ## Complete Negatively-Guarded `Option` *Disputatio* Architecture (`qq. 19–21`, 20 Articles) -/

/-- Closed enumeration of all 20 articles of `ST I-II, qq. 19–21`. -/
inductive ArticulusQ19Q21 where
  | q19_a1 | q19_a2 | q19_a3 | q19_a4 | q19_a5
  | q19_a6 | q19_a7 | q19_a8 | q19_a9 | q19_a10
  | q20_a1 | q20_a2 | q20_a3 | q20_a4 | q20_a5 | q20_a6
  | q21_a1 | q21_a2 | q21_a3 | q21_a4
  deriving DecidableEq, Repr

/-- Bijection from `ArticulusQ19Q21` to canonical `ArticulusId` strings. -/
def articulusIdOf : ArticulusQ19Q21 → ArticulusId
  | .q19_a1  => ⟨"I-II.q19.a1"⟩
  | .q19_a2  => ⟨"I-II.q19.a2"⟩
  | .q19_a3  => ⟨"I-II.q19.a3"⟩
  | .q19_a4  => ⟨"I-II.q19.a4"⟩
  | .q19_a5  => ⟨"I-II.q19.a5"⟩
  | .q19_a6  => ⟨"I-II.q19.a6"⟩
  | .q19_a7  => ⟨"I-II.q19.a7"⟩
  | .q19_a8  => ⟨"I-II.q19.a8"⟩
  | .q19_a9  => ⟨"I-II.q19.a9"⟩
  | .q19_a10 => ⟨"I-II.q19.a10"⟩
  | .q20_a1  => ⟨"I-II.q20.a1"⟩
  | .q20_a2  => ⟨"I-II.q20.a2"⟩
  | .q20_a3  => ⟨"I-II.q20.a3"⟩
  | .q20_a4  => ⟨"I-II.q20.a4"⟩
  | .q20_a5  => ⟨"I-II.q20.a5"⟩
  | .q20_a6  => ⟨"I-II.q20.a6"⟩
  | .q21_a1  => ⟨"I-II.q21.a1"⟩
  | .q21_a2  => ⟨"I-II.q21.a2"⟩
  | .q21_a3  => ⟨"I-II.q21.a3"⟩
  | .q21_a4  => ⟨"I-II.q21.a4"⟩

/-- Resolution source locus within an article's Scholastic *Disputatio* (`Respondeo` or `RES_1..RES_5`). -/
inductive FonsResolutionis where
  | respondeo
  | res1
  | res2
  | res3
  | res4
  | res5
  deriving DecidableEq, Repr

/-- Target locus addressed by a resolution (`OBJ_1..OBJ_4` or `SC_1..SC_3` for `q19.a10`'s multi-`SC` topology). -/
inductive ScopusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | sc1
  | sc2
  | sc3
  deriving DecidableEq, Repr

/-- Dialectical disposition tagging each *Disputatio* resolution edge. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  | qualifiedSedContra
  | directRespondeo
  deriving DecidableEq, Repr

/-- Exact `numObjections` count matching `FormalSumma/Structure/PrimaSecundae.lean` (`4` for `q20.a5`, `3` otherwise). -/
def canonNumObjections : ArticulusQ19Q21 → Nat
  | .q20_a5 => 4
  | _       => 3

/-- Exact `numSedContra` count matching `FormalSumma/Structure/PrimaSecundae.lean` (`3` for `q19.a10`, `1` otherwise). -/
def canonNumSedContra : ArticulusQ19Q21 → Nat
  | .q19_a10 => 3
  | _        => 1

/-- Exact `resolutions.length` count matching `FormalSumma/Structure/PrimaSecundae.lean`. -/
def canonNumResolutions : ArticulusQ19Q21 → Nat
  | .q19_a9  => 1
  | .q19_a10 => 5
  | .q20_a4  => 2
  | .q20_a5  => 4
  | _        => 3

/--
Total, negatively-guarded `Option ModusResponsionis` *Disputatio* table across all 20 articles of
`ST I-II, qq. 19–21`, matching `FormalSumma/Structure/PrimaSecundae.lean` and returning `none` on
every non-edge, out-of-range locus, or unmapped *ad* slot.
-/
def canonDisputatioEdge (a : ArticulusQ19Q21) (src : FonsResolutionis)
    (tgt : ScopusDisputationis) : Option ModusResponsionis :=
  match a with
  | .q19_a1 =>
      match src, tgt with
      | .res1, .obj1 => some .distinguishedSecundumQuid
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .distinguishedSecundumQuid
      | _, _         => none
  | .q19_a2 =>
      match src, tgt with
      | .res1, .obj1 => some .distinguishedSecundumQuid
      | .res2, .obj2 => some .distinguishedSecundumQuid
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none
  | .q19_a3 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .distinguishedSecundumQuid
      | _, _         => none
  | .q19_a9 =>
      match src, tgt with
      | .res1,      .obj1 => some .refutedPremise
      | .respondeo, .obj2 => some .directRespondeo
      | .respondeo, .obj3 => some .directRespondeo
      | _, _              => none
  | .q19_a10 =>
      match src, tgt with
      | .res1,      .obj1 => some .refutedPremise
      | .res2,      .obj2 => some .refutedPremise
      | .respondeo, .obj3 => some .directRespondeo
      | .res3,      .sc1  => some .qualifiedSedContra
      | .res4,      .sc2  => some .qualifiedSedContra
      | .res5,      .sc3  => some .qualifiedSedContra
      | _, _              => none
  | .q20_a4 =>
      match src, tgt with
      | .res1,      .obj1 => some .refutedPremise
      | .res2,      .obj2 => some .refutedPremise
      | .respondeo, .obj3 => some .directRespondeo
      | _, _              => none
  | .q20_a5 =>
      match src, tgt with
      | .res1, .obj1 => some .distinguishedSecundumQuid
      | .res2, .obj2 => some .distinguishedSecundumQuid
      | .res3, .obj3 => some .distinguishedSecundumQuid
      | .res4, .obj4 => some .refutedPremise
      | _, _         => none
  | .q21_a1 =>
      match src, tgt with
      | .res1, .obj1 => some .distinguishedSecundumQuid
      | .res2, .obj2 => some .distinguishedSecundumQuid
      | .res3, .obj3 => some .distinguishedSecundumQuid
      | _, _         => none
  | .q21_a2 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .distinguishedSecundumQuid
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none
  | .q21_a4 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj1 => some .refutedPremise
      | .res3, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none
  | .q19_a4 | .q19_a5 | .q19_a6 | .q19_a7 | .q19_a8
  | .q20_a1 | .q20_a2 | .q20_a3 | .q20_a6 | .q21_a3 =>
      match src, tgt with
      | .res1, .obj1 => some .refutedPremise
      | .res2, .obj2 => some .refutedPremise
      | .res3, .obj3 => some .refutedPremise
      | _, _         => none

/-! ## First-Order `ActionCorridor` Structural Lemmas (`q. 18, a. 9`; `q. 20, a. 6`; `q. 21, a. 1`) -/

/--
Deductive consequence of Pseudo-Dionysian integrity in `ActionCorridor` (`ST I-II, q. 20, a. 6`):
no single human act specification can simultaneously satisfy `estActusBonusSimpliciter` and
`estActusMalusSimpliciter`.
-/
theorem actusCorridor_non_simul_bonus_et_malus {A O F : Type} (a : ActusCorridorSpec A O F) :
    ¬ (estActusBonusSimpliciter a ∧ estActusMalusSimpliciter a) := by
  rintro ⟨⟨_, hNObj, hNCirc, hFinB, hSeqT, hConOk⟩, ⟨_, hDef⟩⟩
  rcases hDef with hObj | hCirc | hFinM | hSeqF | hVinc
  · exact hNObj hObj
  · exact hNCirc hCirc
  · rw [hFinB] at hFinM; cases hFinM
  · rw [hSeqT] at hSeqF; cases hSeqF
  · rcases hConOk with hR | hI
    · rw [hVinc] at hR; cases hR
    · rw [hVinc] at hI; cases hI

/--
Exhaustive moral partition of concrete deliberate human acts (`ST I-II, q. 18, a. 9`; `q. 21, a. 1`):
under a determinate moral end (`a.qualFinis ≠ .indifferensInSpecie`), every `actusHumanus` is either
`estActusBonusSimpliciter` or `estActusMalusSimpliciter` (exposing the `ActionCorridor` enthymeme that
`qualFinis` cannot remain `.indifferensInSpecie` in an individual deliberate act).
-/
theorem actusHumanus_aut_bonus_aut_malus_sub_fine_determinato {A O F : Type}
    (a : ActusCorridorSpec A O F)
    (hHum : a.genus = .actusHumanus)
    (hFinDet : a.qualFinis ≠ .indifferensInSpecie) :
    estActusBonusSimpliciter a ∨ estActusMalusSimpliciter a := by
  cases hFin : a.qualFinis with
  | indifferensInSpecie => exact False.elim (hFinDet hFin)
  | malum => exact Or.inr ⟨hHum, Or.inr (Or.inr (Or.inl hFin))⟩
  | bonum =>
      by_cases hObj : a.qualObiecti = .malum
      · exact Or.inr ⟨hHum, Or.inl hObj⟩
      · by_cases hCirc : a.qualCircumstantiae = .malum
        · exact Or.inr ⟨hHum, Or.inr (Or.inl hCirc)⟩
        · cases hSeq : a.sequiturConscientiam with
          | false => exact Or.inr ⟨hHum, Or.inr (Or.inr (Or.inr (Or.inl hSeq)))⟩
          | true =>
              cases hCon : a.conscientia with
              | erroneaVincibilis =>
                  exact Or.inr ⟨hHum, Or.inr (Or.inr (Or.inr (Or.inr hCon)))⟩
              | recta =>
                  exact Or.inl ⟨hHum, hObj, hCirc, hFin, hSeq, Or.inl hCon⟩
              | erroneaInvincibilis =>
                  exact Or.inl ⟨hHum, hObj, hCirc, hFin, hSeq, Or.inr hCon⟩

/-! ## First-Order Typed Carrier State (`100%` Rich Non-`Prop` Fields, `0` Bare `: Prop` Flags) -/

/--
First-order typed state for cluster `I_II_Q19_Q21_DeActibusHumanis` parameterized over domain carrier
`(U : Type)`. Every field is a typed Kernel/Corridor structure, classifier, relation, `QualifiedPred`,
or total `Option` *Disputatio* map (`0` bare `: Prop` flags, `0` `QualifiedPred α α` conflations,
`0` unused fields).
-/
structure I_II_Q19_Q21_DeActibusHumanisState (U : Type) where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-0191`..`IP-0195`). -/
  ip          : ImplicitPremisesI_II_Q19_Q21_DeActibusHumanis
  /-- Core `Prima Pars` ontology distinguishing `actusPurusDeus` from composite creatures. -/
  ontologia   : OntologiaPrima U
  /-- Non-collapsing Thomistic modal hierarchy (`necessariumAbsolute`, `conveniens`, `possibile`). -/
  ordoModalis : OrdoModalis
  /-- Uncreated first rule of moral rectitude (Divine Reason / `ActusPurus`). -/
  deusRegulaPrima : U
  /-- Eternal law (`LexAeterna`) ordering rational action to the universal common good (`q. 19, aa. 4, 9–10`). -/
  lexAeterna  : Lex U

  -- Complete 20-article negatively-guarded Disputatio table and corpus counts
  numObjections  : ArticulusQ19Q21 → Nat
  numSedContra   : ArticulusQ19Q21 → Nat
  numResolutions : ArticulusQ19Q21 → Nat
  disputatioEdge : ArticulusQ19Q21 → FonsResolutionis → ScopusDisputationis → Option ModusResponsionis

  -- Shared cross-treatise ActionCorridor projection & act classification
  actusCorridor            : U → ActusCorridorSpec U U U
  estActusVoluntatis       : U → Prop
  estActusExterior         : U → Prop
  actusInteriorDeExteriore : U → U

  -- Q19 aa. 1–4: Object, accidental circumstances, proximate reason, and supreme eternal law
  speciesMoralisExObiecto      : U → QualitasMoralis
  differentiaMoralisVoluntatis : U → CausalitasModus
  bonitasExSoloObiecto         : QualifiedPred U RespectusBonitatisVoluntatis
  obiectumPropositumARatione   : U → U → Prop
  mensuraturARegula            : U → OrdoRegulaeMoralis → Prop
  subordinatioRegulae          : OrdoRegulaeMoralis → OrdoRegulaeMoralis → Prop

  -- Q19 aa. 5–6: Binding erring conscience & vincible vs. invincible ignorance via ActionCorridor
  dictamenConscientiae             : U → StatusConscientiae
  apprehensioSubRationeMali        : QualifiedPred U RespectusApprehensionisConscientiae
  causalitasApprehensionisErroneae : U → CausalitasModus
  genusIgnorantiaeActus            : U → Option GenusIgnorantiae

  -- Q19 aa. 7–10: Intention of end, objective/intensive quantity, & formal conformity to Divine will
  ordinaturAdFinemIntentionis   : U → U → Prop
  mensuraQuantitatisFinis       : U → Nat
  gradusIntensionisVoluntatis   : U → Nat
  quantitasBonitatisVoluntatis  : U → ModusQuantitatisBonitatis → Nat
  conformisVoluntatiDivinae     : U → Prop
  conformitasDivinaQualificata  : QualifiedPred U ModusConformitatisDivinae

  -- Q20 aa. 1–6: Interior/exterior unity, Wave-2 q20.a3 single-vs-dual goodness, & per se/per accidens events
  habetBonitatemExteriorem              : U → RatioBonitatisActusExterioris → Prop
  prioritasBonitatisExFine              : ParsActusHumani → ParsActusHumani → Prop
  totaBonitasExteriorisExVoluntate      : QualifiedPred U RatioBonitatisActusExterioris
  distinctioActusInteriorisEtExterioris : DistinctioReEtRatione U
  modusComparataeBonitatis              : U → ModusBonitatisComparataeQ20A3
  unaEtEademBonitasCumInteriore         : U → Prop
  bonitasMateriaOrdinataAdIntentionem   : U → U → Prop
  additBonitatemExteriorem              : QualifiedPred U ModusBonitatisComparataeQ20A3
  modusEventusActus                     : U → ModusEventusSequentis
  causalitasEventusSequentis            : U → CausalitasModus
  imputabilitasEventusSequentis         : QualifiedPred U ModusEventusSequentis
  motusNaturalisSubiacens               : U → U

  -- Q21 aa. 1–4: Graduated hierarchy of malum/peccatum/culpa, praise/blame, & justice-grounded merit
  estMalumInGenereNaturae            : U → Prop
  habetRationemRecti                 : U → Prop
  habetRationemPeccati               : U → Prop
  statusAgentis                      : U → StatusViae
  mediumMeriti                       : U → MediumVirtutis
  estInPotestateVoluntatis           : U → Prop
  estLaudabilis                      : U → Prop
  habetRationemCulpae                : U → Prop
  relatioMeritiEtIustitiae           : RelatioIurisEtLegis U U
  retributioDebitaVersus             : U → U → Prop
  meritoriusVelDemeritoriusApudDeum  : QualifiedPred U RespectusIustitiaeDivinae

/-! ## Total *Disputatio* Soundness & Per-Article First-Order Clauses -/

/-- Exact total *Disputatio* soundness across all 20 articles of `ST I-II, qq. 19–21` (positive and `= none` negative guards). -/
def DisputatioClusterSound {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  (∀ a : ArticulusQ19Q21, M.numObjections a = canonNumObjections a) ∧
  (∀ a : ArticulusQ19Q21, M.numSedContra a = canonNumSedContra a) ∧
  (∀ a : ArticulusQ19Q21, M.numResolutions a = canonNumResolutions a) ∧
  (∀ a : ArticulusQ19Q21, ∀ src : FonsResolutionis, ∀ tgt : ScopusDisputationis,
    M.disputatioEdge a src tgt = canonDisputatioEdge a src tgt)

/-- Standard 3-objection refutation helper (`RES_i -> OBJ_i = some .refutedPremise`, `.respondeo -> OBJ_1 = none`, `.res4 -> OBJ_4 = none`). -/
def disputatio_3obj_refuted {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U)
    (a : ArticulusQ19Q21) : Prop :=
  M.numObjections a = 3 ∧
  M.numSedContra a = 1 ∧
  M.numResolutions a = 3 ∧
  M.disputatioEdge a .res1 .obj1 = some .refutedPremise ∧
  M.disputatioEdge a .res2 .obj2 = some .refutedPremise ∧
  M.disputatioEdge a .res3 .obj3 = some .refutedPremise ∧
  M.disputatioEdge a .respondeo .obj1 = none ∧
  M.disputatioEdge a .res4 .obj4 = none

/-- `I-II.q19.a1`: Good and evil are *per se* differences of the act of the will specified by its object (`IP-0191`). -/
def clause_q19_a1 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0191_obiectum_ratio_et_subordinatio_legi_aeternae →
    estLexVera M.lexAeterna ∧
    (∀ u, M.estActusVoluntatis u →
      (M.actusCorridor u).genus = .actusHumanus ∧
      M.differentiaMoralisVoluntatis u = .perSe ∧
      M.speciesMoralisExObiecto u = (M.actusCorridor u).qualObiecti) ∧
    (∃ uBon uMal,
      M.estActusVoluntatis uBon ∧ M.estActusVoluntatis uMal ∧
      M.speciesMoralisExObiecto uBon = .bonum ∧
      M.speciesMoralisExObiecto uMal = .malum)

/-- `I-II.q19.a2`: Goodness of the will depends on the object alone *essentialiter* (`secundumQuid`), not *simpliciter* (`IP-0191`). -/
def clause_q19_a2 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0191_obiectum_ratio_et_subordinatio_legi_aeternae →
    (∀ u, M.estActusVoluntatis u → (M.actusCorridor u).qualObiecti = .bonum →
      ¬ M.bonitasExSoloObiecto.simpliciter u ∧
      M.bonitasExSoloObiecto.secundumQuid .exObiectoEssentialiter u ∧
      ¬ M.bonitasExSoloObiecto.secundumQuid .exCircumstantiisAccidentaliter u)

/-- `I-II.q19.a3`: Goodness of the will depends on `Ratio` apprehending and proposing the object (`IP-0191`). -/
def clause_q19_a3 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0191_obiectum_ratio_et_subordinatio_legi_aeternae →
    (∀ u, M.estActusVoluntatis u →
      M.obiectumPropositumARatione u (M.actusCorridor u).obiectumExterius ∧
      M.mensuraturARegula u .ratioHumanaRegulaProxima)

/-- `I-II.q19.a4`: Human reason is a subordinate measured rule under the supreme `LexAeterna` of `ActusPurus` (`IP-0191`). -/
def clause_q19_a4 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0191_obiectum_ratio_et_subordinatio_legi_aeternae →
    M.ontologia.gradus M.deusRegulaPrima = .actusPurusDeus ∧
    M.subordinatioRegulae .ratioHumanaRegulaProxima .lexAeternaRegulaSuprema ∧
    ¬ M.subordinatioRegulae .lexAeternaRegulaSuprema .ratioHumanaRegulaProxima ∧
    (∀ u, M.estActusVoluntatis u →
      M.mensuraturARegula u .lexAeternaRegulaSuprema ∧
      M.ontologia.habetPotentiamPass (M.actusCorridor u).agens)

/-- `I-II.q19.a5`: Acting against even an erring conscience is evil via `ActionCorridor.contra_conscientiam_semper_malum` (`IP-0192`). -/
def clause_q19_a5 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0192_conscientia_errans_et_bonum_ex_integra_causa →
    (∀ u, M.dictamenConscientiae u = (M.actusCorridor u).conscientia) ∧
    (∀ u, M.estActusVoluntatis u →
      (M.actusCorridor u).qualObiecti = .bonum →
      M.dictamenConscientiae u ≠ .recta →
      (M.actusCorridor u).sequiturConscientiam = false →
        M.causalitasApprehensionisErroneae u = .perAccidens ∧
        ¬ M.apprehensioSubRationeMali.simpliciter u ∧
        M.apprehensioSubRationeMali.secundumQuid .perAccidensExApprehensioneRationis u) ∧
    (∃ uErr,
      M.estActusVoluntatis uErr ∧
      (M.actusCorridor uErr).qualObiecti = .bonum ∧
      M.dictamenConscientiae uErr ≠ .recta ∧
      (M.actusCorridor uErr).sequiturConscientiam = false)

/-- `I-II.q19.a6`: Abiding by erring conscience fails to excuse under vincible/legal ignorance (`conscientia_erronea_vincibilis_non_excusat`) and excuses only under invincible circumstantial ignorance (`IP-0192`). -/
def clause_q19_a6 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0192_conscientia_errans_et_bonum_ex_integra_causa →
    (∀ u, M.estActusVoluntatis u →
      (M.actusCorridor u).conscientia = .erroneaVincibilis →
        M.genusIgnorantiaeActus u = some .ignorantiaVoluntariaVelIuris ∧
        M.causalitasApprehensionisErroneae u = .perSe) ∧
    (∀ u, M.estActusVoluntatis u →
      (M.actusCorridor u).conscientia = .erroneaInvincibilis →
      (M.actusCorridor u).sequiturConscientiam = true →
        M.genusIgnorantiaeActus u = some .ignorantiaInvincibilisCircumstantiae ∧
        M.causalitasApprehensionisErroneae u = .perAccidens ∧
        ¬ M.apprehensioSubRationeMali.simpliciter u ∧
        M.apprehensioSubRationeMali.secundumQuid .secundumNaturamObiecti u ∧
        (M.actusCorridor u).qualObiecti ≠ .malum ∧
        (M.actusCorridor u).qualCircumstantiae ≠ .malum ∧
        (M.actusCorridor u).qualFinis = .bonum) ∧
    (∃ uInv uVinc,
      M.estActusVoluntatis uInv ∧
      (M.actusCorridor uInv).conscientia = .erroneaInvincibilis ∧
      (M.actusCorridor uInv).sequiturConscientiam = true ∧
      M.estActusVoluntatis uVinc ∧
      (M.actusCorridor uVinc).conscientia = .erroneaVincibilis ∧
      (M.actusCorridor uVinc).sequiturConscientiam = true)

/-- `I-II.q19.a7`: Willing means depends on intention of the end, yet good intention never excuses an intrinsically evil means via `malum_ex_obiecto_non_excusatur_fine` (`IP-0193`). -/
def clause_q19_a7 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0193_intentio_finis_et_conformitas_voluntati_divinae →
    (∀ u, M.estActusVoluntatis u →
      M.ordinaturAdFinemIntentionis u (M.actusCorridor u).finisOperantis) ∧
    (∃ uMalFin uMalObjBonFin,
      M.estActusVoluntatis uMalFin ∧
      (M.actusCorridor uMalFin).qualObiecti = .bonum ∧
      (M.actusCorridor uMalFin).qualFinis = .malum ∧
      M.estActusVoluntatis uMalObjBonFin ∧
      (M.actusCorridor uMalObjBonFin).qualObiecti = .malum ∧
      (M.actusCorridor uMalObjBonFin).qualFinis = .bonum)

/-- `I-II.q19.a8`: Moral quantity of the will's act tracks both objective magnitude of the intended end and intensive fervor of the act (`IP-0193`). -/
def clause_q19_a8 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0193_intentio_finis_et_conformitas_voluntati_divinae →
    (∀ u, M.estActusVoluntatis u →
      M.quantitasBonitatisVoluntatis u .exMagnitudineFinis =
        M.mensuraQuantitatisFinis (M.actusCorridor u).finisOperantis ∧
      M.quantitasBonitatisVoluntatis u .exIntensioneActus =
        M.gradusIntensionisVoluntatis u) ∧
    (∃ uFerv uRem,
      M.estActusVoluntatis uFerv ∧ M.estActusVoluntatis uRem ∧
      estActusBonusSimpliciter (M.actusCorridor uFerv) ∧
      estActusBonusSimpliciter (M.actusCorridor uRem) ∧
      (M.actusCorridor uFerv).finisOperantis = (M.actusCorridor uRem).finisOperantis ∧
      M.gradusIntensionisVoluntatis uFerv > M.gradusIntensionisVoluntatis uRem)

/-- `I-II.q19.a9`: Goodness of the human will depends on conformity to the Divine will (`IP-0193`). -/
def clause_q19_a9 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0193_intentio_finis_et_conformitas_voluntati_divinae →
    (∀ u, M.estActusVoluntatis u →
      (estActusBonusSimpliciter (M.actusCorridor u) ↔ M.conformisVoluntatiDivinae u) ∧
      (estActusBonusSimpliciter (M.actusCorridor u) → M.lexAeterna.praecipit u))

/-- `I-II.q19.a10`: Conformity to Divine will is required formally in the universal *ratio* of `BonumCommune`, not materially in every particular *volitum* (`IP-0193`). -/
def clause_q19_a10 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0193_intentio_finis_et_conformitas_voluntati_divinae →
    (∀ u, M.estActusVoluntatis u → M.conformisVoluntatiDivinae u →
      ¬ M.conformitasDivinaQualificata.simpliciter u ∧
      M.conformitasDivinaQualificata.secundumQuid .formaliterInRationeVolendi u ∧
      ¬ M.conformitasDivinaQualificata.secundumQuid .materialiterInOmniVolito u ∧
      M.ordoModalis.conveniens (M.conformisVoluntatiDivinae u) ∧
      ¬ M.ordoModalis.necessariumAbsolute (M.conformisVoluntatiDivinae u))

/-- `I-II.q20.a1`: Twofold goodness of external acts (from due matter/circumstances and from ordering to the end, the latter *per prius* in the interior will, `IP-0194`). -/
def clause_q20_a1 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0194_unio_actus_interioris_et_exterioris_et_eventus →
    M.prioritasBonitatisExFine .actusInterior .actusExterior ∧
    ¬ M.prioritasBonitatisExFine .actusExterior .actusInterior ∧
    (∀ e, M.estActusExterior e →
      (M.actusCorridor e).genus = .actusHumanus ∧
      M.estActusVoluntatis (M.actusInteriorDeExteriore e) ∧
      ((M.actusCorridor e).qualFinis = .bonum ↔
        M.habetBonitatemExteriorem e .secundumOrdinemAdFinem) ∧
      ((M.actusCorridor e).qualObiecti = .bonum ∧ (M.actusCorridor e).qualCircumstantiae ≠ .malum ↔
        M.habetBonitatemExteriorem e .secundumDebitamMateriamEtCircumstantias))

/-- `I-II.q20.a2`: External act's goodness depends wholly on the will as to the end (`secundumOrdinemAdFinem`), not *simpliciter* as to due matter (`IP-0194`). -/
def clause_q20_a2 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0194_unio_actus_interioris_et_exterioris_et_eventus →
    (∀ e, M.estActusExterior e → (M.actusCorridor e).qualObiecti ≠ .indifferensInSpecie →
      ¬ M.totaBonitasExteriorisExVoluntate.simpliciter e ∧
      M.totaBonitasExteriorisExVoluntate.secundumQuid .secundumOrdinemAdFinem e ∧
      ¬ M.totaBonitasExteriorisExVoluntate.secundumQuid .secundumDebitamMateriamEtCircumstantias e)

/-- `I-II.q20.a3`: Wave-2 single goodness when exterior act is indifferent in itself (`bonitasExFineTantum`) vs. distinct ordered goodness when determinate in matter and circumstances (`bonitasExMateriaEtCircumstantiis`), grounded in hylomorphic moral unity (`IP-0194`). -/
def clause_q20_a3 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0194_unio_actus_interioris_et_exterioris_et_eventus →
    (∀ e, M.estActusExterior e →
      let i := M.actusInteriorDeExteriore e
      M.distinctioActusInteriorisEtExterioris.idemRe i e ∧
      M.distinctioActusInteriorisEtExterioris.differensRatione i e ∧
      ((M.actusCorridor e).qualObiecti = .indifferensInSpecie →
        M.modusComparataeBonitatis e = .bonitasExFineTantum ∧
        M.unaEtEademBonitasCumInteriore e) ∧
      ((M.actusCorridor e).qualObiecti ≠ .indifferensInSpecie →
        M.modusComparataeBonitatis e = .bonitasExMateriaEtCircumstantiis ∧
        ¬ M.unaEtEademBonitasCumInteriore e ∧
        M.bonitasMateriaOrdinataAdIntentionem e i)) ∧
    (∃ eFine eMat,
      M.estActusExterior eFine ∧
      (M.actusCorridor eFine).qualObiecti = .indifferensInSpecie ∧
      estActusBonusSimpliciter (M.actusCorridor eFine) ∧
      M.estActusExterior eMat ∧
      (M.actusCorridor eMat).qualObiecti = .bonum ∧
      estActusBonusSimpliciter (M.actusCorridor eMat))

/-- `I-II.q20.a4`: External execution does not *per se* add goodness from the end alone, yet adds moral completion and perfection *secundum materiam et circumstantias* (`IP-0194`). -/
def clause_q20_a4 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0194_unio_actus_interioris_et_exterioris_et_eventus →
    (∀ e, M.estActusExterior e → (M.actusCorridor e).qualObiecti = .bonum →
      estActusBonusSimpliciter (M.actusCorridor e) →
        ¬ M.additBonitatemExteriorem.simpliciter e ∧
        ¬ M.additBonitatemExteriorem.secundumQuid .bonitasExFineTantum e ∧
        M.additBonitatemExteriorem.secundumQuid .bonitasExMateriaEtCircumstantiis e)

/-- `I-II.q20.a5`: Foreseen or *per se* (*ut in pluribus*) consequences increase moral weight, whereas unforeseen *per accidens* events do not (`IP-0194`). -/
def clause_q20_a5 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0194_unio_actus_interioris_et_exterioris_et_eventus →
    (∀ e, M.estActusExterior e →
      (M.modusEventusActus e = .praecogitatusVelPerSe →
        M.causalitasEventusSequentis e = .perSe ∧
        M.imputabilitasEventusSequentis.secundumQuid .praecogitatusVelPerSe e) ∧
      (M.modusEventusActus e = .nonPraecogitatusEtPerAccidens →
        M.causalitasEventusSequentis e = .perAccidens ∧
        ¬ M.imputabilitasEventusSequentis.simpliciter e ∧
        M.imputabilitasEventusSequentis.secundumQuid .praecogitatusVelPerSe e ∧
        ¬ M.imputabilitasEventusSequentis.secundumQuid .nonPraecogitatusEtPerAccidens e)) ∧
    (∃ ePerSe ePerAcc,
      M.estActusExterior ePerSe ∧
      M.modusEventusActus ePerSe = .praecogitatusVelPerSe ∧
      M.estActusExterior ePerAcc ∧
      M.modusEventusActus ePerAcc = .nonPraecogitatusEtPerAccidens)

/-- `I-II.q20.a6`: One continuous natural motion (`Motus`) can underlie multiple distinct moral acts of opposite moral quality, while no single moral act is both good and evil (`IP-0194`). -/
def clause_q20_a6 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0194_unio_actus_interioris_et_exterioris_et_eventus →
    (∃ e1 e2,
      M.estActusExterior e1 ∧ M.estActusExterior e2 ∧
      e1 ≠ e2 ∧
      M.motusNaturalisSubiacens e1 = M.motusNaturalisSubiacens e2 ∧
      estActusBonusSimpliciter (M.actusCorridor e1) ∧
      estActusMalusSimpliciter (M.actusCorridor e2))

/-- `I-II.q21.a1`: Evil is wider than sin, non-deliberate `actusHominis` is neither right nor sinful, and every concrete deliberate `actusHumanus` is right iff good and sinful iff evil (`IP-0195`). -/
def clause_q21_a1 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0195_rectitudo_culpa_et_meritum_secundum_iustitiam →
    (∀ u, M.habetRationemPeccati u → M.estMalumInGenereNaturae u) ∧
    (∃ xNat, M.estMalumInGenereNaturae xNat ∧ ¬ M.habetRationemPeccati xNat ∧
      (M.actusCorridor xNat).genus = .actusHominis) ∧
    (∀ u, (M.actusCorridor u).genus = .actusHominis →
      ¬ M.habetRationemRecti u ∧ ¬ M.habetRationemPeccati u) ∧
    (∀ u, (M.actusCorridor u).genus = .actusHumanus →
      (M.actusCorridor u).qualFinis ≠ .indifferensInSpecie ∧
      M.statusAgentis u = .inVia ∧
      M.mediumMeriti u = .mediumRei ∧
      (estActusBonusSimpliciter (M.actusCorridor u) ↔ M.habetRationemRecti u) ∧
      (estActusMalusSimpliciter (M.actusCorridor u) ↔ M.habetRationemPeccati u))

/-- `I-II.q21.a2`: Sin/defect is wider than imputable `culpa`, while every deliberate `actusHumanus` is in the power of the will and deserves praise when right and blame (`culpa`) when sinful (`IP-0195`). -/
def clause_q21_a2 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0195_rectitudo_culpa_et_meritum_secundum_iustitiam →
    (∃ xNonImp, M.estMalumInGenereNaturae xNonImp ∧
      ¬ M.estInPotestateVoluntatis xNonImp ∧ ¬ M.habetRationemCulpae xNonImp) ∧
    (∀ u, (M.actusCorridor u).genus = .actusHumanus →
      M.estInPotestateVoluntatis u ∧
      (M.habetRationemRecti u ↔ M.estLaudabilis u) ∧
      (M.habetRationemPeccati u ↔ M.habetRationemCulpae u))

/-- `I-II.q21.a3`: Merit and demerit presuppose objective justice (`ipsaResIusta`, `mediumRei`) and alterity (`estAlteritas`, `alter ≠ agens`, `IP-0195`). -/
def clause_q21_a3 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0195_rectitudo_culpa_et_meritum_secundum_iustitiam →
    (∀ u, (M.actusCorridor u).genus = .actusHumanus →
      M.relatioMeritiEtIustitiae.ipsaResIusta u ∧
      M.relatioMeritiEtIustitiae.estAlteritas u ∧
      M.relatioMeritiEtIustitiae.ratioIuris M.deusRegulaPrima u ∧
      ∃ alter, alter ≠ (M.actusCorridor u).agens ∧
        alter ≠ M.deusRegulaPrima ∧
        M.retributioDebitaVersus u alter)

/-- `I-II.q21.a4`: Every human act is meritorious or demeritorious before God (`apud Deum`) not by absolute equality (`secundumAbsolutamAequalitatem`) but by proportional divine governance of the universal common good (`IP-0195`). -/
def clause_q21_a4 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  M.ip.ip_0195_rectitudo_culpa_et_meritum_secundum_iustitiam →
    (∀ u, (M.actusCorridor u).genus = .actusHumanus →
      ¬ M.meritoriusVelDemeritoriusApudDeum.simpliciter u ∧
      ¬ M.meritoriusVelDemeritoriusApudDeum.secundumQuid .secundumAbsolutamAequalitatem u ∧
      M.meritoriusVelDemeritoriusApudDeum.secundumQuid .secundumProportionemGubernationisDivinae u ∧
      M.retributioDebitaVersus u M.deusRegulaPrima)

/-! ## Master Cluster Body (`RespondeoBody`) -/

/--
Restrictive first-order conjunction encoding Aquinas's core doctrines across all 20 articles of
`ST I-II, qq. 19–21`, explicit `IP-0191..IP-0195` bridge premises, `ActionCorridor` constraints,
and total negatively-guarded `Option` *Disputatio* soundness.
-/
def RespondeoBody {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) : Prop :=
  allNonPhysicalIP M.ip ∧
  DisputatioClusterSound M ∧
  clause_q19_a1 M ∧
  clause_q19_a2 M ∧
  clause_q19_a3 M ∧
  clause_q19_a4 M ∧
  clause_q19_a5 M ∧
  clause_q19_a6 M ∧
  clause_q19_a7 M ∧
  clause_q19_a8 M ∧
  clause_q19_a9 M ∧
  clause_q19_a10 M ∧
  clause_q20_a1 M ∧
  clause_q20_a2 M ∧
  clause_q20_a3 M ∧
  clause_q20_a4 M ∧
  clause_q20_a5 M ∧
  clause_q20_a6 M ∧
  clause_q21_a1 M ∧
  clause_q21_a2 M ∧
  clause_q21_a3 M ∧
  clause_q21_a4 M

/-! ## Question 19: De bonitate et malitia interioris actus voluntatis (`I-II.q19.a1` – `I-II.q19.a10`) -/

/--
@provenance st_id="I-II.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "PerSe", "Esse"]
@english_summary "Good and evil are essential (per se) differences of the act of the will because the will's act receives its moral species from its object within actusHumanus (≠ actusHominis via bridge_ip_0191_regula_rationis_et_lex_aeterna). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q19_a1 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    (∀ u, M.estActusVoluntatis u →
      (M.actusCorridor u).genus ≠ .actusHominis ∧
      M.differentiaMoralisVoluntatis u = .perSe ∧
      M.speciesMoralisExObiecto u = (M.actusCorridor u).qualObiecti) ∧
    (∃ uBon uMal,
      M.estActusVoluntatis uBon ∧ M.estActusVoluntatis uMal ∧
      M.speciesMoralisExObiecto uBon = .bonum ∧
      M.speciesMoralisExObiecto uMal = .malum) ∧
    M.disputatioEdge .q19_a1 .res1 .obj1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q19_a1 .res2 .obj2 = some .refutedPremise ∧
    M.disputatioEdge .q19_a1 .res3 .obj3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q19_a1 .respondeo .obj1 = none ∧
    M.disputatioEdge .q19_a1 .res4 .obj4 = none := by
  have hIP1 := hB.1.1
  have hDisp := hB.2.1.2.2.2
  have ⟨hLex, hUniv, hEx⟩ := hB.2.2.1 hIP1
  refine ⟨?_, hEx, hDisp .q19_a1 .res1 .obj1, hDisp .q19_a1 .res2 .obj2,
    hDisp .q19_a1 .res3 .obj3, hDisp .q19_a1 .respondeo .obj1, hDisp .q19_a1 .res4 .obj4⟩
  intro u hu
  have ⟨hGen, hPerSe, hSpec⟩ := hUniv u hu
  have hBridge :=
    bridge_ip_0191_regula_rationis_et_lex_aeterna M.ip M.lexAeterna (M.actusCorridor u).genus
      hIP1 (fun _ => ⟨hLex, hGen⟩)
  exact ⟨hBridge.2.2, hPerSe, hSpec⟩

/--
@provenance st_id="I-II.q19.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "Accidens", "Simpliciter", "SecundumQuid"]
@english_summary "The goodness of the will depends on the object alone essentially (secundum quid exObiectoEssentialiter), not simpliciter, because accidental circumstances also contribute secondary moral goodness (IP-0191 + distinguo_simpliciter_secundumQuid). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q19_a2 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    (∀ u, M.estActusVoluntatis u → (M.actusCorridor u).qualObiecti = .bonum →
      (M.actusCorridor u).genus ≠ .actusHominis ∧
      ¬ M.bonitasExSoloObiecto.simpliciter u ∧
      M.bonitasExSoloObiecto.secundumQuid .exObiectoEssentialiter u ∧
      ¬ M.bonitasExSoloObiecto.secundumQuid .exCircumstantiisAccidentaliter u) ∧
    M.disputatioEdge .q19_a2 .res1 .obj1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q19_a2 .res2 .obj2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q19_a2 .res3 .obj3 = some .refutedPremise ∧
    M.disputatioEdge .q19_a2 .respondeo .obj2 = none := by
  have hIP1 := hB.1.1
  have hDisp := hB.2.1.2.2.2
  have ⟨hLex, hUniv1, _⟩ := hB.2.2.1 hIP1
  have hA2 := hB.2.2.2.1 hIP1
  refine ⟨?_, hDisp .q19_a2 .res1 .obj1, hDisp .q19_a2 .res2 .obj2,
    hDisp .q19_a2 .res3 .obj3, hDisp .q19_a2 .respondeo .obj2⟩
  intro u hu hObj
  have hBridge :=
    bridge_ip_0191_regula_rationis_et_lex_aeterna M.ip M.lexAeterna (M.actusCorridor u).genus
      hIP1 (fun _ => ⟨hLex, (hUniv1 u hu).1⟩)
  have ⟨hNSimp, hEss, hNAcc⟩ := hA2 u hu hObj
  have hDist :=
    distinguo_simpliciter_secundumQuid M.bonitasExSoloObiecto u .exObiectoEssentialiter hNSimp hEss
  exact ⟨hBridge.2.2, hDist.1, hDist.2, hNAcc⟩

/--
@provenance st_id="I-II.q19.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Because the goodness of the will depends properly on its object and the object is apprehended and proposed to the will by reason (Ratio), the goodness of the will depends proximately on reason under estOrdinatioRationis (bridge_ip_0191). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q19_a3 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    M.lexAeterna.estOrdinatioRationis ∧
    (∀ u, M.estActusVoluntatis u →
      M.obiectumPropositumARatione u (M.actusCorridor u).obiectumExterius ∧
      M.mensuraturARegula u .ratioHumanaRegulaProxima ∧
      (M.actusCorridor u).genus ≠ .actusHominis) ∧
    M.disputatioEdge .q19_a3 .res1 .obj1 = some .refutedPremise ∧
    M.disputatioEdge .q19_a3 .res2 .obj2 = some .refutedPremise ∧
    M.disputatioEdge .q19_a3 .res3 .obj3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q19_a3 .respondeo .obj3 = none := by
  have hIP1 := hB.1.1
  have hDisp := hB.2.1.2.2.2
  have ⟨hLex, hUniv1, _⟩ := hB.2.2.1 hIP1
  have hA3 := hB.2.2.2.2.1 hIP1
  have hBridge0 :=
    bridge_ip_0191_regula_rationis_et_lex_aeterna M.ip M.lexAeterna .actusHumanus
      hIP1 (fun _ => ⟨hLex, rfl⟩)
  refine ⟨hBridge0.1, ?_, hDisp .q19_a3 .res1 .obj1, hDisp .q19_a3 .res2 .obj2,
    hDisp .q19_a3 .res3 .obj3, hDisp .q19_a3 .respondeo .obj3⟩
  intro u hu
  have hBridge :=
    bridge_ip_0191_regula_rationis_et_lex_aeterna M.ip M.lexAeterna (M.actusCorridor u).genus
      hIP1 (fun _ => ⟨hLex, (hUniv1 u hu).1⟩)
  have ⟨hProp, hReg⟩ := hA3 u hu
  exact ⟨hProp, hReg, hBridge.2.2⟩

/--
@provenance st_id="I-II.q19.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "LexAeterna", "Lex"]
@english_summary "Because human agents have passive potency whereas Divine Reason is ActusPurus (actusPurus_excludit_compositionem + bridge_ip_0191), human reason is asymmetrically subordinated to LexAeterna. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q19_a4 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    M.lexAeterna.estOrdinatioRationis ∧
    M.lexAeterna.adBonumCommune ∧
    M.ontologia.esseIdemCumEssentia M.deusRegulaPrima ∧
    M.subordinatioRegulae .ratioHumanaRegulaProxima .lexAeternaRegulaSuprema ∧
    ¬ M.subordinatioRegulae .lexAeternaRegulaSuprema .ratioHumanaRegulaProxima ∧
    (∀ u, M.estActusVoluntatis u →
      M.mensuraturARegula u .lexAeternaRegulaSuprema ∧
      (M.actusCorridor u).agens ≠ M.deusRegulaPrima) ∧
    disputatio_3obj_refuted M .q19_a4 := by
  have hIP1 := hB.1.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨hLex, _, _⟩ := hB.2.2.1 hIP1
  have ⟨hDeus, hSub, hNSub, hAgents⟩ := hB.2.2.2.2.2.1 hIP1
  have hBridge :=
    bridge_ip_0191_regula_rationis_et_lex_aeterna M.ip M.lexAeterna .actusHumanus
      hIP1 (fun _ => ⟨hLex, rfl⟩)
  have hPurus := actusPurus_excludit_compositionem M.ontologia M.deusRegulaPrima hDeus
  refine ⟨hBridge.1, hBridge.2.1, hPurus.1, hSub, hNSub, ?_,
    ⟨hNO .q19_a4, hNS .q19_a4, hNR .q19_a4,
      hDisp .q19_a4 .res1 .obj1, hDisp .q19_a4 .res2 .obj2, hDisp .q19_a4 .res3 .obj3,
      hDisp .q19_a4 .respondeo .obj1, hDisp .q19_a4 .res4 .obj4⟩⟩
  intro u hu
  have ⟨hMens, hPass⟩ := hAgents u hu
  refine ⟨hMens, ?_⟩
  intro hEq
  rw [hEq] at hPass
  exact hPurus.2.1 hPass

/--
@provenance st_id="I-II.q19.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conscientia", "Ratio", "PerAccidens"]
@english_summary "Acting against conscience is always evil simpliciter via ActionCorridor.contra_conscientiam_semper_malum, even when conscience errs per accidens about an exteriorly good object (bridge_ip_0192_conscientia_per_accidens_distinguo). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q19_a5 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    (∀ u, M.estActusVoluntatis u → (M.actusCorridor u).sequiturConscientiam = false →
      estActusMalusSimpliciter (M.actusCorridor u) ∧
      ¬ estActusBonusSimpliciter (M.actusCorridor u)) ∧
    (∃ uErr,
      M.estActusVoluntatis uErr ∧
      (M.actusCorridor uErr).qualObiecti = .bonum ∧
      M.dictamenConscientiae uErr ≠ .recta ∧
      M.causalitasApprehensionisErroneae uErr ≠ .perSe ∧
      ¬ M.apprehensioSubRationeMali.simpliciter uErr ∧
      M.apprehensioSubRationeMali.secundumQuid .perAccidensExApprehensioneRationis uErr ∧
      estActusMalusSimpliciter (M.actusCorridor uErr) ∧
      ¬ estActusBonusSimpliciter (M.actusCorridor uErr)) ∧
    disputatio_3obj_refuted M .q19_a5 := by
  have hIP1 := hB.1.1
  have hIP2 := hB.1.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨_, hUniv1, _⟩ := hB.2.2.1 hIP1
  have ⟨_, hPerAcc, ⟨uErr, huErr, hBon, hNRect, hContra⟩⟩ := hB.2.2.2.2.2.2.1 hIP2
  have hUnivContra :
      ∀ u, M.estActusVoluntatis u → (M.actusCorridor u).sequiturConscientiam = false →
        estActusMalusSimpliciter (M.actusCorridor u) ∧
        ¬ estActusBonusSimpliciter (M.actusCorridor u) := by
    intro u hu hSeqF
    exact contra_conscientiam_semper_malum (M.actusCorridor u) (hUniv1 u hu).1 hSeqF
  have hErrSpec := hPerAcc uErr huErr hBon hNRect hContra
  have hBridge :=
    bridge_ip_0192_conscientia_per_accidens_distinguo M.ip M.apprehensioSubRationeMali
      uErr .perAccidensExApprehensioneRationis (M.causalitasApprehensionisErroneae uErr)
      hIP2 (fun _ => hErrSpec)
  have hMalErr := hUnivContra uErr huErr hContra
  exact ⟨hUnivContra,
    ⟨uErr, huErr, hBon, hNRect, hBridge.1, hBridge.2.1, hBridge.2.2, hMalErr.1, hMalErr.2⟩,
    ⟨hNO .q19_a5, hNS .q19_a5, hNR .q19_a5,
      hDisp .q19_a5 .res1 .obj1, hDisp .q19_a5 .res2 .obj2, hDisp .q19_a5 .res3 .obj3,
      hDisp .q19_a5 .respondeo .obj1, hDisp .q19_a5 .res4 .obj4⟩⟩

/--
@provenance st_id="I-II.q19.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conscientia", "Ratio", "Lex"]
@english_summary "Following a vincibly erring conscience fails to excuse via ActionCorridor.conscientia_erronea_vincibilis_non_excusat (ignorantiaVoluntariaVelIuris), whereas invincible circumstantial error excuses per accidens (bridge_ip_0192). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q19_a6 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    (∀ u, M.estActusVoluntatis u → (M.actusCorridor u).conscientia = .erroneaVincibilis →
      M.genusIgnorantiaeActus u = some .ignorantiaVoluntariaVelIuris ∧
      estActusMalusSimpliciter (M.actusCorridor u) ∧
      ¬ estActusBonusSimpliciter (M.actusCorridor u)) ∧
    (∃ uInv uVinc,
      M.estActusVoluntatis uInv ∧
      M.genusIgnorantiaeActus uInv = some .ignorantiaInvincibilisCircumstantiae ∧
      M.causalitasApprehensionisErroneae uInv ≠ .perSe ∧
      estActusBonusSimpliciter (M.actusCorridor uInv) ∧
      M.estActusVoluntatis uVinc ∧
      M.genusIgnorantiaeActus uVinc = some .ignorantiaVoluntariaVelIuris ∧
      estActusMalusSimpliciter (M.actusCorridor uVinc) ∧
      ¬ estActusBonusSimpliciter (M.actusCorridor uVinc)) ∧
    disputatio_3obj_refuted M .q19_a6 := by
  have hIP1 := hB.1.1
  have hIP2 := hB.1.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨_, hUniv1, _⟩ := hB.2.2.1 hIP1
  have ⟨hVincRule, hInvRule, ⟨uInv, uVinc, huInv, hCInv, hSInv, huVinc, hCVinc, _⟩⟩ :=
    hB.2.2.2.2.2.2.2.1 hIP2
  have hUnivVinc :
      ∀ u, M.estActusVoluntatis u → (M.actusCorridor u).conscientia = .erroneaVincibilis →
        M.genusIgnorantiaeActus u = some .ignorantiaVoluntariaVelIuris ∧
        estActusMalusSimpliciter (M.actusCorridor u) ∧
        ¬ estActusBonusSimpliciter (M.actusCorridor u) := by
    intro u hu hCV
    have hMal := conscientia_erronea_vincibilis_non_excusat (M.actusCorridor u) (hUniv1 u hu).1 hCV
    exact ⟨(hVincRule u hu hCV).1, hMal.1, hMal.2⟩
  have ⟨hGenInv, hCausInv, hNSimpInv, hSecInv, hNObjInv, hNCircInv, hFinInv⟩ :=
    hInvRule uInv huInv hCInv hSInv
  have hBridge :=
    bridge_ip_0192_conscientia_per_accidens_distinguo M.ip M.apprehensioSubRationeMali
      uInv .secundumNaturamObiecti (M.causalitasApprehensionisErroneae uInv)
      hIP2 (fun _ => ⟨hCausInv, hNSimpInv, hSecInv⟩)
  have hBonusInv : estActusBonusSimpliciter (M.actusCorridor uInv) :=
    ⟨(hUniv1 uInv huInv).1, hNObjInv, hNCircInv, hFinInv, hSInv, Or.inr hCInv⟩
  have hMalVinc := hUnivVinc uVinc huVinc hCVinc
  exact ⟨hUnivVinc,
    ⟨uInv, uVinc, huInv, hGenInv, hBridge.1, hBonusInv,
      huVinc, hMalVinc.1, hMalVinc.2.1, hMalVinc.2.2⟩,
    ⟨hNO .q19_a6, hNS .q19_a6, hNR .q19_a6,
      hDisp .q19_a6 .res1 .obj1, hDisp .q19_a6 .res2 .obj2, hDisp .q19_a6 .res3 .obj3,
      hDisp .q19_a6 .respondeo .obj1, hDisp .q19_a6 .res4 .obj4⟩⟩

/--
@provenance st_id="I-II.q19.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "Ratio", "ActusHumanus"]
@english_summary "Goodness in willing means depends on intention of the end, so an evil end corrupts the act while a good end never excuses an intrinsically evil means via ActionCorridor.malum_ex_obiecto_non_excusatur_fine (IP-0193 + bridge_ip_0191). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q19_a7 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    (∀ u, M.estActusVoluntatis u →
      M.ordinaturAdFinemIntentionis u (M.actusCorridor u).finisOperantis ∧
      (M.actusCorridor u).genus ≠ .actusHominis) ∧
    (∀ u, M.estActusVoluntatis u → (M.actusCorridor u).qualObiecti = .malum →
      estActusMalusSimpliciter (M.actusCorridor u) ∧
      ¬ estActusBonusSimpliciter (M.actusCorridor u)) ∧
    (∃ uMalFin uMalObjBonFin,
      M.estActusVoluntatis uMalFin ∧
      (M.actusCorridor uMalFin).qualObiecti = .bonum ∧
      estActusMalusSimpliciter (M.actusCorridor uMalFin) ∧
      M.estActusVoluntatis uMalObjBonFin ∧
      (M.actusCorridor uMalObjBonFin).qualFinis = .bonum ∧
      estActusMalusSimpliciter (M.actusCorridor uMalObjBonFin) ∧
      ¬ estActusBonusSimpliciter (M.actusCorridor uMalObjBonFin)) ∧
    disputatio_3obj_refuted M .q19_a7 := by
  have hIP1 := hB.1.1
  have hIP3 := hB.1.2.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨hLex, hUniv1, _⟩ := hB.2.2.1 hIP1
  have ⟨hOrd, ⟨uMF, uMO, huMF, hObjB, hFinM, huMO, hObjM, hFinB⟩⟩ :=
    hB.2.2.2.2.2.2.2.2.1 hIP3
  have hNoExc :
      ∀ u, M.estActusVoluntatis u → (M.actusCorridor u).qualObiecti = .malum →
        estActusMalusSimpliciter (M.actusCorridor u) ∧
        ¬ estActusBonusSimpliciter (M.actusCorridor u) := by
    intro u hu hOM
    exact malum_ex_obiecto_non_excusatur_fine (M.actusCorridor u) (hUniv1 u hu).1 hOM
  have hMalMF : estActusMalusSimpliciter (M.actusCorridor uMF) :=
    ⟨(hUniv1 uMF huMF).1, Or.inr (Or.inr (Or.inl hFinM))⟩
  have hMalMO := hNoExc uMO huMO hObjM
  refine ⟨?_, hNoExc, ⟨uMF, uMO, huMF, hObjB, hMalMF, huMO, hFinB, hMalMO.1, hMalMO.2⟩,
    ⟨hNO .q19_a7, hNS .q19_a7, hNR .q19_a7,
      hDisp .q19_a7 .res1 .obj1, hDisp .q19_a7 .res2 .obj2, hDisp .q19_a7 .res3 .obj3,
      hDisp .q19_a7 .respondeo .obj1, hDisp .q19_a7 .res4 .obj4⟩⟩
  intro u hu
  have hBridge :=
    bridge_ip_0191_regula_rationis_et_lex_aeterna M.ip M.lexAeterna (M.actusCorridor u).genus
      hIP1 (fun _ => ⟨hLex, (hUniv1 u hu).1⟩)
  exact ⟨hOrd u hu, hBridge.2.2⟩

/--
@provenance st_id="I-II.q19.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "ActusHumanus"]
@english_summary "The degree of goodness in the will tracks both the objective magnitude of the intended end and the intensive fervor of the act, witnessing strictly distinct intensive degrees toward the same end (IP-0193). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q19_a8 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    (∀ u, M.estActusVoluntatis u →
      M.quantitasBonitatisVoluntatis u .exMagnitudineFinis =
        M.mensuraQuantitatisFinis (M.actusCorridor u).finisOperantis ∧
      M.quantitasBonitatisVoluntatis u .exIntensioneActus =
        M.gradusIntensionisVoluntatis u) ∧
    (∃ uFerv uRem,
      M.estActusVoluntatis uFerv ∧ M.estActusVoluntatis uRem ∧
      M.quantitasBonitatisVoluntatis uFerv .exMagnitudineFinis =
        M.quantitasBonitatisVoluntatis uRem .exMagnitudineFinis ∧
      M.quantitasBonitatisVoluntatis uFerv .exIntensioneActus >
        M.quantitasBonitatisVoluntatis uRem .exIntensioneActus) ∧
    disputatio_3obj_refuted M .q19_a8 := by
  have hIP3 := hB.1.2.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨hQuant, ⟨uF, uR, huF, huR, _, _, hSameFin, hGt⟩⟩ :=
    hB.2.2.2.2.2.2.2.2.2.1 hIP3
  have ⟨hFMag, hFInt⟩ := hQuant uF huF
  have ⟨hRMag, hRInt⟩ := hQuant uR huR
  refine ⟨hQuant, ⟨uF, uR, huF, huR, ?_, ?_⟩,
    ⟨hNO .q19_a8, hNS .q19_a8, hNR .q19_a8,
      hDisp .q19_a8 .res1 .obj1, hDisp .q19_a8 .res2 .obj2, hDisp .q19_a8 .res3 .obj3,
      hDisp .q19_a8 .respondeo .obj1, hDisp .q19_a8 .res4 .obj4⟩⟩
  · rw [hFMag, hRMag, hSameFin]
  · rw [hFInt, hRInt]; exact hGt

/--
@provenance st_id="I-II.q19.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "BonumCommune"]
@english_summary "Goodness of the human will depends on conformity to the Divine will under LexAeterna ordered adBonumCommune (IP-0193 + bridge_ip_0191). Non-bijective Disputatio: 1 RES (RES_1->OBJ_1) + DirectResp:OBJ_2,OBJ_3 with explicit = none guards on ad replies to OBJ_2,OBJ_3. [RES_1->OBJ_1:REFUTED_PREMISE; DirectResp:OBJ_2,OBJ_3]"
-/
theorem thm_I_II_q19_a9 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    M.lexAeterna.adBonumCommune ∧
    (∀ u, M.estActusVoluntatis u →
      (estActusBonusSimpliciter (M.actusCorridor u) ↔ M.conformisVoluntatiDivinae u) ∧
      (estActusBonusSimpliciter (M.actusCorridor u) → M.lexAeterna.praecipit u)) ∧
    M.numResolutions .q19_a9 = 1 ∧
    M.disputatioEdge .q19_a9 .res1 .obj1 = some .refutedPremise ∧
    M.disputatioEdge .q19_a9 .respondeo .obj2 = some .directRespondeo ∧
    M.disputatioEdge .q19_a9 .respondeo .obj3 = some .directRespondeo ∧
    (∀ r : FonsResolutionis, r ≠ .respondeo →
      M.disputatioEdge .q19_a9 r .obj2 = none ∧
      M.disputatioEdge .q19_a9 r .obj3 = none) := by
  have hIP1 := hB.1.1
  have hIP3 := hB.1.2.2.1
  have ⟨_, _, hNR, hDisp⟩ := hB.2.1
  have ⟨hLex, _, _⟩ := hB.2.2.1 hIP1
  have hA9 := hB.2.2.2.2.2.2.2.2.2.2.1 hIP3
  have hBridge :=
    bridge_ip_0191_regula_rationis_et_lex_aeterna M.ip M.lexAeterna .actusHumanus
      hIP1 (fun _ => ⟨hLex, rfl⟩)
  refine ⟨hBridge.2.1, hA9, hNR .q19_a9,
    hDisp .q19_a9 .res1 .obj1,
    hDisp .q19_a9 .respondeo .obj2,
    hDisp .q19_a9 .respondeo .obj3, ?_⟩
  intro r hr
  cases r with
  | respondeo => exact False.elim (hr rfl)
  | res1 | res2 | res3 | res4 | res5 =>
      exact ⟨hDisp .q19_a9 _ .obj2, hDisp .q19_a9 _ .obj3⟩

/--
@provenance st_id="I-II.q19.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "BonumCommune", "Intentio"]
@english_summary "Good human willing requires conformity to the Divine will formally in the universal ratio of BonumCommune, not materially in every particular volitum (IP-0193 + bridge_ip_0191 + distinguo_simpliciter_secundumQuid). Preserves Wave-1 non-bijective multi-SC Disputatio (3 OBJ, 3 SC, 5 RES, DirectResp:OBJ_3, RES_3..5->SC_1..3:QUALIFIED_SED_CONTRA) with = none negative guards. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; DirectResp:OBJ_3; RES_3->SC_1:QUALIFIED_SED_CONTRA; RES_4->SC_2:QUALIFIED_SED_CONTRA; RES_5->SC_3:QUALIFIED_SED_CONTRA]"
-/
theorem thm_I_II_q19_a10 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    M.lexAeterna.adBonumCommune ∧
    (∀ u, M.estActusVoluntatis u → M.conformisVoluntatiDivinae u →
      ¬ M.conformitasDivinaQualificata.simpliciter u ∧
      M.conformitasDivinaQualificata.secundumQuid .formaliterInRationeVolendi u ∧
      ¬ M.conformitasDivinaQualificata.secundumQuid .materialiterInOmniVolito u ∧
      M.ordoModalis.possibile (M.conformisVoluntatiDivinae u) ∧
      ¬ M.ordoModalis.necessariumAbsolute (M.conformisVoluntatiDivinae u)) ∧
    M.numObjections .q19_a10 = 3 ∧
    M.numSedContra .q19_a10 = 3 ∧
    M.numResolutions .q19_a10 = 5 ∧
    M.disputatioEdge .q19_a10 .res1 .obj1 = some .refutedPremise ∧
    M.disputatioEdge .q19_a10 .res2 .obj2 = some .refutedPremise ∧
    M.disputatioEdge .q19_a10 .respondeo .obj3 = some .directRespondeo ∧
    M.disputatioEdge .q19_a10 .res3 .sc1 = some .qualifiedSedContra ∧
    M.disputatioEdge .q19_a10 .res4 .sc2 = some .qualifiedSedContra ∧
    M.disputatioEdge .q19_a10 .res5 .sc3 = some .qualifiedSedContra ∧
    (∀ r : FonsResolutionis, r ≠ .respondeo →
      M.disputatioEdge .q19_a10 r .obj3 = none) := by
  have hIP1 := hB.1.1
  have hIP3 := hB.1.2.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨hLex, _, _⟩ := hB.2.2.1 hIP1
  have hA10 := hB.2.2.2.2.2.2.2.2.2.2.2.1 hIP3
  have hBridge :=
    bridge_ip_0191_regula_rationis_et_lex_aeterna M.ip M.lexAeterna .actusHumanus
      hIP1 (fun _ => ⟨hLex, rfl⟩)
  refine ⟨hBridge.2.1, ?_, hNO .q19_a10, hNS .q19_a10, hNR .q19_a10,
    hDisp .q19_a10 .res1 .obj1,
    hDisp .q19_a10 .res2 .obj2,
    hDisp .q19_a10 .respondeo .obj3,
    hDisp .q19_a10 .res3 .sc1,
    hDisp .q19_a10 .res4 .sc2,
    hDisp .q19_a10 .res5 .sc3, ?_⟩
  · intro u hu hConf
    have ⟨hNSimp, hForm, hNMat, hConv, hNAbs⟩ := hA10 u hu hConf
    have hDist :=
      distinguo_simpliciter_secundumQuid M.conformitasDivinaQualificata u
        .formaliterInRationeVolendi hNSimp hForm
    exact ⟨hDist.1, hDist.2, hNMat, M.ordoModalis.conv_impl_poss _ hConv, hNAbs⟩
  · intro r hr
    cases r with
    | respondeo => exact False.elim (hr rfl)
    | res1 | res2 | res3 | res4 | res5 => exact hDisp .q19_a10 _ .obj3

/-! ## Question 20: De bonitate et malitia exteriorum actuum humanorum (`I-II.q20.a1` – `I-II.q20.a6`) -/

/--
@provenance st_id="I-II.q20.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ratio", "Intentio"]
@english_summary "External actions possess twofold goodness or malice: from due matter and circumstances and from order to the end, the latter belonging asymmetrically per prius to the interior act of the will (IP-0194). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q20_a1 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    M.prioritasBonitatisExFine .actusInterior .actusExterior ∧
    ¬ M.prioritasBonitatisExFine .actusExterior .actusInterior ∧
    (∀ e, M.estActusExterior e →
      estActusBonusSimpliciter (M.actusCorridor e) →
      (M.actusCorridor e).qualObiecti = .bonum →
        M.estActusVoluntatis (M.actusInteriorDeExteriore e) ∧
        M.habetBonitatemExteriorem e .secundumOrdinemAdFinem ∧
        M.habetBonitatemExteriorem e .secundumDebitamMateriamEtCircumstantias) ∧
    disputatio_3obj_refuted M .q20_a1 := by
  have hIP4 := hB.1.2.2.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨hPri, hNPri, hExt⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  refine ⟨hPri, hNPri, ?_,
    ⟨hNO .q20_a1, hNS .q20_a1, hNR .q20_a1,
      hDisp .q20_a1 .res1 .obj1, hDisp .q20_a1 .res2 .obj2, hDisp .q20_a1 .res3 .obj3,
      hDisp .q20_a1 .respondeo .obj1, hDisp .q20_a1 .res4 .obj4⟩⟩
  intro e he hBon hObjB
  have ⟨_, hInt, hFinIff, hMatIff⟩ := hExt e he
  exact ⟨hInt, hFinIff.mp hBon.2.2.2.1, hMatIff.mp ⟨hObjB, hBon.2.2.1⟩⟩

/--
@provenance st_id="I-II.q20.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ratio", "Simpliciter"]
@english_summary "The whole goodness of a materially determinate external action does not depend on the will simpliciter (since due matter depends on estOrdinatioRationis via bridge_ip_0191), though its goodness ex fine depends wholly on the will (distinguo_simpliciter_secundumQuid, IP-0194). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q20_a2 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    M.lexAeterna.estOrdinatioRationis ∧
    (∀ e, M.estActusExterior e → (M.actusCorridor e).qualObiecti ≠ .indifferensInSpecie →
      (M.actusCorridor e).genus ≠ .actusHominis ∧
      ¬ M.totaBonitasExteriorisExVoluntate.simpliciter e ∧
      M.totaBonitasExteriorisExVoluntate.secundumQuid .secundumOrdinemAdFinem e ∧
      ¬ M.totaBonitasExteriorisExVoluntate.secundumQuid .secundumDebitamMateriamEtCircumstantias e) ∧
    disputatio_3obj_refuted M .q20_a2 := by
  have hIP1 := hB.1.1
  have hIP4 := hB.1.2.2.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨hLex, _, _⟩ := hB.2.2.1 hIP1
  have ⟨_, _, hExt1⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  have hA2 := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  have hBridge0 :=
    bridge_ip_0191_regula_rationis_et_lex_aeterna M.ip M.lexAeterna .actusHumanus
      hIP1 (fun _ => ⟨hLex, rfl⟩)
  refine ⟨hBridge0.1, ?_,
    ⟨hNO .q20_a2, hNS .q20_a2, hNR .q20_a2,
      hDisp .q20_a2 .res1 .obj1, hDisp .q20_a2 .res2 .obj2, hDisp .q20_a2 .res3 .obj3,
      hDisp .q20_a2 .respondeo .obj1, hDisp .q20_a2 .res4 .obj4⟩⟩
  intro e he hNInd
  have hBridge :=
    bridge_ip_0191_regula_rationis_et_lex_aeterna M.ip M.lexAeterna (M.actusCorridor e).genus
      hIP1 (fun _ => ⟨hLex, (hExt1 e he).1⟩)
  have ⟨hNSimp, hFin, hNMat⟩ := hA2 e he hNInd
  have hDist :=
    distinguo_simpliciter_secundumQuid M.totaBonitasExteriorisExVoluntate e
      .secundumOrdinemAdFinem hNSimp hFin
  exact ⟨hBridge.2.2, hDist.1, hDist.2, hNMat⟩

/--
@provenance st_id="I-II.q20.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "IdemRe", "DifferensRatione", "Intentio"]
@english_summary "Preserves Wave-2 single-vs-dual goodness across hylomorphically united interior and exterior acts (idemRe in moral genus, differensRatione in natural genus): single goodness when indifferent in species (bonitasExFineTantum) vs. distinct ordered goodness when determinate in matter and circumstances (bonitasExMateriaEtCircumstantiis, IP-0194). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q20_a3 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    (∀ e, M.estActusExterior e →
      let i := M.actusInteriorDeExteriore e
      M.distinctioActusInteriorisEtExterioris.idemRe i e ∧
      M.distinctioActusInteriorisEtExterioris.differensRatione i e) ∧
    (∃ eFine eMat,
      M.estActusExterior eFine ∧
      M.modusComparataeBonitatis eFine = .bonitasExFineTantum ∧
      M.unaEtEademBonitasCumInteriore eFine ∧
      M.estActusExterior eMat ∧
      M.modusComparataeBonitatis eMat = .bonitasExMateriaEtCircumstantiis ∧
      ¬ M.unaEtEademBonitasCumInteriore eMat ∧
      M.bonitasMateriaOrdinataAdIntentionem eMat (M.actusInteriorDeExteriore eMat)) ∧
    disputatio_3obj_refuted M .q20_a3 := by
  have hIP4 := hB.1.2.2.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨hUniv, ⟨eFine, eMat, heF, hInd, _, heM, hBonM, _⟩⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  have ⟨_, _, hFineImp, _⟩ := hUniv eFine heF
  have ⟨hModF, hUnaF⟩ := hFineImp hInd
  have ⟨_, _, _, hMatImp⟩ := hUniv eMat heM
  have hNIndM : (M.actusCorridor eMat).qualObiecti ≠ .indifferensInSpecie := by
    rw [hBonM]; decide
  have ⟨hModM, hNUnaM, hOrdM⟩ := hMatImp hNIndM
  refine ⟨fun e he => ⟨(hUniv e he).1, (hUniv e he).2.1⟩,
    ⟨eFine, eMat, heF, hModF, hUnaF, heM, hModM, hNUnaM, hOrdM⟩,
    ⟨hNO .q20_a3, hNS .q20_a3, hNR .q20_a3,
      hDisp .q20_a3 .res1 .obj1, hDisp .q20_a3 .res2 .obj2, hDisp .q20_a3 .res3 .obj3,
      hDisp .q20_a3 .respondeo .obj1, hDisp .q20_a3 .res4 .obj4⟩⟩

/--
@provenance st_id="I-II.q20.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Esse", "PerSe"]
@english_summary "External execution does not per se add goodness ex fine alone, yet adds moral completion and perfection ex materia et circumstantiis (distinguo_simpliciter_secundumQuid, IP-0194). Non-bijective Disputatio: 2 RES (RES_1..2->OBJ_1..2) + DirectResp:OBJ_3 with = none guards. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; DirectResp:OBJ_3]"
-/
theorem thm_I_II_q20_a4 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    (∀ e, M.estActusExterior e → (M.actusCorridor e).qualObiecti = .bonum →
      estActusBonusSimpliciter (M.actusCorridor e) →
        ¬ M.additBonitatemExteriorem.simpliciter e ∧
        ¬ M.additBonitatemExteriorem.secundumQuid .bonitasExFineTantum e ∧
        M.additBonitatemExteriorem.secundumQuid .bonitasExMateriaEtCircumstantiis e) ∧
    M.numResolutions .q20_a4 = 2 ∧
    M.disputatioEdge .q20_a4 .res1 .obj1 = some .refutedPremise ∧
    M.disputatioEdge .q20_a4 .res2 .obj2 = some .refutedPremise ∧
    M.disputatioEdge .q20_a4 .respondeo .obj3 = some .directRespondeo ∧
    (∀ r : FonsResolutionis, r ≠ .respondeo →
      M.disputatioEdge .q20_a4 r .obj3 = none) := by
  have hIP4 := hB.1.2.2.2.1
  have ⟨_, _, hNR, hDisp⟩ := hB.2.1
  have hA4 := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  refine ⟨?_, hNR .q20_a4,
    hDisp .q20_a4 .res1 .obj1,
    hDisp .q20_a4 .res2 .obj2,
    hDisp .q20_a4 .respondeo .obj3, ?_⟩
  · intro e he hObj hBon
    have ⟨hNSimp, hNFin, hMat⟩ := hA4 e he hObj hBon
    have hDist :=
      distinguo_simpliciter_secundumQuid M.additBonitatemExteriorem e
        .bonitasExMateriaEtCircumstantiis hNSimp hMat
    exact ⟨hDist.1, hNFin, hDist.2⟩
  · intro r hr
    cases r with
    | respondeo => exact False.elim (hr rfl)
    | res1 | res2 | res3 | res4 | res5 => exact hDisp .q20_a4 _ .obj3

/--
@provenance st_id="I-II.q20.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Accidens", "SecundumQuid"]
@english_summary "Foreseen or per se (ut in pluribus) consequences increase moral goodness or malice, whereas unforeseen per accidens events have causalitas ≠ perSe (via bridge_ip_0192_conscientia_per_accidens_distinguo) and add no moral weight (4-objection Disputatio, IP-0194). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q20_a5 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    (∃ ePerSe ePerAcc,
      M.estActusExterior ePerSe ∧
      M.causalitasEventusSequentis ePerSe = .perSe ∧
      M.imputabilitasEventusSequentis.secundumQuid .praecogitatusVelPerSe ePerSe ∧
      M.estActusExterior ePerAcc ∧
      M.causalitasEventusSequentis ePerAcc ≠ .perSe ∧
      ¬ M.imputabilitasEventusSequentis.simpliciter ePerAcc ∧
      ¬ M.imputabilitasEventusSequentis.secundumQuid .nonPraecogitatusEtPerAccidens ePerAcc) ∧
    M.numObjections .q20_a5 = 4 ∧
    M.numResolutions .q20_a5 = 4 ∧
    M.disputatioEdge .q20_a5 .res1 .obj1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q20_a5 .res2 .obj2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q20_a5 .res3 .obj3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q20_a5 .res4 .obj4 = some .refutedPremise ∧
    M.disputatioEdge .q20_a5 .res5 .obj4 = none := by
  have hIP2 := hB.1.2.1
  have hIP4 := hB.1.2.2.2.1
  have ⟨hNO, _, hNR, hDisp⟩ := hB.2.1
  have ⟨hUniv, ⟨ePS, ePA, hePS, hMPS, hePA, hMPA⟩⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  have ⟨hCPS, hImpPS⟩ := (hUniv ePS hePS).1 hMPS
  have ⟨hCPA, hNSimp, hSecPS, hNImpPA⟩ := (hUniv ePA hePA).2 hMPA
  have hBridge :=
    bridge_ip_0192_conscientia_per_accidens_distinguo M.ip M.imputabilitasEventusSequentis
      ePA .praecogitatusVelPerSe (M.causalitasEventusSequentis ePA)
      hIP2 (fun _ => ⟨hCPA, hNSimp, hSecPS⟩)
  exact ⟨⟨ePS, ePA, hePS, hCPS, hImpPS, hePA, hBridge.1, hBridge.2.1, hNImpPA⟩,
    hNO .q20_a5, hNR .q20_a5,
    hDisp .q20_a5 .res1 .obj1,
    hDisp .q20_a5 .res2 .obj2,
    hDisp .q20_a5 .res3 .obj3,
    hDisp .q20_a5 .res4 .obj4,
    hDisp .q20_a5 .res5 .obj4⟩

/--
@provenance st_id="I-II.q20.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "ActusHumanus", "Intentio"]
@english_summary "Deductively excludes simultaneous moral goodness and malice in any single human act via actusCorridor_non_simul_bonus_et_malus while witnessing one continuous natural Motus underlying two distinct moral acts of opposite moral species (IP-0194). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q20_a6 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    (∀ u : U, ¬ (estActusBonusSimpliciter (M.actusCorridor u) ∧
                 estActusMalusSimpliciter (M.actusCorridor u))) ∧
    (∃ e1 e2,
      M.estActusExterior e1 ∧ M.estActusExterior e2 ∧
      e1 ≠ e2 ∧
      M.motusNaturalisSubiacens e1 = M.motusNaturalisSubiacens e2 ∧
      estActusBonusSimpliciter (M.actusCorridor e1) ∧
      estActusMalusSimpliciter (M.actusCorridor e2)) ∧
    disputatio_3obj_refuted M .q20_a6 := by
  have hIP4 := hB.1.2.2.2.1
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have hMot := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP4
  exact ⟨fun u => actusCorridor_non_simul_bonus_et_malus (M.actusCorridor u),
    hMot,
    ⟨hNO .q20_a6, hNS .q20_a6, hNR .q20_a6,
      hDisp .q20_a6 .res1 .obj1, hDisp .q20_a6 .res2 .obj2, hDisp .q20_a6 .res3 .obj3,
      hDisp .q20_a6 .respondeo .obj1, hDisp .q20_a6 .res4 .obj4⟩⟩

/-! ## Question 21: De consequentiis actuum humanorum (`I-II.q21.a1` – `I-II.q21.a4`) -/

/--
@provenance st_id="I-II.q21.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "Ratio", "LexAeterna", "SecundumQuid"]
@english_summary "Evil is strictly wider than sin, non-deliberate actusHominis is excluded from moral rectitude/sin, and every deliberate actusHumanus (≠ actusHominis via bridge_ip_0191, inVia ≠ damnatus via bridge_ip_0195) is exhaustively partitioned into rectitudo XOR peccatum via actusHumanus_aut_bonus_aut_malus_sub_fine_determinato. [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q21_a1 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    (∀ u, M.habetRationemPeccati u → M.estMalumInGenereNaturae u) ∧
    (∃ xNat, M.estMalumInGenereNaturae xNat ∧ ¬ M.habetRationemPeccati xNat) ∧
    (∀ u, (M.actusCorridor u).genus = .actusHominis →
      ¬ M.habetRationemRecti u ∧ ¬ M.habetRationemPeccati u) ∧
    (∀ u, (M.actusCorridor u).genus = .actusHumanus →
      (M.actusCorridor u).genus ≠ .actusHominis ∧
      M.statusAgentis u ≠ .damnatus ∧
      (M.habetRationemRecti u ∨ M.habetRationemPeccati u) ∧
      ¬ (M.habetRationemRecti u ∧ M.habetRationemPeccati u)) ∧
    M.disputatioEdge .q21_a1 .res1 .obj1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q21_a1 .res2 .obj2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q21_a1 .res3 .obj3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q21_a1 .respondeo .obj1 = none := by
  have hIP1 := hB.1.1
  have hIP5 := hB.1.2.2.2.2
  have hDisp := hB.2.1.2.2.2
  have ⟨hLex, _, _⟩ := hB.2.2.1 hIP1
  have ⟨hSub, ⟨xNat, hxM, hxNP, _⟩, hHom, hHumRule⟩ :=
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP5
  refine ⟨hSub, ⟨xNat, hxM, hxNP⟩, hHom, ?_,
    hDisp .q21_a1 .res1 .obj1, hDisp .q21_a1 .res2 .obj2,
    hDisp .q21_a1 .res3 .obj3, hDisp .q21_a1 .respondeo .obj1⟩
  intro u hHum
  have ⟨hFinDet, hSt, hMv, hRectIff, hPeccIff⟩ := hHumRule u hHum
  have hB191 :=
    bridge_ip_0191_regula_rationis_et_lex_aeterna M.ip M.lexAeterna (M.actusCorridor u).genus
      hIP1 (fun _ => ⟨hLex, hHum⟩)
  have hB195 :=
    bridge_ip_0195_meritum_bonum_commune_et_status M.ip (M.statusAgentis u) (M.mediumMeriti u)
      hIP5 (fun _ => ⟨hSt, hMv⟩)
  have hPart := actusHumanus_aut_bonus_aut_malus_sub_fine_determinato (M.actusCorridor u) hHum hFinDet
  have hOr : M.habetRationemRecti u ∨ M.habetRationemPeccati u := by
    rcases hPart with hB0 | hM0
    · exact Or.inl (hRectIff.mp hB0)
    · exact Or.inr (hPeccIff.mp hM0)
  have hNotBoth : ¬ (M.habetRationemRecti u ∧ M.habetRationemPeccati u) := by
    rintro ⟨hR, hP⟩
    exact actusCorridor_non_simul_bonus_et_malus (M.actusCorridor u)
      ⟨hRectIff.mpr hR, hPeccIff.mpr hP⟩
  exact ⟨hB191.2.2, hB195.1, hOr, hNotBoth⟩

/--
@provenance st_id="I-II.q21.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "SecundumQuid", "Virtus"]
@english_summary "Natural/non-voluntary defects lack culpa, whereas every deliberate human act of a wayfarer (statusAgentis ≠ damnatus via bridge_ip_0195) is in the power of the will and deserves praise when right and culpa when sinful. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q21_a2 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    (∃ xNonImp, M.estMalumInGenereNaturae xNonImp ∧
      ¬ M.estInPotestateVoluntatis xNonImp ∧ ¬ M.habetRationemCulpae xNonImp) ∧
    (∀ u, (M.actusCorridor u).genus = .actusHumanus →
      M.statusAgentis u ≠ .damnatus ∧
      M.estInPotestateVoluntatis u ∧
      (estActusBonusSimpliciter (M.actusCorridor u) ↔ M.estLaudabilis u) ∧
      (estActusMalusSimpliciter (M.actusCorridor u) ↔ M.habetRationemCulpae u)) ∧
    M.disputatioEdge .q21_a2 .res1 .obj1 = some .refutedPremise ∧
    M.disputatioEdge .q21_a2 .res2 .obj2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q21_a2 .res3 .obj3 = some .refutedPremise ∧
    M.disputatioEdge .q21_a2 .respondeo .obj2 = none := by
  have hIP5 := hB.1.2.2.2.2
  have hDisp := hB.2.1.2.2.2
  have ⟨_, _, _, hHum21_1⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP5
  have ⟨hNonImp, hHum21_2⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP5
  refine ⟨hNonImp, ?_,
    hDisp .q21_a2 .res1 .obj1, hDisp .q21_a2 .res2 .obj2,
    hDisp .q21_a2 .res3 .obj3, hDisp .q21_a2 .respondeo .obj2⟩
  intro u hHum
  have ⟨_, hSt, hMv, hRectIff, hPeccIff⟩ := hHum21_1 u hHum
  have ⟨hPot, hLaudIff, hCulpIff⟩ := hHum21_2 u hHum
  have hB195 :=
    bridge_ip_0195_meritum_bonum_commune_et_status M.ip (M.statusAgentis u) (M.mediumMeriti u)
      hIP5 (fun _ => ⟨hSt, hMv⟩)
  exact ⟨hB195.1, hPot, Iff.trans hRectIff hLaudIff, Iff.trans hPeccIff hCulpIff⟩

/--
@provenance st_id="I-II.q21.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "BonumCommune", "Persona", "ActusHumanus"]
@english_summary "Merit and demerit presuppose objective justice (ipsaResIusta, mediumMeriti ≠ mediumRationis via bridge_ip_0195) and real alterity toward a distinct fellow agent (alter ≠ agens). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q21_a3 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    (∀ u, (M.actusCorridor u).genus = .actusHumanus →
      M.statusAgentis u ≠ .damnatus ∧
      M.mediumMeriti u ≠ .mediumRationis ∧
      M.relatioMeritiEtIustitiae.ipsaResIusta u ∧
      M.relatioMeritiEtIustitiae.estAlteritas u ∧
      ∃ alter, alter ≠ (M.actusCorridor u).agens ∧
        alter ≠ M.deusRegulaPrima ∧
        M.retributioDebitaVersus u alter) ∧
    disputatio_3obj_refuted M .q21_a3 := by
  have hIP5 := hB.1.2.2.2.2
  have ⟨hNO, hNS, hNR, hDisp⟩ := hB.2.1
  have ⟨_, _, _, hHum21_1⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP5
  have hA3 := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP5
  refine ⟨?_,
    ⟨hNO .q21_a3, hNS .q21_a3, hNR .q21_a3,
      hDisp .q21_a3 .res1 .obj1, hDisp .q21_a3 .res2 .obj2, hDisp .q21_a3 .res3 .obj3,
      hDisp .q21_a3 .respondeo .obj1, hDisp .q21_a3 .res4 .obj4⟩⟩
  intro u hHum
  have ⟨_, hSt, hMv, _, _⟩ := hHum21_1 u hHum
  have ⟨hIus, hAlt, _, hExAlter⟩ := hA3 u hHum
  have hB195 :=
    bridge_ip_0195_meritum_bonum_commune_et_status M.ip (M.statusAgentis u) (M.mediumMeriti u)
      hIP5 (fun _ => ⟨hSt, hMv⟩)
  exact ⟨hB195.1, hB195.2, hIus, hAlt, hExAlter⟩

/--
@provenance st_id="I-II.q21.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "BonumCommune", "Persona", "ActusHumanus"]
@english_summary "Every wayfarer human act has merit or demerit apud Deum not by absolute arithmetic equality with ActusPurus (actusPurus_excludit_compositionem + distinguo_simpliciter_secundumQuid) but by proportional divine governance of the universal BonumCommune (bridge_ip_0195 + bridge_ip_0191). Non-bijective Disputatio: RES_3 resolves OBJ_1, OBJ_2, and OBJ_3 together with = none negative guards. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_1,OBJ_2,OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q21_a4 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U) (hB : RespondeoBody M) :
    M.lexAeterna.adBonumCommune ∧
    ¬ M.ontologia.habetPotentiamPass M.deusRegulaPrima ∧
    (∀ u, (M.actusCorridor u).genus = .actusHumanus →
      M.statusAgentis u ≠ .damnatus ∧
      M.mediumMeriti u ≠ .mediumRationis ∧
      ¬ M.meritoriusVelDemeritoriusApudDeum.simpliciter u ∧
      ¬ M.meritoriusVelDemeritoriusApudDeum.secundumQuid .secundumAbsolutamAequalitatem u ∧
      M.meritoriusVelDemeritoriusApudDeum.secundumQuid .secundumProportionemGubernationisDivinae u ∧
      M.retributioDebitaVersus u M.deusRegulaPrima) ∧
    M.disputatioEdge .q21_a4 .res1 .obj1 = some .refutedPremise ∧
    M.disputatioEdge .q21_a4 .res2 .obj2 = some .refutedPremise ∧
    M.disputatioEdge .q21_a4 .res3 .obj1 = some .refutedPremise ∧
    M.disputatioEdge .q21_a4 .res3 .obj2 = some .refutedPremise ∧
    M.disputatioEdge .q21_a4 .res3 .obj3 = some .refutedPremise ∧
    M.disputatioEdge .q21_a4 .res1 .obj2 = none ∧
    M.disputatioEdge .q21_a4 .res2 .obj3 = none := by
  have hIP1 := hB.1.1
  have hIP5 := hB.1.2.2.2.2
  have hDisp := hB.2.1.2.2.2
  have ⟨hLex, _, _⟩ := hB.2.2.1 hIP1
  have ⟨hDeus, _, _, _⟩ := hB.2.2.2.2.2.1 hIP1
  have ⟨_, _, _, hHum21_1⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 hIP5
  have hA4 := hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2 hIP5
  have hB191 :=
    bridge_ip_0191_regula_rationis_et_lex_aeterna M.ip M.lexAeterna .actusHumanus
      hIP1 (fun _ => ⟨hLex, rfl⟩)
  have hPurus := actusPurus_excludit_compositionem M.ontologia M.deusRegulaPrima hDeus
  refine ⟨hB191.2.1, hPurus.2.1, ?_,
    hDisp .q21_a4 .res1 .obj1,
    hDisp .q21_a4 .res2 .obj2,
    hDisp .q21_a4 .res3 .obj1,
    hDisp .q21_a4 .res3 .obj2,
    hDisp .q21_a4 .res3 .obj3,
    hDisp .q21_a4 .res1 .obj2,
    hDisp .q21_a4 .res2 .obj3⟩
  intro u hHum
  have ⟨_, hSt, hMv, _, _⟩ := hHum21_1 u hHum
  have ⟨hNSimp, hNAeq, hProp, hRet⟩ := hA4 u hHum
  have hB195 :=
    bridge_ip_0195_meritum_bonum_commune_et_status M.ip (M.statusAgentis u) (M.mediumMeriti u)
      hIP5 (fun _ => ⟨hSt, hMv⟩)
  have hDist :=
    distinguo_simpliciter_secundumQuid M.meritoriusVelDemeritoriusApudDeum u
      .secundumProportionemGubernationisDivinae hNSimp hProp
  exact ⟨hB195.1, hB195.2, hDist.1, hNAeq, hDist.2, hRet⟩

/-! ## Landmark Non-Bijective Disputatio & 20-Article Cluster Certificates -/

/--
Landmark certificate bundling all four non-bijective *Disputatio* topologies in
`I_II_Q19_Q21_DeActibusHumanis` together with their `= none` negative guards:
`I-II.q19.a9` (`DirectResp:OBJ_2,OBJ_3`), `I-II.q19.a10` (`3 SC, 5 RES, DirectResp:OBJ_3, RES_3..5->SC_1..3`),
`I-II.q20.a4` (`DirectResp:OBJ_3`), and `I-II.q21.a4` (`RES_3->OBJ_1,OBJ_2,OBJ_3`).
-/
theorem disputatio_non_bijective_all_4 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U)
    (hB : RespondeoBody M) :
    (M.disputatioEdge .q19_a9 .respondeo .obj2 = some .directRespondeo ∧
      M.disputatioEdge .q19_a9 .respondeo .obj3 = some .directRespondeo ∧
      M.disputatioEdge .q19_a9 .res2 .obj2 = none) ∧
    (M.numSedContra .q19_a10 = 3 ∧
      M.numResolutions .q19_a10 = 5 ∧
      M.disputatioEdge .q19_a10 .respondeo .obj3 = some .directRespondeo ∧
      M.disputatioEdge .q19_a10 .res3 .sc1 = some .qualifiedSedContra ∧
      M.disputatioEdge .q19_a10 .res4 .sc2 = some .qualifiedSedContra ∧
      M.disputatioEdge .q19_a10 .res5 .sc3 = some .qualifiedSedContra ∧
      M.disputatioEdge .q19_a10 .res3 .obj3 = none) ∧
    (M.disputatioEdge .q20_a4 .respondeo .obj3 = some .directRespondeo ∧
      M.disputatioEdge .q20_a4 .res3 .obj3 = none) ∧
    (M.disputatioEdge .q21_a4 .res3 .obj1 = some .refutedPremise ∧
      M.disputatioEdge .q21_a4 .res3 .obj2 = some .refutedPremise ∧
      M.disputatioEdge .q21_a4 .res3 .obj3 = some .refutedPremise ∧
      M.disputatioEdge .q21_a4 .res1 .obj2 = none) := by
  have h9 := thm_I_II_q19_a9 M hB
  have h10 := thm_I_II_q19_a10 M hB
  have h20_4 := thm_I_II_q20_a4 M hB
  have h21_4 := thm_I_II_q21_a4 M hB
  exact ⟨⟨h9.2.2.2.2.1, h9.2.2.2.2.2.1, (h9.2.2.2.2.2.2 .res2 (by decide)).1⟩,
    ⟨h10.2.2.2.1, h10.2.2.2.2.1, h10.2.2.2.2.2.2.2.1, h10.2.2.2.2.2.2.2.2.1,
      h10.2.2.2.2.2.2.2.2.2.1, h10.2.2.2.2.2.2.2.2.2.2.1,
      h10.2.2.2.2.2.2.2.2.2.2.2 .res3 (by decide)⟩,
    ⟨h20_4.2.2.2.2.1, h20_4.2.2.2.2.2 .res3 (by decide)⟩,
    ⟨h21_4.2.2.2.2.2.1, h21_4.2.2.2.2.2.2.1, h21_4.2.2.2.2.2.2.2.1, h21_4.2.2.2.2.2.2.2.2.1⟩⟩

/-- Complete 20-article first-order synthesis theorem combining `qq. 19–21` with `ActionCorridor`. -/
theorem thm_cluster_all_20 {U : Type} (M : I_II_Q19_Q21_DeActibusHumanisState U)
    (hB : RespondeoBody M) :
    M.lexAeterna.estOrdinatioRationis ∧
    M.lexAeterna.adBonumCommune ∧
    M.subordinatioRegulae .ratioHumanaRegulaProxima .lexAeternaRegulaSuprema ∧
    M.prioritasBonitatisExFine .actusInterior .actusExterior ∧
    (∀ u, M.estActusVoluntatis u → (M.actusCorridor u).sequiturConscientiam = false →
      estActusMalusSimpliciter (M.actusCorridor u)) ∧
    (∀ u, M.estActusVoluntatis u → (M.actusCorridor u).conscientia = .erroneaVincibilis →
      estActusMalusSimpliciter (M.actusCorridor u)) ∧
    (∀ u, M.estActusVoluntatis u → (M.actusCorridor u).qualObiecti = .malum →
      ¬ estActusBonusSimpliciter (M.actusCorridor u)) ∧
    (∀ u, ¬ (estActusBonusSimpliciter (M.actusCorridor u) ∧
             estActusMalusSimpliciter (M.actusCorridor u))) ∧
    (∀ u, (M.actusCorridor u).genus = .actusHumanus →
      M.retributioDebitaVersus u M.deusRegulaPrima) := by
  have h3 := thm_I_II_q19_a3 M hB
  have h4 := thm_I_II_q19_a4 M hB
  have h5 := thm_I_II_q19_a5 M hB
  have h6 := thm_I_II_q19_a6 M hB
  have h7 := thm_I_II_q19_a7 M hB
  have h20_1 := thm_I_II_q20_a1 M hB
  have h20_6 := thm_I_II_q20_a6 M hB
  have h21_4 := thm_I_II_q21_a4 M hB
  exact ⟨h3.1, h4.2.1, h4.2.2.2.1, h20_1.1,
    fun u hu hF => (h5.1 u hu hF).1,
    fun u hu hV => (h6.1 u hu hV).2.1,
    fun u hu hM => (h7.2.1 u hu hM).2,
    h20_6.1,
    fun u hHum => (h21_4.2.2.1 u hHum).2.2.2.2.2⟩

end FormalSumma.Adjudicated.I_II_Q19_Q21_DeActibusHumanis
