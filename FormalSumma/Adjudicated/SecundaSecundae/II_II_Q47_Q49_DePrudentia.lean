import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.II_II_Q47_Q49_DePrudentia

/-!
@provenance st_id="II-II.q47.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "RatioPractica", "Consilium", "Habitus", "Virtus", "MediumRationis", "BonumCommune", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Conveniens", "Synderesis", "Providentia", "Sollicitudo"]
@english_summary "Wave 4 Tier-1 semantically deepened Adjudicated formalization of ST II-II, qq. 47-49 (De Prudentia, 25 articles, S3_ACTION_LAW_VIRTUE), parameterized over carrier U with 100% rich typed fields, complete negatively-guarded 25-article Disputatio coverage, finite typed non-bijective ObiectioA6/ResponsioA6 and ObiectioA7/ResponsioA7 ledgers, and all 9 divergence commitments."
-/
namespace FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q47_Q49_DePrudentia

/-! ### Canonical Lexicon Tokens & Domain Taxonomies -/

/-- Register classification marker for ST II-II, qq. 47-49. -/
def regestumPrudentiae : RegestumLogicum := RegestumLogicum.S3_ACTION_LAW_VIRTUE

/-- Canonical formal notion (`ratio`) of prudence as right reason applied to action. -/
def ratioRectaeRationisAgibiliumCanonical : Ratio := Ratio.mk "recta ratio agibilium"

/-- Canonical formal notion (`ratio`) of speculative truth (distinct from prudence). -/
def ratioSpeculabilis : Ratio := Ratio.mk "ratio veri speculabilis"

/-- Canonical formal notion (`ratio`) of art/production (`factibilia`, distinct from `agibilia`). -/
def ratioFactibilis : Ratio := Ratio.mk "recta ratio factibilium"

/-- Canonical formal notion (`ratio`) of moral appetitive virtue (distinct from intellectual prudence). -/
def ratioVirtutisMoralis : Ratio := Ratio.mk "rectitudo appetitus moralis"

/-- All 25 articles of `ST II-II, qq. 47-49` (*De Prudentia*) for complete *Disputatio* graph coverage. -/
inductive ArticulusPrudentiae where
  | q47_a1 | q47_a2 | q47_a3 | q47_a4 | q47_a5 | q47_a6 | q47_a7 | q47_a8
  | q47_a9 | q47_a10 | q47_a11 | q47_a12 | q47_a13 | q47_a14 | q47_a15 | q47_a16
  | q48_a1
  | q49_a1 | q49_a2 | q49_a3 | q49_a4 | q49_a5 | q49_a6 | q49_a7 | q49_a8
  deriving DecidableEq, Repr

/-- Faculties of the soul relevant to locating the subject of prudence (`q. 47, aa. 1-3`). -/
inductive FacultasAnimae where
  | ratioSpeculativa
  | ratioPractica
  | voluntas
  | appetitusSensitivus
  | visCogitativa
  deriving DecidableEq, Repr

/-- Cognitive scope of practical reason bridging universals and contingent singulars (`q. 47, a. 3`). -/
inductive AmbitusCognitionis where
  | universaliaPractica
  | singulariaContingentiaAgibilia
  deriving DecidableEq, Repr

/-- The three acts of practical reason ordered by prudence (`q. 47, a. 8`). -/
inductive ActusPrudentiae where
  | consilium
  | iudicium
  | praeceptum
  deriving DecidableEq, Repr

/-- Subjective species of prudence ordered to formally distinct ends (`q. 47, aa. 10-12`; `q. 48, a. 1`). -/
inductive SpeciesPrudentiae where
  | monastica
  | oeconomica
  | regnativa
  | politica
  | militaris
  deriving DecidableEq, Repr

/-- Hierarchy of human practical ends specifying the species of prudence (`q. 47, aa. 10-11`). -/
inductive FinisPoliticus where
  | bonumProprium
  | bonumDomesticum
  | bonumCommuneCivitatis
  | bonumMilitareDefensionis
  deriving DecidableEq, Repr

/-- Threefold division of prudence as false vs. true imperfect vs. true perfect (`q. 47, a. 13`). -/
inductive GradusVeritatisPrudentiae where
  | prudentiaFalsa
  | prudentiaVeraImperfecta
  | prudentiaVeraPerfecta
  deriving DecidableEq, Repr

/-- Origin of human prudence contrasted in `q. 47, a. 15`. -/
inductive OrigoPrudentiae where
  | habitusCompletusANatura
  | acquisitaPerDoctrinamEtExperientiam
  deriving DecidableEq, Repr

/-- Threefold taxonomy of parts of a cardinal virtue (`q. 48, a. 1`). -/
inductive GenusPartisVirtutis where
  | integralis
  | subiectiva
  | potentialis
  deriving DecidableEq, Repr

/-- Eight quasi-integral parts of prudence (`q. 48, a. 1`; `q. 49, aa. 1-8`). -/
inductive ParsIntegralisPrudentiae where
  | memoria
  | intellectus
  | docilitas
  | solertia
  | ratio
  | providentia
  | circumspectio
  | cautio
  deriving DecidableEq, Repr

/-- Characteristic cognitive/practical office of each of the 8 quasi-integral parts (`q. 49, aa. 1-8`). -/
inductive MunusIntegrale where
  | retentioExperientiaePraeteritorum
  | rectaAestimatioPrincipiiSingularis
  | promptitudoDiscendiASapientibus
  | promptaInventioMediiPerSe
  | bonusUsusDiscursusInConsilio
  | ordinatioPraesentiumAdFuturumFinem
  | attentioCircumstantiarumConvenientium
  | discretioMaliLatentisEtImpedimentorum
  deriving DecidableEq, Repr

/-- Three potential (annexed) parts of prudence (`q. 48, a. 1`). -/
inductive ParsPotentialisPrudentiae where
  | eubulia
  | synesis
  | gnome
  deriving DecidableEq, Repr

/-- Scholastic respect-qualifiers distinguishing `simpliciter` from `secundum quid` predications. -/
inductive RespectusPrudentiae where
  | quoadMotumVoluntatis
  | quoadPrincipiaUniversalia
  | quoadImperiumVirtutis
  | quoadSollicitudinemRectam
  | quoadSollicitudinemInordinatam
  | quoadRegimenMultitudinis
  | quoadSubditosParticipative
  | quoadFinemParticularem
  | quoadStatumGratiae
  | quoadExpeditamNegotiationem
  | quoadAptitudinemNaturalem
  | quoadIntellectumFinium
  | quoadProvidentiamContingens
  | quoadCircumstantias
  deriving DecidableEq, Repr

/-! ### Complete 25-Article Negatively-Guarded *Disputatio* Graph & Finite Non-Bijective Enums -/

/-- Resolution mode for an objection in a Scholastic *Disputatio*. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Finite typed objections of `II-II.q47.a6` (`3 OBJ, 1 SC, 2 RES, DirectResp: OBJ_2`). -/
inductive ObiectioA6 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Finite typed explicit `ad` replies of `II-II.q47.a6` (`2 RES`; `obj2` has no standalone reply). -/
inductive ResponsioA6 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Finite typed objections of `II-II.q47.a7` (`3 OBJ, 1 SC, 2 RES, DirectResp: OBJ_1`). -/
inductive ObiectioA7 where
  | obj1 | obj2 | obj3
  deriving DecidableEq, Repr

/-- Finite typed explicit `ad` replies of `II-II.q47.a7` (`2 RES`; `obj1` has no standalone reply). -/
inductive ResponsioA7 where
  | res1 | res2
  deriving DecidableEq, Repr

/-- Finite typed objections/replies of `II-II.q48.a1` (`5 OBJ, 0 SC, 5 RES`). -/
inductive IndexQ48A1 where
  | idx1 | idx2 | idx3 | idx4 | idx5
  deriving DecidableEq, Repr

/-- Module-level `ArticulusId` tag for `II-II.q47.a6`. -/
def articulusA6Id : ArticulusId := ArticulusId.mk "II-II.q47.a6"

/-- Module-level `ArticulusId` tag for `II-II.q47.a7`. -/
def articulusA7Id : ArticulusId := ArticulusId.mk "II-II.q47.a7"

/-- Module-level `ArticulusId` tag for `II-II.q48.a1`. -/
def articulusQ48A1Id : ArticulusId := ArticulusId.mk "II-II.q48.a1"

/-- Finite typed reply map for `II-II.q47.a6`: `res1 -> obj1`, `res2 -> obj3` (both `REFUTED_PREMISE`). -/
def mappatioA6 : ResponsioA6 → ObiectioA6 × ModusResolutionis
  | .res1 => (.obj1, .refutedPremise)
  | .res2 => (.obj3, .refutedPremise)

/-- Explicit direct-*respondeo* indicator on `ObiectioA6` (`true` iff `obj2`). -/
def directeA6 : ObiectioA6 → Bool
  | .obj2 => true
  | _     => false

/-- Explicit non-existence of any standalone `ResponsioA6` targeting `ObiectioA6.obj2`, plus injectivity. -/
theorem mappatioA6_obj2_unmapped_and_unique :
    articulusA6Id = ⟨"II-II.q47.a6"⟩ ∧
    (∀ r : ResponsioA6, (mappatioA6 r).1 ≠ .obj2) ∧
    directeA6 .obj2 = true ∧
    (∀ r1 r2 : ResponsioA6, (mappatioA6 r1).1 = (mappatioA6 r2).1 → r1 = r2) := by
  refine ⟨rfl, ?_, rfl, ?_⟩
  · intro r; cases r <;> decide
  · intro r1 r2 h; cases r1 <;> cases r2 <;> first | rfl | cases h

/-- Finite typed reply map for `II-II.q47.a7`: `res1 -> obj2 (DISTINGUISHED_SECUNDUM_QUID)`, `res2 -> obj3 (REFUTED_PREMISE)`. -/
def mappatioA7 : ResponsioA7 → ObiectioA7 × ModusResolutionis
  | .res1 => (.obj2, .distinguishedSecundumQuid)
  | .res2 => (.obj3, .refutedPremise)

/-- Explicit direct-*respondeo* indicator on `ObiectioA7` (`true` iff `obj1`). -/
def directeA7 : ObiectioA7 → Bool
  | .obj1 => true
  | _     => false

/-- Explicit non-existence of any standalone `ResponsioA7` targeting `ObiectioA7.obj1`, plus injectivity. -/
theorem mappatioA7_obj1_unmapped_and_unique :
    articulusA7Id = ⟨"II-II.q47.a7"⟩ ∧
    (∀ r : ResponsioA7, (mappatioA7 r).1 ≠ .obj1) ∧
    directeA7 .obj1 = true ∧
    (mappatioA7 .res1) = (.obj2, .distinguishedSecundumQuid) ∧
    (∀ r1 r2 : ResponsioA7, (mappatioA7 r1).1 = (mappatioA7 r2).1 → r1 = r2) := by
  refine ⟨rfl, ?_, rfl, rfl, ?_⟩
  · intro r; cases r <;> decide
  · intro r1 r2 h; cases r1 <;> cases r2 <;> first | rfl | cases h

/-- Explicit `5-OBJ / 0-SC / 5-RES` *Disputatio* table for `II-II.q48.a1` (`RES_4 -> OBJ_4: DISTINGUISHED_SECUNDUM_QUID`). -/
def disputatio_q48_a1 : IndexQ48A1 → IndexQ48A1 × ModusResolutionis
  | .idx1 => (.idx1, .refutedPremise)
  | .idx2 => (.idx2, .refutedPremise)
  | .idx3 => (.idx3, .refutedPremise)
  | .idx4 => (.idx4, .distinguishedSecundumQuid)
  | .idx5 => (.idx5, .refutedPremise)

/-- Exact `numObjections` count from `FormalSumma/Structure/SecundaSecundae.lean` across all 25 articles. -/
def canonNumObjections : ArticulusPrudentiae → Nat
  | .q48_a1 => 5
  | _       => 3

/-- Exact `numSedContra` count from `FormalSumma/Structure/SecundaSecundae.lean` (`0` for `q48.a1`, `1` otherwise). -/
def canonNumSedContra : ArticulusPrudentiae → Nat
  | .q48_a1 => 0
  | _       => 1

/-- Exact `directRespondeoTargets` indicator across all 25 articles (`q47.a6` `OBJ_2` and `q47.a7` `OBJ_1`). -/
def canonDirectRespondeo (a : ArticulusPrudentiae) (obj : Nat) : Bool :=
  match a, obj with
  | .q47_a6, 2 => true
  | .q47_a7, 1 => true
  | _, _       => false

/-- Complete, negatively-guarded `Option ModusResolutionis` edge table across all 25 articles of `qq. 47-49`. -/
def canonDisputatioEdge (a : ArticulusPrudentiae) (res obj : Nat) : Option ModusResolutionis :=
  match a with
  | .q47_a2 | .q47_a10 | .q47_a12 | .q47_a13 | .q47_a14 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q47_a6 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 3 => some .refutedPremise
      | _, _ => none
  | .q47_a7 =>
      match res, obj with
      | 1, 2 => some .distinguishedSecundumQuid
      | 2, 3 => some .refutedPremise
      | _, _ => none
  | .q48_a1 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | 4, 4 => some .distinguishedSecundumQuid
      | 5, 5 => some .refutedPremise
      | _, _ => none
  | .q49_a2 | .q49_a7 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q49_a6 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .distinguishedSecundumQuid
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | _ =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | _, _ => none

/-- Canonical injective assignment of characteristic office to each of the 8 quasi-integral parts. -/
def canonMunusIntegrale : ParsIntegralisPrudentiae → MunusIntegrale
  | .memoria       => .retentioExperientiaePraeteritorum
  | .intellectus   => .rectaAestimatioPrincipiiSingularis
  | .docilitas     => .promptitudoDiscendiASapientibus
  | .solertia      => .promptaInventioMediiPerSe
  | .ratio         => .bonusUsusDiscursusInConsilio
  | .providentia   => .ordinatioPraesentiumAdFuturumFinem
  | .circumspectio => .attentioCircumstantiarumConvenientium
  | .cautio        => .discretioMaliLatentisEtImpedimentorum

/-! ### Semantically Deepened Typed State Record (`100%` Rich Non-`Prop` Fields) -/

/--
Typed state record for `ST II-II, qq. 47-49` (*De Prudentia*) over carrier `(U : Type)`.
Every field is a rich non-`Prop` typed operator, function, relation, or enum value
(zero bare `: Prop` flags, zero `QualifiedPred α α` conflations, zero unused fields).
-/
structure II_II_Q47_Q49_DePrudentiaState (U : Type) where
  ordoModalis            : OrdoModalis
  ip                     : ImplicitPremisesII_II_Q47_Q49_DePrudentia
  principiaPrimaPractica : PerSeNotumStatus

  -- Complete 25-article negatively-guarded Disputatio graph + typed q47.a6 / q47.a7 / q48.a1 maps
  numObjections   : ArticulusPrudentiae → Nat
  numSedContra    : ArticulusPrudentiae → Nat
  directRespondeo : ArticulusPrudentiae → Nat → Bool
  disputatioEdge  : ArticulusPrudentiae → Nat → Nat → Option ModusResolutionis
  disputatioA6Map : ResponsioA6 → ObiectioA6 × ModusResolutionis
  disputatioA7Map : ResponsioA7 → ObiectioA7 × ModusResolutionis
  disputatioQ48Map : IndexQ48A1 → IndexQ48A1 × ModusResolutionis

  -- q47.a1–a3: Faculty location, practical reason, formal object, and singulars via visCogitativa
  inFacultate                        : QualifiedPred FacultasAnimae RespectusPrudentiae
  estPrudentia                       : U → Prop
  praesupponitRectitudinemAppetitus  : U → Prop
  ratioRectaeRationisAgibilium       : Ratio
  ratioObiecti                       : U → Ratio
  ordinatGenusActus                  : U → GenusActus → Prop
  cognoscitAmbitum                   : U → AmbitusCognitionis → Prop
  utiturSensuInterno                 : U → FacultasAnimae → Prop

  -- q47.a4–a5: Virtue vs. art, right use, and special intellectual virtue
  estVirtusMoralis      : U → Prop
  estArsFactibilium     : U → Prop
  estHabitusOperativus  : U → Prop
  confertRectumUsum     : U → Prop
  estVirtusIntellectualisSpecialis : U → Prop

  -- q47.a6–a7: Synderesis end-appointment vs. prudence means-disposal & mediumRationis
  estSynderesis                  : U → Prop
  praestituitFinemMoralibus      : U → U → Prop
  disponitEaQuaeSuntAdFinem      : U → U → Prop
  constituitMedium               : U → U → MediumVirtutis → Prop
  ordinatAdConformitatemRationis : U → U → Prop
  qualificatioPrudentiae         : QualifiedPred U RespectusPrudentiae

  -- q47.a8–a9: Acts of prudence (praeceptum chief) & right solicitude vs. disordered anxiety
  elicitaActus                 : U → ActusPrudentiae → Prop
  estActusPrincipalis          : ActusPrudentiae → Bool
  includitSollicitudinemRectam : U → Prop
  vigilantiaAdExecutionem      : U → Prop
  estSollicitudo               : QualifiedPred U RespectusPrudentiae
  pertinetAdPrudentiam         : U → Prop

  -- q47.a10–a12: Multitude governance, formal species distinction, rulers & subjects
  finisSpeciei      : SpeciesPrudentiae → FinisPoliticus
  eademSpecie       : SpeciesPrudentiae → SpeciesPrudentiae → Prop
  distinctioSpeciei : DistinctioReEtRatione SpeciesPrudentiae
  estPrinceps       : U → Prop
  estSubditus       : U → Prop
  habetSpeciemPrudentiae : U → SpeciesPrudentiae → Prop

  -- q47.a13–a15: Sinners, grace/infused prudence vs. temporal expedition, and natural acquisition
  estPeccator           : U → Prop
  habetGradumVeritatis  : U → GradusVeritatisPrudentiae → Prop
  habetGratiam          : U → Prop
  habetCaritatem        : U → Prop
  connexaCumCaritate    : U → Prop
  habetPrudentiamInfusam : QualifiedPred U RespectusPrudentiae
  origoPrudentiaeAcquisitae : U → OrigoPrudentiae

  -- q47.a16: Cause-parameterized CausalitasModus oblivion hindrance vs. passion corruption
  habetOblivionem               : U → Prop
  habetPassionemCorruptricem    : U → Prop
  perditurPer                   : CausalitasModus → U → U → Prop
  impediturPer                  : CausalitasModus → U → U → Prop
  corrumpiturPer                : CausalitasModus → U → U → Prop
  conservaturPerRectitudinemAppetitus : U → Prop

  -- q48.a1 & q49.a1–a8: Complete tripartite part inventory & 8 integral parts (providentia principal)
  habetGenusPartis             : U → GenusPartisVirtutis → Prop
  assignatioIntegralis         : ParsIntegralisPrudentiae → Prop
  assignatioSubiectiva         : SpeciesPrudentiae → Prop
  assignatioPotentialis        : ParsPotentialisPrudentiae → Prop
  munusIntegrale               : ParsIntegralisPrudentiae → MunusIntegrale
  estPotentiaAnimaeNuda        : ParsIntegralisPrudentiae → Prop
  qualificatioIntegralis       : QualifiedPred ParsIntegralisPrudentiae RespectusPrudentiae
  estParsIntegralisPrincipalis : ParsIntegralisPrudentiae → Prop
  ordinatPraesentiaAdFutura    : ParsIntegralisPrudentiae → Prop
  estProvidentiaDivina         : U → Prop

/-! ### Modular Doctrinal Clauses & Restrictive `RespondeoBody` -/

/-- Complete, negatively-guarded 25-article *Disputatio* graph soundness plus typed `a6`, `a7`, `q48.a1` maps. -/
def DisputatioSoundness {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) : Prop :=
  (∀ a : ArticulusPrudentiae, M.numObjections a = canonNumObjections a) ∧
  (∀ a : ArticulusPrudentiae, M.numSedContra a = canonNumSedContra a) ∧
  (∀ a : ArticulusPrudentiae, ∀ o : Nat, M.directRespondeo a o = canonDirectRespondeo a o) ∧
  (∀ a : ArticulusPrudentiae, ∀ r o : Nat, M.disputatioEdge a r o = canonDisputatioEdge a r o) ∧
  (∀ r : ResponsioA6, M.disputatioA6Map r = mappatioA6 r) ∧
  (∀ r : ResponsioA7, M.disputatioA7Map r = mappatioA7 r) ∧
  (∀ i : IndexQ48A1, M.disputatioQ48Map i = disputatio_q48_a1 i)

/-- Explicit conjunction of the five isolated Scholastic bridge assumptions (`IP-0471..IP-0475`). -/
def ImplicitPremisesHold {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) : Prop :=
  M.ip.ip_0471_practical_syllogism_singular_bridge ∧
  M.ip.ip_0472_rectified_appetite_and_end_means_division ∧
  M.ip.ip_0473_formal_object_and_polis_end_hierarchy ∧
  M.ip.ip_0474_connexio_virtutum_and_infused_prudence ∧
  M.ip.ip_0475_tripartite_parts_and_contingency_experience

/-- Doctrinal conjunction covering `ST II-II, q. 47, aa. 1-8`. -/
def CoreDoctrinaQ47A1A8 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) : Prop :=
  -- q47.a1
  (M.inFacultate.simpliciter .ratioPractica ∧
   ¬ M.inFacultate.simpliciter .voluntas ∧
   M.inFacultate.secundumQuid .quoadMotumVoluntatis .voluntas ∧
   ¬ M.inFacultate.simpliciter .appetitusSensitivus ∧
   (∃ p, M.estPrudentia p) ∧
   (∀ p, M.estPrudentia p → M.praesupponitRectitudinemAppetitus p)) ∧
  -- q47.a2
  (¬ M.inFacultate.simpliciter .ratioSpeculativa ∧
   M.inFacultate.secundumQuid .quoadPrincipiaUniversalia .ratioSpeculativa ∧
   M.ratioRectaeRationisAgibilium = ratioRectaeRationisAgibiliumCanonical ∧
   (∀ p, M.estPrudentia p →
      M.ratioObiecti p = M.ratioRectaeRationisAgibilium ∧
      M.ordinatGenusActus p .actusHumanus ∧
      ¬ M.ordinatGenusActus p .actusHominis)) ∧
  -- q47.a3
  (∀ p, M.estPrudentia p →
      M.cognoscitAmbitum p .universaliaPractica ∧
      M.cognoscitAmbitum p .singulariaContingentiaAgibilia ∧
      M.utiturSensuInterno p .visCogitativa) ∧
  -- q47.a4 & q47.a5
  ((∃ a, M.estArsFactibilium a) ∧
   (∀ a, M.estArsFactibilium a →
      M.estHabitusOperativus a ∧ ¬ M.confertRectumUsum a ∧ M.ratioObiecti a = ratioFactibilis) ∧
   (∀ p, M.estPrudentia p →
      M.estHabitusOperativus p ∧
      M.confertRectumUsum p ∧
      M.estVirtusIntellectualisSpecialis p ∧
      ¬ M.estArsFactibilium p ∧
      ¬ M.estVirtusMoralis p)) ∧
  -- q47.a6
  ((∃ v, M.estVirtusMoralis v) ∧
   (∃ syn, M.estSynderesis syn) ∧
   M.principiaPrimaPractica.quoadSe ∧
   (∀ p v, M.estPrudentia p → M.estVirtusMoralis v →
      ¬ M.praestituitFinemMoralibus p v ∧
      M.disponitEaQuaeSuntAdFinem p v) ∧
   (∀ syn v, M.estSynderesis syn → M.estVirtusMoralis v →
      M.praestituitFinemMoralibus syn v)) ∧
  -- q47.a7
  (∀ p v, M.estPrudentia p → M.estVirtusMoralis v →
      M.constituitMedium p v .mediumRationis ∧
      ¬ M.constituitMedium p v .mediumRei ∧
      M.ordinatAdConformitatemRationis p v ∧
      M.qualificatioPrudentiae.secundumQuid .quoadImperiumVirtutis p) ∧
  -- q47.a8
  ((∀ p, M.estPrudentia p →
      M.elicitaActus p .consilium ∧
      M.elicitaActus p .iudicium ∧
      M.elicitaActus p .praeceptum) ∧
   M.estActusPrincipalis .praeceptum = true ∧
   M.estActusPrincipalis .consilium = false ∧
   M.estActusPrincipalis .iudicium = false)

/-- Doctrinal conjunction covering `ST II-II, q. 47, aa. 9-16`. -/
def CoreDoctrinaQ47A9A16 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) : Prop :=
  -- q47.a9
  ((∀ p, M.estPrudentia p →
      M.includitSollicitudinemRectam p ∧
      M.vigilantiaAdExecutionem p ∧
      M.estSollicitudo.secundumQuid .quoadSollicitudinemRectam p ∧
      M.pertinetAdPrudentiam p) ∧
   (∃ x, M.estSollicitudo.secundumQuid .quoadSollicitudinemInordinatam x) ∧
   (∀ x, M.estSollicitudo.secundumQuid .quoadSollicitudinemInordinatam x →
      ¬ M.pertinetAdPrudentiam x ∧ ¬ M.estPrudentia x)) ∧
  -- q47.a10 & q47.a11
  ((∀ p, M.estPrudentia p → M.qualificatioPrudentiae.secundumQuid .quoadRegimenMultitudinis p) ∧
   M.finisSpeciei .monastica = .bonumProprium ∧
   M.finisSpeciei .oeconomica = .bonumDomesticum ∧
   M.finisSpeciei .regnativa = .bonumCommuneCivitatis ∧
   M.finisSpeciei .politica = .bonumCommuneCivitatis ∧
   M.finisSpeciei .militaris = .bonumMilitareDefensionis ∧
   ¬ M.eademSpecie .monastica .oeconomica ∧
   ¬ M.eademSpecie .monastica .regnativa ∧
   ¬ M.eademSpecie .oeconomica .regnativa ∧
   M.distinctioSpeciei.idemRe .monastica .regnativa ∧
   M.distinctioSpeciei.differensRatione .monastica .regnativa) ∧
  -- q47.a12
  ((∃ pr, M.estPrinceps pr ∧ M.habetSpeciemPrudentiae pr .regnativa) ∧
   (∃ sb, M.estSubditus sb ∧ M.habetSpeciemPrudentiae sb .politica ∧
      M.qualificatioPrudentiae.secundumQuid .quoadSubditosParticipative sb)) ∧
  -- q47.a13
  ((∃ pec, M.estPeccator pec) ∧
   (∀ pec, M.estPeccator pec →
      ¬ M.habetGradumVeritatis pec .prudentiaVeraPerfecta ∧
      ¬ M.qualificatioPrudentiae.simpliciter pec ∧
      M.qualificatioPrudentiae.secundumQuid .quoadFinemParticularem pec) ∧
   M.ordoModalis.possibile (∃ pec, M.estPeccator pec ∧ M.habetGradumVeritatis pec .prudentiaFalsa) ∧
   M.ordoModalis.possibile (∃ pec, M.estPeccator pec ∧ M.habetGradumVeritatis pec .prudentiaVeraImperfecta)) ∧
  -- q47.a14
  ((∃ g, M.habetGratiam g) ∧
   (∀ x, M.habetGratiam x →
      M.habetCaritatem x ∧
      M.connexaCumCaritate x ∧
      M.habetPrudentiamInfusam.simpliciter x ∧
      M.habetPrudentiamInfusam.secundumQuid .quoadStatumGratiae x) ∧
   M.ordoModalis.possibile (∃ x, M.habetGratiam x ∧
      ¬ M.habetPrudentiamInfusam.secundumQuid .quoadExpeditamNegotiationem x)) ∧
  -- q47.a15
  (M.principiaPrimaPractica.quoadNos ∧
   (∀ p, M.estPrudentia p →
      M.origoPrudentiaeAcquisitae p = .acquisitaPerDoctrinamEtExperientiam ∧
      M.qualificatioPrudentiae.secundumQuid .quoadAptitudinemNaturalem p)) ∧
  -- q47.a16
  ((∃ cObl, M.habetOblivionem cObl) ∧
   (∃ cPas, M.habetPassionemCorruptricem cPas) ∧
   (∀ p, M.estPrudentia p →
      M.conservaturPerRectitudinemAppetitus p ∧
      (∀ c, M.habetOblivionem c →
        ¬ M.perditurPer .perSe p c ∧
        M.ordoModalis.possibile (M.impediturPer .perAccidens p c)) ∧
      (∀ c, M.habetPassionemCorruptricem c →
        M.corrumpiturPer .perSe p c)))

/-- Doctrinal conjunction covering `ST II-II, q. 48, a. 1` and `q. 49, aa. 1-8`. -/
def CoreDoctrinaQ48Q49 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) : Prop :=
  -- q48.a1: Complete 8 integral, 5 subjective, 3 potential parts under ordoModalis.conveniens
  ((∀ p g, M.estPrudentia p → M.habetGenusPartis p g) ∧
   (∀ i : ParsIntegralisPrudentiae, M.assignatioIntegralis i) ∧
   (∀ s : SpeciesPrudentiae, M.assignatioSubiectiva s) ∧
   (∀ q : ParsPotentialisPrudentiae, M.assignatioPotentialis q) ∧
   M.ordoModalis.conveniens
     ((∀ i : ParsIntegralisPrudentiae, M.assignatioIntegralis i) ∧
      (∀ s : SpeciesPrudentiae, M.assignatioSubiectiva s) ∧
      (∀ q : ParsPotentialisPrudentiae, M.assignatioPotentialis q)) ∧
   ¬ M.ordoModalis.necessariumAbsolute
     ((∀ i : ParsIntegralisPrudentiae, M.assignatioIntegralis i) ∧
      (∀ s : SpeciesPrudentiae, M.assignatioSubiectiva s) ∧
      (∀ q : ParsPotentialisPrudentiae, M.assignatioPotentialis q))) ∧
  -- q49.a1–a8: Offices and qualifications of the 8 integral parts, with providentia principal
  ((∀ i : ParsIntegralisPrudentiae, M.munusIntegrale i = canonMunusIntegrale i) ∧
   ¬ M.estPotentiaAnimaeNuda .intellectus ∧
   ¬ M.estPotentiaAnimaeNuda .ratio ∧
   M.qualificatioIntegralis.secundumQuid .quoadIntellectumFinium .intellectus ∧
   M.qualificatioIntegralis.secundumQuid .quoadCircumstantias .circumspectio ∧
   M.ordoModalis.conveniens (M.munusIntegrale .circumspectio = .attentioCircumstantiarumConvenientium) ∧
   M.estParsIntegralisPrincipalis .providentia ∧
   (∀ i : ParsIntegralisPrudentiae, i ≠ .providentia → ¬ M.estParsIntegralisPrincipalis i) ∧
   M.ordinatPraesentiaAdFutura .providentia ∧
   (∀ p, M.estPrudentia p →
      ¬ M.estProvidentiaDivina p ∧
      M.qualificatioPrudentiae.secundumQuid .quoadProvidentiamContingens p))

/-- Restrictive adjudicated *respondeo* body for `ST II-II, qq. 47-49` (*De Prudentia*). -/
def RespondeoBody {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) : Prop :=
  CoreDoctrinaQ47A1A8 M ∧
  CoreDoctrinaQ47A9A16 M ∧
  CoreDoctrinaQ48Q49 M ∧
  DisputatioSoundness M ∧
  ImplicitPremisesHold M

/-! ### Adjudicated Article Theorems (`25 / 25`, `S3_ACTION_LAW_VIRTUE`) -/

/--
@provenance st_id="II-II.q47.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Prudentia", "RatioPractica", "Voluntas", "AppetitusSensitivus", "Simpliciter", "SecundumQuid"]
@english_summary "Prudence resides simpliciter in practical reason, neither simpliciter in the will (though secundumQuid quoadMotumVoluntatis) nor in sensitive appetite, and every prudence instance presupposes rectitude of appetite."
-/
theorem thm_II_II_q47_a1 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    M.inFacultate.simpliciter .ratioPractica ∧
    ¬ M.inFacultate.simpliciter .voluntas ∧
    M.inFacultate.secundumQuid .quoadMotumVoluntatis .voluntas ∧
    ¬ M.inFacultate.simpliciter .appetitusSensitivus ∧
    (∀ p, M.estPrudentia p → M.praesupponitRectitudinemAppetitus p) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    M.numObjections .q47_a1 = 3 ∧
    M.numSedContra .q47_a1 = 1 ∧
    M.disputatioEdge .q47_a1 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q47_a1 1 2 = none := by
  rcases hB with ⟨h1, _, _, hD, hIP⟩
  have hBr := bridge_ip_0471_syllogismus_practicus M.ip hIP.1
  rcases h1.1 with ⟨hRat, hNVol, hSecVol, hNApp, _, hRect⟩
  have hDist := distinguo_simpliciter_secundumQuid M.inFacultate .voluntas .quoadMotumVoluntatis hNVol hSecVol
  exact ⟨hRat, hDist.1, hDist.2, hNApp, hRect, hBr.1,
    hD.1 .q47_a1, hD.2.1 .q47_a1, hD.2.2.2.1 .q47_a1 1 1, hD.2.2.2.1 .q47_a1 1 2⟩

/--
@provenance st_id="II-II.q47.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["RatioPractica", "RatioSpeculativa", "Agibilia", "ActusHumanus", "Simpliciter", "SecundumQuid"]
@english_summary "Prudence belongs simpliciter to practical reason with formal object ratioRectaeRationisAgibilium ordering actusHumanus, and relates to speculative reason only secundumQuid quoadPrincipiaUniversalia (RES_1 -> OBJ_1 distinguished secundum quid)."
-/
theorem thm_II_II_q47_a2 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    M.inFacultate.simpliciter .ratioPractica ∧
    ¬ M.inFacultate.simpliciter .ratioSpeculativa ∧
    M.inFacultate.secundumQuid .quoadPrincipiaUniversalia .ratioSpeculativa ∧
    (∀ p, M.estPrudentia p →
      M.ratioObiecti p = M.ratioRectaeRationisAgibilium ∧
      M.ordinatGenusActus p .actusHumanus ∧
      ¬ M.ordinatGenusActus p .actusHominis) ∧
    GenusActus.actusHumanus ≠ GenusActus.actusHominis ∧
    M.disputatioEdge .q47_a2 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q47_a2 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q47_a2 1 3 = none := by
  rcases hB with ⟨h1, _, _, hD, hIP⟩
  have hBr := bridge_ip_0471_syllogismus_practicus M.ip hIP.1
  rcases h1.2.1 with ⟨hNSpec, hSecSpec, _, hPrud⟩
  have hDist := distinguo_simpliciter_secundumQuid M.inFacultate .ratioSpeculativa .quoadPrincipiaUniversalia hNSpec hSecSpec
  exact ⟨h1.1.1, hDist.1, hDist.2, hPrud, hBr.1,
    hD.2.2.2.1 .q47_a2 1 1, hD.2.2.2.1 .q47_a2 2 2, hD.2.2.2.1 .q47_a2 1 3⟩

/--
@provenance st_id="II-II.q47.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Singularia", "Universalia", "Contingentia", "VisCogitativa", "ActusHumanus"]
@english_summary "Prudence knows both universal practical principles and contingent singulars, applying universals to singulars via the interior cogitative sense (visCogitativa)."
-/
theorem thm_II_II_q47_a3 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    (∀ p, M.estPrudentia p →
      M.cognoscitAmbitum p .universaliaPractica ∧
      M.cognoscitAmbitum p .singulariaContingentiaAgibilia ∧
      M.utiturSensuInterno p .visCogitativa) ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    M.disputatioEdge .q47_a3 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q47_a3 2 1 = none := by
  rcases hB with ⟨h1, _, _, hD, hIP⟩
  have hBr := bridge_ip_0471_syllogismus_practicus M.ip hIP.1
  exact ⟨h1.2.2.1, hBr.2, hD.2.2.2.1 .q47_a3 1 1, hD.2.2.2.1 .q47_a3 2 1⟩

/--
@provenance st_id="II-II.q47.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Virtus", "Habitus", "Ars", "UsusRectus", "RectitudoAppetitus"]
@english_summary "Prudence is truly a virtue because it is an operative habit guaranteeing right use through rectified appetite, unlike art (factibilia) which does not confer right use."
-/
theorem thm_II_II_q47_a4 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    (∀ p, M.estPrudentia p →
      M.estHabitusOperativus p ∧ M.confertRectumUsum p ∧ M.praesupponitRectitudinemAppetitus p) ∧
    (∃ a, M.estArsFactibilium a ∧ M.estHabitusOperativus a ∧ ¬ M.confertRectumUsum a) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.disputatioEdge .q47_a4 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q47_a4 1 2 = none := by
  rcases hB with ⟨h1, _, _, hD, hIP⟩
  have hBr := bridge_ip_0472_appetitus_et_medium_rationis M.ip hIP.2.1
  rcases h1.2.2.2.1 with ⟨⟨a, ha⟩, hArs, hPrud⟩
  refine ⟨?_, ⟨a, ha, (hArs a ha).1, (hArs a ha).2.1⟩, hBr.2,
    hD.2.2.2.1 .q47_a4 1 1, hD.2.2.2.1 .q47_a4 1 2⟩
  intro p hp
  exact ⟨(hPrud p hp).1, (hPrud p hp).2.1, h1.1.2.2.2.2.2 p hp⟩

/--
@provenance st_id="II-II.q47.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["VirtusSpecialis", "Ratio", "Agibilia", "Factibilia", "Speculabilia"]
@english_summary "Prudence is a special intellectual virtue distinguished by its formal object (recta ratio agibilium) from speculative science, art (factibilia), and appetitive moral virtues."
-/
theorem thm_II_II_q47_a5 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    (∀ p, M.estPrudentia p →
      M.estVirtusIntellectualisSpecialis p ∧
      ¬ M.estArsFactibilium p ∧
      ¬ M.estVirtusMoralis p ∧
      M.ratioObiecti p ≠ ratioSpeculabilis ∧
      M.ratioObiecti p ≠ ratioFactibilis) ∧
    (∀ (l : Lex Ratio), estLexVera l → l.adBonumCommune) ∧
    M.disputatioEdge .q47_a5 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q47_a5 3 1 = none := by
  rcases hB with ⟨h1, _, _, hD, hIP⟩
  have hBr := bridge_ip_0473_hierarchia_finium_politicorum M.ip hIP.2.2.1
  rcases h1.2.1 with ⟨_, _, hCanon, hRat⟩
  have hPrud := h1.2.2.2.1.2.2
  refine ⟨?_, hBr.1, hD.2.2.2.1 .q47_a5 3 3, hD.2.2.2.1 .q47_a5 3 1⟩
  intro p hp
  have hRO : M.ratioObiecti p = ratioRectaeRationisAgibiliumCanonical :=
    (hRat p hp).1.trans hCanon
  refine ⟨(hPrud p hp).2.2.1, (hPrud p hp).2.2.2.1, (hPrud p hp).2.2.2.2, ?_, ?_⟩ <;>
    rw [hRO] <;> decide

/--
@provenance st_id="II-II.q47.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Finis", "VirtusMoralis", "Synderesis", "PerSeNotum", "EaQuaeSuntAdFinem"]
@english_summary "Synderesis (holding first practical principles quoadSe), not prudence, appoints the end to moral virtues; prudence disposes the means (disponitEaQuaeSuntAdFinem). Non-bijective finite typed Disputatio: 3 OBJ, 1 SC, 2 RES, DirectResp: OBJ_2 with explicit obj2 reply non-existence."
-/
theorem thm_II_II_q47_a6 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    M.principiaPrimaPractica.quoadSe ∧
    (∀ p v, M.estPrudentia p → M.estVirtusMoralis v →
      ¬ M.praestituitFinemMoralibus p v ∧ M.disponitEaQuaeSuntAdFinem p v) ∧
    (∀ syn v, M.estSynderesis syn → M.estVirtusMoralis v →
      M.praestituitFinemMoralibus syn v) ∧
    articulusA6Id = ⟨"II-II.q47.a6"⟩ ∧
    (∀ r : ResponsioA6, (M.disputatioA6Map r).1 ≠ .obj2) ∧
    M.directRespondeo .q47_a6 2 = true ∧
    M.disputatioEdge .q47_a6 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q47_a6 2 3 = some .refutedPremise ∧
    (∀ r : Nat, M.disputatioEdge .q47_a6 r 2 = none) := by
  rcases hB with ⟨h1, _, _, hD, _⟩
  rcases h1.2.2.2.2.1 with ⟨_, _, hQS, hPrud, hSyn⟩
  refine ⟨hQS, hPrud, hSyn, rfl, ?_, hD.2.2.1 .q47_a6 2,
    hD.2.2.2.1 .q47_a6 1 1, hD.2.2.2.1 .q47_a6 2 3, ?_⟩
  · intro r
    rw [hD.2.2.2.2.1 r]
    exact mappatioA6_obj2_unmapped_and_unique.2.1 r
  · intro r
    rw [hD.2.2.2.1 .q47_a6 r 2]
    cases r with
    | zero => rfl
    | succ n =>
      cases n with
      | zero => rfl
      | succ n2 =>
        cases n2 <;> rfl

/--
@provenance st_id="II-II.q47.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["MediumRationis", "MediumRei", "VirtusMoralis", "RatioRecta", "SecundumQuid"]
@english_summary "Prudence determines the rational mean (constituitMedium p v .mediumRationis) and orders moral virtue to conformity with right reason (ordinatAdConformitatemRationis p v), qualified secundumQuid quoadImperiumVirtutis. Non-bijective Disputatio: DirectResp OBJ_1 with obj1 reply non-existence."
-/
theorem thm_II_II_q47_a7 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    (∀ p v, M.estPrudentia p → M.estVirtusMoralis v →
      M.constituitMedium p v .mediumRationis ∧
      ¬ M.constituitMedium p v .mediumRei ∧
      M.ordinatAdConformitatemRationis p v ∧
      M.qualificatioPrudentiae.secundumQuid .quoadImperiumVirtutis p) ∧
    MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei ∧
    articulusA7Id = ⟨"II-II.q47.a7"⟩ ∧
    (∀ r : ResponsioA7, (M.disputatioA7Map r).1 ≠ .obj1) ∧
    M.disputatioA7Map .res1 = (.obj2, .distinguishedSecundumQuid) ∧
    M.directRespondeo .q47_a7 1 = true ∧
    (∀ r : Nat, M.disputatioEdge .q47_a7 r 1 = none) := by
  rcases hB with ⟨h1, _, _, hD, hIP⟩
  have hBr := bridge_ip_0472_appetitus_et_medium_rationis M.ip hIP.2.1
  refine ⟨h1.2.2.2.2.2.1, hBr.1, rfl, ?_, hD.2.2.2.2.2.1 .res1, hD.2.2.1 .q47_a7 1, ?_⟩
  · intro r
    rw [hD.2.2.2.2.2.1 r]
    exact mappatioA7_obj1_unmapped_and_unique.2.1 r
  · intro r
    rw [hD.2.2.2.1 .q47_a7 r 1]
    cases r with
    | zero => rfl
    | succ n =>
      cases n with
      | zero => rfl
      | succ n2 =>
        cases n2 <;> rfl

/--
@provenance st_id="II-II.q47.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Praeceptum", "Consilium", "Iudicium", "ApplicatioAdOpus"]
@english_summary "Among counsel, judgment, and command, command (praeceptum) applying counselled judgment to action is the principal act of prudence."
-/
theorem thm_II_II_q47_a8 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    (∀ p, M.estPrudentia p →
      M.elicitaActus p .consilium ∧ M.elicitaActus p .iudicium ∧ M.elicitaActus p .praeceptum) ∧
    M.estActusPrincipalis .praeceptum = true ∧
    M.estActusPrincipalis .consilium = false ∧
    M.estActusPrincipalis .iudicium = false ∧
    M.disputatioEdge .q47_a8 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q47_a8 1 2 = none := by
  rcases hB with ⟨h1, _, _, hD, _⟩
  rcases h1.2.2.2.2.2.2 with ⟨hEl, hP, hC, hI⟩
  exact ⟨hEl, hP, hC, hI, hD.2.2.2.1 .q47_a8 1 1, hD.2.2.2.1 .q47_a8 1 2⟩

/--
@provenance st_id="II-II.q47.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Sollicitudo", "Vigilantia", "Praeceptum", "Simpliciter", "SecundumQuid"]
@english_summary "Every prudence instance includes right solicitude and vigilance toward execution (vigilantiaAdExecutionem), while disordered anxiety (quoadSollicitudinemInordinatam) is negatively excluded from prudence."
-/
theorem thm_II_II_q47_a9 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    (∀ p, M.estPrudentia p →
      M.includitSollicitudinemRectam p ∧
      M.vigilantiaAdExecutionem p ∧
      M.estSollicitudo.secundumQuid .quoadSollicitudinemRectam p ∧
      M.pertinetAdPrudentiam p) ∧
    (∃ x, M.estSollicitudo.secundumQuid .quoadSollicitudinemInordinatam x ∧
      ¬ M.pertinetAdPrudentiam x ∧ ¬ M.estPrudentia x) ∧
    M.disputatioEdge .q47_a9 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q47_a9 2 3 = none := by
  rcases hB with ⟨_, h2, _, hD, _⟩
  rcases h2.1 with ⟨hPrud, ⟨x, hInord⟩, hExcl⟩
  exact ⟨hPrud, ⟨x, hInord, (hExcl x hInord).1, (hExcl x hInord).2⟩,
    hD.2.2.2.1 .q47_a9 1 1, hD.2.2.2.1 .q47_a9 2 3⟩

/--
@provenance st_id="II-II.q47.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["RegimenMultitudinis", "BonumCommune", "BonumProprium", "SecundumQuid"]
@english_summary "Prudence extends beyond private good to governance of a multitude ordered to the civic common good (RES_1 -> OBJ_1 distinguished secundum quid)."
-/
theorem thm_II_II_q47_a10 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    (∀ p, M.estPrudentia p → M.qualificatioPrudentiae.secundumQuid .quoadRegimenMultitudinis p) ∧
    M.finisSpeciei .regnativa = .bonumCommuneCivitatis ∧
    (∀ (l : Lex Ratio), estLexVera l → l.adBonumCommune) ∧
    M.disputatioEdge .q47_a10 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q47_a10 1 2 = none := by
  rcases hB with ⟨_, h2, _, hD, hIP⟩
  have hBr := bridge_ip_0473_hierarchia_finium_politicorum M.ip hIP.2.2.1
  rcases h2.2.1 with ⟨hMult, _, _, hReg, _⟩
  exact ⟨hMult, hReg, hBr.1, hD.2.2.2.1 .q47_a10 1 1, hD.2.2.2.1 .q47_a10 1 2⟩

/--
@provenance st_id="II-II.q47.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumProprium", "BonumDomesticum", "BonumCommune", "SpeciesPrudentiae", "DifferensRatione"]
@english_summary "Monastic, domestic (oeconomica), and regnative prudence are specifically distinct because their formal ends (private, domestic, and civic common good) are formally distinct."
-/
theorem thm_II_II_q47_a11 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    M.finisSpeciei .monastica ≠ M.finisSpeciei .oeconomica ∧
    M.finisSpeciei .monastica ≠ M.finisSpeciei .regnativa ∧
    M.finisSpeciei .oeconomica ≠ M.finisSpeciei .regnativa ∧
    ¬ M.eademSpecie .monastica .oeconomica ∧
    ¬ M.eademSpecie .monastica .regnativa ∧
    ¬ M.eademSpecie .oeconomica .regnativa ∧
    (M.distinctioSpeciei.idemRe .monastica .regnativa ∧
     M.distinctioSpeciei.differensRatione .monastica .regnativa) ∧
    M.disputatioEdge .q47_a11 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q47_a11 2 1 = none := by
  rcases hB with ⟨_, h2, _, hD, hIP⟩
  have hBr := bridge_ip_0473_hierarchia_finium_politicorum M.ip hIP.2.2.1
  rcases h2.2.1 with ⟨_, hFM, hFO, hFR, _, _, hNMO, hNMR, hNOR, hId, hDiff⟩
  have hDist := hBr.2 M.distinctioSpeciei .monastica .regnativa hId hDiff
  refine ⟨?_, ?_, ?_, hNMO, hNMR, hNOR, hDist,
    hD.2.2.2.1 .q47_a11 1 1, hD.2.2.2.1 .q47_a11 2 1⟩
  · rw [hFM, hFO]; decide
  · rw [hFM, hFR]; decide
  · rw [hFO, hFR]; decide

/--
@provenance st_id="II-II.q47.a12" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PrudentiaRegnativa", "PrudentiaPolitica", "Principes", "Subditi", "SecundumQuid"]
@english_summary "Prudence resides in rulers as regnative prudence and in subjects participatively secundum quid as political prudence (RES_1 -> OBJ_1 distinguished secundum quid)."
-/
theorem thm_II_II_q47_a12 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    (∃ pr, M.estPrinceps pr ∧ M.habetSpeciemPrudentiae pr .regnativa) ∧
    (∃ sb, M.estSubditus sb ∧ M.habetSpeciemPrudentiae sb .politica ∧
      M.qualificatioPrudentiae.secundumQuid .quoadSubditosParticipative sb) ∧
    SpeciesPrudentiae.regnativa ≠ SpeciesPrudentiae.politica ∧
    M.disputatioEdge .q47_a12 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q47_a12 1 3 = none := by
  rcases hB with ⟨_, h2, _, hD, _⟩
  rcases h2.2.2.1 with ⟨hPr, hSb⟩
  exact ⟨hPr, hSb, by decide, hD.2.2.2.1 .q47_a12 1 1, hD.2.2.2.1 .q47_a12 1 3⟩

/--
@provenance st_id="II-II.q47.a13" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PrudentiaFalsa", "PrudentiaVeraImperfecta", "PrudentiaVeraPerfecta", "Simpliciter", "SecundumQuid"]
@english_summary "Sinners lack true and perfect prudence simpliciter, though they can possess false prudence or imperfect prudence secundum quid in a particular domain (RES_1 -> OBJ_1 distinguished secundum quid)."
-/
theorem thm_II_II_q47_a13 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    (∃ pec, M.estPeccator pec ∧
      ¬ M.habetGradumVeritatis pec .prudentiaVeraPerfecta ∧
      ¬ M.qualificatioPrudentiae.simpliciter pec ∧
      M.qualificatioPrudentiae.secundumQuid .quoadFinemParticularem pec) ∧
    M.ordoModalis.possibile (∃ pec, M.estPeccator pec ∧ M.habetGradumVeritatis pec .prudentiaFalsa) ∧
    M.ordoModalis.possibile (∃ pec, M.estPeccator pec ∧ M.habetGradumVeritatis pec .prudentiaVeraImperfecta) ∧
    M.disputatioEdge .q47_a13 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q47_a13 2 3 = none := by
  rcases hB with ⟨_, h2, _, hD, hIP⟩
  have hBr := bridge_ip_0474_connexio_caritatis_et_prudentia_infusa M.ip hIP.2.2.2.1
  rcases h2.2.2.2.1 with ⟨⟨pec, hPec⟩, hUniv, hPossF, hPossI⟩
  rcases hUniv pec hPec with ⟨hNoPerf, hNSimp, hSec⟩
  have hDist := hBr.2 M.qualificatioPrudentiae pec .quoadFinemParticularem hNSimp hSec
  exact ⟨⟨pec, hPec, hNoPerf, hDist.1, hDist.2⟩, hPossF, hPossI,
    hD.2.2.2.1 .q47_a13 1 1, hD.2.2.2.1 .q47_a13 2 3⟩

/--
@provenance st_id="II-II.q47.a14" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratia", "Caritas", "ConnexioVirtutum", "PrudentiaInfusa", "Simpliciter", "SecundumQuid"]
@english_summary "All who possess sanctifying grace have charity and infused prudence simpliciter (connected with charity), while it is modally possible for the righteous to lack acquired quickness in worldly business (quoadExpeditamNegotiationem)."
-/
theorem thm_II_II_q47_a14 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    (∀ x, M.habetGratiam x →
      M.habetCaritatem x ∧
      M.connexaCumCaritate x ∧
      M.habetPrudentiamInfusam.simpliciter x ∧
      M.habetPrudentiamInfusam.secundumQuid .quoadStatumGratiae x) ∧
    M.ordoModalis.possibile (∃ x, M.habetGratiam x ∧
      ¬ M.habetPrudentiamInfusam.secundumQuid .quoadExpeditamNegotiationem x) ∧
    StatusViae.inVia ≠ StatusViae.comprehensorBeatus ∧
    M.disputatioEdge .q47_a14 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q47_a14 1 2 = none := by
  rcases hB with ⟨_, h2, _, hD, hIP⟩
  have hBr := bridge_ip_0474_connexio_caritatis_et_prudentia_infusa M.ip hIP.2.2.2.1
  rcases h2.2.2.2.2.1 with ⟨_, hUniv, hPossLack⟩
  exact ⟨hUniv, hPossLack, hBr.1, hD.2.2.2.1 .q47_a14 1 1, hD.2.2.2.1 .q47_a14 1 2⟩

/--
@provenance st_id="II-II.q47.a15" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Experientia", "Doctrina", "PerSeNotum", "Simpliciter", "SecundumQuid"]
@english_summary "Complete acquired prudence is not innate by nature simpliciter, but arises through teaching and experience from first self-evident practical principles (quoadSe and quoadNos) and natural aptitude secundum quid."
-/
theorem thm_II_II_q47_a15 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    M.principiaPrimaPractica.quoadSe ∧
    M.principiaPrimaPractica.quoadNos ∧
    (∀ p, M.estPrudentia p →
      M.origoPrudentiaeAcquisitae p = .acquisitaPerDoctrinamEtExperientiam ∧
      M.origoPrudentiaeAcquisitae p ≠ .habitusCompletusANatura ∧
      M.qualificatioPrudentiae.secundumQuid .quoadAptitudinemNaturalem p) ∧
    M.disputatioEdge .q47_a15 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q47_a15 3 1 = none := by
  rcases hB with ⟨h1, h2, _, hD, _⟩
  have hQS := h1.2.2.2.2.1.2.2.1
  rcases h2.2.2.2.2.2.1 with ⟨hQN, hOrig⟩
  refine ⟨hQS, hQN, ?_, hD.2.2.2.1 .q47_a15 1 1, hD.2.2.2.1 .q47_a15 3 1⟩
  intro p hp
  rcases hOrig p hp with ⟨hEq, hSec⟩
  refine ⟨hEq, ?_, hSec⟩
  rw [hEq]; decide

/--
@provenance st_id="II-II.q47.a16" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Oblivio", "Passio", "PerSe", "PerAccidens", "RectitudoAppetitus"]
@english_summary "Prudence is preserved by rectitude of appetite: for any cause with forgetfulness (habetOblivionem), prudence is not lost per se though it can be impeded per accidens, whereas a corrupting passion (habetPassionemCorruptricem) corrupts prudence per se."
-/
theorem thm_II_II_q47_a16 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    (∀ p, M.estPrudentia p →
      M.conservaturPerRectitudinemAppetitus p ∧
      (∀ c, M.habetOblivionem c →
        ¬ M.perditurPer .perSe p c ∧
        M.ordoModalis.possibile (M.impediturPer .perAccidens p c)) ∧
      (∀ c, M.habetPassionemCorruptricem c →
        M.corrumpiturPer .perSe p c)) ∧
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens ∧
    M.disputatioEdge .q47_a16 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q47_a16 2 3 = none := by
  rcases hB with ⟨_, h2, _, hD, hIP⟩
  have hBr := bridge_ip_0472_appetitus_et_medium_rationis M.ip hIP.2.1
  rcases h2.2.2.2.2.2.2 with ⟨_, _, hLoss⟩
  exact ⟨hLoss, hBr.2, hD.2.2.2.1 .q47_a16 1 1, hD.2.2.2.1 .q47_a16 2 3⟩

/--
@provenance st_id="II-II.q48.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PartesIntegrales", "PartesSubiectivae", "PartesPotentiales", "Eubulia", "Synesis", "Gnome", "Conveniens", "NecessariumAbsolute"]
@english_summary "Complete enumeration of all 8 integral parts, 5 subjective species, and 3 potential parts (eubulia, synesis, gnome) under ordoModalis.conveniens (distinct from necessariumAbsolute), paired with the 5-OBJ / 0-SC / 5-RES Disputatio (RES_4 -> OBJ_4 distinguished secundum quid)."
-/
theorem thm_II_II_q48_a1 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    (M.assignatioIntegralis .memoria ∧ M.assignatioIntegralis .intellectus ∧
     M.assignatioIntegralis .docilitas ∧ M.assignatioIntegralis .solertia ∧
     M.assignatioIntegralis .ratio ∧ M.assignatioIntegralis .providentia ∧
     M.assignatioIntegralis .circumspectio ∧ M.assignatioIntegralis .cautio) ∧
    (M.assignatioSubiectiva .monastica ∧ M.assignatioSubiectiva .oeconomica ∧
     M.assignatioSubiectiva .regnativa ∧ M.assignatioSubiectiva .politica ∧
     M.assignatioSubiectiva .militaris) ∧
    (M.assignatioPotentialis .eubulia ∧ M.assignatioPotentialis .synesis ∧
     M.assignatioPotentialis .gnome) ∧
    M.ordoModalis.conveniens
      ((∀ i, M.assignatioIntegralis i) ∧ (∀ s, M.assignatioSubiectiva s) ∧ (∀ q, M.assignatioPotentialis q)) ∧
    M.ordoModalis.possibile
      ((∀ i, M.assignatioIntegralis i) ∧ (∀ s, M.assignatioSubiectiva s) ∧ (∀ q, M.assignatioPotentialis q)) ∧
    ¬ M.ordoModalis.necessariumAbsolute
      ((∀ i, M.assignatioIntegralis i) ∧ (∀ s, M.assignatioSubiectiva s) ∧ (∀ q, M.assignatioPotentialis q)) ∧
    M.numObjections .q48_a1 = 5 ∧
    M.numSedContra .q48_a1 = 0 ∧
    M.disputatioQ48Map .idx4 = (.idx4, .distinguishedSecundumQuid) ∧
    M.disputatioEdge .q48_a1 4 4 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q48_a1 6 6 = none := by
  rcases hB with ⟨_, _, h3, hD, hIP⟩
  have hBr := bridge_ip_0475_partes_convenientia_et_experientia M.ip hIP.2.2.2.2
  rcases h3.1 with ⟨_, hInt, hSub, hPot, hConv, hNNec⟩
  exact ⟨⟨hInt .memoria, hInt .intellectus, hInt .docilitas, hInt .solertia,
      hInt .ratio, hInt .providentia, hInt .circumspectio, hInt .cautio⟩,
    ⟨hSub .monastica, hSub .oeconomica, hSub .regnativa, hSub .politica, hSub .militaris⟩,
    ⟨hPot .eubulia, hPot .synesis, hPot .gnome⟩,
    hConv, hBr.1 M.ordoModalis _ hConv, hNNec,
    hD.1 .q48_a1, hD.2.1 .q48_a1, hD.2.2.2.2.2.2 .idx4,
    hD.2.2.2.1 .q48_a1 4 4, hD.2.2.2.1 .q48_a1 6 6⟩

/--
@provenance st_id="II-II.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Memoria", "ParsIntegralis", "Contingentia", "Experientia"]
@english_summary "Memory is an integral part of prudence retaining past experience to guide contingent practical matters."
-/
theorem thm_II_II_q49_a1 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    M.assignatioIntegralis .memoria ∧
    M.munusIntegrale .memoria = .retentioExperientiaePraeteritorum ∧
    M.disputatioEdge .q49_a1 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q49_a1 1 2 = none := by
  rcases hB with ⟨_, _, h3, hD, _⟩
  exact ⟨h3.1.2.1 .memoria, h3.2.1 .memoria, hD.2.2.2.1 .q49_a1 1 1, hD.2.2.2.1 .q49_a1 1 2⟩

/--
@provenance st_id="II-II.q49.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intellectus", "Intelligentia", "RectaAestimatio", "PerSeNotum", "SecundumQuid"]
@english_summary "Understanding (intellectus), not as a bare soul faculty, but as right estimate of a singular practical principle, is an integral part of prudence (RES_1 and RES_3 distinguished secundum quid)."
-/
theorem thm_II_II_q49_a2 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    M.assignatioIntegralis .intellectus ∧
    ¬ M.estPotentiaAnimaeNuda .intellectus ∧
    M.munusIntegrale .intellectus = .rectaAestimatioPrincipiiSingularis ∧
    M.qualificatioIntegralis.secundumQuid .quoadIntellectumFinium .intellectus ∧
    M.disputatioEdge .q49_a2 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q49_a2 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q49_a2 1 3 = none := by
  rcases hB with ⟨_, _, h3, hD, _⟩
  exact ⟨h3.1.2.1 .intellectus, h3.2.2.1, h3.2.1 .intellectus, h3.2.2.2.2.1,
    hD.2.2.2.1 .q49_a2 1 1, hD.2.2.2.1 .q49_a2 3 3, hD.2.2.2.1 .q49_a2 1 3⟩

/--
@provenance st_id="II-II.q49.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Docilitas", "ParsIntegralis", "Singularia", "Experientia", "Disciplina"]
@english_summary "Docility is an integral part of prudence disposing the agent to learn readily from the wise and experienced across diverse contingent singulars."
-/
theorem thm_II_II_q49_a3 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    M.assignatioIntegralis .docilitas ∧
    M.munusIntegrale .docilitas = .promptitudoDiscendiASapientibus ∧
    M.disputatioEdge .q49_a3 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q49_a3 2 3 = none := by
  rcases hB with ⟨_, _, h3, hD, _⟩
  exact ⟨h3.1.2.1 .docilitas, h3.2.1 .docilitas, hD.2.2.2.1 .q49_a3 1 1, hD.2.2.2.1 .q49_a3 2 3⟩

/--
@provenance st_id="II-II.q49.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Solertia", "Eustochia", "ParsIntegralis", "Contingentia"]
@english_summary "Shrewdness (solertia, complementary to docility) is an integral part of prudence enabling prompt discovery of means in sudden contingencies."
-/
theorem thm_II_II_q49_a4 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    M.assignatioIntegralis .solertia ∧
    M.munusIntegrale .solertia = .promptaInventioMediiPerSe ∧
    M.munusIntegrale .solertia ≠ M.munusIntegrale .docilitas ∧
    M.disputatioEdge .q49_a4 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q49_a4 1 2 = none := by
  rcases hB with ⟨_, _, h3, hD, _⟩
  have hS := h3.2.1 .solertia
  have hDoc := h3.2.1 .docilitas
  refine ⟨h3.1.2.1 .solertia, hS, ?_, hD.2.2.2.1 .q49_a4 1 1, hD.2.2.2.1 .q49_a4 1 2⟩
  rw [hS, hDoc]; decide

/--
@provenance st_id="II-II.q49.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Consilium", "ParsIntegralis", "DiscursusRationis"]
@english_summary "Reason (not as a bare soul power, but as good discursive use of reason in counsel) is an integral part of prudence."
-/
theorem thm_II_II_q49_a5 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    M.assignatioIntegralis .ratio ∧
    ¬ M.estPotentiaAnimaeNuda .ratio ∧
    M.munusIntegrale .ratio = .bonusUsusDiscursusInConsilio ∧
    M.disputatioEdge .q49_a5 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q49_a5 3 2 = none := by
  rcases hB with ⟨_, _, h3, hD, _⟩
  exact ⟨h3.1.2.1 .ratio, h3.2.2.2.1, h3.2.1 .ratio,
    hD.2.2.2.1 .q49_a5 1 1, hD.2.2.2.1 .q49_a5 3 2⟩

/--
@provenance st_id="II-II.q49.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Providentia", "ParsIntegralis", "FuturumContingens", "SecundumQuid"]
@english_summary "Foresight (providentia) is the unique principal integral part of prudence ordering present actions to a future end, distinct from divine providence (¬ estProvidentiaDivina) and qualified secundumQuid quoadProvidentiamContingens (RES_2 -> OBJ_2)."
-/
theorem thm_II_II_q49_a6 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    M.assignatioIntegralis .providentia ∧
    M.estParsIntegralisPrincipalis .providentia ∧
    (∀ i : ParsIntegralisPrudentiae, i ≠ .providentia → ¬ M.estParsIntegralisPrincipalis i) ∧
    M.ordinatPraesentiaAdFutura .providentia ∧
    (∀ p, M.estPrudentia p →
      ¬ M.estProvidentiaDivina p ∧
      M.qualificatioPrudentiae.secundumQuid .quoadProvidentiamContingens p) ∧
    M.disputatioEdge .q49_a6 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q49_a6 2 1 = none := by
  rcases hB with ⟨_, _, h3, hD, _⟩
  rcases h3.2.2.2.2.2.2.2 with ⟨hPrinc, hUniq, hOrd, hDiv⟩
  exact ⟨h3.1.2.1 .providentia, hPrinc, hUniq, hOrd, hDiv,
    hD.2.2.2.1 .q49_a6 2 2, hD.2.2.2.1 .q49_a6 2 1⟩

/--
@provenance st_id="II-II.q49.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Circumspectio", "Circumstantiae", "SecundumSe", "Conveniens", "SecundumQuid"]
@english_summary "Circumspection is an integral part of prudence ensuring that means good secundum se are also fitting (conveniens) to the end across concrete circumstances (RES_1 and RES_3 distinguished secundum quid)."
-/
theorem thm_II_II_q49_a7 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    M.assignatioIntegralis .circumspectio ∧
    M.munusIntegrale .circumspectio = .attentioCircumstantiarumConvenientium ∧
    M.qualificatioIntegralis.secundumQuid .quoadCircumstantias .circumspectio ∧
    M.ordoModalis.conveniens (M.munusIntegrale .circumspectio = .attentioCircumstantiarumConvenientium) ∧
    M.ordoModalis.possibile (M.munusIntegrale .circumspectio = .attentioCircumstantiarumConvenientium) ∧
    M.disputatioEdge .q49_a7 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q49_a7 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q49_a7 1 2 = none := by
  rcases hB with ⟨_, _, h3, hD, hIP⟩
  have hBr := bridge_ip_0475_partes_convenientia_et_experientia M.ip hIP.2.2.2.2
  have hConv := h3.2.2.2.2.2.2.1
  exact ⟨h3.1.2.1 .circumspectio, h3.2.1 .circumspectio, h3.2.2.2.2.2.1,
    hConv, hBr.1 M.ordoModalis _ hConv,
    hD.2.2.2.1 .q49_a7 1 1, hD.2.2.2.1 .q49_a7 3 3, hD.2.2.2.1 .q49_a7 1 2⟩

/--
@provenance st_id="II-II.q49.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Cautio", "ParsIntegralis", "Impedimenta", "MalumApparens", "Contingentia"]
@english_summary "Caution is an integral part of prudence discerning latent evil disguised as good and avoiding contingent impediments."
-/
theorem thm_II_II_q49_a8 {U : Type} (M : II_II_Q47_Q49_DePrudentiaState U) (hB : RespondeoBody M) :
    M.assignatioIntegralis .cautio ∧
    M.munusIntegrale .cautio = .discretioMaliLatentisEtImpedimentorum ∧
    M.disputatioEdge .q49_a8 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q49_a8 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q49_a8 2 1 = none := by
  rcases hB with ⟨_, _, h3, hD, _⟩
  exact ⟨h3.1.2.1 .cautio, h3.2.1 .cautio,
    hD.2.2.2.1 .q49_a8 1 1, hD.2.2.2.1 .q49_a8 3 3, hD.2.2.2.1 .q49_a8 2 1⟩

end FormalSumma.Adjudicated.II_II_Q47_Q49_DePrudentia
