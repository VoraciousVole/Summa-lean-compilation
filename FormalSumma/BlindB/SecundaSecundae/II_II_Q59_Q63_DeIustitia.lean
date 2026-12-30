import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality

/-!
@provenance st_id="II-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Iniustitia", "Vitium", "BonumCommune", "Ius", "IusNaturale", "IusPositivum", "Lex", "IustitiaParticularis", "IustitiaDistributiva", "Persona", "Ratio", "Simpliciter", "Voluntarium", "Participatio", "Consilium", "Consensus", "Virtus", "Habitus", "Accidens", "PerSe", "PerAccidens", "PeccatumMortale", "Determinatio"]
@english_summary "BlindB pure specification-only formalization of ST II-II qq. 59-63 (De Iustitia: Injustice, Judgment, Parts of Justice, Restitution, and Respect of Persons), covering all 26 articles including all 6 non-bijective Disputatio structures."
-/

namespace FormalSumma.BlindB.II_II_Q59_Q63_DeIustitia

open FormalSumma.Kernel

/-- Logical register tag for this module (`S3_ACTION_LAW_VIRTUE`). -/
def regestumModuli : RegestumLogicum :=
  RegestumLogicum.S3_ACTION_LAW_VIRTUE

/-- Twofold division of injustice: general/legal vs. particular (`ST II-II, q. 59, a. 1`). -/
inductive SpeciesIniustitiae where
  | iniustitiaLegalis
  | iniustitiaParticularis
  deriving DecidableEq, Repr

/-- Two species of particular justice (`ST II-II, q. 61, a. 1`). -/
inductive SpeciesIustitiaeParticularis where
  | iustitiaCommutativa
  | iustitiaDistributiva
  deriving DecidableEq, Repr

/-- Mode of proportionality defining the mean of each species of justice (`ST II-II, q. 61, a. 2`). -/
inductive ModusProportionalitatis where
  | proportionalitasGeometrica
  | proportionalitasArithmetica
  deriving DecidableEq, Repr

/-- Exact equivalent restitution (*simplum*) vs. punitive multiplication (*multiplicatum*) (`ST II-II, q. 62, a. 3`). -/
inductive ModusRestitutionis where
  | simplumAequivalens
  | multiplicatumPoenale
  deriving DecidableEq, Repr

/-- Nine modes of cooperation inducing obligation to restitution (`ST II-II, q. 62, a. 7`). -/
inductive CausaCooperationis where
  | iussio
  | consilium
  | consensus
  | palpo
  | recursus
  | participatio
  | mutum
  | nonObstans
  | nonManifestans
  deriving DecidableEq, Repr

/-- Scholastic respects (*respectus*) governing `simpliciter` vs. `secundum quid` distinctions across qq. 59-63. -/
inductive RespectusIustitiae where
  | exHabitu
  | exActuTantum
  | exIgnorantiaVelPassione
  | exVoluntarioSimpliciter
  | exVoluntarioPerAccidens
  | exGenereActus
  | exParvitateMateriae
  | exImperfectioneActus
  | secundumIusNaturale
  | secundumIusPositivum
  | inCasuExceptoEpieikeia
  | secundumAequalitatemRei
  | secundumContrapassumAequivalens
  | secundumIndoleCausae
  | praeterCausam
  | exLiberalitatePropria
  | inGratiosisIdoneis
  | inOfficiisEcclesiasticis
  | propterVirtutemAutGradum
  | propterConditionemExtrinsecam
  | cumImpedimentoExcusante
  | inIudicioDeDubio
  deriving DecidableEq, Repr

/-- Relation type of a `Disputatio` reply to an objection. -/
inductive ModusResponsionis where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-- Directed edge linking response index `resIndex` to objection index `objIndex`. -/
structure DisputatioLink where
  resIndex : Nat
  objIndex : Nat
  modus    : ModusResponsionis
  deriving DecidableEq, Repr

/-- Explicit encoding for non-bijective many-to-many / `DirectResp` `Disputatio` graphs. -/
structure DisputatioNonBijectiva where
  numObj                : Nat
  numSc                 : Nat
  numRes                : Nat
  links                 : List DisputatioLink
  directResps           : List Nat
  sedContra             : Prop
  respondeo             : Prop
  obiectio              : Nat → Prop
  responsio             : Nat → Prop
  concessumSecundumQuid : Nat → Prop

/-- Soundness predicate enforcing that every reply and `DirectResp` resolves its mapped objections. -/
def disputatioValida (d : DisputatioNonBijectiva) : Prop :=
  d.sedContra ∧
  d.respondeo ∧
  (∀ l : DisputatioLink, l ∈ d.links →
    match l.modus with
    | ModusResponsionis.refutedPremise =>
        d.responsio l.resIndex ∧ (d.responsio l.resIndex → ¬ d.obiectio l.objIndex)
    | ModusResponsionis.distinguishedSecundumQuid =>
        d.responsio l.resIndex ∧
          (d.responsio l.resIndex → ¬ d.obiectio l.objIndex ∧ d.concessumSecundumQuid l.objIndex)
    | ModusResponsionis.directRespondeo =>
        d.respondeo → ¬ d.obiectio l.objIndex) ∧
  (∀ j : Nat, j ∈ d.directResps → d.respondeo → ¬ d.obiectio j)

/-- Pure specification interface over universe `U` for `ST II-II, qq. 59-63`. -/
structure SpecII_II_Q59_Q63_DeIustitia (U : Type) where
  -- Kernel-grounded common vocabulary
  articulusRegestum    : ArticulusId → RegestumLogicum
  estPersona           : U → Prop
  estActus             : U → Prop
  estRes               : U → Prop
  estHabitus           : U → Prop
  estBonumCommune      : U → Prop
  estBonumSpirituale   : U → Prop
  estHonor             : U → Prop
  estIudicium          : U → Prop
  estLexScripta        : U → Prop
  lexStruct            : U → Lex U
  relatioIuris         : RelatioIurisEtLegis U U
  derivatioLegis       : U → DerivatioLegis
  genusActus           : U → GenusActus
  mediumIustitiae      : SpeciesIustitiaeParticularis → MediumVirtutis
  ordoModalis          : OrdoModalis
  ratioDistinctio      : DistinctioReEtRatione Ratio
  naturaIustitiae      : Natura U
  ratioLegalis         : Ratio
  ratioParticularis    : Ratio
  -- Q59: De Iniustitia
  estVirtus                            : U → Prop
  estVitium                            : U → Prop
  estVitiumSpeciale                    : SpeciesIniustitiae → U → Prop
  estInaequalitasIniusta               : U → Prop
  estIniustitia                        : SpeciesIniustitiae → U → Prop
  estIniustus                          : QualifiedPred U RespectusIustitiae
  facitIniustum                        : U → U → Prop
  patiturIniustum                      : QualifiedPred (U × U) RespectusIustitiae
  estVoluntarium                       : U → U → Prop
  estNocumentum                        : U → Prop
  estPeccatumMortale                   : QualifiedPred U RespectusIustitiae
  estPeccatumVeniale                   : U → Prop
  causalitasActus                      : U → CausalitasModus
  habetParvitatemMateriae              : U → Prop
  habetImperfectionemActus             : U → Prop
  disp_q59_a1                          : DisputatioNonBijectiva
  -- Q60: De Iudicio
  estActusIustitiae                    : U → Prop
  estRectaDeterminatioIusti            : U → Prop
  estActusRationis                     : U → Prop
  estExInclinationeIustitiae           : U → Prop
  estExAuctoritatePraesidentis         : U → Prop
  estSecundumRectamRationemPrudentiae  : U → Prop
  estLicitum                           : U → Prop
  estIudiciumTemerarium                : U → Prop
  estIudiciumPerSuspicionem            : U → Prop
  estIudiciumDefinitivum               : U → Prop
  habetIndiciaSufficientia             : U → Prop
  estDubium                            : U → Prop
  interpretaturInMelioremPartem        : U → Prop
  estCautioPractica                    : U → Prop
  estContraIusNaturale                 : U → Prop
  deficitInCasuParticulari             : U → Prop
  iudicatSecundumLegemScriptam         : U → U → Prop
  iudicatSecundumIntentionemLegis      : U → U → Prop
  estUsurpatum                         : U → Prop
  estPerversum                         : U → Prop
  estSententiaObligans                 : U → Prop
  disp_q60_a5                          : DisputatioNonBijectiva
  -- Q61: De Partibus Iustitiae
  estIustitiaParticularis              : U → Prop
  estSpeciesIustitiae                  : SpeciesIustitiaeParticularis → U → Prop
  ordinatTotumAdPartem                 : U → Prop
  ordinatPartemAdPartem                : U → Prop
  proportionalitasSpeciei              : SpeciesIustitiaeParticularis → ModusProportionalitatis
  aequalitasProportionisRerumPersona   : U → Prop
  aequalitasReiAdRem                   : U → Prop
  estMateriaRemota                     : U → Prop
  estMateriaProxima                    : SpeciesIustitiaeParticularis → U → Prop
  estDistributioCommunium              : U → Prop
  estCommutatioVoluntaria              : U → Prop
  estCommutatioInvoluntaria            : U → Prop
  estContrapassum                      : QualifiedPred U RespectusIustitiae
  estIustum                            : QualifiedPred U RespectusIustitiae
  disp_q61_a3                          : DisputatioNonBijectiva
  -- Q62: De Restitutione
  estRestitutio                        : U → Prop
  restituitAequalitatemRei             : U → Prop
  estActusSpeciei                      : SpeciesIustitiaeParticularis → U → Prop
  estAblatumIniuste                    : U → Prop
  necessariumAdSalutem                 : U → Prop
  habetImpossibilitatemPhysicam        : U → Prop
  habetVoluntatemRestituendi           : U → Prop
  estModusRestitutionis                : U → ModusRestitutionis
  sequiturSententiamIudicis            : U → Prop
  estPoenaIudicialis                   : U → Prop
  estDamnumIllatum                     : U → U → Prop
  accepitRem                           : U → U → Prop
  teneturRestituere                    : U → U → Prop
  restituitEi                          : U → U → U → Prop
  estDominusLegitimus                  : U → U → Prop
  aQuoAcceptum                         : U → U → Prop
  reddeturCumNocumentoGravi            : U → U → Prop
  detinetRationeRei                    : U → U → Prop
  accepitRationeIniusta                : U → U → Prop
  cooperatioCausa                      : CausaCooperationis → U → U → Prop
  estCausaEfficaxDamni                 : U → U → Prop
  estObligatioPrincipalis              : U → U → Prop
  estObligatioSubsidiaria              : U → U → Prop
  alioPleneRestituente                 : U → U → Prop
  restituitStatim                      : U → U → Prop
  habetCausamExcusantemMoram           : U → U → Prop
  disp_q62_a3                          : DisputatioNonBijectiva
  disp_q62_a4                          : DisputatioNonBijectiva
  -- Q63: De Acceptione Personarum
  estAcceptioPersonarum                : U → Prop
  estPeccatum                          : U → Prop
  confertPropterCondImpertinentem      : U → Prop
  confertPropterMeritumAutCausam       : U → Prop
  confertExLiberalitatePropria         : U → Prop
  estDispensatioSpiritualium           : U → Prop
  estOfficiumEcclesiasticum            : U → Prop
  estSacramentumIdoneo                 : U → Prop
  praefertMinusDignum                  : U → Prop
  estExhibitioHonoris                  : U → Prop
  honorPropterExcellentiamDebitam      : U → Prop
  honorPropterConditionemExtrinsecam   : U → Prop
  estSententiaIudicialis               : U → Prop
  iudicatPropterPersonam               : U → Prop
  iudicatPropterCausam                 : U → Prop
  disp_q63_a3                          : DisputatioNonBijectiva

/-! ### Quaestio 59: De Iniustitia -/

/--
@provenance st_id="II-II.q59.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iniustitia", "Vitium", "BonumCommune", "IustitiaParticularis", "Habitus", "Ratio", "SecundumSe", "Virtus"]
@english_summary "Injustice is twofold: legal injustice (illegalitas) opposed to the common good as a general vice special in ratio, and particular injustice as a special vice opposed to particular justice concerning inequality; non-bijective Disputatio maps RES_1->OBJ_1, RES_2->OBJ_1..3, RES_3->OBJ_1..3 (all REFUTED_PREMISE)."
-/
def thesis_II_II_q59_a1 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q59.a1"⟩ = regestumModuli ∧
  S.ratioDistinctio.differensRatione S.ratioLegalis S.ratioParticularis ∧
  (∀ x : U, S.estIniustitia SpeciesIniustitiae.iniustitiaLegalis x →
    S.estVitium x ∧ ¬ S.estBonumCommune x) ∧
  (∀ x : U, S.estIniustitia SpeciesIniustitiae.iniustitiaParticularis x →
    S.estVitium x ∧ S.estVitiumSpeciale SpeciesIniustitiae.iniustitiaParticularis x ∧
    S.estInaequalitasIniusta x ∧ ¬ S.estVirtus x) ∧
  S.disp_q59_a1.numObj = 3 ∧
  S.disp_q59_a1.numSc = 1 ∧
  S.disp_q59_a1.numRes = 3 ∧
  S.disp_q59_a1.links =
    [ ⟨1, 1, ModusResponsionis.refutedPremise⟩
    , ⟨2, 1, ModusResponsionis.refutedPremise⟩
    , ⟨2, 2, ModusResponsionis.refutedPremise⟩
    , ⟨2, 3, ModusResponsionis.refutedPremise⟩
    , ⟨3, 1, ModusResponsionis.refutedPremise⟩
    , ⟨3, 2, ModusResponsionis.refutedPremise⟩
    , ⟨3, 3, ModusResponsionis.refutedPremise⟩ ] ∧
  S.disp_q59_a1.directResps = [] ∧
  disputatioValida S.disp_q59_a1

/--
@provenance st_id="II-II.q59.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iniustitia", "Habitus", "PerSe", "PerAccidens", "Accidens", "Simpliciter", "Voluntarium"]
@english_summary "A person is called unjust simpliciter from the habit of injustice; performing an unjust act without habit (through ignorance or passion) makes one unjust only per accidens or secundum quid, whereas deliberate voluntary unjust action manifests the unjust man per se."
-/
def thesis_II_II_q59_a2 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q59.a2"⟩ = regestumModuli ∧
  (∀ (p a : U), S.estPersona p → S.estActus a →
    (S.facitIniustum p a ∧ S.estHabitus a ∧ S.genusActus a = GenusActus.actusHumanus ∧ S.estVoluntarium p a →
      S.estIniustus.simpliciter p ∧ S.causalitasActus a = CausalitasModus.perSe) ∧
    (S.facitIniustum p a ∧ ¬ S.estHabitus a →
      S.estIniustus.secundumQuid RespectusIustitiae.exActuTantum p ∧
      S.causalitasActus a = CausalitasModus.perAccidens ∧
      ¬ (S.estIniustus.secundumQuid RespectusIustitiae.exIgnorantiaVelPassione p →
         S.estIniustus.simpliciter p)))

/--
@provenance st_id="II-II.q59.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iniustitia", "Voluntarium", "Simpliciter", "PerSe", "PerAccidens", "SecundumSe"]
@english_summary "No one can suffer injustice willingly per se and simpliciter because suffering injustice is essentially contrary to the will; one may suffer harm willingly or suffer injustice only per accidens or secundum quid."
-/
def thesis_II_II_q59_a3 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q59.a3"⟩ = regestumModuli ∧
  (∀ (p a : U), S.estPersona p → S.estActus a →
    (S.estVoluntarium p a → ¬ S.patiturIniustum.simpliciter (p, a)) ∧
    (S.patiturIniustum.simpliciter (p, a) → ¬ S.estVoluntarium p a) ∧
    (S.estNocumentum a ∧ S.estVoluntarium p a →
      ¬ S.patiturIniustum.simpliciter (p, a) ∧
      (S.patiturIniustum.secundumQuid RespectusIustitiae.exVoluntarioPerAccidens (p, a) →
       ¬ S.patiturIniustum.simpliciter (p, a))))

/--
@provenance st_id="II-II.q59.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iniustitia", "PeccatumMortale", "PerAccidens", "Simpliciter", "SecundumSe"]
@english_summary "Injustice is by its genus a mortal sin because it inflicts harm contrary to justice and charity; yet per accidens it can be venial either through parvity of matter or through imperfection of the act."
-/
def thesis_II_II_q59_a4 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q59.a4"⟩ = regestumModuli ∧
  (∀ x : U, S.estIniustitia SpeciesIniustitiae.iniustitiaParticularis x →
    S.estPeccatumMortale.secundumQuid RespectusIustitiae.exGenereActus x ∧
    ((¬ S.habetParvitatemMateriae x ∧ ¬ S.habetImperfectionemActus x) →
      S.estPeccatumMortale.simpliciter x) ∧
    ((S.habetParvitatemMateriae x ∨ S.habetImperfectionemActus x) →
      S.estPeccatumVeniale x ∧ ¬ S.estPeccatumMortale.simpliciter x))

/-! ### Quaestio 60: De Iudicio -/

/--
@provenance st_id="II-II.q60.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Ratio", "Habitus", "Virtus"]
@english_summary "Judgment denotes the right determination of what is just; although it is elicited by reason as a cognitive act, it proceeds from the inclination of the virtue of justice and is therefore properly an act of justice."
-/
def thesis_II_II_q60_a1 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q60.a1"⟩ = regestumModuli ∧
  (∀ j : U, S.estIudicium j →
    (S.estRectaDeterminatioIusti j ∧ S.estActusRationis j ∧ S.estExInclinationeIustitiae j) →
      S.estActusIustitiae j)

/--
@provenance st_id="II-II.q60.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ratio", "Lex", "Vitium"]
@english_summary "It is lawful to judge when three conditions concur: proceeding from the inclination of justice, exercised by public authority, and guided by the right reason of prudence; failing any condition renders judgment unlawful."
-/
def thesis_II_II_q60_a2 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q60.a2"⟩ = regestumModuli ∧
  (∀ j : U, S.estIudicium j →
    (S.estLicitum j ↔
      S.estExInclinationeIustitiae j ∧
      S.estExAuctoritatePraesidentis j ∧
      S.estSecundumRectamRationemPrudentiae j))

/--
@provenance st_id="II-II.q60.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Vitium", "Ratio", "Ius"]
@english_summary "Forming a definitive judgment from mere suspicion without sufficient indications is unlawful because it constitutes rash judgment contrary to justice and charity."
-/
def thesis_II_II_q60_a3 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q60.a3"⟩ = regestumModuli ∧
  (∀ j : U, S.estIudicium j →
    S.estIudiciumPerSuspicionem j →
    S.estIudiciumDefinitivum j →
    ¬ S.habetIndiciaSufficientia j →
      S.estIudiciumTemerarium j ∧ ¬ S.estLicitum j)

/--
@provenance st_id="II-II.q60.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ratio", "Simpliciter", "Persona"]
@english_summary "Doubts concerning a neighbor should be interpreted for the best absent sufficient proof to the contrary, while preserving practical caution as distinct from inward definitive condemnation."
-/
def thesis_II_II_q60_a4 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q60.a4"⟩ = regestumModuli ∧
  (∀ j : U, S.estIudicium j →
    S.estDubium j →
    ¬ S.habetIndiciaSufficientia j →
      S.interpretaturInMelioremPartem j ∧
      ¬ (S.estCautioPractica j → S.estIudiciumDefinitivum j))

/--
@provenance st_id="II-II.q60.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "Ius", "IusNaturale", "IusPositivum", "Determinatio", "Ratio"]
@english_summary "Judgment must normally follow written law containing natural right or positive determination, but never a written law contrary to natural right, and when a valid law fails in a particular case one judges by the legislator's intention (epieikeia); non-bijective Disputatio maps RES_1->OBJ_1 (DISTINGUISHED_SECUNDUM_QUID), RES_2->OBJ_2 (REFUTED_PREMISE), DirectResp:OBJ_3."
-/
def thesis_II_II_q60_a5 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q60.a5"⟩ = regestumModuli ∧
  (∀ (j l : U), S.estIudicium j → S.estLexScripta l →
    ((estLexVera (S.lexStruct l) ∧
      (S.relatioIuris.species l = SpeciesIuris.iusNaturale ∨
       (S.relatioIuris.species l = SpeciesIuris.iusPositivum ∧
        (S.derivatioLegis l = DerivatioLegis.conclusioExPrincipiis ∨
         S.derivatioLegis l = DerivatioLegis.determinatio))) ∧
      ¬ S.estContraIusNaturale l ∧
      ¬ S.deficitInCasuParticulari l) →
        S.iudicatSecundumLegemScriptam j l) ∧
    (S.estContraIusNaturale l →
      ¬ estLexVera (S.lexStruct l) ∧ ¬ S.iudicatSecundumLegemScriptam j l) ∧
    (estLexVera (S.lexStruct l) ∧ ¬ S.estContraIusNaturale l ∧ S.deficitInCasuParticulari l →
      S.iudicatSecundumIntentionemLegis j l)) ∧
  S.disp_q60_a5.numObj = 3 ∧
  S.disp_q60_a5.numSc = 1 ∧
  S.disp_q60_a5.numRes = 2 ∧
  S.disp_q60_a5.links =
    [ ⟨1, 1, ModusResponsionis.distinguishedSecundumQuid⟩
    , ⟨2, 2, ModusResponsionis.refutedPremise⟩ ] ∧
  S.disp_q60_a5.directResps = [3] ∧
  disputatioValida S.disp_q60_a5

/--
@provenance st_id="II-II.q60.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Lex", "BonumCommune", "Vitium", "Persona"]
@english_summary "A judgment usurped by one lacking public authority is perverse, unlawful, and fails to bind as a valid judicial sentence."
-/
def thesis_II_II_q60_a6 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q60.a6"⟩ = regestumModuli ∧
  (∀ j : U, S.estIudicium j →
    (S.estUsurpatum j ↔ ¬ S.estExAuctoritatePraesidentis j) ∧
    (S.estUsurpatum j → S.estPerversum j ∧ ¬ S.estLicitum j ∧ ¬ S.estSententiaObligans j))

/-! ### Quaestio 61: De Partibus Iustitiae -/

/--
@provenance st_id="II-II.q61.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "IustitiaDistributiva", "Iustitia", "Persona", "BonumCommune", "Virtus"]
@english_summary "Particular justice has exactly two species: distributive justice ordering the whole to parts, and commutative justice ordering one private part to another."
-/
def thesis_II_II_q61_a1 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q61.a1"⟩ = regestumModuli ∧
  (∀ x : U, S.estIustitiaParticularis x ↔
    S.estSpeciesIustitiae SpeciesIustitiaeParticularis.iustitiaDistributiva x ∨
    S.estSpeciesIustitiae SpeciesIustitiaeParticularis.iustitiaCommutativa x) ∧
  (∀ x : U, S.estSpeciesIustitiae SpeciesIustitiaeParticularis.iustitiaDistributiva x →
    S.ordinatTotumAdPartem x ∧ ¬ S.estSpeciesIustitiae SpeciesIustitiaeParticularis.iustitiaCommutativa x) ∧
  (∀ x : U, S.estSpeciesIustitiae SpeciesIustitiaeParticularis.iustitiaCommutativa x →
    S.ordinatPartemAdPartem x ∧ ¬ S.estSpeciesIustitiae SpeciesIustitiaeParticularis.iustitiaDistributiva x)

/--
@provenance st_id="II-II.q61.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaDistributiva", "IustitiaParticularis", "Ius", "Persona", "Ratio"]
@english_summary "Both distributive and commutative justice observe medium rei, but differently: distributive justice uses geometrical proportionality of things to persons, whereas commutative justice uses arithmetical equality from thing to thing."
-/
def thesis_II_II_q61_a2 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q61.a2"⟩ = regestumModuli ∧
  S.mediumIustitiae SpeciesIustitiaeParticularis.iustitiaDistributiva = MediumVirtutis.mediumRei ∧
  S.mediumIustitiae SpeciesIustitiaeParticularis.iustitiaCommutativa = MediumVirtutis.mediumRei ∧
  S.proportionalitasSpeciei SpeciesIustitiaeParticularis.iustitiaDistributiva =
    ModusProportionalitatis.proportionalitasGeometrica ∧
  S.proportionalitasSpeciei SpeciesIustitiaeParticularis.iustitiaCommutativa =
    ModusProportionalitatis.proportionalitasArithmetica ∧
  (∀ x : U, S.estSpeciesIustitiae SpeciesIustitiaeParticularis.iustitiaDistributiva x →
    S.aequalitasProportionisRerumPersona x) ∧
  (∀ x : U, S.estSpeciesIustitiae SpeciesIustitiaeParticularis.iustitiaCommutativa x →
    S.aequalitasReiAdRem x)

/--
@provenance st_id="II-II.q61.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaDistributiva", "IustitiaParticularis", "Persona", "BonumCommune", "Voluntarium"]
@english_summary "Both species share the same remote matter (external things, persons, and actions), yet differ in their proximate matter: distribution of common goods vs. voluntary and involuntary exchanges; non-bijective Disputatio has 0 separate RES with DirectResp:OBJ_1,OBJ_2,OBJ_3."
-/
def thesis_II_II_q61_a3 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q61.a3"⟩ = regestumModuli ∧
  (∀ m : U, S.estMateriaRemota m →
    (S.estMateriaProxima SpeciesIustitiaeParticularis.iustitiaDistributiva m →
      S.estDistributioCommunium m) ∧
    (S.estMateriaProxima SpeciesIustitiaeParticularis.iustitiaCommutativa m →
      S.estCommutatioVoluntaria m ∨ S.estCommutatioInvoluntaria m)) ∧
  (∃ m : U, S.estMateriaRemota m ∧
    S.estMateriaProxima SpeciesIustitiaeParticularis.iustitiaDistributiva m ∧
    ¬ S.estMateriaProxima SpeciesIustitiaeParticularis.iustitiaCommutativa m) ∧
  (∃ m : U, S.estMateriaRemota m ∧
    S.estMateriaProxima SpeciesIustitiaeParticularis.iustitiaCommutativa m ∧
    ¬ S.estMateriaProxima SpeciesIustitiaeParticularis.iustitiaDistributiva m) ∧
  S.disp_q61_a3.numObj = 3 ∧
  S.disp_q61_a3.numSc = 1 ∧
  S.disp_q61_a3.numRes = 0 ∧
  S.disp_q61_a3.links = [] ∧
  S.disp_q61_a3.directResps = [1, 2, 3] ∧
  disputatioValida S.disp_q61_a3

/--
@provenance st_id="II-II.q61.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Simpliciter", "Persona", "Ratio"]
@english_summary "The just is not simpliciter identical with strict retaliation (contrapassum), since neither distributive proportionality nor diverse voluntary and involuntary commutations reduce to bare sameness of suffering; only secundum quid does equivalent recompense express commutative justice."
-/
def thesis_II_II_q61_a4 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q61.a4"⟩ = regestumModuli ∧
  (∃ x : U, S.estIustum.simpliciter x ∧ ¬ S.estContrapassum.simpliciter x) ∧
  (∀ x : U,
    S.estContrapassum.secundumQuid RespectusIustitiae.secundumContrapassumAequivalens x →
    S.aequalitasReiAdRem x →
    S.estIustum.secundumQuid RespectusIustitiae.secundumAequalitatemRei x)

/-! ### Quaestio 62: De Restitutione -/

/--
@provenance st_id="II-II.q62.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaParticularis", "Iustitia", "Ius", "Virtus"]
@english_summary "Restitution re-establishes equality of thing to thing by returning what was unjustly taken, and is therefore properly an act of commutative justice rather than distributive justice."
-/
def thesis_II_II_q62_a1 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q62.a1"⟩ = regestumModuli ∧
  (∀ r : U, S.estRestitutio r →
    S.restituitAequalitatemRei r ∧
    S.estActusSpeciei SpeciesIustitiaeParticularis.iustitiaCommutativa r ∧
    ¬ S.estActusSpeciei SpeciesIustitiaeParticularis.iustitiaDistributiva r)

/--
@provenance st_id="II-II.q62.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Voluntarium", "PeccatumMortale", "Simpliciter"]
@english_summary "Restitution of what has been unjustly taken is necessary for salvation by suppositional necessity of precept; when actual return is physically impossible, the firm will and intention to restore suffices."
-/
def thesis_II_II_q62_a2 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q62.a2"⟩ = regestumModuli ∧
  (∀ r : U, S.estAblatumIniuste r →
    S.ordoModalis.necessariumExSuppositione (S.necessariumAdSalutem r) ∧
    (¬ S.habetImpossibilitatemPhysicam r → S.estRestitutio r → S.necessariumAdSalutem r) ∧
    (S.habetImpossibilitatemPhysicam r →
      (S.habetVoluntatemRestituendi r → S.necessariumAdSalutem r)))

/--
@provenance st_id="II-II.q62.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Lex", "Ratio"]
@english_summary "For commutative restitution itself it suffices to restore the exact amount taken (simplum); multiple restitution is a judicial penalty owed only after sentence; non-bijective Disputatio maps RES_1->OBJ_2 and RES_2->OBJ_3 (REFUTED_PREMISE), DirectResp:OBJ_1."
-/
def thesis_II_II_q62_a3 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q62.a3"⟩ = regestumModuli ∧
  (∀ r : U, S.estRestitutio r →
    (¬ S.sequiturSententiamIudicis r →
      S.estModusRestitutionis r = ModusRestitutionis.simplumAequivalens ∧ ¬ S.estPoenaIudicialis r) ∧
    (S.estModusRestitutionis r = ModusRestitutionis.multiplicatumPoenale →
      S.estPoenaIudicialis r ∧ S.sequiturSententiamIudicis r)) ∧
  S.disp_q62_a3.numObj = 3 ∧
  S.disp_q62_a3.numSc = 1 ∧
  S.disp_q62_a3.numRes = 2 ∧
  S.disp_q62_a3.links =
    [ ⟨1, 2, ModusResponsionis.refutedPremise⟩
    , ⟨2, 3, ModusResponsionis.refutedPremise⟩ ] ∧
  S.disp_q62_a3.directResps = [1] ∧
  disputatioValida S.disp_q62_a3

/--
@provenance st_id="II-II.q62.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Iniustitia", "Ius", "PerSe"]
@english_summary "A person is bound to restore not only what was received, but also loss unjustly inflicted even without receiving the thing; absent both receipt and unjust damage there is no obligation; non-bijective Disputatio maps RES_1->OBJ_3 (REFUTED_PREMISE), DirectResp:OBJ_1,OBJ_2."
-/
def thesis_II_II_q62_a4 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q62.a4"⟩ = regestumModuli ∧
  (∀ (p r : U), S.estPersona p → S.estRes r →
    (S.estDamnumIllatum p r ∧ ¬ S.accepitRem p r → S.teneturRestituere p r) ∧
    (¬ S.accepitRem p r ∧ ¬ S.estDamnumIllatum p r → ¬ S.teneturRestituere p r)) ∧
  S.disp_q62_a4.numObj = 3 ∧
  S.disp_q62_a4.numSc = 1 ∧
  S.disp_q62_a4.numRes = 1 ∧
  S.disp_q62_a4.links = [ ⟨1, 3, ModusResponsionis.refutedPremise⟩ ] ∧
  S.disp_q62_a4.directResps = [1, 2] ∧
  disputatioValida S.disp_q62_a4

/--
@provenance st_id="II-II.q62.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Ius", "Persona", "BonumCommune"]
@english_summary "Restitution is normally due to the rightful owner from whom the thing was taken, except when returning it directly would inflict grave harm or sin on the recipient or the community."
-/
def thesis_II_II_q62_a5 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q62.a5"⟩ = regestumModuli ∧
  (∀ (p q r : U), S.estPersona p → S.estPersona q → S.estRes r →
    (S.aQuoAcceptum r q ∧ S.estDominusLegitimus q r ∧ ¬ S.reddeturCumNocumentoGravi r q →
      S.restituitEi p r q) ∧
    (S.reddeturCumNocumentoGravi r q → ¬ S.restituitEi p r q))

/--
@provenance st_id="II-II.q62.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Iniustitia", "Ius", "PerSe"]
@english_summary "A taker or possessor is bound to restitution both by reason of holding another's thing (ratione rei) and by reason of unjust taking (ratione acceptionis iniustae), so either ground suffices to oblige restitution."
-/
def thesis_II_II_q62_a6 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q62.a6"⟩ = regestumModuli ∧
  (∀ (p r : U), S.estPersona p → S.estRes r →
    ((S.detinetRationeRei p r ∨ S.accepitRationeIniusta p r) → S.teneturRestituere p r))

/--
@provenance st_id="II-II.q62.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "Consensus", "Participatio", "Iustitia", "Iniustitia"]
@english_summary "Those who did not directly take the thing are still bound to restitution if they were an efficacious cause of loss through command, counsel, consent, flattery, harboring, participation, silence, non-obstruction, or non-disclosure; their obligation is subsidiary to the principal possessor and discharged in solidum once full restitution is made."
-/
def thesis_II_II_q62_a7 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q62.a7"⟩ = regestumModuli ∧
  (∀ (p r : U) (c : CausaCooperationis), S.estPersona p → S.estRes r →
    (S.cooperatioCausa c p r ∧ S.estCausaEfficaxDamni p r →
      (¬ S.alioPleneRestituente p r → S.teneturRestituere p r) ∧
      (¬ S.accepitRem p r → S.estObligatioSubsidiaria p r) ∧
      (S.accepitRem p r → S.estObligatioPrincipalis p r))) ∧
  (∀ (p r : U), S.alioPleneRestituente p r → ¬ S.detinetRationeRei p r → ¬ S.teneturRestituere p r)

/--
@provenance st_id="II-II.q62.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Iniustitia", "Ius", "Voluntarium"]
@english_summary "Because unjustly retaining another's property continues the injustice, one is bound to immediate restitution unless a legitimate excusing cause justifies delay."
-/
def thesis_II_II_q62_a8 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q62.a8"⟩ = regestumModuli ∧
  (∀ (p r : U), S.estPersona p → S.estRes r →
    S.teneturRestituere p r →
    (¬ S.habetCausamExcusantemMoram p r → S.restituitStatim p r))

/-! ### Quaestio 63: De Acceptione Personarum -/

/--
@provenance st_id="II-II.q63.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaDistributiva", "Persona", "Ratio", "Vitium", "Simpliciter"]
@english_summary "Respect of persons is a sin opposed to distributive justice whenever something is conferred out of regard for an unproportional personal condition rather than the proper cause; giving freely from one's own goods out of liberality is not respect of persons."
-/
def thesis_II_II_q63_a1 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q63.a1"⟩ = regestumModuli ∧
  (∀ x : U,
    (S.estAcceptioPersonarum x →
      S.estPeccatum x ∧ S.confertPropterCondImpertinentem x ∧ ¬ S.confertPropterMeritumAutCausam x) ∧
    (S.confertExLiberalitatePropria x → ¬ S.estAcceptioPersonarum x))

/--
@provenance st_id="II-II.q63.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["IustitiaDistributiva", "Persona", "BonumCommune", "Vitium"]
@english_summary "Respect of persons occurs in dispensing spiritual goods (such as ecclesiastical offices) when a less worthy candidate is preferred over a more worthy one for an improper cause, but not in conferring sacraments or gratuitous gifts to anyone suitably disposed."
-/
def thesis_II_II_q63_a2 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q63.a2"⟩ = regestumModuli ∧
  (∀ x : U, S.estDispensatioSpiritualium x →
    (S.estOfficiumEcclesiasticum x ∧ S.praefertMinusDignum x ∧ S.confertPropterCondImpertinentem x →
      S.estAcceptioPersonarum x ∧ S.estPeccatum x) ∧
    (S.estSacramentumIdoneo x → ¬ S.estAcceptioPersonarum x))

/--
@provenance st_id="II-II.q63.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Persona", "Virtus", "IustitiaDistributiva", "Ratio"]
@english_summary "Respect of persons occurs in showing honor when honor is paid solely for an extrinsic improper condition, not when rendered for genuine excellence, virtue, or fitting office; non-bijective Disputatio has 0 separate RES with DirectResp:OBJ_1,OBJ_2,OBJ_3."
-/
def thesis_II_II_q63_a3 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q63.a3"⟩ = regestumModuli ∧
  (∀ h : U, S.estExhibitioHonoris h →
    (S.honorPropterConditionemExtrinsecam h ∧ ¬ S.honorPropterExcellentiamDebitam h →
      S.estAcceptioPersonarum h ∧ S.estPeccatum h) ∧
    (S.honorPropterExcellentiamDebitam h ∧ ¬ S.honorPropterConditionemExtrinsecam h →
      ¬ S.estAcceptioPersonarum h)) ∧
  S.disp_q63_a3.numObj = 3 ∧
  S.disp_q63_a3.numSc = 1 ∧
  S.disp_q63_a3.numRes = 0 ∧
  S.disp_q63_a3.links = [] ∧
  S.disp_q63_a3.directResps = [1, 2, 3] ∧
  disputatioValida S.disp_q63_a3

/--
@provenance st_id="II-II.q63.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Persona", "Ius", "Vitium", "Ratio"]
@english_summary "Respect of persons occurs in judicial sentences whenever a judge decides out of regard for the person rather than the merits of the cause, corrupting the justice of the sentence."
-/
def thesis_II_II_q63_a4 {U : Type} (S : SpecII_II_Q59_Q63_DeIustitia U) : Prop :=
  S.articulusRegestum ⟨"II-II.q63.a4"⟩ = regestumModuli ∧
  (∀ j : U, S.estSententiaIudicialis j →
    (S.iudicatPropterPersonam j ∧ ¬ S.iudicatPropterCausam j →
      S.estAcceptioPersonarum j ∧ S.estPeccatum j ∧ S.estPerversum j) ∧
    (S.iudicatPropterCausam j ∧ ¬ S.iudicatPropterPersonam j →
      ¬ S.estAcceptioPersonarum j))

end FormalSumma.BlindB.II_II_Q59_Q63_DeIustitia
