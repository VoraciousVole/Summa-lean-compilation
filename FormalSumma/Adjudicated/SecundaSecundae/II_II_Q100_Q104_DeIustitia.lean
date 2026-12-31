import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q100_Q104_DeIustitia

/-!
@provenance st_id="II-II.q100.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Simonia", "Pietas", "Observantia", "Honor", "Dulia", "Latria", "Obedientia", "Imperium", "Ius", "Lex", "Gratia", "Natura", "Intentio", "BonumCommune", "Persona", "Virtus", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "IdemRe", "DifferensRatione"]
@english_summary "Adjudicated formalization for ST II-II qq. 100-104 (De Iustitia: simony, piety, observance, honor/dulia, and obedience — 23 articles), integrating explicit ImplicitPremises (IP-1001..IP-1005) without PhysicalCosmology dependence and capturing all 23 Disputatio resolution graphs including both non-bijective articles (II-II.q101.a2 and II-II.q104.a5)."
-/
namespace FormalSumma.Adjudicated.II_II_Q100_Q104_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q100_Q104_DeIustitia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to one or more objections. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Threefold mode of simoniacal remuneration (`II-II.q100.a5`). -/
inductive ModusRemunerationisSimoniae where
  | munusAManu
  | munusALingua
  | munusAbObsequio
  deriving DecidableEq, Repr

/-- Twofold mode in which a temporal thing is annexed to a spiritual thing (`II-II.q100.a4`). -/
inductive ModusAnnexationisSpirituali where
  | dependensASpirituali
  | ordinatumAdSpirituale
  deriving DecidableEq, Repr

/-- Threefold hierarchy of human goods sacrificed for God (`II-II.q104.a3`). -/
inductive GenusBoniRelicti where
  | bonaExteriora
  | bonaCorporis
  | propriaVoluntas
  deriving DecidableEq, Repr

/-- Canonical locus carrier across `ST II-II, qq. 100-104`. -/
inductive LocusIustitiaeEtObedientiae where
  | resSpiritualisEtSacramentum
  | stipendiumSustentationisMinistrorum
  | annexumDependensASpirituali
  | annexumOrdinatumAdSpirituale
  | pietasErgaParentesInNecessitate
  | pietasInPraeceptoDivinoContrario
  | observantiaErgaDignitates
  | honorCorporalisEtSignificatio
  | duliaServitutis
  | latriaSoliDeoDebita
  | praeceptumSuperiorisHumani
  | actusInternusVoluntatisEtNaturaCorporis
  | lexSaecularisAdBonumCommune
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q100_a1 : ArticulusId := ⟨"II-II.q100.a1"⟩
def id_II_II_q100_a2 : ArticulusId := ⟨"II-II.q100.a2"⟩
def id_II_II_q100_a3 : ArticulusId := ⟨"II-II.q100.a3"⟩
def id_II_II_q100_a4 : ArticulusId := ⟨"II-II.q100.a4"⟩
def id_II_II_q100_a5 : ArticulusId := ⟨"II-II.q100.a5"⟩
def id_II_II_q100_a6 : ArticulusId := ⟨"II-II.q100.a6"⟩

def id_II_II_q101_a1 : ArticulusId := ⟨"II-II.q101.a1"⟩
def id_II_II_q101_a2 : ArticulusId := ⟨"II-II.q101.a2"⟩
def id_II_II_q101_a3 : ArticulusId := ⟨"II-II.q101.a3"⟩
def id_II_II_q101_a4 : ArticulusId := ⟨"II-II.q101.a4"⟩

def id_II_II_q102_a1 : ArticulusId := ⟨"II-II.q102.a1"⟩
def id_II_II_q102_a2 : ArticulusId := ⟨"II-II.q102.a2"⟩
def id_II_II_q102_a3 : ArticulusId := ⟨"II-II.q102.a3"⟩

def id_II_II_q103_a1 : ArticulusId := ⟨"II-II.q103.a1"⟩
def id_II_II_q103_a2 : ArticulusId := ⟨"II-II.q103.a2"⟩
def id_II_II_q103_a3 : ArticulusId := ⟨"II-II.q103.a3"⟩
def id_II_II_q103_a4 : ArticulusId := ⟨"II-II.q103.a4"⟩

def id_II_II_q104_a1 : ArticulusId := ⟨"II-II.q104.a1"⟩
def id_II_II_q104_a2 : ArticulusId := ⟨"II-II.q104.a2"⟩
def id_II_II_q104_a3 : ArticulusId := ⟨"II-II.q104.a3"⟩
def id_II_II_q104_a4 : ArticulusId := ⟨"II-II.q104.a4"⟩
def id_II_II_q104_a5 : ArticulusId := ⟨"II-II.q104.a5"⟩
def id_II_II_q104_a6 : ArticulusId := ⟨"II-II.q104.a6"⟩

def ratio_ProSustentationeExStatuto    : Ratio := ⟨"secundum quid pro sustentatione ministrorum ex statuto"⟩
def ratio_NonUtAnnexumSpirituali       : Ratio := ⟨"secundum quid inquantum praecedit nec ut annexum spirituali"⟩
def ratio_AccidentaliterExNecessitate  : Ratio := ⟨"secundum quid accidentaliter ex necessitate parentum"⟩
def ratio_ImpediensCultumDei           : Ratio := ⟨"secundum quid quando cultus parentum impedit cultum Dei"⟩
def ratio_InGubernationePublica        : Ratio := ⟨"secundum quid in ordine gubernationis publicae"⟩
def ratio_CoramHominibusPerSigna       : Ratio := ⟨"secundum quid coram hominibus per signa corporalia"⟩
def ratio_IntraSphaeramPraelationis    : Ratio := ⟨"secundum quid intra sphaeram praelationis in exterioribus"⟩

/-! ### Canonical Domain State (`II_II_Q100_Q104_DeIustitiaState`) -/

/--
@provenance st_id="II-II.q100.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Simonia", "Pietas", "Observantia", "Honor", "Dulia", "Latria", "Obedientia", "Imperium", "Lex", "Ius"]
@english_summary "Open, universe-free canonical record state for ST II-II qq. 100-104 unifying explicit ImplicitPremises (IP-1001..IP-1005), Kernel contracts, doctrinal propositions for all 23 articles, and the many-to-many Disputatio resolution topology (with non-bijective II-II.q101.a2 and II-II.q104.a5). Individual Prop fields can be flipped for counterfeit-satisfiable mutant verification."
-/
structure II_II_Q100_Q104_DeIustitiaState where
  -- Explicit unstated bridge premises (`IP-1001..IP-1005`; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q100_Q104_DeIustitia.ImplicitPremisesII_II_Q100_Q104_DeIustitia

  -- Kernel structural interfaces
  causalitasDeiSacramentalis         : ModusCausalitatisSacramentalis
  causalitasMinistrorumSacramentalis : ModusCausalitatisSacramentalis
  ordoMinistrorumEpiscopus           : OrdoSacramentalis
  causalitasSimoniaeInAnnexis        : CausalitasModus
  causalitasSubventionisPietatis     : CausalitasModus
  qualVenditioSustentationis         : QualifiedPred LocusIustitiaeEtObedientiae Ratio
  qualAnnexumVendibile               : QualifiedPred LocusIustitiaeEtObedientiae Ratio
  qualSubventioPietatis              : QualifiedPred LocusIustitiaeEtObedientiae Ratio
  qualOmissioPietatis                : QualifiedPred LocusIustitiaeEtObedientiae Ratio
  qualComparatioObservantiaePietatis : QualifiedPred LocusIustitiaeEtObedientiae Ratio
  qualHonorCorporalis                : QualifiedPred LocusIustitiaeEtObedientiae Ratio
  qualObedientiaPraelatis            : QualifiedPred LocusIustitiaeEtObedientiae Ratio
  distDuliaEtLatria                  : DistinctioReEtRatione LocusIustitiaeEtObedientiae
  gradusDeiSupremus                  : GradusEntis
  genusActusObedientiae              : GenusActus
  ordoModalisObedientiae             : OrdoModalis
  lexPotestatisSaecularis            : Lex LocusIustitiaeEtObedientiae
  speciesIurisObedientiae            : SpeciesIuris

  -- Quaestio 100 (De Simonia, aa. 1-6)
  -- a1: Essence of simony
  simoniaEstStudiosaVoluntasEmendiVelVendendiSpirituale : Prop
  resSpiritualisEstMateriaIndebitaVenditionis           : Prop
  praelatusEstDispensatorNonDominusSpiritualium         : Prop
  simoniaEstLicitusContractusSecundumSe                : Prop
  -- a2: Money for sacraments vs. sustenance
  acciperePecuniamProGratiaSacramentaliEstSimonia       : Prop
  stipendiumSustentationisMinistrorumLicitum            : Prop
  consuetudoPraevaletLegiDivinaeInSacramentis           : Prop
  -- a3: Spiritual actions
  vendereActusSpiritualesEstSimonia                     : Prop
  exigereDebitaStatutaPostGratuiteCollataLicitum        : Prop
  detinereSpiritualiaAdExtorquendumPecuniamLicitum      : Prop
  -- a4: Things annexed to spiritual things
  annexumDependensASpiritualiNulloModoVendibile         : Prop
  annexumOrdinatumAdSpiritualeVendibileNonUtAnnexum     : Prop
  iusPatronatusVendibileUtAnnexumSpirituali             : Prop
  -- a5: Munus a manu, a lingua, ab obsequio
  muneraSimoniacaTria                                   : ModusRemunerationisSimoniae → Prop
  munusALinguaEtAbObsequioFaciuntSimoniacum             : Prop
  solumMunusAManuFacitSimoniacum                        : Prop
  -- a6: Punishment of simony
  simoniacusNonPotestRetinereAcquisita                  : Prop
  poenaPrivationisEtDegradationisConveniens             : Prop
  simoniacusRetinetBeneficiumLicitum                    : Prop

  -- Quaestio 101 (De Pietate, aa. 1-4)
  -- a1: Scope of piety (parents, country, kindred, fellow-citizens)
  pietasExtenditurAdParentesEtPatriamPostDeum           : Prop
  pietasIncluditConsanguineosEtConcives                 : Prop
  pietasSoliDeoVelUniversaliHumanitatiExclusiva         : Prop
  -- a2: Support of parents (per se reverence/service; per accidens support in need)
  pietasExhibetReverentiamEtCultumPerSe                 : Prop
  pietasExhibetSubventionemInNecessitatePerAccidens     : Prop
  pietasNumquamObligatAdSubventionemParentum            : Prop
  -- a3: Piety as a special virtue
  pietasEstVirtusSpecialisDistincta                     : Prop
  pietasRespicitPrincipiumConnaturalisEssendi           : Prop
  pietasNonEstVirtusSpecialis                           : Prop
  -- a4: Piety vs. religion
  nullaVirtusAlteriusVirtutisContraria                  : Prop
  religioPraeponderatSiPietasImpeditCultumDei           : Prop
  pietasNonOmittendaNisiContraDeum                      : Prop
  pietasEtReligioSemperIncompatibiles                    : Prop

  -- Quaestio 102 (De Observantia, aa. 1-3)
  -- a1: Observance as a special virtue
  observantiaEstVirtusSpecialisDistincta                : Prop
  personaeInDignitateSuntPrincipiaGubernationis          : Prop
  observantiaIdemSpecieCumPietate                       : Prop
  -- a2: Honor and worship/service paid to dignitaries
  observantiaExhibetHonoremPropterExcellentiam          : Prop
  observantiaExhibetCultumPropterGubernationem          : Prop
  observantiaExcluditObedientiamEtServitium             : Prop
  -- a3: Piety vs. observance
  pietasEstMaiorVirtusQuamObservantiaSimpliciter        : Prop
  servitiumProBonoCommuniPertinetAdPietatem             : Prop
  observantiaEstMaiorPietateSimpliciter                 : Prop

  -- Quaestio 103 (De Dulia, aa. 1-4)
  -- a1: Honor as bodily/external sign before men
  honorEstTestificatioExcellentiae                      : Prop
  honorCoramHominibusConsistitInSignisCorporalibus      : Prop
  honorCoramDeoSufficitMotusCordis                      : Prop
  honorNumquamSignificaturCorporaliter                  : Prop
  -- a2: Honor due to superiors / excellence
  honorDebeturPropterAliquamExcellentiam                : Prop
  honoratusNonSemperMaiorOmniModoHonorante              : Prop
  honorDebeturInferioribusSineUllaExcellentia           : Prop
  -- a3: Dulia distinct from latria, species of observance
  duliaEstVirtusSpecialisDistinctaALatria               : Prop
  duliaEstSpeciesObservantiae                           : Prop
  duliaEtLatriaHabentEandemRationemDominii              : Prop
  -- a4: Species of dulia (strict vs. wide sense)
  duliaStrictaEstSpeciesUnicaSubObservantia             : Prop
  duliaLateSumptaHabetPluresSpecies                     : Prop
  duliaStrictaDividiturInPluresSpeciesVirtutum          : Prop

  -- Quaestio 104 (De Obedientia, aa. 1-6)
  -- a1: Duty of human obedience
  inferioresTenenturObedireSuperioribusExOrdineIuris    : Prop
  obedireEstMoveriPerImperiumSuperioris                 : Prop
  homoNulliHominiTeneturObedire                         : Prop
  -- a2: Obedience as a special virtue
  obedientiaEstVirtusSpecialis                          : Prop
  obiectumPropriumObedientiaeEstPraeceptum              : Prop
  obedientiaNonHabetPropriumObiectumVirtutis            : Prop
  -- a3: Obedience greatest among moral virtues
  obedientiaEstMaximaInterVirtutesMorales                : Prop
  virtutesTheologicaeSuntMaioresObedientia              : Prop
  ordoBonorumRelictorumInObedientia                     : GenusBoniRelicti → Prop
  obedientiaEstMaiorVirtutibusTheologicis               : Prop
  -- a4: Obeying God in all things
  deoEstObediendumInOmnibus                             : Prop
  deusEstPrimusMotorOmniumVoluntatum                    : Prop
  necessitasIustitiaeObediendiDeo                       : Prop
  voluntasHumanaEximiturAbImperioDivino                 : Prop
  -- a5: Boundedness of obeying human superiors
  subditiNonTenenturObedirePraelatisInOmnibus           : Prop
  praeceptumDeiSemperPraevaletPraeceptoHumano           : Prop
  actusInternusVoluntatisEtNaturaCorporisExempti        : Prop
  subditiTenenturObedireInExterioribusIntraSphaeram     : Prop
  subditiTenenturObedirePraelatisInOmnibusSineLimite    : Prop
  -- a6: Obedience of Christians to secular powers
  fidesChristiNonTollitOrdinemIustitiae                 : Prop
  fidelesTenenturObedirePotestatibusSaecularibus        : Prop
  fidesExcusatFidelesAbObedientiaSaeculari              : Prop

  -- Many-to-many Disputatio resolution topology (23 articles; 2 non-bijective)
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Restrictive Per-Article Disputatio Soundness Predicates (All 23 Articles) -/

/-- Disputatio predicate for `II-II.q100.a1` (7 OBJ, 1 SC, 7 RES; bijective). -/
def disputatio_q100_a1 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q100_a1 ∧
  M.numObiectiones id_II_II_q100_a1 = 7 ∧
  M.numSedContra id_II_II_q100_a1 = 1 ∧
  M.numResponsiones id_II_II_q100_a1 = 7 ∧
  M.resolvit id_II_II_q100_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q100_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q100_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q100_a1 4 4 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q100_a1 5 5 .refutedPremise ∧
  M.resolvit id_II_II_q100_a1 6 6 .refutedPremise ∧
  M.resolvit id_II_II_q100_a1 7 7 .refutedPremise

/-- Disputatio predicate for `II-II.q100.a2` (6 OBJ, 1 SC, 6 RES; bijective). -/
def disputatio_q100_a2 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q100_a2 ∧
  M.numObiectiones id_II_II_q100_a2 = 6 ∧
  M.numSedContra id_II_II_q100_a2 = 1 ∧
  M.numResponsiones id_II_II_q100_a2 = 6 ∧
  M.resolvit id_II_II_q100_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q100_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q100_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q100_a2 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q100_a2 5 5 .refutedPremise ∧
  M.resolvit id_II_II_q100_a2 6 6 .refutedPremise

/-- Disputatio predicate for `II-II.q100.a3` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q100_a3 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q100_a3 ∧
  M.numObiectiones id_II_II_q100_a3 = 4 ∧
  M.numSedContra id_II_II_q100_a3 = 1 ∧
  M.numResponsiones id_II_II_q100_a3 = 4 ∧
  M.resolvit id_II_II_q100_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q100_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q100_a3 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q100_a3 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q100.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q100_a4 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q100_a4 ∧
  M.numObiectiones id_II_II_q100_a4 = 3 ∧
  M.numSedContra id_II_II_q100_a4 = 1 ∧
  M.numResponsiones id_II_II_q100_a4 = 3 ∧
  M.resolvit id_II_II_q100_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q100_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q100_a4 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q100.a5` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q100_a5 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q100_a5 ∧
  M.numObiectiones id_II_II_q100_a5 = 4 ∧
  M.numSedContra id_II_II_q100_a5 = 1 ∧
  M.numResponsiones id_II_II_q100_a5 = 4 ∧
  M.resolvit id_II_II_q100_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q100_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q100_a5 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q100_a5 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q100.a6` (7 OBJ, 1 SC, 7 RES; bijective). -/
def disputatio_q100_a6 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q100_a6 ∧
  M.numObiectiones id_II_II_q100_a6 = 7 ∧
  M.numSedContra id_II_II_q100_a6 = 1 ∧
  M.numResponsiones id_II_II_q100_a6 = 7 ∧
  M.resolvit id_II_II_q100_a6 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q100_a6 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q100_a6 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q100_a6 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q100_a6 5 5 .refutedPremise ∧
  M.resolvit id_II_II_q100_a6 6 6 .refutedPremise ∧
  M.resolvit id_II_II_q100_a6 7 7 .refutedPremise

/-- Disputatio predicate for `II-II.q101.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q101_a1 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q101_a1 ∧
  M.numObiectiones id_II_II_q101_a1 = 3 ∧
  M.numSedContra id_II_II_q101_a1 = 1 ∧
  M.numResponsiones id_II_II_q101_a1 = 3 ∧
  M.resolvit id_II_II_q101_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q101_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q101_a1 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q101.a2` (3 OBJ, 1 SC, 3 RES; `RES_3 -> OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q101_a2 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q101_a2 ∧
  M.numObiectiones id_II_II_q101_a2 = 3 ∧
  M.numSedContra id_II_II_q101_a2 = 1 ∧
  M.numResponsiones id_II_II_q101_a2 = 3 ∧
  M.resolvit id_II_II_q101_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q101_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q101_a2 3 1 .refutedPremise ∧
  M.resolvit id_II_II_q101_a2 3 2 .refutedPremise ∧
  M.resolvit id_II_II_q101_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q101.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q101_a3 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q101_a3 ∧
  M.numObiectiones id_II_II_q101_a3 = 3 ∧
  M.numSedContra id_II_II_q101_a3 = 1 ∧
  M.numResponsiones id_II_II_q101_a3 = 3 ∧
  M.resolvit id_II_II_q101_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q101_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q101_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q101.a4` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q101_a4 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q101_a4 ∧
  M.numObiectiones id_II_II_q101_a4 = 4 ∧
  M.numSedContra id_II_II_q101_a4 = 1 ∧
  M.numResponsiones id_II_II_q101_a4 = 4 ∧
  M.resolvit id_II_II_q101_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q101_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q101_a4 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q101_a4 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q102.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q102_a1 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q102_a1 ∧
  M.numObiectiones id_II_II_q102_a1 = 3 ∧
  M.numSedContra id_II_II_q102_a1 = 1 ∧
  M.numResponsiones id_II_II_q102_a1 = 3 ∧
  M.resolvit id_II_II_q102_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q102_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q102_a1 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q102.a2` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q102_a2 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q102_a2 ∧
  M.numObiectiones id_II_II_q102_a2 = 3 ∧
  M.numSedContra id_II_II_q102_a2 = 1 ∧
  M.numResponsiones id_II_II_q102_a2 = 3 ∧
  M.resolvit id_II_II_q102_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q102_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q102_a2 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q102.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q102_a3 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q102_a3 ∧
  M.numObiectiones id_II_II_q102_a3 = 3 ∧
  M.numSedContra id_II_II_q102_a3 = 1 ∧
  M.numResponsiones id_II_II_q102_a3 = 3 ∧
  M.resolvit id_II_II_q102_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q102_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q102_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q103.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q103_a1 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q103_a1 ∧
  M.numObiectiones id_II_II_q103_a1 = 3 ∧
  M.numSedContra id_II_II_q103_a1 = 1 ∧
  M.numResponsiones id_II_II_q103_a1 = 3 ∧
  M.resolvit id_II_II_q103_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q103_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q103_a1 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q103.a2` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q103_a2 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q103_a2 ∧
  M.numObiectiones id_II_II_q103_a2 = 4 ∧
  M.numSedContra id_II_II_q103_a2 = 1 ∧
  M.numResponsiones id_II_II_q103_a2 = 4 ∧
  M.resolvit id_II_II_q103_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q103_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q103_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q103_a2 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q103.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q103_a3 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q103_a3 ∧
  M.numObiectiones id_II_II_q103_a3 = 3 ∧
  M.numSedContra id_II_II_q103_a3 = 1 ∧
  M.numResponsiones id_II_II_q103_a3 = 3 ∧
  M.resolvit id_II_II_q103_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q103_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q103_a3 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q103.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q103_a4 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q103_a4 ∧
  M.numObiectiones id_II_II_q103_a4 = 3 ∧
  M.numSedContra id_II_II_q103_a4 = 1 ∧
  M.numResponsiones id_II_II_q103_a4 = 3 ∧
  M.resolvit id_II_II_q103_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q103_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q103_a4 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q104.a1` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q104_a1 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q104_a1 ∧
  M.numObiectiones id_II_II_q104_a1 = 3 ∧
  M.numSedContra id_II_II_q104_a1 = 1 ∧
  M.numResponsiones id_II_II_q104_a1 = 3 ∧
  M.resolvit id_II_II_q104_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q104_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q104_a1 3 3 .distinguishedSecundumQuid

/-- Disputatio predicate for `II-II.q104.a2` (4 OBJ, 1 SC, 4 RES; bijective). -/
def disputatio_q104_a2 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q104_a2 ∧
  M.numObiectiones id_II_II_q104_a2 = 4 ∧
  M.numSedContra id_II_II_q104_a2 = 1 ∧
  M.numResponsiones id_II_II_q104_a2 = 4 ∧
  M.resolvit id_II_II_q104_a2 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q104_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q104_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q104_a2 4 4 .refutedPremise

/-- Disputatio predicate for `II-II.q104.a3` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q104_a3 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q104_a3 ∧
  M.numObiectiones id_II_II_q104_a3 = 3 ∧
  M.numSedContra id_II_II_q104_a3 = 1 ∧
  M.numResponsiones id_II_II_q104_a3 = 3 ∧
  M.resolvit id_II_II_q104_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q104_a3 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q104_a3 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q104.a4` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q104_a4 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q104_a4 ∧
  M.numObiectiones id_II_II_q104_a4 = 3 ∧
  M.numSedContra id_II_II_q104_a4 = 1 ∧
  M.numResponsiones id_II_II_q104_a4 = 3 ∧
  M.resolvit id_II_II_q104_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q104_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q104_a4 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q104.a5` (3 OBJ, 1 SC, 3 RES; `RES_2 -> OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q104_a5 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q104_a5 ∧
  M.numObiectiones id_II_II_q104_a5 = 3 ∧
  M.numSedContra id_II_II_q104_a5 = 1 ∧
  M.numResponsiones id_II_II_q104_a5 = 3 ∧
  M.resolvit id_II_II_q104_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q104_a5 2 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q104_a5 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q104_a5 2 3 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q104_a5 3 3 .refutedPremise

/-- Disputatio predicate for `II-II.q104.a6` (3 OBJ, 1 SC, 3 RES; bijective). -/
def disputatio_q104_a6 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  ¬ M.estArticulusNonBijectivus id_II_II_q104_a6 ∧
  M.numObiectiones id_II_II_q104_a6 = 3 ∧
  M.numSedContra id_II_II_q104_a6 = 1 ∧
  M.numResponsiones id_II_II_q104_a6 = 3 ∧
  M.resolvit id_II_II_q104_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q104_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q104_a6 3 3 .distinguishedSecundumQuid

/-! ### Restrictive Adjudicated Cluster Body (`RespondeoBody`) -/

/-- Explicit `IP-1001`..`IP-1005` conjunction for `II_II_Q100_Q104_DeIustitia`. -/
def body_implicit_premises (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  M.ip.ip_1001_incommensurabilitas_spiritualis_et_simonia ∧
  M.ip.ip_1002_ordo_principiorum_pietatis_et_virtutum ∧
  M.ip.ip_1003_significatio_honoris_et_distinctio_duliae ∧
  M.ip.ip_1004_hierarchia_imperii_et_praecellentia_obedientiae ∧
  M.ip.ip_1005_limites_praelationis_et_gratia_perficit_naturam

/-- Core doctrinal conjunction for `ST II-II, q. 100` (aa. 1-6: De Simonia). -/
def body_q100 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  -- q100.a1
  (M.simoniaEstStudiosaVoluntasEmendiVelVendendiSpirituale ∧
   M.resSpiritualisEstMateriaIndebitaVenditionis ∧
   M.praelatusEstDispensatorNonDominusSpiritualium ∧
   ¬ M.simoniaEstLicitusContractusSecundumSe) ∧
  -- q100.a2
  (M.acciperePecuniamProGratiaSacramentaliEstSimonia ∧
   M.stipendiumSustentationisMinistrorumLicitum ∧
   ¬ M.consuetudoPraevaletLegiDivinaeInSacramentis ∧
   M.causalitasDeiSacramentalis = .causaPrincipalis ∧
   M.causalitasMinistrorumSacramentalis = .causaInstrumentalis ∧
   ¬ M.qualVenditioSustentationis.simpliciter .resSpiritualisEtSacramentum ∧
   M.qualVenditioSustentationis.secundumQuid ratio_ProSustentationeExStatuto .stipendiumSustentationisMinistrorum) ∧
  -- q100.a3
  (M.vendereActusSpiritualesEstSimonia ∧
   M.exigereDebitaStatutaPostGratuiteCollataLicitum ∧
   ¬ M.detinereSpiritualiaAdExtorquendumPecuniamLicitum) ∧
  -- q100.a4
  (M.annexumDependensASpiritualiNulloModoVendibile ∧
   M.annexumOrdinatumAdSpiritualeVendibileNonUtAnnexum ∧
   ¬ M.iusPatronatusVendibileUtAnnexumSpirituali ∧
   M.causalitasSimoniaeInAnnexis = .perSe ∧
   ¬ M.qualAnnexumVendibile.simpliciter .annexumDependensASpirituali ∧
   M.qualAnnexumVendibile.secundumQuid ratio_NonUtAnnexumSpirituali .annexumOrdinatumAdSpirituale) ∧
  -- q100.a5
  (M.muneraSimoniacaTria .munusAManu ∧
   M.muneraSimoniacaTria .munusALingua ∧
   M.muneraSimoniacaTria .munusAbObsequio ∧
   M.munusALinguaEtAbObsequioFaciuntSimoniacum ∧
   ¬ M.solumMunusAManuFacitSimoniacum) ∧
  -- q100.a6
  (M.simoniacusNonPotestRetinereAcquisita ∧
   M.poenaPrivationisEtDegradationisConveniens ∧
   ¬ M.simoniacusRetinetBeneficiumLicitum ∧
   M.ordoMinistrorumEpiscopus = .episcopus)

/-- Core doctrinal conjunction for `ST II-II, q. 101` (aa. 1-4: De Pietate). -/
def body_q101 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  -- q101.a1
  (M.pietasExtenditurAdParentesEtPatriamPostDeum ∧
   M.pietasIncluditConsanguineosEtConcives ∧
   ¬ M.pietasSoliDeoVelUniversaliHumanitatiExclusiva) ∧
  -- q101.a2
  (M.pietasExhibetReverentiamEtCultumPerSe ∧
   M.pietasExhibetSubventionemInNecessitatePerAccidens ∧
   ¬ M.pietasNumquamObligatAdSubventionemParentum ∧
   M.causalitasSubventionisPietatis = .perAccidens ∧
   ¬ M.qualSubventioPietatis.simpliciter .pietasErgaParentesInNecessitate ∧
   M.qualSubventioPietatis.secundumQuid ratio_AccidentaliterExNecessitate .pietasErgaParentesInNecessitate) ∧
  -- q101.a3
  (M.pietasEstVirtusSpecialisDistincta ∧
   M.pietasRespicitPrincipiumConnaturalisEssendi ∧
   ¬ M.pietasNonEstVirtusSpecialis) ∧
  -- q101.a4
  (M.nullaVirtusAlteriusVirtutisContraria ∧
   M.religioPraeponderatSiPietasImpeditCultumDei ∧
   M.pietasNonOmittendaNisiContraDeum ∧
   ¬ M.pietasEtReligioSemperIncompatibiles ∧
   ¬ M.qualOmissioPietatis.simpliciter .pietasInPraeceptoDivinoContrario ∧
   M.qualOmissioPietatis.secundumQuid ratio_ImpediensCultumDei .pietasInPraeceptoDivinoContrario)

/-- Core doctrinal conjunction for `ST II-II, q. 102` (aa. 1-3: De Observantia). -/
def body_q102 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  -- q102.a1
  (M.observantiaEstVirtusSpecialisDistincta ∧
   M.personaeInDignitateSuntPrincipiaGubernationis ∧
   ¬ M.observantiaIdemSpecieCumPietate) ∧
  -- q102.a2
  (M.observantiaExhibetHonoremPropterExcellentiam ∧
   M.observantiaExhibetCultumPropterGubernationem ∧
   ¬ M.observantiaExcluditObedientiamEtServitium) ∧
  -- q102.a3
  (M.pietasEstMaiorVirtusQuamObservantiaSimpliciter ∧
   M.servitiumProBonoCommuniPertinetAdPietatem ∧
   ¬ M.observantiaEstMaiorPietateSimpliciter ∧
   ¬ M.qualComparatioObservantiaePietatis.simpliciter .observantiaErgaDignitates ∧
   M.qualComparatioObservantiaePietatis.secundumQuid ratio_InGubernationePublica .observantiaErgaDignitates)

/-- Core doctrinal conjunction for `ST II-II, q. 103` (aa. 1-4: De Dulia). -/
def body_q103 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  -- q103.a1
  (M.honorEstTestificatioExcellentiae ∧
   M.honorCoramHominibusConsistitInSignisCorporalibus ∧
   M.honorCoramDeoSufficitMotusCordis ∧
   ¬ M.honorNumquamSignificaturCorporaliter ∧
   ¬ M.qualHonorCorporalis.simpliciter .honorCorporalisEtSignificatio ∧
   M.qualHonorCorporalis.secundumQuid ratio_CoramHominibusPerSigna .honorCorporalisEtSignificatio) ∧
  -- q103.a2
  (M.honorDebeturPropterAliquamExcellentiam ∧
   M.honoratusNonSemperMaiorOmniModoHonorante ∧
   ¬ M.honorDebeturInferioribusSineUllaExcellentia) ∧
  -- q103.a3
  (M.duliaEstVirtusSpecialisDistinctaALatria ∧
   M.duliaEstSpeciesObservantiae ∧
   ¬ M.duliaEtLatriaHabentEandemRationemDominii ∧
   M.distDuliaEtLatria.idemRe .duliaServitutis .duliaServitutis ∧
   M.distDuliaEtLatria.differensRatione .duliaServitutis .latriaSoliDeoDebita ∧
   M.gradusDeiSupremus = .actusPurusDeus) ∧
  -- q103.a4
  (M.duliaStrictaEstSpeciesUnicaSubObservantia ∧
   M.duliaLateSumptaHabetPluresSpecies ∧
   ¬ M.duliaStrictaDividiturInPluresSpeciesVirtutum)

/-- Core doctrinal conjunction for `ST II-II, q. 104` (aa. 1-6: De Obedientia). -/
def body_q104 (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  -- q104.a1
  (M.inferioresTenenturObedireSuperioribusExOrdineIuris ∧
   M.obedireEstMoveriPerImperiumSuperioris ∧
   ¬ M.homoNulliHominiTeneturObedire ∧
   M.genusActusObedientiae = .actusHumanus) ∧
  -- q104.a2
  (M.obedientiaEstVirtusSpecialis ∧
   M.obiectumPropriumObedientiaeEstPraeceptum ∧
   ¬ M.obedientiaNonHabetPropriumObiectumVirtutis) ∧
  -- q104.a3
  (M.obedientiaEstMaximaInterVirtutesMorales ∧
   M.virtutesTheologicaeSuntMaioresObedientia ∧
   M.ordoBonorumRelictorumInObedientia .bonaExteriora ∧
   M.ordoBonorumRelictorumInObedientia .bonaCorporis ∧
   M.ordoBonorumRelictorumInObedientia .propriaVoluntas ∧
   ¬ M.obedientiaEstMaiorVirtutibusTheologicis) ∧
  -- q104.a4
  (M.deoEstObediendumInOmnibus ∧
   M.deusEstPrimusMotorOmniumVoluntatum ∧
   M.necessitasIustitiaeObediendiDeo ∧
   ¬ M.voluntasHumanaEximiturAbImperioDivino ∧
   M.ordoModalisObedientiae.necessariumExSuppositione M.necessitasIustitiaeObediendiDeo) ∧
  -- q104.a5
  (M.subditiNonTenenturObedirePraelatisInOmnibus ∧
   M.praeceptumDeiSemperPraevaletPraeceptoHumano ∧
   M.actusInternusVoluntatisEtNaturaCorporisExempti ∧
   M.subditiTenenturObedireInExterioribusIntraSphaeram ∧
   ¬ M.subditiTenenturObedirePraelatisInOmnibusSineLimite ∧
   ¬ M.qualObedientiaPraelatis.simpliciter .praeceptumSuperiorisHumani ∧
   M.qualObedientiaPraelatis.secundumQuid ratio_IntraSphaeramPraelationis .praeceptumSuperiorisHumani) ∧
  -- q104.a6
  (M.fidesChristiNonTollitOrdinemIustitiae ∧
   M.fidelesTenenturObedirePotestatibusSaecularibus ∧
   ¬ M.fidesExcusatFidelesAbObedientiaSaeculari ∧
   estLexVera M.lexPotestatisSaecularis ∧
   M.lexPotestatisSaecularis.praecipit .lexSaecularisAdBonumCommune ∧
   M.speciesIurisObedientiae = .iusNaturale)

/-- Conjunction of all 23 Disputatio resolution topologies. -/
def body_disputatio (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  disputatio_q100_a1 M ∧ disputatio_q100_a2 M ∧ disputatio_q100_a3 M ∧
  disputatio_q100_a4 M ∧ disputatio_q100_a5 M ∧ disputatio_q100_a6 M ∧
  disputatio_q101_a1 M ∧ disputatio_q101_a2 M ∧ disputatio_q101_a3 M ∧ disputatio_q101_a4 M ∧
  disputatio_q102_a1 M ∧ disputatio_q102_a2 M ∧ disputatio_q102_a3 M ∧
  disputatio_q103_a1 M ∧ disputatio_q103_a2 M ∧ disputatio_q103_a3 M ∧ disputatio_q103_a4 M ∧
  disputatio_q104_a1 M ∧ disputatio_q104_a2 M ∧ disputatio_q104_a3 M ∧
  disputatio_q104_a4 M ∧ disputatio_q104_a5 M ∧ disputatio_q104_a6 M

/--
@provenance st_id="II-II.q100.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simonia", "Pietas", "Observantia", "Dulia", "Obedientia", "Simpliciter", "SecundumQuid"]
@english_summary "Restrictive conjunction encoding all core Aquinas theses across ST II-II qq. 100-104, integrating explicit ImplicitPremises IP-1001..IP-1005 and all 23 Disputatio graphs (including non-bijective II-II.q101.a2 and II-II.q104.a5) so flipping any thesis yields counterfeit-satisfiable mutants."
-/
def RespondeoBody (M : II_II_Q100_Q104_DeIustitiaState) : Prop :=
  body_implicit_premises M ∧
  body_q100 M ∧
  body_q101 M ∧
  body_q102 M ∧
  body_q103 M ∧
  body_q104 M ∧
  body_disputatio M

/-! ### Per-Article Adjudicated Theorems (All 23 Articles) -/

/--
@provenance st_id="II-II.q100.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simonia", "Iustitia", "Gratia", "Intentio", "PerSe"]
@english_summary "Simony is an intentional will to buy or sell something spiritual or connected with a spiritual thing; it is evil ex genere because spiritual goods exceed earthly price, ministers are dispensers rather than owners, and spiritual gifts proceed gratuitously from God (IP-1001)."
-/
theorem thm_II_II_q100_a1 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1001_incommensurabilitas_spiritualis_et_simonia ∧
    M.simoniaEstStudiosaVoluntasEmendiVelVendendiSpirituale ∧
    M.resSpiritualisEstMateriaIndebitaVenditionis ∧
    M.praelatusEstDispensatorNonDominusSpiritualium ∧
    ¬ M.simoniaEstLicitusContractusSecundumSe ∧
    (ModusCausalitatisSacramentalis.causaPrincipalis ≠ ModusCausalitatisSacramentalis.causaInstrumentalis) := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨⟨h1, h2, h3, h4⟩, _⟩, _⟩
  exact ⟨hip1, h1, h2, h3, h4, (M.ip.bridge_ip_1001_sacramenta_et_causalitas hip1).1⟩

/--
@provenance st_id="II-II.q100.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simonia", "Gratia", "Simpliciter", "SecundumQuid", "PerAccidens"]
@english_summary "Receiving money for sacramental grace is simony unexcused by custom, whereas receiving lawful temporal sustenance per Church statutes is not simony because sustenance rewards ministerial labor rather than pricing grace (IP-1001)."
-/
theorem thm_II_II_q100_a2 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1001_incommensurabilitas_spiritualis_et_simonia ∧
    M.acciperePecuniamProGratiaSacramentaliEstSimonia ∧
    M.stipendiumSustentationisMinistrorumLicitum ∧
    ¬ M.consuetudoPraevaletLegiDivinaeInSacramentis ∧
    M.causalitasDeiSacramentalis = .causaPrincipalis ∧
    M.causalitasMinistrorumSacramentalis = .causaInstrumentalis ∧
    ¬ M.qualVenditioSustentationis.simpliciter .resSpiritualisEtSacramentum ∧
    M.qualVenditioSustentationis.secundumQuid ratio_ProSustentationeExStatuto .stipendiumSustentationisMinistrorum := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, ⟨h1, h2, h3, h4, h5, h6, h7⟩, _⟩, _⟩
  exact ⟨hip1, h1, h2, h3, h4, h5, h6, h7⟩

/--
@provenance st_id="II-II.q100.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simonia", "Gratia", "Ius"]
@english_summary "Buying or selling spiritual actions is simony and withholding spiritual ministrations to extort payment is unlawful, though statutory offerings for ministerial support may be received and exacted after free bestowal when authorized (IP-1001)."
-/
theorem thm_II_II_q100_a3 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1001_incommensurabilitas_spiritualis_et_simonia ∧
    M.vendereActusSpiritualesEstSimonia ∧
    M.exigereDebitaStatutaPostGratuiteCollataLicitum ∧
    ¬ M.detinereSpiritualiaAdExtorquendumPecuniamLicitum := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, _, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip1, h1, h2, h3⟩

/--
@provenance st_id="II-II.q100.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simonia", "PerSe", "Simpliciter", "SecundumQuid"]
@english_summary "Things annexed by dependence on spiritual realities cannot be sold at all, whereas things merely ordered to spiritual uses (such as patronage or sacred vessels) may be sold apart from their spiritual annexation (IP-1001)."
-/
theorem thm_II_II_q100_a4 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1001_incommensurabilitas_spiritualis_et_simonia ∧
    M.annexumDependensASpiritualiNulloModoVendibile ∧
    M.annexumOrdinatumAdSpiritualeVendibileNonUtAnnexum ∧
    ¬ M.iusPatronatusVendibileUtAnnexumSpirituali ∧
    M.causalitasSimoniaeInAnnexis = .perSe ∧
    ¬ M.qualAnnexumVendibile.simpliciter .annexumDependensASpirituali ∧
    M.qualAnnexumVendibile.secundumQuid ratio_NonUtAnnexumSpirituali .annexumOrdinatumAdSpirituale ∧
    (ModusAnnexationisSpirituali.dependensASpirituali ≠ ModusAnnexationisSpirituali.ordinatumAdSpirituale) := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, _, _, ⟨h1, h2, h3, h4, h5, h6⟩, _⟩, _⟩
  refine ⟨hip1, h1, h2, h3, h4, h5, h6, ?_⟩
  decide

/--
@provenance st_id="II-II.q100.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simonia", "Ius", "Intentio"]
@english_summary "Simony is contracted not solely by munus a manu (monetary price), but equally by munus a lingua (oral favor) and munus ab obsequio (rendered service), since both have estimable pecuniary utility (IP-1001)."
-/
theorem thm_II_II_q100_a5 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1001_incommensurabilitas_spiritualis_et_simonia ∧
    M.muneraSimoniacaTria .munusAManu ∧
    M.muneraSimoniacaTria .munusALingua ∧
    M.muneraSimoniacaTria .munusAbObsequio ∧
    M.munusALinguaEtAbObsequioFaciuntSimoniacum ∧
    ¬ M.solumMunusAManuFacitSimoniacum := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, _, _, _, ⟨h1, h2, h3, h4, h5⟩, _⟩, _⟩
  exact ⟨hip1, h1, h2, h3, h4, h5⟩

/--
@provenance st_id="II-II.q100.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simonia", "Ius", "Persona"]
@english_summary "One who acquires spiritual goods by simony cannot lawfully retain what was granted against the Lord's gratuitous command and is fittingly punished by deprivation, deposition, infamy, or excommunication (IP-1001)."
-/
theorem thm_II_II_q100_a6 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1001_incommensurabilitas_spiritualis_et_simonia ∧
    M.simoniacusNonPotestRetinereAcquisita ∧
    M.poenaPrivationisEtDegradationisConveniens ∧
    ¬ M.simoniacusRetinetBeneficiumLicitum ∧
    M.ordoMinistrorumEpiscopus = .episcopus ∧
    (OrdoSacramentalis.presbyter ≠ OrdoSacramentalis.episcopus) := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, _, _, _, _, ⟨h1, h2, h3, h4⟩⟩, _⟩
  exact ⟨hip1, h1, h2, h3, h4, (M.ip.bridge_ip_1001_sacramenta_et_causalitas hip1).2.1⟩

/--
@provenance st_id="II-II.q101.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pietas", "Persona", "Iustitia", "BonumCommune"]
@english_summary "After God (served by religion), piety extends specifically to our parents and fatherland as secondary principles of being and governance, encompassing kindred, fellow-citizens, and friends of country (IP-1002)."
-/
theorem thm_II_II_q101_a1 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1002_ordo_principiorum_pietatis_et_virtutum ∧
    M.pietasExtenditurAdParentesEtPatriamPostDeum ∧
    M.pietasIncluditConsanguineosEtConcives ∧
    ¬ M.pietasSoliDeoVelUniversaliHumanitatiExclusiva := by
  rcases hB with ⟨⟨_, hip2, _⟩, _, ⟨⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip2, h1, h2, h3⟩

/--
@provenance st_id="II-II.q101.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pietas", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q101.a2: piety renders reverence and service to parents per se as principles of being, and per accidens provides bodily care and financial support in illness or poverty (IP-1002)."
-/
theorem thm_II_II_q101_a2 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1002_ordo_principiorum_pietatis_et_virtutum ∧
    M.pietasExhibetReverentiamEtCultumPerSe ∧
    M.pietasExhibetSubventionemInNecessitatePerAccidens ∧
    ¬ M.pietasNumquamObligatAdSubventionemParentum ∧
    M.causalitasSubventionisPietatis = .perAccidens ∧
    ¬ M.qualSubventioPietatis.simpliciter .pietasErgaParentesInNecessitate ∧
    M.qualSubventioPietatis.secundumQuid ratio_AccidentaliterExNecessitate .pietasErgaParentesInNecessitate ∧
    M.estArticulusNonBijectivus id_II_II_q101_a2 := by
  rcases hB with ⟨⟨_, hip2, _⟩, _, ⟨_, ⟨h1, h2, h3, h4, h5, h6⟩, _⟩, _, _, _, ⟨_, _, _, _, _, _, _, ⟨hNB, _⟩, _⟩⟩
  have hDist := M.ip.bridge_ip_1002_pietas_simpliciter_secundum_quid hip2
    M.qualSubventioPietatis .pietasErgaParentesInNecessitate ratio_AccidentaliterExNecessitate h5 h6
  exact ⟨hip2, h1, h2, h3, h4, hDist.1, hDist.2, hNB⟩

/--
@provenance st_id="II-II.q101.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pietas", "Virtus", "Iustitia", "Ratio"]
@english_summary "Piety is a special virtue distinct from other virtues because it regards a distinct formal ratio of debt owed to one's connatural principles of being and governance (IP-1002)."
-/
theorem thm_II_II_q101_a3 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1002_ordo_principiorum_pietatis_et_virtutum ∧
    M.pietasEstVirtusSpecialisDistincta ∧
    M.pietasRespicitPrincipiumConnaturalisEssendi ∧
    ¬ M.pietasNonEstVirtusSpecialis := by
  rcases hB with ⟨⟨_, hip2, _⟩, _, ⟨_, _, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip2, h1, h2, h3⟩

/--
@provenance st_id="II-II.q101.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pietas", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Because no virtue is contrary to another, duties of piety should not be omitted for religion except secundum quid when filial service would withdraw a person from the superior worship owed to God (IP-1002)."
-/
theorem thm_II_II_q101_a4 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1002_ordo_principiorum_pietatis_et_virtutum ∧
    M.nullaVirtusAlteriusVirtutisContraria ∧
    M.religioPraeponderatSiPietasImpeditCultumDei ∧
    M.pietasNonOmittendaNisiContraDeum ∧
    ¬ M.pietasEtReligioSemperIncompatibiles ∧
    ¬ M.qualOmissioPietatis.simpliciter .pietasInPraeceptoDivinoContrario ∧
    M.qualOmissioPietatis.secundumQuid ratio_ImpediensCultumDei .pietasInPraeceptoDivinoContrario := by
  rcases hB with ⟨⟨_, hip2, _⟩, _, ⟨_, _, _, ⟨h1, h2, h3, h4, h5, h6⟩⟩, _⟩
  have hDist := M.ip.bridge_ip_1002_pietas_simpliciter_secundum_quid hip2
    M.qualOmissioPietatis .pietasInPraeceptoDivinoContrario ratio_ImpediensCultumDei h5 h6
  exact ⟨hip2, h1, h2, h3, h4, hDist.1, hDist.2⟩

/--
@provenance st_id="II-II.q102.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Observantia", "Virtus", "Pietas", "Persona"]
@english_summary "Observance is a special virtue distinct from piety and religion, ordered in descending degree to persons in positions of dignity who act as particular principles of governance (IP-1003)."
-/
theorem thm_II_II_q102_a1 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1003_significatio_honoris_et_distinctio_duliae ∧
    M.observantiaEstVirtusSpecialisDistincta ∧
    M.personaeInDignitateSuntPrincipiaGubernationis ∧
    ¬ M.observantiaIdemSpecieCumPietate := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, ⟨⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip3, h1, h2, h3⟩

/--
@provenance st_id="II-II.q102.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Observantia", "Honor", "Iustitia"]
@english_summary "Observance renders honor to dignitaries on account of their excellence of position, and worship/service (obedience and recompense) on account of their exercise of government (IP-1003)."
-/
theorem thm_II_II_q102_a2 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1003_significatio_honoris_et_distinctio_duliae ∧
    M.observantiaExhibetHonoremPropterExcellentiam ∧
    M.observantiaExhibetCultumPropterGubernationem ∧
    ¬ M.observantiaExcluditObedientiamEtServitium := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, ⟨_, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip3, h1, h2, h3⟩

/--
@provenance st_id="II-II.q102.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Observantia", "Pietas", "BonumCommune", "Simpliciter", "SecundumQuid"]
@english_summary "Simpliciter, piety is a greater virtue than observance because birth and upbringing bind us more substantially than external governance, while serving rulers for the common good itself pertains to piety (IP-1003)."
-/
theorem thm_II_II_q102_a3 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1003_significatio_honoris_et_distinctio_duliae ∧
    M.pietasEstMaiorVirtusQuamObservantiaSimpliciter ∧
    M.servitiumProBonoCommuniPertinetAdPietatem ∧
    ¬ M.observantiaEstMaiorPietateSimpliciter ∧
    ¬ M.qualComparatioObservantiaePietatis.simpliciter .observantiaErgaDignitates ∧
    M.qualComparatioObservantiaePietatis.secundumQuid ratio_InGubernationePublica .observantiaErgaDignitates := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, ⟨_, _, ⟨h1, h2, h3, h4, h5⟩⟩, _⟩
  exact ⟨hip3, h1, h2, h3, h4, h5⟩

/--
@provenance st_id="II-II.q103.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honor", "Simpliciter", "SecundumQuid"]
@english_summary "Honor denotes witnessing to excellence: before God an interior movement of heart suffices, whereas before human beings honor necessarily consists in external and bodily signs (words, gestures, gifts) (IP-1003)."
-/
theorem thm_II_II_q103_a1 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1003_significatio_honoris_et_distinctio_duliae ∧
    M.honorEstTestificatioExcellentiae ∧
    M.honorCoramHominibusConsistitInSignisCorporalibus ∧
    M.honorCoramDeoSufficitMotusCordis ∧
    ¬ M.honorNumquamSignificaturCorporaliter ∧
    ¬ M.qualHonorCorporalis.simpliciter .honorCorporalisEtSignificatio ∧
    M.qualHonorCorporalis.secundumQuid ratio_CoramHominibusPerSigna .honorCorporalisEtSignificatio := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, _, ⟨⟨h1, h2, h3, h4, h5, h6⟩, _⟩, _⟩
  exact ⟨hip3, h1, h2, h3, h4, h5, h6⟩

/--
@provenance st_id="II-II.q103.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Honor", "Persona", "Ratio"]
@english_summary "Honor is properly due on account of some excellence or superiority, whether the honored person excels the honorer simply, excels in a particular respect, or excels others (IP-1003)."
-/
theorem thm_II_II_q103_a2 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1003_significatio_honoris_et_distinctio_duliae ∧
    M.honorDebeturPropterAliquamExcellentiam ∧
    M.honoratusNonSemperMaiorOmniModoHonorante ∧
    ¬ M.honorDebeturInferioribusSineUllaExcellentia := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, _, ⟨_, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip3, h1, h2, h3⟩

/--
@provenance st_id="II-II.q103.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Dulia", "Latria", "Observantia", "IdemRe", "DifferensRatione"]
@english_summary "Dulia is a special virtue specifically distinct from latria because created human lordship participates a likeness under a different formal ratio than God's absolute sovereign lordship, and dulia is a species of observance (IP-1003)."
-/
theorem thm_II_II_q103_a3 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1003_significatio_honoris_et_distinctio_duliae ∧
    M.duliaEstVirtusSpecialisDistinctaALatria ∧
    M.duliaEstSpeciesObservantiae ∧
    ¬ M.duliaEtLatriaHabentEandemRationemDominii ∧
    M.distDuliaEtLatria.idemRe .duliaServitutis .duliaServitutis ∧
    M.distDuliaEtLatria.differensRatione .duliaServitutis .latriaSoliDeoDebita ∧
    M.gradusDeiSupremus = .actusPurusDeus ∧
    (∃ D : DistinctioReEtRatione RegestumLogicum,
      D.idemRe .S3_ACTION_LAW_VIRTUE .S3_ACTION_LAW_VIRTUE ∧
      D.differensRatione .S3_ACTION_LAW_VIRTUE .S4_SACRAMENTAL) := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, _, ⟨_, _, ⟨h1, h2, h3, h4, h5, h6⟩, _⟩, _⟩
  exact ⟨hip3, h1, h2, h3, h4, h5, h6, M.ip.bridge_ip_1003_distinctiones_honoris hip3⟩

/--
@provenance st_id="II-II.q103.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Dulia", "Observantia", "Virtus"]
@english_summary "Taken widely for reverence paid to any human excellence, dulia encompasses distinct virtues like piety and observance; taken strictly for the reverence of servant to lord, dulia is a single species under observance (IP-1003)."
-/
theorem thm_II_II_q103_a4 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1003_significatio_honoris_et_distinctio_duliae ∧
    M.duliaStrictaEstSpeciesUnicaSubObservantia ∧
    M.duliaLateSumptaHabetPluresSpecies ∧
    ¬ M.duliaStrictaDividiturInPluresSpeciesVirtutum := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, _, ⟨_, _, _, ⟨h1, h2, h3⟩⟩, _⟩
  exact ⟨hip3, h1, h2, h3⟩

/--
@provenance st_id="II-II.q104.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Obedientia", "Imperium", "Ius", "Natura"]
@english_summary "By the order of natural and divine law, inferiors are bound to obey superiors' commands (imperium), analogously to how lower natural things are moved by higher powers (IP-1004)."
-/
theorem thm_II_II_q104_a1 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1004_hierarchia_imperii_et_praecellentia_obedientiae ∧
    M.inferioresTenenturObedireSuperioribusExOrdineIuris ∧
    M.obedireEstMoveriPerImperiumSuperioris ∧
    ¬ M.homoNulliHominiTeneturObedire ∧
    M.genusActusObedientiae = .actusHumanus ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, _, _, ⟨⟨h1, h2, h3, h4⟩, _⟩, _⟩
  exact ⟨hip4, h1, h2, h3, h4, (M.ip.bridge_ip_1004_imperium_et_modalitas hip4).1⟩

/--
@provenance st_id="II-II.q104.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Obedientia", "Virtus", "Imperium"]
@english_summary "Obedience is a special virtue possessing a distinct formal aspect of praiseworthiness, whose specific object is the tacit or express command (praeceptum) of a superior (IP-1004)."
-/
theorem thm_II_II_q104_a2 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1004_hierarchia_imperii_et_praecellentia_obedientiae ∧
    M.obedientiaEstVirtusSpecialis ∧
    M.obiectumPropriumObedientiaeEstPraeceptum ∧
    ¬ M.obedientiaNonHabetPropriumObiectumVirtutis := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, _, _, ⟨_, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip4, h1, h2, h3⟩

/--
@provenance st_id="II-II.q104.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Obedientia", "Virtus", "Intentio"]
@english_summary "Subordinate to the theological virtues, obedience is the greatest of the moral virtues because it sacrifices one's own will (propria voluntas) for God, which excels sacrificing external or bodily goods (IP-1004)."
-/
theorem thm_II_II_q104_a3 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1004_hierarchia_imperii_et_praecellentia_obedientiae ∧
    M.obedientiaEstMaximaInterVirtutesMorales ∧
    M.virtutesTheologicaeSuntMaioresObedientia ∧
    M.ordoBonorumRelictorumInObedientia .bonaExteriora ∧
    M.ordoBonorumRelictorumInObedientia .bonaCorporis ∧
    M.ordoBonorumRelictorumInObedientia .propriaVoluntas ∧
    ¬ M.obedientiaEstMaiorVirtutibusTheologicis := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, _, _, ⟨_, _, ⟨h1, h2, h3, h4, h5, h6⟩, _⟩, _⟩
  exact ⟨hip4, h1, h2, h3, h4, h5, h6⟩

/--
@provenance st_id="II-II.q104.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Obedientia", "Imperium", "Iustitia"]
@english_summary "God must be obeyed in all things without exception, because just as God is first mover of all natural bodies, so He is first mover of all wills by necessity of justice (IP-1004)."
-/
theorem thm_II_II_q104_a4 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1004_hierarchia_imperii_et_praecellentia_obedientiae ∧
    M.deoEstObediendumInOmnibus ∧
    M.deusEstPrimusMotorOmniumVoluntatum ∧
    M.necessitasIustitiaeObediendiDeo ∧
    ¬ M.voluntasHumanaEximiturAbImperioDivino ∧
    M.ordoModalisObedientiae.necessariumExSuppositione M.necessitasIustitiaeObediendiDeo ∧
    M.ordoModalisObedientiae.possibile M.necessitasIustitiaeObediendiDeo := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, _, _, ⟨_, _, _, ⟨h1, h2, h3, h4, h5⟩, _⟩, _⟩
  have hMod := (M.ip.bridge_ip_1004_imperium_et_modalitas hip4).2 M.ordoModalisObedientiae
    M.necessitasIustitiaeObediendiDeo h5
  exact ⟨hip4, h1, h2, h3, h4, h5, hMod⟩

/--
@provenance st_id="II-II.q104.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Obedientia", "Imperium", "Lex", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q104.a5: subjects are not bound to obey human superiors in all things, since divine command always overrides human command, and interior acts of will plus natural bodily equality lie outside human jurisdiction (IP-1005)."
-/
theorem thm_II_II_q104_a5 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1005_limites_praelationis_et_gratia_perficit_naturam ∧
    M.subditiNonTenenturObedirePraelatisInOmnibus ∧
    M.praeceptumDeiSemperPraevaletPraeceptoHumano ∧
    M.actusInternusVoluntatisEtNaturaCorporisExempti ∧
    M.subditiTenenturObedireInExterioribusIntraSphaeram ∧
    ¬ M.subditiTenenturObedirePraelatisInOmnibusSineLimite ∧
    ¬ M.qualObedientiaPraelatis.simpliciter .praeceptumSuperiorisHumani ∧
    M.qualObedientiaPraelatis.secundumQuid ratio_IntraSphaeramPraelationis .praeceptumSuperiorisHumani ∧
    M.estArticulusNonBijectivus id_II_II_q104_a5 := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, _, ⟨_, _, _, _, ⟨h1, h2, h3, h4, h5, h6, h7⟩, _⟩,
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, ⟨hNB, _⟩, _⟩⟩
  exact ⟨hip5, h1, h2, h3, h4, h5, h6, h7, hNB⟩

/--
@provenance st_id="II-II.q104.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Obedientia", "Gratia", "Natura", "Iustitia", "Lex", "BonumCommune", "Ius"]
@english_summary "Faith in Christ is the origin and cause of justice and does not void the natural order of justice; hence Christians remain bound to obey legitimate secular powers in lawful ordinances for the common good (IP-1005)."
-/
theorem thm_II_II_q104_a6 (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1005_limites_praelationis_et_gratia_perficit_naturam ∧
    M.fidesChristiNonTollitOrdinemIustitiae ∧
    M.fidelesTenenturObedirePotestatibusSaecularibus ∧
    ¬ M.fidesExcusatFidelesAbObedientiaSaeculari ∧
    M.lexPotestatisSaecularis.estOrdinatioRationis ∧
    M.lexPotestatisSaecularis.adBonumCommune ∧
    M.lexPotestatisSaecularis.aCuraCommunitatis ∧
    M.lexPotestatisSaecularis.promulgatio ∧
    M.lexPotestatisSaecularis.praecipit .lexSaecularisAdBonumCommune ∧
    M.speciesIurisObedientiae = .iusNaturale ∧
    (SpeciesIuris.iusNaturale ≠ SpeciesIuris.iusPositivum) := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, _, ⟨_, _, _, _, _, ⟨h1, h2, h3, h4, h5, h6⟩⟩, _⟩
  have hBridge := M.ip.bridge_ip_1005_lex_et_ius_seculare hip5
  have hLex := hBridge.1 M.lexPotestatisSaecularis h4
  exact ⟨hip5, h1, h2, h3, hLex.1, hLex.2.1, hLex.2.2.1, hLex.2.2.2, h5, h6, hBridge.2⟩

/-! ### Non-Bijective *Disputatio* Landmark Theorems (Both Flagged Articles) -/

/--
@provenance st_id="II-II.q101.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pietas", "PerSe", "PerAccidens"]
@english_summary "Non-bijective Disputatio theorem for II-II.q101.a2 certifying 3 OBJ, 1 SC, 3 RES with many-to-many resolution RES_3 -> OBJ_1, OBJ_2, OBJ_3."
-/
theorem disputatio_II_II_q101_a2_non_bijective
    (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q101_a2 ∧
    M.numObiectiones id_II_II_q101_a2 = 3 ∧
    M.numSedContra id_II_II_q101_a2 = 1 ∧
    M.numResponsiones id_II_II_q101_a2 = 3 ∧
    M.resolvit id_II_II_q101_a2 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q101_a2 2 2 .distinguishedSecundumQuid ∧
    M.resolvit id_II_II_q101_a2 3 1 .refutedPremise ∧
    M.resolvit id_II_II_q101_a2 3 2 .refutedPremise ∧
    M.resolvit id_II_II_q101_a2 3 3 .refutedPremise := by
  rcases hB with ⟨_, _, _, _, _, _, ⟨_, _, _, _, _, _, _, hD, _⟩⟩
  exact hD

/--
@provenance st_id="II-II.q104.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Obedientia", "Imperium", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q104.a5 certifying 3 OBJ, 1 SC, 3 RES with many-to-many resolution RES_2 -> OBJ_1, OBJ_2, OBJ_3 (distinguishedSecundumQuid)."
-/
theorem disputatio_II_II_q104_a5_non_bijective
    (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q104_a5 ∧
    M.numObiectiones id_II_II_q104_a5 = 3 ∧
    M.numSedContra id_II_II_q104_a5 = 1 ∧
    M.numResponsiones id_II_II_q104_a5 = 3 ∧
    M.resolvit id_II_II_q104_a5 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q104_a5 2 1 .distinguishedSecundumQuid ∧
    M.resolvit id_II_II_q104_a5 2 2 .distinguishedSecundumQuid ∧
    M.resolvit id_II_II_q104_a5 2 3 .distinguishedSecundumQuid ∧
    M.resolvit id_II_II_q104_a5 3 3 .refutedPremise := by
  rcases hB with ⟨_, _, _, _, _, _, ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hD, _⟩⟩
  exact hD

/--
@provenance st_id="II-II.q104.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Pietas", "Obedientia"]
@english_summary "Summary theorem certifying both non-bijective Disputatio articles across II_II_Q100_Q104_DeIustitia (II-II.q101.a2 and II-II.q104.a5)."
-/
theorem disputatio_all_non_bijective_landmarks
    (M : II_II_Q100_Q104_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q101_a2 ∧
    M.estArticulusNonBijectivus id_II_II_q104_a5 :=
  ⟨(disputatio_II_II_q101_a2_non_bijective M hB).1,
   (disputatio_II_II_q104_a5_non_bijective M hB).1⟩

/-! ### Constructive Consistency, Non-Vacuity, and Physics-Invariance Checks -/

/-- Canonical Disputatio edge relation for `canonicalWitness`. -/
private def canonicalResolvit (aid : ArticulusId) (res obj : Nat) (mode : ModusResolutionis) : Prop :=
  (aid = id_II_II_q100_a1 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨
     (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise) ∨
     (res = 7 ∧ obj = 7 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q100_a2 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
     (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨
     (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q100_a3 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q100_a4 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q100_a5 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q100_a6 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨
     (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨
     (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise) ∨
     (res = 7 ∧ obj = 7 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q101_a1 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q101_a2 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 3 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q101_a3 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q101_a4 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q102_a1 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q102_a2 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q102_a3 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q103_a1 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q103_a2 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q103_a3 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q103_a4 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q104_a1 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
  (aid = id_II_II_q104_a2 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨
     (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q104_a3 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q104_a4 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q104_a5 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 2 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
  (aid = id_II_II_q104_a6 ∧
    ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨
     (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨
     (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid)))

/-- Canonical `Ω₀` witness satisfying `RespondeoBody` for Verifier instantiation and mutant flipping. -/
private def canonicalWitness : II_II_Q100_Q104_DeIustitiaState where
  ip := defaultIP
  causalitasDeiSacramentalis := .causaPrincipalis
  causalitasMinistrorumSacramentalis := .causaInstrumentalis
  ordoMinistrorumEpiscopus := .episcopus
  causalitasSimoniaeInAnnexis := .perSe
  causalitasSubventionisPietatis := .perAccidens
  qualVenditioSustentationis := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_ProSustentationeExStatuto ∧ x = .stipendiumSustentationisMinistrorum
  }
  qualAnnexumVendibile := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_NonUtAnnexumSpirituali ∧ x = .annexumOrdinatumAdSpirituale
  }
  qualSubventioPietatis := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_AccidentaliterExNecessitate ∧ x = .pietasErgaParentesInNecessitate
  }
  qualOmissioPietatis := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_ImpediensCultumDei ∧ x = .pietasInPraeceptoDivinoContrario
  }
  qualComparatioObservantiaePietatis := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_InGubernationePublica ∧ x = .observantiaErgaDignitates
  }
  qualHonorCorporalis := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_CoramHominibusPerSigna ∧ x = .honorCorporalisEtSignificatio
  }
  qualObedientiaPraelatis := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_IntraSphaeramPraelationis ∧ x = .praeceptumSuperiorisHumani
  }
  distDuliaEtLatria := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  gradusDeiSupremus := .actusPurusDeus
  genusActusObedientiae := .actusHumanus
  ordoModalisObedientiae := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  lexPotestatisSaecularis := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun x => x = .lexSaecularisAdBonumCommune
  }
  speciesIurisObedientiae := .iusNaturale
  simoniaEstStudiosaVoluntasEmendiVelVendendiSpirituale := True
  resSpiritualisEstMateriaIndebitaVenditionis := True
  praelatusEstDispensatorNonDominusSpiritualium := True
  simoniaEstLicitusContractusSecundumSe := False
  acciperePecuniamProGratiaSacramentaliEstSimonia := True
  stipendiumSustentationisMinistrorumLicitum := True
  consuetudoPraevaletLegiDivinaeInSacramentis := False
  vendereActusSpiritualesEstSimonia := True
  exigereDebitaStatutaPostGratuiteCollataLicitum := True
  detinereSpiritualiaAdExtorquendumPecuniamLicitum := False
  annexumDependensASpiritualiNulloModoVendibile := True
  annexumOrdinatumAdSpiritualeVendibileNonUtAnnexum := True
  iusPatronatusVendibileUtAnnexumSpirituali := False
  muneraSimoniacaTria := fun _ => True
  munusALinguaEtAbObsequioFaciuntSimoniacum := True
  solumMunusAManuFacitSimoniacum := False
  simoniacusNonPotestRetinereAcquisita := True
  poenaPrivationisEtDegradationisConveniens := True
  simoniacusRetinetBeneficiumLicitum := False
  pietasExtenditurAdParentesEtPatriamPostDeum := True
  pietasIncluditConsanguineosEtConcives := True
  pietasSoliDeoVelUniversaliHumanitatiExclusiva := False
  pietasExhibetReverentiamEtCultumPerSe := True
  pietasExhibetSubventionemInNecessitatePerAccidens := True
  pietasNumquamObligatAdSubventionemParentum := False
  pietasEstVirtusSpecialisDistincta := True
  pietasRespicitPrincipiumConnaturalisEssendi := True
  pietasNonEstVirtusSpecialis := False
  nullaVirtusAlteriusVirtutisContraria := True
  religioPraeponderatSiPietasImpeditCultumDei := True
  pietasNonOmittendaNisiContraDeum := True
  pietasEtReligioSemperIncompatibiles := False
  observantiaEstVirtusSpecialisDistincta := True
  personaeInDignitateSuntPrincipiaGubernationis := True
  observantiaIdemSpecieCumPietate := False
  observantiaExhibetHonoremPropterExcellentiam := True
  observantiaExhibetCultumPropterGubernationem := True
  observantiaExcluditObedientiamEtServitium := False
  pietasEstMaiorVirtusQuamObservantiaSimpliciter := True
  servitiumProBonoCommuniPertinetAdPietatem := True
  observantiaEstMaiorPietateSimpliciter := False
  honorEstTestificatioExcellentiae := True
  honorCoramHominibusConsistitInSignisCorporalibus := True
  honorCoramDeoSufficitMotusCordis := True
  honorNumquamSignificaturCorporaliter := False
  honorDebeturPropterAliquamExcellentiam := True
  honoratusNonSemperMaiorOmniModoHonorante := True
  honorDebeturInferioribusSineUllaExcellentia := False
  duliaEstVirtusSpecialisDistinctaALatria := True
  duliaEstSpeciesObservantiae := True
  duliaEtLatriaHabentEandemRationemDominii := False
  duliaStrictaEstSpeciesUnicaSubObservantia := True
  duliaLateSumptaHabetPluresSpecies := True
  duliaStrictaDividiturInPluresSpeciesVirtutum := False
  inferioresTenenturObedireSuperioribusExOrdineIuris := True
  obedireEstMoveriPerImperiumSuperioris := True
  homoNulliHominiTeneturObedire := False
  obedientiaEstVirtusSpecialis := True
  obiectumPropriumObedientiaeEstPraeceptum := True
  obedientiaNonHabetPropriumObiectumVirtutis := False
  obedientiaEstMaximaInterVirtutesMorales := True
  virtutesTheologicaeSuntMaioresObedientia := True
  ordoBonorumRelictorumInObedientia := fun _ => True
  obedientiaEstMaiorVirtutibusTheologicis := False
  deoEstObediendumInOmnibus := True
  deusEstPrimusMotorOmniumVoluntatum := True
  necessitasIustitiaeObediendiDeo := True
  voluntasHumanaEximiturAbImperioDivino := False
  subditiNonTenenturObedirePraelatisInOmnibus := True
  praeceptumDeiSemperPraevaletPraeceptoHumano := True
  actusInternusVoluntatisEtNaturaCorporisExempti := True
  subditiTenenturObedireInExterioribusIntraSphaeram := True
  subditiTenenturObedirePraelatisInOmnibusSineLimite := False
  fidesChristiNonTollitOrdinemIustitiae := True
  fidelesTenenturObedirePotestatibusSaecularibus := True
  fidesExcusatFidelesAbObedientiaSaeculari := False
  numObiectiones := fun aid =>
    if aid = id_II_II_q100_a1 ∨ aid = id_II_II_q100_a6 then 7
    else if aid = id_II_II_q100_a2 then 6
    else if aid = id_II_II_q100_a3 ∨ aid = id_II_II_q100_a5 ∨ aid = id_II_II_q101_a4 ∨
            aid = id_II_II_q103_a2 ∨ aid = id_II_II_q104_a2 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q100_a1 ∨ aid = id_II_II_q100_a6 then 7
    else if aid = id_II_II_q100_a2 then 6
    else if aid = id_II_II_q100_a3 ∨ aid = id_II_II_q100_a5 ∨ aid = id_II_II_q101_a4 ∨
            aid = id_II_II_q103_a2 ∨ aid = id_II_II_q104_a2 then 4
    else 3
  resolvit := canonicalResolvit
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q101_a2 ∨ aid = id_II_II_q104_a5

/--
@provenance st_id="II-II.q104.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simonia", "Pietas", "Observantia", "Dulia", "Obedientia"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q100_Q104_DeIustitiaState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_1001_holds, defaultIP_1002_holds, defaultIP_1003_holds,
           defaultIP_1004_holds, defaultIP_1005_holds⟩, ?_⟩
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [body_q100, canonicalWitness, ratio_ProSustentationeExStatuto, ratio_NonUtAnnexumSpirituali]
  · simp [body_q101, canonicalWitness, ratio_AccidentaliterExNecessitate, ratio_ImpediensCultumDei]
  · simp [body_q102, canonicalWitness, ratio_InGubernationePublica]
  · simp [body_q103, canonicalWitness, ratio_CoramHominibusPerSigna]
  · simp [body_q104, canonicalWitness, estLexVera, ratio_IntraSphaeramPraelationis]
  · simp [body_disputatio,
          disputatio_q100_a1, disputatio_q100_a2, disputatio_q100_a3,
          disputatio_q100_a4, disputatio_q100_a5, disputatio_q100_a6,
          disputatio_q101_a1, disputatio_q101_a2, disputatio_q101_a3, disputatio_q101_a4,
          disputatio_q102_a1, disputatio_q102_a2, disputatio_q102_a3,
          disputatio_q103_a1, disputatio_q103_a2, disputatio_q103_a3, disputatio_q103_a4,
          disputatio_q104_a1, disputatio_q104_a2, disputatio_q104_a3,
          disputatio_q104_a4, disputatio_q104_a5, disputatio_q104_a6,
          canonicalWitness, canonicalResolvit,
          id_II_II_q100_a1, id_II_II_q100_a2, id_II_II_q100_a3,
          id_II_II_q100_a4, id_II_II_q100_a5, id_II_II_q100_a6,
          id_II_II_q101_a1, id_II_II_q101_a2, id_II_II_q101_a3, id_II_II_q101_a4,
          id_II_II_q102_a1, id_II_II_q102_a2, id_II_II_q102_a3,
          id_II_II_q103_a1, id_II_II_q103_a2, id_II_II_q103_a3, id_II_II_q103_a4,
          id_II_II_q104_a1, id_II_II_q104_a2, id_II_II_q104_a3,
          id_II_II_q104_a4, id_II_II_q104_a5, id_II_II_q104_a6]

/--
@provenance st_id="II-II.q104.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Simonia", "Dulia", "Latria", "Obedientia"]
@english_summary "Non-vacuity proof showing representative counterfeit mutant states (restricting simony to munus a manu, collapsing dulia into latria, or claiming unlimited obedience to human superiors) violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q100_Q104_DeIustitiaState, M.solumMunusAManuFacitSimoniacum ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q100_Q104_DeIustitiaState, M.duliaEtLatriaHabentEandemRationemDominii ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q100_Q104_DeIustitiaState, M.subditiTenenturObedirePraelatisInOmnibusSineLimite ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with solumMunusAManuFacitSimoniacum := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with duliaEtLatriaHabentEandemRationemDominii := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with subditiTenenturObedirePraelatisInOmnibusSineLimite := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q100_a5 _ hB).2.2.2.2.2 trivial
  · intro hB
    exact (thm_II_II_q103_a3 _ hB).2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q104_a5 _ hB).2.2.2.2.2.1 trivial

/--
@provenance st_id="II-II.q104.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Obedientia", "Imperium", "Natura"]
@english_summary "Physics-invariance witness certifying RespondeoBody remains satisfiable even when 13th-century PhysicalCosmology (IP-PHYS-1001) fails under ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant :
    (∃ M : II_II_Q100_Q104_DeIustitiaState, RespondeoBody M) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q100_Q104_DeIustitia.ip_phys_1001_analogiae_physicae_iustitiae_et_obedientiae
        ModernDetachedCosmology detachedPhysIP :=
  ⟨respondeoBody_satisfiable, ip_phys_1001_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.II_II_Q100_Q104_DeIustitia
