import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.ActionCorridor
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.II_II_Q64_Q67_DeIustitia

/-!
@provenance st_id="II-II.q64.a1" locus="prooemium" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "BonumCommune", "GradusEntis", "ActusPurus", "GenusActus", "ActusHumanus", "ObiectumMorale", "FinisOperantis", "Intentio", "SpeciesIuris", "IusNaturale", "IusGentium", "IusPositivum", "IusPaternum", "IusDominativum", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione", "PeccatumMortale", "Persona", "Voluntarium", "MediumRei"]
@english_summary "Wave 5A first-order semantically deepened (D3_FIRST_ORDER_DEEP) Adjudicated formalization of ST II-II, qq. 64-67 (De vitiis oppositis iustitiae commutativae in personis, rebus, et iudicio, 25 articles), parameterized over a typed carrier U : Type, wiring ST I-II ActionCorridor (malum_ex_obiecto_non_excusatur_fine, estLicitumPerDuplicemEffectum, duplex_effectus_requirit_praeter_intentionem_et_proportionem, HabitusCorridorSpec), deductive ImplicitPremises bridges (bridge_ip_0641..0643), and a total negatively-guarded Option ModusResponsionis Disputatio table across all 25 articles including non-bijective II-II.q64.a7."
-/
namespace FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q64_Q67_DeIustitia

/-! ### Adjudicated Concept-Locked Taxonomies & Article Identifiers -/

/-- All 25 articles of `ST II-II, qq. 64-67` for total negatively-guarded *Disputatio* coverage. -/
inductive ArticulusDeIustitia where
  | q64_a1 | q64_a2 | q64_a3 | q64_a4 | q64_a5 | q64_a6 | q64_a7 | q64_a8
  | q65_a1 | q65_a2 | q65_a3 | q65_a4
  | q66_a1 | q66_a2 | q66_a3 | q66_a4 | q66_a5 | q66_a6 | q66_a7 | q66_a8 | q66_a9
  | q67_a1 | q67_a2 | q67_a3 | q67_a4
  deriving DecidableEq, Repr

/-- *Disputatio* resolution mode across all 25 articles of `ST II-II, qq. 64-67`. -/
inductive ModusResponsionis where
  | distinguishedSecundumQuid
  | refutedPremise
  | directInRespondeo
  deriving DecidableEq, Repr

/-- The 5 objections of non-bijective `II-II.q64.a7` (`5 OBJ, 1 SC, 4 RES, DirectResp: OBJ_2`). -/
inductive ObjQ64A7 where
  | obj1 | obj2 | obj3 | obj4 | obj5
  deriving DecidableEq, Repr

/-- The 4 explicit `Respondeo ad` replies of `II-II.q64.a7` (index-shifted past `OBJ_2`). -/
inductive ResQ64A7 where
  | res1 | res2 | res3 | res4
  deriving DecidableEq, Repr

/-- Subject status with respect to authority to inflict capital or corporal punishment (`II-II.q64.a3-a4`, `q. 65.a1-a3`). -/
inductive AuctoritasOccidendi where
  | auctoritasPublicaPrincipum
  | personaPrivata
  | clericusMinisterAltaris
  deriving DecidableEq, Repr

/-- Sacred office reason excluding clerics from blood penalties (`II-II.q64.a4`). -/
inductive MunusSacrumNovaeLegis where
  | repraesentatioPassionisChristiSinePoenaSanguinis
  deriving DecidableEq, Repr

/-- Moral status of a person considered in relation to the common good (`II-II.q64.a2`, `q. 64.a6`). -/
inductive StatusMoralisHominis where
  | innocensEtIustus
  | peccatorPericulosusCommunitati
  deriving DecidableEq, Repr

/-- Respects qualifying homicidal judgment (`II-II.q64.a6`; distinct from `StatusMoralisHominis`). -/
inductive RespectusOccisionis where
  | secundumSe
  | perComparationemAdBonumCommune
  deriving DecidableEq, Repr

/-- Three formal titles violated by suicide (`II-II.q64.a5`). -/
inductive TitulusDominiiDiviniHumanaeVitae where
  | inclinatioNaturalisEtCaritasSui
  | parsCommunitatisPoliticae
  | dominiumDeiSuperVitamEtMortem
  deriving DecidableEq, Repr

/-- Five canonical action profiles evaluated in `II-II.q64.a7` (Double Effect & public office). -/
inductive ProfilusDefensionisQ64A7 where
  | defensioPrivataModerata
  | defensioPrivataImmoderata
  | defensioPrivataOccisioIntenta
  | ministerPublicusProBonoCommuni
  | ministerPublicusExPrivatoOdio
  deriving DecidableEq, Repr

/-- Species and causal qualification of homicidal or defensive acts (`II-II.q64.a7-a8`). -/
inductive ModusOccisionis where
  | defensioModerataPraeterIntentionem
  | defensioImmoderata
  | occisioIntentaInDefensionePrivata
  | occisioIntentaPublicaProBonoCommuni
  | casualisInReLicitaCumDiligentia
  | casualisInReIllicitaVelSineDiligentia
  deriving DecidableEq, Repr

/-- Respects separating intended self-conservation from incidental lethality (`II-II.q64.a7`). -/
inductive RespectusDefensionis where
  | conservatioVitaePerSe
  | effectusLethalisPerSe
  deriving DecidableEq, Repr

/-- Respects separating non-culpable chance from *voluntarium per accidens* (`II-II.q64.a8`). -/
inductive RespectusImputationisCasualis where
  | voluntariumPerAccidensExIllicitoVelNegligentia
  | casualeSimpliciterSineCulpa
  deriving DecidableEq, Repr

/-- Ordered hierarchy of corporeal harms (`II-II.q65.a1-a3`). -/
inductive LaesioCorporalis where
  | occisioTotalis
  | mutilatioMembri
  | incarceratioDetentioMotus
  | verberatioSensibilis
  deriving DecidableEq, Repr

/-- Cases of member amputation (`II-II.q65.a1`). -/
inductive CausaMutilationis where
  | privatoConsensuMembrumSanum
  | poenaPerPublicamPotestatem
  | membrumPutridumProSaluteTotiusCorporis
  deriving DecidableEq, Repr

/-- Respects qualifying member amputation (`II-II.q65.a1`; distinct from `CausaMutilationis`). -/
inductive RespectusIntegritatisCorporis where
  | adBonumTotiusCorporisVelCommunitatis
  | contraIntegritatemNaturalem
  deriving DecidableEq, Repr

/-- Custodial detention modes (`II-II.q65.a3`). -/
inductive ModusDetentionis where
  | poenaSecundumOrdinemIustitiae
  | cautelaVitandiMali
  | detentioArbitrariaExtraIustitiam
  deriving DecidableEq, Repr

/-- Connected vs. standalone injured person (`II-II.q65.a4`). -/
inductive RelatioPersonaeLaesae where
  | personaSingularisPrincipalis
  | personaConiunctaAlteriFiliusVelServus
  deriving DecidableEq, Repr

/-- Respects qualifying aggravation of injury (`II-II.q65.a4`; distinct from `RelatioPersonaeLaesae`). -/
inductive RespectusGravitatisIniuriae where
  | ceterisParibusRedundansInPlures
  | praeponderantiaDignitatisVelMagnitudinisDamni
  deriving DecidableEq, Repr

/-- Intrinsic nature vs. exterior use of corporeal things (`II-II.q66.a1`). -/
inductive AspectusRerumExteriorum where
  | naturaIntrinsecaRei
  | ususReiExterioris
  deriving DecidableEq, Repr

/-- Relation of man to exterior goods (`II-II.q66.a2`). -/
inductive ModusPossessionisRerum where
  | potestasProcurandiEtDispensandi
  | ususCommunisInNecessitate
  | ususExclusivusSineCommunicatione
  deriving DecidableEq, Repr

/-- Three constitutive elements of theft (`II-II.q66.a3`). -/
inductive NotaConstitutivaFurti where
  | usurpatioReiAlienaeContraIustitiam
  | circaRemPossessamNonPersonam
  | acceptioOcculta
  deriving DecidableEq, Repr

/-- Twofold mode of involuntariness separating theft from robbery (`II-II.q66.a4`, `q. 66.a9`). -/
inductive ModusInvoluntarii where
  | perIgnorantiamOcculte
  | perViolentiamManifeste
  deriving DecidableEq, Repr

/-- Moral-juridical species of taking another's exterior thing (`II-II.q66.a3-a9`). -/
inductive SpeciesUsurpationisRei where
  | furtumOccultum
  | rapinaViolenta
  | acceptioLicitaInExtremaNecessitate
  | coactioPublicaIusta
  deriving DecidableEq, Repr

/-- Coercive seizure contexts evaluated in `II-II.q66.a8`. -/
inductive ModusCoactionisAblationis where
  | privataViolenta
  | publicaSecundumIustitiam
  | publicaContraIustitiam
  deriving DecidableEq, Repr

/-- Grounds making robbery graver than theft (`II-II.q66.a9`). -/
inductive RatioGravitatisRapinae where
  | violentiaDirectiusContraVoluntatem
  | ignominiaVelIniuriaPersonalis
  deriving DecidableEq, Repr

/-- Jurisdictional titles over a defendant (`II-II.q67.a1`). -/
inductive TitulusIurisdictionis where
  | ordinaria
  | delegata
  | nullaSubiectio
  deriving DecidableEq, Repr

/-- Public vs. private formal persona of a human judge (`II-II.q67.a2`). -/
inductive PersonaIudicialisRole where
  | personaPublicaSecundumAllegataEtProbata
  | personaPrivataSecundumScientiamPropriam
  deriving DecidableEq, Repr

/-- Judicial rank distinguishing supreme sovereign from subordinate delegated judges (`II-II.q67.a1`, `q. 67.a4`). -/
inductive GradusIudicis where
  | iudexSupremusPrinceps
  | iudexInferiorDelegatus
  deriving DecidableEq, Repr

/-- Conditions required for supreme sovereign remission of punishment (`II-II.q67.a4`). -/
inductive ConditioRelaxationisPoenae where
  | consensusPartisLaesae
  | nullumDamnumBoniCommunis
  deriving DecidableEq, Repr

/-- Operative faculty of the soul for `HabitusCorridorSpec` (`ST II-II, q. 58, a. 4`). -/
inductive FacultasIustitiae where
  | voluntas
  | ratioPractica
  | appetitusSensitivus
  deriving DecidableEq, Repr

/-- Exterior moral objects wired through `ActionCorridor.ActusCorridorSpec` across `qq. 64-67`. -/
inductive ObiectumIustitiaeCommutativae where
  | ususPlantarumEtBrutorum
  | occisioSuiIpsius
  | occisioDirectaInnocentis
  | conservatioPropriaeVitaeViRepellendo
  | defensioBoniCommunisAuctoritatePublica
  | occultaAcceptioReiAlienae
  | acceptioInExtremaNecessitate
  | violentaAblatioContraIustitiam
  | sententiaSecundumAllegataEtProbata
  | sententiaExScientiaPrivataContraProbata
  deriving DecidableEq, Repr

/-- Agent ends (`finis operantis`) wired through `ActionCorridor.ActusCorridorSpec` across `qq. 64-67`. -/
inductive FinisOperantisIustitiae where
  | sustentatioHumana
  | custodiaBoniCommunis
  | evasioMiseriaeVelMalumMaius
  | conservatioVitaePropriae
  | vindictaPrivataExOdio
  | lucrumAlienumIniustum
  | sustentatioVitaeInExtremaNecessitate
  | observantiaOrdinisIudiciarii
  deriving DecidableEq, Repr

def id_II_II_q64_a1 : ArticulusId := ⟨"II-II.q64.a1"⟩
def id_II_II_q64_a2 : ArticulusId := ⟨"II-II.q64.a2"⟩
def id_II_II_q64_a3 : ArticulusId := ⟨"II-II.q64.a3"⟩
def id_II_II_q64_a4 : ArticulusId := ⟨"II-II.q64.a4"⟩
def id_II_II_q64_a5 : ArticulusId := ⟨"II-II.q64.a5"⟩
def id_II_II_q64_a6 : ArticulusId := ⟨"II-II.q64.a6"⟩
def id_II_II_q64_a7 : ArticulusId := ⟨"II-II.q64.a7"⟩
def id_II_II_q64_a8 : ArticulusId := ⟨"II-II.q64.a8"⟩
def id_II_II_q65_a1 : ArticulusId := ⟨"II-II.q65.a1"⟩
def id_II_II_q65_a2 : ArticulusId := ⟨"II-II.q65.a2"⟩
def id_II_II_q65_a3 : ArticulusId := ⟨"II-II.q65.a3"⟩
def id_II_II_q65_a4 : ArticulusId := ⟨"II-II.q65.a4"⟩
def id_II_II_q66_a1 : ArticulusId := ⟨"II-II.q66.a1"⟩
def id_II_II_q66_a2 : ArticulusId := ⟨"II-II.q66.a2"⟩
def id_II_II_q66_a3 : ArticulusId := ⟨"II-II.q66.a3"⟩
def id_II_II_q66_a4 : ArticulusId := ⟨"II-II.q66.a4"⟩
def id_II_II_q66_a5 : ArticulusId := ⟨"II-II.q66.a5"⟩
def id_II_II_q66_a6 : ArticulusId := ⟨"II-II.q66.a6"⟩
def id_II_II_q66_a7 : ArticulusId := ⟨"II-II.q66.a7"⟩
def id_II_II_q66_a8 : ArticulusId := ⟨"II-II.q66.a8"⟩
def id_II_II_q66_a9 : ArticulusId := ⟨"II-II.q66.a9"⟩
def id_II_II_q67_a1 : ArticulusId := ⟨"II-II.q67.a1"⟩
def id_II_II_q67_a2 : ArticulusId := ⟨"II-II.q67.a2"⟩
def id_II_II_q67_a3 : ArticulusId := ⟨"II-II.q67.a3"⟩
def id_II_II_q67_a4 : ArticulusId := ⟨"II-II.q67.a4"⟩

def ratio_OccisioSecundumSe              : Ratio := ⟨"secundum se"⟩
def ratio_OccisioPerComparationemAdBonum : Ratio := ⟨"per comparationem ad bonum commune"⟩
def ratio_CasualeSimpliciter             : Ratio := ⟨"casuale simpliciter"⟩
def ratio_VoluntariumPerAccidens         : Ratio := ⟨"voluntarium per accidens"⟩
def ratio_IudexSubiectum                 : Ratio := ⟨"iudex"⟩
def ratio_PersonaPublica                 : Ratio := ⟨"persona publica"⟩
def ratio_PersonaPrivata                 : Ratio := ⟨"persona privata"⟩

/-! ### Complete, Negatively-Guarded *Disputatio* Topology Across All 25 Articles -/

/-- Exact `numObjections` count matching `FormalSumma/Structure/SecundaSecundae.lean` across all 25 articles. -/
def canonNumObjections : ArticulusDeIustitia → Nat
  | .q64_a5 => 5
  | .q64_a7 => 5
  | .q67_a2 => 4
  | _       => 3

/-- Exact `numSedContra` count matching `FormalSumma/Structure/SecundaSecundae.lean` (`1` across all 25 articles). -/
def canonNumSedContra : ArticulusDeIustitia → Nat
  | _ => 1

/-- Exact `numResponsiones` count matching `FormalSumma/Structure/SecundaSecundae.lean` (`4` for `q64.a7` and `q67.a2`, `5` for `q64.a5`, `3` otherwise). -/
def canonNumResponsiones : ArticulusDeIustitia → Nat
  | .q64_a5 => 5
  | .q64_a7 => 4
  | .q67_a2 => 4
  | _       => 3

/-- Exact `directRespondeoTargets` indicator (`true` solely for `II-II.q64.a7` `OBJ_2`). -/
def canonDirectRespondeo (a : ArticulusDeIustitia) (obj : Nat) : Bool :=
  match a, obj with
  | .q64_a7, 2 => true
  | _, _       => false

/-- Total, negatively-guarded `Option ModusResponsionis` *Disputatio* edge table `(art, res, obj)`
    for all 25 articles of `ST II-II, qq. 64-67`, returning `none` on all out-of-range,
    unmapped, or direct-*respondeo* pairs (such as `(q64_a7, 2, 2)`). -/
def canonDisputatioEdge (a : ArticulusDeIustitia) (res obj : Nat) : Option ModusResponsionis :=
  match a with
  | .q64_a4 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q64_a5 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | 4, 4 => some .refutedPremise
      | 5, 5 => some .refutedPremise
      | _, _ => none
  | .q64_a6 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .distinguishedSecundumQuid
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q64_a7 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 3 => some .refutedPremise
      | 3, 4 => some .refutedPremise
      | 4, 5 => some .refutedPremise
      | _, _ => none
  | .q65_a2 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q65_a3 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q66_a3 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .distinguishedSecundumQuid
      | _, _ => none
  | .q66_a5 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .distinguishedSecundumQuid
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q66_a6 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q66_a8 =>
      match res, obj with
      | 1, 1 => some .distinguishedSecundumQuid
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | _, _ => none
  | .q67_a2 =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | 4, 4 => some .refutedPremise
      | _, _ => none
  | _ =>
      match res, obj with
      | 1, 1 => some .refutedPremise
      | 2, 2 => some .refutedPremise
      | 3, 3 => some .refutedPremise
      | _, _ => none

/-- Dedicated finite-enum non-bijective *Disputatio* ledger for `II-II.q64.a7`:
    `RES_1 -> OBJ_1 (REFUTED_PREMISE)`,
    `DirectResp: OBJ_2`,
    `RES_2 -> OBJ_3 (REFUTED_PREMISE)`,
    `RES_3 -> OBJ_4 (REFUTED_PREMISE)`,
    `RES_4 -> OBJ_5 (REFUTED_PREMISE)`. -/
def disputatioMapQ64A7 : ObjQ64A7 → Option ResQ64A7 × ModusResponsionis
  | .obj1 => (some .res1, .refutedPremise)
  | .obj2 => (none, .directInRespondeo)
  | .obj3 => (some .res2, .refutedPremise)
  | .obj4 => (some .res3, .refutedPremise)
  | .obj5 => (some .res4, .refutedPremise)

/-- `OBJ_2` in `II-II.q64.a7` has no standalone `ad` reply; it is resolved directly in the *respondeo*. -/
theorem disputatioMapQ64A7_obj2_unmapped :
    ∀ r : ResQ64A7, (disputatioMapQ64A7 .obj2).1 ≠ some r := by
  intro _ h
  cases h

/-- Non-bijectivity certificate for `disputatioMapQ64A7` (5 objections, 4 indexed replies, `OBJ_2` direct). -/
theorem disputatioMapQ64A7_non_bijective :
    (∃ o : ObjQ64A7, (disputatioMapQ64A7 o).1 = none) ∧
    (∀ r : ResQ64A7, ∃ o : ObjQ64A7, (disputatioMapQ64A7 o).1 = some r) ∧
    (∀ o : ObjQ64A7, o ≠ .obj2 → ∃ r : ResQ64A7, (disputatioMapQ64A7 o).1 = some r) := by
  refine ⟨⟨.obj2, rfl⟩, ?_, ?_⟩
  · intro r; cases r
    · exact ⟨.obj1, rfl⟩
    · exact ⟨.obj3, rfl⟩
    · exact ⟨.obj4, rfl⟩
    · exact ⟨.obj5, rfl⟩
  · intro o ho; cases o
    · exact ⟨.res1, rfl⟩
    · exact False.elim (ho rfl)
    · exact ⟨.res2, rfl⟩
    · exact ⟨.res3, rfl⟩
    · exact ⟨.res4, rfl⟩

/-! ### Semantically Deepened First-Order State (`100%` Rich Non-`Prop` Fields) -/

/--
@provenance st_id="II-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "BonumCommune", "GradusEntis", "ActusHumanus", "ObiectumMorale", "FinisOperantis", "Intentio", "SpeciesIuris", "PerSe", "PerAccidens", "PeccatumMortale", "Persona", "MediumRei"]
@english_summary "First-order typed record state for ST II-II qq. 64-67 parameterized over carrier U : Type with 100% rich non-Prop fields (0 bare Prop flags, 0 unused fields, 0 QualifiedPred conflations), unifying ImplicitPremises (IP-0641..IP-0645), ActionCorridor (ActusCorridorSpec, HabitusCorridorSpec), OntologiaPrima, Lex, RelatioIurisEtLegis, QualifiedPred, DistinctioReEtRatione, and the negatively-guarded 25-article Option Disputatio graph."
-/
structure II_II_Q64_Q67_DeIustitiaState (U : Type) where
  -- Explicit unstated bridge premises (IP-0641..IP-0645; zero hidden axioms)
  ip        : ImplicitPremisesII_II_Q64_Q67_DeIustitia
  ontologia : OntologiaPrima U
  ordoModalis : OrdoModalis

  -- Typed ontological & moral witnesses in carrier U
  deusActusPurus     : U
  homoWitness        : U
  brutumWitness      : U
  resExteriorWitness : U
  habitusIustitiae   : U → HabitusCorridorSpec U FacultasIustitiae Ratio

  -- Total negatively-guarded 25-article Disputatio graph + dedicated q64.a7 non-bijective ledger
  numObjections   : ArticulusDeIustitia → Nat
  numSedContra    : ArticulusDeIustitia → Nat
  numResponsiones : ArticulusDeIustitia → Nat
  directRespondeo : ArticulusDeIustitia → Nat → Bool
  disputatioEdge  : ArticulusDeIustitia → Nat → Nat → Option ModusResponsionis
  q64a7Articulus  : ArticulusId
  q64a7Ledger     : ObjQ64A7 → Option ResQ64A7 × ModusResponsionis

  -- Quaestio 64, aa. 1-4: Teleology of grades, dangerous sinners, public authority, clerics
  ordinaturTeleologiceAdUsum : GradusEntis → GradusEntis → Prop
  actusUsusBrutorum          : U → ActusCorridorSpec U ObiectumIustitiaeCommutativae FinisOperantisIustitiae
  estPersonaRationalis       : U → Prop
  statusMoralisSubiecti      : U → StatusMoralisHominis
  auctoritasSubiecti         : U → AuctoritasOccidendi
  parsCommunitatisPoliticae  : U → Prop
  lexPoenalisPublica         : Lex AuctoritasOccidendi
  licetExsequiPoenamMortis   : U → U → Prop
  munusClericale             : AuctoritasOccidendi → Option MunusSacrumNovaeLegis

  -- Quaestio 64, aa. 5-8: Suicide, killing the innocent, double-effect self-defense, accidental homicide
  dominusVitaeEtMortis           : U → Prop
  violatTitulumInSuicidio        : U → TitulusDominiiDiviniHumanaeVitae → Prop
  actusSuicidii                  : U → FinisOperantisIustitiae → ActusCorridorSpec U ObiectumIustitiaeCommutativae FinisOperantisIustitiae
  conservatEtPromovetBonumCommune : StatusMoralisHominis → Prop
  qualOccisioHominis             : QualifiedPred StatusMoralisHominis RespectusOccisionis
  actusOccisioInnocentis         : U → FinisOperantisIustitiae → ActusCorridorSpec U ObiectumIustitiaeCommutativae FinisOperantisIustitiae
  actusDefensionis               : ProfilusDefensionisQ64A7 → U → ActusCorridorSpec U ObiectumIustitiaeCommutativae FinisOperantisIustitiae
  causalitasModiOccisionis       : ModusOccisionis → CausalitasModus
  qualDefensioLethalis           : QualifiedPred ModusOccisionis RespectusDefensionis
  imputaturAdReatumHomicidii     : ModusOccisionis → Prop
  qualCasualeVoluntarium         : QualifiedPred ModusOccisionis RespectusImputationisCasualis

  -- Quaestio 65, aa. 1-4: Mutilation, corrective striking, imprisonment, connected persons
  ordoGravitatisLaesionis        : LaesioCorporalis → Nat
  qualMutilatioMembri            : QualifiedPred CausaMutilationis RespectusIntegritatisCorporis
  subditusDomesticus             : U → U → SpeciesIuris → Prop
  licetVerberareCausaCorrectionis : U → U → Prop
  licitaIncarceratio             : U → ModusDetentionis → Prop
  qualGravitasIniuriae           : QualifiedPred RelatioPersonaeLaesae RespectusGravitatisIniuriae

  -- Quaestio 66, aa. 1-9: External dominion, property vs. common use, theft, robbery, extreme necessity
  habetDominiumInRem             : U → U → AspectusRerumExteriorum → Prop
  lexProprietatisHumana          : Lex ModusPossessionisRerum
  concurritNotaInSpecie          : SpeciesUsurpationisRei → NotaConstitutivaFurti → Prop
  modusInvoluntariiSpeciei       : SpeciesUsurpationisRei → Option ModusInvoluntarii
  actusAcceptionisRei            : SpeciesUsurpationisRei → U → ActusCorridorSpec U ObiectumIustitiaeCommutativae FinisOperantisIustitiae
  estPeccatumMortaleContraCaritatem : SpeciesUsurpationisRei → Prop
  relatioIurisProprietatis       : RelatioIurisEtLegis ModusPossessionisRerum SpeciesIuris
  praevaletIusSuperius           : SpeciesIuris → SpeciesIuris → Prop
  classificatioCoactionis        : ModusCoactionisAblationis → SpeciesUsurpationisRei
  gradusGravitatisUsurpationis   : SpeciesUsurpationisRei → Nat
  habetRationemGravitatisRapinae : SpeciesUsurpationisRei → RatioGravitatisRapinae → Prop

  -- Quaestio 67, aa. 1-4: Jurisdiction, allegata et probata, accusation, remission of penalty
  lexSententiaeIudicialis        : Lex GradusIudicis
  gradusIudicisSubiecti          : U → Option GradusIudicis
  titulusIurisdictionisInSubditum : U → U → TitulusIurisdictionis
  potestIusteIudicare            : U → U → Prop
  distPersonaIudicis             : DistinctioReEtRatione PersonaIudicialisRole
  actusSententiaeIudicis         : PersonaIudicialisRole → U → ActusCorridorSpec U ObiectumIustitiaeCommutativae FinisOperantisIustitiae
  ususScientiaePrivataeAdDiscussiones : PersonaIudicialisRole → Bool
  condemnatioCriminalisValida    : U → Option U → U → Prop
  potestLiciteRelaxarePoenam     : GradusIudicis → (ConditioRelaxationisPoenae → Bool) → Prop

/-! ### Modular Soundness Predicates & Restrictive `RespondeoBody` -/

/-- Explicit bundle of all five unstated bridge premises (`IP-0641..IP-0645`). -/
def implicitPremisesBundle {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.ip.ip_0641_teleologia_graduum_entis_et_dominii ∧
  M.ip.ip_0642_mereologia_partium_et_auctoritas_publica ∧
  M.ip.ip_0643_intentio_per_se_et_imputatio_casualis ∧
  M.ip.ip_0644_distinctio_proprietatis_et_usus_communis ∧
  M.ip.ip_0645_ordo_iudiciarius_et_persona_publica

/-- Total negatively-guarded *Disputatio* graph soundness across all 25 articles of `qq. 64-67`,
    plus the dedicated non-bijective `II-II.q64.a7` ledger (`5 OBJ, 1 SC, 4 RES, DirectResp: OBJ_2`). -/
def DisputatioClusterSound {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  (∀ a : ArticulusDeIustitia, M.numObjections a = canonNumObjections a) ∧
  (∀ a : ArticulusDeIustitia, M.numSedContra a = canonNumSedContra a) ∧
  (∀ a : ArticulusDeIustitia, M.numResponsiones a = canonNumResponsiones a) ∧
  (∀ a : ArticulusDeIustitia, ∀ o : Nat, M.directRespondeo a o = canonDirectRespondeo a o) ∧
  (∀ a : ArticulusDeIustitia, ∀ r o : Nat, M.disputatioEdge a r o = canonDisputatioEdge a r o) ∧
  M.q64a7Articulus = id_II_II_q64_a7 ∧
  (∀ o : ObjQ64A7, M.q64a7Ledger o = disputatioMapQ64A7 o)

/-- `II-II.q64.a1`: Teleological subordination of sub-rational grades (`GradusEntis`) for rational human use. -/
def clause_q64_a1 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.ontologia.gradus M.deusActusPurus = .actusPurusDeus ∧
  M.ontologia.gradus M.homoWitness = .substantiaCompositaRationalis ∧
  M.ontologia.gradus M.brutumWitness = .substantiaCorporeaBruta ∧
  M.estPersonaRationalis M.homoWitness ∧
  ¬ M.estPersonaRationalis M.brutumWitness ∧
  M.ordinaturTeleologiceAdUsum .substantiaCorporeaBruta .substantiaCompositaRationalis ∧
  ¬ M.ordinaturTeleologiceAdUsum .substantiaCompositaRationalis .substantiaCorporeaBruta ∧
  (∀ x, M.estPersonaRationalis x →
    (M.actusUsusBrutorum x).agens = x ∧
    (M.actusUsusBrutorum x).obiectumExterius = .ususPlantarumEtBrutorum ∧
    (M.actusUsusBrutorum x).finisOperantis = .sustentatioHumana ∧
    estActusBonusSimpliciter (M.actusUsusBrutorum x))

/-- `II-II.q64.a2`: Part-to-whole political mereology and excision of dangerous sinners for `BonumCommune`. -/
def clause_q64_a2 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  (∀ x, M.estPersonaRationalis x → M.parsCommunitatisPoliticae x) ∧
  (∃ pub, M.estPersonaRationalis pub ∧ M.auctoritasSubiecti pub = .auctoritasPublicaPrincipum) ∧
  (∃ pecc, M.estPersonaRationalis pecc ∧ M.statusMoralisSubiecti pecc = .peccatorPericulosusCommunitati) ∧
  (∀ exec target, M.licetExsequiPoenamMortis exec target ↔
    (M.estPersonaRationalis exec ∧
     M.estPersonaRationalis target ∧
     M.auctoritasSubiecti exec = .auctoritasPublicaPrincipum ∧
     M.statusMoralisSubiecti target = .peccatorPericulosusCommunitati))

/-- `II-II.q64.a3`: Exclusive public authority over capital punishment (`estLexVera`, never private persons). -/
def clause_q64_a3 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  estLexVera M.lexPoenalisPublica ∧
  M.lexPoenalisPublica.praecipit .auctoritasPublicaPrincipum ∧
  ¬ M.lexPoenalisPublica.praecipit .personaPrivata ∧
  (∃ priv, M.estPersonaRationalis priv ∧ M.auctoritasSubiecti priv = .personaPrivata ∧
    M.statusMoralisSubiecti priv = .innocensEtIustus)

/-- `II-II.q64.a4`: Clerical prohibition from executing evildoers by altar ministry of the New Law. -/
def clause_q64_a4 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  ¬ M.lexPoenalisPublica.praecipit .clericusMinisterAltaris ∧
  M.munusClericale .clericusMinisterAltaris = some .repraesentatioPassionisChristiSinePoenaSanguinis ∧
  M.munusClericale .auctoritasPublicaPrincipum = none ∧
  M.munusClericale .personaPrivata = none ∧
  (∃ cler, M.estPersonaRationalis cler ∧ M.auctoritasSubiecti cler = .clericusMinisterAltaris ∧
    M.statusMoralisSubiecti cler = .innocensEtIustus)

/-- `II-II.q64.a5`: Suicide violates all three titles (self-charity, community, God's sole dominion) and is evil *ex obiecto*. -/
def clause_q64_a5 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  (∀ x, M.dominusVitaeEtMortis x ↔ x = M.deusActusPurus) ∧
  ¬ M.estPersonaRationalis M.deusActusPurus ∧
  (∀ x, M.estPersonaRationalis x → ∀ t : TitulusDominiiDiviniHumanaeVitae, M.violatTitulumInSuicidio x t) ∧
  (∀ x f, M.estPersonaRationalis x →
    (M.actusSuicidii x f).agens = x ∧
    (M.actusSuicidii x f).genus = .actusHumanus ∧
    (M.actusSuicidii x f).obiectumExterius = .occisioSuiIpsius ∧
    (M.actusSuicidii x f).finisOperantis = f ∧
    (M.actusSuicidii x f).qualObiecti = .malum)

/-- `II-II.q64.a6`: Direct killing of the innocent is never licit for any end (`ActionCorridor.malum_ex_obiecto_non_excusatur_fine`). -/
def clause_q64_a6 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.conservatEtPromovetBonumCommune .innocensEtIustus ∧
  ¬ M.conservatEtPromovetBonumCommune .peccatorPericulosusCommunitati ∧
  ¬ M.qualOccisioHominis.simpliciter .innocensEtIustus ∧
  ¬ M.qualOccisioHominis.simpliciter .peccatorPericulosusCommunitati ∧
  ¬ M.qualOccisioHominis.secundumQuid .secundumSe .innocensEtIustus ∧
  ¬ M.qualOccisioHominis.secundumQuid .secundumSe .peccatorPericulosusCommunitati ∧
  ¬ M.qualOccisioHominis.secundumQuid .perComparationemAdBonumCommune .innocensEtIustus ∧
  M.qualOccisioHominis.secundumQuid .perComparationemAdBonumCommune .peccatorPericulosusCommunitati ∧
  (∀ x f, M.estPersonaRationalis x →
    (M.actusOccisioInnocentis x f).agens = x ∧
    (M.actusOccisioInnocentis x f).genus = .actusHumanus ∧
    (M.actusOccisioInnocentis x f).obiectumExterius = .occisioDirectaInnocentis ∧
    (M.actusOccisioInnocentis x f).finisOperantis = f ∧
    (M.actusOccisioInnocentis x f).qualObiecti = .malum) ∧
  (∀ x, M.estPersonaRationalis x →
    (M.actusOccisioInnocentis x .custodiaBoniCommunis).qualFinis = .bonum)

/-- `II-II.q64.a7`: Double-effect self-defense (*praeter intentionem* + `proportioDebita`) and public minister sinning if moved by private hatred (`ActionCorridor`). -/
def clause_q64_a7 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.causalitasModiOccisionis .defensioModerataPraeterIntentionem = .perAccidens ∧
  M.causalitasModiOccisionis .occisioIntentaInDefensionePrivata = .perSe ∧
  M.causalitasModiOccisionis .occisioIntentaPublicaProBonoCommuni = .perSe ∧
  ¬ M.qualDefensioLethalis.simpliciter .defensioModerataPraeterIntentionem ∧
  M.qualDefensioLethalis.secundumQuid .conservatioVitaePerSe .defensioModerataPraeterIntentionem ∧
  ¬ M.qualDefensioLethalis.secundumQuid .effectusLethalisPerSe .defensioModerataPraeterIntentionem ∧
  ¬ M.qualDefensioLethalis.simpliciter .occisioIntentaInDefensionePrivata ∧
  (∀ x, M.estPersonaRationalis x → M.auctoritasSubiecti x = .personaPrivata →
    (M.actusDefensionis .defensioPrivataModerata x).agens = x ∧
    (M.actusDefensionis .defensioPrivataModerata x).obiectumExterius = .conservatioPropriaeVitaeViRepellendo ∧
    (M.actusDefensionis .defensioPrivataModerata x).finisOperantis = .conservatioVitaePropriae ∧
    estLicitumPerDuplicemEffectum (M.actusDefensionis .defensioPrivataModerata x) ∧
    (M.actusDefensionis .defensioPrivataImmoderata x).genus = .actusHumanus ∧
    (M.actusDefensionis .defensioPrivataImmoderata x).proportioDebita = false ∧
    (M.actusDefensionis .defensioPrivataImmoderata x).qualCircumstantiae = .malum ∧
    (M.actusDefensionis .defensioPrivataOccisioIntenta x).genus = .actusHumanus ∧
    (M.actusDefensionis .defensioPrivataOccisioIntenta x).modusEffectus = .perSeIntentum ∧
    (M.actusDefensionis .defensioPrivataOccisioIntenta x).qualObiecti = .malum) ∧
  (∀ pub, M.estPersonaRationalis pub → M.auctoritasSubiecti pub = .auctoritasPublicaPrincipum →
    (M.actusDefensionis .ministerPublicusProBonoCommuni pub).agens = pub ∧
    (M.actusDefensionis .ministerPublicusProBonoCommuni pub).obiectumExterius = .defensioBoniCommunisAuctoritatePublica ∧
    (M.actusDefensionis .ministerPublicusProBonoCommuni pub).finisOperantis = .custodiaBoniCommunis ∧
    (M.actusDefensionis .ministerPublicusProBonoCommuni pub).modusEffectus = .perSeIntentum ∧
    estActusBonusSimpliciter (M.actusDefensionis .ministerPublicusProBonoCommuni pub) ∧
    (M.actusDefensionis .ministerPublicusExPrivatoOdio pub).agens = pub ∧
    (M.actusDefensionis .ministerPublicusExPrivatoOdio pub).genus = .actusHumanus ∧
    (M.actusDefensionis .ministerPublicusExPrivatoOdio pub).obiectumExterius = .defensioBoniCommunisAuctoritatePublica ∧
    (M.actusDefensionis .ministerPublicusExPrivatoOdio pub).finisOperantis = .vindictaPrivataExOdio ∧
    (M.actusDefensionis .ministerPublicusExPrivatoOdio pub).qualFinis = .malum)

/-- `II-II.q64.a8`: Accidental homicide (*casus*) excused in lawful diligent work, imputed *per accidens* in unlawful work or negligence. -/
def clause_q64_a8 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.causalitasModiOccisionis .casualisInReLicitaCumDiligentia = .perAccidens ∧
  M.causalitasModiOccisionis .casualisInReIllicitaVelSineDiligentia = .perAccidens ∧
  ¬ M.imputaturAdReatumHomicidii .casualisInReLicitaCumDiligentia ∧
  M.imputaturAdReatumHomicidii .casualisInReIllicitaVelSineDiligentia ∧
  ¬ M.qualCasualeVoluntarium.simpliciter .casualisInReLicitaCumDiligentia ∧
  ¬ M.qualCasualeVoluntarium.simpliciter .casualisInReIllicitaVelSineDiligentia ∧
  ¬ M.qualCasualeVoluntarium.secundumQuid .voluntariumPerAccidensExIllicitoVelNegligentia .casualisInReLicitaCumDiligentia ∧
  M.qualCasualeVoluntarium.secundumQuid .voluntariumPerAccidensExIllicitoVelNegligentia .casualisInReIllicitaVelSineDiligentia

/-- `II-II.q65.a1`: Ordered bodily harm hierarchy and member amputation rules. -/
def clause_q65_a1 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.ordoGravitatisLaesionis .occisioTotalis > M.ordoGravitatisLaesionis .mutilatioMembri ∧
  M.ordoGravitatisLaesionis .mutilatioMembri > M.ordoGravitatisLaesionis .incarceratioDetentioMotus ∧
  M.ordoGravitatisLaesionis .incarceratioDetentioMotus > M.ordoGravitatisLaesionis .verberatioSensibilis ∧
  (∀ c : CausaMutilationis, ¬ M.qualMutilatioMembri.simpliciter c) ∧
  ¬ M.qualMutilatioMembri.secundumQuid .adBonumTotiusCorporisVelCommunitatis .privatoConsensuMembrumSanum ∧
  M.qualMutilatioMembri.secundumQuid .adBonumTotiusCorporisVelCommunitatis .poenaPerPublicamPotestatem ∧
  M.qualMutilatioMembri.secundumQuid .adBonumTotiusCorporisVelCommunitatis .membrumPutridumProSaluteTotiusCorporis

/-- `II-II.q65.a2`: Corrective striking under domestic `iusPaternum` or `iusDominativum`. -/
def clause_q65_a2 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  (∃ sup sub, M.subditusDomesticus sup sub .iusPaternum) ∧
  (∃ sup sub, M.subditusDomesticus sup sub .iusDominativum) ∧
  (∃ x y, M.estPersonaRationalis x ∧ M.estPersonaRationalis y ∧
    ¬ M.subditusDomesticus x y .iusPaternum ∧ ¬ M.subditusDomesticus x y .iusDominativum) ∧
  (∀ sup sub, M.licetVerberareCausaCorrectionis sup sub ↔
    (M.subditusDomesticus sup sub .iusPaternum ∨ M.subditusDomesticus sup sub .iusDominativum))

/-- `II-II.q65.a3`: Imprisonment/detention lawful solely by public authority according to the order of justice. -/
def clause_q65_a3 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  ∀ x m, M.licitaIncarceratio x m ↔
    (M.estPersonaRationalis x ∧
     M.auctoritasSubiecti x = .auctoritasPublicaPrincipum ∧
     (m = .poenaSecundumOrdinemIustitiae ∨ m = .cautelaVitandiMali))

/-- `II-II.q65.a4`: Injury against connected persons aggravates *ceteris paribus*, unless outweighed by dignity or harm. -/
def clause_q65_a4 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  ¬ M.qualGravitasIniuriae.simpliciter .personaConiunctaAlteriFiliusVelServus ∧
  ¬ M.qualGravitasIniuriae.simpliciter .personaSingularisPrincipalis ∧
  M.qualGravitasIniuriae.secundumQuid .ceterisParibusRedundansInPlures .personaConiunctaAlteriFiliusVelServus ∧
  ¬ M.qualGravitasIniuriae.secundumQuid .ceterisParibusRedundansInPlures .personaSingularisPrincipalis ∧
  M.qualGravitasIniuriae.secundumQuid .praeponderantiaDignitatisVelMagnitudinisDamni .personaSingularisPrincipalis

/-- `II-II.q66.a1`: Divine dominion over intrinsic nature of external things vs. natural human dominion over their use. -/
def clause_q66_a1 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.ontologia.gradus M.resExteriorWitness = .substantiaCorporeaBruta ∧
  M.resExteriorWitness ≠ M.brutumWitness ∧
  ¬ M.estPersonaRationalis M.resExteriorWitness ∧
  M.habetDominiumInRem M.deusActusPurus M.resExteriorWitness .naturaIntrinsecaRei ∧
  (∀ x, M.estPersonaRationalis x →
    ¬ M.habetDominiumInRem x M.resExteriorWitness .naturaIntrinsecaRei ∧
    M.habetDominiumInRem x M.resExteriorWitness .ususReiExterioris)

/-- `II-II.q66.a2`: Private stewardship (`potestas procurandi et dispensandi`) as fitting/suppositionally necessary human law vs. common use in need. -/
def clause_q66_a2 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  estLexVera M.lexProprietatisHumana ∧
  M.lexProprietatisHumana.praecipit .potestasProcurandiEtDispensandi ∧
  M.lexProprietatisHumana.praecipit .ususCommunisInNecessitate ∧
  ¬ M.lexProprietatisHumana.praecipit .ususExclusivusSineCommunicatione ∧
  M.ordoModalis.conveniens (M.lexProprietatisHumana.praecipit .potestasProcurandiEtDispensandi) ∧
  ¬ M.ordoModalis.necessariumAbsolute (M.lexProprietatisHumana.praecipit .potestasProcurandiEtDispensandi)

/-- `II-II.q66.a3`: Three concurrent elements constituting the formal notion of theft (*occulta acceptio rei alienae*). -/
def clause_q66_a3 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  (∀ n : NotaConstitutivaFurti, M.concurritNotaInSpecie .furtumOccultum n) ∧
  M.concurritNotaInSpecie .rapinaViolenta .usurpatioReiAlienaeContraIustitiam ∧
  M.concurritNotaInSpecie .rapinaViolenta .circaRemPossessamNonPersonam ∧
  ¬ M.concurritNotaInSpecie .rapinaViolenta .acceptioOcculta ∧
  ¬ M.concurritNotaInSpecie .acceptioLicitaInExtremaNecessitate .usurpatioReiAlienaeContraIustitiam

/-- `II-II.q66.a4`: Specific distinction between theft and robbery by `ModusInvoluntarii`. -/
def clause_q66_a4 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.modusInvoluntariiSpeciei .furtumOccultum = some .perIgnorantiamOcculte ∧
  M.modusInvoluntariiSpeciei .rapinaViolenta = some .perViolentiamManifeste ∧
  M.modusInvoluntariiSpeciei .acceptioLicitaInExtremaNecessitate = none ∧
  M.modusInvoluntariiSpeciei .coactioPublicaIusta = none

/-- `II-II.q66.a5`: Every theft is a sin *ex obiecto* (`ActionCorridor.malum_ex_obiecto_non_excusatur_fine`), even if committed for a good end. -/
def clause_q66_a5 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  ∀ x, M.estPersonaRationalis x →
    (M.actusAcceptionisRei .furtumOccultum x).agens = x ∧
    (M.actusAcceptionisRei .furtumOccultum x).genus = .actusHumanus ∧
    (M.actusAcceptionisRei .furtumOccultum x).obiectumExterius = .occultaAcceptioReiAlienae ∧
    (M.actusAcceptionisRei .furtumOccultum x).qualObiecti = .malum

/-- `II-II.q66.a6`: Theft is a mortal sin contrary to charity, alongside `HabitusCorridorSpec` separation of perfect vs. imperfect justice. -/
def clause_q66_a6 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.estPeccatumMortaleContraCaritatem .furtumOccultum ∧
  M.estPeccatumMortaleContraCaritatem .rapinaViolenta ∧
  ¬ M.estPeccatumMortaleContraCaritatem .acceptioLicitaInExtremaNecessitate ∧
  ¬ M.estPeccatumMortaleContraCaritatem .coactioPublicaIusta ∧
  (∀ x, M.estPersonaRationalis x →
    (M.habitusIustitiae x).subiectum = x ∧
    (M.habitusIustitiae x).facultas = .voluntas ∧
    (M.habitusIustitiae x).medium = .mediumRei) ∧
  (∃ xPerf, M.estPersonaRationalis xPerf ∧ estVirtusPerfectaSimpliciter (M.habitusIustitiae xPerf)) ∧
  (∃ xImp, M.estPersonaRationalis xImp ∧ estVirtusImperfectaSecundumQuid (M.habitusIustitiae xImp))

/-- `II-II.q66.a7`: Extreme necessity — positive property law cannot derogate from natural law, re-specifying taking for sustenance as `estActusBonusSimpliciter`. -/
def clause_q66_a7 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.relatioIurisProprietatis.species .potestasProcurandiEtDispensandi = .iusPositivum ∧
  M.relatioIurisProprietatis.species .ususCommunisInNecessitate = .iusNaturale ∧
  M.relatioIurisProprietatis.ipsaResIusta .potestasProcurandiEtDispensandi ∧
  M.relatioIurisProprietatis.ipsaResIusta .ususCommunisInNecessitate ∧
  ¬ M.relatioIurisProprietatis.ipsaResIusta .ususExclusivusSineCommunicatione ∧
  M.relatioIurisProprietatis.estAlteritas .ususCommunisInNecessitate ∧
  M.relatioIurisProprietatis.ratioIuris .iusNaturale .ususCommunisInNecessitate ∧
  M.praevaletIusSuperius .iusNaturale .iusPositivum ∧
  ¬ M.praevaletIusSuperius .iusPositivum .iusNaturale ∧
  (∀ x, M.estPersonaRationalis x →
    (M.actusAcceptionisRei .acceptioLicitaInExtremaNecessitate x).agens = x ∧
    (M.actusAcceptionisRei .acceptioLicitaInExtremaNecessitate x).obiectumExterius = .acceptioInExtremaNecessitate ∧
    (M.actusAcceptionisRei .acceptioLicitaInExtremaNecessitate x).finisOperantis = .sustentatioVitaeInExtremaNecessitate ∧
    estActusBonusSimpliciter (M.actusAcceptionisRei .acceptioLicitaInExtremaNecessitate x))

/-- `II-II.q66.a8`: Private violent seizure and unjust official seizure are robbery (`qualObiecti = .malum`), whereas just public coercion is not robbery. -/
def clause_q66_a8 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.classificatioCoactionis .privataViolenta = .rapinaViolenta ∧
  M.classificatioCoactionis .publicaContraIustitiam = .rapinaViolenta ∧
  M.classificatioCoactionis .publicaSecundumIustitiam = .coactioPublicaIusta ∧
  (∀ x, M.estPersonaRationalis x →
    (M.actusAcceptionisRei .rapinaViolenta x).agens = x ∧
    (M.actusAcceptionisRei .rapinaViolenta x).genus = .actusHumanus ∧
    (M.actusAcceptionisRei .rapinaViolenta x).obiectumExterius = .violentaAblatioContraIustitiam ∧
    (M.actusAcceptionisRei .rapinaViolenta x).qualObiecti = .malum)

/-- `II-II.q66.a9`: Robbery is a graver sin than theft due to direct violence against the will and personal ignominy. -/
def clause_q66_a9 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.gradusGravitatisUsurpationis .rapinaViolenta > M.gradusGravitatisUsurpationis .furtumOccultum ∧
  M.gradusGravitatisUsurpationis .furtumOccultum > M.gradusGravitatisUsurpationis .acceptioLicitaInExtremaNecessitate ∧
  M.habetRationemGravitatisRapinae .rapinaViolenta .violentiaDirectiusContraVoluntatem ∧
  M.habetRationemGravitatisRapinae .rapinaViolenta .ignominiaVelIniuriaPersonalis ∧
  ¬ M.habetRationemGravitatisRapinae .furtumOccultum .violentiaDirectiusContraVoluntatem ∧
  ¬ M.habetRationemGravitatisRapinae .furtumOccultum .ignominiaVelIniuriaPersonalis

/-- `II-II.q67.a1`: Judge's coercive sentence as particular law requiring ordinary or delegated jurisdiction over subjects. -/
def clause_q67_a1 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  estLexVera M.lexSententiaeIudicialis ∧
  M.lexSententiaeIudicialis.praecipit .iudexSupremusPrinceps ∧
  M.lexSententiaeIudicialis.praecipit .iudexInferiorDelegatus ∧
  (∃ iudSup, M.estPersonaRationalis iudSup ∧ M.gradusIudicisSubiecti iudSup = some .iudexSupremusPrinceps) ∧
  (∃ iudInf, M.estPersonaRationalis iudInf ∧ M.gradusIudicisSubiecti iudInf = some .iudexInferiorDelegatus) ∧
  (∃ iud sub, M.potestIusteIudicare iud sub) ∧
  (∃ iud ext, M.estPersonaRationalis iud ∧ M.estPersonaRationalis ext ∧
    (∃ g, M.gradusIudicisSubiecti iud = some g) ∧
    M.titulusIurisdictionisInSubditum iud ext = .nullaSubiectio) ∧
  (∀ iud reus, M.potestIusteIudicare iud reus ↔
    (M.estPersonaRationalis iud ∧
     M.estPersonaRationalis reus ∧
     (∃ g, M.gradusIudicisSubiecti iud = some g) ∧
     M.titulusIurisdictionisInSubditum iud reus ≠ .nullaSubiectio))

/-- `II-II.q67.a2`: Public vs. private judicial persona (`DistinctioReEtRatione`) and sentencing *secundum allegata et probata* (`ActionCorridor`). -/
def clause_q67_a2 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  M.distPersonaIudicis.idemRe .personaPublicaSecundumAllegataEtProbata .personaPrivataSecundumScientiamPropriam ∧
  M.distPersonaIudicis.differensRatione .personaPublicaSecundumAllegataEtProbata .personaPrivataSecundumScientiamPropriam ∧
  ¬ M.distPersonaIudicis.differensRatione .personaPublicaSecundumAllegataEtProbata .personaPublicaSecundumAllegataEtProbata ∧
  M.ususScientiaePrivataeAdDiscussiones .personaPublicaSecundumAllegataEtProbata = true ∧
  M.ususScientiaePrivataeAdDiscussiones .personaPrivataSecundumScientiamPropriam = false ∧
  (∀ iud g, M.estPersonaRationalis iud → M.gradusIudicisSubiecti iud = some g →
    (M.actusSententiaeIudicis .personaPublicaSecundumAllegataEtProbata iud).agens = iud ∧
    (M.actusSententiaeIudicis .personaPublicaSecundumAllegataEtProbata iud).obiectumExterius = .sententiaSecundumAllegataEtProbata ∧
    (M.actusSententiaeIudicis .personaPublicaSecundumAllegataEtProbata iud).finisOperantis = .observantiaOrdinisIudiciarii ∧
    estActusBonusSimpliciter (M.actusSententiaeIudicis .personaPublicaSecundumAllegataEtProbata iud) ∧
    (M.actusSententiaeIudicis .personaPrivataSecundumScientiamPropriam iud).agens = iud ∧
    (M.actusSententiaeIudicis .personaPrivataSecundumScientiamPropriam iud).genus = .actusHumanus ∧
    (M.actusSententiaeIudicis .personaPrivataSecundumScientiamPropriam iud).obiectumExterius = .sententiaExScientiaPrivataContraProbata ∧
    (M.actusSententiaeIudicis .personaPrivataSecundumScientiamPropriam iud).qualObiecti = .malum)

/-- `II-II.q67.a3`: Justice *ad alterum* requires a distinct accuser in criminal condemnation. -/
def clause_q67_a3 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  (∃ iud acc reus, M.condemnatioCriminalisValida iud (some acc) reus) ∧
  (∀ iud optAcc reus, M.condemnatioCriminalisValida iud optAcc reus ↔
    (M.potestIusteIudicare iud reus ∧
     ∃ acc, optAcc = some acc ∧ M.estPersonaRationalis acc ∧ acc ≠ iud ∧ acc ≠ reus))

/-- `II-II.q67.a4`: Inferior judges cannot remit punishment; only supreme sovereign may remit with victim consent and no public harm. -/
def clause_q67_a4 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  ∀ g cond, M.potestLiciteRelaxarePoenam g cond ↔
    (g = .iudexSupremusPrinceps ∧
     cond .consensusPartisLaesae = true ∧
     cond .nullumDamnumBoniCommunis = true)

/-- Question 64 sub-conjunction (`II-II.q64.a1` – `II-II.q64.a8`). -/
def RespondeoBodyQ64 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  clause_q64_a1 M ∧ clause_q64_a2 M ∧ clause_q64_a3 M ∧ clause_q64_a4 M ∧
  clause_q64_a5 M ∧ clause_q64_a6 M ∧ clause_q64_a7 M ∧ clause_q64_a8 M

/-- Question 65 sub-conjunction (`II-II.q65.a1` – `II-II.q65.a4`). -/
def RespondeoBodyQ65 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  clause_q65_a1 M ∧ clause_q65_a2 M ∧ clause_q65_a3 M ∧ clause_q65_a4 M

/-- Question 66 sub-conjunction (`II-II.q66.a1` – `II-II.q66.a9`). -/
def RespondeoBodyQ66 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  clause_q66_a1 M ∧ clause_q66_a2 M ∧ clause_q66_a3 M ∧ clause_q66_a4 M ∧
  clause_q66_a5 M ∧ clause_q66_a6 M ∧ clause_q66_a7 M ∧ clause_q66_a8 M ∧
  clause_q66_a9 M

/-- Question 67 sub-conjunction (`II-II.q67.a1` – `II-II.q67.a4`). -/
def RespondeoBodyQ67 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  clause_q67_a1 M ∧ clause_q67_a2 M ∧ clause_q67_a3 M ∧ clause_q67_a4 M

/--
@provenance st_id="II-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "BonumCommune", "GradusEntis", "ActusHumanus", "ObiectumMorale", "FinisOperantis", "PerSe", "PerAccidens", "PeccatumMortale", "Persona"]
@english_summary "Restrictive first-order conjunction encoding Aquinas's core doctrinal theses across all 25 articles of ST II-II qq. 64-67 together with explicit ImplicitPremises (IP-0641..IP-0645), ActionCorridor projections, and complete negatively-guarded Disputatio soundness including non-bijective II-II.q64.a7."
-/
def RespondeoBody {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) : Prop :=
  implicitPremisesBundle M ∧
  DisputatioClusterSound M ∧
  RespondeoBodyQ64 M ∧
  RespondeoBodyQ65 M ∧
  RespondeoBodyQ66 M ∧
  RespondeoBodyQ67 M

/-! ### Per-Article Adjudicated Theorems (All 25 Articles with Active `bridge_ip_*` & `ActionCorridor` Deductions) -/

/--
@provenance st_id="II-II.q64.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["GradusEntis", "Natura", "Esse", "ActusHumanus", "ObiectumMorale"]
@english_summary "Deductively proves via bridge_ip_0641_gradus_rationalis_et_bruta and ActionCorridor that rational human persons and sub-rational brutes inhabit distinct ontological grades with anti-symmetric teleological ordering, rendering killing plants/brutes for human sustenance a good human act (estActusBonusSimpliciter)."
-/
theorem thm_II_II_q64_a1 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.ontologia.gradus M.homoWitness ≠ M.ontologia.gradus M.brutumWitness ∧
    M.homoWitness ≠ M.brutumWitness ∧
    M.ordinaturTeleologiceAdUsum .substantiaCorporeaBruta .substantiaCompositaRationalis ∧
    ¬ M.ordinaturTeleologiceAdUsum .substantiaCompositaRationalis .substantiaCorporeaBruta ∧
    estActusBonusSimpliciter (M.actusUsusBrutorum M.homoWitness) ∧
    (M.actusUsusBrutorum M.homoWitness).qualObiecti ≠ .malum ∧
    M.numObjections .q64_a1 = 3 ∧
    M.numSedContra .q64_a1 = 1 ∧
    M.disputatioEdge .q64_a1 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q64_a1 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q64_a1 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q64_a1 1 2 = none ∧
    M.directRespondeo .q64_a1 1 = false := by
  rcases hB with ⟨⟨hIP1, _⟩, ⟨hNObj, hNSC, _, hDir, hEdge, _⟩, ⟨hA1, _⟩, _⟩
  rcases hA1 with ⟨_, hGH, hGB, hRatH, hNRatB, hOrd, hNOrd, hAct⟩
  have hGradNe := bridge_ip_0641_gradus_rationalis_et_bruta M.ip M.ontologia
    M.homoWitness M.brutumWitness hIP1 (fun _ => ⟨hGH, hGB⟩)
  have hHNeB : M.homoWitness ≠ M.brutumWitness := fun hEq => hNRatB (hEq ▸ hRatH)
  have hBonus := (hAct M.homoWitness hRatH).2.2.2
  exact ⟨hGradNe, hHNeB, hOrd, hNOrd, hBonus, hBonus.2.1,
    hNObj .q64_a1, hNSC .q64_a1, hEdge .q64_a1 1 1, hEdge .q64_a1 2 2,
    hEdge .q64_a1 3 3, hEdge .q64_a1 1 2, hDir .q64_a1 1⟩

/--
@provenance st_id="II-II.q64.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Persona", "Iustitia", "Lex"]
@english_summary "Deductively proves via bridge_ip_0642_auctoritas_publica_bonum_commune that every rational citizen is a part of the political community and that a dangerous sinner corrupting the common good may be lawfully put to death by public authority."
-/
theorem thm_II_II_q64_a2 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.lexPoenalisPublica.adBonumCommune ∧
    M.lexPoenalisPublica.aCuraCommunitatis ∧
    (∀ x, M.estPersonaRationalis x → M.parsCommunitatisPoliticae x) ∧
    (∃ pub pecc, M.parsCommunitatisPoliticae pecc ∧ M.licetExsequiPoenamMortis pub pecc) ∧
    M.numObjections .q64_a2 = 3 ∧
    M.numSedContra .q64_a2 = 1 ∧
    M.disputatioEdge .q64_a2 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q64_a2 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q64_a2 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q64_a2 2 3 = none ∧
    M.directRespondeo .q64_a2 2 = false := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨hNObj, hNSC, _, hDir, hEdge, _⟩, ⟨_, hA2, hA3, _⟩, _⟩
  rcases hA2 with ⟨hPars, ⟨pub, hRatPub, hAutPub⟩, ⟨pecc, hRatPecc, hStatPecc⟩, hIff⟩
  have hBridge := bridge_ip_0642_auctoritas_publica_bonum_commune M.ip M.lexPoenalisPublica
    hIP2 (fun _ => hA3.1)
  have hExec := (hIff pub pecc).mpr ⟨hRatPub, hRatPecc, hAutPub, hStatPecc⟩
  exact ⟨hBridge.1, hBridge.2.1, hPars, ⟨pub, pecc, hPars pecc hRatPecc, hExec⟩,
    hNObj .q64_a2, hNSC .q64_a2, hEdge .q64_a2 1 1, hEdge .q64_a2 2 2,
    hEdge .q64_a2 3 3, hEdge .q64_a2 2 3, hDir .q64_a2 2⟩

/--
@provenance st_id="II-II.q64.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "BonumCommune", "Persona", "OrdinatioRationis"]
@english_summary "Deductively proves via bridge_ip_0642_auctoritas_publica_bonum_commune that capital execution belongs exclusively to public rulers entrusted with aCuraCommunitatis, and is universally forbidden to private persons even against dangerous malefactors."
-/
theorem thm_II_II_q64_a3 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.lexPoenalisPublica.adBonumCommune ∧
    M.lexPoenalisPublica.aCuraCommunitatis ∧
    M.lexPoenalisPublica.estOrdinatioRationis ∧
    M.lexPoenalisPublica.praecipit .auctoritasPublicaPrincipum ∧
    ¬ M.lexPoenalisPublica.praecipit .personaPrivata ∧
    (∀ priv target, M.auctoritasSubiecti priv = .personaPrivata → ¬ M.licetExsequiPoenamMortis priv target) ∧
    M.numObjections .q64_a3 = 3 ∧
    M.numSedContra .q64_a3 = 1 ∧
    M.disputatioEdge .q64_a3 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q64_a3 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q64_a3 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q64_a3 4 1 = none := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨hNObj, hNSC, _, _, hEdge, _⟩, ⟨_, hA2, hA3, _⟩, _⟩
  rcases hA3 with ⟨hLex, hPrPub, hNPrPriv, _⟩
  have hBridge := bridge_ip_0642_auctoritas_publica_bonum_commune M.ip M.lexPoenalisPublica
    hIP2 (fun _ => hLex)
  refine ⟨hBridge.1, hBridge.2.1, hBridge.2.2, hPrPub, hNPrPriv, ?_,
    hNObj .q64_a3, hNSC .q64_a3, hEdge .q64_a3 1 1, hEdge .q64_a3 2 2,
    hEdge .q64_a3 3 3, hEdge .q64_a3 4 1⟩
  intro priv target hPriv hLic
  have hAut := ((hA2.2.2.2 priv target).mp hLic).2.2.1
  rw [hPriv] at hAut
  cases hAut

/--
@provenance st_id="II-II.q64.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexDivina", "Persona", "Iustitia", "BonumCommune"]
@english_summary "Deductively proves via bridge_ip_0642_auctoritas_publica_bonum_commune and relational exclusion that clerics consecrated to represent Christ's Passion at the altar under the New Law may never execute capital blood punishment, with RES_3 distinguished secundum quid."
-/
theorem thm_II_II_q64_a4 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.lexPoenalisPublica.aCuraCommunitatis ∧
    ¬ M.lexPoenalisPublica.praecipit .clericusMinisterAltaris ∧
    M.munusClericale .clericusMinisterAltaris = some .repraesentatioPassionisChristiSinePoenaSanguinis ∧
    M.munusClericale .auctoritasPublicaPrincipum = none ∧
    (∀ cler target, M.auctoritasSubiecti cler = .clericusMinisterAltaris → ¬ M.licetExsequiPoenamMortis cler target) ∧
    M.numObjections .q64_a4 = 3 ∧
    M.numSedContra .q64_a4 = 1 ∧
    M.disputatioEdge .q64_a4 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q64_a4 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q64_a4 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q64_a4 1 3 = none := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨hNObj, hNSC, _, _, hEdge, _⟩, ⟨_, hA2, hA3, hA4, _⟩, _⟩
  rcases hA4 with ⟨hNPrCler, hMunC, hMunPub, _, _⟩
  have hBridge := bridge_ip_0642_auctoritas_publica_bonum_commune M.ip M.lexPoenalisPublica
    hIP2 (fun _ => hA3.1)
  refine ⟨hBridge.2.1, hNPrCler, hMunC, hMunPub, ?_,
    hNObj .q64_a4, hNSC .q64_a4, hEdge .q64_a4 1 1, hEdge .q64_a4 2 2,
    hEdge .q64_a4 3 3, hEdge .q64_a4 1 3⟩
  intro cler target hCler hLic
  have hAut := ((hA2.2.2.2 cler target).mp hLic).2.2.1
  rw [hCler] at hAut
  cases hAut

/--
@provenance st_id="II-II.q64.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "LexNaturalis", "BonumCommune", "Esse", "ActusPurus", "ObiectumMorale"]
@english_summary "Deductively proves via bridge_ip_0641_gradus_rationalis_et_bruta and ActionCorridor.malum_ex_obiecto_non_excusatur_fine that no created rational person holds dominion over life and death (reserved solely to God, ActusPurus), and suicide violates all three titles and is evil simpliciter for every end."
-/
theorem thm_II_II_q64_a5 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.ontologia.gradus M.homoWitness ≠ M.ontologia.gradus M.brutumWitness ∧
    M.dominusVitaeEtMortis M.deusActusPurus ∧
    (∀ x, M.estPersonaRationalis x →
      ¬ M.dominusVitaeEtMortis x ∧
      (∀ t : TitulusDominiiDiviniHumanaeVitae, M.violatTitulumInSuicidio x t) ∧
      (∀ f : FinisOperantisIustitiae,
        estActusMalusSimpliciter (M.actusSuicidii x f) ∧
        ¬ estActusBonusSimpliciter (M.actusSuicidii x f))) ∧
    M.numObjections .q64_a5 = 5 ∧
    M.numResponsiones .q64_a5 = 5 ∧
    M.disputatioEdge .q64_a5 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q64_a5 5 5 = some .refutedPremise ∧
    M.disputatioEdge .q64_a5 6 6 = none := by
  rcases hB with ⟨⟨hIP1, _⟩, ⟨hNObj, _, hNRes, _, hEdge, _⟩, ⟨hA1, _, _, _, hA5, _⟩, _⟩
  rcases hA5 with ⟨hDom, hNDeRat, hTit, hSuic⟩
  have hGradNe := bridge_ip_0641_gradus_rationalis_et_bruta M.ip M.ontologia
    M.homoWitness M.brutumWitness hIP1 (fun _ => ⟨hA1.2.1, hA1.2.2.1⟩)
  refine ⟨hGradNe, (hDom M.deusActusPurus).mpr rfl, ?_,
    hNObj .q64_a5, hNRes .q64_a5, hEdge .q64_a5 1 1, hEdge .q64_a5 5 5, hEdge .q64_a5 6 6⟩
  intro x hRat
  refine ⟨fun hD => hNDeRat (((hDom x).mp hD) ▸ hRat), hTit x hRat, ?_⟩
  intro f
  rcases hSuic x f hRat with ⟨_, hHum, _, _, hMal⟩
  exact malum_ex_obiecto_non_excusatur_fine (M.actusSuicidii x f) hHum hMal

/--
@provenance st_id="II-II.q64.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simpliciter", "SecundumQuid", "BonumCommune", "Natura", "ObiectumMorale", "FinisOperantis"]
@english_summary "Wires II-II.q64.a6 directly through ActionCorridor.malum_ex_obiecto_non_excusatur_fine, bridge_ip_0641_gradus_rationalis_et_bruta, and bridge_ip_0643_duplex_effectus_per_se_distinguo: killing an innocent person is evil ex obiecto and never becomes licit even when intended for custodiaBoniCommunis (qualFinis = .bonum)."
-/
theorem thm_II_II_q64_a6 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.ontologia.gradus M.homoWitness ≠ M.ontologia.gradus M.brutumWitness ∧
    M.conservatEtPromovetBonumCommune .innocensEtIustus ∧
    ¬ M.qualOccisioHominis.simpliciter .innocensEtIustus ∧
    ¬ M.qualOccisioHominis.secundumQuid .perComparationemAdBonumCommune .innocensEtIustus ∧
    ¬ M.qualOccisioHominis.simpliciter .peccatorPericulosusCommunitati ∧
    M.qualOccisioHominis.secundumQuid .perComparationemAdBonumCommune .peccatorPericulosusCommunitati ∧
    (∀ exec target, M.statusMoralisSubiecti target = .innocensEtIustus → ¬ M.licetExsequiPoenamMortis exec target) ∧
    (∀ x, M.estPersonaRationalis x →
      (M.actusOccisioInnocentis x .custodiaBoniCommunis).qualFinis = .bonum ∧
      (∀ f : FinisOperantisIustitiae,
        estActusMalusSimpliciter (M.actusOccisioInnocentis x f) ∧
        ¬ estActusBonusSimpliciter (M.actusOccisioInnocentis x f))) ∧
    M.numObjections .q64_a6 = 3 ∧
    M.disputatioEdge .q64_a6 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q64_a6 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q64_a6 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q64_a6 1 2 = none := by
  rcases hB with ⟨⟨hIP1, _, hIP3, _⟩, ⟨hNObj, _, _, _, hEdge, _⟩, ⟨hA1, hA2, _, _, _, hA6, hA7, _⟩, _⟩
  rcases hA6 with ⟨hConsI, _, hNSimpI, hNSimpP, _, _, hNSecI, hSecP, hActInn, hFinBon⟩
  have hGradNe := bridge_ip_0641_gradus_rationalis_et_bruta M.ip M.ontologia
    M.homoWitness M.brutumWitness hIP1 (fun _ => ⟨hA1.2.1, hA1.2.2.1⟩)
  have hDist := bridge_ip_0643_duplex_effectus_per_se_distinguo M.ip M.qualOccisioHominis
    .peccatorPericulosusCommunitati .perComparationemAdBonumCommune
    (M.causalitasModiOccisionis .occisioIntentaPublicaProBonoCommuni)
    hIP3 (fun _ => ⟨hA7.2.2.1, hNSimpP, hSecP⟩)
  refine ⟨hGradNe, hConsI, hNSimpI, hNSecI, hDist.2.1, hDist.2.2, ?_, ?_,
    hNObj .q64_a6, hEdge .q64_a6 1 1, hEdge .q64_a6 2 2, hEdge .q64_a6 3 3, hEdge .q64_a6 1 2⟩
  · intro exec target hInn hLic
    have hSt := ((hA2.2.2.2 exec target).mp hLic).2.2.2
    rw [hInn] at hSt
    cases hSt
  · intro x hRat
    refine ⟨hFinBon x hRat, ?_⟩
    intro f
    rcases hActInn x f hRat with ⟨_, hHum, _, _, hMal⟩
    exact malum_ex_obiecto_non_excusatur_fine (M.actusOccisioInnocentis x f) hHum hMal

/--
@provenance st_id="II-II.q64.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Intentio", "ObiectumMorale", "FinisOperantis", "PerSe", "PerAccidens", "BonumCommune"]
@english_summary "Wires II-II.q64.a7 directly through ActionCorridor.estLicitumPerDuplicemEffectum, duplex_effectus_requirit_praeter_intentionem_et_proportionem, malum_ex_obiecto_non_excusatur_fine, and bridge_ip_0643_duplex_effectus_per_se_distinguo: moderate private self-defense praeter intentionem is licit, excessive force or private per-se intent to kill is illicit, a public minister intending lethal defense for the common good acts rightly yet sins simpliciter if moved by private hatred (qualFinis = .malum), and certifies non-bijective Disputatio (5 OBJ, 1 SC, 4 RES, DirectResp OBJ_2)."
-/
theorem thm_II_II_q64_a7 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.causalitasModiOccisionis .occisioIntentaInDefensionePrivata ≠ .perAccidens ∧
    ¬ M.qualDefensioLethalis.simpliciter .defensioModerataPraeterIntentionem ∧
    M.qualDefensioLethalis.secundumQuid .conservatioVitaePerSe .defensioModerataPraeterIntentionem ∧
    (∀ x, M.estPersonaRationalis x → M.auctoritasSubiecti x = .personaPrivata →
      estLicitumPerDuplicemEffectum (M.actusDefensionis .defensioPrivataModerata x) ∧
      (M.actusDefensionis .defensioPrivataModerata x).modusEffectus ≠ .perSeIntentum ∧
      (M.actusDefensionis .defensioPrivataModerata x).proportioDebita = true ∧
      estActusMalusSimpliciter (M.actusDefensionis .defensioPrivataImmoderata x) ∧
      ¬ estLicitumPerDuplicemEffectum (M.actusDefensionis .defensioPrivataImmoderata x) ∧
      estActusMalusSimpliciter (M.actusDefensionis .defensioPrivataOccisioIntenta x) ∧
      ¬ estLicitumPerDuplicemEffectum (M.actusDefensionis .defensioPrivataOccisioIntenta x)) ∧
    (∀ pub, M.estPersonaRationalis pub → M.auctoritasSubiecti pub = .auctoritasPublicaPrincipum →
      estActusBonusSimpliciter (M.actusDefensionis .ministerPublicusProBonoCommuni pub) ∧
      (M.actusDefensionis .ministerPublicusProBonoCommuni pub).modusEffectus = .perSeIntentum ∧
      estActusMalusSimpliciter (M.actusDefensionis .ministerPublicusExPrivatoOdio pub) ∧
      ¬ estActusBonusSimpliciter (M.actusDefensionis .ministerPublicusExPrivatoOdio pub)) ∧
    M.numObjections .q64_a7 = 5 ∧
    M.numSedContra .q64_a7 = 1 ∧
    M.numResponsiones .q64_a7 = 4 ∧
    M.directRespondeo .q64_a7 2 = true ∧
    M.disputatioEdge .q64_a7 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q64_a7 2 3 = some .refutedPremise ∧
    M.disputatioEdge .q64_a7 3 4 = some .refutedPremise ∧
    M.disputatioEdge .q64_a7 4 5 = some .refutedPremise ∧
    M.disputatioEdge .q64_a7 2 2 = none := by
  rcases hB with ⟨⟨_, _, hIP3, _⟩, ⟨hNObj, hNSC, hNRes, hDir, hEdge, _⟩, ⟨_, _, _, _, _, _, hA7, _⟩, _⟩
  rcases hA7 with ⟨_, hCPerSe, _, hNSimpD, hSecD, _, _, hPriv, hPub⟩
  have hBridge := bridge_ip_0643_duplex_effectus_per_se_distinguo M.ip M.qualDefensioLethalis
    .defensioModerataPraeterIntentionem .conservatioVitaePerSe
    (M.causalitasModiOccisionis .occisioIntentaInDefensionePrivata)
    hIP3 (fun _ => ⟨hCPerSe, hNSimpD, hSecD⟩)
  refine ⟨hBridge.1, hBridge.2.1, hBridge.2.2, ?_, ?_,
    hNObj .q64_a7, hNSC .q64_a7, hNRes .q64_a7, hDir .q64_a7 2,
    hEdge .q64_a7 1 1, hEdge .q64_a7 2 3, hEdge .q64_a7 3 4, hEdge .q64_a7 4 5, hEdge .q64_a7 2 2⟩
  · intro x hRat hAut
    rcases hPriv x hRat hAut with ⟨_, _, _, hDE, hImH, hImProp, hImCirc, hInH, hInMod, hInMal⟩
    have hReq := duplex_effectus_requirit_praeter_intentionem_et_proportionem
      (M.actusDefensionis .defensioPrivataModerata x) hDE
    have hImMal : estActusMalusSimpliciter (M.actusDefensionis .defensioPrivataImmoderata x) :=
      ⟨hImH, Or.inr (Or.inl hImCirc)⟩
    have hNImDE : ¬ estLicitumPerDuplicemEffectum (M.actusDefensionis .defensioPrivataImmoderata x) := by
      intro hBad
      have hP := (duplex_effectus_requirit_praeter_intentionem_et_proportionem _ hBad).2.1
      rw [hImProp] at hP
      cases hP
    have hInCor := malum_ex_obiecto_non_excusatur_fine
      (M.actusDefensionis .defensioPrivataOccisioIntenta x) hInH hInMal
    have hNInDE : ¬ estLicitumPerDuplicemEffectum (M.actusDefensionis .defensioPrivataOccisioIntenta x) := by
      intro hBad
      exact (duplex_effectus_requirit_praeter_intentionem_et_proportionem _ hBad).1 hInMod
    exact ⟨hDE, hReq.1, hReq.2.1, hImMal, hNImDE, hInCor.1, hNInDE⟩
  · intro pub hRat hAut
    rcases hPub pub hRat hAut with ⟨_, _, _, hPubMod, hPubBon, _, hOdH, _, _, hOdFin⟩
    have hOdMal : estActusMalusSimpliciter (M.actusDefensionis .ministerPublicusExPrivatoOdio pub) :=
      ⟨hOdH, Or.inr (Or.inr (Or.inl hOdFin))⟩
    have hNOdBon : ¬ estActusBonusSimpliciter (M.actusDefensionis .ministerPublicusExPrivatoOdio pub) := by
      intro hBon
      have hF := hBon.2.2.2.1
      rw [hOdFin] at hF
      cases hF
    exact ⟨hPubBon, hPubMod, hOdMal, hNOdBon⟩

/--
@provenance st_id="II-II.q64.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerAccidens", "Voluntarium", "PeccatumMortale", "Simpliciter", "SecundumQuid"]
@english_summary "Deductively proves via bridge_ip_0643_duplex_effectus_per_se_distinguo that chance homicide in a lawful work with due diligence incurs no homicidal guilt, whereas chance homicide in an unlawful deed or without due care is voluntary per accidens and imputed to guilt."
-/
theorem thm_II_II_q64_a8 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.causalitasModiOccisionis .casualisInReLicitaCumDiligentia = .perAccidens ∧
    ¬ M.imputaturAdReatumHomicidii .casualisInReLicitaCumDiligentia ∧
    M.imputaturAdReatumHomicidii .casualisInReIllicitaVelSineDiligentia ∧
    ¬ M.qualCasualeVoluntarium.simpliciter .casualisInReIllicitaVelSineDiligentia ∧
    M.qualCasualeVoluntarium.secundumQuid .voluntariumPerAccidensExIllicitoVelNegligentia .casualisInReIllicitaVelSineDiligentia ∧
    ¬ M.qualCasualeVoluntarium.secundumQuid .voluntariumPerAccidensExIllicitoVelNegligentia .casualisInReLicitaCumDiligentia ∧
    M.numObjections .q64_a8 = 3 ∧
    M.disputatioEdge .q64_a8 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q64_a8 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q64_a8 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q64_a8 2 1 = none := by
  rcases hB with ⟨⟨_, _, hIP3, _⟩, ⟨hNObj, _, _, _, hEdge, _⟩, ⟨_, _, _, _, _, _, hA7, hA8⟩, _⟩
  rcases hA8 with ⟨hCLic, _, hNImpL, hImpI, _, hNSimpI, hNSecL, hSecI⟩
  have hDist := bridge_ip_0643_duplex_effectus_per_se_distinguo M.ip M.qualCasualeVoluntarium
    .casualisInReIllicitaVelSineDiligentia .voluntariumPerAccidensExIllicitoVelNegligentia
    (M.causalitasModiOccisionis .occisioIntentaInDefensionePrivata)
    hIP3 (fun _ => ⟨hA7.2.1, hNSimpI, hSecI⟩)
  exact ⟨hCLic, hNImpL, hImpI, hDist.2.1, hDist.2.2, hNSecL,
    hNObj .q64_a8, hEdge .q64_a8 1 1, hEdge .q64_a8 2 2, hEdge .q64_a8 3 3, hEdge .q64_a8 2 1⟩

/--
@provenance st_id="II-II.q65.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["BonumCommune", "Persona", "Simpliciter", "SecundumQuid"]
@english_summary "Deductively proves via bridge_ip_0642_auctoritas_publica_bonum_commune and distinguo_simpliciter_secundumQuid that bodily mutilation ranks strictly below homicide and above detention/striking, is unlawful privately for a healthy member, and is licit secundum quid solely by public penal power or for excising a decayed member."
-/
theorem thm_II_II_q65_a1 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.lexPoenalisPublica.adBonumCommune ∧
    M.ordoGravitatisLaesionis .occisioTotalis > M.ordoGravitatisLaesionis .verberatioSensibilis ∧
    ¬ M.qualMutilatioMembri.simpliciter .poenaPerPublicamPotestatem ∧
    M.qualMutilatioMembri.secundumQuid .adBonumTotiusCorporisVelCommunitatis .poenaPerPublicamPotestatem ∧
    M.qualMutilatioMembri.secundumQuid .adBonumTotiusCorporisVelCommunitatis .membrumPutridumProSaluteTotiusCorporis ∧
    ¬ M.qualMutilatioMembri.secundumQuid .adBonumTotiusCorporisVelCommunitatis .privatoConsensuMembrumSanum ∧
    M.numObjections .q65_a1 = 3 ∧
    M.disputatioEdge .q65_a1 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q65_a1 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q65_a1 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q65_a1 1 3 = none := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨hNObj, _, _, _, hEdge, _⟩, ⟨_, _, hA3, _⟩, ⟨hQ65A1, _⟩, _⟩
  rcases hQ65A1 with ⟨hG1, hG2, hG3, hNSimp, hNPriv, hPub, hPut⟩
  have hBridge := bridge_ip_0642_auctoritas_publica_bonum_commune M.ip M.lexPoenalisPublica
    hIP2 (fun _ => hA3.1)
  have hDist := distinguo_simpliciter_secundumQuid M.qualMutilatioMembri
    .poenaPerPublicamPotestatem .adBonumTotiusCorporisVelCommunitatis
    (hNSimp .poenaPerPublicamPotestatem) hPub
  have hTrans : M.ordoGravitatisLaesionis .occisioTotalis > M.ordoGravitatisLaesionis .verberatioSensibilis :=
    Nat.lt_trans hG3 (Nat.lt_trans hG2 hG1)
  exact ⟨hBridge.1, hTrans, hDist.1, hDist.2, hPut, hNPriv,
    hNObj .q65_a1, hEdge .q65_a1 1 1, hEdge .q65_a1 2 2, hEdge .q65_a1 3 3, hEdge .q65_a1 1 3⟩

/--
@provenance st_id="II-II.q65.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "IusPaternum", "IusDominativum"]
@english_summary "Deductively proves via bridge_ip_0642_auctoritas_publica_bonum_commune and domestic relational jurisdiction that corrective striking is licit for parents under iusPaternum and masters under iusDominativum, and forbidden without domestic authority, with RES_1 distinguished secundum quid."
-/
theorem thm_II_II_q65_a2 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.lexPoenalisPublica.aCuraCommunitatis ∧
    SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusDominativum ∧
    (∃ sup sub, M.licetVerberareCausaCorrectionis sup sub) ∧
    (∃ x y, M.estPersonaRationalis x ∧ M.estPersonaRationalis y ∧ ¬ M.licetVerberareCausaCorrectionis x y) ∧
    M.numObjections .q65_a2 = 3 ∧
    M.disputatioEdge .q65_a2 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q65_a2 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q65_a2 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q65_a2 2 3 = none := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨hNObj, _, _, _, hEdge, _⟩, ⟨_, _, hA3, _⟩, ⟨_, hQ65A2, _⟩, _⟩
  rcases hQ65A2 with ⟨⟨sup, sub, hPat⟩, _, ⟨x, y, hRx, hRy, hNP, hND⟩, hIff⟩
  have hBridge := bridge_ip_0642_auctoritas_publica_bonum_commune M.ip M.lexPoenalisPublica
    hIP2 (fun _ => hA3.1)
  have hNoVerb : ¬ M.licetVerberareCausaCorrectionis x y := by
    intro hV
    rcases (hIff x y).mp hV with hP | hD
    · exact hNP hP
    · exact hND hD
  exact ⟨hBridge.2.1, by decide, ⟨sup, sub, (hIff sup sub).mpr (Or.inl hPat)⟩,
    ⟨x, y, hRx, hRy, hNoVerb⟩,
    hNObj .q65_a2, hEdge .q65_a2 1 1, hEdge .q65_a2 2 2, hEdge .q65_a2 3 3, hEdge .q65_a2 2 3⟩

/--
@provenance st_id="II-II.q65.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Persona", "Lex"]
@english_summary "Deductively proves via bridge_ip_0642_auctoritas_publica_bonum_commune that custodial imprisonment is lawful solely for public authority acting either in punishment or as precaution against evil, and never arbitrarily or privately, with RES_3 distinguished secundum quid."
-/
theorem thm_II_II_q65_a3 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.lexPoenalisPublica.estOrdinatioRationis ∧
    (∃ pub, M.licitaIncarceratio pub .poenaSecundumOrdinemIustitiae ∧
      M.licitaIncarceratio pub .cautelaVitandiMali) ∧
    (∀ x, ¬ M.licitaIncarceratio x .detentioArbitrariaExtraIustitiam) ∧
    (∀ priv m, M.auctoritasSubiecti priv = .personaPrivata → ¬ M.licitaIncarceratio priv m) ∧
    M.numObjections .q65_a3 = 3 ∧
    M.disputatioEdge .q65_a3 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q65_a3 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q65_a3 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q65_a3 3 2 = none := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨hNObj, _, _, _, hEdge, _⟩, ⟨_, hA2, hA3, _⟩, ⟨_, _, hQ65A3, _⟩, _⟩
  rcases hA2.2.1 with ⟨pub, hRatPub, hAutPub⟩
  have hBridge := bridge_ip_0642_auctoritas_publica_bonum_commune M.ip M.lexPoenalisPublica
    hIP2 (fun _ => hA3.1)
  refine ⟨hBridge.2.2,
    ⟨pub, (hQ65A3 pub .poenaSecundumOrdinemIustitiae).mpr ⟨hRatPub, hAutPub, Or.inl rfl⟩,
          (hQ65A3 pub .cautelaVitandiMali).mpr ⟨hRatPub, hAutPub, Or.inr rfl⟩⟩,
    ?_, ?_, hNObj .q65_a3, hEdge .q65_a3 1 1, hEdge .q65_a3 2 2,
    hEdge .q65_a3 3 3, hEdge .q65_a3 3 2⟩
  · intro x hArb
    rcases ((hQ65A3 x .detentioArbitrariaExtraIustitiam).mp hArb).2.2 with h | h <;> cases h
  · intro priv m hPriv hInc
    have hAut := ((hQ65A3 priv m).mp hInc).2.1
    rw [hPriv] at hAut
    cases hAut

/--
@provenance st_id="II-II.q65.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "PeccatumMortale", "Iustitia", "Simpliciter", "SecundumQuid"]
@english_summary "Deductively proves via bridge_ip_0643_duplex_effectus_per_se_distinguo that injuring a connected person (son or servant) does not aggravate the sin simpliciter, because dignity or magnitude of harm against a principal person can outweigh it, while aggravating it secundum quid (ceteris paribus)."
-/
theorem thm_II_II_q65_a4 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    ¬ M.qualGravitasIniuriae.simpliciter .personaConiunctaAlteriFiliusVelServus ∧
    M.qualGravitasIniuriae.secundumQuid .ceterisParibusRedundansInPlures .personaConiunctaAlteriFiliusVelServus ∧
    M.qualGravitasIniuriae.secundumQuid .praeponderantiaDignitatisVelMagnitudinisDamni .personaSingularisPrincipalis ∧
    M.numObjections .q65_a4 = 3 ∧
    M.disputatioEdge .q65_a4 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q65_a4 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q65_a4 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q65_a4 1 2 = none := by
  rcases hB with ⟨⟨_, _, hIP3, _⟩, ⟨hNObj, _, _, _, hEdge, _⟩, ⟨_, _, _, _, _, _, hA7, _⟩, ⟨_, _, _, hQ65A4⟩, _⟩
  rcases hQ65A4 with ⟨hNSimpC, _, hSecC, _, hSecP⟩
  have hDist := bridge_ip_0643_duplex_effectus_per_se_distinguo M.ip M.qualGravitasIniuriae
    .personaConiunctaAlteriFiliusVelServus .ceterisParibusRedundansInPlures
    (M.causalitasModiOccisionis .occisioIntentaInDefensionePrivata)
    hIP3 (fun _ => ⟨hA7.2.1, hNSimpC, hSecC⟩)
  exact ⟨hDist.2.1, hDist.2.2, hSecP,
    hNObj .q65_a4, hEdge .q65_a4 1 1, hEdge .q65_a4 2 2, hEdge .q65_a4 3 3, hEdge .q65_a4 1 2⟩

/--
@provenance st_id="II-II.q66.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Ratio", "Voluntarium", "GradusEntis", "ActusPurus"]
@english_summary "Deductively proves via bridge_ip_0641_gradus_rationalis_et_bruta that external material things belong to a sub-rational grade distinct from rational persons, with intrinsic nature subject solely to God while man possesses natural dominion over their exterior use."
-/
theorem thm_II_II_q66_a1 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.ontologia.gradus M.homoWitness ≠ M.ontologia.gradus M.resExteriorWitness ∧
    M.habetDominiumInRem M.deusActusPurus M.resExteriorWitness .naturaIntrinsecaRei ∧
    ¬ M.habetDominiumInRem M.homoWitness M.resExteriorWitness .naturaIntrinsecaRei ∧
    M.habetDominiumInRem M.homoWitness M.resExteriorWitness .ususReiExterioris ∧
    M.numObjections .q66_a1 = 3 ∧
    M.disputatioEdge .q66_a1 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q66_a1 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q66_a1 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q66_a1 1 2 = none := by
  rcases hB with ⟨⟨hIP1, _⟩, ⟨hNObj, _, _, _, hEdge, _⟩, ⟨hA1, _⟩, _, ⟨hQ66A1, _⟩, _⟩
  rcases hQ66A1 with ⟨hGR, _, _, hDeDom, hHumDom⟩
  have hGradNe := bridge_ip_0641_gradus_rationalis_et_bruta M.ip M.ontologia
    M.homoWitness M.resExteriorWitness hIP1 (fun _ => ⟨hA1.2.1, hGR⟩)
  rcases hHumDom M.homoWitness hA1.2.2.2.1 with ⟨hNNat, hUsus⟩
  exact ⟨hGradNe, hDeDom, hNNat, hUsus,
    hNObj .q66_a1, hEdge .q66_a1 1 1, hEdge .q66_a1 2 2, hEdge .q66_a1 3 3, hEdge .q66_a1 1 2⟩

/--
@provenance st_id="II-II.q66.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusGentium", "IusNaturale", "Iustitia", "BonumCommune"]
@english_summary "Deductively proves via bridge_ip_0642_auctoritas_publica_bonum_commune and OrdoModalis that human law instituting private stewardship (potestas procurandi et dispensandi) is ordered adBonumCommune and modally conveniens (not necessariumAbsolute), while requiring common sharing in need."
-/
theorem thm_II_II_q66_a2 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.lexProprietatisHumana.adBonumCommune ∧
    M.lexProprietatisHumana.praecipit .potestasProcurandiEtDispensandi ∧
    M.lexProprietatisHumana.praecipit .ususCommunisInNecessitate ∧
    ¬ M.lexProprietatisHumana.praecipit .ususExclusivusSineCommunicatione ∧
    M.ordoModalis.possibile (M.lexProprietatisHumana.praecipit .potestasProcurandiEtDispensandi) ∧
    ¬ M.ordoModalis.necessariumAbsolute (M.lexProprietatisHumana.praecipit .potestasProcurandiEtDispensandi) ∧
    M.numObjections .q66_a2 = 3 ∧
    M.disputatioEdge .q66_a2 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q66_a2 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q66_a2 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q66_a2 3 1 = none := by
  rcases hB with ⟨⟨_, hIP2, _, _, _⟩, ⟨hNObj, _, _, _, hEdge, _⟩, _, _, ⟨_, hQ66A2, _⟩, _⟩
  rcases hQ66A2 with ⟨hLex, hProc, hUsus, hNExcl, hConv, hNAbs⟩
  have hBridge := bridge_ip_0642_auctoritas_publica_bonum_commune M.ip M.lexProprietatisHumana
    hIP2 (fun _ => hLex)
  have hPoss := M.ordoModalis.conv_impl_poss _ hConv
  exact ⟨hBridge.1, hProc, hUsus, hNExcl, hPoss, hNAbs,
    hNObj .q66_a2, hEdge .q66_a2 1 1, hEdge .q66_a2 2 2, hEdge .q66_a2 3 3, hEdge .q66_a2 3 1⟩

/--
@provenance st_id="II-II.q66.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ratio", "Persona", "GradusEntis"]
@english_summary "Deductively proves via bridge_ip_0641_gradus_rationalis_et_bruta that possessed corporeal goods are ontologically distinct from rational persons, and theft alone unites all three constitutive notes (contrary to justice, over a possessed thing, taken secretly), with RES_1 and RES_3 distinguished secundum quid."
-/
theorem thm_II_II_q66_a3 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.homoWitness ≠ M.resExteriorWitness ∧
    (∀ n : NotaConstitutivaFurti, M.concurritNotaInSpecie .furtumOccultum n) ∧
    ¬ M.concurritNotaInSpecie .rapinaViolenta .acceptioOcculta ∧
    ¬ M.concurritNotaInSpecie .acceptioLicitaInExtremaNecessitate .usurpatioReiAlienaeContraIustitiam ∧
    M.numObjections .q66_a3 = 3 ∧
    M.disputatioEdge .q66_a3 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q66_a3 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q66_a3 3 3 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q66_a3 1 2 = none := by
  rcases hB with ⟨⟨hIP1, _⟩, ⟨hNObj, _, _, _, hEdge, _⟩, ⟨hA1, _⟩, _, ⟨hQ66A1, _, hQ66A3, _⟩, _⟩
  have hGradNe := bridge_ip_0641_gradus_rationalis_et_bruta M.ip M.ontologia
    M.homoWitness M.resExteriorWitness hIP1 (fun _ => ⟨hA1.2.1, hQ66A1.1⟩)
  have hNe : M.homoWitness ≠ M.resExteriorWitness := fun hEq => hGradNe (congrArg M.ontologia.gradus hEq)
  rcases hQ66A3 with ⟨hFurt, _, _, hNRapOcc, hNExt⟩
  exact ⟨hNe, hFurt, hNRapOcc, hNExt,
    hNObj .q66_a3, hEdge .q66_a3 1 1, hEdge .q66_a3 2 2, hEdge .q66_a3 3 3, hEdge .q66_a3 1 2⟩

/--
@provenance st_id="II-II.q66.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Voluntarium", "Ratio"]
@english_summary "Proves specific moral separation between theft (furtumOccultum, involuntary through ignorance) and robbery (rapinaViolenta, involuntary through manifest violence), while lawful taking in extreme necessity and just public coercion carry neither involuntary injustice."
-/
theorem thm_II_II_q66_a4 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.ip.ip_0644_distinctio_proprietatis_et_usus_communis ∧
    M.modusInvoluntariiSpeciei .furtumOccultum = some .perIgnorantiamOcculte ∧
    M.modusInvoluntariiSpeciei .rapinaViolenta = some .perViolentiamManifeste ∧
    M.modusInvoluntariiSpeciei .furtumOccultum ≠ M.modusInvoluntariiSpeciei .rapinaViolenta ∧
    M.modusInvoluntariiSpeciei .acceptioLicitaInExtremaNecessitate = none ∧
    M.numObjections .q66_a4 = 3 ∧
    M.disputatioEdge .q66_a4 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q66_a4 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q66_a4 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q66_a4 2 3 = none := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, ⟨hNObj, _, _, _, hEdge, _⟩, _, _, ⟨_, _, _, hQ66A4, _⟩, _⟩
  rcases hQ66A4 with ⟨hF, hR, hExt, _⟩
  refine ⟨hIP4, hF, hR, ?_, hExt,
    hNObj .q66_a4, hEdge .q66_a4 1 1, hEdge .q66_a4 2 2, hEdge .q66_a4 3 3, hEdge .q66_a4 2 3⟩
  rw [hF, hR]
  decide

/--
@provenance st_id="II-II.q66.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "ObiectumMorale", "ActusHumanus"]
@english_summary "Wires II-II.q66.a5 through ActionCorridor.malum_ex_obiecto_non_excusatur_fine: because theft has an intrinsically evil object (occultaAcceptioReiAlienae), every deliberate theft is evil simpliciter and never excused by a good end, with RES_2 distinguished secundum quid."
-/
theorem thm_II_II_q66_a5 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.ip.ip_0644_distinctio_proprietatis_et_usus_communis ∧
    (∀ x, M.estPersonaRationalis x →
      estActusMalusSimpliciter (M.actusAcceptionisRei .furtumOccultum x) ∧
      ¬ estActusBonusSimpliciter (M.actusAcceptionisRei .furtumOccultum x)) ∧
    M.numObjections .q66_a5 = 3 ∧
    M.disputatioEdge .q66_a5 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q66_a5 2 2 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q66_a5 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q66_a5 1 3 = none := by
  rcases hB with ⟨⟨_, _, _, hIP4, _⟩, ⟨hNObj, _, _, _, hEdge, _⟩, _, _, ⟨_, _, _, _, hQ66A5, _⟩, _⟩
  refine ⟨hIP4, ?_,
    hNObj .q66_a5, hEdge .q66_a5 1 1, hEdge .q66_a5 2 2, hEdge .q66_a5 3 3, hEdge .q66_a5 1 3⟩
  intro x hRat
  rcases hQ66A5 x hRat with ⟨_, hHum, _, hMal⟩
  exact malum_ex_obiecto_non_excusatur_fine (M.actusAcceptionisRei .furtumOccultum x) hHum hMal

/--
@provenance st_id="II-II.q66.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "Iustitia", "Caritas", "VirtusAcquisita", "MediumRei"]
@english_summary "Proves that theft is a mortal sin contrary to charity, and applies ActionCorridor.virtus_imperfecta_non_est_perfecta to separate perfect justice informed by charity from imperfect acquired civic justice (both seated in voluntas with mediumRei), with RES_1 distinguished secundum quid."
-/
theorem thm_II_II_q66_a6 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.estPeccatumMortaleContraCaritatem .furtumOccultum ∧
    ¬ M.estPeccatumMortaleContraCaritatem .acceptioLicitaInExtremaNecessitate ∧
    (∃ xPerf, M.estPersonaRationalis xPerf ∧
      (M.habitusIustitiae xPerf).facultas = .voluntas ∧
      (M.habitusIustitiae xPerf).medium = .mediumRei ∧
      estVirtusPerfectaSimpliciter (M.habitusIustitiae xPerf)) ∧
    (∃ xImp, M.estPersonaRationalis xImp ∧
      estVirtusImperfectaSecundumQuid (M.habitusIustitiae xImp) ∧
      ¬ estVirtusPerfectaSimpliciter (M.habitusIustitiae xImp)) ∧
    M.numObjections .q66_a6 = 3 ∧
    M.disputatioEdge .q66_a6 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q66_a6 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q66_a6 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q66_a6 2 1 = none := by
  rcases hB with ⟨_, ⟨hNObj, _, _, _, hEdge, _⟩, _, _, ⟨_, _, _, _, _, hQ66A6, _⟩, _⟩
  rcases hQ66A6 with ⟨hMortF, _, hNMortExt, _, hHabSpec, ⟨xP, hRP, hPerf⟩, ⟨xI, hRI, hImp⟩⟩
  rcases hHabSpec xP hRP with ⟨_, hFac, hMed⟩
  have hNPerf := virtus_imperfecta_non_est_perfecta (M.habitusIustitiae xI) hImp
  exact ⟨hMortF, hNMortExt, ⟨xP, hRP, hFac, hMed, hPerf⟩, ⟨xI, hRI, hImp, hNPerf⟩,
    hNObj .q66_a6, hEdge .q66_a6 1 1, hEdge .q66_a6 2 2, hEdge .q66_a6 3 3, hEdge .q66_a6 2 1⟩

/--
@provenance st_id="II-II.q66.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IusNaturale", "IusPositivum", "LexNaturalis", "IpsaResIusta", "ObiectumMorale"]
@english_summary "Deductively proves via bridge_ip_0642_auctoritas_publica_bonum_commune, RelatioIurisEtLegis, and ActionCorridor that human positive property law cannot derogate from natural law in extreme necessity, re-specifying taking for sustenance into a licit act (estActusBonusSimpliciter) rather than theft."
-/
theorem thm_II_II_q66_a7 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.lexProprietatisHumana.adBonumCommune ∧
    M.relatioIurisProprietatis.species .potestasProcurandiEtDispensandi ≠
      M.relatioIurisProprietatis.species .ususCommunisInNecessitate ∧
    M.praevaletIusSuperius .iusNaturale .iusPositivum ∧
    ¬ M.praevaletIusSuperius .iusPositivum .iusNaturale ∧
    (∀ x, M.estPersonaRationalis x →
      estActusBonusSimpliciter (M.actusAcceptionisRei .acceptioLicitaInExtremaNecessitate x) ∧
      (M.actusAcceptionisRei .acceptioLicitaInExtremaNecessitate x).qualObiecti ≠ .malum) ∧
    M.numObjections .q66_a7 = 3 ∧
    M.disputatioEdge .q66_a7 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q66_a7 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q66_a7 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q66_a7 1 2 = none := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨hNObj, _, _, _, hEdge, _⟩, _, _, ⟨_, hQ66A2, _, _, _, _, hQ66A7, _⟩, _⟩
  rcases hQ66A7 with ⟨hPos, hNat, _, _, _, _, _, hPraev, hNPraev, hActExt⟩
  have hBridge := bridge_ip_0642_auctoritas_publica_bonum_commune M.ip M.lexProprietatisHumana
    hIP2 (fun _ => hQ66A2.1)
  have hSpNe : M.relatioIurisProprietatis.species .potestasProcurandiEtDispensandi ≠
      M.relatioIurisProprietatis.species .ususCommunisInNecessitate := by
    rw [hPos, hNat]; decide
  refine ⟨hBridge.1, hSpNe, hPraev, hNPraev, ?_,
    hNObj .q66_a7, hEdge .q66_a7 1 1, hEdge .q66_a7 2 2, hEdge .q66_a7 3 3, hEdge .q66_a7 1 2⟩
  intro x hRat
  have hBon := (hActExt x hRat).2.2.2
  exact ⟨hBon, hBon.2.1⟩

/--
@provenance st_id="II-II.q66.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "PeccatumMortale", "Persona", "BonumCommune", "ObiectumMorale"]
@english_summary "Deductively proves via bridge_ip_0642_auctoritas_publica_bonum_commune and ActionCorridor.malum_ex_obiecto_non_excusatur_fine that private violent seizure and unjust official seizure are robbery (evil simpliciter), whereas public coercion within justice is not robbery, with RES_1 distinguished secundum quid."
-/
theorem thm_II_II_q66_a8 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.lexPoenalisPublica.aCuraCommunitatis ∧
    M.classificatioCoactionis .privataViolenta = .rapinaViolenta ∧
    M.classificatioCoactionis .publicaContraIustitiam = .rapinaViolenta ∧
    M.classificatioCoactionis .publicaSecundumIustitiam = .coactioPublicaIusta ∧
    ¬ M.estPeccatumMortaleContraCaritatem (M.classificatioCoactionis .publicaSecundumIustitiam) ∧
    (∀ x, M.estPersonaRationalis x →
      estActusMalusSimpliciter (M.actusAcceptionisRei .rapinaViolenta x) ∧
      ¬ estActusBonusSimpliciter (M.actusAcceptionisRei .rapinaViolenta x)) ∧
    M.numObjections .q66_a8 = 3 ∧
    M.disputatioEdge .q66_a8 1 1 = some .distinguishedSecundumQuid ∧
    M.disputatioEdge .q66_a8 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q66_a8 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q66_a8 3 1 = none := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨hNObj, _, _, _, hEdge, _⟩, ⟨_, _, hA3, _⟩, _, ⟨_, _, _, _, _, hQ66A6, _, hQ66A8, _⟩, _⟩
  rcases hQ66A8 with ⟨hPriv, hPubIll, hPubIust, hActRap⟩
  have hBridge := bridge_ip_0642_auctoritas_publica_bonum_commune M.ip M.lexPoenalisPublica
    hIP2 (fun _ => hA3.1)
  have hNMortPub : ¬ M.estPeccatumMortaleContraCaritatem (M.classificatioCoactionis .publicaSecundumIustitiam) := by
    rw [hPubIust]; exact hQ66A6.2.2.2.1
  refine ⟨hBridge.2.1, hPriv, hPubIll, hPubIust, hNMortPub, ?_,
    hNObj .q66_a8, hEdge .q66_a8 1 1, hEdge .q66_a8 2 2, hEdge .q66_a8 3 3, hEdge .q66_a8 3 1⟩
  intro x hRat
  rcases hActRap x hRat with ⟨_, hHum, _, hMal⟩
  exact malum_ex_obiecto_non_excusatur_fine (M.actusAcceptionisRei .rapinaViolenta x) hHum hMal

/--
@provenance st_id="II-II.q66.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Voluntarium", "Persona", "Iustitia"]
@english_summary "Proves strict asymmetric gravity ordering placing robbery above theft and theft above lawful taking in extreme necessity, grounded in direct violence against the will and personal ignominy."
-/
theorem thm_II_II_q66_a9 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.gradusGravitatisUsurpationis .rapinaViolenta > M.gradusGravitatisUsurpationis .furtumOccultum ∧
    ¬ (M.gradusGravitatisUsurpationis .furtumOccultum > M.gradusGravitatisUsurpationis .rapinaViolenta) ∧
    M.habetRationemGravitatisRapinae .rapinaViolenta .violentiaDirectiusContraVoluntatem ∧
    M.habetRationemGravitatisRapinae .rapinaViolenta .ignominiaVelIniuriaPersonalis ∧
    ¬ M.habetRationemGravitatisRapinae .furtumOccultum .ignominiaVelIniuriaPersonalis ∧
    M.numObjections .q66_a9 = 3 ∧
    M.disputatioEdge .q66_a9 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q66_a9 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q66_a9 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q66_a9 1 2 = none := by
  rcases hB with ⟨_, ⟨hNObj, _, _, _, hEdge, _⟩, _, _, ⟨_, _, _, _, _, _, _, _, hQ66A9⟩, _⟩
  rcases hQ66A9 with ⟨hGt, _, hViol, hIgn, _, hNFurtIgn⟩
  have hAsym : ¬ (M.gradusGravitatisUsurpationis .furtumOccultum > M.gradusGravitatisUsurpationis .rapinaViolenta) :=
    fun hContra => Nat.lt_irrefl _ (Nat.lt_trans hGt hContra)
  exact ⟨hGt, hAsym, hViol, hIgn, hNFurtIgn,
    hNObj .q66_a9, hEdge .q66_a9 1 1, hEdge .q66_a9 2 2, hEdge .q66_a9 3 3, hEdge .q66_a9 1 2⟩

/--
@provenance st_id="II-II.q67.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Iustitia", "Persona", "BonumCommune"]
@english_summary "Deductively proves via bridge_ip_0642_auctoritas_publica_bonum_commune that a judicial sentence is a particular coercive law requiring aCuraCommunitatis, so no judge may justly judge a person outside his ordinary or delegated jurisdiction."
-/
theorem thm_II_II_q67_a1 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.ip.ip_0645_ordo_iudiciarius_et_persona_publica ∧
    M.lexSententiaeIudicialis.adBonumCommune ∧
    M.lexSententiaeIudicialis.aCuraCommunitatis ∧
    (∃ iud sub, M.potestIusteIudicare iud sub) ∧
    (∀ iud ext, M.titulusIurisdictionisInSubditum iud ext = .nullaSubiectio → ¬ M.potestIusteIudicare iud ext) ∧
    M.numObjections .q67_a1 = 3 ∧
    M.disputatioEdge .q67_a1 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q67_a1 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q67_a1 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q67_a1 1 2 = none := by
  rcases hB with ⟨⟨_, hIP2, _, _, hIP5⟩, ⟨hNObj, _, _, _, hEdge, _⟩, _, _, _, ⟨hQ67A1, _⟩⟩
  rcases hQ67A1 with ⟨hLex, _, _, _, _, hEx, _, hIff⟩
  have hBridge := bridge_ip_0642_auctoritas_publica_bonum_commune M.ip M.lexSententiaeIudicialis
    hIP2 (fun _ => hLex)
  refine ⟨hIP5, hBridge.1, hBridge.2.1, hEx, ?_,
    hNObj .q67_a1, hEdge .q67_a1 1 1, hEdge .q67_a1 2 2, hEdge .q67_a1 3 3, hEdge .q67_a1 1 2⟩
  intro iud ext hNulla hPot
  exact ((hIff iud ext).mp hPot).2.2.2 hNulla

/--
@provenance st_id="II-II.q67.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "IdemRe", "DifferensRatione", "Lex", "ObiectumMorale"]
@english_summary "Deductively proves via bridge_ip_0642_auctoritas_publica_bonum_commune, DistinctioReEtRatione, and ActionCorridor.malum_ex_obiecto_non_excusatur_fine that public and private judicial roles are idemRe in the human subject yet differensRatione: pronouncing sentence secundum allegata et probata is estActusBonusSimpliciter, whereas sentencing from private knowledge against public proofs is estActusMalusSimpliciter (4 OBJ, 1 SC, 4 RES)."
-/
theorem thm_II_II_q67_a2 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.lexSententiaeIudicialis.estOrdinatioRationis ∧
    M.distPersonaIudicis.idemRe .personaPublicaSecundumAllegataEtProbata .personaPrivataSecundumScientiamPropriam ∧
    M.distPersonaIudicis.differensRatione .personaPublicaSecundumAllegataEtProbata .personaPrivataSecundumScientiamPropriam ∧
    M.ususScientiaePrivataeAdDiscussiones .personaPublicaSecundumAllegataEtProbata = true ∧
    (∀ iud g, M.estPersonaRationalis iud → M.gradusIudicisSubiecti iud = some g →
      estActusBonusSimpliciter (M.actusSententiaeIudicis .personaPublicaSecundumAllegataEtProbata iud) ∧
      estActusMalusSimpliciter (M.actusSententiaeIudicis .personaPrivataSecundumScientiamPropriam iud) ∧
      ¬ estActusBonusSimpliciter (M.actusSententiaeIudicis .personaPrivataSecundumScientiamPropriam iud)) ∧
    M.numObjections .q67_a2 = 4 ∧
    M.numResponsiones .q67_a2 = 4 ∧
    M.disputatioEdge .q67_a2 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q67_a2 4 4 = some .refutedPremise ∧
    M.disputatioEdge .q67_a2 5 5 = none := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨hNObj, _, hNRes, _, hEdge, _⟩, _, _, _, ⟨hQ67A1, hQ67A2, _⟩⟩
  rcases hQ67A2 with ⟨hIdem, hDiff, _, hDiscT, _, hActIud⟩
  have hBridge := bridge_ip_0642_auctoritas_publica_bonum_commune M.ip M.lexSententiaeIudicialis
    hIP2 (fun _ => hQ67A1.1)
  refine ⟨hBridge.2.2, hIdem, hDiff, hDiscT, ?_,
    hNObj .q67_a2, hNRes .q67_a2, hEdge .q67_a2 1 1, hEdge .q67_a2 4 4, hEdge .q67_a2 5 5⟩
  intro iud g hRat hGrad
  rcases hActIud iud g hRat hGrad with ⟨_, _, _, hPubBon, _, hPrivH, _, hPrivMal⟩
  have hPrivCor := malum_ex_obiecto_non_excusatur_fine
    (M.actusSententiaeIudicis .personaPrivataSecundumScientiamPropriam iud) hPrivH hPrivMal
  exact ⟨hPubBon, hPrivCor.1, hPrivCor.2⟩

/--
@provenance st_id="II-II.q67.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Persona", "Lex"]
@english_summary "Deductively proves via bridge_ip_0642_auctoritas_publica_bonum_commune and ternary party alterity that criminal condemnation requires a distinct rational accuser (preventing both unaccused condemnation and collapse of judge and accuser into one person)."
-/
theorem thm_II_II_q67_a3 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.lexSententiaeIudicialis.adBonumCommune ∧
    (∃ iud acc reus, M.condemnatioCriminalisValida iud (some acc) reus ∧ acc ≠ iud ∧ acc ≠ reus) ∧
    (∀ iud reus, ¬ M.condemnatioCriminalisValida iud none reus) ∧
    (∀ iud reus, ¬ M.condemnatioCriminalisValida iud (some iud) reus) ∧
    M.numObjections .q67_a3 = 3 ∧
    M.disputatioEdge .q67_a3 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q67_a3 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q67_a3 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q67_a3 2 3 = none := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨hNObj, _, _, _, hEdge, _⟩, _, _, _, ⟨hQ67A1, _, hQ67A3, _⟩⟩
  rcases hQ67A3 with ⟨⟨iud, acc, reus, hVal⟩, hIff⟩
  have hBridge := bridge_ip_0642_auctoritas_publica_bonum_commune M.ip M.lexSententiaeIudicialis
    hIP2 (fun _ => hQ67A1.1)
  rcases ((hIff iud (some acc) reus).mp hVal).2 with ⟨acc', hEq, _, hNeI, hNeR⟩
  injection hEq with hAccEq
  rw [← hAccEq] at hNeI hNeR
  refine ⟨hBridge.1, ⟨iud, acc, reus, hVal, hNeI, hNeR⟩, ?_, ?_,
    hNObj .q67_a3, hEdge .q67_a3 1 1, hEdge .q67_a3 2 2, hEdge .q67_a3 3 3, hEdge .q67_a3 2 3⟩
  · intro i r hNone
    rcases ((hIff i none r).mp hNone).2 with ⟨_, hBad, _⟩
    cases hBad
  · intro i r hSelf
    rcases ((hIff i (some i) r).mp hSelf).2 with ⟨a', hSome, _, hNeSelf, _⟩
    injection hSome with hAEq
    exact hNeSelf hAEq.symm

/--
@provenance st_id="II-II.q67.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ius", "BonumCommune", "Lex", "Persona"]
@english_summary "Deductively proves via bridge_ip_0642_auctoritas_publica_bonum_commune that inferior delegated judges can never remit legally due punishment, while the supreme prince holding full care of the common good may lawfully remit punishment iff the injured party consents and no public harm ensues."
-/
theorem thm_II_II_q67_a4 {U : Type} (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.lexSententiaeIudicialis.aCuraCommunitatis ∧
    (∀ cond, ¬ M.potestLiciteRelaxarePoenam .iudexInferiorDelegatus cond) ∧
    M.potestLiciteRelaxarePoenam .iudexSupremusPrinceps (fun _ => true) ∧
    ¬ M.potestLiciteRelaxarePoenam .iudexSupremusPrinceps
        (fun c => match c with | .consensusPartisLaesae => false | .nullumDamnumBoniCommunis => true) ∧
    M.numObjections .q67_a4 = 3 ∧
    M.disputatioEdge .q67_a4 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q67_a4 2 2 = some .refutedPremise ∧
    M.disputatioEdge .q67_a4 3 3 = some .refutedPremise ∧
    M.disputatioEdge .q67_a4 3 1 = none := by
  rcases hB with ⟨⟨_, hIP2, _⟩, ⟨hNObj, _, _, _, hEdge, _⟩, _, _, _, ⟨hQ67A1, _, _, hQ67A4⟩⟩
  have hBridge := bridge_ip_0642_auctoritas_publica_bonum_commune M.ip M.lexSententiaeIudicialis
    hIP2 (fun _ => hQ67A1.1)
  refine ⟨hBridge.2.1, ?_, (hQ67A4 .iudexSupremusPrinceps (fun _ => true)).mpr ⟨rfl, rfl, rfl⟩, ?_,
    hNObj .q67_a4, hEdge .q67_a4 1 1, hEdge .q67_a4 2 2, hEdge .q67_a4 3 3, hEdge .q67_a4 3 1⟩
  · intro cond hInf
    have hEq := ((hQ67A4 .iudexInferiorDelegatus cond).mp hInf).1
    cases hEq
  · intro hNoCons
    have hC := ((hQ67A4 .iudexSupremusPrinceps _).mp hNoCons).2.1
    cases hC

/-! ### Non-Bijective Disputatio Landmark Theorem (`II-II.q64.a7`) -/

/--
@provenance st_id="II-II.q64.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "PerSe", "PerAccidens"]
@english_summary "Explicit non-bijective Disputatio landmark theorem for II-II.q64.a7 certifying 5 OBJ, 1 SC, 4 RES (numResponsiones < numObjections), DirectRespondeo answering OBJ_2 inside the respondeo body (with disputatioEdge 2 2 = none), and exact index-shifted resolution links RES_1->OBJ_1, RES_2->OBJ_3, RES_3->OBJ_4, RES_4->OBJ_5."
-/
theorem disputatio_II_II_q64_a7_non_bijective {U : Type}
    (M : II_II_Q64_Q67_DeIustitiaState U) (hB : RespondeoBody M) :
    M.q64a7Articulus = id_II_II_q64_a7 ∧
    M.numObjections .q64_a7 = 5 ∧
    M.numSedContra .q64_a7 = 1 ∧
    M.numResponsiones .q64_a7 = 4 ∧
    M.numResponsiones .q64_a7 < M.numObjections .q64_a7 ∧
    M.directRespondeo .q64_a7 2 = true ∧
    (M.q64a7Ledger .obj2).1 = none ∧
    (M.q64a7Ledger .obj2).2 = .directInRespondeo ∧
    M.disputatioEdge .q64_a7 1 1 = some .refutedPremise ∧
    M.disputatioEdge .q64_a7 2 3 = some .refutedPremise ∧
    M.disputatioEdge .q64_a7 3 4 = some .refutedPremise ∧
    M.disputatioEdge .q64_a7 4 5 = some .refutedPremise ∧
    M.disputatioEdge .q64_a7 2 2 = none := by
  rcases hB.2.1 with ⟨hNObj, hNSC, hNRes, hDir, hEdge, hArt, hLed⟩
  have hO := hNObj .q64_a7
  have hR := hNRes .q64_a7
  have hL2 := hLed .obj2
  refine ⟨hArt, hO, hNSC .q64_a7, hR, ?_, hDir .q64_a7 2, ?_, ?_,
    hEdge .q64_a7 1 1, hEdge .q64_a7 2 3, hEdge .q64_a7 3 4, hEdge .q64_a7 4 5, hEdge .q64_a7 2 2⟩
  · rw [hR, hO]; decide
  · rw [hL2]; rfl
  · rw [hL2]; rfl

end FormalSumma.Adjudicated.II_II_Q64_Q67_DeIustitia
