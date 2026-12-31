import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.II_II_Q105_Q109_DeIustitia

/-!
@provenance st_id="II-II.q105.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Inobedientia", "Gratitudo", "Ingratitudo", "Vindicatio", "Veritas", "PeccatumMortale", "PeccatumVeniale", "Ius", "Lex", "Virtus", "Vitium", "Intentio", "Voluntarium", "Habitus", "Ratio", "Natura", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "MediumRei", "MediumRationis", "ActusHumanus", "ActusHominis", "Poena", "Medicina"]
@english_summary "Adjudicated Stage 1b formalization for ST II-II qq. 105-109 (De Iustitia: disobedience, thankfulness/gratitude, ingratitude, vengeance, and truthfulness), covering all 20 articles, explicit ImplicitPremises (IP-1051..IP-1055) integration without PhysicalCosmology dependence, and many-to-many Disputatio resolution theorems including all three non-bijective articles (II-II.q106.a2, II-II.q107.a3, II-II.q109.a4)."
-/
namespace FormalSumma.Adjudicated.II_II_Q105_Q109_DeIustitia

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.II_II_Q105_Q109_DeIustitia

/-! ### Adjudicated Concept-Locked Taxonomies -/

/-- Dialectical resolution mode connecting a `Respondeo ad` reply to objections or Sed Contra. -/
inductive ModusResolutionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-- Fourfold causal principles specifying distinct virtues annexed to justice (`II-II.q106.a1`). -/
inductive PrincipiumDebitiAnnexi where
  | deusReligio
  | parentesPietas
  | dignitasObservantia
  | benefactorGratitudo
  deriving DecidableEq, Repr

/-- Degrees of ingratitude ordered inversely between generation and destruction (`II-II.q107.a2`). -/
inductive GradusIngratitudinis where
  | negatioRetributionis
  | negatioGratiarumActionis
  | oblivioVelContemptusBeneficii
  | malumProBono
  deriving DecidableEq, Repr

/-- Species of truth distinguished in `ST II-II, q. 109, aa. 2-3`. -/
inductive SpeciesVeritatis where
  | veritasDoctrinae
  | veritasVitae
  | veritasIustitiae
  | veritasVirtusSpecialis
  deriving DecidableEq, Repr

/-- Canonical locus carrier across `ST II-II, qq. 105-109`. -/
inductive LocusIustitiaeAnnexae where
  | inobedientiaFormalis
  | transgressioMaterialis
  | debitumGratitudinis
  | innocensEtPoenitens
  | omissioRetributionis
  | vindicatioLicita
  | poenaEtMedicina
  | veritasSignorum
  | declinatioAdMinus
  deriving DecidableEq, Repr

/-! ### Canonical Article Identifiers and `Ratio` Tokens -/

def id_II_II_q105_a1 : ArticulusId := ⟨"II-II.q105.a1"⟩
def id_II_II_q105_a2 : ArticulusId := ⟨"II-II.q105.a2"⟩

def id_II_II_q106_a1 : ArticulusId := ⟨"II-II.q106.a1"⟩
def id_II_II_q106_a2 : ArticulusId := ⟨"II-II.q106.a2"⟩
def id_II_II_q106_a3 : ArticulusId := ⟨"II-II.q106.a3"⟩
def id_II_II_q106_a4 : ArticulusId := ⟨"II-II.q106.a4"⟩
def id_II_II_q106_a5 : ArticulusId := ⟨"II-II.q106.a5"⟩
def id_II_II_q106_a6 : ArticulusId := ⟨"II-II.q106.a6"⟩

def id_II_II_q107_a1 : ArticulusId := ⟨"II-II.q107.a1"⟩
def id_II_II_q107_a2 : ArticulusId := ⟨"II-II.q107.a2"⟩
def id_II_II_q107_a3 : ArticulusId := ⟨"II-II.q107.a3"⟩
def id_II_II_q107_a4 : ArticulusId := ⟨"II-II.q107.a4"⟩

def id_II_II_q108_a1 : ArticulusId := ⟨"II-II.q108.a1"⟩
def id_II_II_q108_a2 : ArticulusId := ⟨"II-II.q108.a2"⟩
def id_II_II_q108_a3 : ArticulusId := ⟨"II-II.q108.a3"⟩
def id_II_II_q108_a4 : ArticulusId := ⟨"II-II.q108.a4"⟩

def id_II_II_q109_a1 : ArticulusId := ⟨"II-II.q109.a1"⟩
def id_II_II_q109_a2 : ArticulusId := ⟨"II-II.q109.a2"⟩
def id_II_II_q109_a3 : ArticulusId := ⟨"II-II.q109.a3"⟩
def id_II_II_q109_a4 : ArticulusId := ⟨"II-II.q109.a4"⟩

def ratio_PraeterPraeceptum         : Ratio := ⟨"praeter praeceptum non contra praeceptum"⟩
def ratio_ExParteRecipientis        : Ratio := ⟨"ex parte recipientis poenitentis"⟩
def ratio_ExContemptuVelNecessitate : Ratio := ⟨"ex contemptu vel subtrahendo necessaria"⟩
def ratio_SubRationeMedicinae       : Ratio := ⟨"sub ratione medicinae sine culpa personali"⟩
def ratio_DebitumMoraleHonestatis   : Ratio := ⟨"secundum debitum morale ex honestate"⟩
def ratio_ModestaOccultatio         : Ratio := ⟨"secundum modestam occultationem sine mendacio"⟩

/-! ### Canonical Domain State (`II_II_Q105_Q109_DeIustitiaState`) -/

/--
@provenance st_id="II-II.q105.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Inobedientia", "Gratitudo", "Ingratitudo", "Vindicatio", "Veritas", "Iustitia", "Lex", "Poena", "Medicina"]
@english_summary "Open record state for ST II-II qq. 105-109 unifying explicit ImplicitPremises (IP-1051..IP-1055), Kernel interfaces, doctrinal propositions for all 20 articles, and the many-to-many Disputatio resolution graph. Intentionally free of PhysicalCosmology."
-/
structure II_II_Q105_Q109_DeIustitiaState where
  -- Explicit unstated bridge premises (IP-1051..IP-1055; zero hidden axioms)
  ip : FormalSumma.ImplicitPremises.II_II_Q105_Q109_DeIustitia.ImplicitPremisesII_II_Q105_Q109_DeIustitia

  -- Kernel structural interfaces
  ordoModalis                         : OrdoModalis
  lexPraecepti                        : Lex LocusIustitiaeAnnexae
  gradusDeiPraecipientis              : GradusEntis
  gradusHominisPraecipientis          : GradusEntis
  causalitasInobedientiaeFormalis     : CausalitasModus
  causalitasTransgressionisMaterialis : CausalitasModus
  qualInobedientiaVenialis            : QualifiedPred LocusIustitiaeAnnexae Ratio
  speciesIurisGratitudinis            : SpeciesIuris
  distDebitumGratitudinis             : DistinctioReEtRatione Ratio
  qualInnocensEtPoenitens             : QualifiedPred LocusIustitiaeAnnexae Ratio
  mediumGratitudinis                  : MediumVirtutis
  qualIngratitudoMortalis             : QualifiedPred LocusIustitiaeAnnexae Ratio
  actusVindicationis                  : GenusActus
  mediumVindicationis                 : MediumVirtutis
  distPoenaEtMedicina                 : DistinctioReEtRatione Ratio
  qualPoenaInvoluntaria               : QualifiedPred LocusIustitiaeAnnexae Ratio
  distVerumEtBonum                    : DistinctioReEtRatione Ratio
  statusVeritatisSignorum             : PerSeNotumStatus
  qualVeritasDebitum                  : QualifiedPred LocusIustitiaeAnnexae Ratio
  qualDeclinatioAdMinus               : QualifiedPred LocusIustitiaeAnnexae Ratio

  -- Core doctrinal state: Quaestio 105 (De Inobedientia)
  -- a1: Formal disobedience as mortal sin vs. praeter praeceptum / impossibility
  inobedientiaFormalisEstPeccatumMortale           : Prop
  nemoTeneturAdImpossibileInPraeceptis             : Prop
  omnisTransgressioMaterialisEstFormalisInobedientia : Prop
  -- a2: Gravity of disobedience (ex parte praecipientis et rei praeceptae; not gravest simpliciter)
  gravitasInobedientiaeExPraecipientiEtRe          : Prop
  contemptusDeiDirectusEstGraviorInobedientia      : Prop
  inobedientiaEstSimpliciterGravissimumPeccatorum  : Prop

  -- Core doctrinal state: Quaestio 106 (De Gratia seu Gratitudine)
  -- a1: Gratitude as a special virtue distinct by causal debt
  gratitudoEstVirtusSpecialisDistincta             : Prop
  debitumGratitudinisSecundumPrincipia             : PrincipiumDebitiAnnexi → Prop
  gratitudoEstIdemCumIustitiaCommutativa           : Prop
  -- a2: Innocent vs. penitent in thanksgiving (simpliciter ex dono vs. secundum quid ex recipientis)
  innocensTeneturSimpliciterAdMaioresGratias       : Prop
  poenitensTeneturSecundumQuidAdMaioresGratias     : Prop
  poenitensSimpliciterExParteDoniMaiores           : Prop
  -- a3: Gratitude owed proportionally to every benefactor (effect turns to cause)
  omnisEffectusConvertiturAdCausamInGratitudine    : Prop
  homoTeneturCuilibetBenefactoriProportionaliter   : Prop
  beneficiaPeccatorumExcluduntOmnemGratitudinem    : Prop
  -- a4: Timing of gratitude (immediate affectus, opportune external repayment)
  retributioExternaExpectatTempusOpportunum        : Prop
  recognitioAffectusStatimDebetur                  : Prop
  retributioGratitudinisDebeturStatimUtLegale      : Prop
  -- a5: Measure of gratitude (benefactor's affectus vs. outward deed)
  mensuraGratitudinisRespicitAffectumDantis        : Prop
  mensuraGratitudinisNonSolaQuantitasRei           : Prop
  mensuraGratitudinisEstSolaAequalitasRei          : Prop
  -- a6: Repayment surpassing the favor received (ratio gratis)
  retributioGratitudinisInclinatAdMaiusGratis      : Prop
  solaAequalitasNonServatRationemGratis            : Prop
  retributioGratitudinisProhibetQuidquidMaius      : Prop

  -- Core doctrinal state: Quaestio 107 (De Ingratitudine)
  -- a1: Ingratitude is always a sin (inability excuses outward deed when affectus remains)
  ingratitudoSemperEstPeccatum                      : Prop
  impotentiaAbsolutaExcusatAbExternaRetributione   : Prop
  ingratitudoNumquamEstPeccatum                    : Prop
  -- a2: Ingratitude as a special sin denominated by deficiency across inverse degrees
  ingratitudoEstPeccatumSpecialeExDeficientia      : Prop
  gradusIngratitudinisDistincti                    : GradusIngratitudinis → Prop
  ingratitudoEstVitiumGeneraleSineSpecie           : Prop
  -- a3: Ingratitude is not always mortal (contempt/necessity mortal; liberal omission venial)
  ingratitudoExContemptuVelInNecessitateMortalis   : Prop
  omissioLiberalisPraeterCaritatemEstVenialis      : Prop
  omnisIngratitudoSemperEstPeccatumMortale         : Prop
  -- a4: Whether favors should be withheld from the ungrateful (physician patience vs. harm)
  benefactorMedicusNonStatimSubtrahitBeneficia     : Prop
  subtrahunturBeneficiaSiIngratusFiatDeterior      : Prop
  beneficiaSemperStatimIngratoSubtrahenda          : Prop

  -- Core doctrinal state: Quaestio 108 (De Vindicatione)
  -- a1: Lawfulness of vengeance under due intention and divine ministry
  vindicatioLicitaPropterBonumIntentionem          : Prop
  vindicatioOrdinaturSubMinisterioDei              : Prop
  vindicatioExOdioVelDelectationeMaliEstLicita     : Prop
  -- a2: Vengeance as a special moral virtue moderating the irascible appetite
  vindicatioEstVirtusSpecialisMediumIrascibilis    : Prop
  vindicatioOpponiturCrudelitatiEtRemissioni       : Prop
  vindicatioEstSemperVitiumContraNaturam           : Prop
  -- a3: Vengeance wrought by customary human punishments depriving cherished temporal goods
  vindicatioPerPoenasConsuetasBonorumTemporalium   : Prop
  timorAmittendiBonaTemporaliaCohibetMalos         : Prop
  poenaeConsuetaeHumanaeSuntSemperIllicitae        : Prop
  -- a4: Vengeance on involuntary sinners (sub ratione poenae vs. sub ratione medicinae)
  poenaRetributivaRequiritCulpamVoluntariam        : Prop
  poenaMedicinalisPotestInfligiSineCulpaPersonali  : Prop
  iudexHumanusLicitePunitInnocentesInflictive      : Prop

  -- Core doctrinal state: Quaestio 109 (De Veritate)
  -- a1: Truthfulness ordering signs (words/deeds) as a virtue
  veritasSignorumOrdinansDictaEtFactaEstVirtus     : Prop
  veritasObservatMediumAequalitatisEtCircumstantiae : Prop
  veritasSignorumEstTantumPassioNonVirtus          : Prop
  -- a2: Truthfulness as a special virtue (verum vs. bonum differens ratione)
  veritasEstVirtusSpecialisDistincta               : Prop
  speciesVeritatisDistinctae                       : SpeciesVeritatis → Prop
  verumEtBonumIdenticaSecundumRationem             : Prop
  -- a3: Truthfulness as annexed part of justice via debitum morale of social trust
  veritasAnnexaIustitiaePerDebitumMorale           : Prop
  societasHumanaIndigetMutuaVeracitate             : Prop
  veritasEstParsIustitiaeExDebitoLegaliStricto     : Prop
  -- a4: Inclination of truthfulness toward that which is less (modesty without false denial)
  veritasPrudenterInclinatAdMinusSineMendacio      : Prop
  falsaNegatioPerIroniamEstVitiosa                 : Prop
  iactantiaMaiorEstVirtuteVeritatis                : Prop

  -- Many-to-many Disputatio resolution topology
  numObiectiones            : ArticulusId → Nat
  numSedContra              : ArticulusId → Nat
  numResponsiones           : ArticulusId → Nat
  resolvit                  : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  resolvitSedContra         : ArticulusId → Nat → Nat → ModusResolutionis → Prop
  directeResponsus          : ArticulusId → Nat → Prop
  estArticulusNonBijectivus : ArticulusId → Prop

/-! ### Restrictive Disputatio Predicates (All 20 Articles) -/

def disputatio_q105_a1 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q105_a1 = 3 ∧
  M.numSedContra id_II_II_q105_a1 = 1 ∧
  M.numResponsiones id_II_II_q105_a1 = 3 ∧
  M.resolvit id_II_II_q105_a1 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q105_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q105_a1 3 3 .refutedPremise

def disputatio_q105_a2 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q105_a2 = 3 ∧
  M.numSedContra id_II_II_q105_a2 = 1 ∧
  M.numResponsiones id_II_II_q105_a2 = 3 ∧
  M.resolvit id_II_II_q105_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q105_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q105_a2 3 3 .refutedPremise

def disputatio_q106_a1 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q106_a1 = 3 ∧
  M.numSedContra id_II_II_q106_a1 = 1 ∧
  M.numResponsiones id_II_II_q106_a1 = 3 ∧
  M.resolvit id_II_II_q106_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q106_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q106_a1 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q106.a2` (3 OBJ, 1 SC, 0 RES; `DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q106_a2 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q106_a2 ∧
  M.numObiectiones id_II_II_q106_a2 = 3 ∧
  M.numSedContra id_II_II_q106_a2 = 1 ∧
  M.numResponsiones id_II_II_q106_a2 = 0 ∧
  M.directeResponsus id_II_II_q106_a2 1 ∧
  M.directeResponsus id_II_II_q106_a2 2 ∧
  M.directeResponsus id_II_II_q106_a2 3

def disputatio_q106_a3 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q106_a3 = 6 ∧
  M.numSedContra id_II_II_q106_a3 = 1 ∧
  M.numResponsiones id_II_II_q106_a3 = 6 ∧
  M.resolvit id_II_II_q106_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q106_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q106_a3 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q106_a3 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q106_a3 5 5 .refutedPremise ∧
  M.resolvit id_II_II_q106_a3 6 6 .refutedPremise

def disputatio_q106_a4 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q106_a4 = 3 ∧
  M.numSedContra id_II_II_q106_a4 = 1 ∧
  M.numResponsiones id_II_II_q106_a4 = 3 ∧
  M.resolvit id_II_II_q106_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q106_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q106_a4 3 3 .refutedPremise

def disputatio_q106_a5 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q106_a5 = 3 ∧
  M.numSedContra id_II_II_q106_a5 = 1 ∧
  M.numResponsiones id_II_II_q106_a5 = 3 ∧
  M.resolvit id_II_II_q106_a5 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q106_a5 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q106_a5 3 3 .distinguishedSecundumQuid

def disputatio_q106_a6 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q106_a6 = 3 ∧
  M.numSedContra id_II_II_q106_a6 = 1 ∧
  M.numResponsiones id_II_II_q106_a6 = 3 ∧
  M.resolvit id_II_II_q106_a6 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q106_a6 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q106_a6 3 3 .refutedPremise

def disputatio_q107_a1 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q107_a1 = 3 ∧
  M.numSedContra id_II_II_q107_a1 = 1 ∧
  M.numResponsiones id_II_II_q107_a1 = 3 ∧
  M.resolvit id_II_II_q107_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q107_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q107_a1 3 3 .refutedPremise

def disputatio_q107_a2 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q107_a2 = 3 ∧
  M.numSedContra id_II_II_q107_a2 = 1 ∧
  M.numResponsiones id_II_II_q107_a2 = 3 ∧
  M.resolvit id_II_II_q107_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q107_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q107_a2 3 3 .refutedPremise

/-- Non-bijective Disputatio predicate for `II-II.q107.a3` (3 OBJ, 1 SC, 4 RES; `RES_1..3 -> OBJ_1..3`, `RES_4 -> SC_1 : QUALIFIED_SED_CONTRA`). -/
def disputatio_q107_a3 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q107_a3 ∧
  M.numObiectiones id_II_II_q107_a3 = 3 ∧
  M.numSedContra id_II_II_q107_a3 = 1 ∧
  M.numResponsiones id_II_II_q107_a3 = 4 ∧
  M.resolvit id_II_II_q107_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q107_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q107_a3 3 3 .refutedPremise ∧
  M.resolvitSedContra id_II_II_q107_a3 4 1 .qualifiedSedContra

def disputatio_q107_a4 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q107_a4 = 3 ∧
  M.numSedContra id_II_II_q107_a4 = 1 ∧
  M.numResponsiones id_II_II_q107_a4 = 3 ∧
  M.resolvit id_II_II_q107_a4 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q107_a4 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q107_a4 3 3 .refutedPremise

def disputatio_q108_a1 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q108_a1 = 5 ∧
  M.numSedContra id_II_II_q108_a1 = 1 ∧
  M.numResponsiones id_II_II_q108_a1 = 5 ∧
  M.resolvit id_II_II_q108_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q108_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q108_a1 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q108_a1 4 4 .refutedPremise ∧
  M.resolvit id_II_II_q108_a1 5 5 .refutedPremise

def disputatio_q108_a2 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q108_a2 = 3 ∧
  M.numSedContra id_II_II_q108_a2 = 1 ∧
  M.numResponsiones id_II_II_q108_a2 = 3 ∧
  M.resolvit id_II_II_q108_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q108_a2 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q108_a2 3 3 .refutedPremise

def disputatio_q108_a3 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q108_a3 = 3 ∧
  M.numSedContra id_II_II_q108_a3 = 1 ∧
  M.numResponsiones id_II_II_q108_a3 = 3 ∧
  M.resolvit id_II_II_q108_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q108_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q108_a3 3 3 .refutedPremise

def disputatio_q108_a4 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q108_a4 = 5 ∧
  M.numSedContra id_II_II_q108_a4 = 1 ∧
  M.numResponsiones id_II_II_q108_a4 = 5 ∧
  M.resolvit id_II_II_q108_a4 1 1 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q108_a4 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q108_a4 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q108_a4 4 4 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q108_a4 5 5 .refutedPremise

def disputatio_q109_a1 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q109_a1 = 3 ∧
  M.numSedContra id_II_II_q109_a1 = 1 ∧
  M.numResponsiones id_II_II_q109_a1 = 3 ∧
  M.resolvit id_II_II_q109_a1 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q109_a1 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q109_a1 3 3 .distinguishedSecundumQuid

def disputatio_q109_a2 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q109_a2 = 4 ∧
  M.numSedContra id_II_II_q109_a2 = 1 ∧
  M.numResponsiones id_II_II_q109_a2 = 4 ∧
  M.resolvit id_II_II_q109_a2 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q109_a2 2 2 .distinguishedSecundumQuid ∧
  M.resolvit id_II_II_q109_a2 3 3 .refutedPremise ∧
  M.resolvit id_II_II_q109_a2 4 4 .refutedPremise

def disputatio_q109_a3 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.numObiectiones id_II_II_q109_a3 = 3 ∧
  M.numSedContra id_II_II_q109_a3 = 1 ∧
  M.numResponsiones id_II_II_q109_a3 = 3 ∧
  M.resolvit id_II_II_q109_a3 1 1 .refutedPremise ∧
  M.resolvit id_II_II_q109_a3 2 2 .refutedPremise ∧
  M.resolvit id_II_II_q109_a3 3 3 .distinguishedSecundumQuid

/-- Non-bijective Disputatio predicate for `II-II.q109.a4` (3 OBJ, 1 SC, 0 RES; `DirectResp: OBJ_1, OBJ_2, OBJ_3`). -/
def disputatio_q109_a4 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.estArticulusNonBijectivus id_II_II_q109_a4 ∧
  M.numObiectiones id_II_II_q109_a4 = 3 ∧
  M.numSedContra id_II_II_q109_a4 = 1 ∧
  M.numResponsiones id_II_II_q109_a4 = 0 ∧
  M.directeResponsus id_II_II_q109_a4 1 ∧
  M.directeResponsus id_II_II_q109_a4 2 ∧
  M.directeResponsus id_II_II_q109_a4 3

/-! ### Restrictive Adjudicated Cluster Body (`RespondeoBody`) -/

/-- Explicit IP-1051..IP-1055 conjunction for `II_II_Q105_Q109_DeIustitia`. -/
def body_implicit_premises (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  M.ip.ip_1051_ordo_auctoritatis_et_contemptus_praecepti ∧
  M.ip.ip_1052_reductio_ad_causam_et_debitum_gratitudinis ∧
  M.ip.ip_1053_privatio_deficiens_et_ordo_destructionis ∧
  M.ip.ip_1054_inclinatio_irascibilis_et_poena_duplex ∧
  M.ip.ip_1055_convertibilitas_rationum_et_medium_signorum

/-- Core doctrinal conjunction for `ST II-II, q. 105` (aa. 1-2: De Inobedientia). -/
def body_q105 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  -- q105.a1: Formal disobedience as mortal sin vs. praeter praeceptum / impossibility
  (M.inobedientiaFormalisEstPeccatumMortale ∧
   M.nemoTeneturAdImpossibileInPraeceptis ∧
   ¬ M.omnisTransgressioMaterialisEstFormalisInobedientia ∧
   estLexVera M.lexPraecepti ∧
   M.lexPraecepti.praecipit .inobedientiaFormalis ∧
   M.causalitasInobedientiaeFormalis = .perSe ∧
   M.causalitasTransgressionisMaterialis = .perAccidens ∧
   ¬ M.qualInobedientiaVenialis.simpliciter .transgressioMaterialis ∧
   M.qualInobedientiaVenialis.secundumQuid ratio_PraeterPraeceptum .transgressioMaterialis) ∧
  -- q105.a2: Gravity of disobedience (twofold scaling, not simpliciter gravest)
  (M.gravitasInobedientiaeExPraecipientiEtRe ∧
   M.contemptusDeiDirectusEstGraviorInobedientia ∧
   ¬ M.inobedientiaEstSimpliciterGravissimumPeccatorum ∧
   M.gradusDeiPraecipientis = .actusPurusDeus ∧
   M.gradusHominisPraecipientis = .substantiaCompositaRationalis)

/-- Core doctrinal conjunction for `ST II-II, q. 106` (aa. 1-6: De Gratia seu Gratitudine). -/
def body_q106 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  -- q106.a1: Gratitude as a special virtue distinct by causal debt
  (M.gratitudoEstVirtusSpecialisDistincta ∧
   M.debitumGratitudinisSecundumPrincipia .deusReligio ∧
   M.debitumGratitudinisSecundumPrincipia .parentesPietas ∧
   M.debitumGratitudinisSecundumPrincipia .dignitasObservantia ∧
   M.debitumGratitudinisSecundumPrincipia .benefactorGratitudo ∧
   ¬ M.gratitudoEstIdemCumIustitiaCommutativa ∧
   M.speciesIurisGratitudinis = .iusPaternum ∧
   M.distDebitumGratitudinis.idemRe (Ratio.mk "retributio") (Ratio.mk "retributio") ∧
   M.distDebitumGratitudinis.differensRatione (Ratio.mk "debitumLegale") (Ratio.mk "debitumMorale")) ∧
  -- q106.a2: Innocent vs. penitent in thanksgiving
  (M.innocensTeneturSimpliciterAdMaioresGratias ∧
   M.poenitensTeneturSecundumQuidAdMaioresGratias ∧
   ¬ M.poenitensSimpliciterExParteDoniMaiores ∧
   M.qualInnocensEtPoenitens.simpliciter .innocensEtPoenitens ∧
   M.qualInnocensEtPoenitens.secundumQuid ratio_ExParteRecipientis .innocensEtPoenitens) ∧
  -- q106.a3: Obligation toward every benefactor proportionally
  (M.omnisEffectusConvertiturAdCausamInGratitudine ∧
   M.homoTeneturCuilibetBenefactoriProportionaliter ∧
   ¬ M.beneficiaPeccatorumExcluduntOmnemGratitudinem) ∧
  -- q106.a4: Timing of repayment (immediate affectus, opportune outward repayment)
  (M.retributioExternaExpectatTempusOpportunum ∧
   M.recognitioAffectusStatimDebetur ∧
   ¬ M.retributioGratitudinisDebeturStatimUtLegale ∧
   M.ordoModalis.conveniens M.retributioExternaExpectatTempusOpportunum ∧
   ¬ M.ordoModalis.necessariumAbsolute M.retributioExternaExpectatTempusOpportunum) ∧
  -- q106.a5: Measure of gratitude (benefactor's affectus over outward deed)
  (M.mensuraGratitudinisRespicitAffectumDantis ∧
   M.mensuraGratitudinisNonSolaQuantitasRei ∧
   ¬ M.mensuraGratitudinisEstSolaAequalitasRei ∧
   M.mediumGratitudinis = .mediumRationis) ∧
  -- q106.a6: Repayment surpassing the favor received
  (M.retributioGratitudinisInclinatAdMaiusGratis ∧
   M.solaAequalitasNonServatRationemGratis ∧
   ¬ M.retributioGratitudinisProhibetQuidquidMaius)

/-- Core doctrinal conjunction for `ST II-II, q. 107` (aa. 1-4: De Ingratitudine). -/
def body_q107 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  -- q107.a1: Ingratitude always a sin when debt applies
  (M.ingratitudoSemperEstPeccatum ∧
   M.impotentiaAbsolutaExcusatAbExternaRetributione ∧
   ¬ M.ingratitudoNumquamEstPeccatum) ∧
  -- q107.a2: Ingratitude as a special sin across inverse degrees
  (M.ingratitudoEstPeccatumSpecialeExDeficientia ∧
   M.gradusIngratitudinisDistincti .negatioRetributionis ∧
   M.gradusIngratitudinisDistincti .negatioGratiarumActionis ∧
   M.gradusIngratitudinisDistincti .oblivioVelContemptusBeneficii ∧
   M.gradusIngratitudinisDistincti .malumProBono ∧
   ¬ M.ingratitudoEstVitiumGeneraleSineSpecie) ∧
  -- q107.a3: Not always mortal (contempt/necessity vs. venial omission)
  (M.ingratitudoExContemptuVelInNecessitateMortalis ∧
   M.omissioLiberalisPraeterCaritatemEstVenialis ∧
   ¬ M.omnisIngratitudoSemperEstPeccatumMortale ∧
   ¬ M.qualIngratitudoMortalis.simpliciter .omissioRetributionis ∧
   M.qualIngratitudoMortalis.secundumQuid ratio_ExContemptuVelNecessitate .omissioRetributionis) ∧
  -- q107.a4: Remedial patience vs. withholding favors when recipient worsens
  (M.benefactorMedicusNonStatimSubtrahitBeneficia ∧
   M.subtrahunturBeneficiaSiIngratusFiatDeterior ∧
   ¬ M.beneficiaSemperStatimIngratoSubtrahenda)

/-- Core doctrinal conjunction for `ST II-II, q. 108` (aa. 1-4: De Vindicatione). -/
def body_q108 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  -- q108.a1: Lawfulness of vengeance by due good intention and divine ministry
  (M.vindicatioLicitaPropterBonumIntentionem ∧
   M.vindicatioOrdinaturSubMinisterioDei ∧
   ¬ M.vindicatioExOdioVelDelectationeMaliEstLicita ∧
   M.actusVindicationis = .actusHumanus) ∧
  -- q108.a2: Vengeance as a special virtue moderating the irascible appetite
  (M.vindicatioEstVirtusSpecialisMediumIrascibilis ∧
   M.vindicatioOpponiturCrudelitatiEtRemissioni ∧
   ¬ M.vindicatioEstSemperVitiumContraNaturam ∧
   M.mediumVindicationis = .mediumRationis) ∧
  -- q108.a3: Customary human punishments restraining evil through temporal goods
  (M.vindicatioPerPoenasConsuetasBonorumTemporalium ∧
   M.timorAmittendiBonaTemporaliaCohibetMalos ∧
   ¬ M.poenaeConsuetaeHumanaeSuntSemperIllicitae) ∧
  -- q108.a4: Retributive poena (voluntary guilt) vs. medicinal deprivation (no personal fault)
  (M.poenaRetributivaRequiritCulpamVoluntariam ∧
   M.poenaMedicinalisPotestInfligiSineCulpaPersonali ∧
   ¬ M.iudexHumanusLicitePunitInnocentesInflictive ∧
   M.distPoenaEtMedicina.idemRe (Ratio.mk "malumPoenae") (Ratio.mk "malumPoenae") ∧
   M.distPoenaEtMedicina.differensRatione (Ratio.mk "ratioPoenae") (Ratio.mk "ratioMedicinae") ∧
   ¬ M.qualPoenaInvoluntaria.simpliciter .poenaEtMedicina ∧
   M.qualPoenaInvoluntaria.secundumQuid ratio_SubRationeMedicinae .poenaEtMedicina)

/-- Core doctrinal conjunction for `ST II-II, q. 109` (aa. 1-4: De Veritate). -/
def body_q109 (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  -- q109.a1: Truthfulness ordering signs as a virtue
  (M.veritasSignorumOrdinansDictaEtFactaEstVirtus ∧
   M.veritasObservatMediumAequalitatisEtCircumstantiae ∧
   ¬ M.veritasSignorumEstTantumPassioNonVirtus ∧
   M.statusVeritatisSignorum.quoadSe ∧
   ¬ M.statusVeritatisSignorum.quoadNos) ∧
  -- q109.a2: Truthfulness as a special virtue (verum vs. bonum differens ratione)
  (M.veritasEstVirtusSpecialisDistincta ∧
   M.speciesVeritatisDistinctae .veritasDoctrinae ∧
   M.speciesVeritatisDistinctae .veritasVitae ∧
   M.speciesVeritatisDistinctae .veritasIustitiae ∧
   M.speciesVeritatisDistinctae .veritasVirtusSpecialis ∧
   ¬ M.verumEtBonumIdenticaSecundumRationem ∧
   M.distVerumEtBonum.idemRe (Ratio.mk "verumEtBonumSupposito") (Ratio.mk "verumEtBonumSupposito") ∧
   M.distVerumEtBonum.differensRatione (Ratio.mk "ratioVeri") (Ratio.mk "ratioBoni")) ∧
  -- q109.a3: Truthfulness annexed to justice via debitum morale of social trust
  (M.veritasAnnexaIustitiaePerDebitumMorale ∧
   M.societasHumanaIndigetMutuaVeracitate ∧
   ¬ M.veritasEstParsIustitiaeExDebitoLegaliStricto ∧
   ¬ M.qualVeritasDebitum.simpliciter .veritasSignorum ∧
   M.qualVeritasDebitum.secundumQuid ratio_DebitumMoraleHonestatis .veritasSignorum) ∧
  -- q109.a4: Prudent inclination toward less without false denial
  (M.veritasPrudenterInclinatAdMinusSineMendacio ∧
   M.falsaNegatioPerIroniamEstVitiosa ∧
   ¬ M.iactantiaMaiorEstVirtuteVeritatis ∧
   ¬ M.qualDeclinatioAdMinus.simpliciter .declinatioAdMinus ∧
   M.qualDeclinatioAdMinus.secundumQuid ratio_ModestaOccultatio .declinatioAdMinus)

/-- Conjunction of all 20 Disputatio resolution topologies. -/
def body_disputatio (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  disputatio_q105_a1 M ∧ disputatio_q105_a2 M ∧
  disputatio_q106_a1 M ∧ disputatio_q106_a2 M ∧ disputatio_q106_a3 M ∧
  disputatio_q106_a4 M ∧ disputatio_q106_a5 M ∧ disputatio_q106_a6 M ∧
  disputatio_q107_a1 M ∧ disputatio_q107_a2 M ∧ disputatio_q107_a3 M ∧ disputatio_q107_a4 M ∧
  disputatio_q108_a1 M ∧ disputatio_q108_a2 M ∧ disputatio_q108_a3 M ∧ disputatio_q108_a4 M ∧
  disputatio_q109_a1 M ∧ disputatio_q109_a2 M ∧ disputatio_q109_a3 M ∧ disputatio_q109_a4 M

/--
@provenance st_id="II-II.q105.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Inobedientia", "Gratitudo", "Ingratitudo", "Vindicatio", "Veritas", "Simpliciter", "SecundumQuid"]
@english_summary "Restrictive conjunction encoding all core Aquinas theses across ST II-II qq. 105-109, explicitly integrating ImplicitPremises IP-1051..IP-1055 and all 20 Disputatio graphs (including all three non-bijective articles II-II.q106.a2, II-II.q107.a3, II-II.q109.a4) so negating any thesis yields counterfeit-satisfiable mutants."
-/
def RespondeoBody (M : II_II_Q105_Q109_DeIustitiaState) : Prop :=
  body_implicit_premises M ∧
  body_q105 M ∧
  body_q106 M ∧
  body_q107 M ∧
  body_q108 M ∧
  body_q109 M ∧
  body_disputatio M

/-! ### Per-Article Adjudicated Theorems (All 20 Articles) -/

/--
@provenance st_id="II-II.q105.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Inobedientia", "PeccatumMortale", "PeccatumVeniale", "Lex", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Formal disobedience (contemptus praecepti) is a mortal sin as severing charity and resisting divine ordination, whereas venial lapses fall praeter praeceptum, material transgressions are per accidens, and no one is bound to the impossible (IP-1051)."
-/
theorem thm_II_II_q105_a1 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1051_ordo_auctoritatis_et_contemptus_praecepti ∧
    M.inobedientiaFormalisEstPeccatumMortale ∧
    M.nemoTeneturAdImpossibileInPraeceptis ∧
    ¬ M.omnisTransgressioMaterialisEstFormalisInobedientia ∧
    M.lexPraecepti.estOrdinatioRationis ∧
    M.lexPraecepti.adBonumCommune ∧
    M.causalitasInobedientiaeFormalis = .perSe ∧
    M.causalitasTransgressionisMaterialis = .perAccidens ∧
    ¬ M.qualInobedientiaVenialis.simpliciter .transgressioMaterialis ∧
    M.qualInobedientiaVenialis.secundumQuid ratio_PraeterPraeceptum .transgressioMaterialis ∧
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨⟨h1, h2, h3, h4, _, h6, h7, h8, h9⟩, _⟩, _⟩
  have hBridge := M.ip.bridge_ip_1051_gradus_auctoritatis_et_causa hip1
  have hLex := hBridge.2.2 M.lexPraecepti h4
  exact ⟨hip1, h1, h2, h3, hLex.1, hLex.2, h6, h7, h8, h9, hBridge.2.1⟩

/--
@provenance st_id="II-II.q105.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Inobedientia", "GradusEntis", "ActusPurus", "Simpliciter"]
@english_summary "Disobedience is not simpliciter the most grievous of sins: its gravity scales twofold ex parte praecipientis and ex parte rei praeceptae, and direct contempt of God or of the commander surpasses bare contempt of the precept (IP-1051)."
-/
theorem thm_II_II_q105_a2 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1051_ordo_auctoritatis_et_contemptus_praecepti ∧
    M.gravitasInobedientiaeExPraecipientiEtRe ∧
    M.contemptusDeiDirectusEstGraviorInobedientia ∧
    ¬ M.inobedientiaEstSimpliciterGravissimumPeccatorum ∧
    M.gradusDeiPraecipientis = .actusPurusDeus ∧
    M.gradusHominisPraecipientis = .substantiaCompositaRationalis ∧
    (GradusEntis.actusPurusDeus ≠ GradusEntis.substantiaCompositaRationalis) := by
  rcases hB with ⟨⟨hip1, _⟩, ⟨_, ⟨h1, h2, h3, h4, h5⟩⟩, _⟩
  have hBridge := M.ip.bridge_ip_1051_gradus_auctoritatis_et_causa hip1
  exact ⟨hip1, h1, h2, h3, h4, h5, hBridge.1⟩

/--
@provenance st_id="II-II.q106.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratitudo", "Virtus", "Iustitia", "Ius", "IdemRe", "DifferensRatione"]
@english_summary "Thankfulness (gratia/gratitudo) is a special virtue distinct from religion, piety, observance, and commutative justice, grounded in a debitum morale owed to private benefactors (IP-1052)."
-/
theorem thm_II_II_q106_a1 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1052_reductio_ad_causam_et_debitum_gratitudinis ∧
    M.gratitudoEstVirtusSpecialisDistincta ∧
    M.debitumGratitudinisSecundumPrincipia .deusReligio ∧
    M.debitumGratitudinisSecundumPrincipia .parentesPietas ∧
    M.debitumGratitudinisSecundumPrincipia .dignitasObservantia ∧
    M.debitumGratitudinisSecundumPrincipia .benefactorGratitudo ∧
    ¬ M.gratitudoEstIdemCumIustitiaCommutativa ∧
    M.speciesIurisGratitudinis = .iusPaternum ∧
    M.distDebitumGratitudinis.idemRe (Ratio.mk "retributio") (Ratio.mk "retributio") ∧
    M.distDebitumGratitudinis.differensRatione (Ratio.mk "debitumLegale") (Ratio.mk "debitumMorale") ∧
    (SpeciesIuris.iusPaternum ≠ SpeciesIuris.iusPositivum) := by
  rcases hB with ⟨⟨_, hip2, _⟩, _, ⟨⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩, _⟩, _⟩
  have hBridge := M.ip.bridge_ip_1052_debitum_morale_et_singularia hip2
  exact ⟨hip2, h1, h2, h3, h4, h5, h6, h7, h8, h9, hBridge.1⟩

/--
@provenance st_id="II-II.q106.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratitudo", "Gratia", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q106.a2: simpliciter (ex parte doni) the innocent owes greater thanks for preservation from sin, whereas secundum quid (ex parte recipientis) the penitent owes greater gratitude for gratuitous pardon (IP-1052)."
-/
theorem thm_II_II_q106_a2 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1052_reductio_ad_causam_et_debitum_gratitudinis ∧
    M.innocensTeneturSimpliciterAdMaioresGratias ∧
    M.poenitensTeneturSecundumQuidAdMaioresGratias ∧
    ¬ M.poenitensSimpliciterExParteDoniMaiores ∧
    M.qualInnocensEtPoenitens.simpliciter .innocensEtPoenitens ∧
    M.qualInnocensEtPoenitens.secundumQuid ratio_ExParteRecipientis .innocensEtPoenitens := by
  rcases hB with ⟨⟨_, hip2, _⟩, _, ⟨_, ⟨h1, h2, h3, h4, h5⟩, _⟩, _⟩
  exact ⟨hip2, h1, h2, h3, h4, h5⟩

/--
@provenance st_id="II-II.q106.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratitudo", "Natura", "Iustitia"]
@english_summary "Every effect turns naturally to its cause; hence a beneficiary is bound to render proportionate gratitude, honor, and aid to every benefactor—including sinners insofar as the benefit is good, and superiors or inferiors alike (IP-1052)."
-/
theorem thm_II_II_q106_a3 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1052_reductio_ad_causam_et_debitum_gratitudinis ∧
    M.omnisEffectusConvertiturAdCausamInGratitudine ∧
    M.homoTeneturCuilibetBenefactoriProportionaliter ∧
    ¬ M.beneficiaPeccatorumExcluduntOmnemGratitudinem := by
  rcases hB with ⟨⟨_, hip2, _⟩, _, ⟨_, _, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip2, h1, h2, h3⟩

/--
@provenance st_id="II-II.q106.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratitudo", "Conveniens", "NecessariumAbsolute"]
@english_summary "Unlike legal debt, gratitude demands immediate inward acknowledgment (affectus) while outward repayment should await a convenient time fitting the benefactor's utility rather than hasty discharge (IP-1052)."
-/
theorem thm_II_II_q106_a4 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1052_reductio_ad_causam_et_debitum_gratitudinis ∧
    M.retributioExternaExpectatTempusOpportunum ∧
    M.recognitioAffectusStatimDebetur ∧
    ¬ M.retributioGratitudinisDebeturStatimUtLegale ∧
    M.ordoModalis.conveniens M.retributioExternaExpectatTempusOpportunum ∧
    M.ordoModalis.possibile M.retributioExternaExpectatTempusOpportunum ∧
    ¬ M.ordoModalis.necessariumAbsolute M.retributioExternaExpectatTempusOpportunum := by
  rcases hB with ⟨⟨_, hip2, _⟩, _, ⟨_, _, _, ⟨h1, h2, h3, h4, h5⟩, _⟩, _⟩
  exact ⟨hip2, h1, h2, h3, h4, M.ordoModalis.conv_impl_poss _ h4, h5⟩

/--
@provenance st_id="II-II.q106.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratitudo", "Intentio", "MediumRationis"]
@english_summary "Gratitude looks primarily to the benefactor's benevolent disposition (affectus dantis) rather than the bare material quantity of the deed, governing a debitum morale measured by equality of wills (IP-1052)."
-/
theorem thm_II_II_q106_a5 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1052_reductio_ad_causam_et_debitum_gratitudinis ∧
    M.mensuraGratitudinisRespicitAffectumDantis ∧
    M.mensuraGratitudinisNonSolaQuantitasRei ∧
    ¬ M.mensuraGratitudinisEstSolaAequalitasRei ∧
    M.mediumGratitudinis = .mediumRationis := by
  rcases hB with ⟨⟨_, hip2, _⟩, _, ⟨_, _, _, _, ⟨h1, h2, h3, h4⟩, _⟩, _⟩
  exact ⟨hip2, h1, h2, h3, h4⟩

/--
@provenance st_id="II-II.q106.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratitudo", "Iustitia"]
@english_summary "Gratitude inclines to repay something greater (maius) than the favor received, because a favor is given gratis and mere equal return lacks free benevolence on the recipient's part (IP-1052)."
-/
theorem thm_II_II_q106_a6 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1052_reductio_ad_causam_et_debitum_gratitudinis ∧
    M.retributioGratitudinisInclinatAdMaiusGratis ∧
    M.solaAequalitasNonServatRationemGratis ∧
    ¬ M.retributioGratitudinisProhibetQuidquidMaius := by
  rcases hB with ⟨⟨_, hip2, _⟩, _, ⟨_, _, _, _, _, ⟨h1, h2, h3⟩⟩, _⟩
  exact ⟨hip2, h1, h2, h3⟩

/--
@provenance st_id="II-II.q107.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ingratitudo", "Vitium", "Voluntarium"]
@english_summary "Ingratitude is always a sin as a failure against the moral debt of gratitude, except where sheer inability excuses external repayment while grateful affectus remains (IP-1053)."
-/
theorem thm_II_II_q107_a1 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1053_privatio_deficiens_et_ordo_destructionis ∧
    M.ingratitudoSemperEstPeccatum ∧
    M.impotentiaAbsolutaExcusatAbExternaRetributione ∧
    ¬ M.ingratitudoNumquamEstPeccatum := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, ⟨⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip3, h1, h2, h3⟩

/--
@provenance st_id="II-II.q107.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ingratitudo", "Vitium", "Virtus", "MediumRei", "MediumRationis"]
@english_summary "Ingratitude is a single special sin denominated by deficiency against the special virtue of gratitude, ordered across inverse degrees of destruction vs. generation (IP-1053)."
-/
theorem thm_II_II_q107_a2 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1053_privatio_deficiens_et_ordo_destructionis ∧
    M.ingratitudoEstPeccatumSpecialeExDeficientia ∧
    M.gradusIngratitudinisDistincti .negatioRetributionis ∧
    M.gradusIngratitudinisDistincti .negatioGratiarumActionis ∧
    M.gradusIngratitudinisDistincti .oblivioVelContemptusBeneficii ∧
    M.gradusIngratitudinisDistincti .malumProBono ∧
    ¬ M.ingratitudoEstVitiumGeneraleSineSpecie ∧
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, ⟨_, ⟨h1, h2, h3, h4, h5, h6⟩, _⟩, _⟩
  have hBridge := M.ip.bridge_ip_1053_privatio_et_gradus_ingratitudinis hip3
  exact ⟨hip3, h1, h2, h3, h4, h5, h6, hBridge.1⟩

/--
@provenance st_id="II-II.q107.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ingratitudo", "PeccatumMortale", "PeccatumVeniale", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q107.a3 (4 RES vs. 3 OBJ with RES_4 -> SC_1): ingratitude is not always mortal, since mere omission praeter caritatem is venial, becoming mortal through inward contempt or withholding strict necessities (IP-1053)."
-/
theorem thm_II_II_q107_a3 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1053_privatio_deficiens_et_ordo_destructionis ∧
    M.ingratitudoExContemptuVelInNecessitateMortalis ∧
    M.omissioLiberalisPraeterCaritatemEstVenialis ∧
    ¬ M.omnisIngratitudoSemperEstPeccatumMortale ∧
    ¬ M.qualIngratitudoMortalis.simpliciter .omissioRetributionis ∧
    M.qualIngratitudoMortalis.secundumQuid ratio_ExContemptuVelNecessitate .omissioRetributionis ∧
    (∃ P : QualifiedPred Ratio CausalitasModus,
      ¬ P.simpliciter (Ratio.mk "omissioRetributionisMortalis") ∧
      P.secundumQuid CausalitasModus.perAccidens (Ratio.mk "omissioRetributionisMortalis")) := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, ⟨_, _, ⟨h1, h2, h3, h4, h5⟩, _⟩, _⟩
  have hBridge := M.ip.bridge_ip_1053_privatio_et_gradus_ingratitudinis hip3
  exact ⟨hip3, h1, h2, h3, h4, h5, hBridge.2⟩

/--
@provenance st_id="II-II.q107.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ingratitudo", "Medicina", "Virtus"]
@english_summary "A benefactor acts as a kindly physician rather than a hasty punisher: favors should not immediately be withdrawn from the ungrateful, unless persisting kindness renders the recipient worse (IP-1053)."
-/
theorem thm_II_II_q107_a4 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1053_privatio_deficiens_et_ordo_destructionis ∧
    M.benefactorMedicusNonStatimSubtrahitBeneficia ∧
    M.subtrahunturBeneficiaSiIngratusFiatDeterior ∧
    ¬ M.beneficiaSemperStatimIngratoSubtrahenda := by
  rcases hB with ⟨⟨_, _, hip3, _⟩, _, _, ⟨_, _, _, ⟨h1, h2, h3⟩⟩, _⟩
  exact ⟨hip3, h1, h2, h3⟩

/--
@provenance st_id="II-II.q108.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vindicatio", "Poena", "Intentio", "ActusHumanus", "ActusHominis"]
@english_summary "Vengeance is lawful insofar as the avenger intends a due good (amendment, deterrence, justice, divine honor) under divine rank (minister Dei), and unlawful when driven by hatred or delight in another's evil (IP-1054)."
-/
theorem thm_II_II_q108_a1 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1054_inclinatio_irascibilis_et_poena_duplex ∧
    M.vindicatioLicitaPropterBonumIntentionem ∧
    M.vindicatioOrdinaturSubMinisterioDei ∧
    ¬ M.vindicatioExOdioVelDelectationeMaliEstLicita ∧
    M.actusVindicationis = .actusHumanus ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, _, ⟨⟨h1, h2, h3, h4⟩, _⟩, _⟩
  have hBridge := M.ip.bridge_ip_1054_poena_et_medicina_distinguo hip4
  exact ⟨hip4, h1, h2, h3, h4, hBridge.1⟩

/--
@provenance st_id="II-II.q108.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vindicatio", "Virtus", "Natura", "MediumRationis"]
@english_summary "Because natural aptitude for virtue includes the irascible appetite resisting harm, vengeance is a special moral virtue observing the rational mean between cruelty and remissness (IP-1054)."
-/
theorem thm_II_II_q108_a2 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1054_inclinatio_irascibilis_et_poena_duplex ∧
    M.vindicatioEstVirtusSpecialisMediumIrascibilis ∧
    M.vindicatioOpponiturCrudelitatiEtRemissioni ∧
    ¬ M.vindicatioEstSemperVitiumContraNaturam ∧
    M.mediumVindicationis = .mediumRationis := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, _, ⟨_, ⟨h1, h2, h3, h4⟩, _⟩, _⟩
  exact ⟨hip4, h1, h2, h3, h4⟩

/--
@provenance st_id="II-II.q108.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vindicatio", "Poena"]
@english_summary "Vengeance is rightly wrought by customary human punishments depriving sinners of cherished temporal goods, since fear of losing those goods restrains the non-virtuous from evil (IP-1054)."
-/
theorem thm_II_II_q108_a3 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1054_inclinatio_irascibilis_et_poena_duplex ∧
    M.vindicatioPerPoenasConsuetasBonorumTemporalium ∧
    M.timorAmittendiBonaTemporaliaCohibetMalos ∧
    ¬ M.poenaeConsuetaeHumanaeSuntSemperIllicitae := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, _, ⟨_, _, ⟨h1, h2, h3⟩, _⟩, _⟩
  exact ⟨hip4, h1, h2, h3⟩

/--
@provenance st_id="II-II.q108.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vindicatio", "Poena", "Medicina", "Voluntarium", "IdemRe", "DifferensRatione", "Simpliciter", "SecundumQuid"]
@english_summary "Punishment sub ratione poenae requires voluntary guilt (including original sin and fear-mixed acts), whereas sub ratione medicinae lesser temporal penalties can touch persons without personal fault, though human courts may never inflict poena inflictiva on the innocent (IP-1054)."
-/
theorem thm_II_II_q108_a4 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1054_inclinatio_irascibilis_et_poena_duplex ∧
    M.poenaRetributivaRequiritCulpamVoluntariam ∧
    M.poenaMedicinalisPotestInfligiSineCulpaPersonali ∧
    ¬ M.iudexHumanusLicitePunitInnocentesInflictive ∧
    M.distPoenaEtMedicina.idemRe (Ratio.mk "malumPoenae") (Ratio.mk "malumPoenae") ∧
    M.distPoenaEtMedicina.differensRatione (Ratio.mk "ratioPoenae") (Ratio.mk "ratioMedicinae") ∧
    ¬ M.qualPoenaInvoluntaria.simpliciter .poenaEtMedicina ∧
    M.qualPoenaInvoluntaria.secundumQuid ratio_SubRationeMedicinae .poenaEtMedicina := by
  rcases hB with ⟨⟨_, _, _, hip4, _⟩, _, _, _, ⟨_, _, _, ⟨h1, h2, h3, h4, h5, h6, h7⟩⟩, _⟩
  have hBridge := M.ip.bridge_ip_1054_poena_et_medicina_distinguo hip4
  have hDist := hBridge.2.2 M.qualPoenaInvoluntaria .poenaEtMedicina ratio_SubRationeMedicinae h6 h7
  exact ⟨hip4, h1, h2, h3, h4, h5, hDist.1, hDist.2⟩

/--
@provenance st_id="II-II.q109.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Veritas", "Virtus", "QuoadSe", "QuoadNos"]
@english_summary "Truthfulness (veritas) as a moral habit duly ordering external words and deeds to the things signified about oneself is a virtue, observing a twofold mean of equality and due circumstance (IP-1055)."
-/
theorem thm_II_II_q109_a1 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1055_convertibilitas_rationum_et_medium_signorum ∧
    M.veritasSignorumOrdinansDictaEtFactaEstVirtus ∧
    M.veritasObservatMediumAequalitatisEtCircumstantiae ∧
    ¬ M.veritasSignorumEstTantumPassioNonVirtus ∧
    M.statusVeritatisSignorum.quoadSe ∧
    ¬ M.statusVeritatisSignorum.quoadNos := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, _, ⟨⟨h1, h2, h3, h4, h5⟩, _⟩, _⟩
  exact ⟨hip5, h1, h2, h3, h4, h5⟩

/--
@provenance st_id="II-II.q109.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Veritas", "Virtus", "IdemRe", "DifferensRatione"]
@english_summary "Truthfulness is a special virtue distinct from veritas doctrinae, veritas vitae, and veritas iustitiae: though verum and bonum coincide secundum suppositum, they differ secundum rationem (IP-1055)."
-/
theorem thm_II_II_q109_a2 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1055_convertibilitas_rationum_et_medium_signorum ∧
    M.veritasEstVirtusSpecialisDistincta ∧
    M.speciesVeritatisDistinctae .veritasDoctrinae ∧
    M.speciesVeritatisDistinctae .veritasVitae ∧
    M.speciesVeritatisDistinctae .veritasIustitiae ∧
    M.speciesVeritatisDistinctae .veritasVirtusSpecialis ∧
    ¬ M.verumEtBonumIdenticaSecundumRationem ∧
    M.distVerumEtBonum.idemRe (Ratio.mk "verumEtBonumSupposito") (Ratio.mk "verumEtBonumSupposito") ∧
    M.distVerumEtBonum.differensRatione (Ratio.mk "ratioVeri") (Ratio.mk "ratioBoni") := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, _, ⟨_, ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩, _⟩, _⟩
  exact ⟨hip5, h1, h2, h3, h4, h5, h6, h7, h8⟩

/--
@provenance st_id="II-II.q109.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Veritas", "Iustitia", "Simpliciter", "SecundumQuid"]
@english_summary "Because man is a social animal unable to live in society without mutual trust, truthfulness is annexed to justice as a potential part via a debitum morale of equity, falling short of strict debitum legale (IP-1055)."
-/
theorem thm_II_II_q109_a3 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1055_convertibilitas_rationum_et_medium_signorum ∧
    M.veritasAnnexaIustitiaePerDebitumMorale ∧
    M.societasHumanaIndigetMutuaVeracitate ∧
    ¬ M.veritasEstParsIustitiaeExDebitoLegaliStricto ∧
    ¬ M.qualVeritasDebitum.simpliciter .veritasSignorum ∧
    M.qualVeritasDebitum.secundumQuid ratio_DebitumMoraleHonestatis .veritasSignorum := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, _, ⟨_, _, ⟨h1, h2, h3, h4, h5⟩, _⟩, _⟩
  exact ⟨hip5, h1, h2, h3, h4, h5⟩

/--
@provenance st_id="II-II.q109.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Veritas", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective Disputatio theorem for II-II.q109.a4: truthfulness never permits false denial (irony), yet prudently inclines toward modest concealment of one's greatness rather than boasting (IP-1055)."
-/
theorem thm_II_II_q109_a4 (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.ip.ip_1055_convertibilitas_rationum_et_medium_signorum ∧
    M.veritasPrudenterInclinatAdMinusSineMendacio ∧
    M.falsaNegatioPerIroniamEstVitiosa ∧
    ¬ M.iactantiaMaiorEstVirtuteVeritatis ∧
    ¬ M.qualDeclinatioAdMinus.simpliciter .declinatioAdMinus ∧
    M.qualDeclinatioAdMinus.secundumQuid ratio_ModestaOccultatio .declinatioAdMinus := by
  rcases hB with ⟨⟨_, _, _, _, hip5⟩, _, _, _, _, ⟨_, _, _, ⟨h1, h2, h3, h4, h5⟩⟩, _⟩
  exact ⟨hip5, h1, h2, h3, h4, h5⟩

/-! ### Non-Bijective *Disputatio* Landmark Theorems (All Three Flagged Articles) -/

/--
@provenance st_id="II-II.q106.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratitudo", "Gratia"]
@english_summary "Non-bijective Disputatio theorem for II-II.q106.a2 certifying 3 OBJ, 1 SC, 0 RES with DirectRespondeo covering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q106_a2_non_bijective
    (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q106_a2 ∧
    M.numObiectiones id_II_II_q106_a2 = 3 ∧
    M.numSedContra id_II_II_q106_a2 = 1 ∧
    M.numResponsiones id_II_II_q106_a2 = 0 ∧
    M.numResponsiones id_II_II_q106_a2 < M.numObiectiones id_II_II_q106_a2 ∧
    M.directeResponsus id_II_II_q106_a2 1 ∧
    M.directeResponsus id_II_II_q106_a2 2 ∧
    M.directeResponsus id_II_II_q106_a2 3 := by
  rcases hB with ⟨_, _, _, _, _, _, ⟨_, _, _, ⟨hNB, hObj, hSC, hRes, hD1, hD2, hD3⟩, _⟩⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hD1, hD2, hD3⟩
  omega

/--
@provenance st_id="II-II.q107.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ingratitudo", "PeccatumMortale", "PeccatumVeniale"]
@english_summary "Non-bijective Disputatio theorem for II-II.q107.a3 certifying 3 OBJ, 1 SC, 4 RES with RES_1..3 refuting OBJ_1..3 and RES_4 qualifying SC_1 (QUALIFIED_SED_CONTRA)."
-/
theorem disputatio_II_II_q107_a3_non_bijective
    (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q107_a3 ∧
    M.numObiectiones id_II_II_q107_a3 = 3 ∧
    M.numSedContra id_II_II_q107_a3 = 1 ∧
    M.numResponsiones id_II_II_q107_a3 = 4 ∧
    M.numObiectiones id_II_II_q107_a3 < M.numResponsiones id_II_II_q107_a3 ∧
    M.resolvit id_II_II_q107_a3 1 1 .refutedPremise ∧
    M.resolvit id_II_II_q107_a3 2 2 .refutedPremise ∧
    M.resolvit id_II_II_q107_a3 3 3 .refutedPremise ∧
    M.resolvitSedContra id_II_II_q107_a3 4 1 .qualifiedSedContra := by
  rcases hB with ⟨_, _, _, _, _, _, ⟨_, _, _, _, _, _, _, _, _, _, ⟨hNB, hObj, hSC, hRes, hR1, hR2, hR3, hSC4⟩, _⟩⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hR1, hR2, hR3, hSC4⟩
  omega

/--
@provenance st_id="II-II.q109.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Veritas", "Virtus"]
@english_summary "Non-bijective Disputatio theorem for II-II.q109.a4 certifying 3 OBJ, 1 SC, 0 RES with DirectRespondeo covering OBJ_1, OBJ_2, and OBJ_3."
-/
theorem disputatio_II_II_q109_a4_non_bijective
    (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q109_a4 ∧
    M.numObiectiones id_II_II_q109_a4 = 3 ∧
    M.numSedContra id_II_II_q109_a4 = 1 ∧
    M.numResponsiones id_II_II_q109_a4 = 0 ∧
    M.numResponsiones id_II_II_q109_a4 < M.numObiectiones id_II_II_q109_a4 ∧
    M.directeResponsus id_II_II_q109_a4 1 ∧
    M.directeResponsus id_II_II_q109_a4 2 ∧
    M.directeResponsus id_II_II_q109_a4 3 := by
  rcases hB with ⟨_, _, _, _, _, _, ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, ⟨hNB, hObj, hSC, hRes, hD1, hD2, hD3⟩⟩⟩
  refine ⟨hNB, hObj, hSC, hRes, ?_, hD1, hD2, hD3⟩
  omega

/--
@provenance st_id="II-II.q109.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Gratitudo", "Ingratitudo", "Veritas"]
@english_summary "Summary theorem certifying all three non-bijective Disputatio articles across II_II_Q105_Q109_DeIustitia (II-II.q106.a2, II-II.q107.a3, II-II.q109.a4)."
-/
theorem disputatio_all_non_bijective_landmarks
    (M : II_II_Q105_Q109_DeIustitiaState) (hB : RespondeoBody M) :
    M.estArticulusNonBijectivus id_II_II_q106_a2 ∧
    M.estArticulusNonBijectivus id_II_II_q107_a3 ∧
    M.estArticulusNonBijectivus id_II_II_q109_a4 :=
  ⟨(disputatio_II_II_q106_a2_non_bijective M hB).1,
   (disputatio_II_II_q107_a3_non_bijective M hB).1,
   (disputatio_II_II_q109_a4_non_bijective M hB).1⟩

/-! ### Constructive Consistency, Non-Vacuity, and Physics-Invariance Checks -/

/-- Canonical Ω₀ witness satisfying `RespondeoBody` for Verifier instantiation and mutant flipping. -/
private def canonicalWitness : II_II_Q105_Q109_DeIustitiaState where
  ip := defaultIP
  ordoModalis := {
    necessariumAbsolute := fun _ => False
    necessariumExSuppositione := fun p => p
    conveniens := fun p => p
    possibile := fun p => p
    abs_impl_supp := fun _ h => False.elim h
    supp_impl_poss := fun _ h => h
    conv_impl_poss := fun _ h => h
  }
  lexPraecepti := {
    estOrdinatioRationis := True
    adBonumCommune := True
    aCuraCommunitatis := True
    promulgatio := True
    praecipit := fun x => x = .inobedientiaFormalis
  }
  gradusDeiPraecipientis := .actusPurusDeus
  gradusHominisPraecipientis := .substantiaCompositaRationalis
  causalitasInobedientiaeFormalis := .perSe
  causalitasTransgressionisMaterialis := .perAccidens
  qualInobedientiaVenialis := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_PraeterPraeceptum ∧ x = .transgressioMaterialis
  }
  speciesIurisGratitudinis := .iusPaternum
  distDebitumGratitudinis := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualInnocensEtPoenitens := {
    simpliciter := fun x => x = .innocensEtPoenitens
    secundumQuid := fun r x =>
      r = ratio_ExParteRecipientis ∧ x = .innocensEtPoenitens
  }
  mediumGratitudinis := .mediumRationis
  qualIngratitudoMortalis := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_ExContemptuVelNecessitate ∧ x = .omissioRetributionis
  }
  actusVindicationis := .actusHumanus
  mediumVindicationis := .mediumRationis
  distPoenaEtMedicina := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  qualPoenaInvoluntaria := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_SubRationeMedicinae ∧ x = .poenaEtMedicina
  }
  distVerumEtBonum := {
    idemRe := fun a b => a = b
    differensRatione := fun a b => a ≠ b
  }
  statusVeritatisSignorum := {
    quoadSe := True
    quoadNos := False
  }
  qualVeritasDebitum := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_DebitumMoraleHonestatis ∧ x = .veritasSignorum
  }
  qualDeclinatioAdMinus := {
    simpliciter := fun _ => False
    secundumQuid := fun r x =>
      r = ratio_ModestaOccultatio ∧ x = .declinatioAdMinus
  }
  inobedientiaFormalisEstPeccatumMortale := True
  nemoTeneturAdImpossibileInPraeceptis := True
  omnisTransgressioMaterialisEstFormalisInobedientia := False
  gravitasInobedientiaeExPraecipientiEtRe := True
  contemptusDeiDirectusEstGraviorInobedientia := True
  inobedientiaEstSimpliciterGravissimumPeccatorum := False
  gratitudoEstVirtusSpecialisDistincta := True
  debitumGratitudinisSecundumPrincipia := fun _ => True
  gratitudoEstIdemCumIustitiaCommutativa := False
  innocensTeneturSimpliciterAdMaioresGratias := True
  poenitensTeneturSecundumQuidAdMaioresGratias := True
  poenitensSimpliciterExParteDoniMaiores := False
  omnisEffectusConvertiturAdCausamInGratitudine := True
  homoTeneturCuilibetBenefactoriProportionaliter := True
  beneficiaPeccatorumExcluduntOmnemGratitudinem := False
  retributioExternaExpectatTempusOpportunum := True
  recognitioAffectusStatimDebetur := True
  retributioGratitudinisDebeturStatimUtLegale := False
  mensuraGratitudinisRespicitAffectumDantis := True
  mensuraGratitudinisNonSolaQuantitasRei := True
  mensuraGratitudinisEstSolaAequalitasRei := False
  retributioGratitudinisInclinatAdMaiusGratis := True
  solaAequalitasNonServatRationemGratis := True
  retributioGratitudinisProhibetQuidquidMaius := False
  ingratitudoSemperEstPeccatum := True
  impotentiaAbsolutaExcusatAbExternaRetributione := True
  ingratitudoNumquamEstPeccatum := False
  ingratitudoEstPeccatumSpecialeExDeficientia := True
  gradusIngratitudinisDistincti := fun _ => True
  ingratitudoEstVitiumGeneraleSineSpecie := False
  ingratitudoExContemptuVelInNecessitateMortalis := True
  omissioLiberalisPraeterCaritatemEstVenialis := True
  omnisIngratitudoSemperEstPeccatumMortale := False
  benefactorMedicusNonStatimSubtrahitBeneficia := True
  subtrahunturBeneficiaSiIngratusFiatDeterior := True
  beneficiaSemperStatimIngratoSubtrahenda := False
  vindicatioLicitaPropterBonumIntentionem := True
  vindicatioOrdinaturSubMinisterioDei := True
  vindicatioExOdioVelDelectationeMaliEstLicita := False
  vindicatioEstVirtusSpecialisMediumIrascibilis := True
  vindicatioOpponiturCrudelitatiEtRemissioni := True
  vindicatioEstSemperVitiumContraNaturam := False
  vindicatioPerPoenasConsuetasBonorumTemporalium := True
  timorAmittendiBonaTemporaliaCohibetMalos := True
  poenaeConsuetaeHumanaeSuntSemperIllicitae := False
  poenaRetributivaRequiritCulpamVoluntariam := True
  poenaMedicinalisPotestInfligiSineCulpaPersonali := True
  iudexHumanusLicitePunitInnocentesInflictive := False
  veritasSignorumOrdinansDictaEtFactaEstVirtus := True
  veritasObservatMediumAequalitatisEtCircumstantiae := True
  veritasSignorumEstTantumPassioNonVirtus := False
  veritasEstVirtusSpecialisDistincta := True
  speciesVeritatisDistinctae := fun _ => True
  verumEtBonumIdenticaSecundumRationem := False
  veritasAnnexaIustitiaePerDebitumMorale := True
  societasHumanaIndigetMutuaVeracitate := True
  veritasEstParsIustitiaeExDebitoLegaliStricto := False
  veritasPrudenterInclinatAdMinusSineMendacio := True
  falsaNegatioPerIroniamEstVitiosa := True
  iactantiaMaiorEstVirtuteVeritatis := False
  numObiectiones := fun aid =>
    if aid = id_II_II_q106_a3 then 6
    else if aid = id_II_II_q108_a1 ∨ aid = id_II_II_q108_a4 then 5
    else if aid = id_II_II_q109_a2 then 4
    else 3
  numSedContra := fun _ => 1
  numResponsiones := fun aid =>
    if aid = id_II_II_q106_a3 then 6
    else if aid = id_II_II_q108_a1 ∨ aid = id_II_II_q108_a4 then 5
    else if aid = id_II_II_q107_a3 ∨ aid = id_II_II_q109_a2 then 4
    else if aid = id_II_II_q106_a2 ∨ aid = id_II_II_q109_a4 then 0
    else 3
  resolvit := fun aid res obj mode =>
    (aid = id_II_II_q105_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q105_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q106_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q106_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise) ∨ (res = 6 ∧ obj = 6 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q106_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q106_a5 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q106_a6 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q107_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q107_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q107_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q107_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q108_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q108_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q108_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q108_a4 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 5 ∧ obj = 5 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q109_a1 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid))) ∨
    (aid = id_II_II_q109_a2 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .distinguishedSecundumQuid) ∨ (res = 3 ∧ obj = 3 ∧ mode = .refutedPremise) ∨ (res = 4 ∧ obj = 4 ∧ mode = .refutedPremise))) ∨
    (aid = id_II_II_q109_a3 ∧ ((res = 1 ∧ obj = 1 ∧ mode = .refutedPremise) ∨ (res = 2 ∧ obj = 2 ∧ mode = .refutedPremise) ∨ (res = 3 ∧ obj = 3 ∧ mode = .distinguishedSecundumQuid)))
  resolvitSedContra := fun aid res sc mode =>
    aid = id_II_II_q107_a3 ∧ res = 4 ∧ sc = 1 ∧ mode = .qualifiedSedContra
  directeResponsus := fun aid obj =>
    (aid = id_II_II_q106_a2 ∨ aid = id_II_II_q109_a4) ∧ (obj = 1 ∨ obj = 2 ∨ obj = 3)
  estArticulusNonBijectivus := fun aid =>
    aid = id_II_II_q106_a2 ∨ aid = id_II_II_q107_a3 ∨ aid = id_II_II_q109_a4

/--
@provenance st_id="II-II.q109.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Inobedientia", "Gratitudo", "Ingratitudo", "Vindicatio", "Veritas"]
@english_summary "Constructive consistency proof certifying RespondeoBody is jointly satisfiable without axioms or PhysicalCosmology."
-/
theorem respondeoBody_satisfiable : ∃ M : II_II_Q105_Q109_DeIustitiaState, RespondeoBody M := by
  refine ⟨canonicalWitness, ?_⟩
  refine ⟨⟨defaultIP_1051_holds, defaultIP_1052_holds, defaultIP_1053_holds,
           defaultIP_1054_holds, defaultIP_1055_holds⟩, ?_⟩
  simp [body_q105, body_q106, body_q107, body_q108, body_q109, body_disputatio,
        canonicalWitness, estLexVera,
        disputatio_q105_a1, disputatio_q105_a2,
        disputatio_q106_a1, disputatio_q106_a2, disputatio_q106_a3,
        disputatio_q106_a4, disputatio_q106_a5, disputatio_q106_a6,
        disputatio_q107_a1, disputatio_q107_a2, disputatio_q107_a3, disputatio_q107_a4,
        disputatio_q108_a1, disputatio_q108_a2, disputatio_q108_a3, disputatio_q108_a4,
        disputatio_q109_a1, disputatio_q109_a2, disputatio_q109_a3, disputatio_q109_a4,
        id_II_II_q105_a1, id_II_II_q105_a2,
        id_II_II_q106_a1, id_II_II_q106_a2, id_II_II_q106_a3,
        id_II_II_q106_a4, id_II_II_q106_a5, id_II_II_q106_a6,
        id_II_II_q107_a1, id_II_II_q107_a2, id_II_II_q107_a3, id_II_II_q107_a4,
        id_II_II_q108_a1, id_II_II_q108_a2, id_II_II_q108_a3, id_II_II_q108_a4,
        id_II_II_q109_a1, id_II_II_q109_a2, id_II_II_q109_a3, id_II_II_q109_a4,
        ratio_PraeterPraeceptum, ratio_ExParteRecipientis, ratio_ExContemptuVelNecessitate,
        ratio_SubRationeMedicinae, ratio_DebitumMoraleHonestatis, ratio_ModestaOccultatio]

/--
@provenance st_id="II-II.q107.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Inobedientia", "Ingratitudo", "Vindicatio", "Veritas"]
@english_summary "Non-vacuity proof demonstrating representative counterfeit mutant states (claiming disobedience is simpliciter gravest, all ingratitude is mortal, human courts may inflictively punish the innocent, or boasting surpasses truthfulness) violate RespondeoBody."
-/
theorem respondeoBody_refutes_key_mutants :
    (∃ M : II_II_Q105_Q109_DeIustitiaState, M.inobedientiaEstSimpliciterGravissimumPeccatorum ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q105_Q109_DeIustitiaState, M.omnisIngratitudoSemperEstPeccatumMortale ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q105_Q109_DeIustitiaState, M.iudexHumanusLicitePunitInnocentesInflictive ∧ ¬ RespondeoBody M) ∧
    (∃ M : II_II_Q105_Q109_DeIustitiaState, M.iactantiaMaiorEstVirtuteVeritatis ∧ ¬ RespondeoBody M) := by
  refine ⟨⟨{ canonicalWitness with inobedientiaEstSimpliciterGravissimumPeccatorum := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with omnisIngratitudoSemperEstPeccatumMortale := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with iudexHumanusLicitePunitInnocentesInflictive := True }, trivial, ?_⟩,
          ⟨{ canonicalWitness with iactantiaMaiorEstVirtuteVeritatis := True }, trivial, ?_⟩⟩
  · intro hB
    exact (thm_II_II_q105_a2 _ hB).2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q107_a3 _ hB).2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q108_a4 _ hB).2.2.2.1 trivial
  · intro hB
    exact (thm_II_II_q109_a4 _ hB).2.2.2.1 trivial

/--
@provenance st_id="II-II.q108.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vindicatio", "Poena", "Medicina"]
@english_summary "Physics-invariance witness certifying RespondeoBody remains satisfiable even when 13th-century PhysicalCosmology (IP-PHYS-1051) fails under ModernDetachedCosmology."
-/
theorem respondeoBody_physics_invariant :
    (∃ M : II_II_Q105_Q109_DeIustitiaState, RespondeoBody M) ∧
    ¬ @PhysicalCosmologyPremisesII_II_Q105_Q109_DeIustitia.ip_phys_1051_incidental_natural_philosophy_framing
        ModernDetachedCosmology detachedPhysIP :=
  ⟨respondeoBody_satisfiable, ip_phys_1051_cosmology_sensitive.2⟩

end FormalSumma.Adjudicated.II_II_Q105_Q109_DeIustitia
