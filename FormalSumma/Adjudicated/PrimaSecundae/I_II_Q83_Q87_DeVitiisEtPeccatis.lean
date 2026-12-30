import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.ImplicitPremises.I_II_Q83_Q87_DeVitiisEtPeccatis

/-!
@provenance st_id="I-II.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Natura", "Ratio", "Habitus", "Vitium", "PerSe", "Possibile", "Iustitia", "Ens", "PeccatumMortale", "Accidens", "PerAccidens", "Beatitudo", "Virtus", "Motus", "UltimusFinis", "Simpliciter", "SecundumQuid"]
@english_summary "Adjudicated Stage 2 formalization of Summa Theologiae Prima Secundae, Questions 83-87 (I_II_Q83_Q87_DeVitiisEtPeccatis, 24 articles): Subject of Original Sin (q. 83), Sin as Cause of Another Sin and the Seven Capital Vices (q. 84), Corruption of the Good of Nature (q. 85), Stain on the Soul (q. 86), and Debt of Punishment (q. 87). Imports Kernel interfaces and ImplicitPremisesI_II_Q83_Q87_DeVitiisEtPeccatis (IP-0831..IP-0835), explicitly models all 5 non-bijective Disputatio articles (I-II.q84.a2, I-II.q85.a4, I-II.q85.a6, I-II.q87.a2, I-II.q87.a5), and exposes open Prop fields for mutant verification."
-/

namespace FormalSumma.Adjudicated.I_II_Q83_Q87_DeVitiisEtPeccatis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q83_Q87_DeVitiisEtPeccatis

/-! ## Adjudicated Cluster Vocabulary -/

/-- Way original sin is present in Adam, bodily semen, soul, or flesh (`ST I-II, q. 83, a. 1`). -/
inductive ModusInessendiPeccatiOriginalis where
  | causaPrincipalisInAdam
  | causaInstrumentalisInSemine
  | subiectumCulpaeInAnima
  | subiectumCulpaeInCarne
  | subiectumPoenaeInCarne
  deriving DecidableEq, Repr

/-- Parts and powers of the soul considered as subject or infected instrument of original sin (`ST I-II, q. 83, aa. 2-4`). -/
inductive ParsAnimaeSubiectum where
  | essentiaAnimae
  | potentiaVoluntatis
  | potentiaGenerativa
  | visConcupiscibilis
  | sensusTactus
  | intellectus
  | visus
  deriving DecidableEq, Repr

/-- Twofold order in voluntary acts: intention of the end vs. execution via means (`ST I-II, q. 84, a. 2`). -/
inductive OrdoActusVoluntarii where
  | ordoIntentionisExFine
  | ordoExecutionisExMedio
  deriving DecidableEq, Repr

/-- Sense of *capitale* in moral theology: directive final-cause principle vs. capital punishment (`ST I-II, q. 84, a. 3`). -/
inductive SensumCapitalis where
  | principiumDirectivumFinis
  | poenaCapitis
  deriving DecidableEq, Repr

/-- The seven capital vices (`ST I-II, q. 84, a. 4`). -/
inductive SeptemVitiaCapitalia where
  | inanisGloria
  | gula
  | luxuria
  | avaritia
  | acedia
  | invidia
  | ira
  deriving DecidableEq, Repr

/-- The threefold good of human nature (`ST I-II, q. 85, a. 1`). -/
inductive TriplexBonumNaturae where
  | principiaConstitutivaEtProprietates
  | inclinatioNaturalisAdVirtutem
  | donumOriginalisIustitiae
  deriving DecidableEq, Repr

/-- Respectus distinguishing diminution *ex parte termini* from preservation *ex parte radicis* (`ST I-II, q. 85, a. 2`). -/
inductive RespectusDiminutionis where
  | exParteTerminiPerImpedimentum
  | exParteRadicisRationalis
  deriving DecidableEq, Repr

/-- The four wounds of human nature consequent upon sin (`ST I-II, q. 85, a. 3`). -/
inductive QuattuorVulneraNaturae where
  | ignorantiaInRatione
  | malitiaInVoluntate
  | infirmitasInIrascibili
  | concupiscentiaInConcupiscibili
  deriving DecidableEq, Repr

/-- Four grades of created good possessing mode, species, and order (`ST I-II, q. 85, a. 4`). -/
inductive GradusBoniModusSpeciesOrdo where
  | substantiaNaturae
  | inclinatioNaturalis
  | virtusEtGratia
  | ipseActusOrdinatus
  deriving DecidableEq, Repr

/-- Respectus under which bodily corruptibility and death are considered natural or penal (`ST I-II, q. 85, a. 6`). -/
inductive RespectusCorruptibilitatisHominis where
  | secundumNaturamParticularem
  | secundumFormamRationalemIncorruptibilem
  | secundumNaturamMateriaeExContrariis
  deriving DecidableEq, Repr

/-- Ontological status of the stain of sin (*macula peccati*) (`ST I-II, q. 86, a. 1`). -/
inductive AspectusMaculae where
  | quidPositivumUtHabitusVelDispositio
  | puraPrivatioSineOrdineAdCausam
  | privatioNitorisInOrdineAdCausam
  deriving DecidableEq, Repr

/-- The three orders violated by sin and corresponding threefold punishment (`ST I-II, q. 87, a. 1`). -/
inductive TriplexOrdoPoenae where
  | ordoPropriaeRationis
  | ordoGubernationisHumanae
  | ordoDiviniRegiminis
  deriving DecidableEq, Repr

/-- Ways one sin may be related as punishment of another (`ST I-II, q. 87, a. 2`). -/
inductive ModusPoenaeExPeccato where
  | perSeExVoluntate
  | perAccidensPerRemotionemGratiae
  | perAccidensExSubstantiaActus
  | perAccidensExParteEffectus
  deriving DecidableEq, Repr

/-- Dual aspect of eternal punishment corresponding to aversion and conversion (`ST I-II, q. 87, a. 4`). -/
inductive AspectusPoenaeAeternae where
  | poenaDamniInfinitaExAversione
  | poenaSensusFinitaExConversione
  deriving DecidableEq, Repr

/-- Classification of punishment as simple, satisfactory, medicinal, or spiritual (`ST I-II, q. 87, aa. 6-8`). -/
inductive SpeciesPoenae where
  | poenaSimpliciterContraVoluntatem
  | poenaSatisfactoriaVoluntaria
  | poenaMedicinalisInBonisTemporalibus
  | poenaSpiritualisInBonisAnimae
  deriving DecidableEq, Repr

/-- Structural loci within an article's Scholastic *Disputatio* (including multi-SC and direct Respondeo resolution). -/
inductive LocusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | obj5
  | sc1
  | sc2
  | sc3
  | respondeo
  | res1
  | res2
  | res3
  | res4
  | res5
  deriving DecidableEq, Repr

/-- Dialectical relation tagging each many-to-many *Disputatio* edge. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | directRespondeo
  deriving DecidableEq, Repr

/-! ## Canonical Adjudicated State -/

/--
Open, universe-free carrier state for cluster `I_II_Q83_Q87_DeVitiisEtPeccatis`.
Every doctrinal thesis is exposed as an independent `Prop` field (or Kernel `Prop`-valued
predicate) alongside `ip : ImplicitPremisesI_II_Q83_Q87_DeVitiisEtPeccatis`, enabling
faithful instantiation over `Ω₀` and single-field counterfactual mutant refutation.
-/
structure I_II_Q83_Q87_DeVitiisEtPeccatisState where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-0831`..`IP-0835`). -/
  ip : ImplicitPremisesI_II_Q83_Q87_DeVitiisEtPeccatis
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Q83 aa. 1-4: Subject of original sin
  modusInessendiOriginalis                         : ModusInessendiPeccatiOriginalis → Prop
  caroSubiectumOriginalis                          : QualifiedPred Unit ModusInessendiPeccatiOriginalis
  subiectumInAnimaEstEssentiaPerOriginem           : Prop
  essentiaAnimaeSubiectumAntePotentias             : Prop
  potentiaeSuntSubiectaPeccatorumPersonalium       : Prop
  voluntasPrimoInficiturInclinandoAdActum          : Prop
  intellectusPraeceditObiectiveVoluntasMotivo      : Prop
  potentiaSpecialiterInfecta                       : ParsAnimaeSubiectum → Prop
  -- Q84 aa. 1-4: Sin as cause of another sin and capital vices
  cupiditasEstRadixOmniumPeccatorumUtInPluribus    : Prop
  cupiditasEstRadixNonExNecessitate                : Prop
  caritasEstRadixVirtutum                          : Prop
  superbiaEstInitiumOmnisPeccatiInIntentione       : Prop
  distinctioIntentionisEtExecutionis               : DistinctioReEtRatione OrdoActusVoluntarii
  superbiaEtAmorSuiCoinciduntInFine                : Prop
  vitiumCapitaleSecundumSensum                     : SensumCapitalis → Prop
  aliaVitiaSpecialiaPraeterSuperbiamEtAvaritiamSuntCapitalia : Prop
  estVitiumCapitale                                : SeptemVitiaCapitalia → Prop
  superbiaEstReginaNonEnumerataInterSeptem         : Prop
  -- Q85 aa. 1-6: Corruption of the good of nature
  bonumNaturaeDiminuitur                           : TriplexBonumNaturae → Prop
  bonumNaturaeTotaliterAblatum                     : TriplexBonumNaturae → Prop
  inclinatioAdVirtutemDiminuibilis                 : QualifiedPred Unit RespectusDiminutionis
  radixRationalisManetEtiamInDamnatis              : Prop
  vulnusNaturaeConsequens                          : QuattuorVulneraNaturae → Prop
  modusSpeciesOrdoPrivatur                         : GradusBoniModusSpeciesOrdo → Prop
  modusSpeciesOrdoDiminuitur                       : GradusBoniModusSpeciesOrdo → Prop
  privatioModiSpecieiOrdinisActusEstPeccatum       : Prop
  morsEtDefectusCorporalesEffectusPerAccidens      : Prop
  morsEtDefectusCorporalesEffectusPerSe            : Prop
  morsEstPoenaOriginalisRemovensProhibens          : Prop
  corruptibilitasHominis                           : RespectusCorruptibilitatisHominis → Prop
  iustitiaOriginalisSupplevitDefectumMateriae      : Prop
  -- Q86 aa. 1-2: Stain on the soul
  maculaAnimaeEstEffectusPeccati                   : Prop
  maculaSecundumAspectum                           : AspectusMaculae → Prop
  lexRationisEtDivinaMensuraNitoris                : Lex Unit
  maculaRemanetPostActumPeccati                    : Prop
  maculaTolliturPerMotumContrariumSubGratia        : Prop
  -- Q87 aa. 1-8: Debt of punishment
  reatusPoenaeEstDirecteEffectusPeccati            : Prop
  poenaIncurriturInOrdine                          : TriplexOrdoPoenae → Prop
  peccatumEstPoenaPeccatiModo                      : ModusPoenaeExPeccato → Prop
  peccatumAvertensAUltimoFineIncurritPoenamAeternam : Prop
  corruptioPrincipiiOrdinisEstExSeIrreparabilis    : Prop
  poenaAeternaProportionatur                       : AspectusPoenaeAeternae → Prop
  poenaSensusEstInfinitaSecundumQuantitatem        : Prop
  omnePeccatumIncurritPoenamAeternam               : Prop
  peccatumVenialeIncurritPoenamTemporalem          : Prop
  reatusPostMaculamRemissam                        : QualifiedPred Unit SpeciesPoenae
  poenaSatisfactoriaRestituitAequalitatemIustitiae : Prop
  relatioIustitiaePoenalis                         : RelatioIurisEtLegis Unit Unit
  poenaSimpliciterOrdinaturAdCulpamPropriam        : Prop
  poenaMedicinalisInMinoriBonoNonSimpliciterMalum  : Prop
  puniturQuisProPeccatoAlterius                    : SpeciesPoenae → Prop

/-! ## Shared Disputatio Pattern Helpers -/

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-- Standard 4-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_4obj_refuted (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res4 .obj4 .refutedPremise

/-- Standard 5-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_5obj_refuted (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res4 .obj4 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res5 .obj5 .refutedPremise

/-! ## Article-Level Clauses Composing `RespondeoBody` -/

/-- `I-II.q83.a1` core doctrinal clause: soul vs. flesh as subject of original sin (`IP-0831`). -/
def clause_q83_a1 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0831_subiectum_peccati_originalis_essentia_et_voluntas →
    M.modusInessendiOriginalis .causaPrincipalisInAdam ∧
    M.modusInessendiOriginalis .causaInstrumentalisInSemine ∧
    M.modusInessendiOriginalis .subiectumCulpaeInAnima ∧
    ¬ M.modusInessendiOriginalis .subiectumCulpaeInCarne ∧
    M.modusInessendiOriginalis .subiectumPoenaeInCarne ∧
    ¬ M.caroSubiectumOriginalis.simpliciter () ∧
    M.caroSubiectumOriginalis.secundumQuid .subiectumPoenaeInCarne ()) ∧
  disputatio_5obj_refuted M "I-II.q83.a1"

/-- `I-II.q83.a2` core doctrinal clause: essence of the soul as primary subject of original sin (`IP-0831`). -/
def clause_q83_a2 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0831_subiectum_peccati_originalis_essentia_et_voluntas →
    M.subiectumInAnimaEstEssentiaPerOriginem ∧
    M.essentiaAnimaeSubiectumAntePotentias ∧
    M.potentiaeSuntSubiectaPeccatorumPersonalium) ∧
  disputatio_4obj_refuted M "I-II.q83.a2"

/-- `I-II.q83.a3` core doctrinal clause: the will is infected prior to other powers in inclination to act (`IP-0831`). -/
def clause_q83_a3 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0831_subiectum_peccati_originalis_essentia_et_voluntas →
    M.voluntasPrimoInficiturInclinandoAdActum ∧
    M.intellectusPraeceditObiectiveVoluntasMotivo) ∧
  M.disputatioEdge ⟨"I-II.q83.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q83.a3"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q83.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q83.a4` core doctrinal clause: generative, concupiscible, and tactile powers specially infected (`IP-0831`). -/
def clause_q83_a4 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0831_subiectum_peccati_originalis_essentia_et_voluntas →
    M.potentiaSpecialiterInfecta .potentiaGenerativa ∧
    M.potentiaSpecialiterInfecta .visConcupiscibilis ∧
    M.potentiaSpecialiterInfecta .sensusTactus ∧
    ¬ M.potentiaSpecialiterInfecta .visus) ∧
  disputatio_3obj_refuted M "I-II.q83.a4"

/-- `I-II.q84.a1` core doctrinal clause: covetousness as *radix omnium peccatorum* *ut in pluribus* (`IP-0832`). -/
def clause_q84_a1 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0832_radix_initium_et_septem_vitia_capitalia →
    M.cupiditasEstRadixOmniumPeccatorumUtInPluribus ∧
    M.cupiditasEstRadixNonExNecessitate ∧
    M.caritasEstRadixVirtutum) ∧
  disputatio_3obj_refuted M "I-II.q84.a1"

/-- `I-II.q84.a2` core doctrinal clause (non-bijective *Disputatio*): pride as *initium omnis peccati* (`IP-0832`). -/
def clause_q84_a2 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0832_radix_initium_et_septem_vitia_capitalia →
    M.superbiaEstInitiumOmnisPeccatiInIntentione ∧
    M.distinctioIntentionisEtExecutionis.idemRe .ordoIntentionisExFine .ordoExecutionisExMedio ∧
    M.distinctioIntentionisEtExecutionis.differensRatione .ordoIntentionisExFine .ordoExecutionisExMedio ∧
    M.superbiaEtAmorSuiCoinciduntInFine) ∧
  M.disputatioEdge ⟨"I-II.q84.a2"⟩ .respondeo .obj1 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q84.a2"⟩ .res1 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q84.a2"⟩ .res2 .obj3 .refutedPremise

/-- `I-II.q84.a3` core doctrinal clause: capital vices as directive final-cause principles (`IP-0832`). -/
def clause_q84_a3 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0832_radix_initium_et_septem_vitia_capitalia →
    M.vitiumCapitaleSecundumSensum .principiumDirectivumFinis ∧
    ¬ M.vitiumCapitaleSecundumSensum .poenaCapitis ∧
    M.aliaVitiaSpecialiaPraeterSuperbiamEtAvaritiamSuntCapitalia) ∧
  M.disputatioEdge ⟨"I-II.q84.a3"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q84.a3"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q84.a3"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q84.a4` core doctrinal clause: the seven capital vices under Gregory's taxonomy (`IP-0832`). -/
def clause_q84_a4 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0832_radix_initium_et_septem_vitia_capitalia →
    M.estVitiumCapitale .inanisGloria ∧
    M.estVitiumCapitale .gula ∧
    M.estVitiumCapitale .luxuria ∧
    M.estVitiumCapitale .avaritia ∧
    M.estVitiumCapitale .acedia ∧
    M.estVitiumCapitale .invidia ∧
    M.estVitiumCapitale .ira ∧
    M.superbiaEstReginaNonEnumerataInterSeptem) ∧
  disputatio_5obj_refuted M "I-II.q84.a4"

/-- `I-II.q85.a1` core doctrinal clause: threefold good of nature and its diminution (`IP-0833`). -/
def clause_q85_a1 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0833_bonum_naturae_vulnera_et_mors_per_accidens →
    ¬ M.bonumNaturaeDiminuitur .principiaConstitutivaEtProprietates ∧
    M.bonumNaturaeDiminuitur .inclinatioNaturalisAdVirtutem ∧
    M.bonumNaturaeTotaliterAblatum .donumOriginalisIustitiae) ∧
  M.disputatioEdge ⟨"I-II.q85.a1"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q85.a1"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q85.a1"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q85.a1"⟩ .res4 .obj4 .distinguishedSecundumQuid

/-- `I-II.q85.a2` core doctrinal clause: natural inclination to virtue cannot be wholly destroyed (`IP-0833`). -/
def clause_q85_a2 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0833_bonum_naturae_vulnera_et_mors_per_accidens →
    ¬ M.inclinatioAdVirtutemDiminuibilis.simpliciter () ∧
    M.inclinatioAdVirtutemDiminuibilis.secundumQuid .exParteTerminiPerImpedimentum () ∧
    ¬ M.inclinatioAdVirtutemDiminuibilis.secundumQuid .exParteRadicisRationalis () ∧
    M.radixRationalisManetEtiamInDamnatis) ∧
  M.disputatioEdge ⟨"I-II.q85.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q85.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q85.a2"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q85.a3` core doctrinal clause: the four wounds of nature consequent upon sin (`IP-0833`). -/
def clause_q85_a3 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0833_bonum_naturae_vulnera_et_mors_per_accidens →
    M.vulnusNaturaeConsequens .ignorantiaInRatione ∧
    M.vulnusNaturaeConsequens .malitiaInVoluntate ∧
    M.vulnusNaturaeConsequens .infirmitasInIrascibili ∧
    M.vulnusNaturaeConsequens .concupiscentiaInConcupiscibili) ∧
  disputatio_5obj_refuted M "I-II.q85.a3"

/-- `I-II.q85.a4` core doctrinal clause (non-bijective *Disputatio*): privation of mode, species, and order (`IP-0833`). -/
def clause_q85_a4 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0833_bonum_naturae_vulnera_et_mors_per_accidens →
    ¬ M.modusSpeciesOrdoPrivatur .substantiaNaturae ∧
    ¬ M.modusSpeciesOrdoDiminuitur .substantiaNaturae ∧
    M.modusSpeciesOrdoDiminuitur .inclinatioNaturalis ∧
    ¬ M.modusSpeciesOrdoPrivatur .inclinatioNaturalis ∧
    M.modusSpeciesOrdoPrivatur .virtusEtGratia ∧
    M.privatioModiSpecieiOrdinisActusEstPeccatum) ∧
  M.disputatioEdge ⟨"I-II.q85.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q85.a4"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q85.a4"⟩ .res2 .obj3 .refutedPremise

/-- `I-II.q85.a5` core doctrinal clause: death and bodily defects as *per accidens* *removens-prohibens* effects (`IP-0833`). -/
def clause_q85_a5 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0833_bonum_naturae_vulnera_et_mors_per_accidens →
    M.morsEtDefectusCorporalesEffectusPerAccidens ∧
    ¬ M.morsEtDefectusCorporalesEffectusPerSe ∧
    M.morsEstPoenaOriginalisRemovensProhibens) ∧
  M.disputatioEdge ⟨"I-II.q85.a5"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q85.a5"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q85.a5"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q85.a6` core doctrinal clause (non-bijective *Disputatio*): corruptibility natural by matter, not form (`IP-0833`). -/
def clause_q85_a6 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0833_bonum_naturae_vulnera_et_mors_per_accidens →
    ¬ M.corruptibilitasHominis .secundumNaturamParticularem ∧
    ¬ M.corruptibilitasHominis .secundumFormamRationalemIncorruptibilem ∧
    M.corruptibilitasHominis .secundumNaturamMateriaeExContrariis ∧
    M.iustitiaOriginalisSupplevitDefectumMateriae) ∧
  M.disputatioEdge ⟨"I-II.q85.a6"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q85.a6"⟩ .respondeo .obj2 .directRespondeo ∧
  M.disputatioEdge ⟨"I-II.q85.a6"⟩ .respondeo .obj3 .directRespondeo

/-- `I-II.q86.a1` core doctrinal clause: stain on the soul as relational privation of light (`IP-0834`). -/
def clause_q86_a1 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0834_macula_animae_ut_privatio_luminis_et_permanencia →
    M.maculaAnimaeEstEffectusPeccati ∧
    ¬ M.maculaSecundumAspectum .quidPositivumUtHabitusVelDispositio ∧
    ¬ M.maculaSecundumAspectum .puraPrivatioSineOrdineAdCausam ∧
    M.maculaSecundumAspectum .privatioNitorisInOrdineAdCausam ∧
    estLexVera M.lexRationisEtDivinaMensuraNitoris) ∧
  disputatio_3obj_refuted M "I-II.q86.a1"

/-- `I-II.q86.a2` core doctrinal clause: persistence of the stain after the sinful act (`IP-0834`). -/
def clause_q86_a2 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0834_macula_animae_ut_privatio_luminis_et_permanencia →
    M.maculaRemanetPostActumPeccati ∧
    M.maculaTolliturPerMotumContrariumSubGratia) ∧
  disputatio_3obj_refuted M "I-II.q86.a2"

/-- `I-II.q87.a1` core doctrinal clause: debt of punishment across the triple order (`IP-0835`). -/
def clause_q87_a1 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0835_reatus_poenae_ordo_triplex_et_poena_tripartita →
    M.reatusPoenaeEstDirecteEffectusPeccati ∧
    M.poenaIncurriturInOrdine .ordoPropriaeRationis ∧
    M.poenaIncurriturInOrdine .ordoGubernationisHumanae ∧
    M.poenaIncurriturInOrdine .ordoDiviniRegiminis) ∧
  M.disputatioEdge ⟨"I-II.q87.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q87.a1"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q87.a1"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q87.a2` core doctrinal clause (non-bijective *Disputatio*): sin as punishment of sin *per accidens* (`IP-0835`). -/
def clause_q87_a2 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0835_reatus_poenae_ordo_triplex_et_poena_tripartita →
    ¬ M.peccatumEstPoenaPeccatiModo .perSeExVoluntate ∧
    M.peccatumEstPoenaPeccatiModo .perAccidensPerRemotionemGratiae ∧
    M.peccatumEstPoenaPeccatiModo .perAccidensExSubstantiaActus ∧
    M.peccatumEstPoenaPeccatiModo .perAccidensExParteEffectus) ∧
  M.disputatioEdge ⟨"I-II.q87.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q87.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q87.a2"⟩ .respondeo .obj3 .directRespondeo

/-- `I-II.q87.a3` core doctrinal clause: mortal sin destroying charity incurs eternal punishment (`IP-0835`). -/
def clause_q87_a3 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0835_reatus_poenae_ordo_triplex_et_poena_tripartita →
    M.peccatumAvertensAUltimoFineIncurritPoenamAeternam ∧
    M.corruptioPrincipiiOrdinisEstExSeIrreparabilis) ∧
  M.disputatioEdge ⟨"I-II.q87.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q87.a3"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q87.a3"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q87.a3"⟩ .res4 .obj4 .distinguishedSecundumQuid

/-- `I-II.q87.a4` core doctrinal clause: infinite *poena damni* vs. finite *poena sensus* (`IP-0835`). -/
def clause_q87_a4 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0835_reatus_poenae_ordo_triplex_et_poena_tripartita →
    M.poenaAeternaProportionatur .poenaDamniInfinitaExAversione ∧
    M.poenaAeternaProportionatur .poenaSensusFinitaExConversione ∧
    ¬ M.poenaSensusEstInfinitaSecundumQuantitatem) ∧
  M.disputatioEdge ⟨"I-II.q87.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q87.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q87.a4"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q87.a5` core doctrinal clause (non-bijective *Disputatio*): venial sin incurs temporal punishment (`IP-0835`). -/
def clause_q87_a5 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0835_reatus_poenae_ordo_triplex_et_poena_tripartita →
    ¬ M.omnePeccatumIncurritPoenamAeternam ∧
    M.peccatumVenialeIncurritPoenamTemporalem) ∧
  M.disputatioEdge ⟨"I-II.q87.a5"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q87.a5"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q87.a5"⟩ .respondeo .obj3 .directRespondeo

/-- `I-II.q87.a6` core doctrinal clause: debt of satisfactory punishment after remission of stain (`IP-0835`). -/
def clause_q87_a6 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0835_reatus_poenae_ordo_triplex_et_poena_tripartita →
    ¬ M.reatusPostMaculamRemissam.simpliciter () ∧
    M.reatusPostMaculamRemissam.secundumQuid .poenaSatisfactoriaVoluntaria () ∧
    M.poenaSatisfactoriaRestituitAequalitatemIustitiae ∧
    M.relatioIustitiaePoenalis.ipsaResIusta () ∧
    M.relatioIustitiaePoenalis.estAlteritas ()) ∧
  M.disputatioEdge ⟨"I-II.q87.a6"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q87.a6"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q87.a6"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q87.a7` core doctrinal clause: simple punishment ordered to own sin; medicinal punishment (`IP-0835`). -/
def clause_q87_a7 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0835_reatus_poenae_ordo_triplex_et_poena_tripartita →
    M.poenaSimpliciterOrdinaturAdCulpamPropriam ∧
    M.poenaMedicinalisInMinoriBonoNonSimpliciterMalum) ∧
  disputatio_3obj_refuted M "I-II.q87.a7"

/-- `I-II.q87.a8` core doctrinal clause: personal vs. satisfactory/medicinal vs. spiritual punishment (`IP-0835`). -/
def clause_q87_a8 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  (M.ip.ip_0835_reatus_poenae_ordo_triplex_et_poena_tripartita →
    ¬ M.puniturQuisProPeccatoAlterius .poenaSimpliciterContraVoluntatem ∧
    ¬ M.puniturQuisProPeccatoAlterius .poenaSpiritualisInBonisAnimae ∧
    M.puniturQuisProPeccatoAlterius .poenaSatisfactoriaVoluntaria ∧
    M.puniturQuisProPeccatoAlterius .poenaMedicinalisInBonisTemporalibus) ∧
  disputatio_3obj_refuted M "I-II.q87.a8"

/-! ## Master Cluster Body (`RespondeoBody`) -/

/-- Question 83 sub-conjunction (`I-II.q83.a1` – `I-II.q83.a4`). -/
def RespondeoBodyQ83 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  clause_q83_a1 M ∧ clause_q83_a2 M ∧ clause_q83_a3 M ∧ clause_q83_a4 M

/-- Question 84 sub-conjunction (`I-II.q84.a1` – `I-II.q84.a4`). -/
def RespondeoBodyQ84 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  clause_q84_a1 M ∧ clause_q84_a2 M ∧ clause_q84_a3 M ∧ clause_q84_a4 M

/-- Question 85 sub-conjunction (`I-II.q85.a1` – `I-II.q85.a6`). -/
def RespondeoBodyQ85 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  clause_q85_a1 M ∧ clause_q85_a2 M ∧ clause_q85_a3 M ∧
  clause_q85_a4 M ∧ clause_q85_a5 M ∧ clause_q85_a6 M

/-- Question 86 sub-conjunction (`I-II.q86.a1` – `I-II.q86.a2`). -/
def RespondeoBodyQ86 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  clause_q86_a1 M ∧ clause_q86_a2 M

/-- Question 87 sub-conjunction (`I-II.q87.a1` – `I-II.q87.a8`). -/
def RespondeoBodyQ87 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  clause_q87_a1 M ∧ clause_q87_a2 M ∧ clause_q87_a3 M ∧ clause_q87_a4 M ∧
  clause_q87_a5 M ∧ clause_q87_a6 M ∧ clause_q87_a7 M ∧ clause_q87_a8 M

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 24 articles of
`ST I-II, qq. 83-87` together with explicit `IP-0831..IP-0835` bridge premises and full
bijective and non-bijective *Disputatio* soundness.
Negating any individual conjunct yields a counterfeit-satisfiable mutant (`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) : Prop :=
  allNonPhysicalIP M.ip ∧
  RespondeoBodyQ83 M ∧
  RespondeoBodyQ84 M ∧
  RespondeoBodyQ85 M ∧
  RespondeoBodyQ86 M ∧
  RespondeoBodyQ87 M

/-! ## Question 83: De subiecto peccati originalis (`I-II.q83.a1` – `I-II.q83.a4`) -/

/--
@provenance st_id="I-II.q83.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "Vitium"]
@english_summary "Original sin was in Adam as principal cause and in bodily semen as instrumental cause, yet as its subject of guilt it inheres solely in the rational soul and never in the flesh (which receives punishment alone) (IP-0831). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE; RES_5->OBJ_5:REFUTED_PREMISE]"
-/
theorem thm_I_II_q83_a1 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    M.modusInessendiOriginalis .causaPrincipalisInAdam ∧
    M.modusInessendiOriginalis .causaInstrumentalisInSemine ∧
    M.modusInessendiOriginalis .subiectumCulpaeInAnima ∧
    ¬ M.modusInessendiOriginalis .subiectumCulpaeInCarne ∧
    M.modusInessendiOriginalis .subiectumPoenaeInCarne ∧
    ¬ M.caroSubiectumOriginalis.simpliciter () ∧
    M.caroSubiectumOriginalis.secundumQuid .subiectumPoenaeInCarne () ∧
    disputatio_5obj_refuted M "I-II.q83.a1" := by
  have hIP := hB.1.1
  have hBridge := M.ip.bridge_ip_0831_subiectum_et_causalitas hIP
  have ⟨hCore, hDisp⟩ := hB.2.1.1
  have ⟨hAdam, hSem, hAnima, hNCarne, hPoena, hNSimp, hSec⟩ := hCore hIP
  have hDist := hBridge.2.2 M.caroSubiectumOriginalis () .subiectumPoenaeInCarne hNSimp hSec
  exact ⟨hBridge.2.1, hAdam, hSem, hAnima, hNCarne, hPoena, hDist.1, hDist.2, hDisp⟩

/--
@provenance st_id="I-II.q83.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Accidens", "Esse"]
@english_summary "Because original sin is transmitted by origin as term of human generation, it reaches the soul primarily in its essence (as substantial form of the body) before its powers, which are proper accidents and subjects of personal actual sins (IP-0831). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE]"
-/
theorem thm_I_II_q83_a2 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.subiectumInAnimaEstEssentiaPerOriginem ∧
    M.essentiaAnimaeSubiectumAntePotentias ∧
    M.potentiaeSuntSubiectaPeccatorumPersonalium ∧
    disputatio_4obj_refuted M "I-II.q83.a2" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.1
  have ⟨hEss, hAnte, hPers⟩ := hCore hIP
  exact ⟨hEss, hAnte, hPers, hDisp⟩

/--
@provenance st_id="I-II.q83.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Motus", "SecundumQuid"]
@english_summary "While original sin inheres first in the soul's essence, in the order of inclination to sinful acts it infects the will before all other powers, since the will holds primacy in motion to act even though the intellect precedes objectively (IP-0831). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q83_a3 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.voluntasPrimoInficiturInclinandoAdActum ∧
    M.intellectusPraeceditObiectiveVoluntasMotivo ∧
    M.disputatioEdge ⟨"I-II.q83.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q83.a3"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q83.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.2.1
  have ⟨hVol, hInt⟩ := hCore hIP
  exact ⟨hVol, hInt, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q83.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Motus", "Vitium"]
@english_summary "Because original sin is transmitted by the act of generation, the generative power, concupiscible faculty, and sense of touch are said to be specially infected (more than sight, which merely disposes remotely) (IP-0831). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q83_a4 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.potentiaSpecialiterInfecta .potentiaGenerativa ∧
    M.potentiaSpecialiterInfecta .visConcupiscibilis ∧
    M.potentiaSpecialiterInfecta .sensusTactus ∧
    ¬ M.potentiaSpecialiterInfecta .visus ∧
    disputatio_3obj_refuted M "I-II.q83.a4" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2
  have ⟨hGen, hConc, hTact, hNVis⟩ := hCore hIP
  exact ⟨hGen, hConc, hTact, hNVis, hDisp⟩

/-! ## Question 84: De causa peccati secundum quod unum est causa alterius (`I-II.q84.a1` – `I-II.q84.a4`) -/

/--
@provenance st_id="I-II.q84.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Virtus", "Possibile", "UltimusFinis"]
@english_summary "Covetousness (desire for riches) is the root of all sins by supplying universal instrumental means to temporal ends, holding ut in pluribus in voluntary acts rather than by physical necessity, whereas charity is the root of virtues (IP-0832). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q84_a1 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (∃ (Om : OrdoModalis) (p : Prop), Om.conveniens p ∧ ¬ Om.necessariumAbsolute p) ∧
    M.cupiditasEstRadixOmniumPeccatorumUtInPluribus ∧
    M.cupiditasEstRadixNonExNecessitate ∧
    M.caritasEstRadixVirtutum ∧
    disputatio_3obj_refuted M "I-II.q84.a1" := by
  have hIP := hB.1.2.1
  have hBridge := M.ip.bridge_ip_0832_ordo_voluntarius_et_modalitas hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.1.1
  have ⟨hRad, hNNec, hCar⟩ := hCore hIP
  exact ⟨hBridge.1, hBridge.2.2, hRad, hNNec, hCar, hDisp⟩

/--
@provenance st_id="I-II.q84.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "UltimusFinis", "Ratio"]
@english_summary "In the twofold order of voluntary action, pride (inordinate desire to excel, coinciding with self-love) is the beginning (initium) of every sin in the order of intention from the end, whereas covetousness is the root in the order of execution (IP-0832). Non-bijective Disputatio: OBJ_1 answered directly in Respondeo while RES_1->OBJ_2 and RES_2->OBJ_3. [RES_1->OBJ_2:REFUTED_PREMISE; RES_2->OBJ_3:REFUTED_PREMISE; DirectResp:OBJ_1]"
-/
theorem thm_I_II_q84_a2 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.superbiaEstInitiumOmnisPeccatiInIntentione ∧
    M.distinctioIntentionisEtExecutionis.idemRe .ordoIntentionisExFine .ordoExecutionisExMedio ∧
    M.distinctioIntentionisEtExecutionis.differensRatione .ordoIntentionisExFine .ordoExecutionisExMedio ∧
    M.superbiaEtAmorSuiCoinciduntInFine ∧
    M.disputatioEdge ⟨"I-II.q84.a2"⟩ .respondeo .obj1 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q84.a2"⟩ .res1 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q84.a2"⟩ .res2 .obj3 .refutedPremise := by
  have hIP := hB.1.2.1
  have hBridge := M.ip.bridge_ip_0832_ordo_voluntarius_et_modalitas hIP
  have ⟨hCore, hD1, hR1, hR2⟩ := hB.2.2.1.2.1
  have ⟨hSup, hId, hDiff, hAmor⟩ := hCore hIP
  have hDist := hBridge.2.1 M.distinctioIntentionisEtExecutionis .ordoIntentionisExFine .ordoExecutionisExMedio hId hDiff
  exact ⟨hSup, hDist.1, hDist.2, hAmor, hD1, hR1, hR2⟩

/--
@provenance st_id="I-II.q84.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Ratio", "SecundumQuid"]
@english_summary "Taken metaphorically from caput as a directive principle by way of final causality (rather than literal capital punishment), other special sins besides pride and avarice are rightly called capital vices (IP-0832). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q84_a3 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.vitiumCapitaleSecundumSensum .principiumDirectivumFinis ∧
    ¬ M.vitiumCapitaleSecundumSensum .poenaCapitis ∧
    M.aliaVitiaSpecialiaPraeterSuperbiamEtAvaritiamSuntCapitalia ∧
    M.disputatioEdge ⟨"I-II.q84.a3"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q84.a3"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q84.a3"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.1.2.2.1
  have ⟨hDir, hNPoena, hAlia⟩ := hCore hIP
  exact ⟨hDir, hNPoena, hAlia, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q84.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Vitium", "Beatitudo", "PerSe"]
@english_summary "The seven capital vices are suitably reckoned according to primary final-cause motives of appetite: direct pursuit of soul, body, and external goods (vainglory, gluttony, lust, covetousness) and indirect avoidance of good due to attendant evil (sloth, envy, anger), with pride standing above as queen (IP-0832). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE; RES_5->OBJ_5:REFUTED_PREMISE]"
-/
theorem thm_I_II_q84_a4 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.estVitiumCapitale .inanisGloria ∧
    M.estVitiumCapitale .gula ∧
    M.estVitiumCapitale .luxuria ∧
    M.estVitiumCapitale .avaritia ∧
    M.estVitiumCapitale .acedia ∧
    M.estVitiumCapitale .invidia ∧
    M.estVitiumCapitale .ira ∧
    M.superbiaEstReginaNonEnumerataInterSeptem ∧
    disputatio_5obj_refuted M "I-II.q84.a4" := by
  have hIP := hB.1.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.1.2.2.2
  have ⟨hIG, hGu, hLux, hAv, hAc, hInv, hIr, hReg⟩ := hCore hIP
  exact ⟨hIG, hGu, hLux, hAv, hAc, hInv, hIr, hReg, hDisp⟩

/-! ## Question 85: De corruptione boni naturae (`I-II.q85.a1` – `I-II.q85.a6`) -/

/--
@provenance st_id="I-II.q85.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Virtus", "Iustitia", "SecundumQuid"]
@english_summary "Of the threefold good of human nature, constitutive principles and properties are neither destroyed nor diminished by sin, the gift of original justice was wholly taken away, and the natural inclination to virtue is diminished by sin (IP-0833). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q85_a1 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.bonumNaturaeDiminuitur .principiaConstitutivaEtProprietates ∧
    M.bonumNaturaeDiminuitur .inclinatioNaturalisAdVirtutem ∧
    M.bonumNaturaeTotaliterAblatum .donumOriginalisIustitiae ∧
    M.disputatioEdge ⟨"I-II.q85.a1"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q85.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q85.a1"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q85.a1"⟩ .res4 .obj4 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.2.2.1.1
  have ⟨hNPrinc, hInc, hOrig⟩ := hCore hIP
  exact ⟨hNPrinc, hInc, hOrig, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I-II.q85.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Virtus", "Simpliciter", "SecundumQuid"]
@english_summary "The natural inclination to virtue can be diminished indefinitely on the part of its term by supervening obstacles of sin, yet can never be wholly destroyed because its root in rational nature remains intact even in the lost (IP-0833). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q85_a2 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.inclinatioAdVirtutemDiminuibilis.simpliciter () ∧
    M.inclinatioAdVirtutemDiminuibilis.secundumQuid .exParteTerminiPerImpedimentum () ∧
    ¬ M.inclinatioAdVirtutemDiminuibilis.secundumQuid .exParteRadicisRationalis () ∧
    M.radixRationalisManetEtiamInDamnatis ∧
    M.disputatioEdge ⟨"I-II.q85.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q85.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q85.a2"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.1
  have hBridge := M.ip.bridge_ip_0833_natura_et_removens_prohibens hIP
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.1.2.1
  have ⟨hNSimp, hTerm, hNRad, hDamn⟩ := hCore hIP
  have hDist := hBridge.2.1 M.inclinatioAdVirtutemDiminuibilis () .exParteTerminiPerImpedimentum hNSimp hTerm
  exact ⟨hDist.1, hDist.2, hNRad, hDamn, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q85.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Ratio", "Iustitia", "Virtus"]
@english_summary "Following the forfeiture of original justice, the four powers that are subjects of virtue suffer four corresponding wounds of nature: ignorance in reason, malice in the will, weakness in the irascible, and concupiscence in the concupiscible (IP-0833). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:REFUTED_PREMISE; RES_5->OBJ_5:REFUTED_PREMISE]"
-/
theorem thm_I_II_q85_a3 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.vulnusNaturaeConsequens .ignorantiaInRatione ∧
    M.vulnusNaturaeConsequens .malitiaInVoluntate ∧
    M.vulnusNaturaeConsequens .infirmitasInIrascibili ∧
    M.vulnusNaturaeConsequens .concupiscentiaInConcupiscibili ∧
    disputatio_5obj_refuted M "I-II.q85.a3" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1.2.2.1
  have ⟨hIg, hMal, hInf, hConc⟩ := hCore hIP
  exact ⟨hIg, hMal, hInf, hConc, hDisp⟩

/--
@provenance st_id="I-II.q85.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ens", "Natura", "Virtus", "PeccatumMortale"]
@english_summary "Mode, species, and order follow four grades of good: untouched in substance of nature, diminished in natural inclination, destroyed in virtue and grace, and essentially constituted as sin in the privation of the ordinate act (IP-0833). Non-bijective Disputatio: OBJ_2 answered directly in Respondeo while RES_1->OBJ_1 and RES_2->OBJ_3. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_3:REFUTED_PREMISE; DirectResp:OBJ_2]"
-/
theorem thm_I_II_q85_a4 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.modusSpeciesOrdoPrivatur .substantiaNaturae ∧
    ¬ M.modusSpeciesOrdoDiminuitur .substantiaNaturae ∧
    M.modusSpeciesOrdoDiminuitur .inclinatioNaturalis ∧
    ¬ M.modusSpeciesOrdoPrivatur .inclinatioNaturalis ∧
    M.modusSpeciesOrdoPrivatur .virtusEtGratia ∧
    M.privatioModiSpecieiOrdinisActusEstPeccatum ∧
    M.disputatioEdge ⟨"I-II.q85.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q85.a4"⟩ .respondeo .obj2 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q85.a4"⟩ .res2 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hD2, hR2⟩ := hB.2.2.2.1.2.2.2.1
  have ⟨hNPS, hNDS, hDI, hNPI, hPVG, hAct⟩ := hCore hIP
  exact ⟨hNPS, hNDS, hDI, hNPI, hPVG, hAct, hR1, hD2, hR2⟩

/--
@provenance st_id="I-II.q85.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Iustitia", "SecundumQuid"]
@english_summary "Death and bodily defects are effects of our first parent's sin not per se (as intended by the sinner) but per accidens as removens prohibens withdrawing original justice, and thus are ordered as punishments by divine justice (IP-0833). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q85_a5 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    M.morsEtDefectusCorporalesEffectusPerAccidens ∧
    ¬ M.morsEtDefectusCorporalesEffectusPerSe ∧
    M.morsEstPoenaOriginalisRemovensProhibens ∧
    M.disputatioEdge ⟨"I-II.q85.a5"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q85.a5"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q85.a5"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.1
  have hBridge := M.ip.bridge_ip_0833_natura_et_removens_prohibens hIP
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.1.2.2.2.2.1
  have ⟨hPAcc, hNPSe, hRem⟩ := hCore hIP
  exact ⟨hBridge.1, hPAcc, hNPSe, hRem, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q85.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Natura", "Iustitia", "Esse"]
@english_summary "Death and corruption are contrary to man's particular nature and incorruptible rational form, yet natural according to the unchosen condition of matter composed of contraries, whose defect God supplied by original justice (IP-0833). Non-bijective Disputatio: 3 SC, 1 RES mapping to OBJ_1, while OBJ_2 and OBJ_3 are answered directly in Respondeo. [RES_1->OBJ_1:REFUTED_PREMISE; DirectResp:OBJ_2,OBJ_3]"
-/
theorem thm_I_II_q85_a6 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.corruptibilitasHominis .secundumNaturamParticularem ∧
    ¬ M.corruptibilitasHominis .secundumFormamRationalemIncorruptibilem ∧
    M.corruptibilitasHominis .secundumNaturamMateriaeExContrariis ∧
    M.iustitiaOriginalisSupplevitDefectumMateriae ∧
    M.disputatioEdge ⟨"I-II.q85.a6"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q85.a6"⟩ .respondeo .obj2 .directRespondeo ∧
    M.disputatioEdge ⟨"I-II.q85.a6"⟩ .respondeo .obj3 .directRespondeo := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hR1, hD2, hD3⟩ := hB.2.2.2.1.2.2.2.2.2
  have ⟨hNPart, hNForm, hMat, hSup⟩ := hCore hIP
  exact ⟨hNPart, hNForm, hMat, hSup, hR1, hD2, hD3⟩

/-! ## Question 86: De macula animae (`I-II.q86.a1` – `I-II.q86.a2`) -/

/--
@provenance st_id="I-II.q86.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Motus", "Habitus", "Esse"]
@english_summary "Sin causes a stain (macula) on the soul through the will's inordinate cleaving to mutable things against the light of Ratio and divine law; the stain is neither a positive habit nor a bare privation, but a privation of comeliness in relation to its cause (IP-0834). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q86_a1 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.maculaAnimaeEstEffectusPeccati ∧
    ¬ M.maculaSecundumAspectum .quidPositivumUtHabitusVelDispositio ∧
    ¬ M.maculaSecundumAspectum .puraPrivatioSineOrdineAdCausam ∧
    M.maculaSecundumAspectum .privatioNitorisInOrdineAdCausam ∧
    M.lexRationisEtDivinaMensuraNitoris.estOrdinatioRationis ∧
    disputatio_3obj_refuted M "I-II.q86.a1" := by
  have hIP := hB.1.2.2.2.1
  have hBridge := M.ip.bridge_ip_0834_macula_et_lex hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1.1
  have ⟨hEff, hNPos, hNPur, hPriv, hLex⟩ := hCore hIP
  have hOrd := hBridge.2 M.lexRationisEtDivinaMensuraNitoris hLex
  exact ⟨hEff, hNPos, hNPur, hPriv, hOrd, hDisp⟩

/--
@provenance st_id="I-II.q86.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Motus", "Ratio", "Esse"]
@english_summary "The stain of sin remains in the soul even after the sinful act ceases, because withdrawal from the light of reason and divine law persists until the will returns by a contrary movement under grace (IP-0834). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q86_a2 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.maculaRemanetPostActumPeccati ∧
    M.maculaTolliturPerMotumContrariumSubGratia ∧
    disputatio_3obj_refuted M "I-II.q86.a2" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1.2
  have ⟨hRem, hTol⟩ := hCore hIP
  exact ⟨hRem, hTol, hDisp⟩

/-! ## Question 87: De reatu poenae (`I-II.q87.a1` – `I-II.q87.a8`) -/

/--
@provenance st_id="I-II.q87.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Ratio", "Iustitia", "SecundumQuid"]
@english_summary "The debt of punishment (reatus poenae) is directly an effect of sin because an inordinate act disturbs the triple order of one's own reason, human governance, and divine government, incurring a threefold repression (IP-0835). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q87_a1 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.reatusPoenaeEstDirecteEffectusPeccati ∧
    M.poenaIncurriturInOrdine .ordoPropriaeRationis ∧
    M.poenaIncurriturInOrdine .ordoGubernationisHumanae ∧
    M.poenaIncurriturInOrdine .ordoDiviniRegiminis ∧
    M.disputatioEdge ⟨"I-II.q87.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q87.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q87.a1"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.1
  have ⟨hDir, hRat, hHum, hDiv⟩ := hCore hIP
  exact ⟨hDir, hRat, hHum, hDiv, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q87.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Virtus"]
@english_summary "Sin essentially as voluntary guilt can never be the punishment of sin (which is against the will), yet per accidens sin can be a punishment via withdrawal of grace, intrinsic toil of the act, or consequent penal effect (IP-0835). Non-bijective Disputatio: RES_1->OBJ_1, RES_2->OBJ_2, while OBJ_3 is answered directly in Respondeo. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; DirectResp:OBJ_3]"
-/
theorem thm_I_II_q87_a2 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.peccatumEstPoenaPeccatiModo .perSeExVoluntate ∧
    M.peccatumEstPoenaPeccatiModo .perAccidensPerRemotionemGratiae ∧
    M.peccatumEstPoenaPeccatiModo .perAccidensExSubstantiaActus ∧
    M.peccatumEstPoenaPeccatiModo .perAccidensExParteEffectus ∧
    M.disputatioEdge ⟨"I-II.q87.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q87.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q87.a2"⟩ .respondeo .obj3 .directRespondeo := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hD3⟩ := hB.2.2.2.2.2.2.1
  have ⟨hNPerSe, hRem, hSub, hEff⟩ := hCore hIP
  exact ⟨hNPerSe, hRem, hSub, hEff, hR1, hR2, hD3⟩

/--
@provenance st_id="I-II.q87.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "PeccatumMortale", "Iustitia", "SecundumQuid"]
@english_summary "Sins that turn man away from God and destroy charity (PeccatumMortale) corrupt the principle of the order (UltimusFinis), creating an ex se irreparable disorder that incurs a debt of eternal punishment (IP-0835). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q87_a3 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.peccatumAvertensAUltimoFineIncurritPoenamAeternam ∧
    M.corruptioPrincipiiOrdinisEstExSeIrreparabilis ∧
    M.disputatioEdge ⟨"I-II.q87.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q87.a3"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q87.a3"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q87.a3"⟩ .res4 .obj4 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hR3, hR4⟩ := hB.2.2.2.2.2.2.2.1
  have ⟨hAet, hIrrep⟩ := hCore hIP
  exact ⟨hAet, hIrrep, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I-II.q87.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PeccatumMortale", "Iustitia", "SecundumQuid"]
@english_summary "Punishment is proportionate to sin's two parts: on the part of aversion from the infinite God, it incurs an infinite pain of loss (poena damni), whereas on the part of finite conversion to mutable good, it incurs only a finite pain of sense (poena sensus) (IP-0835). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q87_a4 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.poenaAeternaProportionatur .poenaDamniInfinitaExAversione ∧
    M.poenaAeternaProportionatur .poenaSensusFinitaExConversione ∧
    ¬ M.poenaSensusEstInfinitaSecundumQuantitatem ∧
    M.disputatioEdge ⟨"I-II.q87.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q87.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q87.a4"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.2.2.2.1
  have ⟨hDam, hSens, hNInf⟩ := hCore hIP
  exact ⟨hDam, hSens, hNInf, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q87.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["UltimusFinis", "Iustitia", "StatusViae"]
@english_summary "Not every sin incurs eternal punishment: sins involving disorder in means while preserving the order to the last end (venial sins) incur only temporal punishment, unless unremitted in a damned subject (IP-0835). Non-bijective Disputatio: RES_1->OBJ_1, RES_2->OBJ_2, while OBJ_3 is answered directly in Respondeo. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; DirectResp:OBJ_3]"
-/
theorem thm_I_II_q87_a5 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (StatusViae.inVia ≠ StatusViae.damnatus) ∧
    ¬ M.omnePeccatumIncurritPoenamAeternam ∧
    M.peccatumVenialeIncurritPoenamTemporalem ∧
    M.disputatioEdge ⟨"I-II.q87.a5"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q87.a5"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q87.a5"⟩ .respondeo .obj3 .directRespondeo := by
  have hIP := hB.1.2.2.2.2
  have hBridge := M.ip.bridge_ip_0835_reatus_iustitia_et_status hIP
  have ⟨hCore, hR1, hR2, hD3⟩ := hB.2.2.2.2.2.2.2.2.2.1
  have ⟨hNOmne, hVen⟩ := hCore hIP
  exact ⟨hBridge.2.1.1, hNOmne, hVen, hR1, hR2, hD3⟩

/--
@provenance st_id="I-II.q87.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Simpliciter", "SecundumQuid"]
@english_summary "When the sinful act ceases, guilt remains; even after the stain of sin is removed by union of the will with God, a debt of punishment may remain—not of punishment simply, but of voluntary satisfactory punishment restoring the equality of justice (IP-0835). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q87_a6 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.reatusPostMaculamRemissam.simpliciter () ∧
    M.reatusPostMaculamRemissam.secundumQuid .poenaSatisfactoriaVoluntaria () ∧
    M.poenaSatisfactoriaRestituitAequalitatemIustitiae ∧
    M.relatioIustitiaePoenalis.ipsaResIusta () ∧
    M.relatioIustitiaePoenalis.estAlteritas () ∧
    M.disputatioEdge ⟨"I-II.q87.a6"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q87.a6"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q87.a6"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.2.2.2
  have hBridge := M.ip.bridge_ip_0835_reatus_iustitia_et_status hIP
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hNSimp, hSat, hEq, hRes, hAlt⟩ := hCore hIP
  have hDist := hBridge.2.2.1 M.reatusPostMaculamRemissam () .poenaSatisfactoriaVoluntaria hNSimp hSat
  have hRel := hBridge.1 M.relatioIustitiaePoenalis () hRes hAlt
  exact ⟨hDist.1, hDist.2, hEq, hRel.1, hRel.2, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q87.a7" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Simpliciter", "SecundumQuid"]
@english_summary "Punishment simply so called is always ordered to a personal actual or original sin, whereas suffering loss of a lesser temporal or bodily good for a greater spiritual good is not punishment simply but medicinal punishment (IP-0835). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q87_a7 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    M.poenaSimpliciterOrdinaturAdCulpamPropriam ∧
    M.poenaMedicinalisInMinoriBonoNonSimpliciterMalum ∧
    disputatio_3obj_refuted M "I-II.q87.a7" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.1
  have ⟨hSimp, hMed⟩ := hCore hIP
  exact ⟨hSimp, hMed, hDisp⟩

/--
@provenance st_id="I-II.q87.a8" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "Simpliciter", "Vitium"]
@english_summary "As simple penal infliction or spiritual loss of soul's goods, no one is punished for another's sin without personal fault; yet voluntarily as satisfactory punishment (in union of love) or medicinally in temporal/bodily goods, one may bear punishment for another (IP-0835). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q87_a8 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    ¬ M.puniturQuisProPeccatoAlterius .poenaSimpliciterContraVoluntatem ∧
    ¬ M.puniturQuisProPeccatoAlterius .poenaSpiritualisInBonisAnimae ∧
    M.puniturQuisProPeccatoAlterius .poenaSatisfactoriaVoluntaria ∧
    M.puniturQuisProPeccatoAlterius .poenaMedicinalisInBonisTemporalibus ∧
    disputatio_3obj_refuted M "I-II.q87.a8" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2.2.2.2.2.2.2.2
  have ⟨hNSimp, hNSpir, hSat, hMed⟩ := hCore hIP
  exact ⟨hNSimp, hNSpir, hSat, hMed, hDisp⟩

/-! ## Explicit Non-Bijective Disputatio Soundness & Cluster Summary -/

/-- Explicit certification of all 5 non-bijective *Disputatio* signatures
(`I-II.q84.a2`, `I-II.q85.a4`, `I-II.q85.a6`, `I-II.q87.a2`, `I-II.q87.a5`). -/
theorem thm_non_bijective_disputatio_soundness (M : I_II_Q83_Q87_DeVitiisEtPeccatisState)
    (hB : RespondeoBody M) :
    (M.disputatioEdge ⟨"I-II.q84.a2"⟩ .respondeo .obj1 .directRespondeo ∧
     M.disputatioEdge ⟨"I-II.q84.a2"⟩ .res1 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q84.a2"⟩ .res2 .obj3 .refutedPremise) ∧
    (M.disputatioEdge ⟨"I-II.q85.a4"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q85.a4"⟩ .respondeo .obj2 .directRespondeo ∧
     M.disputatioEdge ⟨"I-II.q85.a4"⟩ .res2 .obj3 .refutedPremise) ∧
    (M.disputatioEdge ⟨"I-II.q85.a6"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q85.a6"⟩ .respondeo .obj2 .directRespondeo ∧
     M.disputatioEdge ⟨"I-II.q85.a6"⟩ .respondeo .obj3 .directRespondeo) ∧
    (M.disputatioEdge ⟨"I-II.q87.a2"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q87.a2"⟩ .res2 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q87.a2"⟩ .respondeo .obj3 .directRespondeo) ∧
    (M.disputatioEdge ⟨"I-II.q87.a5"⟩ .res1 .obj1 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q87.a5"⟩ .res2 .obj2 .refutedPremise ∧
     M.disputatioEdge ⟨"I-II.q87.a5"⟩ .respondeo .obj3 .directRespondeo) := by
  have h84_2 := thm_I_II_q84_a2 M hB
  have h85_4 := thm_I_II_q85_a4 M hB
  have h85_6 := thm_I_II_q85_a6 M hB
  have h87_2 := thm_I_II_q87_a2 M hB
  have h87_5 := thm_I_II_q87_a5 M hB
  exact ⟨⟨h84_2.2.2.2.2.1, h84_2.2.2.2.2.2.1, h84_2.2.2.2.2.2.2⟩,
         ⟨h85_4.2.2.2.2.2.2.1, h85_4.2.2.2.2.2.2.2.1, h85_4.2.2.2.2.2.2.2.2⟩,
         ⟨h85_6.2.2.2.2.1, h85_6.2.2.2.2.2.1, h85_6.2.2.2.2.2.2⟩,
         ⟨h87_2.2.2.2.2.1, h87_2.2.2.2.2.2.1, h87_2.2.2.2.2.2.2⟩,
         ⟨h87_5.2.2.2.1, h87_5.2.2.2.2.1, h87_5.2.2.2.2.2⟩⟩

/-- Aggregate certificate tying all 24 article theorems of `I_II_Q83_Q87_DeVitiisEtPeccatis` together. -/
theorem thm_cluster_all_24 (M : I_II_Q83_Q87_DeVitiisEtPeccatisState) (hB : RespondeoBody M) :
    (M.modusInessendiOriginalis .subiectumCulpaeInAnima ∧ ¬ M.modusInessendiOriginalis .subiectumCulpaeInCarne) ∧
    M.subiectumInAnimaEstEssentiaPerOriginem ∧
    M.voluntasPrimoInficiturInclinandoAdActum ∧
    M.potentiaSpecialiterInfecta .potentiaGenerativa ∧
    M.cupiditasEstRadixOmniumPeccatorumUtInPluribus ∧
    M.superbiaEstInitiumOmnisPeccatiInIntentione ∧
    M.vitiumCapitaleSecundumSensum .principiumDirectivumFinis ∧
    M.superbiaEstReginaNonEnumerataInterSeptem ∧
    M.bonumNaturaeDiminuitur .inclinatioNaturalisAdVirtutem ∧
    M.radixRationalisManetEtiamInDamnatis ∧
    M.vulnusNaturaeConsequens .ignorantiaInRatione ∧
    M.privatioModiSpecieiOrdinisActusEstPeccatum ∧
    M.morsEstPoenaOriginalisRemovensProhibens ∧
    M.corruptibilitasHominis .secundumNaturamMateriaeExContrariis ∧
    M.maculaAnimaeEstEffectusPeccati ∧
    M.maculaRemanetPostActumPeccati ∧
    M.reatusPoenaeEstDirecteEffectusPeccati ∧
    (¬ M.peccatumEstPoenaPeccatiModo .perSeExVoluntate ∧ M.peccatumEstPoenaPeccatiModo .perAccidensPerRemotionemGratiae) ∧
    M.peccatumAvertensAUltimoFineIncurritPoenamAeternam ∧
    (M.poenaAeternaProportionatur .poenaDamniInfinitaExAversione ∧ ¬ M.poenaSensusEstInfinitaSecundumQuantitatem) ∧
    M.peccatumVenialeIncurritPoenamTemporalem ∧
    M.reatusPostMaculamRemissam.secundumQuid .poenaSatisfactoriaVoluntaria () ∧
    M.poenaSimpliciterOrdinaturAdCulpamPropriam ∧
    (¬ M.puniturQuisProPeccatoAlterius .poenaSpiritualisInBonisAnimae ∧ M.puniturQuisProPeccatoAlterius .poenaSatisfactoriaVoluntaria) :=
  ⟨⟨(thm_I_II_q83_a1 M hB).2.2.2.1, (thm_I_II_q83_a1 M hB).2.2.2.2.1⟩,
   (thm_I_II_q83_a2 M hB).1,
   (thm_I_II_q83_a3 M hB).1,
   (thm_I_II_q83_a4 M hB).1,
   (thm_I_II_q84_a1 M hB).2.2.1,
   (thm_I_II_q84_a2 M hB).1,
   (thm_I_II_q84_a3 M hB).1,
   (thm_I_II_q84_a4 M hB).2.2.2.2.2.2.2.1,
   (thm_I_II_q85_a1 M hB).2.1,
   (thm_I_II_q85_a2 M hB).2.2.2.1,
   (thm_I_II_q85_a3 M hB).1,
   (thm_I_II_q85_a4 M hB).2.2.2.2.2.1,
   (thm_I_II_q85_a5 M hB).2.2.2.1,
   (thm_I_II_q85_a6 M hB).2.2.1,
   (thm_I_II_q86_a1 M hB).1,
   (thm_I_II_q86_a2 M hB).1,
   (thm_I_II_q87_a1 M hB).1,
   ⟨(thm_I_II_q87_a2 M hB).1, (thm_I_II_q87_a2 M hB).2.1⟩,
   (thm_I_II_q87_a3 M hB).1,
   ⟨(thm_I_II_q87_a4 M hB).1, (thm_I_II_q87_a4 M hB).2.2.1⟩,
   (thm_I_II_q87_a5 M hB).2.2.1,
   (thm_I_II_q87_a6 M hB).2.1,
   (thm_I_II_q87_a7 M hB).1,
   ⟨(thm_I_II_q87_a8 M hB).2.1, (thm_I_II_q87_a8 M hB).2.2.1⟩⟩

end FormalSumma.Adjudicated.I_II_Q83_Q87_DeVitiisEtPeccatis
