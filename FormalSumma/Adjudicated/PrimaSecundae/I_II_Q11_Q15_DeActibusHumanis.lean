import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q11_Q15_DeActibusHumanis

/-!
@provenance st_id="I-II.q11.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fruitio", "UltimusFinis", "Beatitudo", "Intentio", "Electio", "Consilium", "Consensus", "Ratio", "Imperium", "Motus", "Natura", "Possibile", "Habitus", "Substantia", "Esse", "Simpliciter", "SecundumQuid", "SecundumSe", "PerSe"]
@english_summary "Adjudicated Lean 4 formalization of cluster I_II_Q11_Q15_DeActibusHumanis (25 articles, ST I-II qq. 11-15) covering enjoyment (fruitio), intention (intentio), choice (electio), counsel (consilium), and consent (consensus) over a non-vacuous carrier state with explicit IP-0111..IP-0115 bridge premises and many-to-many Disputatio proofs including non-bijective I-II.q11.a2."
-/

namespace FormalSumma.Adjudicated.I_II_Q11_Q15_DeActibusHumanis

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q11_Q15_DeActibusHumanis

/-! ## Adjudicated Cluster Vocabulary -/

/-- Powers of the soul relevant to elicited human acts (`ST I-II, qq. 11-15`). -/
inductive PotentiaAnimae where
  | intellectusRatio
  | voluntasAppetitusRationalis
  | appetitusSensitivus
  deriving DecidableEq, Repr

/-- Subject classes across rational, sensitive, and non-cognitive creatures (`ST I-II, q. 11, a. 2; q. 12, a. 5; q. 13, a. 2; q. 15, a. 2`). -/
inductive GradusCreaturae where
  | creaturaRationalis
  | animalBrutum
  | resCognitioneCarens
  deriving DecidableEq, Repr

/-- Respectus separating perfect/proper realization from imperfect participation (`ST I-II, q. 11, aa. 2-4; q. 12, a. 5`). -/
inductive ModusParticipationis where
  | perfecte
  | imperfecte
  deriving DecidableEq, Repr

/-- Classification of ends and means across enjoyment, intention, choice, counsel, and consent. -/
inductive ObiectumFinis where
  | ultimusFinisBeatitudo
  | finisMedius
  | eaQuaeSuntAdFinem
  | potioAmaraDelectabilisPerAliud
  deriving DecidableEq, Repr

/-- Mode of possessing an end: really in act vs. only in intention (`ST I-II, q. 11, a. 4`). -/
inductive ModusPossessionisFinis where
  | realiterInRe
  | inIntentioneTantum
  deriving DecidableEq, Repr

/-- Ordering between two simultaneously intended objects (`ST I-II, q. 12, a. 3`). -/
inductive ModusCoordinationisIntentionum where
  | ordinataAdInvicem
  | nonOrdinataAdInvicem
  deriving DecidableEq, Repr

/-- Consideration of the will's movement toward end and means (`ST I-II, q. 12, a. 4`). -/
inductive ModusMotusVoluntatis where
  | absoluteEtSecundumSe
  | propterFinem
  deriving DecidableEq, Repr

/-- Scope of operable objects regarding human agency and deliberation (`ST I-II, q. 13, a. 4; q. 14, aa. 3-4`). -/
inductive GenusOperabilis where
  | eaQuaePerNosAguntur
  | eaQuaeNonPerNosAguntur
  | resParvaeEtDeterminataeArtes
  | artesConiecturalesEtDubia
  deriving DecidableEq, Repr

/-- Order of rational inquiry in counsel (`ST I-II, q. 14, a. 5`). -/
inductive OrdoProcessusConsilii where
  | resolutoriusAbIntentoAdAgendum
  | compositivusACausisInEffectus
  deriving DecidableEq, Repr

/-- Dual finitude boundaries of practical counsel (`ST I-II, q. 14, a. 6`). -/
inductive LimesConsilii where
  | exPartePrincipiiFinisEtAccepta
  | exParteTerminiStatimAgendum
  deriving DecidableEq, Repr

/-- Higher vs. lower reason in final consent (`ST I-II, q. 15, a. 4`). -/
inductive ParsRationis where
  | ratioSuperior
  | ratioInferior
  deriving DecidableEq, Repr

/-- Structural loci within an article's Scholastic *Disputatio*. -/
inductive LocusDisputationis where
  | obj1
  | obj2
  | obj3
  | obj4
  | sc1
  | res1
  | res2
  | res3
  | res4
  deriving DecidableEq, Repr

/-- Dialectical relation tagging each many-to-many `RES -> OBJ/SC` edge. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-! ## Canonical Adjudicated State -/

/--
Canonical, universe-free carrier state for cluster `I_II_Q11_Q15_DeActibusHumanis`.
Designed for direct instantiation over a faithful model `Ω₀` and minimal single-field
counterfeit mutations (`OBJ-*` / `MUT-*`) satisfying `Mutant M ∧ ¬ RespondeoBody M`.
-/
structure I_II_Q11_Q15_DeActibusHumanisState where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-0111..IP-0115`). -/
  ip : ImplicitPremisesI_II_Q11_Q15_DeActibusHumanis
  /-- Three-tier Thomistic modality separating absolute, suppositional, and possible claims. -/
  modalis : OrdoModalis
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Q11: Fruitio
  fruitioPertinetAdAmoremEtDelectationem : Prop
  bonumEtFinisEstObiectumAppetitus : Prop
  fruitioEstActusPotentiae : PotentiaAnimae → Prop
  fruitioCreaturae : QualifiedPred GradusCreaturae ModusParticipationis
  cognoscitUniversalemRationemFinis : GradusCreaturae → Prop
  imperatSibimetAdFinem : GradusCreaturae → Prop
  fruitioFinis : QualifiedPred ObiectumFinis ModusParticipationis
  voluntasQuiescitSimpliciterInUltimoFine : Prop
  fruitioHabitualis : QualifiedPred ModusPossessionisFinis ModusParticipationis
  -- Q12: Intentio
  intentioEstActusProprieVoluntatis : Prop
  intentioEstActusProprieIntellectus : Prop
  intentioPraesupponitOrdinationemRationis : Prop
  voluntasMovetAliasViresAdFinem : Prop
  intentioPotestEsseFinis : ObiectumFinis → Prop
  nonTantumUltimiFinisIntentio : Prop
  potestSimulDuoIntendere : ModusCoordinationisIntentionum → Prop
  meliusQuodAdPluraValetEligitur : Prop
  motusVoluntatisEstUnusIdemque : ModusMotusVoluntatis → Prop
  finisEstRatioVolendiMedia : Prop
  intentioBrutorum : QualifiedPred GradusCreaturae ModusParticipationis
  -- Q13: Electio
  electioEstSubstantialiterVoluntatis : Prop
  electioEstMaterialiterVoluntatis : Prop
  electioEstFormaliterRationis : Prop
  substantiaActusEstUtMateriaRespectuOrdinis : Prop
  electioConvenitCreaturae : GradusCreaturae → Prop
  appetitusSensitivusDeterminatusAdUnum : Prop
  voluntasIndeterminataRespectuParticularium : Prop
  electioCaditSuper : ObiectumFinis → Prop
  finisUtSicEstPrincipiumNonConclusio : Prop
  electioEstOperabilium : GenusOperabilis → Prop
  electioSemperEstHumanorumActuum : Prop
  electioSolumPossibilium : Prop
  electioCaditInImpossibile : Prop
  impossibilisConclusioNonSequiturExPossibili : Prop
  electioMediaPossibiliaProponit : Prop
  homoLibereEligit : Prop
  homoExNecessitateEligit : Prop
  homoExNecessitateVultBeatitudinem : Prop
  ratioApprehenditDefectumInBonisParticularibus : Prop
  -- Q14: Consilium
  consiliumEstInquisitioRationis : Prop
  electioConsequiturIudiciumConsilii : Prop
  actionesSuntCircaSingulariaContingentiaIncerta : Prop
  consiliumCaditSuper : ObiectumFinis → Prop
  finisUtPrincipiumSupponiturInConsilio : Prop
  consiliumEstOperabilium : GenusOperabilis → Prop
  consiliumPertinetAdContingentiaSingularia : Prop
  consiliumDeOmnibusQuaeAguntur : Prop
  consiliumExcluditResParvasEtDeterminatasArtes : Prop
  consiliumAdmittitArtesConiecturalesEtDubia : Prop
  consiliumProceditOrdine : OrdoProcessusConsilii → Prop
  finisEstPriorInIntentionePosteriusInEsse : Prop
  consiliumEstFinitumInActu : LimesConsilii → Prop
  consiliumProceditInInfinitumInActu : Prop
  consiliumPotestEsseInfinitumPotentia : Prop
  -- Q15: Consensus
  consensusEstActusPotentiae : PotentiaAnimae → Prop
  consensusImportatApplicationemAppetitusCumComplacentia : Prop
  consensusProprieConvenit : GradusCreaturae → Prop
  brutaNonHabentPotestatemApplicandiMotum : Prop
  consensusProprieCaditSuper : ObiectumFinis → Prop
  applicatioAppetitusAdFinemEstSimplexVoluntas : Prop
  consensusPraesupponitDeterminationemConsilii : Prop
  consensusInActumPertinetAd : ParsRationis → Prop
  finalisSententiaPertinetAdRationemSuperiorem : Prop
  ratioSuperiorIncluditVoluntatemInConsensu : Prop

/-! ## Shared Disputatio & IP Helpers -/

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q11_Q15_DeActibusHumanisState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-- Conjunction of all five non-physical Scholastic bridge premises (`IP-0111`..`IP-0115`). -/
def allNonPhysicalIP (ip : ImplicitPremisesI_II_Q11_Q15_DeActibusHumanis) : Prop :=
  ip.ip_0111_fruitio_appetitiva_et_quies_in_ultimo_fine ∧
  ip.ip_0112_intentio_voluntatis_ordinata_per_rationem ∧
  ip.ip_0113_electio_contingentium_et_libertas_arbitrii ∧
  ip.ip_0114_consilium_resolutorium_et_finitudo_principiorum ∧
  ip.ip_0115_consensus_appetitivus_et_imperium_superius

/-! ## Article-Level Core Clauses Composing `RespondeoBody` -/

/-- `I-II.q11.a1`: enjoyment is an act of the appetitive power (`IP-0111`). -/
def clause_q11_a1 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0111_fruitio_appetitiva_et_quies_in_ultimo_fine →
    M.fruitioPertinetAdAmoremEtDelectationem ∧
    M.bonumEtFinisEstObiectumAppetitus ∧
    M.fruitioEstActusPotentiae .voluntasAppetitusRationalis ∧
    ¬ M.fruitioEstActusPotentiae .intellectusRatio) ∧
  disputatio_3obj_refuted M "I-II.q11.a1"

/-- `I-II.q11.a2` [NON-BIJ]: rational creatures enjoy perfectly; brutes imperfectly; non-cognitive things not at all. -/
def clause_q11_a2 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.fruitioCreaturae.simpliciter .creaturaRationalis ∧
  M.fruitioCreaturae.secundumQuid .perfecte .creaturaRationalis ∧
  ¬ M.fruitioCreaturae.simpliciter .animalBrutum ∧
  M.fruitioCreaturae.secundumQuid .imperfecte .animalBrutum ∧
  ¬ M.fruitioCreaturae.simpliciter .resCognitioneCarens ∧
  ¬ M.fruitioCreaturae.secundumQuid .perfecte .resCognitioneCarens ∧
  ¬ M.fruitioCreaturae.secundumQuid .imperfecte .resCognitioneCarens ∧
  M.cognoscitUniversalemRationemFinis .creaturaRationalis ∧
  ¬ M.cognoscitUniversalemRationemFinis .animalBrutum ∧
  M.imperatSibimetAdFinem .creaturaRationalis ∧
  ¬ M.imperatSibimetAdFinem .animalBrutum ∧
  M.disputatioEdge ⟨"I-II.q11.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q11.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q11.a2"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q11.a2"⟩ .res4 .sc1 .qualifiedSedContra

/-- `I-II.q11.a3`: enjoyment properly (*simpliciter*) regards only the last end (`IP-0111`). -/
def clause_q11_a3 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0111_fruitio_appetitiva_et_quies_in_ultimo_fine →
    M.fruitioFinis.simpliciter .ultimusFinisBeatitudo ∧
    M.voluntasQuiescitSimpliciterInUltimoFine) ∧
  ¬ M.fruitioFinis.simpliciter .finisMedius ∧
  M.fruitioFinis.secundumQuid .imperfecte .finisMedius ∧
  ¬ M.fruitioFinis.simpliciter .potioAmaraDelectabilisPerAliud ∧
  ¬ M.fruitioFinis.secundumQuid .imperfecte .potioAmaraDelectabilisPerAliud ∧
  M.disputatioEdge ⟨"I-II.q11.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q11.a3"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q11.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q11.a4`: perfect enjoyment is of the end possessed *in re*; imperfect enjoyment is of the end possessed in intention. -/
def clause_q11_a4 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.fruitioHabitualis.simpliciter .realiterInRe ∧
  M.fruitioHabitualis.secundumQuid .perfecte .realiterInRe ∧
  ¬ M.fruitioHabitualis.simpliciter .inIntentioneTantum ∧
  M.fruitioHabitualis.secundumQuid .imperfecte .inIntentioneTantum ∧
  M.disputatioEdge ⟨"I-II.q11.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q11.a4"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q11.a4"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q12.a1`: intention is properly an act of the will ordered by reason (`IP-0112`). -/
def clause_q12_a1 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0112_intentio_voluntatis_ordinata_per_rationem →
    M.intentioEstActusProprieVoluntatis ∧
    ¬ M.intentioEstActusProprieIntellectus ∧
    M.intentioPraesupponitOrdinationemRationis ∧
    M.voluntasMovetAliasViresAdFinem) ∧
  M.disputatioEdge ⟨"I-II.q12.a1"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q12.a1"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q12.a1"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q12.a1"⟩ .res4 .obj4 .distinguishedSecundumQuid

/-- `I-II.q12.a2`: intention is always of an end, though not always of the ultimate end. -/
def clause_q12_a2 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.intentioPotestEsseFinis .ultimusFinisBeatitudo ∧
  M.intentioPotestEsseFinis .finisMedius ∧
  M.nonTantumUltimiFinisIntentio ∧
  disputatio_3obj_refuted M "I-II.q12.a2"

/-- `I-II.q12.a3`: a man can intend two things simultaneously, whether mutually ordered or not. -/
def clause_q12_a3 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.potestSimulDuoIntendere .ordinataAdInvicem ∧
  M.potestSimulDuoIntendere .nonOrdinataAdInvicem ∧
  M.meliusQuodAdPluraValetEligitur ∧
  disputatio_3obj_refuted M "I-II.q12.a3"

/-- `I-II.q12.a4`: intention of the end and volition of the means *propter finem* are one and the same act (`IP-0112`). -/
def clause_q12_a4 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0112_intentio_voluntatis_ordinata_per_rationem →
    M.motusVoluntatisEstUnusIdemque .propterFinem ∧
    ¬ M.motusVoluntatisEstUnusIdemque .absoluteEtSecundumSe ∧
    M.finisEstRatioVolendiMedia) ∧
  M.disputatioEdge ⟨"I-II.q12.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q12.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q12.a4"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q12.a5`: irrational animals do not intend properly, only *secundum quid* as moved by instinct. -/
def clause_q12_a5 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.intentioBrutorum.simpliciter .creaturaRationalis ∧
  ¬ M.intentioBrutorum.simpliciter .animalBrutum ∧
  M.intentioBrutorum.secundumQuid .imperfecte .animalBrutum ∧
  disputatio_3obj_refuted M "I-II.q12.a5"

/-- `I-II.q13.a1`: choice is substantially and materially an act of the will, formally of reason (`IP-0113`). -/
def clause_q13_a1 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0113_electio_contingentium_et_libertas_arbitrii →
    M.electioEstSubstantialiterVoluntatis ∧
    M.electioEstMaterialiterVoluntatis ∧
    M.electioEstFormaliterRationis ∧
    M.substantiaActusEstUtMateriaRespectuOrdinis) ∧
  disputatio_3obj_refuted M "I-II.q13.a1"

/-- `I-II.q13.a2`: choice does not belong to irrational animals whose sensitive appetite is determined to one. -/
def clause_q13_a2 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.electioConvenitCreaturae .creaturaRationalis ∧
  ¬ M.electioConvenitCreaturae .animalBrutum ∧
  M.appetitusSensitivusDeterminatusAdUnum ∧
  M.voluntasIndeterminataRespectuParticularium ∧
  M.disputatioEdge ⟨"I-II.q13.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q13.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q13.a2"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q13.a3`: choice regards the means (and subordinate ends), never the ultimate end as such. -/
def clause_q13_a3 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.electioCaditSuper .eaQuaeSuntAdFinem ∧
  M.electioCaditSuper .finisMedius ∧
  ¬ M.electioCaditSuper .ultimusFinisBeatitudo ∧
  M.finisUtSicEstPrincipiumNonConclusio ∧
  M.disputatioEdge ⟨"I-II.q13.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q13.a3"⟩ .res2 .obj2 .refutedPremise

/-- `I-II.q13.a4`: choice is always concerned with human actions done by us. -/
def clause_q13_a4 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.electioEstOperabilium .eaQuaePerNosAguntur ∧
  ¬ M.electioEstOperabilium .eaQuaeNonPerNosAguntur ∧
  M.electioSemperEstHumanorumActuum ∧
  disputatio_3obj_refuted M "I-II.q13.a4"

/-- `I-II.q13.a5`: choice is only of possible things, never of the impossible (`IP-0113`, `OrdoModalis`). -/
def clause_q13_a5 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0113_electio_contingentium_et_libertas_arbitrii →
    M.electioSolumPossibilium ∧
    ¬ M.electioCaditInImpossibile ∧
    M.impossibilisConclusioNonSequiturExPossibili ∧
    (M.electioMediaPossibiliaProponit →
      M.modalis.necessariumExSuppositione M.electioMediaPossibiliaProponit)) ∧
  M.electioMediaPossibiliaProponit ∧
  disputatio_3obj_refuted M "I-II.q13.a5"

/-- `I-II.q13.a6`: man wills beatitude of necessity, yet chooses particular means freely (`IP-0113`). -/
def clause_q13_a6 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0113_electio_contingentium_et_libertas_arbitrii →
    M.homoLibereEligit ∧
    ¬ M.homoExNecessitateEligit ∧
    M.homoExNecessitateVultBeatitudinem ∧
    M.ratioApprehenditDefectumInBonisParticularibus) ∧
  M.disputatioEdge ⟨"I-II.q13.a6"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q13.a6"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q13.a6"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q14.a1`: counsel is a rational inquiry preceding judgment about uncertain contingent actions (`IP-0114`). -/
def clause_q14_a1 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0114_consilium_resolutorium_et_finitudo_principiorum →
    M.consiliumEstInquisitioRationis ∧
    M.electioConsequiturIudiciumConsilii ∧
    M.actionesSuntCircaSingulariaContingentiaIncerta) ∧
  M.disputatioEdge ⟨"I-II.q14.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q14.a1"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q14.a1"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q14.a2`: counsel presupposes the end as principle and inquires only about means. -/
def clause_q14_a2 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.consiliumCaditSuper .eaQuaeSuntAdFinem ∧
  M.consiliumCaditSuper .finisMedius ∧
  ¬ M.consiliumCaditSuper .ultimusFinisBeatitudo ∧
  M.finisUtPrincipiumSupponiturInConsilio ∧
  M.disputatioEdge ⟨"I-II.q14.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q14.a2"⟩ .res2 .obj2 .refutedPremise

/-- `I-II.q14.a3`: counsel is properly only about contingent singulars done by us. -/
def clause_q14_a3 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.consiliumEstOperabilium .eaQuaePerNosAguntur ∧
  ¬ M.consiliumEstOperabilium .eaQuaeNonPerNosAguntur ∧
  M.consiliumPertinetAdContingentiaSingularia ∧
  M.disputatioEdge ⟨"I-II.q14.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q14.a3"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q14.a3"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q14.a3"⟩ .res4 .obj4 .distinguishedSecundumQuid

/-- `I-II.q14.a4`: counsel does not cover minute matters or fixed-rule arts, only doubtful/conjectural actions. -/
def clause_q14_a4 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  ¬ M.consiliumDeOmnibusQuaeAguntur ∧
  M.consiliumExcluditResParvasEtDeterminatasArtes ∧
  M.consiliumAdmittitArtesConiecturalesEtDubia ∧
  ¬ M.consiliumEstOperabilium .resParvaeEtDeterminataeArtes ∧
  M.consiliumEstOperabilium .artesConiecturalesEtDubia ∧
  disputatio_3obj_refuted M "I-II.q14.a4"

/-- `I-II.q14.a5`: counsel proceeds analytically (*ordine resolutorio*) from future end to immediate act (`IP-0114`). -/
def clause_q14_a5 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0114_consilium_resolutorium_et_finitudo_principiorum →
    M.consiliumProceditOrdine .resolutoriusAbIntentoAdAgendum ∧
    ¬ M.consiliumProceditOrdine .compositivusACausisInEffectus ∧
    M.finisEstPriorInIntentionePosteriusInEsse) ∧
  disputatio_3obj_refuted M "I-II.q14.a5"

/-- `I-II.q14.a6`: counsel is actually finite on both extremes (principle and immediate action), though potentially infinite (`IP-0114`). -/
def clause_q14_a6 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0114_consilium_resolutorium_et_finitudo_principiorum →
    M.consiliumEstFinitumInActu .exPartePrincipiiFinisEtAccepta ∧
    M.consiliumEstFinitumInActu .exParteTerminiStatimAgendum ∧
    ¬ M.consiliumProceditInInfinitumInActu ∧
    M.consiliumPotestEsseInfinitumPotentia) ∧
  M.disputatioEdge ⟨"I-II.q14.a6"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q14.a6"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q14.a6"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q15.a1`: consent is an act of the appetitive power applying itself with complacency (`IP-0115`). -/
def clause_q15_a1 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0115_consensus_appetitivus_et_imperium_superius →
    M.consensusEstActusPotentiae .voluntasAppetitusRationalis ∧
    ¬ M.consensusEstActusPotentiae .intellectusRatio ∧
    M.consensusImportatApplicationemAppetitusCumComplacentia) ∧
  disputatio_3obj_refuted M "I-II.q15.a1"

/-- `I-II.q15.a2`: consent properly belongs only to rational nature, not to irrational animals. -/
def clause_q15_a2 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.consensusProprieConvenit .creaturaRationalis ∧
  ¬ M.consensusProprieConvenit .animalBrutum ∧
  M.brutaNonHabentPotestatemApplicandiMotum ∧
  disputatio_3obj_refuted M "I-II.q15.a2"

/-- `I-II.q15.a3`: consent properly concerns only the means determined by counsel; application to the last end is simple volition. -/
def clause_q15_a3 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  M.consensusProprieCaditSuper .eaQuaeSuntAdFinem ∧
  ¬ M.consensusProprieCaditSuper .ultimusFinisBeatitudo ∧
  M.applicatioAppetitusAdFinemEstSimplexVoluntas ∧
  M.consensusPraesupponitDeterminationemConsilii ∧
  disputatio_3obj_refuted M "I-II.q15.a3"

/-- `I-II.q15.a4`: final consent to act belongs exclusively to higher reason including the will (`IP-0115`). -/
def clause_q15_a4 (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  (M.ip.ip_0115_consensus_appetitivus_et_imperium_superius →
    M.consensusInActumPertinetAd .ratioSuperior ∧
    ¬ M.consensusInActumPertinetAd .ratioInferior ∧
    M.finalisSententiaPertinetAdRationemSuperiorem ∧
    M.ratioSuperiorIncluditVoluntatemInConsensu) ∧
  disputatio_3obj_refuted M "I-II.q15.a4"

/-! ## Master Question-Level & Cluster Body (`RespondeoBody`) -/

def Q11Body (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  clause_q11_a1 M ∧ clause_q11_a2 M ∧ clause_q11_a3 M ∧ clause_q11_a4 M

def Q12Body (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  clause_q12_a1 M ∧ clause_q12_a2 M ∧ clause_q12_a3 M ∧ clause_q12_a4 M ∧ clause_q12_a5 M

def Q13Body (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  clause_q13_a1 M ∧ clause_q13_a2 M ∧ clause_q13_a3 M ∧ clause_q13_a4 M ∧ clause_q13_a5 M ∧ clause_q13_a6 M

def Q14Body (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  clause_q14_a1 M ∧ clause_q14_a2 M ∧ clause_q14_a3 M ∧ clause_q14_a4 M ∧ clause_q14_a5 M ∧ clause_q14_a6 M

def Q15Body (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  clause_q15_a1 M ∧ clause_q15_a2 M ∧ clause_q15_a3 M ∧ clause_q15_a4 M

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 25 articles of
`ST I-II, qq. 11-15` together with explicit `IP-0111..IP-0115` bridge premises.
Negating any individual conjunct yields a counterfeit-satisfiable mutant (`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q11_Q15_DeActibusHumanisState) : Prop :=
  allNonPhysicalIP M.ip ∧
  Q11Body M ∧
  Q12Body M ∧
  Q13Body M ∧
  Q14Body M ∧
  Q15Body M

/-! ## Question 11: De fruitione (`I-II.q11.a1` – `I-II.q11.a4`) -/

/--
@provenance st_id="I-II.q11.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fruitio", "UltimusFinis"]
@english_summary "Enjoyment (fruitio) pertains to love and delight in the longed-for end; since the good and end is the object of appetite, enjoyment is an act of the appetitive power (IP-0111). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q11_a1 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.fruitioPertinetAdAmoremEtDelectationem ∧
    M.bonumEtFinisEstObiectumAppetitus ∧
    M.fruitioEstActusPotentiae .voluntasAppetitusRationalis ∧
    ¬ M.fruitioEstActusPotentiae .intellectusRatio ∧
    disputatio_3obj_refuted M "I-II.q11.a1" := by
  have ⟨⟨hIP111, _, _, _, _⟩, hQ11, _, _, _, _⟩ := hB
  have ⟨hCore, hDisp⟩ := hQ11.1
  have ⟨hAm, hBon, hVol, hNotInt⟩ := hCore hIP111
  exact ⟨hAm, hBon, hVol, hNotInt, hDisp⟩

/--
@provenance st_id="I-II.q11.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fruitio", "Ratio", "Imperium", "Natura", "Simpliciter", "SecundumQuid"]
@english_summary "Non-bijective Disputatio article: enjoyment belongs simpliciter/perfectly to the rational creature knowing the universal ratio finis and commanding itself, imperfectly (secundum quid) to irrational animals via instinct, and in no way to non-cognitive creatures; RES_4 qualifies SC_1. [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->SC_1:QUALIFIED_SED_CONTRA]"
-/
theorem thm_I_II_q11_a2 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.fruitioCreaturae.simpliciter .creaturaRationalis ∧
    M.fruitioCreaturae.secundumQuid .perfecte .creaturaRationalis ∧
    ¬ M.fruitioCreaturae.simpliciter .animalBrutum ∧
    M.fruitioCreaturae.secundumQuid .imperfecte .animalBrutum ∧
    ¬ M.fruitioCreaturae.simpliciter .resCognitioneCarens ∧
    M.cognoscitUniversalemRationemFinis .creaturaRationalis ∧
    ¬ M.cognoscitUniversalemRationemFinis .animalBrutum ∧
    M.imperatSibimetAdFinem .creaturaRationalis ∧
    ¬ M.imperatSibimetAdFinem .animalBrutum ∧
    M.disputatioEdge ⟨"I-II.q11.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q11.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q11.a2"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q11.a2"⟩ .res4 .sc1 .qualifiedSedContra := by
  have ⟨_, hQ11, _, _, _, _⟩ := hB
  have ⟨hRatSimp, hRatPerf, hNotBrutSimp, hBrutImp, hNotResSimp, _, _,
        hCogRat, hNotCogBrut, hImpRat, hNotImpBrut, hE1, hE2, hE3, hE4⟩ := hQ11.2.1
  have hDist :=
    distinguo_simpliciter_secundumQuid M.fruitioCreaturae .animalBrutum .imperfecte hNotBrutSimp hBrutImp
  exact ⟨hRatSimp, hRatPerf, hDist.1, hDist.2, hNotResSimp,
         hCogRat, hNotCogBrut, hImpRat, hNotImpBrut, hE1, hE2, hE3, hE4⟩

/--
@provenance st_id="I-II.q11.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fruitio", "UltimusFinis", "Beatitudo", "Simpliciter", "SecundumQuid"]
@english_summary "Properly (simpliciter), enjoyment is only of the ultimate end (Beatitudo) wherein the will rests completely (IP-0111); intermediate delightful ends enjoy only secondary status (secundum quid), while things desired solely for another are in no way fruit. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q11_a3 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.fruitioFinis.simpliciter .ultimusFinisBeatitudo ∧
    M.voluntasQuiescitSimpliciterInUltimoFine ∧
    ¬ M.fruitioFinis.simpliciter .finisMedius ∧
    M.fruitioFinis.secundumQuid .imperfecte .finisMedius ∧
    ¬ M.fruitioFinis.simpliciter .potioAmaraDelectabilisPerAliud ∧
    ¬ M.fruitioFinis.secundumQuid .imperfecte .potioAmaraDelectabilisPerAliud ∧
    M.disputatioEdge ⟨"I-II.q11.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q11.a3"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q11.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have ⟨⟨hIP111, _, _, _, _⟩, hQ11, _, _, _, _⟩ := hB
  have ⟨hCore, hNotMed, hMedSec, hNotPot, hNotPotSec, hE1, hE2, hE3⟩ := hQ11.2.2.1
  have ⟨hUlt, hQuies⟩ := hCore hIP111
  have hDist :=
    distinguo_simpliciter_secundumQuid M.fruitioFinis .finisMedius .imperfecte hNotMed hMedSec
  exact ⟨hUlt, hQuies, hDist.1, hDist.2, hNotPot, hNotPotSec, hE1, hE2, hE3⟩

/--
@provenance st_id="I-II.q11.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Fruitio", "UltimusFinis", "Intentio", "Simpliciter", "SecundumQuid"]
@english_summary "Perfect enjoyment (simpliciter) is of the last end possessed really (in re), whereas imperfect enjoyment (secundum quid) occurs when the end is possessed in intention only. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q11_a4 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.fruitioHabitualis.simpliciter .realiterInRe ∧
    M.fruitioHabitualis.secundumQuid .perfecte .realiterInRe ∧
    ¬ M.fruitioHabitualis.simpliciter .inIntentioneTantum ∧
    M.fruitioHabitualis.secundumQuid .imperfecte .inIntentioneTantum ∧
    M.disputatioEdge ⟨"I-II.q11.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q11.a4"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q11.a4"⟩ .res3 .obj3 .refutedPremise := by
  have ⟨_, hQ11, _, _, _, _⟩ := hB
  have ⟨hReSimp, hRePerf, hNotInt, hIntImp, hE1, hE2, hE3⟩ := hQ11.2.2.2
  have hDist :=
    distinguo_simpliciter_secundumQuid M.fruitioHabitualis .inIntentioneTantum .imperfecte hNotInt hIntImp
  exact ⟨hReSimp, hRePerf, hDist.1, hDist.2, hE1, hE2, hE3⟩

/-! ## Question 12: De intentione (`I-II.q12.a1` – `I-II.q12.a5`) -/

/--
@provenance st_id="I-II.q12.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "Ratio", "Motus", "Imperium"]
@english_summary "Intention (in aliud tendere) belongs properly to the will as prime mover of the soul's powers to the end, while presupposing the ordering of reason (IP-0112). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q12_a1 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.intentioEstActusProprieVoluntatis ∧
    ¬ M.intentioEstActusProprieIntellectus ∧
    M.intentioPraesupponitOrdinationemRationis ∧
    M.voluntasMovetAliasViresAdFinem ∧
    M.disputatioEdge ⟨"I-II.q12.a1"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q12.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q12.a1"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q12.a1"⟩ .res4 .obj4 .distinguishedSecundumQuid := by
  have ⟨⟨_, hIP112, _, _, _⟩, _, hQ12, _, _, _⟩ := hB
  have ⟨hCore, hE1, hE2, hE3, hE4⟩ := hQ12.1
  have ⟨hVol, hNotInt, hOrd, hMov⟩ := hCore hIP112
  exact ⟨hVol, hNotInt, hOrd, hMov, hE1, hE2, hE3, hE4⟩

/--
@provenance st_id="I-II.q12.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "UltimusFinis", "Motus"]
@english_summary "Although intention always regards an end as terminus of the will's movement, it need not always regard the ultimate end, since an intermediate terminus can also be intended. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q12_a2 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.intentioPotestEsseFinis .ultimusFinisBeatitudo ∧
    M.intentioPotestEsseFinis .finisMedius ∧
    M.nonTantumUltimiFinisIntentio ∧
    disputatio_3obj_refuted M "I-II.q12.a2" := by
  have ⟨_, _, hQ12, _, _, _⟩ := hB
  exact hQ12.2.1

/--
@provenance st_id="I-II.q12.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "UltimusFinis", "Electio"]
@english_summary "One can intend several things at once both when ordered to one another (proximate and ultimate end) and when unsubordinated (preferring one good because it serves multiple purposes). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q12_a3 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.potestSimulDuoIntendere .ordinataAdInvicem ∧
    M.potestSimulDuoIntendere .nonOrdinataAdInvicem ∧
    M.meliusQuodAdPluraValetEligitur ∧
    disputatio_3obj_refuted M "I-II.q12.a3" := by
  have ⟨_, _, hQ12, _, _, _⟩ := hB
  exact hQ12.2.2.1

/--
@provenance st_id="I-II.q12.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "Motus", "Ratio", "SecundumSe", "Simpliciter"]
@english_summary "Considered absolutely (secundum se), willing the end and willing the means are two acts, but willing the means propter finem forms a single unified act of the will because the end is the formal ratio of willing the means (IP-0112). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q12_a4 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.motusVoluntatisEstUnusIdemque .propterFinem ∧
    ¬ M.motusVoluntatisEstUnusIdemque .absoluteEtSecundumSe ∧
    M.finisEstRatioVolendiMedia ∧
    M.disputatioEdge ⟨"I-II.q12.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q12.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q12.a4"⟩ .res3 .obj3 .refutedPremise := by
  have ⟨⟨_, hIP112, _, _, _⟩, _, hQ12, _, _, _⟩ := hB
  have ⟨hCore, hE1, hE2, hE3⟩ := hQ12.2.2.2.1
  have ⟨hProp, hNotAbs, hRat⟩ := hCore hIP112
  exact ⟨hProp, hNotAbs, hRat, hE1, hE2, hE3⟩

/--
@provenance st_id="I-II.q12.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "Natura", "Ratio", "Simpliciter", "SecundumQuid"]
@english_summary "Irrational animals do not intend properly (simpliciter), since rational ordering of means to end belongs to reason alone; they intend only secundum quid as moved by natural instinct under God. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q12_a5 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.intentioBrutorum.simpliciter .creaturaRationalis ∧
    ¬ M.intentioBrutorum.simpliciter .animalBrutum ∧
    M.intentioBrutorum.secundumQuid .imperfecte .animalBrutum ∧
    disputatio_3obj_refuted M "I-II.q12.a5" := by
  have ⟨_, _, hQ12, _, _, _⟩ := hB
  have ⟨hRat, hNotBrut, hBrutSec, hDisp⟩ := hQ12.2.2.2.2
  have hDist :=
    distinguo_simpliciter_secundumQuid M.intentioBrutorum .animalBrutum .imperfecte hNotBrut hBrutSec
  exact ⟨hRat, hDist.1, hDist.2, hDisp⟩

/-! ## Question 13: De electione (`I-II.q13.a1` – `I-II.q13.a6`) -/

/--
@provenance st_id="I-II.q13.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Electio", "Ratio", "Substantia", "Motus"]
@english_summary "Choice (electio) concurs from intellect and will: substantially and materially it is an act of the will, while formally it receives its order from reason (IP-0113). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q13_a1 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.electioEstSubstantialiterVoluntatis ∧
    M.electioEstMaterialiterVoluntatis ∧
    M.electioEstFormaliterRationis ∧
    M.substantiaActusEstUtMateriaRespectuOrdinis ∧
    disputatio_3obj_refuted M "I-II.q13.a1" := by
  have ⟨⟨_, _, hIP113, _, _⟩, _, _, hQ13, _, _⟩ := hB
  have ⟨hCore, hDisp⟩ := hQ13.1
  have ⟨hSub, hMat, hForm, hOrd⟩ := hCore hIP113
  exact ⟨hSub, hMat, hForm, hOrd, hDisp⟩

/--
@provenance st_id="I-II.q13.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Electio", "Natura", "Ratio"]
@english_summary "Choice belongs properly to the rational will, which is indeterminate toward particular goods; irrational animals lack choice because sensitive appetite is naturally determined to one. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q13_a2 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.electioConvenitCreaturae .creaturaRationalis ∧
    ¬ M.electioConvenitCreaturae .animalBrutum ∧
    M.appetitusSensitivusDeterminatusAdUnum ∧
    M.voluntasIndeterminataRespectuParticularium ∧
    M.disputatioEdge ⟨"I-II.q13.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q13.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q13.a2"⟩ .res3 .obj3 .refutedPremise := by
  have ⟨_, _, _, hQ13, _, _⟩ := hB
  exact hQ13.2.1

/--
@provenance st_id="I-II.q13.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Electio", "UltimusFinis"]
@english_summary "Choice regards the means (conclusions of the practical syllogism) and intermediate ends insofar as ordered to a further end, but never the ultimate end as such, which stands as first principle. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE]"
-/
theorem thm_I_II_q13_a3 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.electioCaditSuper .eaQuaeSuntAdFinem ∧
    M.electioCaditSuper .finisMedius ∧
    ¬ M.electioCaditSuper .ultimusFinisBeatitudo ∧
    M.finisUtSicEstPrincipiumNonConclusio ∧
    M.disputatioEdge ⟨"I-II.q13.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q13.a3"⟩ .res2 .obj2 .refutedPremise := by
  have ⟨_, _, _, hQ13, _, _⟩ := hB
  exact hQ13.2.2.1

/--
@provenance st_id="I-II.q13.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Electio", "ActusHumanus"]
@english_summary "Choice is always concerned with human acts done by us, whether the means chosen is itself an action or a thing produced or used through human action. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q13_a4 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.electioEstOperabilium .eaQuaePerNosAguntur ∧
    ¬ M.electioEstOperabilium .eaQuaeNonPerNosAguntur ∧
    M.electioSemperEstHumanorumActuum ∧
    disputatio_3obj_refuted M "I-II.q13.a4" := by
  have ⟨_, _, _, hQ13, _, _⟩ := hB
  exact hQ13.2.2.2.1

/--
@provenance st_id="I-II.q13.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Electio", "Possibile", "Ratio"]
@english_summary "Choice is only of possible things (Possibile): what we do is possible to us, and an impossible conclusion cannot conduce to a possible end (IP-0113, OrdoModalis.supp_impl_poss). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q13_a5 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.electioSolumPossibilium ∧
    ¬ M.electioCaditInImpossibile ∧
    M.impossibilisConclusioNonSequiturExPossibili ∧
    M.modalis.possibile M.electioMediaPossibiliaProponit ∧
    disputatio_3obj_refuted M "I-II.q13.a5" := by
  have ⟨⟨_, _, hIP113, _, _⟩, _, _, hQ13, _, _⟩ := hB
  have ⟨hCore, hProp, hDisp⟩ := hQ13.2.2.2.2.1
  have ⟨hPoss, hNotImp, hNoSeq, hSupp⟩ := hCore hIP113
  have hModPoss := M.modalis.supp_impl_poss M.electioMediaPossibiliaProponit (hSupp hProp)
  exact ⟨hPoss, hNotImp, hNoSeq, hModPoss, hDisp⟩

/--
@provenance st_id="I-II.q13.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Electio", "Beatitudo", "Ratio", "Possibile"]
@english_summary "Man wills Beatitudo by natural necessity, yet chooses particular means freely rather than of necessity, because reason can apprehend some defect in any finite good (IP-0113). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q13_a6 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.homoLibereEligit ∧
    ¬ M.homoExNecessitateEligit ∧
    M.homoExNecessitateVultBeatitudinem ∧
    M.ratioApprehenditDefectumInBonisParticularibus ∧
    M.disputatioEdge ⟨"I-II.q13.a6"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q13.a6"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q13.a6"⟩ .res3 .obj3 .refutedPremise := by
  have ⟨⟨_, _, hIP113, _, _⟩, _, _, hQ13, _, _⟩ := hB
  have ⟨hCore, hE1, hE2, hE3⟩ := hQ13.2.2.2.2.2
  have ⟨hLib, hNotNec, hBeat, hDef⟩ := hCore hIP113
  exact ⟨hLib, hNotNec, hBeat, hDef, hE1, hE2, hE3⟩

/-! ## Question 14: De consilio (`I-II.q14.a1` – `I-II.q14.a6`) -/

/--
@provenance st_id="I-II.q14.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "Electio", "Ratio"]
@english_summary "Because actions concern variable contingent singulars, reason does not pronounce practical judgment for choice without prior inquiry, which is counsel (consilium, IP-0114). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q14_a1 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.consiliumEstInquisitioRationis ∧
    M.electioConsequiturIudiciumConsilii ∧
    M.actionesSuntCircaSingulariaContingentiaIncerta ∧
    M.disputatioEdge ⟨"I-II.q14.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q14.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q14.a1"⟩ .res3 .obj3 .refutedPremise := by
  have ⟨⟨_, _, _, hIP114, _⟩, _, _, _, hQ14, _⟩ := hB
  have ⟨hCore, hE1, hE2, hE3⟩ := hQ14.1
  have ⟨hInq, hElec, hSing⟩ := hCore hIP114
  exact ⟨hInq, hElec, hSing, hE1, hE2, hE3⟩

/--
@provenance st_id="I-II.q14.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "UltimusFinis"]
@english_summary "The end stands as presupposed principle in practical inquiry; hence counsel is not about the ultimate end, but only about the means (and subordinate ends ordered to a further end). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE]"
-/
theorem thm_I_II_q14_a2 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.consiliumCaditSuper .eaQuaeSuntAdFinem ∧
    M.consiliumCaditSuper .finisMedius ∧
    ¬ M.consiliumCaditSuper .ultimusFinisBeatitudo ∧
    M.finisUtPrincipiumSupponiturInConsilio ∧
    M.disputatioEdge ⟨"I-II.q14.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q14.a2"⟩ .res2 .obj2 .refutedPremise := by
  have ⟨_, _, _, _, hQ14, _⟩ := hB
  exact hQ14.2.1

/--
@provenance st_id="I-II.q14.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "ActusHumanus"]
@english_summary "Counsel properly concerns contingent singulars useful for human action, and therefore is about things done by us. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE; RES_4->OBJ_4:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q14_a3 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.consiliumEstOperabilium .eaQuaePerNosAguntur ∧
    ¬ M.consiliumEstOperabilium .eaQuaeNonPerNosAguntur ∧
    M.consiliumPertinetAdContingentiaSingularia ∧
    M.disputatioEdge ⟨"I-II.q14.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q14.a3"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q14.a3"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q14.a3"⟩ .res4 .obj4 .distinguishedSecundumQuid := by
  have ⟨_, _, _, _, hQ14, _⟩ := hB
  exact hQ14.2.2.1

/--
@provenance st_id="I-II.q14.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "Ratio"]
@english_summary "Counsel is not taken about all things we do: minute matters and fixed-rule arts admit no doubt, whereas conjectural arts and doubtful matters require counsel. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q14_a4 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    ¬ M.consiliumDeOmnibusQuaeAguntur ∧
    M.consiliumExcluditResParvasEtDeterminatasArtes ∧
    M.consiliumAdmittitArtesConiecturalesEtDubia ∧
    ¬ M.consiliumEstOperabilium .resParvaeEtDeterminataeArtes ∧
    M.consiliumEstOperabilium .artesConiecturalesEtDubia ∧
    disputatio_3obj_refuted M "I-II.q14.a4" := by
  have ⟨_, _, _, _, hQ14, _⟩ := hB
  exact hQ14.2.2.2.1

/--
@provenance st_id="I-II.q14.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "Intentio", "Esse"]
@english_summary "Because the end is first in intention yet last in execution (esse), counsel proceeds analytically (ordine resolutorio) from the intended future end back to what is to be done at once (IP-0114). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q14_a5 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.consiliumProceditOrdine .resolutoriusAbIntentoAdAgendum ∧
    ¬ M.consiliumProceditOrdine .compositivusACausisInEffectus ∧
    M.finisEstPriorInIntentionePosteriusInEsse ∧
    disputatio_3obj_refuted M "I-II.q14.a5" := by
  have ⟨⟨_, _, _, hIP114, _⟩, _, _, _, hQ14, _⟩ := hB
  have ⟨hCore, hDisp⟩ := hQ14.2.2.2.2.1
  have ⟨hRes, hNotComp, hFin⟩ := hCore hIP114
  exact ⟨hRes, hNotComp, hFin, hDisp⟩

/--
@provenance st_id="I-II.q14.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consilium", "Ratio"]
@english_summary "Counsel is actually finite on both sides—at the presupposed principles and at the immediate actionable conclusion—though potentially infinite across occurrences (IP-0114). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q14_a6 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.consiliumEstFinitumInActu .exPartePrincipiiFinisEtAccepta ∧
    M.consiliumEstFinitumInActu .exParteTerminiStatimAgendum ∧
    ¬ M.consiliumProceditInInfinitumInActu ∧
    M.consiliumPotestEsseInfinitumPotentia ∧
    M.disputatioEdge ⟨"I-II.q14.a6"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q14.a6"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q14.a6"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have ⟨⟨_, _, _, hIP114, _⟩, _, _, _, hQ14, _⟩ := hB
  have ⟨hCore, hE1, hE2, hE3⟩ := hQ14.2.2.2.2.2
  have ⟨hPrinc, hTerm, hNotInf, hPot⟩ := hCore hIP114
  exact ⟨hPrinc, hTerm, hNotInf, hPot, hE1, hE2, hE3⟩

/-! ## Question 15: De consensu (`I-II.q15.a1` – `I-II.q15.a4`) -/

/--
@provenance st_id="I-II.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consensus", "Motus"]
@english_summary "Consent signifies the application of the appetitive movement cleaving to a thing with experiential complacency, and hence is an act of the appetitive power (IP-0115). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q15_a1 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.consensusEstActusPotentiae .voluntasAppetitusRationalis ∧
    ¬ M.consensusEstActusPotentiae .intellectusRatio ∧
    M.consensusImportatApplicationemAppetitusCumComplacentia ∧
    disputatio_3obj_refuted M "I-II.q15.a1" := by
  have ⟨⟨_, _, _, _, hIP115⟩, _, _, _, _, hQ15⟩ := hB
  have ⟨hCore, hDisp⟩ := hQ15.1
  have ⟨hVol, hNotInt, hApp⟩ := hCore hIP115
  exact ⟨hVol, hNotInt, hApp, hDisp⟩

/--
@provenance st_id="I-II.q15.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consensus", "Motus", "Natura", "Ratio"]
@english_summary "Consent properly belongs only to rational nature, which has dominion to apply or withhold its appetitive movement, not to irrational animals moved by natural instinct. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q15_a2 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.consensusProprieConvenit .creaturaRationalis ∧
    ¬ M.consensusProprieConvenit .animalBrutum ∧
    M.brutaNonHabentPotestatemApplicandiMotum ∧
    disputatio_3obj_refuted M "I-II.q15.a2" := by
  have ⟨_, _, _, _, _, hQ15⟩ := hB
  exact hQ15.2.1

/--
@provenance st_id="I-II.q15.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consensus", "Consilium", "UltimusFinis"]
@english_summary "Consent properly concerns only the means judged by counsel; the application of appetite to the ultimate end is simple volition rather than consent. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q15_a3 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.consensusProprieCaditSuper .eaQuaeSuntAdFinem ∧
    ¬ M.consensusProprieCaditSuper .ultimusFinisBeatitudo ∧
    M.applicatioAppetitusAdFinemEstSimplexVoluntas ∧
    M.consensusPraesupponitDeterminationemConsilii ∧
    disputatio_3obj_refuted M "I-II.q15.a3" := by
  have ⟨_, _, _, _, _, hQ15⟩ := hB
  exact hQ15.2.2.1

/--
@provenance st_id="I-II.q15.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Consensus", "Ratio"]
@english_summary "Final decision belongs to the highest judicial power; hence consent to the act belongs exclusively to the higher reason (insofar as reason includes the will, IP-0115). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q15_a4 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.consensusInActumPertinetAd .ratioSuperior ∧
    ¬ M.consensusInActumPertinetAd .ratioInferior ∧
    M.finalisSententiaPertinetAdRationemSuperiorem ∧
    M.ratioSuperiorIncluditVoluntatemInConsensu ∧
    disputatio_3obj_refuted M "I-II.q15.a4" := by
  have ⟨⟨_, _, _, _, hIP115⟩, _, _, _, _, hQ15⟩ := hB
  have ⟨hCore, hDisp⟩ := hQ15.2.2.2
  have ⟨hSup, hNotInf, hFin, hInc⟩ := hCore hIP115
  exact ⟨hSup, hNotInf, hFin, hInc, hDisp⟩

/-! ## Landmark Many-to-Many *Disputatio* & Physics-Invariance Theorems -/

/--
Landmark non-bijective *Disputatio* resolution for `I-II.q11.a2`:
Certifies that `Fruitio` belongs *simpliciter* and perfectly to rational creatures,
only *secundum quid* and imperfectly to irrational animals, and not at all to non-cognitive
things, while `RES_1` distinguishes `OBJ_1` *secundum quid* and `RES_4` qualifies `SC_1`.
-/
theorem disputatio_I_II_q11_a2_non_bijective (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.fruitioCreaturae.simpliciter .creaturaRationalis ∧
    ¬ M.fruitioCreaturae.simpliciter .animalBrutum ∧
    M.fruitioCreaturae.secundumQuid .imperfecte .animalBrutum ∧
    ¬ M.fruitioCreaturae.simpliciter .resCognitioneCarens ∧
    M.disputatioEdge ⟨"I-II.q11.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q11.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q11.a2"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q11.a2"⟩ .res4 .sc1 .qualifiedSedContra := by
  have ⟨h1, _, h3, h4, h5, _, _, _, _, hE1, hE2, hE3, hE4⟩ := thm_I_II_q11_a2 M hB
  exact ⟨h1, h3, h4, h5, hE1, hE2, hE3, hE4⟩

/--
Ordo actuum humanorum synthesis across `ST I-II, qq. 11-15`:
Demonstrates how enjoyment (*fruitio*) rests in the ultimate end, intention tends to the end
(in one unified act with willing the means *propter finem*), counsel analytically investigates
doubtful means, consent applies the appetite to counsel's judgment under higher reason, and
choice freely selects among possible means.
-/
theorem disputatio_I_II_q11_q15_ordo_actuum (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.fruitioFinis.simpliciter .ultimusFinisBeatitudo ∧
    M.motusVoluntatisEstUnusIdemque .propterFinem ∧
    M.consiliumProceditOrdine .resolutoriusAbIntentoAdAgendum ∧
    M.consensusInActumPertinetAd .ratioSuperior ∧
    M.homoLibereEligit ∧
    ¬ M.electioCaditSuper .ultimusFinisBeatitudo ∧
    ¬ M.consiliumCaditSuper .ultimusFinisBeatitudo ∧
    ¬ M.consensusProprieCaditSuper .ultimusFinisBeatitudo := by
  exact ⟨(thm_I_II_q11_a3 M hB).1,
         (thm_I_II_q12_a4 M hB).1,
         (thm_I_II_q14_a5 M hB).1,
         (thm_I_II_q15_a4 M hB).1,
         (thm_I_II_q13_a6 M hB).1,
         (thm_I_II_q13_a3 M hB).2.2.1,
         (thm_I_II_q14_a2 M hB).2.2.1,
         (thm_I_II_q15_a3 M hB).2.1⟩

/--
Physics-invariance corollary for `I_II_Q11_Q15_DeActibusHumanis`:
Even when `PhysicalCosmologyPremisesI_II_Q11_Q15_DeActibusHumanis` is instantiated with
`ModernDetachedCosmology` (failing `IP-PHYS-0111`), all 25 moral-psychological doctrines and
the five core bridge premises (`IP-0111`..`IP-0115`) remain completely valid.
-/
theorem disputatio_I_II_q11_q15_physics_invariant
    (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    (M.fruitioEstActusPotentiae .voluntasAppetitusRationalis ∧
     M.homoLibereEligit ∧
     M.consiliumProceditOrdine .resolutoriusAbIntentoAdAgendum ∧
     M.consensusInActumPertinetAd .ratioSuperior) ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q11_Q15_DeActibusHumanis.ip_phys_0111_motus_naturalis_elementorum_et_caelorum
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨(thm_I_II_q11_a1 M hB).2.2.1,
    (thm_I_II_q13_a6 M hB).1,
    (thm_I_II_q14_a5 M hB).1,
    (thm_I_II_q15_a4 M hB).1⟩,
   core_ip_independent_of_phys_cosmology.2⟩

/-- Aggregate certificate tying all 25 article theorems of `I_II_Q11_Q15_DeActibusHumanis` together. -/
theorem thm_cluster_all_25 (M : I_II_Q11_Q15_DeActibusHumanisState) (hB : RespondeoBody M) :
    M.fruitioEstActusPotentiae .voluntasAppetitusRationalis ∧
    (M.fruitioCreaturae.simpliciter .creaturaRationalis ∧
      M.fruitioCreaturae.secundumQuid .imperfecte .animalBrutum) ∧
    M.fruitioFinis.simpliciter .ultimusFinisBeatitudo ∧
    (M.fruitioHabitualis.simpliciter .realiterInRe ∧
      M.fruitioHabitualis.secundumQuid .imperfecte .inIntentioneTantum) ∧
    M.intentioEstActusProprieVoluntatis ∧
    M.intentioPotestEsseFinis .finisMedius ∧
    M.potestSimulDuoIntendere .nonOrdinataAdInvicem ∧
    M.motusVoluntatisEstUnusIdemque .propterFinem ∧
    ¬ M.intentioBrutorum.simpliciter .animalBrutum ∧
    (M.electioEstMaterialiterVoluntatis ∧ M.electioEstFormaliterRationis) ∧
    ¬ M.electioConvenitCreaturae .animalBrutum ∧
    ¬ M.electioCaditSuper .ultimusFinisBeatitudo ∧
    M.electioSemperEstHumanorumActuum ∧
    M.electioSolumPossibilium ∧
    M.homoLibereEligit ∧
    M.consiliumEstInquisitioRationis ∧
    ¬ M.consiliumCaditSuper .ultimusFinisBeatitudo ∧
    M.consiliumEstOperabilium .eaQuaePerNosAguntur ∧
    ¬ M.consiliumDeOmnibusQuaeAguntur ∧
    M.consiliumProceditOrdine .resolutoriusAbIntentoAdAgendum ∧
    ¬ M.consiliumProceditInInfinitumInActu ∧
    M.consensusEstActusPotentiae .voluntasAppetitusRationalis ∧
    ¬ M.consensusProprieConvenit .animalBrutum ∧
    M.consensusProprieCaditSuper .eaQuaeSuntAdFinem ∧
    M.consensusInActumPertinetAd .ratioSuperior := by
  exact ⟨(thm_I_II_q11_a1 M hB).2.2.1,
         ⟨(thm_I_II_q11_a2 M hB).1, (thm_I_II_q11_a2 M hB).2.2.2.1⟩,
         (thm_I_II_q11_a3 M hB).1,
         ⟨(thm_I_II_q11_a4 M hB).1, (thm_I_II_q11_a4 M hB).2.2.2.1⟩,
         (thm_I_II_q12_a1 M hB).1,
         (thm_I_II_q12_a2 M hB).2.1,
         (thm_I_II_q12_a3 M hB).2.1,
         (thm_I_II_q12_a4 M hB).1,
         (thm_I_II_q12_a5 M hB).2.1,
         ⟨(thm_I_II_q13_a1 M hB).2.1, (thm_I_II_q13_a1 M hB).2.2.1⟩,
         (thm_I_II_q13_a2 M hB).2.1,
         (thm_I_II_q13_a3 M hB).2.2.1,
         (thm_I_II_q13_a4 M hB).2.2.1,
         (thm_I_II_q13_a5 M hB).1,
         (thm_I_II_q13_a6 M hB).1,
         (thm_I_II_q14_a1 M hB).1,
         (thm_I_II_q14_a2 M hB).2.2.1,
         (thm_I_II_q14_a3 M hB).1,
         (thm_I_II_q14_a4 M hB).1,
         (thm_I_II_q14_a5 M hB).1,
         (thm_I_II_q14_a6 M hB).2.2.1,
         (thm_I_II_q15_a1 M hB).1,
         (thm_I_II_q15_a2 M hB).2.1,
         (thm_I_II_q15_a3 M hB).1,
         (thm_I_II_q15_a4 M hB).1⟩

end FormalSumma.Adjudicated.I_II_Q11_Q15_DeActibusHumanis
