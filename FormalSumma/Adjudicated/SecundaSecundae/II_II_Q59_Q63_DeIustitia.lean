import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.ActionCorridor
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q59_Q63_DeIustitia

/-!
@provenance st_id="II-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Vitium", "BonumCommune", "Ius", "IusNaturale", "IusPositivum", "Lex", "IustitiaParticularis", "IustitiaDistributiva", "Persona", "Ratio", "Simpliciter", "Voluntarium", "Participatio", "Consilium", "Consensus", "Virtus", "Habitus", "Accidens", "PerSe", "PerAccidens", "SecundumSe", "PeccatumMortale", "Determinatio", "MediumRei"]
@english_summary "Wave 5B.1 first-order semantically deepened (D3_FIRST_ORDER_DEEP) Adjudicated formalization for ST II-II qq. 59-63 (De Iustitia: Injustice, Judgment, Parts of Justice, Restitution, and Respect of Persons; all 26 articles), parameterized over a typed carrier (U : Type) with 100% rich non-Prop fields, active deductive ImplicitPremises bridge consumption (bridge_ip_0592, bridge_ip_0593, bridge_ip_0595, plus IP-0591..0595), ST I-II ActionCorridor (ActusCorridorSpec, HabitusCorridorSpec), arithmetic vs. geometric proportionality, quantitative/judicial restitution, 9-mode cooperation, and a total negatively-guarded Option ModusResolutionis Disputatio table across all 26 articles (including all 6 non-bijective structures)."
-/
namespace FormalSumma.Adjudicated.II_II_Q59_Q63_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q59_Q63_DeIustitia

/-! ### Adjudicated Concept-Locked Taxonomies & Article Identifiers -/

/-- All 26 articles of `ST II-II, qq. 59-63` for total negatively-guarded *Disputatio* coverage. -/
inductive ArticulusIustitiaeQ59Q63 where
  | q59_a1 | q59_a2 | q59_a3 | q59_a4
  | q60_a1 | q60_a2 | q60_a3 | q60_a4 | q60_a5 | q60_a6
  | q61_a1 | q61_a2 | q61_a3 | q61_a4
  | q62_a1 | q62_a2 | q62_a3 | q62_a4 | q62_a5 | q62_a6 | q62_a7 | q62_a8
  | q63_a1 | q63_a2 | q63_a3 | q63_a4
  deriving DecidableEq, Repr

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to one or more objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Species of justice distinguished across `ST II-II, qq. 58-63`. -/
inductive SpeciesIustitiae where
  | iustitiaLegalis
  | iustitiaCommutativa
  | iustitiaDistributiva
  deriving DecidableEq, Repr

/-- Twofold division of injustice (`ST II-II, q. 59, a. 1`). -/
inductive ModusIniustitiae where
  | vitiumSpeciale
  | vitiumGenerale
  deriving DecidableEq, Repr

/-- Interior principle of an externally unjust act (`ST II-II, q. 59, a. 2`). -/
inductive PrincipiumActusIniusti where
  | exElectioneEtHabitu
  | exPassioneVelIgnorantiaSineHabitu
  deriving DecidableEq, Repr

/-- Moral gravity tier of an unjust or partial act (`ST II-II, q. 59, a. 4`; `q. 63, aa. 1-4`). -/
inductive GravitasPeccati where
  | peccatumMortale
  | peccatumVeniale
  | nullumPeccatum
  deriving DecidableEq, Repr

/-- Determining cause of gravity in an unjust act (`ST II-II, q. 59, a. 4`). -/
inductive CausaGravitatisIniustitiae where
  | plenitudoActusInMateriaGravi
  | parvitasMateriae
  | imperfectioActusSubreptitii
  deriving DecidableEq, Repr

/-- Three constitutive conditions for lawful judgment (`ST II-II, q. 60, aa. 1-2, 6`). -/
inductive CondicioIudiciiRecti where
  | inclinatioIustitiae
  | auctoritasPublica
  | certitudoPrudentiae
  deriving DecidableEq, Repr

/-- Moral and jurisdictional status of a judicial act (`ST II-II, q. 60, aa. 2-3, 6`; `q. 63, a. 4`). -/
inductive StatusIudicii where
  | iudiciumRectum
  | iudiciumTemerarium
  | iudiciumUsurpatum
  | iudiciumIniquum
  deriving DecidableEq, Repr

/-- Evidentiary basis of a judgment concerning another (`ST II-II, q. 60, aa. 3-4`). -/
inductive FundamentumIudicii where
  | indiciaCertaEtProbata
  | levisSuspicio
  | dubiumSineIndiciisMalitiae
  deriving DecidableEq, Repr

/-- Normative stance toward doubtful signs in another (`ST II-II, q. 60, a. 4`). -/
inductive InterpretatioDubii where
  | interpretatioInMelioremPartem
  | cautelaPracticaSineCondemnatione
  | condemnatioDefinitivaExDubio
  deriving DecidableEq, Repr

/-- Statutory cases evaluated by judicial judgment (`ST II-II, q. 60, a. 5`). -/
inductive CasusLegisIudicialis where
  | lexScriptaIustaConcordansCasui
  | statutumContraIusNaturale
  | lexUniversalisDeficiensInCasuEpikeiae
  deriving DecidableEq, Repr

/-- Proportionality mode defining the real mean (`mediumRei`) of particular justice (`ST II-II, q. 61, a. 2`). -/
inductive ModusProportionalitatis where
  | arithmetica
  | geometrica
  deriving DecidableEq, Repr

/-- Proximate matter separating commutative exchanges from distributive common goods (`ST II-II, q. 61, a. 3`). -/
inductive MateriaProximaIustitiae where
  | commutatioVoluntariaEtInvoluntaria
  | distributioBonorumCommunium
  deriving DecidableEq, Repr

/-- Measure of restitution separating exact commutative return from judicial multiplication (`ST II-II, q. 62, aa. 3-4`). -/
inductive ModusRestitutionis where
  | restitutioSimplex
  | restitutioMultiplicataPoenalis
  | compensatioAequivalens
  deriving DecidableEq, Repr

/-- Damage/taking scenarios evaluated for obligation of restitution (`ST II-II, q. 62, a. 4`). -/
inductive CasusDamniRestitutionis where
  | acceptioReiCumDamno
  | damnumIniustumSineAcceptione
  | necAcceptioNecDamnumIniustum
  deriving DecidableEq, Repr

/-- Condition of the rightful owner at the time of restitution (`ST II-II, q. 62, a. 5`). -/
inductive StatusDominiRestitutionis where
  | dominusSinePericuloGravi
  | dominusSubPericuloGraviNocendi
  deriving DecidableEq, Repr

/-- Proper disposition of the thing owed in restitution (`ST II-II, q. 62, a. 5`). -/
inductive DispositioRestitutionis where
  | reddereDirecteVeroDomino
  | retinereCustodiaeVelPiisUsibus
  deriving DecidableEq, Repr

/-- Title under which another's good is held or remitted (`ST II-II, q. 62, aa. 2, 6, 8`). -/
inductive TitulusDetentionisAlienae where
  | ablatorIniustusNonRemissus
  | possessorReiAlienaeNonRemissae
  | debitumRemissumAVeroDomino
  deriving DecidableEq, Repr

/-- Nine modes of cooperation in unjust taking or damage (`ST II-II, q. 62, a. 7`). -/
inductive ModusCooperationisRestitutio where
  | iussio
  | consilium
  | consensus
  | palpo
  | receptatio
  | participatio
  | mutus
  | nonObstans
  | nonManifestans
  deriving DecidableEq, Repr

/-- Ordering of restitution liability (`ST II-II, q. 62, aa. 6-7`). -/
inductive OrdoObligationisRestitutionis where
  | obligatioPrincipalis
  | obligatioSubsidiariaCooperatoris
  | nullaObligatioRestituendi
  deriving DecidableEq, Repr

/-- Conditions excusing immediate physical execution of restitution (`ST II-II, q. 62, aa. 2, 8`). -/
inductive CondicioExcusansStatim where
  | impossibilitasPhysicaCumVoto
  | ignorantiaDomini
  | consensuDominiDilatio
  | periculumGrave
  deriving DecidableEq, Repr

/-- Category of good distributed, conferred, or judged in respect of persons (`ST II-II, q. 63, aa. 1-4`). -/
inductive SpeciesBoniDistributi where
  | bonumTemporaleCommune
  | officiumEcclesiasticumSpirituale
  | sacramentumIdoneoVelGratiaGratisData
  | honorExterior
  | sententiaIudicialis
  | donumPrivatumExLiberalitate
  deriving DecidableEq, Repr

/-- Ground upon which a person is assigned a good in distribution, spiritual office, honor, or judgment (`ST II-II, q. 63`). -/
inductive CausaDignitatis where
  | dignitasProportionataAdBonumCommune
  | idoneitasSpiritualisAdOfficium
  | virtusEtOfficiumHonoris
  | meritumCausaeIudicialis
  | condicioPersonalisIrrelevans
  deriving DecidableEq, Repr

/-- Scholastic respects (*respectus*) governing `simpliciter` vs. `secundum quid` distinctions across `qq. 59-63`. -/
inductive RespectusQualificatio where
  | exHabituPerSe
  | perAccidensSineHabitu
  | perAccidensQuoadNocumentum
  | exParvitateMateriae
  | exImperfectioneActus
  | quoadAequalitatemReiCommutativae
  | inCasuNecessitatisExtremaeVelExcusationis
  deriving DecidableEq, Repr

/-- Operative faculties for `HabitusCorridorSpec` and judicial elicitation (`ST II-II, q. 60, a. 1`). -/
inductive FacultasDeIustitia where
  | voluntas
  | ratioPractica
  | appetitusSensitivus
  deriving DecidableEq, Repr

/-- Exterior/interior action titles wired through `ActionCorridor.ActusCorridorSpec` across `qq. 59-63`. -/
inductive TitulusActusDeIustitia where
  | iniuriaContraProximumEtLegem
  | iudiciumPublicumRectum
  | iudiciumTemerariumExSuspicione
  | iudiciumUsurpatumSineAuctoritate
  | restitutioReiAblatae
  | acceptioPersonarumPraeterDignitatem
  deriving DecidableEq, Repr

/-- Agent ends (`finis operantis`) wired through `ActionCorridor.ActusCorridorSpec` across `qq. 59-63`. -/
inductive FinisActusDeIustitia where
  | observantiaIustitiaeEtBoniCommunis
  | contemptusBoniCommunis
  | restauratioAequalitatisCommutativae
  | favorPrivatusPersonae
  deriving DecidableEq, Repr

def id_II_II_q59_a1 : ArticulusId := ⟨"II-II.q59.a1"⟩
def id_II_II_q59_a2 : ArticulusId := ⟨"II-II.q59.a2"⟩
def id_II_II_q59_a3 : ArticulusId := ⟨"II-II.q59.a3"⟩
def id_II_II_q59_a4 : ArticulusId := ⟨"II-II.q59.a4"⟩
def id_II_II_q60_a1 : ArticulusId := ⟨"II-II.q60.a1"⟩
def id_II_II_q60_a2 : ArticulusId := ⟨"II-II.q60.a2"⟩
def id_II_II_q60_a3 : ArticulusId := ⟨"II-II.q60.a3"⟩
def id_II_II_q60_a4 : ArticulusId := ⟨"II-II.q60.a4"⟩
def id_II_II_q60_a5 : ArticulusId := ⟨"II-II.q60.a5"⟩
def id_II_II_q60_a6 : ArticulusId := ⟨"II-II.q60.a6"⟩
def id_II_II_q61_a1 : ArticulusId := ⟨"II-II.q61.a1"⟩
def id_II_II_q61_a2 : ArticulusId := ⟨"II-II.q61.a2"⟩
def id_II_II_q61_a3 : ArticulusId := ⟨"II-II.q61.a3"⟩
def id_II_II_q61_a4 : ArticulusId := ⟨"II-II.q61.a4"⟩
def id_II_II_q62_a1 : ArticulusId := ⟨"II-II.q62.a1"⟩
def id_II_II_q62_a2 : ArticulusId := ⟨"II-II.q62.a2"⟩
def id_II_II_q62_a3 : ArticulusId := ⟨"II-II.q62.a3"⟩
def id_II_II_q62_a4 : ArticulusId := ⟨"II-II.q62.a4"⟩
def id_II_II_q62_a5 : ArticulusId := ⟨"II-II.q62.a5"⟩
def id_II_II_q62_a6 : ArticulusId := ⟨"II-II.q62.a6"⟩
def id_II_II_q62_a7 : ArticulusId := ⟨"II-II.q62.a7"⟩
def id_II_II_q62_a8 : ArticulusId := ⟨"II-II.q62.a8"⟩
def id_II_II_q63_a1 : ArticulusId := ⟨"II-II.q63.a1"⟩
def id_II_II_q63_a2 : ArticulusId := ⟨"II-II.q63.a2"⟩
def id_II_II_q63_a3 : ArticulusId := ⟨"II-II.q63.a3"⟩
def id_II_II_q63_a4 : ArticulusId := ⟨"II-II.q63.a4"⟩

def ratioLegalis            : Ratio := ⟨"iniustitia legalis (illegalitas)"⟩
def ratioParticularis       : Ratio := ⟨"iniustitia particularis"⟩
def ratioPatiVolens         : Ratio := ⟨"patiIniustumVolens"⟩

/-- Bijective mapping from `ArticulusIustitiaeQ59Q63` to canonical `ArticulusId`. -/
def articulusIdOf : ArticulusIustitiaeQ59Q63 → ArticulusId
  | .q59_a1 => id_II_II_q59_a1 | .q59_a2 => id_II_II_q59_a2
  | .q59_a3 => id_II_II_q59_a3 | .q59_a4 => id_II_II_q59_a4
  | .q60_a1 => id_II_II_q60_a1 | .q60_a2 => id_II_II_q60_a2
  | .q60_a3 => id_II_II_q60_a3 | .q60_a4 => id_II_II_q60_a4
  | .q60_a5 => id_II_II_q60_a5 | .q60_a6 => id_II_II_q60_a6
  | .q61_a1 => id_II_II_q61_a1 | .q61_a2 => id_II_II_q61_a2
  | .q61_a3 => id_II_II_q61_a3 | .q61_a4 => id_II_II_q61_a4
  | .q62_a1 => id_II_II_q62_a1 | .q62_a2 => id_II_II_q62_a2
  | .q62_a3 => id_II_II_q62_a3 | .q62_a4 => id_II_II_q62_a4
  | .q62_a5 => id_II_II_q62_a5 | .q62_a6 => id_II_II_q62_a6
  | .q62_a7 => id_II_II_q62_a7 | .q62_a8 => id_II_II_q62_a8
  | .q63_a1 => id_II_II_q63_a1 | .q63_a2 => id_II_II_q63_a2
  | .q63_a3 => id_II_II_q63_a3 | .q63_a4 => id_II_II_q63_a4

/-! ### Total, Negatively-Guarded *Disputatio* Topology Across All 26 Articles -/

/-- Exact `numObjections` count matching `FormalSumma/Structure/SecundaSecundae.lean`. -/
def canonNumObiectiones : ArticulusIustitiaeQ59Q63 → Nat
  | .q60_a1 | .q60_a6 | .q62_a2 | .q63_a2 => 4
  | .q61_a1 | .q62_a5                     => 5
  | _                                     => 3

/-- Exact `numSedContra` count matching `FormalSumma/Structure/SecundaSecundae.lean` (`1` across all 26 articles). -/
def canonNumSedContra : ArticulusIustitiaeQ59Q63 → Nat
  | _ => 1

/-- Exact `numResponsiones` count matching `FormalSumma/Structure/SecundaSecundae.lean`. -/
def canonNumResponsiones : ArticulusIustitiaeQ59Q63 → Nat
  | .q60_a5 => 2
  | .q61_a3 => 0
  | .q62_a3 => 2
  | .q62_a4 => 1
  | .q63_a3 => 0
  | a       => canonNumObiectiones a

/-- Exact `directRespondeoTargets` indicator across all 26 articles. -/
def canonDirecteResponsus (a : ArticulusIustitiaeQ59Q63) (obj : Nat) : Bool :=
  match a, obj with
  | .q60_a5, 3 => true
  | .q61_a3, 1 | .q61_a3, 2 | .q61_a3, 3 => true
  | .q62_a3, 1 => true
  | .q62_a4, 1 | .q62_a4, 2 => true
  | .q63_a3, 1 | .q63_a3, 2 | .q63_a3, 3 => true
  | _, _ => false

/-- Exact `isNonBijective` indicator matching the 6 non-bijective articles (`q59.a1`, `q60.a5`, `q61.a3`, `q62.a3`, `q62.a4`, `q63.a3`). -/
def canonNonBijectivus : ArticulusIustitiaeQ59Q63 → Bool
  | .q59_a1 | .q60_a5 | .q61_a3 | .q62_a3 | .q62_a4 | .q63_a3 => true
  | _ => false

/-- Total, negatively-guarded `Option ModusResolutionis` *Disputatio* table `(art, res, obj)` across
    all 26 articles of `ST II-II, qq. 59-63`, returning `none` on every non-edge and direct-*respondeo* slot. -/
def canonDisputatioEdge (a : ArticulusIustitiaeQ59Q63) (res obj : Nat) : Option ModusResolutionis :=
  match a with
  | .q59_a1 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 1 | 2, 2 | 2, 3 => some .refutedPremise
      | 3, 1 | 3, 2 | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q59_a2 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q59_a3 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q59_a4 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q60_a1 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 4, 4 => some .refutedPremise
      | _, _ => none
  | .q60_a2 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q60_a3 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q60_a4 =>
      match res, obj with
      | 1, 1 | 2, 2 => some .refutedPremise
      | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q60_a5 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 => some .refutedPremise
      | _, _ => none
  | .q60_a6 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 4, 4 => some .refutedPremise
      | _, _ => none
  | .q61_a1 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 | 4, 4 => some .refutedPremise
      | 5, 5 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q61_a2 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q61_a3 => none
  | .q61_a4 =>
      match res, obj with
      | 1, 1 | 2, 2 => some .refutedPremise
      | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q62_a1 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q62_a2 =>
      match res, obj with
      | 1, 1 | 3, 3 => some .refutedPremise
      | 2, 2 | 4, 4 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q62_a3 =>
      match res, obj with
      | 1, 2 | 2, 3 => some .refutedPremise
      | _, _ => none
  | .q62_a4 =>
      match res, obj with
      | 1, 3 => some .refutedPremise
      | _, _ => none
  | .q62_a5 =>
      match res, obj with
      | 1, 1 | 3, 3 | 4, 4 => some .refutedPremise
      | 2, 2 | 5, 5 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q62_a6 =>
      match res, obj with
      | 1, 1 | 2, 2 | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q62_a7 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q62_a8 =>
      match res, obj with
      | 1, 1 | 3, 3 => some .refutedPremise
      | 2, 2 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q63_a1 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q63_a2 =>
      match res, obj with
      | 1, 1 | 3, 3 => some .distinguishedSecundumQuid
      | 2, 2 | 4, 4 => some .refutedPremise
      | _, _ => none
  | .q63_a3 => none
  | .q63_a4 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 | 3, 3 => some .refutedPremise
      | _, _ => none

/-! ### First-Order Typed Domain State (`II_II_Q59_Q63_DeIustitiaState`, 100% Rich Non-`Prop` Fields) -/

/--
@provenance st_id="II-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Vitium", "BonumCommune", "Ius", "IusNaturale", "IusPositivum", "Lex", "IustitiaParticularis", "IustitiaDistributiva", "Persona", "Ratio", "Simpliciter", "Voluntarium", "Participatio", "Consilium", "Consensus", "Virtus", "Habitus", "PeccatumMortale", "Determinatio", "MediumRei"]
@english_summary "First-order typed record state for ST II-II qq. 59-63 parameterized over carrier (U : Type) with 100% rich non-Prop fields (0 bare Prop flags, 0 unused fields, 0 QualifiedPred conflations), unifying ImplicitPremises (IP-0591..IP-0595), OntologiaPrima, OrdoModalis, ActionCorridor (ActusCorridorSpec, HabitusCorridorSpec), arithmetic/geometric commensuration, quantitative/judicial restitution, 9-mode cooperation, respect of persons, and the negatively-guarded 26-article Option ModusResolutionis Disputatio graph."
-/
structure II_II_Q59_Q63_DeIustitiaState (U : Type) where
  -- Explicit unstated bridge premises (IP-0591..IP-0595; zero hidden axioms)
  ip : ImplicitPremisesII_II_Q59_Q63_DeIustitia

  -- Kernel ontological, modal, and ActionCorridor interfaces over U
  ontologia                     : OntologiaPrima U
  ordoModalis                   : OrdoModalis
  estPersonaRationalis          : U → Prop
  estResExternaCommensurabilis  : U → Prop
  habetAuctoritatemPublicam     : U → Bool
  teneturExOfficioImpedire      : U → Bool
  habitusIustitiaeSubiecti      : SpeciesIustitiae → U → HabitusCorridorSpec U FacultasDeIustitia Ratio
  actusMoralisDeIustitia        : TitulusActusDeIustitia → U → ActusCorridorSpec U TitulusActusDeIustitia FinisActusDeIustitia

  -- Q59: De iniustitia (4 articles)
  lexCasusIudicialis            : CasusLegisIudicialis → Lex U
  modusIniustitiaeOppositus     : SpeciesIustitiae → ModusIniustitiae
  distRatioIniustitiae          : DistinctioReEtRatione Ratio
  causalitasPrincipiiIniusti    : PrincipiumActusIniusti → CausalitasModus
  qualIniusteAgere              : QualifiedPred PrincipiumActusIniusti RespectusQualificatio
  patiturIniustumFormaliter     : U → U → Bool → Prop
  qualPatiVolens                : QualifiedPred Ratio RespectusQualificatio
  gravitasIniustitiae           : CausaGravitatisIniustitiae → GravitasPeccati
  qualIniustitiaMortale         : QualifiedPred CausaGravitatisIniustitiae RespectusQualificatio

  -- Q60: De iudicio (6 articles)
  facultasCondicionisIudicii    : CondicioIudiciiRecti → FacultasDeIustitia
  evalStatusIudicii             : (CondicioIudiciiRecti → Bool) → StatusIudicii
  statusExFundamento            : FundamentumIudicii → StatusIudicii
  regulaInDubiis                : FundamentumIudicii → InterpretatioDubii
  relatioIurisCasus             : RelatioIurisEtLegis CasusLegisIudicialis (Lex U)
  derivatioCasusLegis           : CasusLegisIudicialis → DerivatioLegis
  obligatSubditosSententia      : StatusIudicii → Bool

  -- Q61: De partibus iustitiae (4 articles)
  ordoPartiumIustitiae          : SpeciesIustitiae → U → U → Prop
  mediumSpecieiIustitiae        : SpeciesIustitiae → MediumVirtutis
  proportionalitasSpeciei       : SpeciesIustitiae → Option ModusProportionalitatis
  aequalitasProportionalis      : ModusProportionalitatis → Nat → Nat → Nat → Nat → Prop
  materiaProximaSpeciei         : SpeciesIustitiae → Option MateriaProximaIustitiae
  qualContrapassum              : QualifiedPred SpeciesIustitiae RespectusQualificatio

  -- Q62: De restitutione (8 articles)
  speciesActusRestitutionis     : ModusRestitutionis → SpeciesIustitiae
  obligatioRestitutionisSalus   : TitulusDetentionisAlienae → U → Prop
  sufficitVotumRestituendi      : CondicioExcusansStatim → Bool
  quantumRestituendum           : ModusRestitutionis → Bool → Nat → Nat
  modusExCasuDamni              : CasusDamniRestitutionis → Option ModusRestitutionis
  dispositioErgaDominum         : StatusDominiRestitutionis → DispositioRestitutionis
  ordoCooperationis             : ModusCooperationisRestitutio → U → Bool → OrdoObligationisRestitutionis
  excusatDilationemStatim       : CondicioExcusansStatim → Bool
  qualRestitutioImmediata       : QualifiedPred TitulusDetentionisAlienae RespectusQualificatio

  -- Q63: De acceptione personarum (4 articles)
  gravitasAcceptionisPersonarum : SpeciesBoniDistributi → CausaDignitatis → GravitasPeccati
  corrumpitSpeciemIustitiae     : SpeciesBoniDistributi → SpeciesIustitiae → Bool

  -- Total negatively-guarded 26-article Disputatio topology
  numObiectiones                : ArticulusIustitiaeQ59Q63 → Nat
  numSedContra                  : ArticulusIustitiaeQ59Q63 → Nat
  numResponsiones               : ArticulusIustitiaeQ59Q63 → Nat
  directeResponsus              : ArticulusIustitiaeQ59Q63 → Nat → Bool
  estArticulusNonBijectivus     : ArticulusIustitiaeQ59Q63 → Bool
  disputatioEdge                : ArticulusIustitiaeQ59Q63 → Nat → Nat → Option ModusResolutionis
  articulusIdMap                : ArticulusIustitiaeQ59Q63 → ArticulusId

/-! ### Per-Article *Disputatio* Predicates Across All 26 Articles (With Explicit `= none` Guards) -/

def disputatio_q59_a1 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q59_a1 = id_II_II_q59_a1 ∧
  M.estArticulusNonBijectivus .q59_a1 = true ∧
  M.numObiectiones .q59_a1 = 3 ∧ M.numSedContra .q59_a1 = 1 ∧ M.numResponsiones .q59_a1 = 3 ∧
  M.disputatioEdge .q59_a1 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q59_a1 1 2 = none ∧
  M.disputatioEdge .q59_a1 2 1 = some .refutedPremise ∧
  M.disputatioEdge .q59_a1 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q59_a1 2 3 = some .refutedPremise ∧
  M.disputatioEdge .q59_a1 3 1 = some .refutedPremise ∧
  M.disputatioEdge .q59_a1 3 2 = some .refutedPremise ∧
  M.disputatioEdge .q59_a1 3 3 = some .refutedPremise

def disputatio_q59_a2 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q59_a2 = id_II_II_q59_a2 ∧
  M.numObiectiones .q59_a2 = 3 ∧ M.numSedContra .q59_a2 = 1 ∧ M.numResponsiones .q59_a2 = 3 ∧
  M.disputatioEdge .q59_a2 1 1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q59_a2 2 2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q59_a2 3 3 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q59_a2 1 2 = none

def disputatio_q59_a3 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q59_a3 = id_II_II_q59_a3 ∧
  M.numObiectiones .q59_a3 = 3 ∧ M.numSedContra .q59_a3 = 1 ∧ M.numResponsiones .q59_a3 = 3 ∧
  M.disputatioEdge .q59_a3 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q59_a3 2 2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q59_a3 3 3 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q59_a3 1 2 = none

def disputatio_q59_a4 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q59_a4 = id_II_II_q59_a4 ∧
  M.numObiectiones .q59_a4 = 3 ∧ M.numSedContra .q59_a4 = 1 ∧ M.numResponsiones .q59_a4 = 3 ∧
  M.disputatioEdge .q59_a4 1 1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q59_a4 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q59_a4 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q59_a4 1 2 = none

def disputatio_q60_a1 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q60_a1 = id_II_II_q60_a1 ∧
  M.numObiectiones .q60_a1 = 4 ∧ M.numSedContra .q60_a1 = 1 ∧ M.numResponsiones .q60_a1 = 4 ∧
  M.disputatioEdge .q60_a1 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q60_a1 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q60_a1 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q60_a1 4 4 = some .refutedPremise ∧
  M.disputatioEdge .q60_a1 5 5 = none

def disputatio_q60_a2 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q60_a2 = id_II_II_q60_a2 ∧
  M.numObiectiones .q60_a2 = 3 ∧ M.numSedContra .q60_a2 = 1 ∧ M.numResponsiones .q60_a2 = 3 ∧
  M.disputatioEdge .q60_a2 1 1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q60_a2 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q60_a2 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q60_a2 1 2 = none

def disputatio_q60_a3 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q60_a3 = id_II_II_q60_a3 ∧
  M.numObiectiones .q60_a3 = 3 ∧ M.numSedContra .q60_a3 = 1 ∧ M.numResponsiones .q60_a3 = 3 ∧
  M.disputatioEdge .q60_a3 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q60_a3 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q60_a3 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q60_a3 1 2 = none

def disputatio_q60_a4 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q60_a4 = id_II_II_q60_a4 ∧
  M.numObiectiones .q60_a4 = 3 ∧ M.numSedContra .q60_a4 = 1 ∧ M.numResponsiones .q60_a4 = 3 ∧
  M.disputatioEdge .q60_a4 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q60_a4 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q60_a4 3 3 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q60_a4 1 2 = none

def disputatio_q60_a5 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q60_a5 = id_II_II_q60_a5 ∧
  M.estArticulusNonBijectivus .q60_a5 = true ∧
  M.numObiectiones .q60_a5 = 3 ∧ M.numSedContra .q60_a5 = 1 ∧ M.numResponsiones .q60_a5 = 2 ∧
  M.directeResponsus .q60_a5 3 = true ∧
  M.disputatioEdge .q60_a5 1 1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q60_a5 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q60_a5 3 3 = none

def disputatio_q60_a6 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q60_a6 = id_II_II_q60_a6 ∧
  M.numObiectiones .q60_a6 = 4 ∧ M.numSedContra .q60_a6 = 1 ∧ M.numResponsiones .q60_a6 = 4 ∧
  M.disputatioEdge .q60_a6 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q60_a6 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q60_a6 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q60_a6 4 4 = some .refutedPremise ∧
  M.disputatioEdge .q60_a6 1 2 = none

def disputatio_q61_a1 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q61_a1 = id_II_II_q61_a1 ∧
  M.numObiectiones .q61_a1 = 5 ∧ M.numSedContra .q61_a1 = 1 ∧ M.numResponsiones .q61_a1 = 5 ∧
  M.disputatioEdge .q61_a1 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q61_a1 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q61_a1 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q61_a1 4 4 = some .refutedPremise ∧
  M.disputatioEdge .q61_a1 5 5 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q61_a1 6 6 = none

def disputatio_q61_a2 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q61_a2 = id_II_II_q61_a2 ∧
  M.numObiectiones .q61_a2 = 3 ∧ M.numSedContra .q61_a2 = 1 ∧ M.numResponsiones .q61_a2 = 3 ∧
  M.disputatioEdge .q61_a2 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q61_a2 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q61_a2 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q61_a2 1 2 = none

def disputatio_q61_a3 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q61_a3 = id_II_II_q61_a3 ∧
  M.estArticulusNonBijectivus .q61_a3 = true ∧
  M.numObiectiones .q61_a3 = 3 ∧ M.numSedContra .q61_a3 = 1 ∧ M.numResponsiones .q61_a3 = 0 ∧
  M.directeResponsus .q61_a3 1 = true ∧
  M.directeResponsus .q61_a3 2 = true ∧
  M.directeResponsus .q61_a3 3 = true ∧
  M.disputatioEdge .q61_a3 1 1 = none

def disputatio_q61_a4 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q61_a4 = id_II_II_q61_a4 ∧
  M.numObiectiones .q61_a4 = 3 ∧ M.numSedContra .q61_a4 = 1 ∧ M.numResponsiones .q61_a4 = 3 ∧
  M.disputatioEdge .q61_a4 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q61_a4 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q61_a4 3 3 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q61_a4 1 2 = none

def disputatio_q62_a1 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q62_a1 = id_II_II_q62_a1 ∧
  M.numObiectiones .q62_a1 = 3 ∧ M.numSedContra .q62_a1 = 1 ∧ M.numResponsiones .q62_a1 = 3 ∧
  M.disputatioEdge .q62_a1 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q62_a1 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q62_a1 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q62_a1 1 2 = none

def disputatio_q62_a2 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q62_a2 = id_II_II_q62_a2 ∧
  M.numObiectiones .q62_a2 = 4 ∧ M.numSedContra .q62_a2 = 1 ∧ M.numResponsiones .q62_a2 = 4 ∧
  M.disputatioEdge .q62_a2 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q62_a2 2 2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q62_a2 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q62_a2 4 4 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q62_a2 1 2 = none

def disputatio_q62_a3 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q62_a3 = id_II_II_q62_a3 ∧
  M.estArticulusNonBijectivus .q62_a3 = true ∧
  M.numObiectiones .q62_a3 = 3 ∧ M.numSedContra .q62_a3 = 1 ∧ M.numResponsiones .q62_a3 = 2 ∧
  M.directeResponsus .q62_a3 1 = true ∧
  M.disputatioEdge .q62_a3 1 1 = none ∧
  M.disputatioEdge .q62_a3 1 2 = some .refutedPremise ∧
  M.disputatioEdge .q62_a3 2 3 = some .refutedPremise

def disputatio_q62_a4 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q62_a4 = id_II_II_q62_a4 ∧
  M.estArticulusNonBijectivus .q62_a4 = true ∧
  M.numObiectiones .q62_a4 = 3 ∧ M.numSedContra .q62_a4 = 1 ∧ M.numResponsiones .q62_a4 = 1 ∧
  M.directeResponsus .q62_a4 1 = true ∧
  M.directeResponsus .q62_a4 2 = true ∧
  M.disputatioEdge .q62_a4 1 1 = none ∧
  M.disputatioEdge .q62_a4 1 2 = none ∧
  M.disputatioEdge .q62_a4 1 3 = some .refutedPremise

def disputatio_q62_a5 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q62_a5 = id_II_II_q62_a5 ∧
  M.numObiectiones .q62_a5 = 5 ∧ M.numSedContra .q62_a5 = 1 ∧ M.numResponsiones .q62_a5 = 5 ∧
  M.disputatioEdge .q62_a5 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q62_a5 2 2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q62_a5 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q62_a5 4 4 = some .refutedPremise ∧
  M.disputatioEdge .q62_a5 5 5 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q62_a5 1 2 = none

def disputatio_q62_a6 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q62_a6 = id_II_II_q62_a6 ∧
  M.numObiectiones .q62_a6 = 3 ∧ M.numSedContra .q62_a6 = 1 ∧ M.numResponsiones .q62_a6 = 3 ∧
  M.disputatioEdge .q62_a6 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q62_a6 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q62_a6 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q62_a6 1 2 = none

def disputatio_q62_a7 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q62_a7 = id_II_II_q62_a7 ∧
  M.numObiectiones .q62_a7 = 3 ∧ M.numSedContra .q62_a7 = 1 ∧ M.numResponsiones .q62_a7 = 3 ∧
  M.disputatioEdge .q62_a7 1 1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q62_a7 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q62_a7 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q62_a7 1 2 = none

def disputatio_q62_a8 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q62_a8 = id_II_II_q62_a8 ∧
  M.numObiectiones .q62_a8 = 3 ∧ M.numSedContra .q62_a8 = 1 ∧ M.numResponsiones .q62_a8 = 3 ∧
  M.disputatioEdge .q62_a8 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q62_a8 2 2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q62_a8 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q62_a8 1 2 = none

def disputatio_q63_a1 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q63_a1 = id_II_II_q63_a1 ∧
  M.numObiectiones .q63_a1 = 3 ∧ M.numSedContra .q63_a1 = 1 ∧ M.numResponsiones .q63_a1 = 3 ∧
  M.disputatioEdge .q63_a1 1 1 = some .refutedPremise ∧
  M.disputatioEdge .q63_a1 2 2 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q63_a1 3 3 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q63_a1 1 2 = none

def disputatio_q63_a2 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q63_a2 = id_II_II_q63_a2 ∧
  M.numObiectiones .q63_a2 = 4 ∧ M.numSedContra .q63_a2 = 1 ∧ M.numResponsiones .q63_a2 = 4 ∧
  M.disputatioEdge .q63_a2 1 1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q63_a2 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q63_a2 3 3 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q63_a2 4 4 = some .refutedPremise ∧
  M.disputatioEdge .q63_a2 1 2 = none

def disputatio_q63_a3 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q63_a3 = id_II_II_q63_a3 ∧
  M.estArticulusNonBijectivus .q63_a3 = true ∧
  M.numObiectiones .q63_a3 = 3 ∧ M.numSedContra .q63_a3 = 1 ∧ M.numResponsiones .q63_a3 = 0 ∧
  M.directeResponsus .q63_a3 1 = true ∧
  M.directeResponsus .q63_a3 2 = true ∧
  M.directeResponsus .q63_a3 3 = true ∧
  M.disputatioEdge .q63_a3 1 1 = none

def disputatio_q63_a4 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.articulusIdMap .q63_a4 = id_II_II_q63_a4 ∧
  M.numObiectiones .q63_a4 = 3 ∧ M.numSedContra .q63_a4 = 1 ∧ M.numResponsiones .q63_a4 = 3 ∧
  M.disputatioEdge .q63_a4 1 1 = some .distinguishedSecundumQuid ∧
  M.disputatioEdge .q63_a4 2 2 = some .refutedPremise ∧
  M.disputatioEdge .q63_a4 3 3 = some .refutedPremise ∧
  M.disputatioEdge .q63_a4 1 2 = none

/-- Conjunction of all 26 negatively-guarded Disputatio resolution maps (explicitly including the 6 non-bijective graphs). -/
def DisputatioSoundness {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  (∀ a : ArticulusIustitiaeQ59Q63, M.articulusIdMap a = articulusIdOf a) ∧
  (∀ a : ArticulusIustitiaeQ59Q63, M.numObiectiones a = canonNumObiectiones a) ∧
  (∀ a : ArticulusIustitiaeQ59Q63, M.numSedContra a = canonNumSedContra a) ∧
  (∀ a : ArticulusIustitiaeQ59Q63, M.numResponsiones a = canonNumResponsiones a) ∧
  (∀ a : ArticulusIustitiaeQ59Q63, ∀ o : Nat, M.directeResponsus a o = canonDirecteResponsus a o) ∧
  (∀ a : ArticulusIustitiaeQ59Q63, M.estArticulusNonBijectivus a = canonNonBijectivus a) ∧
  (∀ a : ArticulusIustitiaeQ59Q63, ∀ r o : Nat, M.disputatioEdge a r o = canonDisputatioEdge a r o) ∧
  disputatio_q59_a1 M ∧ disputatio_q59_a2 M ∧ disputatio_q59_a3 M ∧ disputatio_q59_a4 M ∧
  disputatio_q60_a1 M ∧ disputatio_q60_a2 M ∧ disputatio_q60_a3 M ∧ disputatio_q60_a4 M ∧
  disputatio_q60_a5 M ∧ disputatio_q60_a6 M ∧
  disputatio_q61_a1 M ∧ disputatio_q61_a2 M ∧ disputatio_q61_a3 M ∧ disputatio_q61_a4 M ∧
  disputatio_q62_a1 M ∧ disputatio_q62_a2 M ∧ disputatio_q62_a3 M ∧ disputatio_q62_a4 M ∧
  disputatio_q62_a5 M ∧ disputatio_q62_a6 M ∧ disputatio_q62_a7 M ∧ disputatio_q62_a8 M ∧
  disputatio_q63_a1 M ∧ disputatio_q63_a2 M ∧ disputatio_q63_a3 M ∧ disputatio_q63_a4 M

/-! ### Modular First-Order Doctrinal Clauses & `RespondeoBody` -/

/-- Explicit Scholastic bridge premises (`IP-0591` .. `IP-0595`) wired actively through `M.ip` (`Wave-2 H-09`). -/
def ImplicitPremisesApplied {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  M.ip.ip0591_illegalitas_bonum_commune ∧
  M.ip.ip0592_volenti_non_fit_iniuria ∧
  M.ip.ip0593_epikeia_defectus_legis_universalis ∧
  M.ip.ip0594_commensurabilitas_medii_rei ∧
  M.ip.ip0595_restitutio_dominium_salus

/-- First-order carrier & `ActionCorridor` grounding over `U`. -/
def CarrierCorridorSound {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  (∃ pPub pPriv : U, pPub ≠ pPriv ∧
    M.estPersonaRationalis pPub ∧ M.estPersonaRationalis pPriv ∧
    M.ontologia.gradus pPub = .substantiaCompositaRationalis ∧
    M.ontologia.gradus pPriv = .substantiaCompositaRationalis ∧
    M.habetAuctoritatemPublicam pPub = true ∧
    M.habetAuctoritatemPublicam pPriv = false ∧
    M.teneturExOfficioImpedire pPub = true ∧
    M.teneturExOfficioImpedire pPriv = false) ∧
  (∃ res : U, M.estResExternaCommensurabilis res ∧
    M.ontologia.gradus res = .substantiaCorporeaBruta) ∧
  (∀ sp : SpeciesIustitiae, ∀ x : U, M.estPersonaRationalis x →
    (M.habitusIustitiaeSubiecti sp x).subiectum = x ∧
    (M.habitusIustitiaeSubiecti sp x).facultas = .voluntas ∧
    (M.habitusIustitiaeSubiecti sp x).medium = .mediumRei) ∧
  (∀ x : U, M.estPersonaRationalis x →
    estActusBonusSimpliciter (M.actusMoralisDeIustitia .iudiciumPublicumRectum x) ∧
    estActusBonusSimpliciter (M.actusMoralisDeIustitia .restitutioReiAblatae x) ∧
    (M.actusMoralisDeIustitia .iniuriaContraProximumEtLegem x).genus = .actusHumanus ∧
    (M.actusMoralisDeIustitia .iniuriaContraProximumEtLegem x).qualObiecti = .malum ∧
    (M.actusMoralisDeIustitia .iudiciumTemerariumExSuspicione x).genus = .actusHumanus ∧
    (M.actusMoralisDeIustitia .iudiciumTemerariumExSuspicione x).qualObiecti = .malum ∧
    (M.actusMoralisDeIustitia .iudiciumUsurpatumSineAuctoritate x).genus = .actusHumanus ∧
    (M.actusMoralisDeIustitia .iudiciumUsurpatumSineAuctoritate x).qualObiecti = .malum ∧
    (M.actusMoralisDeIustitia .acceptioPersonarumPraeterDignitatem x).genus = .actusHumanus ∧
    (M.actusMoralisDeIustitia .acceptioPersonarumPraeterDignitatem x).qualObiecti = .malum)

/-- First-order doctrinal conjunction for Quaestio 59 (*De iniustitia*, aa. 1–4). -/
def Q59Doctrine {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  -- q59.a1: Special vs. general injustice; idemRe in concrete act, differensRatione
  M.modusIniustitiaeOppositus .iustitiaLegalis = .vitiumGenerale ∧
  M.modusIniustitiaeOppositus .iustitiaCommutativa = .vitiumSpeciale ∧
  M.modusIniustitiaeOppositus .iustitiaDistributiva = .vitiumSpeciale ∧
  M.distRatioIniustitiae.idemRe ratioLegalis ratioParticularis ∧
  M.distRatioIniustitiae.differensRatione ratioLegalis ratioParticularis ∧
  -- q59.a2: Acting unjustly per se from habit/choice vs. per accidens from passion/ignorance
  M.causalitasPrincipiiIniusti .exElectioneEtHabitu = .perSe ∧
  M.causalitasPrincipiiIniusti .exPassioneVelIgnorantiaSineHabitu = .perAccidens ∧
  M.qualIniusteAgere.simpliciter .exElectioneEtHabitu ∧
  ¬ M.qualIniusteAgere.simpliciter .exPassioneVelIgnorantiaSineHabitu ∧
  M.qualIniusteAgere.secundumQuid .perAccidensSineHabitu .exPassioneVelIgnorantiaSineHabitu ∧
  -- q59.a3: Volenti non fit iniuria
  (∀ agens patiens : U, ∀ volens : Bool,
    M.patiturIniustumFormaliter agens patiens volens ↔
      (agens ≠ patiens ∧ M.estPersonaRationalis agens ∧ M.estPersonaRationalis patiens ∧ volens = false)) ∧
  ¬ M.qualPatiVolens.simpliciter ratioPatiVolens ∧
  M.qualPatiVolens.secundumQuid .perAccidensQuoadNocumentum ratioPatiVolens ∧
  -- q59.a4: Mortal ex genere, venial per accidens ex parvitate materiae / imperfectione actus
  M.gravitasIniustitiae .plenitudoActusInMateriaGravi = .peccatumMortale ∧
  M.gravitasIniustitiae .parvitasMateriae = .peccatumVeniale ∧
  M.gravitasIniustitiae .imperfectioActusSubreptitii = .peccatumVeniale ∧
  M.qualIniustitiaMortale.simpliciter .plenitudoActusInMateriaGravi ∧
  ¬ M.qualIniustitiaMortale.simpliciter .parvitasMateriae ∧
  M.qualIniustitiaMortale.secundumQuid .exParvitateMateriae .parvitasMateriae ∧
  ¬ M.qualIniustitiaMortale.simpliciter .imperfectioActusSubreptitii ∧
  M.qualIniustitiaMortale.secundumQuid .exImperfectioneActus .imperfectioActusSubreptitii

/-- First-order doctrinal conjunction for Quaestio 60 (*De iudicio*, aa. 1–6). -/
def Q60Doctrine {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  -- q60.a1: Elicited by practical reason (prudence), inclined by justice in the will
  M.facultasCondicionisIudicii .certitudoPrudentiae = .ratioPractica ∧
  M.facultasCondicionisIudicii .inclinatioIustitiae = .voluntas ∧
  -- q60.a2: Three conditions of lawful judgment and exact defect mapping
  M.evalStatusIudicii (fun _ => true) = .iudiciumRectum ∧
  M.evalStatusIudicii (fun c => c != .inclinatioIustitiae) = .iudiciumIniquum ∧
  M.evalStatusIudicii (fun c => c != .auctoritasPublica) = .iudiciumUsurpatum ∧
  M.evalStatusIudicii (fun c => c != .certitudoPrudentiae) = .iudiciumTemerarium ∧
  -- q60.a3 & a4: Suspicion is temerarium; doubts interpreted for the best
  M.statusExFundamento .indiciaCertaEtProbata = .iudiciumRectum ∧
  M.statusExFundamento .levisSuspicio = .iudiciumTemerarium ∧
  M.regulaInDubiis .dubiumSineIndiciisMalitiae = .interpretatioInMelioremPartem ∧
  -- q60.a5: Written just law, non-law when contrary to natural right (¬ estLexVera), epikeia appeal to iusNaturale
  estLexVera (M.lexCasusIudicialis .lexScriptaIustaConcordansCasui) ∧
  estLexVera (M.lexCasusIudicialis .lexUniversalisDeficiensInCasuEpikeiae) ∧
  ¬ estLexVera (M.lexCasusIudicialis .statutumContraIusNaturale) ∧
  M.relatioIurisCasus.ipsaResIusta .lexScriptaIustaConcordansCasui ∧
  M.relatioIurisCasus.ipsaResIusta .lexUniversalisDeficiensInCasuEpikeiae ∧
  ¬ M.relatioIurisCasus.ipsaResIusta .statutumContraIusNaturale ∧
  M.relatioIurisCasus.ratioIuris (M.lexCasusIudicialis .lexScriptaIustaConcordansCasui) .lexScriptaIustaConcordansCasui ∧
  M.relatioIurisCasus.species .lexScriptaIustaConcordansCasui = .iusPositivum ∧
  M.relatioIurisCasus.species .lexUniversalisDeficiensInCasuEpikeiae = .iusNaturale ∧
  M.derivatioCasusLegis .lexScriptaIustaConcordansCasui = .determinatio ∧
  M.derivatioCasusLegis .lexUniversalisDeficiensInCasuEpikeiae = .conclusioExPrincipiis ∧
  -- q60.a6: Usurped judgment fails to bind subjects
  M.obligatSubditosSententia .iudiciumRectum = true ∧
  M.obligatSubditosSententia .iudiciumUsurpatum = false ∧
  M.obligatSubditosSententia .iudiciumIniquum = false

/-- First-order doctrinal conjunction for Quaestio 61 (*De partibus iustitiae*, aa. 1–4). -/
def Q61Doctrine {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  -- q61.a1: Part-to-part commutative vs. whole-to-part distributive ordering
  (∃ pPub pPriv : U, pPub ≠ pPriv ∧
    M.ordoPartiumIustitiae .iustitiaCommutativa pPriv pPub ∧
    M.ordoPartiumIustitiae .iustitiaDistributiva pPub pPriv ∧
    ¬ M.ordoPartiumIustitiae .iustitiaDistributiva pPriv pPub) ∧
  -- q61.a2: Both observe mediumRei; arithmetic vs. geometric equality
  M.mediumSpecieiIustitiae .iustitiaCommutativa = .mediumRei ∧
  M.mediumSpecieiIustitiae .iustitiaDistributiva = .mediumRei ∧
  M.proportionalitasSpeciei .iustitiaCommutativa = some .arithmetica ∧
  M.proportionalitasSpeciei .iustitiaDistributiva = some .geometrica ∧
  M.proportionalitasSpeciei .iustitiaLegalis = none ∧
  (∀ a b c d : Nat, M.aequalitasProportionalis .arithmetica a b c d ↔ a + d = b + c) ∧
  (∀ a b c d : Nat, M.aequalitasProportionalis .geometrica a b c d ↔ a * d = b * c) ∧
  -- q61.a3: Distinct proximate matters (exchanges vs. common goods)
  M.materiaProximaSpeciei .iustitiaCommutativa = some .commutatioVoluntariaEtInvoluntaria ∧
  M.materiaProximaSpeciei .iustitiaDistributiva = some .distributioBonorumCommunium ∧
  M.materiaProximaSpeciei .iustitiaLegalis = none ∧
  -- q61.a4: Contrapassum rejected simpliciter and in distributive justice; equivalent recompense secundum quid in commutative
  ¬ M.qualContrapassum.simpliciter .iustitiaCommutativa ∧
  ¬ M.qualContrapassum.simpliciter .iustitiaDistributiva ∧
  ¬ M.qualContrapassum.secundumQuid .quoadAequalitatemReiCommutativae .iustitiaDistributiva ∧
  M.qualContrapassum.secundumQuid .quoadAequalitatemReiCommutativae .iustitiaCommutativa

/-- First-order doctrinal conjunction for Quaestio 62 (*De restitutione*, aa. 1–8). -/
def Q62Doctrine {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  -- q62.a1: Restitution is an act of commutative justice
  (∀ m : ModusRestitutionis, M.speciesActusRestitutionis m = .iustitiaCommutativa) ∧
  -- q62.a2 & a6: Suppositional necessity for salvation (not absolute; owner remission removes obligation; votum suffices in impossibility)
  (∀ x : U, M.estPersonaRationalis x →
    M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus x ∧
    M.obligatioRestitutionisSalus .possessorReiAlienaeNonRemissae x ∧
    ¬ M.obligatioRestitutionisSalus .debitumRemissumAVeroDomino x ∧
    M.ordoModalis.necessariumExSuppositione (M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus x) ∧
    ¬ M.ordoModalis.necessariumAbsolute (M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus x)) ∧
  M.sufficitVotumRestituendi .impossibilitasPhysicaCumVoto = true ∧
  -- q62.a3: Exact quantitative equality in simple restitution vs. judicial penalty multiplication
  (∀ d : Nat, M.quantumRestituendum .restitutioSimplex false d = d ∧
    M.quantumRestituendum .restitutioSimplex true d = d ∧
    M.quantumRestituendum .compensatioAequivalens false d = d ∧
    M.quantumRestituendum .restitutioMultiplicataPoenalis false d = d ∧
    (d > 0 → M.quantumRestituendum .restitutioMultiplicataPoenalis true d > d)) ∧
  -- q62.a4: Unjust damage without taking binds to equivalent compensation; neither taking nor unjust damage binds not
  M.modusExCasuDamni .acceptioReiCumDamno = some .restitutioSimplex ∧
  M.modusExCasuDamni .damnumIniustumSineAcceptione = some .compensatioAequivalens ∧
  M.modusExCasuDamni .necAcceptioNecDamnumIniustum = none ∧
  -- q62.a5: Restitution to true owner unless grave danger requires safekeeping / pious uses
  M.dispositioErgaDominum .dominusSinePericuloGravi = .reddereDirecteVeroDomino ∧
  M.dispositioErgaDominum .dominusSubPericuloGraviNocendi = .retinereCustodiaeVelPiisUsibus ∧
  -- q62.a7: 6 positive modes bind all cooperators subsidiarily; 3 negative modes bind iff bound by office; full restitution discharges all
  (∀ x : U, M.estPersonaRationalis x →
    M.ordoCooperationis .iussio x false = .obligatioSubsidiariaCooperatoris ∧
    M.ordoCooperationis .consilium x false = .obligatioSubsidiariaCooperatoris ∧
    M.ordoCooperationis .consensus x false = .obligatioSubsidiariaCooperatoris ∧
    M.ordoCooperationis .palpo x false = .obligatioSubsidiariaCooperatoris ∧
    M.ordoCooperationis .receptatio x false = .obligatioSubsidiariaCooperatoris ∧
    M.ordoCooperationis .participatio x false = .obligatioSubsidiariaCooperatoris ∧
    (M.teneturExOfficioImpedire x = true →
      M.ordoCooperationis .mutus x false = .obligatioSubsidiariaCooperatoris ∧
      M.ordoCooperationis .nonObstans x false = .obligatioSubsidiariaCooperatoris ∧
      M.ordoCooperationis .nonManifestans x false = .obligatioSubsidiariaCooperatoris) ∧
    (M.teneturExOfficioImpedire x = false →
      M.ordoCooperationis .mutus x false = .nullaObligatioRestituendi ∧
      M.ordoCooperationis .nonObstans x false = .nullaObligatioRestituendi ∧
      M.ordoCooperationis .nonManifestans x false = .nullaObligatioRestituendi) ∧
    (∀ m : ModusCooperationisRestitutio, M.ordoCooperationis m x true = .nullaObligatioRestituendi)) ∧
  -- q62.a8: Immediate obligation simpliciter; lawful delay under 4 excusing conditions
  (∀ c : CondicioExcusansStatim, M.excusatDilationemStatim c = true) ∧
  M.qualRestitutioImmediata.simpliciter .ablatorIniustusNonRemissus ∧
  ¬ M.qualRestitutioImmediata.simpliciter .debitumRemissumAVeroDomino ∧
  M.qualRestitutioImmediata.secundumQuid .inCasuNecessitatisExtremaeVelExcusationis .ablatorIniustusNonRemissus

/-- First-order doctrinal conjunction for Quaestio 63 (*De acceptione personarum*, aa. 1–4). -/
def Q63Doctrine {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  -- q63.a1: Common temporal goods vs. private liberal gifts
  M.gravitasAcceptionisPersonarum .bonumTemporaleCommune .condicioPersonalisIrrelevans = .peccatumMortale ∧
  M.gravitasAcceptionisPersonarum .bonumTemporaleCommune .dignitasProportionataAdBonumCommune = .nullumPeccatum ∧
  M.gravitasAcceptionisPersonarum .donumPrivatumExLiberalitate .condicioPersonalisIrrelevans = .nullumPeccatum ∧
  M.corrumpitSpeciemIustitiae .bonumTemporaleCommune .iustitiaDistributiva = true ∧
  M.corrumpitSpeciemIustitiae .bonumTemporaleCommune .iustitiaCommutativa = false ∧
  -- q63.a2: Entrusted spiritual offices vs. sacraments to the suitably disposed & unowed grace
  M.gravitasAcceptionisPersonarum .officiumEcclesiasticumSpirituale .condicioPersonalisIrrelevans = .peccatumMortale ∧
  M.gravitasAcceptionisPersonarum .officiumEcclesiasticumSpirituale .idoneitasSpiritualisAdOfficium = .nullumPeccatum ∧
  M.gravitasAcceptionisPersonarum .sacramentumIdoneoVelGratiaGratisData .condicioPersonalisIrrelevans = .nullumPeccatum ∧
  -- q63.a3: Honor owed to virtue/office vs. extrinsic irrelevant condition
  M.gravitasAcceptionisPersonarum .honorExterior .condicioPersonalisIrrelevans = .peccatumMortale ∧
  M.gravitasAcceptionisPersonarum .honorExterior .virtusEtOfficiumHonoris = .nullumPeccatum ∧
  -- q63.a4: Judicial sentences corrupt BOTH distributive and commutative justice when departing from meritumCausae
  M.gravitasAcceptionisPersonarum .sententiaIudicialis .condicioPersonalisIrrelevans = .peccatumMortale ∧
  M.gravitasAcceptionisPersonarum .sententiaIudicialis .meritumCausaeIudicialis = .nullumPeccatum ∧
  M.corrumpitSpeciemIustitiae .sententiaIudicialis .iustitiaDistributiva = true ∧
  M.corrumpitSpeciemIustitiae .sententiaIudicialis .iustitiaCommutativa = true

/-- Restrictive first-order cluster body conjoining `ImplicitPremises` (`IP-0591..IP-0595`),
    `CarrierCorridorSound`, doctrinal clauses (`qq. 59-63`), and all 26 negatively-guarded `Disputatio` maps. -/
def RespondeoBody {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) : Prop :=
  ImplicitPremisesApplied M ∧
  CarrierCorridorSound M ∧
  Q59Doctrine M ∧
  Q60Doctrine M ∧
  Q61Doctrine M ∧
  Q62Doctrine M ∧
  Q63Doctrine M ∧
  DisputatioSoundness M

/-- Exposes `ImplicitPremisesApplied` from `RespondeoBody` (`Wave-2 H-09` active `M.ip` wiring). -/
theorem implicitPremises_apply_from_ip {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U)
    (hB : RespondeoBody M) : ImplicitPremisesApplied M :=
  hB.1

/-! ### Quaestio 59: De Iniustitia (4 Articles) -/

/--
@provenance st_id="II-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Iustitia", "IustitiaParticularis", "BonumCommune", "Ratio", "SecundumSe"]
@english_summary "Injustice is a general vice (illegalitas) opposing legal justice and a special vice opposing commutative/distributive justice, coinciding idemRe in external acts while differing ratione (IP-0591 & bridge_ip_0593_epikeia_ius_naturale). Certifies the non-bijective many-to-many Disputatio of q59.a1."
-/
theorem thm_II_II_q59_a1 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.ip.ip0591_illegalitas_bonum_commune ∧
    M.modusIniustitiaeOppositus .iustitiaLegalis = .vitiumGenerale ∧
    M.modusIniustitiaeOppositus .iustitiaCommutativa = .vitiumSpeciale ∧
    M.modusIniustitiaeOppositus .iustitiaLegalis ≠ M.modusIniustitiaeOppositus .iustitiaCommutativa ∧
    M.distRatioIniustitiae.idemRe ratioLegalis ratioParticularis ∧
    M.distRatioIniustitiae.differensRatione ratioLegalis ratioParticularis ∧
    (∃ D : DistinctioReEtRatione Ratio, D.differensRatione ratioLegalis ratioParticularis) ∧
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    disputatio_q59_a1 M := by
  have hQ59 := hB.2.2.1
  have hBr := bridge_ip_0593_epikeia_ius_naturale
    M.ip .iusNaturale .determinatio hB.1.2.2.1 (fun _ => ⟨rfl, rfl⟩)
  have hNe : M.modusIniustitiaeOppositus .iustitiaLegalis ≠
      M.modusIniustitiaeOppositus .iustitiaCommutativa := by
    rw [hQ59.1, hQ59.2.1]; decide
  exact ⟨hB.1.1, hQ59.1, hQ59.2.1, hNe, hQ59.2.2.2.1, hQ59.2.2.2.2.1,
    M.ip.bridge_ip0591_illegalitas hB.1.1, hBr.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q59.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Habitus", "Voluntarium", "PerSe", "PerAccidens", "Simpliciter"]
@english_summary "Acting unjustly from deliberate choice and habit is per se and simpliciter unjust, whereas acting from passion or ignorance without habit is per accidens (≠ perSe) and secundum quid via bridge_ip_0592_volenti_non_fit_iniuria_distinguo."
-/
theorem thm_II_II_q59_a2 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.causalitasPrincipiiIniusti .exElectioneEtHabitu = .perSe ∧
    M.causalitasPrincipiiIniusti .exPassioneVelIgnorantiaSineHabitu ≠ .perSe ∧
    M.qualIniusteAgere.simpliciter .exElectioneEtHabitu ∧
    ¬ M.qualIniusteAgere.simpliciter .exPassioneVelIgnorantiaSineHabitu ∧
    M.qualIniusteAgere.secundumQuid .perAccidensSineHabitu .exPassioneVelIgnorantiaSineHabitu ∧
    disputatio_q59_a2 M := by
  have hQ59 := hB.2.2.1.2.2.2.2.2
  have hBr := bridge_ip_0592_volenti_non_fit_iniuria_distinguo
    M.ip M.qualIniusteAgere .exPassioneVelIgnorantiaSineHabitu .perAccidensSineHabitu
    (M.causalitasPrincipiiIniusti .exPassioneVelIgnorantiaSineHabitu)
    hB.1.2.1 (fun _ => ⟨hQ59.2.1, hQ59.2.2.2.1, hQ59.2.2.2.2.1⟩)
  exact ⟨hQ59.1, hBr.1, hQ59.2.2.1, hBr.2.1, hBr.2.2,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q59.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "PerSe", "PerAccidens", "Simpliciter", "Iustitia"]
@english_summary "Volenti non fit iniuria (bridge_ip_0592_volenti_non_fit_iniuria_distinguo): formal suffering of injustice requires distinct agents and volens = false; willingly endured harm is suffering injustice only per accidens and secundum quid."
-/
theorem thm_II_II_q59_a3 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    (∀ a b : U, ¬ M.patiturIniustumFormaliter a b true) ∧
    (∃ a b : U, M.patiturIniustumFormaliter a b false) ∧
    CausalitasModus.perAccidens ≠ CausalitasModus.perSe ∧
    ¬ M.qualPatiVolens.simpliciter ratioPatiVolens ∧
    M.qualPatiVolens.secundumQuid .perAccidensQuoadNocumentum ratioPatiVolens ∧
    disputatio_q59_a3 M := by
  rcases hB.2.1.1 with ⟨pPub, pPriv, hNe, hRPub, hRPriv, _⟩
  have hQ59 := hB.2.2.1.2.2.2.2.2.2.2.2.2.2
  have hBr := bridge_ip_0592_volenti_non_fit_iniuria_distinguo
    M.ip M.qualPatiVolens ratioPatiVolens .perAccidensQuoadNocumentum .perAccidens
    hB.1.2.1 (fun _ => ⟨rfl, hQ59.2.1, hQ59.2.2.1⟩)
  have hNoVol : ∀ a b : U, ¬ M.patiturIniustumFormaliter a b true := by
    intro a b hP
    have hF := ((hQ59.1 a b true).mp hP).2.2.2
    cases hF
  have hExInv : M.patiturIniustumFormaliter pPub pPriv false :=
    (hQ59.1 pPub pPriv false).mpr ⟨hNe, hRPub, hRPriv, rfl⟩
  exact ⟨hNoVol, ⟨pPub, pPriv, hExInv⟩, hBr.1, hBr.2.1, hBr.2.2,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q59.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "Vitium", "PerAccidens", "Simpliciter", "Iustitia"]
@english_summary "Injustice is mortal ex genere and estActusMalusSimpliciter via ActionCorridor.malum_ex_obiecto_non_excusatur_fine, while parvitasMateriae and imperfectioActus reduce it to venial sin per accidens (bridge_ip_0592_volenti_non_fit_iniuria_distinguo)."
-/
theorem thm_II_II_q59_a4 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.gravitasIniustitiae .plenitudoActusInMateriaGravi = .peccatumMortale ∧
    M.gravitasIniustitiae .parvitasMateriae = .peccatumVeniale ∧
    M.gravitasIniustitiae .imperfectioActusSubreptitii = .peccatumVeniale ∧
    ¬ M.qualIniustitiaMortale.simpliciter .parvitasMateriae ∧
    M.qualIniustitiaMortale.secundumQuid .exParvitateMateriae .parvitasMateriae ∧
    (∀ x : U, M.estPersonaRationalis x →
      estActusMalusSimpliciter (M.actusMoralisDeIustitia .iniuriaContraProximumEtLegem x) ∧
      ¬ estActusBonusSimpliciter (M.actusMoralisDeIustitia .iniuriaContraProximumEtLegem x)) ∧
    disputatio_q59_a4 M := by
  have hQ59 := hB.2.2.1.2.2.2.2.2.2.2.2.2.2.2.2.2
  have hBr := bridge_ip_0592_volenti_non_fit_iniuria_distinguo
    M.ip M.qualIniustitiaMortale .parvitasMateriae .exParvitateMateriae .perAccidens
    hB.1.2.1 (fun _ => ⟨rfl, hQ59.2.2.2.2.1, hQ59.2.2.2.2.2.1⟩)
  refine ⟨hQ59.1, hQ59.2.1, hQ59.2.2.1, hBr.2.1, hBr.2.2, ?_,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩
  intro x hRx
  have hAct := hB.2.1.2.2.2 x hRx
  exact malum_ex_obiecto_non_excusatur_fine _ hAct.2.2.1 hAct.2.2.2.1

/-! ### Quaestio 60: De Iudicio (6 Articles) -/

/--
@provenance st_id="II-II.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Ratio", "Virtus", "Habitus"]
@english_summary "Judgment is elicited as an act of practical reason (ratioPractica) yet inclined by the habit of justice in the will (voluntas), producing estActusBonusSimpliciter (verified alongside bridge_ip_0593_epikeia_ius_naturale)."
-/
theorem thm_II_II_q60_a1 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.facultasCondicionisIudicii .certitudoPrudentiae = .ratioPractica ∧
    M.facultasCondicionisIudicii .inclinatioIustitiae = .voluntas ∧
    M.facultasCondicionisIudicii .certitudoPrudentiae ≠
      M.facultasCondicionisIudicii .inclinatioIustitiae ∧
    (∀ x : U, M.estPersonaRationalis x →
      estActusBonusSimpliciter (M.actusMoralisDeIustitia .iudiciumPublicumRectum x)) ∧
    M.relatioIurisCasus.species .lexUniversalisDeficiensInCasuEpikeiae ≠ .iusPositivum ∧
    disputatio_q60_a1 M := by
  have hQ60 := hB.2.2.2.1
  have hBr := bridge_ip_0593_epikeia_ius_naturale
    M.ip (M.relatioIurisCasus.species .lexUniversalisDeficiensInCasuEpikeiae)
    (M.derivatioCasusLegis .lexScriptaIustaConcordansCasui)
    hB.1.2.2.1 (fun _ => ⟨hQ60.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1, hQ60.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩)
  have hNe : M.facultasCondicionisIudicii .certitudoPrudentiae ≠
      M.facultasCondicionisIudicii .inclinatioIustitiae := by
    rw [hQ60.1, hQ60.2.1]; decide
  exact ⟨hQ60.1, hQ60.2.1, hNe, fun x hRx => (hB.2.1.2.2.2 x hRx).1, hBr.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q60.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ratio", "Virtus", "Vitium", "BonumCommune"]
@english_summary "Lawful judgment requires all three conditions (justice, authority, prudence); dropping any one yields iudiciumIniquum, iudiciumUsurpatum, or iudiciumTemerarium, all distinct from iudiciumRectum (bridge_ip_0593_epikeia_ius_naturale)."
-/
theorem thm_II_II_q60_a2 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.evalStatusIudicii (fun _ => true) = .iudiciumRectum ∧
    M.evalStatusIudicii (fun c => c != .inclinatioIustitiae) = .iudiciumIniquum ∧
    M.evalStatusIudicii (fun c => c != .auctoritasPublica) = .iudiciumUsurpatum ∧
    M.evalStatusIudicii (fun c => c != .certitudoPrudentiae) = .iudiciumTemerarium ∧
    DerivatioLegis.determinatio ≠ DerivatioLegis.conclusioExPrincipiis ∧
    disputatio_q60_a2 M := by
  have hQ60 := hB.2.2.2.1
  have hBr := bridge_ip_0593_epikeia_ius_naturale
    M.ip .iusNaturale .determinatio hB.1.2.2.1 (fun _ => ⟨rfl, rfl⟩)
  exact ⟨hQ60.2.2.1, hQ60.2.2.2.1, hQ60.2.2.2.2.1, hQ60.2.2.2.2.2.1, hBr.2,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q60.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Vitium", "Ratio", "Accidens"]
@english_summary "Judgment from mere suspicion is rash (iudiciumTemerarium ≠ iudiciumRectum) and estActusMalusSimpliciter via ActionCorridor.malum_ex_obiecto_non_excusatur_fine (bridge_ip_0593_epikeia_ius_naturale)."
-/
theorem thm_II_II_q60_a3 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.statusExFundamento .indiciaCertaEtProbata = .iudiciumRectum ∧
    M.statusExFundamento .levisSuspicio = .iudiciumTemerarium ∧
    M.statusExFundamento .levisSuspicio ≠ M.statusExFundamento .indiciaCertaEtProbata ∧
    (∀ x : U, M.estPersonaRationalis x →
      estActusMalusSimpliciter (M.actusMoralisDeIustitia .iudiciumTemerariumExSuspicione x) ∧
      ¬ estActusBonusSimpliciter (M.actusMoralisDeIustitia .iudiciumTemerariumExSuspicione x)) ∧
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    disputatio_q60_a3 M := by
  have hQ60 := hB.2.2.2.1.2.2.2.2.2.2
  have hBr := bridge_ip_0593_epikeia_ius_naturale
    M.ip .iusNaturale .determinatio hB.1.2.2.1 (fun _ => ⟨rfl, rfl⟩)
  have hNe : M.statusExFundamento .levisSuspicio ≠ M.statusExFundamento .indiciaCertaEtProbata := by
    rw [hQ60.1, hQ60.2.1]; decide
  refine ⟨hQ60.1, hQ60.2.1, hNe, ?_, hBr.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩
  intro x hRx
  have hAct := hB.2.1.2.2.2 x hRx
  exact malum_ex_obiecto_non_excusatur_fine _ hAct.2.2.2.2.1 hAct.2.2.2.2.2.1

/--
@provenance st_id="II-II.q60.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ratio", "Simpliciter", "Persona"]
@english_summary "Doubts without manifest indications of malice must be interpreted for the best (interpretatioInMelioremPartem ≠ condemnatioDefinitivaExDubio), preserving practical caution (bridge_ip_0593_epikeia_ius_naturale)."
-/
theorem thm_II_II_q60_a4 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.regulaInDubiis .dubiumSineIndiciisMalitiae = .interpretatioInMelioremPartem ∧
    M.regulaInDubiis .dubiumSineIndiciisMalitiae ≠ .condemnatioDefinitivaExDubio ∧
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    disputatio_q60_a4 M := by
  have hReg := hB.2.2.2.1.2.2.2.2.2.2.2.2.1
  have hBr := bridge_ip_0593_epikeia_ius_naturale
    M.ip .iusNaturale .determinatio hB.1.2.2.1 (fun _ => ⟨rfl, rfl⟩)
  have hNe : M.regulaInDubiis .dubiumSineIndiciisMalitiae ≠ .condemnatioDefinitivaExDubio := by
    rw [hReg]; decide
  exact ⟨hReg, hNe, hBr.1, hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q60.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "IusNaturale", "IusPositivum", "Determinatio", "BonumCommune", "Ratio"]
@english_summary "Judgment follows valid written law (estLexVera), rejects statutes contrary to natural right (¬ estLexVera), and applies epikeia via bridge_ip_0593_epikeia_ius_naturale when universal positive law fails in a particular case. Certifies non-bijective q60.a5 (DirectResp OBJ_3)."
-/
theorem thm_II_II_q60_a5 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    estLexVera (M.lexCasusIudicialis .lexScriptaIustaConcordansCasui) ∧
    ¬ estLexVera (M.lexCasusIudicialis .statutumContraIusNaturale) ∧
    ¬ M.relatioIurisCasus.ipsaResIusta .statutumContraIusNaturale ∧
    M.relatioIurisCasus.ipsaResIusta .lexUniversalisDeficiensInCasuEpikeiae ∧
    M.relatioIurisCasus.species .lexUniversalisDeficiensInCasuEpikeiae ≠ .iusPositivum ∧
    M.derivatioCasusLegis .lexScriptaIustaConcordansCasui ≠ .conclusioExPrincipiis ∧
    disputatio_q60_a5 M := by
  have hE := hB.2.2.2.1.2.2.2.2.2.2.2.2.2
  have hBr := bridge_ip_0593_epikeia_ius_naturale
    M.ip (M.relatioIurisCasus.species .lexUniversalisDeficiensInCasuEpikeiae)
    (M.derivatioCasusLegis .lexScriptaIustaConcordansCasui)
    hB.1.2.2.1 (fun _ => ⟨hE.2.2.2.2.2.2.2.2.1, hE.2.2.2.2.2.2.2.2.2.1⟩)
  exact ⟨hE.1, hE.2.2.1, hE.2.2.2.2.2.1, hE.2.2.2.2.1, hBr.1, hBr.2,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q60.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "BonumCommune", "Lex", "Vitium", "Persona"]
@english_summary "Usurped judgment lacking public authority fails to bind subjects (obligatSubditosSententia = false) and is estActusMalusSimpliciter via ActionCorridor.malum_ex_obiecto_non_excusatur_fine (bridge_ip_0593_epikeia_ius_naturale)."
-/
theorem thm_II_II_q60_a6 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.obligatSubditosSententia .iudiciumRectum = true ∧
    M.obligatSubditosSententia .iudiciumUsurpatum = false ∧
    (∀ x : U, M.estPersonaRationalis x →
      estActusMalusSimpliciter (M.actusMoralisDeIustitia .iudiciumUsurpatumSineAuctoritate x) ∧
      ¬ estActusBonusSimpliciter (M.actusMoralisDeIustitia .iudiciumUsurpatumSineAuctoritate x)) ∧
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    disputatio_q60_a6 M := by
  have hOb := hB.2.2.2.1.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
  have hBr := bridge_ip_0593_epikeia_ius_naturale
    M.ip .iusNaturale .determinatio hB.1.2.2.1 (fun _ => ⟨rfl, rfl⟩)
  refine ⟨hOb.1, hOb.2.1, ?_, hBr.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩
  intro x hRx
  have hAct := hB.2.1.2.2.2 x hRx
  exact malum_ex_obiecto_non_excusatur_fine _ hAct.2.2.2.2.2.2.1 hAct.2.2.2.2.2.2.2.1

/-! ### Quaestio 61: De Partibus Iustitiae (4 Articles) -/

/--
@provenance st_id="II-II.q61.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "IustitiaDistributiva", "BonumCommune", "Virtus", "Persona"]
@english_summary "Particular justice divides into commutative justice (part-to-part) and distributive justice (whole-to-part, asymmetric), both distinct from legal justice (IP-0594)."
-/
theorem thm_II_II_q61_a1 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.ip.ip0594_commensurabilitas_medii_rei ∧
    (∃ pPub pPriv : U, pPub ≠ pPriv ∧
      M.ordoPartiumIustitiae .iustitiaCommutativa pPriv pPub ∧
      M.ordoPartiumIustitiae .iustitiaDistributiva pPub pPriv ∧
      ¬ M.ordoPartiumIustitiae .iustitiaDistributiva pPriv pPub) ∧
    MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis ∧
    disputatio_q61_a1 M := by
  exact ⟨hB.1.2.2.2.1, hB.2.2.2.2.1.1, M.ip.bridge_ip0594_commensurabilitas hB.1.2.2.2.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q61.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "IustitiaDistributiva", "Ratio", "Persona", "MediumRei"]
@english_summary "Commutative and distributive justice both observe mediumRei (≠ mediumRationis via bridge_ip_0595_restitutio_necessitas_suppositionis & IP-0594), distinguished by quantitative arithmetic equality (a + d = b + c) versus geometric proportion (a * d = b * c)."
-/
theorem thm_II_II_q61_a2 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.mediumSpecieiIustitiae .iustitiaCommutativa = .mediumRei ∧
    M.mediumSpecieiIustitiae .iustitiaDistributiva = .mediumRei ∧
    M.mediumSpecieiIustitiae .iustitiaCommutativa ≠ .mediumRationis ∧
    M.proportionalitasSpeciei .iustitiaCommutativa ≠ M.proportionalitasSpeciei .iustitiaDistributiva ∧
    M.aequalitasProportionalis .arithmetica 6 4 3 1 ∧
    ¬ M.aequalitasProportionalis .geometrica 6 4 3 1 ∧
    M.aequalitasProportionalis .geometrica 6 3 4 2 ∧
    disputatio_q61_a2 M := by
  rcases hB.2.1.1 with ⟨pPub, _, _, hRPub, _⟩
  have hQ61 := hB.2.2.2.2.1.2
  have hQ62p := hB.2.2.2.2.2.1.2.1 pPub hRPub
  have hBr := bridge_ip_0595_restitutio_necessitas_suppositionis
    M.ip M.ordoModalis (M.mediumSpecieiIustitiae .iustitiaCommutativa)
    (M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus pPub)
    hB.1.2.2.2.2 (fun _ => ⟨hQ61.1, hQ62p.2.2.2.1, hQ62p.2.2.2.2⟩)
  have hPNe : M.proportionalitasSpeciei .iustitiaCommutativa ≠
      M.proportionalitasSpeciei .iustitiaDistributiva := by
    rw [hQ61.2.2.1, hQ61.2.2.2.1]; decide
  have hArith : M.aequalitasProportionalis .arithmetica 6 4 3 1 :=
    (hQ61.2.2.2.2.2.1 6 4 3 1).mpr (by decide)
  have hNotGeom : ¬ M.aequalitasProportionalis .geometrica 6 4 3 1 := by
    intro hG
    have hEq := (hQ61.2.2.2.2.2.2.1 6 4 3 1).mp hG
    omega
  have hGeom : M.aequalitasProportionalis .geometrica 6 3 4 2 :=
    (hQ61.2.2.2.2.2.2.1 6 3 4 2).mpr (by decide)
  exact ⟨hQ61.1, hQ61.2.1, hBr.1, hPNe, hArith, hNotGeom, hGeom,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q61.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "IustitiaDistributiva", "Persona", "Ratio", "Natura"]
@english_summary "Commutative and distributive justice differ formally in their proximate matter (voluntary/involuntary exchanges vs. distribution of common goods). Certifies non-bijective q61.a3 (0 RES, DirectResp OBJ_1..3)."
-/
theorem thm_II_II_q61_a3 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.materiaProximaSpeciei .iustitiaCommutativa = some .commutatioVoluntariaEtInvoluntaria ∧
    M.materiaProximaSpeciei .iustitiaDistributiva = some .distributioBonorumCommunium ∧
    M.materiaProximaSpeciei .iustitiaCommutativa ≠ M.materiaProximaSpeciei .iustitiaDistributiva ∧
    disputatio_q61_a3 M := by
  have hMat := hB.2.2.2.2.1.2.2.2.2.2.2.2.2
  have hNe : M.materiaProximaSpeciei .iustitiaCommutativa ≠
      M.materiaProximaSpeciei .iustitiaDistributiva := by
    rw [hMat.1, hMat.2.1]; decide
  exact ⟨hMat.1, hMat.2.1, hNe,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q61.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "IustitiaDistributiva", "Simpliciter", "Ratio"]
@english_summary "Contrapassum is rejected simpliciter and in distributive justice, holding only secundum quid as proportional commutative recompense via bridge_ip_0592_volenti_non_fit_iniuria_distinguo."
-/
theorem thm_II_II_q61_a4 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    ¬ M.qualContrapassum.simpliciter .iustitiaCommutativa ∧
    ¬ M.qualContrapassum.simpliciter .iustitiaDistributiva ∧
    ¬ M.qualContrapassum.secundumQuid .quoadAequalitatemReiCommutativae .iustitiaDistributiva ∧
    M.qualContrapassum.secundumQuid .quoadAequalitatemReiCommutativae .iustitiaCommutativa ∧
    disputatio_q61_a4 M := by
  have hC := hB.2.2.2.2.1.2.2.2.2.2.2.2.2.2.2.2
  have hBr := bridge_ip_0592_volenti_non_fit_iniuria_distinguo
    M.ip M.qualContrapassum .iustitiaCommutativa .quoadAequalitatemReiCommutativae .perAccidens
    hB.1.2.1 (fun _ => ⟨rfl, hC.1, hC.2.2.2⟩)
  exact ⟨hBr.2.1, hC.2.1, hC.2.2.1, hBr.2.2,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/-! ### Quaestio 62: De Restitutione (8 Articles) -/

/--
@provenance st_id="II-II.q62.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "Ius", "Virtus", "Ratio", "MediumRei"]
@english_summary "Restitution is properly an act of commutative justice (≠ distributive justice), re-establishing mediumRei (≠ mediumRationis via bridge_ip_0595_restitutio_necessitas_suppositionis) as estActusBonusSimpliciter."
-/
theorem thm_II_II_q62_a1 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.speciesActusRestitutionis .restitutioSimplex = .iustitiaCommutativa ∧
    M.speciesActusRestitutionis .restitutioSimplex ≠ .iustitiaDistributiva ∧
    M.mediumSpecieiIustitiae .iustitiaCommutativa ≠ .mediumRationis ∧
    (∀ x : U, M.estPersonaRationalis x →
      estActusBonusSimpliciter (M.actusMoralisDeIustitia .restitutioReiAblatae x)) ∧
    disputatio_q62_a1 M := by
  rcases hB.2.1.1 with ⟨pPub, _, _, hRPub, _⟩
  have hQ62 := hB.2.2.2.2.2.1
  have hSp := hQ62.1 .restitutioSimplex
  have hQ62p := hQ62.2.1 pPub hRPub
  have hBr := bridge_ip_0595_restitutio_necessitas_suppositionis
    M.ip M.ordoModalis (M.mediumSpecieiIustitiae .iustitiaCommutativa)
    (M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus pPub)
    hB.1.2.2.2.2 (fun _ => ⟨hB.2.2.2.2.1.2.1, hQ62p.2.2.2.1, hQ62p.2.2.2.2⟩)
  have hNe : M.speciesActusRestitutionis .restitutioSimplex ≠ .iustitiaDistributiva := by
    rw [hSp]; decide
  exact ⟨hSp, hNe, hBr.1, fun x hRx => (hB.2.1.2.2.2 x hRx).2.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q62.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "PeccatumMortale", "Voluntarium", "Simpliciter"]
@english_summary "Restitution is necessary for salvation by suppositional necessity (implying possibile while excluding necessariumAbsolute via bridge_ip_0595_restitutio_necessitas_suppositionis), removed by owner remission, and satisfied by votum restituendi under physical impossibility."
-/
theorem thm_II_II_q62_a2 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    (∀ x : U, M.estPersonaRationalis x →
      M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus x ∧
      ¬ M.obligatioRestitutionisSalus .debitumRemissumAVeroDomino x ∧
      M.ordoModalis.necessariumExSuppositione (M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus x) ∧
      M.ordoModalis.possibile (M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus x) ∧
      ¬ M.ordoModalis.necessariumAbsolute (M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus x)) ∧
    M.sufficitVotumRestituendi .impossibilitasPhysicaCumVoto = true ∧
    disputatio_q62_a2 M := by
  have hQ62 := hB.2.2.2.2.2.1
  refine ⟨?_, hQ62.2.2.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩
  intro x hRx
  have hx := hQ62.2.1 x hRx
  have hBr := bridge_ip_0595_restitutio_necessitas_suppositionis
    M.ip M.ordoModalis (M.mediumSpecieiIustitiae .iustitiaCommutativa)
    (M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus x)
    hB.1.2.2.2.2 (fun _ => ⟨hB.2.2.2.2.1.2.1, hx.2.2.2.1, hx.2.2.2.2⟩)
  exact ⟨hx.1, hx.2.2.1, hx.2.2.2.1, hBr.2.1, hBr.2.2⟩

/--
@provenance st_id="II-II.q62.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "Ius", "Ratio", "Lex"]
@english_summary "Simple restitution restores exact quantitative loss (quantumRestituendum = d), whereas punitive multiplication exceeds d only upon judicial sentence (bridge_ip_0595_restitutio_necessitas_suppositionis). Certifies non-bijective q62.a3 (DirectResp OBJ_1)."
-/
theorem thm_II_II_q62_a3 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    (∀ d : Nat, M.quantumRestituendum .restitutioSimplex false d = d ∧
      M.quantumRestituendum .restitutioMultiplicataPoenalis false d = d ∧
      (d > 0 → M.quantumRestituendum .restitutioMultiplicataPoenalis true d > d)) ∧
    M.mediumSpecieiIustitiae .iustitiaCommutativa ≠ .mediumRationis ∧
    disputatio_q62_a3 M := by
  rcases hB.2.1.1 with ⟨pPub, _, _, hRPub, _⟩
  have hQ62 := hB.2.2.2.2.2.1
  have hx := hQ62.2.1 pPub hRPub
  have hBr := bridge_ip_0595_restitutio_necessitas_suppositionis
    M.ip M.ordoModalis (M.mediumSpecieiIustitiae .iustitiaCommutativa)
    (M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus pPub)
    hB.1.2.2.2.2 (fun _ => ⟨hB.2.2.2.2.1.2.1, hx.2.2.2.1, hx.2.2.2.2⟩)
  refine ⟨fun d => ?_, hBr.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩
  have hd := hQ62.2.2.2.1 d
  exact ⟨hd.1, hd.2.2.2.1, hd.2.2.2.2⟩

/--
@provenance st_id="II-II.q62.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "Accidens", "PerSe", "Ius"]
@english_summary "Causing unjust loss without taking binds to compensatioAequivalens, whereas absent both taking and unjust loss modusExCasuDamni = none (bridge_ip_0595_restitutio_necessitas_suppositionis). Certifies non-bijective q62.a4 (DirectResp OBJ_1, OBJ_2)."
-/
theorem thm_II_II_q62_a4 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.modusExCasuDamni .acceptioReiCumDamno = some .restitutioSimplex ∧
    M.modusExCasuDamni .damnumIniustumSineAcceptione = some .compensatioAequivalens ∧
    M.modusExCasuDamni .necAcceptioNecDamnumIniustum = none ∧
    M.mediumSpecieiIustitiae .iustitiaCommutativa ≠ .mediumRationis ∧
    disputatio_q62_a4 M := by
  rcases hB.2.1.1 with ⟨pPub, _, _, hRPub, _⟩
  have hQ62 := hB.2.2.2.2.2.1
  have hx := hQ62.2.1 pPub hRPub
  have hBr := bridge_ip_0595_restitutio_necessitas_suppositionis
    M.ip M.ordoModalis (M.mediumSpecieiIustitiae .iustitiaCommutativa)
    (M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus pPub)
    hB.1.2.2.2.2 (fun _ => ⟨hB.2.2.2.2.1.2.1, hx.2.2.2.1, hx.2.2.2.2⟩)
  have hCas := hQ62.2.2.2.2
  exact ⟨hCas.1, hCas.2.1, hCas.2.2.1, hBr.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q62.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "BonumCommune", "Persona", "Ratio"]
@english_summary "Restitution is normally rendered directly to the true owner, but withheld for safekeeping or pious uses when immediate return threatens grave harm (bridge_ip_0595_restitutio_necessitas_suppositionis)."
-/
theorem thm_II_II_q62_a5 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.dispositioErgaDominum .dominusSinePericuloGravi = .reddereDirecteVeroDomino ∧
    M.dispositioErgaDominum .dominusSubPericuloGraviNocendi = .retinereCustodiaeVelPiisUsibus ∧
    M.dispositioErgaDominum .dominusSinePericuloGravi ≠
      M.dispositioErgaDominum .dominusSubPericuloGraviNocendi ∧
    M.mediumSpecieiIustitiae .iustitiaCommutativa ≠ .mediumRationis ∧
    disputatio_q62_a5 M := by
  rcases hB.2.1.1 with ⟨pPub, _, _, hRPub, _⟩
  have hQ62 := hB.2.2.2.2.2.1
  have hx := hQ62.2.1 pPub hRPub
  have hBr := bridge_ip_0595_restitutio_necessitas_suppositionis
    M.ip M.ordoModalis (M.mediumSpecieiIustitiae .iustitiaCommutativa)
    (M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus pPub)
    hB.1.2.2.2.2 (fun _ => ⟨hB.2.2.2.2.1.2.1, hx.2.2.2.1, hx.2.2.2.2⟩)
  have hDisp := hQ62.2.2.2.2.2.2.2
  have hNe : M.dispositioErgaDominum .dominusSinePericuloGravi ≠
      M.dispositioErgaDominum .dominusSubPericuloGraviNocendi := by
    rw [hDisp.1, hDisp.2.1]; decide
  exact ⟨hDisp.1, hDisp.2.1, hNe, hBr.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q62.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Persona", "PerSe"]
@english_summary "Both unjust takers and current possessors of unremitted alien property are bound to restore it unless remitted by the true owner (bridge_ip_0595_restitutio_necessitas_suppositionis)."
-/
theorem thm_II_II_q62_a6 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    (∀ x : U, M.estPersonaRationalis x →
      M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus x ∧
      M.obligatioRestitutionisSalus .possessorReiAlienaeNonRemissae x ∧
      ¬ M.obligatioRestitutionisSalus .debitumRemissumAVeroDomino x ∧
      M.ordoModalis.possibile (M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus x)) ∧
    disputatio_q62_a6 M := by
  have hQ62 := hB.2.2.2.2.2.1
  refine ⟨?_, hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩
  intro x hRx
  have hx := hQ62.2.1 x hRx
  have hBr := bridge_ip_0595_restitutio_necessitas_suppositionis
    M.ip M.ordoModalis (M.mediumSpecieiIustitiae .iustitiaCommutativa)
    (M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus x)
    hB.1.2.2.2.2 (fun _ => ⟨hB.2.2.2.2.1.2.1, hx.2.2.2.1, hx.2.2.2.2⟩)
  exact ⟨hx.1, hx.2.1, hx.2.2.1, hBr.2.1⟩

/--
@provenance st_id="II-II.q62.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "Consensus", "Participatio", "Iustitia", "Persona"]
@english_summary "All 6 positive cooperation modes bind subsidiarily, while the 3 negative modes (mutus, nonObstans, nonManifestans) bind officials (teneturExOfficioImpedire = true) and exempt private non-officials (= false), and full restitution by one discharges all in solidum (bridge_ip_0595_restitutio_necessitas_suppositionis)."
-/
theorem thm_II_II_q62_a7 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    (∃ pPub pPriv : U, pPub ≠ pPriv ∧
      M.ordoCooperationis .iussio pPriv false = .obligatioSubsidiariaCooperatoris ∧
      M.ordoCooperationis .consilium pPriv false = .obligatioSubsidiariaCooperatoris ∧
      M.ordoCooperationis .mutus pPub false = .obligatioSubsidiariaCooperatoris ∧
      M.ordoCooperationis .mutus pPriv false = .nullaObligatioRestituendi ∧
      M.ordoCooperationis .iussio pPub true = .nullaObligatioRestituendi) ∧
    M.mediumSpecieiIustitiae .iustitiaCommutativa ≠ .mediumRationis ∧
    disputatio_q62_a7 M := by
  rcases hB.2.1.1 with ⟨pPub, pPriv, hNe, hRPub, hRPriv, _, _, _, _, hOffPub, hOffPriv⟩
  have hQ62 := hB.2.2.2.2.2.1
  have hx := hQ62.2.1 pPub hRPub
  have hBr := bridge_ip_0595_restitutio_necessitas_suppositionis
    M.ip M.ordoModalis (M.mediumSpecieiIustitiae .iustitiaCommutativa)
    (M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus pPub)
    hB.1.2.2.2.2 (fun _ => ⟨hB.2.2.2.2.1.2.1, hx.2.2.2.1, hx.2.2.2.2⟩)
  have hCoop := hQ62.2.2.2.2.2.2.2.2.2.1
  have hCPub := hCoop pPub hRPub
  have hCPriv := hCoop pPriv hRPriv
  exact ⟨⟨pPub, pPriv, hNe, hCPriv.1, hCPriv.2.1,
    (hCPub.2.2.2.2.2.2.1 hOffPub).1, (hCPriv.2.2.2.2.2.2.2.1 hOffPriv).1,
    hCPub.2.2.2.2.2.2.2.2 .iussio⟩, hBr.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q62.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Voluntarium", "Simpliciter", "Ratio"]
@english_summary "Restitution is owed immediately simpliciter for unremitted taking, while all 4 excusing conditions lawfully defer physical execution secundum quid (bridge_ip_0595_restitutio_necessitas_suppositionis)."
-/
theorem thm_II_II_q62_a8 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    (∀ c : CondicioExcusansStatim, M.excusatDilationemStatim c = true) ∧
    M.qualRestitutioImmediata.simpliciter .ablatorIniustusNonRemissus ∧
    ¬ M.qualRestitutioImmediata.simpliciter .debitumRemissumAVeroDomino ∧
    M.qualRestitutioImmediata.secundumQuid .inCasuNecessitatisExtremaeVelExcusationis .ablatorIniustusNonRemissus ∧
    M.mediumSpecieiIustitiae .iustitiaCommutativa ≠ .mediumRationis ∧
    disputatio_q62_a8 M := by
  rcases hB.2.1.1 with ⟨pPub, _, _, hRPub, _⟩
  have hQ62 := hB.2.2.2.2.2.1
  have hx := hQ62.2.1 pPub hRPub
  have hBr := bridge_ip_0595_restitutio_necessitas_suppositionis
    M.ip M.ordoModalis (M.mediumSpecieiIustitiae .iustitiaCommutativa)
    (M.obligatioRestitutionisSalus .ablatorIniustusNonRemissus pPub)
    hB.1.2.2.2.2 (fun _ => ⟨hB.2.2.2.2.1.2.1, hx.2.2.2.1, hx.2.2.2.2⟩)
  have hSt := hQ62.2.2.2.2.2.2.2.2.2.2
  exact ⟨hSt.1, hSt.2.1, hSt.2.2.1, hSt.2.2.2, hBr.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/-! ### Quaestio 63: De Acceptione Personarum (4 Articles) -/

/--
@provenance st_id="II-II.q63.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaDistributiva", "Persona", "Vitium", "Ratio"]
@english_summary "Respect of persons in distributing common temporal goods for an irrelevant condition is mortal sin and estActusMalusSimpliciter opposing distributive justice, whereas private liberality incurs no sin (IP-0594 & bridge_ip_0593_epikeia_ius_naturale)."
-/
theorem thm_II_II_q63_a1 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.gravitasAcceptionisPersonarum .bonumTemporaleCommune .condicioPersonalisIrrelevans = .peccatumMortale ∧
    M.gravitasAcceptionisPersonarum .donumPrivatumExLiberalitate .condicioPersonalisIrrelevans = .nullumPeccatum ∧
    M.corrumpitSpeciemIustitiae .bonumTemporaleCommune .iustitiaDistributiva = true ∧
    M.corrumpitSpeciemIustitiae .bonumTemporaleCommune .iustitiaCommutativa = false ∧
    (∀ x : U, M.estPersonaRationalis x →
      estActusMalusSimpliciter (M.actusMoralisDeIustitia .acceptioPersonarumPraeterDignitatem x)) ∧
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    disputatio_q63_a1 M := by
  have hQ63 := hB.2.2.2.2.2.2.1
  have hBr := bridge_ip_0593_epikeia_ius_naturale
    M.ip .iusNaturale .determinatio hB.1.2.2.1 (fun _ => ⟨rfl, rfl⟩)
  refine ⟨hQ63.1, hQ63.2.2.1, hQ63.2.2.2.1, hQ63.2.2.2.2.1, ?_, hBr.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩
  intro x hRx
  have hAct := hB.2.1.2.2.2 x hRx
  exact (malum_ex_obiecto_non_excusatur_fine _ hAct.2.2.2.2.2.2.2.2.1 hAct.2.2.2.2.2.2.2.2.2).1

/--
@provenance st_id="II-II.q63.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaDistributiva", "Persona", "BonumCommune", "Vitium"]
@english_summary "Dispensing ecclesiastical spiritual offices for irrelevant personal conditions is mortal respect of persons, whereas conferring sacraments on the suitably disposed and gratuitous grace incur no sin (bridge_ip_0593_epikeia_ius_naturale)."
-/
theorem thm_II_II_q63_a2 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.gravitasAcceptionisPersonarum .officiumEcclesiasticumSpirituale .condicioPersonalisIrrelevans = .peccatumMortale ∧
    M.gravitasAcceptionisPersonarum .officiumEcclesiasticumSpirituale .idoneitasSpiritualisAdOfficium = .nullumPeccatum ∧
    M.gravitasAcceptionisPersonarum .sacramentumIdoneoVelGratiaGratisData .condicioPersonalisIrrelevans = .nullumPeccatum ∧
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    disputatio_q63_a2 M := by
  have hSp := hB.2.2.2.2.2.2.1.2.2.2.2.2
  have hBr := bridge_ip_0593_epikeia_ius_naturale
    M.ip .iusNaturale .determinatio hB.1.2.2.1 (fun _ => ⟨rfl, rfl⟩)
  exact ⟨hSp.1, hSp.2.1, hSp.2.2.1, hBr.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q63.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaDistributiva", "Persona", "Virtus", "Ratio"]
@english_summary "Honor paid for virtue or rightful office incurs no sin, whereas honor paid for an extrinsic irrelevant attribute is mortal respect of persons. Certifies non-bijective q63.a3 (0 RES, DirectResp OBJ_1..3)."
-/
theorem thm_II_II_q63_a3 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.gravitasAcceptionisPersonarum .honorExterior .condicioPersonalisIrrelevans = .peccatumMortale ∧
    M.gravitasAcceptionisPersonarum .honorExterior .virtusEtOfficiumHonoris = .nullumPeccatum ∧
    M.gravitasAcceptionisPersonarum .honorExterior .condicioPersonalisIrrelevans ≠
      M.gravitasAcceptionisPersonarum .honorExterior .virtusEtOfficiumHonoris ∧
    disputatio_q63_a3 M := by
  have hHon := hB.2.2.2.2.2.2.1.2.2.2.2.2.2.2.2
  have hNe : M.gravitasAcceptionisPersonarum .honorExterior .condicioPersonalisIrrelevans ≠
      M.gravitasAcceptionisPersonarum .honorExterior .virtusEtOfficiumHonoris := by
    rw [hHon.1, hHon.2.1]; decide
  exact ⟨hHon.1, hHon.2.1, hNe,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/--
@provenance st_id="II-II.q63.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaDistributiva", "IustitiaParticularis", "Persona", "Ratio", "Vitium"]
@english_summary "Respect of persons in judicial sentences departs from meritumCausaeIudicialis, rendering the judgment iudiciumIniquum and uniquely corrupting BOTH distributive and commutative justice (bridge_ip_0593_epikeia_ius_naturale)."
-/
theorem thm_II_II_q63_a4 {U : Type} (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.gravitasAcceptionisPersonarum .sententiaIudicialis .condicioPersonalisIrrelevans = .peccatumMortale ∧
    M.gravitasAcceptionisPersonarum .sententiaIudicialis .meritumCausaeIudicialis = .nullumPeccatum ∧
    M.corrumpitSpeciemIustitiae .sententiaIudicialis .iustitiaDistributiva = true ∧
    M.corrumpitSpeciemIustitiae .sententiaIudicialis .iustitiaCommutativa = true ∧
    M.evalStatusIudicii (fun c => c != .inclinatioIustitiae) = .iudiciumIniquum ∧
    SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum ∧
    disputatio_q63_a4 M := by
  have hIud := hB.2.2.2.2.2.2.1.2.2.2.2.2.2.2.2.2.2
  have hBr := bridge_ip_0593_epikeia_ius_naturale
    M.ip .iusNaturale .determinatio hB.1.2.2.1 (fun _ => ⟨rfl, rfl⟩)
  exact ⟨hIud.1, hIud.2.1, hIud.2.2.1, hIud.2.2.2, hB.2.2.2.1.2.2.2.1, hBr.1,
    hB.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

/-! ### Non-Bijective *Disputatio* Landmarks & Physics-Invariance Theorems -/

/--
@provenance st_id="II-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "BonumCommune", "IustitiaParticularis"]
@english_summary "Certifies all 6 non-bijective Disputatio articles (q59.a1 many-to-many merged replies, q60.a5 DirectResp OBJ_3, q61.a3 0 RES, q62.a3 shifted replies, q62.a4 shifted reply, q63.a3 0 RES) together with explicit Option = none negative guards."
-/
theorem disputatio_all_non_bijective_landmarks {U : Type}
    (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus .q59_a1 = true ∧
    M.estArticulusNonBijectivus .q60_a5 = true ∧
    M.estArticulusNonBijectivus .q61_a3 = true ∧
    M.estArticulusNonBijectivus .q62_a3 = true ∧
    M.estArticulusNonBijectivus .q62_a4 = true ∧
    M.estArticulusNonBijectivus .q63_a3 = true ∧
    M.disputatioEdge .q59_a1 1 2 = none ∧
    M.disputatioEdge .q60_a5 3 3 = none ∧
    M.disputatioEdge .q61_a3 1 1 = none ∧
    M.disputatioEdge .q62_a3 1 1 = none ∧
    M.disputatioEdge .q62_a4 1 1 = none ∧
    M.disputatioEdge .q63_a3 1 1 = none := by
  have hD := hB.2.2.2.2.2.2.2
  have hNB := hD.2.2.2.2.2.1
  have hEdge := hD.2.2.2.2.2.2.1
  exact ⟨hNB .q59_a1, hNB .q60_a5, hNB .q61_a3, hNB .q62_a3, hNB .q62_a4, hNB .q63_a3,
    hEdge .q59_a1 1 2, hEdge .q60_a5 3 3, hEdge .q61_a3 1 1,
    hEdge .q62_a3 1 1, hEdge .q62_a4 1 1, hEdge .q63_a3 1 1⟩

/--
@provenance st_id="II-II.q60.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Lex", "IusNaturale", "Natura"]
@english_summary "Physics-invariance theorem (IP-PHYS-0591) certifying that first-order justice theses derived from RespondeoBody hold identically under both AristotelianPtolemaicCosmology and ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant {U : Type} [C : PhysicalCosmology]
    (M : II_II_Q59_Q63_DeIustitiaState U) (hB : RespondeoBody M) :
    (C.corpusCaelesteIncorruptibile →
      M.speciesActusRestitutionis .restitutioSimplex = .iustitiaCommutativa) ∧
    (¬ C.corpusCaelesteIncorruptibile →
      M.speciesActusRestitutionis .restitutioSimplex = .iustitiaCommutativa) ∧
    (C.motusOrbiumCaelestium →
      M.speciesActusRestitutionis .restitutioSimplex = .iustitiaCommutativa) ∧
    (¬ C.motusOrbiumCaelestium →
      M.speciesActusRestitutionis .restitutioSimplex = .iustitiaCommutativa) ∧
    (C.elementaQuattuorLocusNat →
      M.speciesActusRestitutionis .restitutioSimplex = .iustitiaCommutativa) ∧
    (¬ C.elementaQuattuorLocusNat →
      M.speciesActusRestitutionis .restitutioSimplex = .iustitiaCommutativa) :=
  (@invarians_cosmologia_de_iustitia C).ip_phys_0591_invarians_cosmologia
    (M.speciesActusRestitutionis .restitutioSimplex = .iustitiaCommutativa)
    (thm_II_II_q62_a1 M hB).1

end FormalSumma.Adjudicated.II_II_Q59_Q63_DeIustitia
