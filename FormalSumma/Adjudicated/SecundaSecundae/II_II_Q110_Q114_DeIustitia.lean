import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionCorridor
import FormalSumma.ImplicitPremises.II_II_Q110_Q114_DeIustitia

/-!
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Veritas", "Mendacium", "Intentio", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "Amicitia", "DebitumHonestatis", "PeccatumMortale", "PeccatumVeniale", "ActusHumanus", "ActusHominis", "ObiectumMorale", "FinisOperantis", "Lex", "MediumRei", "MediumRationis", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "Conveniens", "Virtus", "Vitium"]
@english_summary "Wave 5A Phase-5 D3_FIRST_ORDER_DEEP formalization for ST II-II qq. 110-114 (De Iustitia: lying including q110.a3 ad 4, dissimulation, hypocrisy, boasting, irony, and friendliness/affability), parameterized over a typed carrier U with 100% rich non-Prop fields, direct deductive wiring of ActionCorridor.malum_ex_obiecto_non_excusatur_fine and HabitusCorridorSpec, active deductive consumption of ImplicitPremises IP-1101..IP-1105 across all 14 articles, and a total negatively-guarded Option ModusResponsionis Disputatio table covering all 14 articles including non-bijective II-II.q110.a2 and II-II.q111.a4."
-/
namespace FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q110_Q114_DeIustitia

/-! ### Complete 14-Article *Disputatio* Enumeration & Total `Option` Edge Table -/

/-- All 14 articles of `ST II-II, qq. 110-114` for complete *Disputatio* graph coverage. -/
inductive ArticulusVeritatis where
  | q110_a1 | q110_a2 | q110_a3 | q110_a4
  | q111_a1 | q111_a2 | q111_a3 | q111_a4
  | q112_a1 | q112_a2
  | q113_a1 | q113_a2
  | q114_a1 | q114_a2
  deriving DecidableEq, Repr

/-- Dialectical resolution mode connecting a `Respondeo ad` reply or direct *Respondeo* clause to objections. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directInRespondeo
  deriving DecidableEq, Repr

/-- Canonical `ArticulusId` projection matching `FormalSumma/Structure/SecundaSecundae.lean`. -/
def articulusIdOf : ArticulusVeritatis → ArticulusId
  | .q110_a1 => ⟨"II-II.q110.a1"⟩
  | .q110_a2 => ⟨"II-II.q110.a2"⟩
  | .q110_a3 => ⟨"II-II.q110.a3"⟩
  | .q110_a4 => ⟨"II-II.q110.a4"⟩
  | .q111_a1 => ⟨"II-II.q111.a1"⟩
  | .q111_a2 => ⟨"II-II.q111.a2"⟩
  | .q111_a3 => ⟨"II-II.q111.a3"⟩
  | .q111_a4 => ⟨"II-II.q111.a4"⟩
  | .q112_a1 => ⟨"II-II.q112.a1"⟩
  | .q112_a2 => ⟨"II-II.q112.a2"⟩
  | .q113_a1 => ⟨"II-II.q113.a1"⟩
  | .q113_a2 => ⟨"II-II.q113.a2"⟩
  | .q114_a1 => ⟨"II-II.q114.a1"⟩
  | .q114_a2 => ⟨"II-II.q114.a2"⟩

/-- Exact `numObjections` count from `FormalSumma/Structure/SecundaSecundae.lean` across all 14 articles. -/
def canonNumObjections : ArticulusVeritatis → Nat
  | .q110_a3 => 6
  | .q110_a4 => 5
  | .q111_a1 => 4
  | _        => 3

/-- Exact `numSedContra` count from `FormalSumma/Structure/SecundaSecundae.lean` (`3` for `q111.a4`, `1` otherwise). -/
def canonNumSedContra : ArticulusVeritatis → Nat
  | .q111_a4 => 3
  | _        => 1

/-- Exact standalone `ad` reply count (`0` for non-bijective `q110.a2` and `q111.a4`). -/
def canonNumResponsiones : ArticulusVeritatis → Nat
  | .q110_a3 => 6
  | .q110_a4 => 5
  | .q111_a1 => 4
  | .q110_a2 | .q111_a4 => 0
  | _ => 3

/-- Total `Option ModusResponsionis` map for objections answered directly inside the *Respondeo*
    (`some .directInRespondeo` solely on `OBJ_1..3` of `q110.a2` and `q111.a4`, `none` everywhere else). -/
def canonDirectRespondeo (a : ArticulusVeritatis) (obj : Nat) : Option ModusResponsionis :=
  match a, obj with
  | .q110_a2, 1 | .q110_a2, 2 | .q110_a2, 3 => some .directInRespondeo
  | .q111_a4, 1 | .q111_a4, 2 | .q111_a4, 3 => some .directInRespondeo
  | _, _ => none

/-- Complete, negatively-guarded `Option ModusResponsionis` edge table `(art, res, obj)` across all 14 articles,
    returning `none` on all non-edges, out-of-range indices, and `0-RES` non-bijective articles (`q110.a2`, `q111.a4`). -/
def canonDisputatioEdge (a : ArticulusVeritatis) (res obj : Nat) : Option ModusResponsionis :=
  match a with
  | .q110_a2 | .q111_a4 => none
  | .q110_a3 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 4, 4 | 5, 5 | 6, 6 => some .refutedPremise
      | _, _ => none
  | .q110_a4 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 4, 4 | 5, 5 => some .refutedPremise
      | _, _ => none
  | .q111_a1 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 4, 4 => some .refutedPremise
      | _, _ => none
  | .q111_a3 | .q112_a2 | .q113_a1 | .q114_a1 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q112_a1 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q113_a2 =>
      match res, obj with
      | 1, 1 | 3, 3 => some .refutedPremise
      | 2, 2 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q110_a1 | .q111_a2 | .q114_a2 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 => some .refutedPremise
      | _, _ => none

/-! ### First-Order Semiotic, Moral-Corridor, and Social-Justice Taxonomies -/

/-- Teleological/moral division of lying by sin-aggravating or diminishing end (`II-II.q110.a2`). -/
inductive SpeciesMendaciiTeleologica where
  | perniciosum
  | officiosum
  | iocosum
  deriving DecidableEq, Repr

/-- Essential division of lying relative to the mean of truth by excess or defect (`II-II.q110.a2`). -/
inductive SpeciesMendaciiEssentialis where
  | iactantia
  | ironia
  deriving DecidableEq, Repr

/-- Relation of an exterior communicative object to the truth-measure (`II-II.q110.a2`, `q112.a1`, `q113.a1`). -/
inductive OrdoAdMensuramVeritatis where
  | adaequatioSigniEtVeri
  | excessusSupraVerum
  | defectusCitraVerum
  | contrarietasSigniAdMentem
  deriving DecidableEq, Repr

/-- Primary ontological measure vs. external opinion in self-manifestation (`II-II.q112.a1`). -/
inductive MensuraVeritatisPersonalis where
  | secundumRemInSe
  | secundumOpinionemHumanam
  deriving DecidableEq, Repr

/-- Proximate exterior objects (`obiectumExterius`) of manifestation, reserve, or social converse (`qq. 110-114`). -/
inductive ObiectumManifestationis where
  | enuntiatioContraMentem
  | enuntiatioFalsaPutataVera
  | occultatioVeritatisPrudens
  | significatioFactiContraMentem
  | simulatioPersonaeSanctitatis
  | extollentiaVerborumSupraSe
  | deiectioVerborumFalsaSubSe
  | taciturnitasModestaMaiorum
  | convictusVerborumEtFactorumDecens
  deriving DecidableEq, Repr

/-- Agent's operative ends (`finisOperantis`) projected into `ActusCorridorSpec` across `qq. 110-114`. -/
inductive FinisManifestationis where
  | nocumentumContraCaritatem
  | liberatioProximiAPericulo
  | delectatioIocosaLevis
  | inanisGloriaVelLucrum
  | vanitasOstentationisSineContemptu
  | fugaMolestiaeSocialis
  | deceptioCallidaProximi
  | rectitudoVeritatisEtAmicitiae
  deriving DecidableEq, Repr

/-- Dedicated respect qualifier for `QualifiedPred U RespectusGravitatisCulpae` (`PeccatumMortale` *simpliciter* vs. *secundum quid*). -/
inductive RespectusGravitatisCulpae where
  | perAccidensExScandaloVelFineContraCaritatem
  | exFineContraCaritatemInSimulatione
  | exContemptuDeiVelNocumentoProximi
  | exDeceptioneCallidaInIronia
  deriving DecidableEq, Repr

/-- Dedicated comparison axis between boasting (`iactantia`) and irony (`ironia`) (`II-II.q113.a2`). -/
inductive AxisGravitatisIactantiaeEtIroniae where
  | exMotivoOrdinarioPerSe
  | exDeceptioneCallidaPerAccidens
  deriving DecidableEq, Repr

/-- Operative soul powers hosting social virtues annexed to justice (`HabitusCorridorSpec`, `II-II.q114.aa.1-2`). -/
inductive PotentiaSocialis where
  | voluntasAdAlterum
  | ratioPractica
  deriving DecidableEq, Repr

/-- Genus of a virtue within the treatise on justice (`II-II.q80.a1`, `q114.a2`). -/
inductive GenusPartisIustitiae where
  | cardinalisPrincipalis
  | parsPotentialisAnnexa
  deriving DecidableEq, Repr

/-- Strict legal debt vs. moral debt of equity/becomingness (`II-II.q114.a2`). -/
inductive SpeciesDebitiIustitiae where
  | debitumLegaleStrictum
  | debitumHonestatisMorale
  deriving DecidableEq, Repr

/-- Canonical `Ratio` tokens matching `FormalSumma/ImplicitPremises/II_II_Q110_Q114_DeIustitia.lean`. -/
def ratioFalsitasMaterialis : Ratio := ⟨"falsitasMaterialis"⟩
def ratioFalsitasFormalis   : Ratio := ⟨"falsitasFormalis"⟩
def ratioSimulatioCommunis  : Ratio := ⟨"simulatioCommunis"⟩
def ratioHypocrisis         : Ratio := ⟨"hypocrisis"⟩
def ratioIactantia          : Ratio := ⟨"iactantia"⟩
def ratioIronia             : Ratio := ⟨"ironia"⟩
def ratioOccultatioPrudens  : Ratio := ⟨"occultatioPrudensSalvaVeritate"⟩
def ratioAffabilitasDecens  : Ratio := ⟨"decentiaConvictusHumani"⟩

/-! ### Semantically Deepened First-Order Typed State (`100%` Rich Non-`Prop` Fields) -/

/--
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Veritas", "ObiectumMorale", "FinisOperantis", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "DebitumHonestatis"]
@english_summary "First-order typed state record for ST II-II qq. 110-114 parameterized over domain carrier (U : Type), integrating ActionCorridor (ActusCorridorSpec, HabitusCorridorSpec), ImplicitPremises IP-1101..IP-1105, and a total negatively-guarded Option Disputatio graph with zero bare Prop flags and zero QualifiedPred self-conflations."
-/
structure II_II_Q110_Q114_DeIustitiaState (U : Type) where
  ip          : ImplicitPremisesII_II_Q110_Q114_DeIustitia
  ordoModalis : OrdoModalis

  -- Total negatively-guarded 14-article Disputatio graph
  numObjections   : ArticulusVeritatis → Nat
  numSedContra    : ArticulusVeritatis → Nat
  numResponsiones : ArticulusVeritatis → Nat
  disputatioEdge  : ArticulusVeritatis → Nat → Nat → Option ModusResponsionis
  directRespondeo : ArticulusVeritatis → Nat → Option ModusResponsionis

  -- Shared ActionCorridor & Semiotic-Teleological Specification (qq. 110-113)
  estActusManifestativus    : U → Prop
  actusCorridor             : U → ActusCorridorSpec U ObiectumManifestationis FinisManifestationis
  fertInMateriamIndebitam   : ObiectumManifestationis → Prop
  qualitasObiecti           : ObiectumManifestationis → QualitasMoralis
  causalitasMalitiaeObiecti : ObiectumManifestationis → CausalitasModus
  ratioFormalisObiecti      : ObiectumManifestationis → Ratio
  ordoAdVeritatem           : ObiectumManifestationis → OrdoAdMensuramVeritatis
  distManifestationis       : DistinctioReEtRatione U

  -- Q110: De Mendacio (aa. 1-4, including a. 3 ad 4)
  estMendacium                 : U → Prop
  actusFalsitatisMaterialis    : U
  exemplarMendaciiTeleologici  : SpeciesMendaciiTeleologica → U
  exemplarMendaciiEssentialis  : SpeciesMendaciiEssentialis → U
  classificatioTeleologica     : FinisManifestationis → Option SpeciesMendaciiTeleologica
  actusOccultationisPrudentis  : U
  opponiturCaritati            : U → Prop
  estPeccatumMortaleQual       : QualifiedPred U RespectusGravitatisCulpae

  -- Q111: De Simulatione et Hypocrisi (aa. 1-4)
  estSimulatio                      : U → Prop
  estHypocrisis                     : U → Prop
  actusSimulationisCommunisVanae    : U
  actusHypocrisisSineCuraSanctitatis : U
  ordoOppositionisVeritati          : U → CausalitasModus
  ordoHypocrisisAdSuperbiam         : U → CausalitasModus

  -- Q112 & Q113: De Iactantia (aa. 1-2) & De Ironia (aa. 1-2)
  mensuraPrimariaVeritatis        : MensuraVeritatisPersonalis → Bool
  actusIactantiaeContraCaritatem  : U
  actusIactantiaeExSolaVanitate   : U
  actusIroniaeExFugaMolestiae     : U
  actusTaciturnitatisModestae     : U
  graviusInterIactantiamEtIroniam : QualifiedPred U AxisGravitatisIactantiaeEtIroniae
  modusComparataeGravitatis       : AxisGravitatisIactantiaeEtIroniae → CausalitasModus

  -- Q114: De Amicitia sive Affabilitate (aa. 1-2) & HabitusCorridorSpec
  estHabitusAffabilitatis                   : U → Prop
  habitusPerfectusAffabilitatis             : U
  habitusAcquisitusAffabilitatisSineCaritate : U
  habitusIustitiaeLegalis                   : U
  habitusCorridor                           : U → HabitusCorridorSpec U PotentiaSocialis Ratio
  genusPartisIustitiae                      : U → GenusPartisIustitiae
  debitumRedditum                           : U → SpeciesDebitiIustitiae
  ceditPropterMaiusBonumCorrectionis        : U → Prop
  lexConvictusSocialis                      : Lex U
  actusConvictusAffabilis                   : U

/-! ### Modular First-Order Doctrinal Clauses & Restrictive `RespondeoBody` -/

/-- Complete negatively-guarded 14-article *Disputatio* soundness matching `Structure/SecundaSecundae.lean`. -/
def DisputatioClusterSound {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) : Prop :=
  (∀ a : ArticulusVeritatis, M.numObjections a = canonNumObjections a) ∧
  (∀ a : ArticulusVeritatis, M.numSedContra a = canonNumSedContra a) ∧
  (∀ a : ArticulusVeritatis, M.numResponsiones a = canonNumResponsiones a) ∧
  (∀ a : ArticulusVeritatis, ∀ r o : Nat, M.disputatioEdge a r o = canonDisputatioEdge a r o) ∧
  (∀ a : ArticulusVeritatis, ∀ o : Nat, M.directRespondeo a o = canonDirectRespondeo a o)

/-- Explicit IP-1101..IP-1105 assumption bundle for `II_II_Q110_Q114_DeIustitia`. -/
def ImplicitPremisesSound {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) : Prop :=
  M.ip.ip_1101_specification_actus_et_falsitas_formalis ∧
  M.ip.ip_1102_teleologia_signi_et_criterium_caritatis ∧
  M.ip.ip_1103_simulatio_operum_et_contrarietas_hypocrisis ∧
  M.ip.ip_1104_excessus_iactantiae_et_defectus_ironiae ∧
  M.ip.ip_1105_affabilitas_ordo_socialis_et_debitum_honestatis

/-- Shared `ActionCorridor` coupling and semiotic-teleological object laws (`ST I-II, q. 18, a. 4` -> `II-II, qq. 110-114`). -/
def CorridorSemioticaSound {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) : Prop :=
  (∀ x : U, M.estActusManifestativus x →
    (M.actusCorridor x).genus = .actusHumanus ∧
    (M.actusCorridor x).qualObiecti = M.qualitasObiecti (M.actusCorridor x).obiectumExterius) ∧
  (∀ o : ObiectumManifestationis, M.fertInMateriamIndebitam o →
    M.qualitasObiecti o = .malum ∧
    M.causalitasMalitiaeObiecti o = .perSe) ∧
  M.fertInMateriamIndebitam .enuntiatioContraMentem ∧
  M.fertInMateriamIndebitam .significatioFactiContraMentem ∧
  M.fertInMateriamIndebitam .simulatioPersonaeSanctitatis ∧
  M.fertInMateriamIndebitam .extollentiaVerborumSupraSe ∧
  M.fertInMateriamIndebitam .deiectioVerborumFalsaSubSe ∧
  ¬ M.fertInMateriamIndebitam .enuntiatioFalsaPutataVera ∧
  ¬ M.fertInMateriamIndebitam .occultatioVeritatisPrudens ∧
  M.qualitasObiecti .occultatioVeritatisPrudens = .bonum ∧
  ¬ M.fertInMateriamIndebitam .taciturnitasModestaMaiorum ∧
  M.qualitasObiecti .taciturnitasModestaMaiorum = .bonum ∧
  ¬ M.fertInMateriamIndebitam .convictusVerborumEtFactorumDecens ∧
  M.qualitasObiecti .convictusVerborumEtFactorumDecens = .bonum

/-- First-order doctrinal specification for `ST II-II, q. 110` (`aa. 1-4`, including `a. 3 ad 4`).
    Note: `estActusMalusSimpliciter` and `¬ estActusBonusSimpliciter` for lies—including officious lies
    told to rescue a neighbor from danger—are NOT asserted here; they are *deduced* in `thm_II_II_q110_a3`
    via `ActionCorridor.malum_ex_obiecto_non_excusatur_fine`! -/
def Q110Doctrina {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) : Prop :=
  -- q110.a1: Formal falsehood vs. material falsehood
  ((∀ x : U, M.estMendacium x ↔
      (M.estActusManifestativus x ∧
       (M.actusCorridor x).obiectumExterius = .enuntiatioContraMentem)) ∧
   M.estActusManifestativus M.actusFalsitatisMaterialis ∧
   (M.actusCorridor M.actusFalsitatisMaterialis).obiectumExterius = .enuntiatioFalsaPutataVera ∧
   M.ratioFormalisObiecti .enuntiatioFalsaPutataVera = ratioFalsitasMaterialis ∧
   M.ratioFormalisObiecti .enuntiatioContraMentem = ratioFalsitasFormalis ∧
   M.ordoAdVeritatem .enuntiatioContraMentem = .contrarietasSigniAdMentem ∧
   (∀ x : U, M.estMendacium x →
      M.distManifestationis.idemRe x x ∧
      M.distManifestationis.differensRatione M.actusFalsitatisMaterialis x)) ∧
  -- q110.a2: Essential (excess/defect) and teleological (perniciosum/officiosum/iocosum) divisions
  (M.classificatioTeleologica .nocumentumContraCaritatem = some .perniciosum ∧
   M.classificatioTeleologica .liberatioProximiAPericulo = some .officiosum ∧
   M.classificatioTeleologica .delectatioIocosaLevis = some .iocosum ∧
   M.classificatioTeleologica .rectitudoVeritatisEtAmicitiae = none ∧
   (∀ s : SpeciesMendaciiTeleologica, M.estMendacium (M.exemplarMendaciiTeleologici s)) ∧
   M.estActusManifestativus (M.exemplarMendaciiEssentialis .iactantia) ∧
   (M.actusCorridor (M.exemplarMendaciiEssentialis .iactantia)).obiectumExterius = .extollentiaVerborumSupraSe ∧
   M.estActusManifestativus (M.exemplarMendaciiEssentialis .ironia) ∧
   (M.actusCorridor (M.exemplarMendaciiEssentialis .ironia)).obiectumExterius = .deiectioVerborumFalsaSubSe ∧
   M.ordoAdVeritatem .extollentiaVerborumSupraSe = .excessusSupraVerum ∧
   M.ordoAdVeritatem .deiectioVerborumFalsaSubSe = .defectusCitraVerum) ∧
  -- q110.a3 & ad 4: Corridor setup for officious rescue lie vs. prudent concealment of truth
  ((M.actusCorridor (M.exemplarMendaciiTeleologici .officiosum)).finisOperantis = .liberatioProximiAPericulo ∧
   (M.actusCorridor (M.exemplarMendaciiTeleologici .officiosum)).qualFinis = .bonum ∧
   (M.actusCorridor (M.exemplarMendaciiTeleologici .officiosum)).qualCircumstantiae = .bonum ∧
   (M.actusCorridor (M.exemplarMendaciiTeleologici .officiosum)).modusEffectus = .perSeIntentum ∧
   (M.actusCorridor (M.exemplarMendaciiTeleologici .officiosum)).conscientia = .recta ∧
   (M.actusCorridor (M.exemplarMendaciiTeleologici .officiosum)).sequiturConscientiam = true ∧
   M.estActusManifestativus M.actusOccultationisPrudentis ∧
   (M.actusCorridor M.actusOccultationisPrudentis).obiectumExterius = .occultatioVeritatisPrudens ∧
   (M.actusCorridor M.actusOccultationisPrudentis).finisOperantis = .liberatioProximiAPericulo ∧
   (M.actusCorridor M.actusOccultationisPrudentis).qualFinis = .bonum ∧
   (M.actusCorridor M.actusOccultationisPrudentis).qualCircumstantiae = .bonum ∧
   (M.actusCorridor M.actusOccultationisPrudentis).conscientia = .recta ∧
   (M.actusCorridor M.actusOccultationisPrudentis).sequiturConscientiam = true ∧
   M.ratioFormalisObiecti .occultatioVeritatisPrudens = ratioOccultatioPrudens) ∧
  -- q110.a4: Charity-opposition criterion of mortal vs. venial lies
  ((∀ x : U, M.estPeccatumMortaleQual.simpliciter x ↔
      (M.estActusManifestativus x ∧ M.opponiturCaritati x)) ∧
   M.opponiturCaritati (M.exemplarMendaciiTeleologici .perniciosum) ∧
   ¬ M.opponiturCaritati (M.exemplarMendaciiTeleologici .officiosum) ∧
   ¬ M.opponiturCaritati (M.exemplarMendaciiTeleologici .iocosum) ∧
   M.estPeccatumMortaleQual.secundumQuid
      .perAccidensExScandaloVelFineContraCaritatem
      (M.exemplarMendaciiTeleologici .officiosum) ∧
   M.estPeccatumMortaleQual.secundumQuid
      .perAccidensExScandaloVelFineContraCaritatem
      (M.exemplarMendaciiTeleologici .iocosum))

/-- First-order doctrinal specification for `ST II-II, q. 111` (`aa. 1-4`: De Simulatione et Hypocrisi). -/
def Q111Doctrina {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) : Prop :=
  -- q111.a1: Dissimulation as lie in outward deeds (distinct from prudent concealment)
  ((∀ x : U, M.estSimulatio x ↔
      (M.estActusManifestativus x ∧
       ((M.actusCorridor x).obiectumExterius = .significatioFactiContraMentem ∨
        (M.actusCorridor x).obiectumExterius = .simulatioPersonaeSanctitatis))) ∧
   M.ratioFormalisObiecti .significatioFactiContraMentem = ratioSimulatioCommunis ∧
   M.ratioFormalisObiecti .simulatioPersonaeSanctitatis = ratioHypocrisis) ∧
  -- q111.a2: Hypocrisy as determinate species of simulation feigning another's persona (holiness)
  ((∀ x : U, M.estHypocrisis x ↔
      (M.estActusManifestativus x ∧
       (M.actusCorridor x).obiectumExterius = .simulatioPersonaeSanctitatis)) ∧
   M.estActusManifestativus M.actusSimulationisCommunisVanae ∧
   (M.actusCorridor M.actusSimulationisCommunisVanae).obiectumExterius = .significatioFactiContraMentem ∧
   (M.actusCorridor M.actusSimulationisCommunisVanae).finisOperantis = .vanitasOstentationisSineContemptu ∧
   M.estActusManifestativus M.actusHypocrisisSineCuraSanctitatis ∧
   (M.actusCorridor M.actusHypocrisisSineCuraSanctitatis).obiectumExterius = .simulatioPersonaeSanctitatis ∧
   (M.actusCorridor M.actusHypocrisisSineCuraSanctitatis).finisOperantis = .inanisGloriaVelLucrum ∧
   M.distManifestationis.idemRe M.actusSimulationisCommunisVanae M.actusSimulationisCommunisVanae ∧
   M.distManifestationis.differensRatione M.actusSimulationisCommunisVanae M.actusHypocrisisSineCuraSanctitatis) ∧
  -- q111.a3: Direct formal opposition of hypocrisy to truth (.perSe) vs. pride/gain (.perAccidens)
  (∀ x : U, M.estHypocrisis x →
    M.ordoOppositionisVeritati x = .perSe ∧
    M.ordoHypocrisisAdSuperbiam x = .perAccidens) ∧
  -- q111.a4: Mortal hypocrisy lacking care for sanctity vs. venial simulation from mere vanity
  (M.opponiturCaritati M.actusHypocrisisSineCuraSanctitatis ∧
   ¬ M.opponiturCaritati M.actusSimulationisCommunisVanae ∧
   M.estPeccatumMortaleQual.secundumQuid
      .exFineContraCaritatemInSimulatione
      M.actusSimulationisCommunisVanae)

/-- First-order doctrinal specification for `ST II-II, qq. 112-113` (*De Iactantia* & *De Ironia*). -/
def Q112EtQ113Doctrina {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) : Prop :=
  -- q112.a1: Primary ontological truth-measure & excess of boasting
  (M.mensuraPrimariaVeritatis .secundumRemInSe = true ∧
   M.mensuraPrimariaVeritatis .secundumOpinionemHumanam = false ∧
   M.ratioFormalisObiecti .extollentiaVerborumSupraSe = ratioIactantia ∧
   M.ratioFormalisObiecti .deiectioVerborumFalsaSubSe = ratioIronia) ∧
  -- q112.a2: Mortal boasting against charity vs. venial boasting from mere vanity
  (M.estActusManifestativus M.actusIactantiaeContraCaritatem ∧
   (M.actusCorridor M.actusIactantiaeContraCaritatem).obiectumExterius = .extollentiaVerborumSupraSe ∧
   (M.actusCorridor M.actusIactantiaeContraCaritatem).finisOperantis = .nocumentumContraCaritatem ∧
   M.opponiturCaritati M.actusIactantiaeContraCaritatem ∧
   M.estActusManifestativus M.actusIactantiaeExSolaVanitate ∧
   (M.actusCorridor M.actusIactantiaeExSolaVanitate).obiectumExterius = .extollentiaVerborumSupraSe ∧
   (M.actusCorridor M.actusIactantiaeExSolaVanitate).finisOperantis = .vanitasOstentationisSineContemptu ∧
   (M.actusCorridor M.actusIactantiaeExSolaVanitate).qualFinis = .bonum ∧
   ¬ M.opponiturCaritati M.actusIactantiaeExSolaVanitate ∧
   M.estPeccatumMortaleQual.secundumQuid
      .exContemptuDeiVelNocumentoProximi
      M.actusIactantiaeExSolaVanitate) ∧
  -- q113.a1: Irony by false self-belittling vs. upright modest reserve
  (M.estActusManifestativus M.actusIroniaeExFugaMolestiae ∧
   (M.actusCorridor M.actusIroniaeExFugaMolestiae).obiectumExterius = .deiectioVerborumFalsaSubSe ∧
   (M.actusCorridor M.actusIroniaeExFugaMolestiae).finisOperantis = .fugaMolestiaeSocialis ∧
   (M.actusCorridor M.actusIroniaeExFugaMolestiae).qualFinis = .bonum ∧
   ¬ M.opponiturCaritati M.actusIroniaeExFugaMolestiae ∧
   M.estPeccatumMortaleQual.secundumQuid
      .exDeceptioneCallidaInIronia
      M.actusIroniaeExFugaMolestiae ∧
   M.estActusManifestativus M.actusTaciturnitatisModestae ∧
   (M.actusCorridor M.actusTaciturnitatisModestae).obiectumExterius = .taciturnitasModestaMaiorum ∧
   (M.actusCorridor M.actusTaciturnitatisModestae).finisOperantis = .rectitudoVeritatisEtAmicitiae ∧
   (M.actusCorridor M.actusTaciturnitatisModestae).qualFinis = .bonum ∧
   (M.actusCorridor M.actusTaciturnitatisModestae).qualCircumstantiae = .bonum ∧
   (M.actusCorridor M.actusTaciturnitatisModestae).conscientia = .recta ∧
   (M.actusCorridor M.actusTaciturnitatisModestae).sequiturConscientiam = true ∧
   M.ordoAdVeritatem .taciturnitasModestaMaiorum = .adaequatioSigniEtVeri) ∧
  -- q113.a2: Motive-ordered gravity of boasting (.perSe) vs. cunning irony (.perAccidens)
  (M.distManifestationis.idemRe M.actusIactantiaeExSolaVanitate M.actusIactantiaeExSolaVanitate ∧
   M.distManifestationis.differensRatione M.actusIactantiaeExSolaVanitate M.actusIroniaeExFugaMolestiae ∧
   ¬ M.graviusInterIactantiamEtIroniam.simpliciter M.actusIroniaeExFugaMolestiae ∧
   M.graviusInterIactantiamEtIroniam.secundumQuid .exMotivoOrdinarioPerSe M.actusIactantiaeExSolaVanitate ∧
   ¬ M.graviusInterIactantiamEtIroniam.secundumQuid .exMotivoOrdinarioPerSe M.actusIroniaeExFugaMolestiae ∧
   M.graviusInterIactantiamEtIroniam.secundumQuid .exDeceptioneCallidaPerAccidens M.actusIroniaeExFugaMolestiae ∧
   M.modusComparataeGravitatis .exMotivoOrdinarioPerSe = .perSe ∧
   M.modusComparataeGravitatis .exDeceptioneCallidaPerAccidens = .perAccidens)

/-- First-order doctrinal specification for `ST II-II, q. 114` (`aa. 1-2`: De Amicitia sive Affabilitate)
    coupled to `HabitusCorridorSpec` and `ActusCorridorSpec`. -/
def Q114Doctrina {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) : Prop :=
  -- q114.a1: Special moral virtue ordering social cohabitation according to mediumRationis
  (M.estHabitusAffabilitatis M.habitusPerfectusAffabilitatis ∧
   M.estHabitusAffabilitatis M.habitusAcquisitusAffabilitatisSineCaritate ∧
   ¬ M.estHabitusAffabilitatis M.habitusIustitiaeLegalis ∧
   (∀ h : U, M.estHabitusAffabilitatis h →
      (M.habitusCorridor h).facultas = .voluntasAdAlterum ∧
      (M.habitusCorridor h).ratioFormalis = ratioAffabilitasDecens ∧
      (M.habitusCorridor h).medium = .mediumRationis ∧
      M.genusPartisIustitiae h = .parsPotentialisAnnexa ∧
      M.debitumRedditum h = .debitumHonestatisMorale ∧
      M.ceditPropterMaiusBonumCorrectionis h ∧
      M.ordoModalis.conveniens (M.ceditPropterMaiusBonumCorrectionis h) ∧
      ¬ M.ordoModalis.necessariumAbsolute (M.ceditPropterMaiusBonumCorrectionis h)) ∧
   (M.habitusCorridor M.habitusPerfectusAffabilitatis).habetCaritatem = true ∧
   (M.habitusCorridor M.habitusPerfectusAffabilitatis).habetPrudentiam = true ∧
   (M.habitusCorridor M.habitusAcquisitusAffabilitatisSineCaritate).origo = .acquisitusPerActus ∧
   (M.habitusCorridor M.habitusAcquisitusAffabilitatisSineCaritate).habetCaritatem = false) ∧
  -- q114.a2: Contrast with strict cardinal justice (mediumRei, debitumLegaleStrictum) & social law
  ((M.habitusCorridor M.habitusIustitiaeLegalis).medium = .mediumRei ∧
   M.genusPartisIustitiae M.habitusIustitiaeLegalis = .cardinalisPrincipalis ∧
   M.debitumRedditum M.habitusIustitiaeLegalis = .debitumLegaleStrictum ∧
   estLexVera M.lexConvictusSocialis ∧
   M.lexConvictusSocialis.praecipit M.actusConvictusAffabilis ∧
   M.estActusManifestativus M.actusConvictusAffabilis ∧
   (M.actusCorridor M.actusConvictusAffabilis).obiectumExterius = .convictusVerborumEtFactorumDecens ∧
   (M.actusCorridor M.actusConvictusAffabilis).finisOperantis = .rectitudoVeritatisEtAmicitiae ∧
   (M.actusCorridor M.actusConvictusAffabilis).qualFinis = .bonum ∧
   (M.actusCorridor M.actusConvictusAffabilis).qualCircumstantiae = .bonum ∧
   (M.actusCorridor M.actusConvictusAffabilis).conscientia = .recta ∧
   (M.actusCorridor M.actusConvictusAffabilis).sequiturConscientiam = true ∧
   M.ordoAdVeritatem .convictusVerborumEtFactorumDecens = .adaequatioSigniEtVeri)

/--
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Simulatio", "Hypocrisis", "Iactantia", "Ironia", "Affabilitas", "ObiectumMorale", "Simpliciter", "SecundumQuid"]
@english_summary "Restrictive first-order RespondeoBody across ST II-II qq. 110-114 conjoining the negatively-guarded 14-article Option Disputatio table, ImplicitPremises IP-1101..IP-1105, ActionCorridor semiotic coupling, and all doctrinal specifications for lying, simulation, hypocrisy, boasting, irony, and friendliness."
-/
def RespondeoBody {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) : Prop :=
  DisputatioClusterSound M ∧
  ImplicitPremisesSound M ∧
  CorridorSemioticaSound M ∧
  Q110Doctrina M ∧
  Q111Doctrina M ∧
  Q112EtQ113Doctrina M ∧
  Q114Doctrina M

/-! ### Per-Article Adjudicated First-Order Theorems (All 14 Articles) -/

/--
@provenance st_id="II-II.q110.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Veritas", "ActusHumanus", "ActusHominis", "Intentio", "IdemRe", "DifferensRatione"]
@english_summary "Lying is always opposed to truth via formal falsehood (enuntiatioContraMentem) in a deliberate actusHumanus (deduced ≠ actusHominis via bridge_ip_1101), whereas uttering material falsehood believed true (actusFalsitatisMaterialis) is conceptually distinct and not a lie."
-/
theorem thm_II_II_q110_a1 {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    (∀ x : U, M.estMendacium x →
      (M.actusCorridor x).genus = .actusHumanus ∧
      (M.actusCorridor x).genus ≠ .actusHominis ∧
      (M.actusCorridor x).obiectumExterius = .enuntiatioContraMentem ∧
      M.ordoAdVeritatem (M.actusCorridor x).obiectumExterius = .contrarietasSigniAdMentem ∧
      M.distManifestationis.idemRe x x ∧
      M.distManifestationis.differensRatione M.actusFalsitatisMaterialis x) ∧
    ¬ M.estMendacium M.actusFalsitatisMaterialis ∧
    (∃ D : DistinctioReEtRatione Ratio,
      D.differensRatione
        (M.ratioFormalisObiecti .enuntiatioFalsaPutataVera)
        (M.ratioFormalisObiecti .enuntiatioContraMentem)) ∧
    M.numObjections .q110_a1 = 3 ∧
    M.numSedContra .q110_a1 = 1 ∧
    M.numResponsiones .q110_a1 = 3 ∧
    M.disputatioEdge .q110_a1 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q110_a1 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q110_a1 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q110_a1 1 2 = none ∧
    M.directRespondeo .q110_a1 1 = none := by
  rcases hB with ⟨⟨hNObj, hNSC, hNRes, hEdge, hDir⟩, ⟨hip1, _⟩, hCorr, h110, _⟩
  have hBr := M.ip.bridge_ip_1101_falsitas_formalis hip1
  rcases h110.1 with ⟨hMendIff, _, hMatObj, hRatMat, hRatForm, hOrdo, hDist⟩
  refine ⟨?_, ?_, ?_, hNObj .q110_a1, hNSC .q110_a1, hNRes .q110_a1,
    hEdge .q110_a1 1 1, hEdge .q110_a1 2 2, hEdge .q110_a1 3 3,
    hEdge .q110_a1 1 2, hDir .q110_a1 1⟩
  · intro x hx
    have ⟨hMan, hObj⟩ := (hMendIff x).mp hx
    have hGen := (hCorr.1 x hMan).1
    refine ⟨hGen, ?_, hObj, ?_, (hDist x hx).1, (hDist x hx).2⟩
    · rw [hGen]; exact hBr.1
    · rw [hObj]; exact hOrdo
  · intro hM
    have hEq := ((hMendIff M.actusFalsitatisMaterialis).mp hM).2
    rw [hMatObj] at hEq
    exact ObiectumManifestationis.noConfusion hEq
  · rcases hBr.2 with ⟨D, _, hDiff⟩
    refine ⟨D, ?_⟩
    rw [hRatMat, hRatForm]
    exact hDiff

/--
@provenance st_id="II-II.q110.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "Iactantia", "Ironia", "Ratio"]
@english_summary "Non-bijective Disputatio theorem for II-II.q110.a2 (3 OBJ, 1 SC, 0 RES, DirectRespondeo on OBJ_1..3): lies divide essentially by excess (iactantia) and defect (ironia), and teleologically into mischievous, officious, and jocose lies as deliberate actusHumanus (≠ actusHominis via bridge_ip_1101)."
-/
theorem thm_II_II_q110_a2 {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    M.classificatioTeleologica .nocumentumContraCaritatem = some .perniciosum ∧
    M.classificatioTeleologica .liberatioProximiAPericulo = some .officiosum ∧
    M.classificatioTeleologica .delectatioIocosaLevis = some .iocosum ∧
    M.classificatioTeleologica .rectitudoVeritatisEtAmicitiae = none ∧
    (∀ s : SpeciesMendaciiTeleologica,
      M.estMendacium (M.exemplarMendaciiTeleologici s) ∧
      (M.actusCorridor (M.exemplarMendaciiTeleologici s)).genus ≠ .actusHominis) ∧
    M.ordoAdVeritatem (M.actusCorridor (M.exemplarMendaciiEssentialis .iactantia)).obiectumExterius = .excessusSupraVerum ∧
    M.ordoAdVeritatem (M.actusCorridor (M.exemplarMendaciiEssentialis .ironia)).obiectumExterius = .defectusCitraVerum ∧
    M.numObjections .q110_a2 = 3 ∧
    M.numSedContra .q110_a2 = 1 ∧
    M.numResponsiones .q110_a2 = 0 ∧
    M.directRespondeo .q110_a2 1 = some .directInRespondeo ∧
    M.directRespondeo .q110_a2 2 = some .directInRespondeo ∧
    M.directRespondeo .q110_a2 3 = some .directInRespondeo ∧
    M.directRespondeo .q110_a2 4 = none ∧
    M.disputatioEdge .q110_a2 1 1 = none := by
  rcases hB with ⟨⟨hNObj, hNSC, hNRes, hEdge, hDir⟩, ⟨hip1, _⟩, hCorr, h110, _⟩
  have hBr := M.ip.bridge_ip_1101_falsitas_formalis hip1
  rcases h110.2.1 with ⟨hCP, hCO, hCI, hCN, hExTel, _, hIacObj, _, hIroObj, hOrdEx, hOrdDef⟩
  refine ⟨hCP, hCO, hCI, hCN, ?_, ?_, ?_,
    hNObj .q110_a2, hNSC .q110_a2, hNRes .q110_a2,
    hDir .q110_a2 1, hDir .q110_a2 2, hDir .q110_a2 3, hDir .q110_a2 4,
    hEdge .q110_a2 1 1⟩
  · intro s
    have hM := hExTel s
    have hMan := ((h110.1.1 _).mp hM).1
    have hGen := (hCorr.1 _ hMan).1
    refine ⟨hM, ?_⟩
    rw [hGen]; exact hBr.1
  · rw [hIacObj]; exact hOrdEx
  · rw [hIroObj]; exact hOrdDef

/--
@provenance st_id="II-II.q110.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "ObiectumMorale", "FinisOperantis", "PerSe", "PerAccidens", "Intentio"]
@english_summary "Every lie bears on undue matter (qualObiecti = .malum per se, ≠ perAccidens via bridge_ip_1102), so by ActionCorridor.malum_ex_obiecto_non_excusatur_fine EVERY lie—even an officious lie with qualFinis = .bonum told to rescue a neighbor from peril (ad 4)—is estActusMalusSimpliciter, never estActusBonusSimpliciter, and excluded from estLicitumPerDuplicemEffectum, whereas prudent concealment without falsehood (actusOccultationisPrudentis) is estActusBonusSimpliciter."
-/
theorem thm_II_II_q110_a3 {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    (∀ x : U, M.estMendacium x →
      estActusMalusSimpliciter (M.actusCorridor x) ∧
      ¬ estActusBonusSimpliciter (M.actusCorridor x) ∧
      ¬ estLicitumPerDuplicemEffectum (M.actusCorridor x)) ∧
    ((M.actusCorridor (M.exemplarMendaciiTeleologici .officiosum)).finisOperantis = .liberatioProximiAPericulo ∧
     (M.actusCorridor (M.exemplarMendaciiTeleologici .officiosum)).qualFinis = .bonum ∧
     estActusMalusSimpliciter (M.actusCorridor (M.exemplarMendaciiTeleologici .officiosum)) ∧
     ¬ estActusBonusSimpliciter (M.actusCorridor (M.exemplarMendaciiTeleologici .officiosum))) ∧
    ((M.actusCorridor M.actusOccultationisPrudentis).finisOperantis = .liberatioProximiAPericulo ∧
     estActusBonusSimpliciter (M.actusCorridor M.actusOccultationisPrudentis) ∧
     ¬ estActusMalusSimpliciter (M.actusCorridor M.actusOccultationisPrudentis)) ∧
    M.causalitasMalitiaeObiecti .enuntiatioContraMentem = .perSe ∧
    M.causalitasMalitiaeObiecti .enuntiatioContraMentem ≠ .perAccidens ∧
    M.numObjections .q110_a3 = 6 ∧
    M.numResponsiones .q110_a3 = 6 ∧
    M.disputatioEdge .q110_a3 4 4 = some .refutedPremise ∧
    M.disputatioEdge .q110_a3 6 6 = some .refutedPremise ∧
    M.disputatioEdge .q110_a3 7 7 = none := by
  rcases hB with ⟨⟨hNObj, _, hNRes, hEdge, _⟩, ⟨_, hip2, _⟩, hCorr, h110, _⟩
  have hBr2 := M.ip.bridge_ip_1102_signum_et_caritas hip2
  have ⟨hMalEnunt, hPerSeEnunt⟩ := hCorr.2.1 .enuntiatioContraMentem hCorr.2.2.1
  have hAllMend : ∀ x : U, M.estMendacium x →
      estActusMalusSimpliciter (M.actusCorridor x) ∧
      ¬ estActusBonusSimpliciter (M.actusCorridor x) ∧
      ¬ estLicitumPerDuplicemEffectum (M.actusCorridor x) := by
    intro x hx
    have ⟨hMan, hObjEq⟩ := (h110.1.1 x).mp hx
    have ⟨hHum, hQualEq⟩ := hCorr.1 x hMan
    have hQualMal : (M.actusCorridor x).qualObiecti = .malum := by
      rw [hQualEq, hObjEq, hMalEnunt]
    have hCorridor := malum_ex_obiecto_non_excusatur_fine (M.actusCorridor x) hHum hQualMal
    refine ⟨hCorridor.1, hCorridor.2, ?_⟩
    intro hDup
    exact (duplex_effectus_requirit_praeter_intentionem_et_proportionem (M.actusCorridor x) hDup).2.2 hQualMal
  have hOffMend := h110.2.1.2.2.2.2.1 .officiosum
  have hOffDed := hAllMend (M.exemplarMendaciiTeleologici .officiosum) hOffMend
  rcases h110.2.2.1 with ⟨hOffFin, hOffQFin, _, _, _, _,
    hOccMan, hOccObj, hOccFin, hOccQFin, hOccQCirc, hOccConsc, hOccSeq, _⟩
  have ⟨hOccHum, hOccQualEq⟩ := hCorr.1 M.actusOccultationisPrudentis hOccMan
  have hOccQualBon : (M.actusCorridor M.actusOccultationisPrudentis).qualObiecti = .bonum := by
    rw [hOccQualEq, hOccObj, hCorr.2.2.2.2.2.2.2.2.2.1]
  have hOccBonus : estActusBonusSimpliciter (M.actusCorridor M.actusOccultationisPrudentis) := by
    refine ⟨hOccHum, ?_, ?_, hOccQFin, hOccSeq, Or.inl hOccConsc⟩
    · rw [hOccQualBon]; intro h; exact QualitasMoralis.noConfusion h
    · rw [hOccQCirc]; intro h; exact QualitasMoralis.noConfusion h
  have hOccNonMalus : ¬ estActusMalusSimpliciter (M.actusCorridor M.actusOccultationisPrudentis) := by
    rintro ⟨_, hDef⟩
    rcases hDef with hO | hC | hF | hS | hV
    · rw [hOccQualBon] at hO; exact QualitasMoralis.noConfusion hO
    · rw [hOccQCirc] at hC; exact QualitasMoralis.noConfusion hC
    · rw [hOccQFin] at hF; exact QualitasMoralis.noConfusion hF
    · rw [hOccSeq] at hS; exact Bool.noConfusion hS
    · rw [hOccConsc] at hV; exact StatusConscientiae.noConfusion hV
  refine ⟨hAllMend, ⟨hOffFin, hOffQFin, hOffDed.1, hOffDed.2.1⟩,
    ⟨hOccFin, hOccBonus, hOccNonMalus⟩, hPerSeEnunt, ?_,
    hNObj .q110_a3, hNRes .q110_a3,
    hEdge .q110_a3 4 4, hEdge .q110_a3 6 6, hEdge .q110_a3 7 7⟩
  rw [hPerSeEnunt]; exact hBr2.1

/--
@provenance st_id="II-II.q110.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Mendacium", "PeccatumMortale", "PeccatumVeniale", "Caritas", "Simpliciter", "SecundumQuid"]
@english_summary "Not every lie is a mortal sin: mischievous lies oppose charity and are mortal simpliciter, whereas officious and jocose lies do not oppose charity per se and are not mortal simpliciter, becoming mortal only secundum quid (deduced via polymorphic bridge_ip_1102)."
-/
theorem thm_II_II_q110_a4 {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    M.estPeccatumMortaleQual.simpliciter (M.exemplarMendaciiTeleologici .perniciosum) ∧
    ¬ M.estPeccatumMortaleQual.simpliciter (M.exemplarMendaciiTeleologici .officiosum) ∧
    M.estPeccatumMortaleQual.secundumQuid
      .perAccidensExScandaloVelFineContraCaritatem
      (M.exemplarMendaciiTeleologici .officiosum) ∧
    ¬ M.estPeccatumMortaleQual.simpliciter (M.exemplarMendaciiTeleologici .iocosum) ∧
    M.estPeccatumMortaleQual.secundumQuid
      .perAccidensExScandaloVelFineContraCaritatem
      (M.exemplarMendaciiTeleologici .iocosum) ∧
    M.numObjections .q110_a4 = 5 ∧
    M.numResponsiones .q110_a4 = 5 ∧
    M.disputatioEdge .q110_a4 5 5 = some .refutedPremise ∧
    M.disputatioEdge .q110_a4 6 6 = none := by
  rcases hB with ⟨⟨hNObj, _, hNRes, hEdge, _⟩, ⟨_, hip2, _⟩, _, h110, _⟩
  rcases h110.2.2.2 with ⟨hMortIff, hCarP, hNCarO, hNCarI, hSecO, hSecI⟩
  have hManP := ((h110.1.1 _).mp (h110.2.1.2.2.2.2.1 .perniciosum)).1
  have hSimpP : M.estPeccatumMortaleQual.simpliciter (M.exemplarMendaciiTeleologici .perniciosum) :=
    (hMortIff _).mpr ⟨hManP, hCarP⟩
  have hNSimpO : ¬ M.estPeccatumMortaleQual.simpliciter (M.exemplarMendaciiTeleologici .officiosum) :=
    fun h => hNCarO ((hMortIff _).mp h).2
  have hNSimpI : ¬ M.estPeccatumMortaleQual.simpliciter (M.exemplarMendaciiTeleologici .iocosum) :=
    fun h => hNCarI ((hMortIff _).mp h).2
  have hDistO := (M.ip.bridge_ip_1102_signum_et_caritas hip2).2 M.estPeccatumMortaleQual
    (M.exemplarMendaciiTeleologici .officiosum)
    .perAccidensExScandaloVelFineContraCaritatem hNSimpO hSecO
  have hDistI := (M.ip.bridge_ip_1102_signum_et_caritas hip2).2 M.estPeccatumMortaleQual
    (M.exemplarMendaciiTeleologici .iocosum)
    .perAccidensExScandaloVelFineContraCaritatem hNSimpI hSecI
  exact ⟨hSimpP, hDistO.1, hDistO.2, hDistI.1, hDistI.2,
    hNObj .q110_a4, hNRes .q110_a4, hEdge .q110_a4 5 5, hEdge .q110_a4 6 6⟩

/--
@provenance st_id="II-II.q111.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simulatio", "Mendacium", "ActusHumanus", "ObiectumMorale"]
@english_summary "Every dissimulation (simulatio, lie in outward deeds) is a deliberate actusHumanus (≠ actusHominis via bridge_ip_1101) whose counter-significative object makes it estActusMalusSimpliciter via ActionCorridor.malum_ex_obiecto_non_excusatur_fine, whereas prudent concealment without falsehood is not dissimulation."
-/
theorem thm_II_II_q111_a1 {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    (∀ x : U, M.estSimulatio x →
      (M.actusCorridor x).genus ≠ .actusHominis ∧
      estActusMalusSimpliciter (M.actusCorridor x) ∧
      ¬ estActusBonusSimpliciter (M.actusCorridor x)) ∧
    ¬ M.estSimulatio M.actusOccultationisPrudentis ∧
    M.numObjections .q111_a1 = 4 ∧
    M.numResponsiones .q111_a1 = 4 ∧
    M.disputatioEdge .q111_a1 4 4 = some .refutedPremise ∧
    M.disputatioEdge .q111_a1 5 5 = none := by
  rcases hB with ⟨⟨hNObj, _, hNRes, hEdge, _⟩, ⟨hip1, _⟩, hCorr, h110, h111, _⟩
  have hBr1 := (M.ip.bridge_ip_1101_falsitas_formalis hip1).1
  refine ⟨?_, ?_, hNObj .q111_a1, hNRes .q111_a1, hEdge .q111_a1 4 4, hEdge .q111_a1 5 5⟩
  · intro x hx
    have ⟨hMan, hDisj⟩ := (h111.1.1 x).mp hx
    have ⟨hHum, hQualEq⟩ := hCorr.1 x hMan
    have hQualMal : (M.actusCorridor x).qualObiecti = .malum := by
      rcases hDisj with hS | hH
      · rw [hQualEq, hS, (hCorr.2.1 _ hCorr.2.2.2.1).1]
      · rw [hQualEq, hH, (hCorr.2.1 _ hCorr.2.2.2.2.1).1]
    have hCor := malum_ex_obiecto_non_excusatur_fine (M.actusCorridor x) hHum hQualMal
    refine ⟨?_, hCor.1, hCor.2⟩
    rw [hHum]; exact hBr1
  · intro hSimOcc
    have hDisj := ((h111.1.1 M.actusOccultationisPrudentis).mp hSimOcc).2
    have hOccObj := h110.2.2.1.2.2.2.2.2.2.2.1
    rcases hDisj with h1 | h2
    · rw [hOccObj] at h1; exact ObiectumManifestationis.noConfusion h1
    · rw [hOccObj] at h2; exact ObiectumManifestationis.noConfusion h2

/--
@provenance st_id="II-II.q111.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Hypocrisis", "Simulatio", "Persona", "IdemRe", "DifferensRatione"]
@english_summary "Hypocrisy is a proper species of dissimulation (feigning the persona of sanctity): every hypocrisy is simulation, while generic vain simulation is not hypocrisy, with formal rationes separated deductively via bridge_ip_1103."
-/
theorem thm_II_II_q111_a2 {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    (∀ x : U, M.estHypocrisis x → M.estSimulatio x) ∧
    M.estSimulatio M.actusSimulationisCommunisVanae ∧
    ¬ M.estHypocrisis M.actusSimulationisCommunisVanae ∧
    M.estHypocrisis M.actusHypocrisisSineCuraSanctitatis ∧
    M.distManifestationis.differensRatione
      M.actusSimulationisCommunisVanae
      M.actusHypocrisisSineCuraSanctitatis ∧
    (∃ D : DistinctioReEtRatione Ratio,
      D.differensRatione
        (M.ratioFormalisObiecti (M.actusCorridor M.actusSimulationisCommunisVanae).obiectumExterius)
        (M.ratioFormalisObiecti (M.actusCorridor M.actusHypocrisisSineCuraSanctitatis).obiectumExterius)) ∧
    M.disputatioEdge .q111_a2 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q111_a2 2 1 = none := by
  rcases hB with ⟨⟨_, _, _, hEdge, _⟩, ⟨_, _, hip3, _⟩, _, _, h111, _⟩
  have hBr3 := (M.ip.bridge_ip_1103_simulatio_et_hypocrisis hip3).2
  rcases h111.1 with ⟨hSimIff, hRatSim, hRatHyp⟩
  rcases h111.2.1 with ⟨hHypIff, hManS, hObjS, _, hManH, hObjH, _, _, hDiffU⟩
  refine ⟨?_, (hSimIff _).mpr ⟨hManS, Or.inl hObjS⟩, ?_, (hHypIff _).mpr ⟨hManH, hObjH⟩,
    hDiffU, ?_, hEdge .q111_a2 1 1, hEdge .q111_a2 2 1⟩
  · intro x hx
    have ⟨hM, hO⟩ := (hHypIff x).mp hx
    exact (hSimIff x).mpr ⟨hM, Or.inr hO⟩
  · intro hHypS
    have hEq := ((hHypIff M.actusSimulationisCommunisVanae).mp hHypS).2
    rw [hObjS] at hEq
    exact ObiectumManifestationis.noConfusion hEq
  · rcases hBr3 with ⟨D, _, hDR⟩
    refine ⟨D, ?_⟩
    rw [hObjS, hObjH, hRatSim, hRatHyp]
    exact hDR

/--
@provenance st_id="II-II.q111.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Hypocrisis", "Veritas", "PerSe", "PerAccidens"]
@english_summary "By specific form, hypocrisy directly opposes the virtue of truth per se while ordering to pride or gain per accidens (deduced distinct via bridge_ip_1102; RES_1 -> OBJ_1 distinguished secundum quid)."
-/
theorem thm_II_II_q111_a3 {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    (∀ x : U, M.estHypocrisis x →
      M.ordoOppositionisVeritati x = .perSe ∧
      M.ordoHypocrisisAdSuperbiam x = .perAccidens ∧
      M.ordoOppositionisVeritati x ≠ M.ordoHypocrisisAdSuperbiam x) ∧
    M.disputatioEdge .q111_a3 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q111_a3 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q111_a3 1 3 = none := by
  rcases hB with ⟨⟨_, _, _, hEdge, _⟩, ⟨_, hip2, _⟩, _, _, h111, _⟩
  have hBr2 := (M.ip.bridge_ip_1102_signum_et_caritas hip2).1
  refine ⟨?_, hEdge .q111_a3 1 1, hEdge .q111_a3 2 2, hEdge .q111_a3 1 3⟩
  intro x hx
  have ⟨hV, hS⟩ := h111.2.2.1 x hx
  refine ⟨hV, hS, ?_⟩
  rw [hV, hS]; exact hBr2

/--
@provenance st_id="II-II.q111.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Hypocrisis", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q111.a4 (3 OBJ, 3 SC, 0 RES, DirectRespondeo on OBJ_1..3): hypocrisy without care for sanctity is mortal simpliciter, whereas vain simulation without charity-opposition is not mortal simpliciter yet can become mortal secundum quid (deduced via bridge_ip_1102 and bridge_ip_1103)."
-/
theorem thm_II_II_q111_a4 {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    M.estPeccatumMortaleQual.simpliciter M.actusHypocrisisSineCuraSanctitatis ∧
    ¬ M.estPeccatumMortaleQual.simpliciter M.actusSimulationisCommunisVanae ∧
    M.estPeccatumMortaleQual.secundumQuid
      .exFineContraCaritatemInSimulatione
      M.actusSimulationisCommunisVanae ∧
    (∃ P : QualifiedPred Ratio CausalitasModus,
      ¬ P.simpliciter (Ratio.mk "simulatioPerfectaVenialis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "simulatioPerfectaVenialis")) ∧
    M.numObjections .q111_a4 = 3 ∧
    M.numSedContra .q111_a4 = 3 ∧
    M.numResponsiones .q111_a4 = 0 ∧
    M.directRespondeo .q111_a4 1 = some .directInRespondeo ∧
    M.directRespondeo .q111_a4 2 = some .directInRespondeo ∧
    M.directRespondeo .q111_a4 3 = some .directInRespondeo ∧
    M.directRespondeo .q111_a4 4 = none ∧
    M.disputatioEdge .q111_a4 1 1 = none := by
  rcases hB with ⟨⟨hNObj, hNSC, hNRes, hEdge, hDir⟩, ⟨_, hip2, hip3, _⟩, _, h110, h111, _⟩
  have hBr3 := (M.ip.bridge_ip_1103_simulatio_et_hypocrisis hip3).1
  have hMortIff := h110.2.2.2.1
  have hManH := h111.2.1.2.2.2.2.1
  rcases h111.2.2.2 with ⟨hCarH, hNCarS, hSecS⟩
  have hSimpH : M.estPeccatumMortaleQual.simpliciter M.actusHypocrisisSineCuraSanctitatis :=
    (hMortIff _).mpr ⟨hManH, hCarH⟩
  have hNSimpS : ¬ M.estPeccatumMortaleQual.simpliciter M.actusSimulationisCommunisVanae :=
    fun h => hNCarS ((hMortIff _).mp h).2
  have hDistS := (M.ip.bridge_ip_1102_signum_et_caritas hip2).2 M.estPeccatumMortaleQual
    M.actusSimulationisCommunisVanae .exFineContraCaritatemInSimulatione hNSimpS hSecS
  exact ⟨hSimpH, hDistS.1, hDistS.2, hBr3,
    hNObj .q111_a4, hNSC .q111_a4, hNRes .q111_a4,
    hDir .q111_a4 1, hDir .q111_a4 2, hDir .q111_a4 3, hDir .q111_a4 4,
    hEdge .q111_a4 1 1⟩

/--
@provenance st_id="II-II.q112.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iactantia", "Veritas", "SecundumSe", "ObiectumMorale"]
@english_summary "Boasting (iactantia) exceeds ontological truth measured primarily secundumRemInSe (not human opinion), is estActusMalusSimpliciter via ActionCorridor.malum_ex_obiecto_non_excusatur_fine, and differs conceptually from irony's defect via bridge_ip_1104 (RES_2, RES_3 distinguished secundum quid)."
-/
theorem thm_II_II_q112_a1 {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    M.mensuraPrimariaVeritatis .secundumRemInSe = true ∧
    M.mensuraPrimariaVeritatis .secundumOpinionemHumanam = false ∧
    M.ordoAdVeritatem .extollentiaVerborumSupraSe = .excessusSupraVerum ∧
    estActusMalusSimpliciter (M.actusCorridor M.actusIactantiaeExSolaVanitate) ∧
    ¬ estActusBonusSimpliciter (M.actusCorridor M.actusIactantiaeExSolaVanitate) ∧
    (∃ D : DistinctioReEtRatione Ratio,
      D.differensRatione
        (M.ratioFormalisObiecti .extollentiaVerborumSupraSe)
        (M.ratioFormalisObiecti .deiectioVerborumFalsaSubSe)) ∧
    M.disputatioEdge .q112_a1 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q112_a1 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q112_a1 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q112_a1 1 2 = none := by
  rcases hB with ⟨⟨_, _, _, hEdge, _⟩, ⟨_, _, _, hip4, _⟩, hCorr, h110, _, h112_113, _⟩
  have hBr4 := (M.ip.bridge_ip_1104_iactantia_vs_ironia hip4).1
  rcases h112_113.1 with ⟨hMInSe, hMOp, hRIac, hRIro⟩
  have hManV := h112_113.2.1.2.2.2.2.1
  have hObjV := h112_113.2.1.2.2.2.2.2.1
  have ⟨hHumV, hQualEqV⟩ := hCorr.1 M.actusIactantiaeExSolaVanitate hManV
  have hQualMalV : (M.actusCorridor M.actusIactantiaeExSolaVanitate).qualObiecti = .malum := by
    rw [hQualEqV, hObjV, (hCorr.2.1 _ hCorr.2.2.2.2.2.1).1]
  have hCorV := malum_ex_obiecto_non_excusatur_fine _ hHumV hQualMalV
  refine ⟨hMInSe, hMOp, h110.2.1.2.2.2.2.2.2.2.2.2.1, hCorV.1, hCorV.2, ?_,
    hEdge .q112_a1 1 1, hEdge .q112_a1 2 2, hEdge .q112_a1 3 3, hEdge .q112_a1 1 2⟩
  rcases hBr4 with ⟨D, _, hDR⟩
  refine ⟨D, ?_⟩
  rw [hRIac, hRIro]; exact hDR

/--
@provenance st_id="II-II.q112.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iactantia", "PeccatumMortale", "PeccatumVeniale", "Caritas", "Simpliciter", "SecundumQuid"]
@english_summary "Boasting opposed to charity is mortal simpliciter, whereas boasting from mere vanity is not mortal simpliciter yet susceptible to mortality secundum quid when aggravated against God or neighbor (deduced via polymorphic bridge_ip_1102; RES_1 distinguished secundum quid)."
-/
theorem thm_II_II_q112_a2 {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    M.estPeccatumMortaleQual.simpliciter M.actusIactantiaeContraCaritatem ∧
    ¬ M.estPeccatumMortaleQual.simpliciter M.actusIactantiaeExSolaVanitate ∧
    M.estPeccatumMortaleQual.secundumQuid
      .exContemptuDeiVelNocumentoProximi
      M.actusIactantiaeExSolaVanitate ∧
    M.disputatioEdge .q112_a2 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q112_a2 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q112_a2 3 1 = none := by
  rcases hB with ⟨⟨_, _, _, hEdge, _⟩, ⟨_, hip2, _⟩, _, h110, _, h112_113, _⟩
  have hMortIff := h110.2.2.2.1
  rcases h112_113.2.1 with ⟨hManC, _, _, hCarC, _, _, _, _, hNCarV, hSecV⟩
  have hSimpC : M.estPeccatumMortaleQual.simpliciter M.actusIactantiaeContraCaritatem :=
    (hMortIff _).mpr ⟨hManC, hCarC⟩
  have hNSimpV : ¬ M.estPeccatumMortaleQual.simpliciter M.actusIactantiaeExSolaVanitate :=
    fun h => hNCarV ((hMortIff _).mp h).2
  have hDistV := (M.ip.bridge_ip_1102_signum_et_caritas hip2).2 M.estPeccatumMortaleQual
    M.actusIactantiaeExSolaVanitate .exContemptuDeiVelNocumentoProximi hNSimpV hSecV
  exact ⟨hSimpC, hDistV.1, hDistV.2,
    hEdge .q112_a2 1 1, hEdge .q112_a2 2 2, hEdge .q112_a2 3 1⟩

/--
@provenance st_id="II-II.q113.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ironia", "Veritas", "ObiectumMorale", "PeccatumVeniale"]
@english_summary "Irony by false self-belittling (deiectioVerborumFalsaSubSe) is estActusMalusSimpliciter via ActionCorridor.malum_ex_obiecto_non_excusatur_fine (yet not mortal simpliciter via bridge_ip_1102), whereas modest reserve withholding greater gifts while preserving truth (actusTaciturnitatisModestae) is estActusBonusSimpliciter."
-/
theorem thm_II_II_q113_a1 {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    estActusMalusSimpliciter (M.actusCorridor M.actusIroniaeExFugaMolestiae) ∧
    ¬ estActusBonusSimpliciter (M.actusCorridor M.actusIroniaeExFugaMolestiae) ∧
    ¬ M.estPeccatumMortaleQual.simpliciter M.actusIroniaeExFugaMolestiae ∧
    M.estPeccatumMortaleQual.secundumQuid
      .exDeceptioneCallidaInIronia
      M.actusIroniaeExFugaMolestiae ∧
    estActusBonusSimpliciter (M.actusCorridor M.actusTaciturnitatisModestae) ∧
    M.ordoAdVeritatem .taciturnitasModestaMaiorum = .adaequatioSigniEtVeri ∧
    M.disputatioEdge .q113_a1 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q113_a1 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q113_a1 2 3 = none := by
  rcases hB with ⟨⟨_, _, _, hEdge, _⟩, ⟨_, hip2, _⟩, hCorr, h110, _, h112_113, _⟩
  have hMortIff := h110.2.2.2.1
  rcases h112_113.2.2.1 with ⟨hManIr, hObjIr, _, _, hNCarIr, hSecIr,
    hManTac, hObjTac, _, hQFinTac, hQCircTac, hConscTac, hSeqTac, hOrdTac⟩
  have ⟨hHumIr, hQualEqIr⟩ := hCorr.1 M.actusIroniaeExFugaMolestiae hManIr
  have hQualMalIr : (M.actusCorridor M.actusIroniaeExFugaMolestiae).qualObiecti = .malum := by
    rw [hQualEqIr, hObjIr, (hCorr.2.1 _ hCorr.2.2.2.2.2.2.1).1]
  have hCorIr := malum_ex_obiecto_non_excusatur_fine _ hHumIr hQualMalIr
  have hNSimpIr : ¬ M.estPeccatumMortaleQual.simpliciter M.actusIroniaeExFugaMolestiae :=
    fun h => hNCarIr ((hMortIff _).mp h).2
  have hDistIr := (M.ip.bridge_ip_1102_signum_et_caritas hip2).2 M.estPeccatumMortaleQual
    M.actusIroniaeExFugaMolestiae .exDeceptioneCallidaInIronia hNSimpIr hSecIr
  have ⟨hHumTac, hQualEqTac⟩ := hCorr.1 M.actusTaciturnitatisModestae hManTac
  have hQualBonTac : (M.actusCorridor M.actusTaciturnitatisModestae).qualObiecti = .bonum := by
    rw [hQualEqTac, hObjTac, hCorr.2.2.2.2.2.2.2.2.2.2.2.1]
  have hBonTac : estActusBonusSimpliciter (M.actusCorridor M.actusTaciturnitatisModestae) := by
    refine ⟨hHumTac, ?_, ?_, hQFinTac, hSeqTac, Or.inl hConscTac⟩
    · rw [hQualBonTac]; intro h; exact QualitasMoralis.noConfusion h
    · rw [hQCircTac]; intro h; exact QualitasMoralis.noConfusion h
  exact ⟨hCorIr.1, hCorIr.2, hDistIr.1, hDistIr.2, hBonTac, hOrdTac,
    hEdge .q113_a1 1 1, hEdge .q113_a1 2 2, hEdge .q113_a1 2 3⟩

/--
@provenance st_id="II-II.q113.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ironia", "Iactantia", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione"]
@english_summary "Boasting is graver than irony along exMotivoOrdinarioPerSe (.perSe), whereas irony becomes graver only along exDeceptioneCallidaPerAccidens (.perAccidens), with causal modes proved distinct via bridge_ip_1104 (RES_2 distinguished secundum quid)."
-/
theorem thm_II_II_q113_a2 {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    M.distManifestationis.differensRatione M.actusIactantiaeExSolaVanitate M.actusIroniaeExFugaMolestiae ∧
    M.graviusInterIactantiamEtIroniam.secundumQuid .exMotivoOrdinarioPerSe M.actusIactantiaeExSolaVanitate ∧
    ¬ M.graviusInterIactantiamEtIroniam.secundumQuid .exMotivoOrdinarioPerSe M.actusIroniaeExFugaMolestiae ∧
    M.graviusInterIactantiamEtIroniam.secundumQuid .exDeceptioneCallidaPerAccidens M.actusIroniaeExFugaMolestiae ∧
    M.modusComparataeGravitatis .exMotivoOrdinarioPerSe ≠
      M.modusComparataeGravitatis .exDeceptioneCallidaPerAccidens ∧
    M.disputatioEdge .q113_a2 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q113_a2 1 2 = none := by
  rcases hB with ⟨⟨_, _, _, hEdge, _⟩, ⟨_, _, _, hip4, _⟩, _, _, _, h112_113, _⟩
  have hBr4 := (M.ip.bridge_ip_1104_iactantia_vs_ironia hip4).2
  rcases h112_113.2.2.2 with ⟨_, hDiff, _, hGIac, hNGIro, hGAccIro, hMPerSe, hMPerAcc⟩
  refine ⟨hDiff, hGIac, hNGIro, hGAccIro, ?_,
    hEdge .q113_a2 2 2, hEdge .q113_a2 1 2⟩
  rw [hMPerSe, hMPerAcc]; exact hBr4

/--
@provenance st_id="II-II.q114.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Affabilitas", "Amicitia", "Virtus", "MediumRationis", "MediumRei"]
@english_summary "Friendliness (affabilitas) is a special moral virtue in HabitusCorridorSpec observing mediumRationis (proved ≠ mediumRei via bridge_ip_1105), separating charity-informed estVirtusPerfectaSimpliciter from acquired civic friendliness without charity via ActionCorridor.virtus_imperfecta_non_est_perfecta."
-/
theorem thm_II_II_q114_a1 {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    (∀ h : U, M.estHabitusAffabilitatis h →
      (M.habitusCorridor h).facultas = .voluntasAdAlterum ∧
      (M.habitusCorridor h).ratioFormalis = ratioAffabilitasDecens ∧
      (M.habitusCorridor h).medium = .mediumRationis ∧
      (M.habitusCorridor h).medium ≠ .mediumRei) ∧
    estVirtusPerfectaSimpliciter (M.habitusCorridor M.habitusPerfectusAffabilitatis) ∧
    estVirtusImperfectaSecundumQuid (M.habitusCorridor M.habitusAcquisitusAffabilitatisSineCaritate) ∧
    ¬ estVirtusPerfectaSimpliciter (M.habitusCorridor M.habitusAcquisitusAffabilitatisSineCaritate) ∧
    M.disputatioEdge .q114_a1 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q114_a1 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q114_a1 1 2 = none := by
  rcases hB with ⟨⟨_, _, _, hEdge, _⟩, ⟨_, _, _, _, hip5⟩, _, _, _, _, h114⟩
  have hBr5 := (M.ip.bridge_ip_1105_affabilitas_et_debitum hip5).2.2
  rcases h114.1 with ⟨_, _, _, hAffUniv, hPerfCar, hPerfPrud, hAcqOrig, hAcqNoCar⟩
  have hImp : estVirtusImperfectaSecundumQuid
      (M.habitusCorridor M.habitusAcquisitusAffabilitatisSineCaritate) :=
    ⟨hAcqOrig, hAcqNoCar⟩
  refine ⟨?_, ⟨hPerfCar, hPerfPrud⟩, hImp,
    virtus_imperfecta_non_est_perfecta _ hImp,
    hEdge .q114_a1 1 1, hEdge .q114_a1 2 2, hEdge .q114_a1 1 2⟩
  intro h hh
  rcases hAffUniv h hh with ⟨hFac, hRat, hMed, _⟩
  refine ⟨hFac, hRat, hMed, ?_⟩
  rw [hMed]; exact Ne.symm hBr5

/--
@provenance st_id="II-II.q114.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Affabilitas", "Iustitia", "DebitumHonestatis", "Lex", "Conveniens", "Possibile"]
@english_summary "Friendliness is a potential part annexed to justice (parsPotentialisAnnexa) rendering debitumHonestatisMorale (≠ debitumLegaleStrictum), commanded by a true rational social law (unpacked via bridge_ip_1105), eliciting estActusBonusSimpliciter social converse, and fittingly (conveniens -> possibile, ¬ necessariumAbsolute) yielding for fraternal correction."
-/
theorem thm_II_II_q114_a2 {U : Type} (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    (∀ h : U, M.estHabitusAffabilitatis h →
      M.genusPartisIustitiae h = .parsPotentialisAnnexa ∧
      M.debitumRedditum h = .debitumHonestatisMorale ∧
      M.debitumRedditum h ≠ M.debitumRedditum M.habitusIustitiaeLegalis ∧
      M.ordoModalis.conveniens (M.ceditPropterMaiusBonumCorrectionis h) ∧
      M.ordoModalis.possibile (M.ceditPropterMaiusBonumCorrectionis h) ∧
      ¬ M.ordoModalis.necessariumAbsolute (M.ceditPropterMaiusBonumCorrectionis h)) ∧
    M.lexConvictusSocialis.estOrdinatioRationis ∧
    M.lexConvictusSocialis.adBonumCommune ∧
    M.lexConvictusSocialis.praecipit M.actusConvictusAffabilis ∧
    estActusBonusSimpliciter (M.actusCorridor M.actusConvictusAffabilis) ∧
    M.disputatioEdge .q114_a2 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q114_a2 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q114_a2 4 4 = none := by
  rcases hB with ⟨⟨_, _, _, hEdge, _⟩, ⟨_, _, _, _, hip5⟩, hCorr, _, _, _, h114⟩
  rcases h114.2 with ⟨_, _, hDebLeg, hLexVera, hPraec,
    hManAff, hObjAff, _, hQFinAff, hQCircAff, hConscAff, hSeqAff, _⟩
  have ⟨hOrdRat, hBonComm⟩ := (M.ip.bridge_ip_1105_affabilitas_et_debitum hip5).1
    M.lexConvictusSocialis hLexVera
  have ⟨hHumAff, hQualEqAff⟩ := hCorr.1 M.actusConvictusAffabilis hManAff
  have hQualBonAff : (M.actusCorridor M.actusConvictusAffabilis).qualObiecti = .bonum := by
    rw [hQualEqAff, hObjAff, hCorr.2.2.2.2.2.2.2.2.2.2.2.2.2]
  have hBonAff : estActusBonusSimpliciter (M.actusCorridor M.actusConvictusAffabilis) := by
    refine ⟨hHumAff, ?_, ?_, hQFinAff, hSeqAff, Or.inl hConscAff⟩
    · rw [hQualBonAff]; intro h; exact QualitasMoralis.noConfusion h
    · rw [hQCircAff]; intro h; exact QualitasMoralis.noConfusion h
  refine ⟨?_, hOrdRat, hBonComm, hPraec, hBonAff,
    hEdge .q114_a2 1 1, hEdge .q114_a2 3 3, hEdge .q114_a2 4 4⟩
  intro h hh
  rcases h114.1.2.2.2.1 h hh with ⟨_, _, _, hGenP, hDebH, _, hConv, hNNec⟩
  refine ⟨hGenP, hDebH, ?_, hConv, M.ordoModalis.conv_impl_poss _ hConv, hNNec⟩
  rw [hDebH, hDebLeg]
  intro hEq; exact SpeciesDebitiIustitiae.noConfusion hEq

/-! ### Cross-Treatise Corridor Tension Theorem & Non-Bijective *Disputatio* Landmarks -/

/--
Cross-treatise structural bridge witness (`ST I-II, q. 18, a. 4` vs. `ST II-II, q. 110, aa. 3-4`):
An officious lie told to save a neighbor from peril is `estActusMalusSimpliciter` in `ActionCorridor`
(moral specification *ex obiecto*), yet is NOT `estPeccatumMortaleQual.simpliciter` (theological
gravity *citra caritatem*, i.e., `PeccatumVeniale`).
-/
theorem thm_corridor_malum_simpliciter_sed_veniale {U : Type}
    (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    estActusMalusSimpliciter (M.actusCorridor (M.exemplarMendaciiTeleologici .officiosum)) ∧
    ¬ estActusBonusSimpliciter (M.actusCorridor (M.exemplarMendaciiTeleologici .officiosum)) ∧
    ¬ M.estPeccatumMortaleQual.simpliciter (M.exemplarMendaciiTeleologici .officiosum) :=
  ⟨(thm_II_II_q110_a3 M hB).2.1.2.2.1,
   (thm_II_II_q110_a3 M hB).2.1.2.2.2,
   (thm_II_II_q110_a4 M hB).2.1⟩

/-- Non-bijective *Disputatio* landmark for `II-II.q110.a2` (`3 OBJ, 1 SC, 0 RES, DirectResp: OBJ_1..3`). -/
theorem disputatio_II_II_q110_a2_non_bijective {U : Type}
    (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    articulusIdOf .q110_a2 = ⟨"II-II.q110.a2"⟩ ∧
    M.numObjections .q110_a2 = 3 ∧
    M.numSedContra .q110_a2 = 1 ∧
    M.numResponsiones .q110_a2 = 0 ∧
    M.numResponsiones .q110_a2 < M.numObjections .q110_a2 ∧
    (∀ r o : Nat, M.disputatioEdge .q110_a2 r o = none) ∧
    M.directRespondeo .q110_a2 1 = some .directInRespondeo ∧
    M.directRespondeo .q110_a2 2 = some .directInRespondeo ∧
    M.directRespondeo .q110_a2 3 = some .directInRespondeo ∧
    M.directRespondeo .q110_a2 4 = none := by
  rcases hB with ⟨⟨hNObj, hNSC, hNRes, hEdge, hDir⟩, _⟩
  have hO := hNObj .q110_a2
  have hR := hNRes .q110_a2
  refine ⟨rfl, hO, hNSC .q110_a2, hR, ?_, fun r o => hEdge .q110_a2 r o,
    hDir .q110_a2 1, hDir .q110_a2 2, hDir .q110_a2 3, hDir .q110_a2 4⟩
  rw [hR, hO]; decide

/-- Non-bijective *Disputatio* landmark for `II-II.q111.a4` (`3 OBJ, 3 SC, 0 RES, DirectResp: OBJ_1..3`). -/
theorem disputatio_II_II_q111_a4_non_bijective {U : Type}
    (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    articulusIdOf .q111_a4 = ⟨"II-II.q111.a4"⟩ ∧
    M.numObjections .q111_a4 = 3 ∧
    M.numSedContra .q111_a4 = 3 ∧
    M.numResponsiones .q111_a4 = 0 ∧
    M.numResponsiones .q111_a4 < M.numObjections .q111_a4 ∧
    (∀ r o : Nat, M.disputatioEdge .q111_a4 r o = none) ∧
    M.directRespondeo .q111_a4 1 = some .directInRespondeo ∧
    M.directRespondeo .q111_a4 2 = some .directInRespondeo ∧
    M.directRespondeo .q111_a4 3 = some .directInRespondeo ∧
    M.directRespondeo .q111_a4 4 = none := by
  rcases hB with ⟨⟨hNObj, hNSC, hNRes, hEdge, hDir⟩, _⟩
  have hO := hNObj .q111_a4
  have hR := hNRes .q111_a4
  refine ⟨rfl, hO, hNSC .q111_a4, hR, ?_, fun r o => hEdge .q111_a4 r o,
    hDir .q111_a4 1, hDir .q111_a4 2, hDir .q111_a4 3, hDir .q111_a4 4⟩
  rw [hR, hO]; decide

/-- Summary theorem certifying both non-bijective *Disputatio* articles across `II_II_Q110_Q114_DeIustitia`. -/
theorem disputatio_all_non_bijective_landmarks {U : Type}
    (M : II_II_Q110_Q114_DeIustitiaState U) (hB : RespondeoBody M) :
    M.numResponsiones .q110_a2 < M.numObjections .q110_a2 ∧
    M.numResponsiones .q111_a4 < M.numObjections .q111_a4 ∧
    M.numSedContra .q111_a4 = 3 :=
  ⟨(disputatio_II_II_q110_a2_non_bijective M hB).2.2.2.2.1,
   (disputatio_II_II_q111_a4_non_bijective M hB).2.2.2.2.1,
   (disputatio_II_II_q111_a4_non_bijective M hB).2.2.1⟩

/-! ### Constructive Consistency & Physics-Invariance Verification -/

/-- Minimal standalone domain carrier for Kernel-only satisfiability and physics-invariance proofs. -/
inductive ExemplarVeritatis where
  | agensRectus
  | agensDeficiens
  | actFalsitasMaterialis
  | actMendaciumPerniciosum
  | actMendaciumOfficiosum
  | actMendaciumIocosum
  | actOccultatioPrudens
  | actSimulatioVana
  | actHypocrisisMortalis
  | actIactantiaContraCaritatem
  | actIactantiaVana
  | actIroniaVana
  | actTaciturnitasModesta
  | actConvictusAffabilis
  | habAffabilitasPerfecta
  | habAffabilitasAcquisita
  | habIustitiaLegalis
  deriving DecidableEq, Repr

private def canonQualitasObiecti : ObiectumManifestationis → QualitasMoralis
  | .enuntiatioContraMentem
  | .significatioFactiContraMentem
  | .simulatioPersonaeSanctitatis
  | .extollentiaVerborumSupraSe
  | .deiectioVerborumFalsaSubSe => .malum
  | .enuntiatioFalsaPutataVera => .indifferensInSpecie
  | .occultatioVeritatisPrudens
  | .taciturnitasModestaMaiorum
  | .convictusVerborumEtFactorumDecens => .bonum

private def canonObiectumOfExemplar : ExemplarVeritatis → ObiectumManifestationis
  | .actFalsitasMaterialis       => .enuntiatioFalsaPutataVera
  | .actMendaciumPerniciosum     => .enuntiatioContraMentem
  | .actMendaciumOfficiosum      => .enuntiatioContraMentem
  | .actMendaciumIocosum         => .enuntiatioContraMentem
  | .actOccultatioPrudens        => .occultatioVeritatisPrudens
  | .actSimulatioVana            => .significatioFactiContraMentem
  | .actHypocrisisMortalis       => .simulatioPersonaeSanctitatis
  | .actIactantiaContraCaritatem => .extollentiaVerborumSupraSe
  | .actIactantiaVana            => .extollentiaVerborumSupraSe
  | .actIroniaVana               => .deiectioVerborumFalsaSubSe
  | .actTaciturnitasModesta      => .taciturnitasModestaMaiorum
  | _                            => .convictusVerborumEtFactorumDecens

private def canonFinisOfExemplar : ExemplarVeritatis → FinisManifestationis
  | .actMendaciumPerniciosum     => .nocumentumContraCaritatem
  | .actMendaciumOfficiosum      => .liberatioProximiAPericulo
  | .actMendaciumIocosum         => .delectatioIocosaLevis
  | .actOccultatioPrudens        => .liberatioProximiAPericulo
  | .actSimulatioVana            => .vanitasOstentationisSineContemptu
  | .actHypocrisisMortalis       => .inanisGloriaVelLucrum
  | .actIactantiaContraCaritatem => .nocumentumContraCaritatem
  | .actIactantiaVana            => .vanitasOstentationisSineContemptu
  | .actIroniaVana               => .fugaMolestiaeSocialis
  | _                            => .rectitudoVeritatisEtAmicitiae

private def canonEstActusExemplar : ExemplarVeritatis → Prop
  | .agensRectus | .agensDeficiens
  | .habAffabilitasPerfecta | .habAffabilitasAcquisita | .habIustitiaLegalis => False
  | _ => True

private def canonicalWitness : II_II_Q110_Q114_DeIustitiaState ExemplarVeritatis where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute       := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens                := fun p => p
    possibile                 := fun p => p
    abs_impl_supp             := fun _ h => False.elim h
    supp_impl_poss            := fun _ h => h
    conv_impl_poss            := fun _ h => h
  }
  numObjections   := canonNumObjections
  numSedContra    := canonNumSedContra
  numResponsiones := canonNumResponsiones
  disputatioEdge  := canonDisputatioEdge
  directRespondeo := canonDirectRespondeo

  estActusManifestativus := canonEstActusExemplar
  actusCorridor := fun x => {
    agens                := .agensRectus
    genus                := .actusHumanus
    obiectumExterius     := canonObiectumOfExemplar x
    finisOperantis       := canonFinisOfExemplar x
    qualObiecti          := canonQualitasObiecti (canonObiectumOfExemplar x)
    qualCircumstantiae   := .bonum
    qualFinis            := match canonFinisOfExemplar x with
                            | .nocumentumContraCaritatem | .inanisGloriaVelLucrum | .deceptioCallidaProximi => .malum
                            | _ => .bonum
    modusEffectus        := .perSeIntentum
    conscientia          := .recta
    sequiturConscientiam := true
    proportioDebita      := true
  }
  fertInMateriamIndebitam := fun o => canonQualitasObiecti o = .malum
  qualitasObiecti := canonQualitasObiecti
  causalitasMalitiaeObiecti := fun o =>
    if canonQualitasObiecti o == .malum then .perSe else .perAccidens
  ratioFormalisObiecti := fun o =>
    match o with
    | .enuntiatioFalsaPutataVera         => ratioFalsitasMaterialis
    | .enuntiatioContraMentem            => ratioFalsitasFormalis
    | .significatioFactiContraMentem     => ratioSimulatioCommunis
    | .simulatioPersonaeSanctitatis      => ratioHypocrisis
    | .extollentiaVerborumSupraSe        => ratioIactantia
    | .deiectioVerborumFalsaSubSe        => ratioIronia
    | .occultatioVeritatisPrudens        => ratioOccultatioPrudens
    | .taciturnitasModestaMaiorum        => ratioOccultatioPrudens
    | .convictusVerborumEtFactorumDecens => ratioAffabilitasDecens
  ordoAdVeritatem := fun o =>
    match o with
    | .enuntiatioContraMentem
    | .significatioFactiContraMentem
    | .simulatioPersonaeSanctitatis      => .contrarietasSigniAdMentem
    | .extollentiaVerborumSupraSe        => .excessusSupraVerum
    | .deiectioVerborumFalsaSubSe        => .defectusCitraVerum
    | _                                  => .adaequatioSigniEtVeri
  distManifestationis := {
    idemRe           := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }

  estMendacium := fun x =>
    canonEstActusExemplar x ∧ canonObiectumOfExemplar x = .enuntiatioContraMentem
  actusFalsitatisMaterialis := .actFalsitasMaterialis
  exemplarMendaciiTeleologici := fun s =>
    match s with
    | .perniciosum => .actMendaciumPerniciosum
    | .officiosum  => .actMendaciumOfficiosum
    | .iocosum     => .actMendaciumIocosum
  exemplarMendaciiEssentialis := fun s =>
    match s with
    | .iactantia => .actIactantiaVana
    | .ironia    => .actIroniaVana
  classificatioTeleologica := fun f =>
    match f with
    | .nocumentumContraCaritatem => some .perniciosum
    | .liberatioProximiAPericulo => some .officiosum
    | .delectatioIocosaLevis     => some .iocosum
    | _                          => none
  actusOccultationisPrudentis := .actOccultatioPrudens
  opponiturCaritati := fun x =>
    x = .actMendaciumPerniciosum ∨ x = .actHypocrisisMortalis ∨ x = .actIactantiaContraCaritatem
  estPeccatumMortaleQual := {
    simpliciter := fun x =>
      canonEstActusExemplar x ∧
      (x = .actMendaciumPerniciosum ∨ x = .actHypocrisisMortalis ∨ x = .actIactantiaContraCaritatem)
    secundumQuid := fun r x =>
      (r = .perAccidensExScandaloVelFineContraCaritatem ∧
        (x = .actMendaciumOfficiosum ∨ x = .actMendaciumIocosum)) ∨
      (r = .exFineContraCaritatemInSimulatione ∧ x = .actSimulatioVana) ∨
      (r = .exContemptuDeiVelNocumentoProximi ∧ x = .actIactantiaVana) ∨
      (r = .exDeceptioneCallidaInIronia ∧ x = .actIroniaVana)
  }

  estSimulatio := fun x =>
    canonEstActusExemplar x ∧
    (canonObiectumOfExemplar x = .significatioFactiContraMentem ∨
     canonObiectumOfExemplar x = .simulatioPersonaeSanctitatis)
  estHypocrisis := fun x =>
    canonEstActusExemplar x ∧ canonObiectumOfExemplar x = .simulatioPersonaeSanctitatis
  actusSimulationisCommunisVanae    := .actSimulatioVana
  actusHypocrisisSineCuraSanctitatis := .actHypocrisisMortalis
  ordoOppositionisVeritati          := fun _ => .perSe
  ordoHypocrisisAdSuperbiam         := fun _ => .perAccidens

  mensuraPrimariaVeritatis       := fun m => m == .secundumRemInSe
  actusIactantiaeContraCaritatem := .actIactantiaContraCaritatem
  actusIactantiaeExSolaVanitate  := .actIactantiaVana
  actusIroniaeExFugaMolestiae    := .actIroniaVana
  actusTaciturnitatisModestae    := .actTaciturnitasModesta
  graviusInterIactantiamEtIroniam := {
    simpliciter  := fun _ => False
    secundumQuid := fun ax x =>
      (ax = .exMotivoOrdinarioPerSe ∧ x = .actIactantiaVana) ∨
      (ax = .exDeceptioneCallidaPerAccidens ∧ x = .actIroniaVana)
  }
  modusComparataeGravitatis := fun ax =>
    match ax with
    | .exMotivoOrdinarioPerSe        => .perSe
    | .exDeceptioneCallidaPerAccidens => .perAccidens

  estHabitusAffabilitatis := fun h =>
    h = .habAffabilitasPerfecta ∨ h = .habAffabilitasAcquisita
  habitusPerfectusAffabilitatis             := .habAffabilitasPerfecta
  habitusAcquisitusAffabilitatisSineCaritate := .habAffabilitasAcquisita
  habitusIustitiaeLegalis                   := .habIustitiaLegalis
  habitusCorridor := fun h => {
    subiectum       := .agensRectus
    facultas        := .voluntasAdAlterum
    ratioFormalis   := if h == .habIustitiaLegalis then ⟨"debitumLegaleAequale"⟩ else ratioAffabilitasDecens
    origo           := if h == .habAffabilitasPerfecta then .infususADeo else .acquisitusPerActus
    medium          := if h == .habIustitiaLegalis then .mediumRei else .mediumRationis
    habetCaritatem  := h == .habAffabilitasPerfecta
    habetPrudentiam := h == .habAffabilitasPerfecta
  }
  genusPartisIustitiae := fun h =>
    if h == .habIustitiaLegalis then .cardinalisPrincipalis else .parsPotentialisAnnexa
  debitumRedditum := fun h =>
    if h == .habIustitiaLegalis then .debitumLegaleStrictum else .debitumHonestatisMorale
  ceditPropterMaiusBonumCorrectionis := fun h =>
    h = .habAffabilitasPerfecta ∨ h = .habAffabilitasAcquisita
  lexConvictusSocialis := {
    estOrdinatioRationis := True
    adBonumCommune       := True
    aCuraCommunitatis    := True
    promulgatio          := True
    praecipit            := fun x => x = .actConvictusAffabilis
  }
  actusConvictusAffabilis := .actConvictusAffabilis

/-- Constructive consistency proof certifying `RespondeoBody` is jointly satisfiable without axioms or `PhysicalCosmology`. -/
theorem respondeoBody_satisfiable :
    ∃ M : II_II_Q110_Q114_DeIustitiaState ExemplarVeritatis, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ _ _ => rfl, fun _ _ => rfl⟩,
    defaultIP_all_hold, ?_, ?_, ?_, ?_, ?_⟩
  · refine ⟨fun _ _ => ⟨rfl, rfl⟩, ?_,
      rfl, rfl, rfl, rfl, rfl,
      fun h => QualitasMoralis.noConfusion h,
      fun h => QualitasMoralis.noConfusion h, rfl,
      fun h => QualitasMoralis.noConfusion h, rfl,
      fun h => QualitasMoralis.noConfusion h, rfl⟩
    intro o ho; cases o <;> first | exact ⟨rfl, rfl⟩ | exact QualitasMoralis.noConfusion ho
  · refine ⟨⟨fun _ => Iff.rfl, trivial, rfl, rfl, rfl, rfl, ?_⟩,
      ⟨rfl, rfl, rfl, rfl, ?_, trivial, rfl, trivial, rfl, rfl, rfl⟩,
      ⟨rfl, rfl, rfl, rfl, rfl, rfl, trivial, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
      ⟨fun _ => Iff.rfl, Or.inl rfl, ?_, ?_, Or.inl ⟨rfl, Or.inl rfl⟩, Or.inl ⟨rfl, Or.inr rfl⟩⟩⟩
    · intro x hx
      refine ⟨rfl, ?_⟩
      intro hEq; rw [← hEq] at hx
      exact ObiectumManifestationis.noConfusion hx.2
    · intro s; cases s <;> exact ⟨trivial, rfl⟩
    · rintro (h | h | h) <;> exact ExemplarVeritatis.noConfusion h
    · rintro (h | h | h) <;> exact ExemplarVeritatis.noConfusion h
  · refine ⟨⟨fun _ => Iff.rfl, rfl, rfl⟩,
      ⟨fun _ => Iff.rfl, trivial, rfl, rfl, trivial, rfl, rfl, rfl,
        fun h => ExemplarVeritatis.noConfusion h⟩,
      fun _ _ => ⟨rfl, rfl⟩,
      ⟨Or.inr (Or.inl rfl), ?_, Or.inr (Or.inl ⟨rfl, rfl⟩)⟩⟩
    rintro (h | h | h) <;> exact ExemplarVeritatis.noConfusion h
  · refine ⟨⟨rfl, rfl, rfl, rfl⟩,
      ⟨trivial, rfl, rfl, Or.inr (Or.inr rfl), trivial, rfl, rfl, rfl, ?_,
        Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩))⟩,
      ⟨trivial, rfl, rfl, rfl, ?_, Or.inr (Or.inr (Or.inr ⟨rfl, rfl⟩)),
        trivial, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩,
      ⟨rfl, fun h => ExemplarVeritatis.noConfusion h, id,
        Or.inl ⟨rfl, rfl⟩, ?_, Or.inr ⟨rfl, rfl⟩, rfl, rfl⟩⟩
    · rintro (h | h | h) <;> exact ExemplarVeritatis.noConfusion h
    · rintro (h | h | h) <;> exact ExemplarVeritatis.noConfusion h
    · rintro (⟨_, h⟩ | ⟨h, _⟩)
      · exact ExemplarVeritatis.noConfusion h
      · exact AxisGravitatisIactantiaeEtIroniae.noConfusion h
  · refine ⟨⟨Or.inl rfl, Or.inr rfl, ?_, ?_, rfl, rfl, rfl, rfl⟩,
      ⟨rfl, rfl, rfl, ⟨trivial, trivial, trivial, trivial⟩, rfl,
        trivial, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩⟩
    · rintro (h | h) <;> exact ExemplarVeritatis.noConfusion h
    · intro h hh
      rcases hh with rfl | rfl
      · exact ⟨rfl, rfl, rfl, rfl, rfl, Or.inl rfl, Or.inl rfl, id⟩
      · exact ⟨rfl, rfl, rfl, rfl, rfl, Or.inr rfl, Or.inr rfl, id⟩

/-- Physics-invariance witness certifying `RespondeoBody` remains satisfiable even when 13th-century
    `PhysicalCosmology` (`IP-PHYS-1101`) fails under `ModernDetachedCosmology`. -/
theorem respondeoBody_physics_invariant :
    (∃ M : II_II_Q110_Q114_DeIustitiaState ExemplarVeritatis, RespondeoBody M) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q110_Q114_DeIustitia.ip_phys_1101_incidental_natural_sign_framing
        ModernDetachedCosmology detachedPhysIP :=
  ⟨respondeoBody_satisfiable, ip_phys_1101_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.II_II_Q110_Q114_DeIustitia
