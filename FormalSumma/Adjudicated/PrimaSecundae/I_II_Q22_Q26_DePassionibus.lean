import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_II_Q22_Q26_DePassionibus

/-!
@provenance st_id="I-II.q22.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Natura", "Ratio", "Virtus", "Habitus", "ActusHumanus", "ActusHominis", "Imperium", "Electio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "IdemRe", "DifferensRatione", "AnalogiaEntis", "ObiectumMorale", "MediumRationis", "Conveniens", "Esse", "Accidens", "SecundumSe", "Fruitio", "Ens"]
@english_summary "Adjudicated Lean 4 formalization of cluster I_II_Q22_Q26_DePassionibus (19 articles, ST I-II qq. 22-26: De passionibus animae in generali et de amore) over an open carrier state with explicit IP-0221..IP-0225 bridge premises and full representation of all six non-bijective Disputatio articles."
-/

namespace FormalSumma.Adjudicated.I_II_Q22_Q26_DePassionibus

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q22_Q26_DePassionibus

/-! ## Adjudicated Cluster Vocabulary (`ST I-II, qq. 22-26`) -/

/-- Threefold sense of *pati* (passivity) distinguished in `ST I-II, q. 22, a. 1`. -/
inductive ModusPati where
  | communiterAcceptio
  | proprieCumAbiectoContrario
  | propriissimeInDeterius
  deriving DecidableEq, Repr

/-- Candidate subjects of passion across `ST I-II, q. 22, aa. 1-3`. -/
inductive SubjectumPassionis where
  | coniunctumPerSe
  | animaPerAccidens
  | parsApprehensiva
  | parsAppetitivaSensitiva
  | appetitusIntellectivusVoluntas
  deriving DecidableEq, Repr

/-- Qualification respects (`secundumQuid`) for predicating passion across `ST I-II, q. 22`. -/
inductive RespectusPassionis where
  | secundumTransmutationemCorporis
  | perAccidensExConiuncto
  | perReceptionemSpeciei
  | secundumSimilitudinemEffectus
  deriving DecidableEq, Repr

/-- Two sensitive appetitive powers distinguished by formal object (`ST I-II, q. 23, a. 1`). -/
inductive PotentiaAppetitiva where
  | concupiscibilis
  | irascibilis
  deriving DecidableEq, Repr

/-- Formal active objects dividing sensitive appetite (`ST I-II, q. 23, a. 1`). -/
inductive ObiectumAppetitus where
  | bonumEtMalumSimpliciter
  | bonumEtMalumArduum
  deriving DecidableEq, Repr

/-- Canonical eleven species of passions (`ST I-II, qq. 23, 25, 26`). -/
inductive PassioSpecies where
  | amor
  | odium
  | desiderium
  | fuga
  | gaudium
  | tristitia
  | spes
  | desperatio
  | audacia
  | timor
  | ira
  deriving DecidableEq, Repr

/-- Three-phase Aristotelian motion schema dividing non-contrary passions (`ST I-II, q. 23, a. 4`). -/
inductive GradusMotusPassionis where
  | aptitudoVelInclinatio
  | motusActualis
  | quiesInTermino
  deriving DecidableEq, Repr

/-- Modes of contrariety among passions (`ST I-II, q. 23, aa. 2-3`). -/
inductive SpeciesContrarietatis where
  | secundumContrariaObiecta
  | secundumAccessumEtRecessum
  deriving DecidableEq, Repr

/-- Dual consideration of passions in moral philosophy (`ST I-II, q. 24, aa. 1-2`). -/
inductive ModusConsiderandiMoralis where
  | secundumSe
  | secundumQuodImperataeARatione
  deriving DecidableEq, Repr

/-- Temporal/causal relation of passion to rational judgment (`ST I-II, q. 24, a. 3`). -/
inductive RelatioPassionisAdRationem where
  | antecedens
  | consequensPerModumRedundantiae
  | consequensPerModumElectionis
  deriving DecidableEq, Repr

/-- Natural vs. moral species of a passion (`ST I-II, q. 24, a. 4`). -/
inductive GenusSpecieiPassionis where
  | genusNaturae
  | genusMoris
  deriving DecidableEq, Repr

/-- Order of priority among passions (`ST I-II, q. 25, aa. 1-3`). -/
inductive OrdoPrioritatis where
  | simpliciterEtNature
  | ordineIntentionis
  | ordineGenerationisEtExecutionis
  deriving DecidableEq, Repr

/-- Four terms associated with love distinguished conceptually (`ST I-II, q. 26, a. 3`). -/
inductive NomenAmoris where
  | amor
  | dilectio
  | caritas
  | amicitia
  deriving DecidableEq, Repr

/-- Two analogical kinds of love (`ST I-II, q. 26, a. 4`). -/
inductive DivisioAmoris where
  | amorAmicitiae
  | amorConcupiscentiae
  deriving DecidableEq, Repr

/-- Structural loci within an article's Scholastic *Disputatio* (including `respondeo` for `DirectResp`). -/
inductive LocusDisputationis where
  | obj1
  | obj2
  | obj3
  | sc1
  | res1
  | res2
  | res3
  | res4
  | respondeo
  deriving DecidableEq, Repr

/-- Dialectical relation tagging each many-to-many *Disputatio* edge. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | concededSecundumQuid
  | qualifiedSedContra
  | directRespondeoResolution
  deriving DecidableEq, Repr

/-! ## Canonical Adjudicated State -/

/--
Open, universe-free carrier state for cluster `I_II_Q22_Q26_DePassionibus`.
Every doctrinal claim is stored as an open `Prop` field alongside `ip` and `modalis`,
enabling direct faithful instantiation over `Ω₀` as well as single-field counterfeit
mutations (`Mutant M ∧ ¬ RespondeoBody M`).
-/
structure I_II_Q22_Q26_DePassionibusState where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-0221..IP-0225`). -/
  ip : ImplicitPremisesI_II_Q22_Q26_DePassionibus
  /-- Three-tier Thomistic modality over propositions. -/
  modalis : OrdoModalis
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Q22: Subject of the passions
  patiTripliciter : ModusPati → Prop
  passioRequiritTransmutationemCorporis : Prop
  passioInSubjecto : QualifiedPred SubjectumPassionis RespectusPassionis
  passioPerCausalitatemAnimae : CausalitasModus → Prop
  trahiAdAgensInAppetitu : Prop
  apprehensioTrahitRemAdCognoscentem : Prop
  passioMagisProprieInAppetitivaQuamApprehensiva : Prop
  appetitusSensitivusHabetOrganumCorporale : Prop
  voluntasSineOrganoCorporali : Prop
  passioProprieInAppetituSensitivo : Prop
  -- Q23: Difference of the passions
  passionesDifferuntSecundumObiectumActivum : Prop
  obiectumPropriumPotentiae : PotentiaAppetitiva → ObiectumAppetitus → Prop
  passionesConcupiscibilisDiversaeAbIrascibili : Prop
  passioEstQuidamMotus : Prop
  contrarietasInConcupiscibili : SpeciesContrarietatis → Prop
  contrarietasInIrascibili : SpeciesContrarietatis → Prop
  habetContrariumPassio : PassioSpecies → Prop
  iraCausaturExMaloPraesentiArduo : Prop
  oppositumIraeEstCessatioMotusNonPassio : Prop
  passionesSecundumMotumTriplicem : PassioSpecies → PotentiaAppetitiva → GradusMotusPassionis → Prop
  passionesEiusdemPotentiaeSpecieDiversaeNonContrariae : Prop
  -- Q24: Good and evil in the passions
  bonumEtMalumMoraleInPassionibus : QualifiedPred PassioSpecies ModusConsiderandiMoralis
  subdunturImperioRationisEtVoluntatis : Prop
  imperiumRationisPoliticumNonDespoticum : Prop
  omnisPassioMalaStoicaSententia : Prop
  sententiaPeripateticaModeratioRationis : Prop
  passioModerataPertinetAdVirtutem : Prop
  passioAugmentatBonitatemActus : RelatioPassionisAdRationem → Prop
  passioDiminuitBonitatemVelLaudabilitatem : RelatioPassionisAdRationem → Prop
  passioObscuratIudiciumRationis : RelatioPassionisAdRationem → Prop
  passioBonaVelMalaExSpecie : GenusSpecieiPassionis → Prop
  verecundiaEtMisericordiaBonaExSpecieMoris : Prop
  invidiaMalaExSpecieMoris : Prop
  -- Q25: Order of the passions
  passionesConcupiscibilisPriorSimpliciterIrascibilibus : Prop
  irascibilesPraeordinanturAdConcupiscibiles : Prop
  prioritasConcupiscibilium : OrdoPrioritatis → Prop
  bonumPriusMaloNaturaliter : Prop
  amorPrimaPassioConcupiscibilis : OrdoPrioritatis → Prop
  gaudiumPriusInOrdineIntentionis : Prop
  spesPrimaPassioIrascibilis : Prop
  accessusPriorRecessuInIrascibili : Prop
  quattuorPrincipalesPassiones : PassioSpecies → Prop
  completivaFinisInPrincipales : PassioSpecies → Prop
  inchoativaMotusInPrincipales : PassioSpecies → Prop
  -- Q26: Love (Amor)
  amorPertinetAdAppetitum : Prop
  amorInConcupiscibili : Prop
  amorDistinctusPerGradus : Prop
  amorEstComplacentiaBoni : Prop
  amorEstPassioProprieInAppetituSensitivo : Prop
  amorCoaptatioPrecedensMotumDesiderii : Prop
  quattuorNominaDistinctaRatione : DistinctioReEtRatione NomenAmoris
  amorCommuniorDilectione : Prop
  dilectioPraesupponitElectionem : Prop
  caritasAdditPerfectionemSuperAmorem : Prop
  amicitiaHabetModumHabitus : Prop
  amareEstVelleAlicuiBonum : Prop
  amorDividiturPerAmicitiamEtConcupiscentiam : Prop
  analogiaDivisionisAmoris : QualifiedPred DivisioAmoris AnalogiaEntis

/-! ## Shared *Disputatio* & Implicit-Premise Helpers -/

/-- Bundle of all five core Scholastic/Aristotelian/Patristic implicit premises (`IP-0221..IP-0225`). -/
def allCoreIP (ip : ImplicitPremisesI_II_Q22_Q26_DePassionibus) : Prop :=
  ip.ip_0221_passivitas_analogica_et_transmutatio_corporalis ∧
  ip.ip_0222_individuatio_obiectiva_et_schema_motus_contrarietatis ∧
  ip.ip_0223_psychologia_peripatetica_et_imperium_rationis ∧
  ip.ip_0224_primatus_boni_ordo_intentionis_et_quattuor_principales ∧
  ip.ip_0225_coaptatio_naturalis_electio_et_duplicitas_amoris

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q22_Q26_DePassionibusState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-- Non-bijective 0-reply *DirectResp* pattern (`RESPONDEO -> OBJ_1, OBJ_2, OBJ_3 : DirectResp`). -/
def disputatio_3obj_direct_respondeo (M : I_II_Q22_Q26_DePassionibusState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .respondeo .obj1 .directRespondeoResolution ∧
  M.disputatioEdge ⟨stId⟩ .respondeo .obj2 .directRespondeoResolution ∧
  M.disputatioEdge ⟨stId⟩ .respondeo .obj3 .directRespondeoResolution

/-! ## Article-Level Clauses (`ST I-II, qq. 22-26`) -/

/-- `I-II.q22.a1`: passion belongs *per se* to the composite and *per accidens* to the soul (`IP-0221`). -/
def clause_q22_a1 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  (∀ m : ModusPati, M.patiTripliciter m) ∧
  (M.ip.ip_0221_passivitas_analogica_et_transmutatio_corporalis →
    M.passioRequiritTransmutationemCorporis ∧
    ¬ M.passioInSubjecto.simpliciter .animaPerAccidens ∧
    M.passioInSubjecto.secundumQuid .perAccidensExConiuncto .animaPerAccidens) ∧
  M.passioInSubjecto.simpliciter .coniunctumPerSe ∧
  M.passioPerCausalitatemAnimae .perAccidens ∧
  ¬ M.passioPerCausalitatemAnimae .perSe ∧
  M.disputatioEdge ⟨"I-II.q22.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q22.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q22.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q22.a2`: passion is more properly in the appetitive than in the apprehensive part. -/
def clause_q22_a2 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  M.trahiAdAgensInAppetitu ∧
  M.apprehensioTrahitRemAdCognoscentem ∧
  M.passioMagisProprieInAppetitivaQuamApprehensiva ∧
  ¬ M.passioInSubjecto.simpliciter .parsApprehensiva ∧
  M.passioInSubjecto.secundumQuid .perReceptionemSpeciei .parsApprehensiva ∧
  M.disputatioEdge ⟨"I-II.q22.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q22.a2"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q22.a2"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q22.a3`: passion *simpliciter* is in the sensitive appetite, not the will (`IP-0221`). -/
def clause_q22_a3 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  (M.ip.ip_0221_passivitas_analogica_et_transmutatio_corporalis →
    M.passioInSubjecto.simpliciter .parsAppetitivaSensitiva ∧
    ¬ M.passioInSubjecto.simpliciter .appetitusIntellectivusVoluntas ∧
    M.passioInSubjecto.secundumQuid .secundumSimilitudinemEffectus .appetitusIntellectivusVoluntas) ∧
  M.appetitusSensitivusHabetOrganumCorporale ∧
  M.voluntasSineOrganoCorporali ∧
  M.passioProprieInAppetituSensitivo ∧
  disputatio_3obj_refuted M "I-II.q22.a3"

/-- `I-II.q23.a1`: concupiscible and irascible passions differ specifically by formal object (`IP-0222`). -/
def clause_q23_a1 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  (M.ip.ip_0222_individuatio_obiectiva_et_schema_motus_contrarietatis →
    M.passionesDifferuntSecundumObiectumActivum ∧
    M.passionesConcupiscibilisDiversaeAbIrascibili) ∧
  M.obiectumPropriumPotentiae .concupiscibilis .bonumEtMalumSimpliciter ∧
  M.obiectumPropriumPotentiae .irascibilis .bonumEtMalumArduum ∧
  ¬ M.obiectumPropriumPotentiae .concupiscibilis .bonumEtMalumArduum ∧
  disputatio_3obj_refuted M "I-II.q23.a1"

/-- `I-II.q23.a2` [NON-BIJ]: contrariety of irascible passions includes *accessus/recessus* (`DirectResp:OBJ_1,OBJ_2,OBJ_3`). -/
def clause_q23_a2 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  (M.ip.ip_0222_individuatio_obiectiva_et_schema_motus_contrarietatis →
    M.passioEstQuidamMotus ∧
    M.contrarietasInIrascibili .secundumContrariaObiecta ∧
    M.contrarietasInIrascibili .secundumAccessumEtRecessum) ∧
  M.contrarietasInConcupiscibili .secundumContrariaObiecta ∧
  ¬ M.contrarietasInConcupiscibili .secundumAccessumEtRecessum ∧
  disputatio_3obj_direct_respondeo M "I-II.q23.a2"

/-- `I-II.q23.a3` [NON-BIJ]: anger (*ira*) alone has no contrary passion (`DirectResp:OBJ_1,OBJ_2,OBJ_3`). -/
def clause_q23_a3 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  ¬ M.habetContrariumPassio .ira ∧
  (∀ p : PassioSpecies, p ≠ .ira → M.habetContrariumPassio p) ∧
  M.iraCausaturExMaloPraesentiArduo ∧
  M.oppositumIraeEstCessatioMotusNonPassio ∧
  disputatio_3obj_direct_respondeo M "I-II.q23.a3"

/-- `I-II.q23.a4` [NON-BIJ]: non-contrary passions in the same power differ specifically by motion phase (`DirectResp:OBJ_1,OBJ_2,OBJ_3`). -/
def clause_q23_a4 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  (M.ip.ip_0222_individuatio_obiectiva_et_schema_motus_contrarietatis →
    M.passionesEiusdemPotentiaeSpecieDiversaeNonContrariae) ∧
  M.passionesSecundumMotumTriplicem .amor .concupiscibilis .aptitudoVelInclinatio ∧
  M.passionesSecundumMotumTriplicem .desiderium .concupiscibilis .motusActualis ∧
  M.passionesSecundumMotumTriplicem .gaudium .concupiscibilis .quiesInTermino ∧
  M.passionesSecundumMotumTriplicem .odium .concupiscibilis .aptitudoVelInclinatio ∧
  M.passionesSecundumMotumTriplicem .fuga .concupiscibilis .motusActualis ∧
  M.passionesSecundumMotumTriplicem .tristitia .concupiscibilis .quiesInTermino ∧
  disputatio_3obj_direct_respondeo M "I-II.q23.a4"

/-- `I-II.q24.a1`: moral good and evil apply to passions as subject to reason's *imperium* (`IP-0223`). -/
def clause_q24_a1 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  (M.ip.ip_0223_psychologia_peripatetica_et_imperium_rationis →
    M.subdunturImperioRationisEtVoluntatis ∧
    M.imperiumRationisPoliticumNonDespoticum) ∧
  (∀ p : PassioSpecies,
    ¬ M.bonumEtMalumMoraleInPassionibus.secundumQuid .secundumSe p ∧
    M.bonumEtMalumMoraleInPassionibus.secundumQuid .secundumQuodImperataeARatione p) ∧
  M.disputatioEdge ⟨"I-II.q24.a1"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q24.a1"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q24.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q24.a2`: refutation of Stoic thesis that every passion is morally evil (`IP-0223`). -/
def clause_q24_a2 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  (M.ip.ip_0223_psychologia_peripatetica_et_imperium_rationis →
    ¬ M.omnisPassioMalaStoicaSententia ∧
    M.sententiaPeripateticaModeratioRationis) ∧
  M.passioModerataPertinetAdVirtutem ∧
  disputatio_3obj_refuted M "I-II.q24.a2"

/-- `I-II.q24.a3`: antecedent vs. consequent passion relative to moral goodness/malice. -/
def clause_q24_a3 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  M.passioObscuratIudiciumRationis .antecedens ∧
  M.passioDiminuitBonitatemVelLaudabilitatem .antecedens ∧
  ¬ M.passioAugmentatBonitatemActus .antecedens ∧
  M.passioAugmentatBonitatemActus .consequensPerModumRedundantiae ∧
  M.passioAugmentatBonitatemActus .consequensPerModumElectionis ∧
  M.disputatioEdge ⟨"I-II.q24.a3"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q24.a3"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q24.a3"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q24.a4`: passions can be good or evil *ex sua specie* in *genus moris*, though indifferent in *genus naturae*. -/
def clause_q24_a4 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  ¬ M.passioBonaVelMalaExSpecie .genusNaturae ∧
  M.passioBonaVelMalaExSpecie .genusMoris ∧
  M.verecundiaEtMisericordiaBonaExSpecieMoris ∧
  M.invidiaMalaExSpecieMoris ∧
  M.disputatioEdge ⟨"I-II.q24.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q24.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q24.a4"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q25.a1` [NON-BIJ]: concupiscible passions precede irascible *simpliciter* (`IP-0224`, `DirectResp:OBJ_3`). -/
def clause_q25_a1 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  (M.ip.ip_0224_primatus_boni_ordo_intentionis_et_quattuor_principales →
    M.passionesConcupiscibilisPriorSimpliciterIrascibilibus ∧
    M.prioritasConcupiscibilium .simpliciterEtNature) ∧
  M.irascibilesPraeordinanturAdConcupiscibiles ∧
  M.prioritasConcupiscibilium .ordineIntentionis ∧
  M.disputatioEdge ⟨"I-II.q25.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q25.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q25.a1"⟩ .respondeo .obj3 .directRespondeoResolution

/-- `I-II.q25.a2`: love (*amor*) is the first concupiscible passion in execution; joy in intention (`IP-0224`). -/
def clause_q25_a2 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  (M.ip.ip_0224_primatus_boni_ordo_intentionis_et_quattuor_principales →
    M.bonumPriusMaloNaturaliter ∧
    M.amorPrimaPassioConcupiscibilis .ordineGenerationisEtExecutionis ∧
    M.gaudiumPriusInOrdineIntentionis) ∧
  M.disputatioEdge ⟨"I-II.q25.a2"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q25.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q25.a2"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q25.a3`: hope (*spes*) is the first of the irascible passions. -/
def clause_q25_a3 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  M.spesPrimaPassioIrascibilis ∧
  M.accessusPriorRecessuInIrascibili ∧
  M.disputatioEdge ⟨"I-II.q25.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q25.a3"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q25.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q25.a4`: joy, sadness, hope, and fear are the four principal passions. -/
def clause_q25_a4 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  M.quattuorPrincipalesPassiones .gaudium ∧
  M.quattuorPrincipalesPassiones .tristitia ∧
  M.quattuorPrincipalesPassiones .spes ∧
  M.quattuorPrincipalesPassiones .timor ∧
  M.completivaFinisInPrincipales .gaudium ∧
  M.completivaFinisInPrincipales .tristitia ∧
  M.inchoativaMotusInPrincipales .spes ∧
  M.inchoativaMotusInPrincipales .timor ∧
  M.disputatioEdge ⟨"I-II.q25.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q25.a4"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q25.a4"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q26.a1`: love (*amor*) is in the concupiscible power. -/
def clause_q26_a1 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  M.amorPertinetAdAppetitum ∧
  M.amorInConcupiscibili ∧
  M.amorDistinctusPerGradus ∧
  disputatio_3obj_refuted M "I-II.q26.a1"

/-- `I-II.q26.a2`: love (*amor*) is properly a passion as appetitive coaptation/complacency (`IP-0225`). -/
def clause_q26_a2 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  (M.ip.ip_0225_coaptatio_naturalis_electio_et_duplicitas_amoris →
    M.amorEstComplacentiaBoni ∧
    M.amorEstPassioProprieInAppetituSensitivo) ∧
  M.amorCoaptatioPrecedensMotumDesiderii ∧
  disputatio_3obj_refuted M "I-II.q26.a2"

/-- `I-II.q26.a3` [NON-BIJ]: *amor*, *dilectio*, *caritas*, and *amicitia* differ conceptually (`IP-0225`, `RES_4->SC_1:QUALIFIED_SED_CONTRA`). -/
def clause_q26_a3 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  (M.ip.ip_0225_coaptatio_naturalis_electio_et_duplicitas_amoris →
    M.amorCommuniorDilectione ∧
    M.dilectioPraesupponitElectionem) ∧
  M.quattuorNominaDistinctaRatione.idemRe .amor .dilectio ∧
  M.quattuorNominaDistinctaRatione.differensRatione .amor .dilectio ∧
  M.caritasAdditPerfectionemSuperAmorem ∧
  M.amicitiaHabetModumHabitus ∧
  M.disputatioEdge ⟨"I-II.q26.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q26.a3"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q26.a3"⟩ .res3 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q26.a3"⟩ .res4 .sc1 .qualifiedSedContra

/-- `I-II.q26.a4` [NON-BIJ]: analogical division into *amor amicitiae* (*simpliciter*) and *amor concupiscentiae* (*secundum quid*) (`RES_2->OBJ_3`, `DirectResp:OBJ_2`). -/
def clause_q26_a4 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  M.amareEstVelleAlicuiBonum ∧
  (M.ip.ip_0225_coaptatio_naturalis_electio_et_duplicitas_amoris →
    M.amorDividiturPerAmicitiamEtConcupiscentiam ∧
    M.analogiaDivisionisAmoris.simpliciter .amorAmicitiae ∧
    ¬ M.analogiaDivisionisAmoris.simpliciter .amorConcupiscentiae) ∧
  M.analogiaDivisionisAmoris.secundumQuid .analogiaAttributionis .amorConcupiscentiae ∧
  M.disputatioEdge ⟨"I-II.q26.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q26.a4"⟩ .res2 .obj3 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q26.a4"⟩ .respondeo .obj2 .directRespondeoResolution

/-! ## Question-Level Sub-Bodies & Master `RespondeoBody` -/

/-- Conjunction of `ST I-II, q. 22` (`aa. 1-3`). -/
def BodyQ22 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  clause_q22_a1 M ∧ clause_q22_a2 M ∧ clause_q22_a3 M

/-- Conjunction of `ST I-II, q. 23` (`aa. 1-4`). -/
def BodyQ23 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  clause_q23_a1 M ∧ clause_q23_a2 M ∧ clause_q23_a3 M ∧ clause_q23_a4 M

/-- Conjunction of `ST I-II, q. 24` (`aa. 1-4`). -/
def BodyQ24 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  clause_q24_a1 M ∧ clause_q24_a2 M ∧ clause_q24_a3 M ∧ clause_q24_a4 M

/-- Conjunction of `ST I-II, q. 25` (`aa. 1-4`). -/
def BodyQ25 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  clause_q25_a1 M ∧ clause_q25_a2 M ∧ clause_q25_a3 M ∧ clause_q25_a4 M

/-- Conjunction of `ST I-II, q. 26` (`aa. 1-4`). -/
def BodyQ26 (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  clause_q26_a1 M ∧ clause_q26_a2 M ∧ clause_q26_a3 M ∧ clause_q26_a4 M

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 19 articles of
`ST I-II, qq. 22-26`, non-bijective *Disputatio* edges, and explicit `IP-0221..IP-0225`
bridge premises. Flipping any doctrinal conjunct produces a counterfeit-satisfiable mutant
(`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q22_Q26_DePassionibusState) : Prop :=
  allCoreIP M.ip ∧ BodyQ22 M ∧ BodyQ23 M ∧ BodyQ24 M ∧ BodyQ25 M ∧ BodyQ26 M

/-! ## Question 22: De subiecto passionum animae (`I-II.q22.a1` – `I-II.q22.a3`) -/

/--
@provenance st_id="I-II.q22.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Motus", "Natura"]
@english_summary "Being passive (pati) is said in three ways; proper passion requires corporeal transmutation (IP-0221), so it belongs simpliciter and per se to the hylomorphic composite (coniunctum) and only per accidens / secundum quid to the soul. [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q22_a1 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    (∀ m : ModusPati, M.patiTripliciter m) ∧
    M.passioRequiritTransmutationemCorporis ∧
    M.passioInSubjecto.simpliciter .coniunctumPerSe ∧
    (¬ M.passioInSubjecto.simpliciter .animaPerAccidens ∧
      M.passioInSubjecto.secundumQuid .perAccidensExConiuncto .animaPerAccidens) ∧
    (M.passioPerCausalitatemAnimae .perAccidens ∧ ¬ M.passioPerCausalitatemAnimae .perSe) ∧
    M.disputatioEdge ⟨"I-II.q22.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q22.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q22.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have ⟨⟨hIP221, _, _, _, _⟩, ⟨⟨hTri, hBridge, hConj, hPerAcc, hNotPerSe, hR1, hR2, hR3⟩, _, _⟩, _, _, _, _⟩ := hB
  have ⟨hTrans, hNotSimp, hSec⟩ := hBridge hIP221
  have hDist := distinguo_simpliciter_secundumQuid M.passioInSubjecto .animaPerAccidens .perAccidensExConiuncto hNotSimp hSec
  exact ⟨hTri, hTrans, hConj, hDist, ⟨hPerAcc, hNotPerSe⟩, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q22.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Simpliciter", "SecundumQuid", "Esse", "Motus", "Natura"]
@english_summary "Because appetite is drawn toward things as they are in themselves whereas apprehension draws things into the knower via intentional species, passion belongs more properly to the appetitive part than to the apprehensive part (which suffers only secundum quid). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q22_a2 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    M.trahiAdAgensInAppetitu ∧
    M.apprehensioTrahitRemAdCognoscentem ∧
    M.passioMagisProprieInAppetitivaQuamApprehensiva ∧
    (¬ M.passioInSubjecto.simpliciter .parsApprehensiva ∧
      M.passioInSubjecto.secundumQuid .perReceptionemSpeciei .parsApprehensiva) ∧
    M.disputatioEdge ⟨"I-II.q22.a2"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q22.a2"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q22.a2"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have ⟨_, ⟨_, ⟨hApp, hCog, hMagis, hNotSimp, hSec, hR1, hR2, hR3⟩, _⟩, _, _, _, _⟩ := hB
  have hDist := distinguo_simpliciter_secundumQuid M.passioInSubjecto .parsApprehensiva .perReceptionemSpeciei hNotSimp hSec
  exact ⟨hApp, hCog, hMagis, hDist, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q22.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Simpliciter", "SecundumQuid", "Natura", "Ratio"]
@english_summary "Proper passion requires corporeal transmutation in a bodily organ (IP-0221), placing passion simpliciter in the sensitive appetite and only secundum similitudinem effectus in the intellectual appetite (will). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q22_a3 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    M.passioInSubjecto.simpliciter .parsAppetitivaSensitiva ∧
    (¬ M.passioInSubjecto.simpliciter .appetitusIntellectivusVoluntas ∧
      M.passioInSubjecto.secundumQuid .secundumSimilitudinemEffectus .appetitusIntellectivusVoluntas) ∧
    M.appetitusSensitivusHabetOrganumCorporale ∧
    M.voluntasSineOrganoCorporali ∧
    M.passioProprieInAppetituSensitivo ∧
    disputatio_3obj_refuted M "I-II.q22.a3" := by
  have ⟨⟨hIP221, _, _, _, _⟩, ⟨_, _, ⟨hBridge, hOrg, hNoOrg, hProp, hDisp⟩⟩, _, _, _, _⟩ := hB
  have ⟨hSens, hNotVol, hSecVol⟩ := hBridge hIP221
  have hDist := distinguo_simpliciter_secundumQuid M.passioInSubjecto .appetitusIntellectivusVoluntas .secundumSimilitudinemEffectus hNotVol hSecVol
  exact ⟨hSens, hDist, hOrg, hNoOrg, hProp, hDisp⟩

/-! ## Question 23: De differentia passionum ad invicem (`I-II.q23.a1` – `I-II.q23.a4`) -/

/--
@provenance st_id="I-II.q23.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Simpliciter", "Natura", "Motus"]
@english_summary "Passions are specifically differentiated by their active formal objects (IP-0222); thus concupiscible passions (good/evil simpliciter) differ in species from irascible passions (good/evil arduum). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q23_a1 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    M.passionesDifferuntSecundumObiectumActivum ∧
    M.passionesConcupiscibilisDiversaeAbIrascibili ∧
    M.obiectumPropriumPotentiae .concupiscibilis .bonumEtMalumSimpliciter ∧
    M.obiectumPropriumPotentiae .irascibilis .bonumEtMalumArduum ∧
    ¬ M.obiectumPropriumPotentiae .concupiscibilis .bonumEtMalumArduum ∧
    disputatio_3obj_refuted M "I-II.q23.a1" := by
  have ⟨⟨_, hIP222, _, _, _⟩, _, ⟨⟨hBridge, hConc, hIras, hNotArduum, hDisp⟩, _, _, _⟩, _, _, _⟩ := hB
  have ⟨hDiff, hDiv⟩ := hBridge hIP222
  exact ⟨hDiff, hDiv, hConc, hIras, hNotArduum, hDisp⟩

/--
@provenance st_id="I-II.q23.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Natura"]
@english_summary "Because passion is a kind of motion (IP-0222), irascible passions exhibit twofold contrariety: both by contrary objects (good vs. evil) and by approach vs. withdrawal toward the same arduous object, whereas concupiscible passions have contrariety only by objects. Non-bijective Disputatio: 0 RES, DirectResp:OBJ_1,OBJ_2,OBJ_3."
-/
theorem thm_I_II_q23_a2 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    M.passioEstQuidamMotus ∧
    M.contrarietasInIrascibili .secundumContrariaObiecta ∧
    M.contrarietasInIrascibili .secundumAccessumEtRecessum ∧
    M.contrarietasInConcupiscibili .secundumContrariaObiecta ∧
    ¬ M.contrarietasInConcupiscibili .secundumAccessumEtRecessum ∧
    disputatio_3obj_direct_respondeo M "I-II.q23.a2" := by
  have ⟨⟨_, hIP222, _, _, _⟩, _, ⟨_, ⟨hBridge, hConcObj, hConcNotAcc, hDisp⟩, _, _⟩, _, _, _⟩ := hB
  have ⟨hMot, hIrasObj, hIrasAcc⟩ := hBridge hIP222
  exact ⟨hMot, hIrasObj, hIrasAcc, hConcObj, hConcNotAcc, hDisp⟩

/--
@provenance st_id="I-II.q23.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Natura"]
@english_summary "Anger (ira) is unique among passions in having no contrary passion, because it is provoked by an already present difficult evil whose opposite is mere cessation of motion rather than a contrary passion. Non-bijective Disputatio: 0 RES, DirectResp:OBJ_1,OBJ_2,OBJ_3."
-/
theorem thm_I_II_q23_a3 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    ¬ M.habetContrariumPassio .ira ∧
    (∀ p : PassioSpecies, p ≠ .ira → M.habetContrariumPassio p) ∧
    M.iraCausaturExMaloPraesentiArduo ∧
    M.oppositumIraeEstCessatioMotusNonPassio ∧
    disputatio_3obj_direct_respondeo M "I-II.q23.a3" := by
  have ⟨_, _, ⟨_, _, h23_3, _⟩, _, _, _⟩ := hB
  exact h23_3

/--
@provenance st_id="I-II.q23.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Natura", "Fruitio"]
@english_summary "By the triadic Aristotelian motion schema (IP-0222), a single power contains specifically distinct yet non-contrary passions corresponding to formal aptitude, actual movement, and rest in the term (amor/desiderium/gaudium; odium/fuga/tristitia). Non-bijective Disputatio: 0 RES, DirectResp:OBJ_1,OBJ_2,OBJ_3."
-/
theorem thm_I_II_q23_a4 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    M.passionesEiusdemPotentiaeSpecieDiversaeNonContrariae ∧
    M.passionesSecundumMotumTriplicem .amor .concupiscibilis .aptitudoVelInclinatio ∧
    M.passionesSecundumMotumTriplicem .desiderium .concupiscibilis .motusActualis ∧
    M.passionesSecundumMotumTriplicem .gaudium .concupiscibilis .quiesInTermino ∧
    M.passionesSecundumMotumTriplicem .odium .concupiscibilis .aptitudoVelInclinatio ∧
    M.passionesSecundumMotumTriplicem .fuga .concupiscibilis .motusActualis ∧
    M.passionesSecundumMotumTriplicem .tristitia .concupiscibilis .quiesInTermino ∧
    disputatio_3obj_direct_respondeo M "I-II.q23.a4" := by
  have ⟨⟨_, hIP222, _, _, _⟩, _, ⟨_, _, _, ⟨hBridge, hAm, hDes, hGau, hOd, hFug, hTri, hDisp⟩⟩, _, _, _⟩ := hB
  exact ⟨hBridge hIP222, hAm, hDes, hGau, hOd, hFug, hTri, hDisp⟩

/-! ## Question 24: De bono et malo in passionibus animae (`I-II.q24.a1` – `I-II.q24.a4`) -/

/--
@provenance st_id="I-II.q24.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Ratio", "Imperium", "SecundumSe", "SecundumQuid", "ActusHumanus"]
@english_summary "Considered secundum se, passions are morally indifferent natural movements; considered as subject to the political/royal command (imperium) of reason and will (IP-0223), moral good and evil are found in them. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q24_a1 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    M.subdunturImperioRationisEtVoluntatis ∧
    M.imperiumRationisPoliticumNonDespoticum ∧
    (∀ p : PassioSpecies,
      ¬ M.bonumEtMalumMoraleInPassionibus.secundumQuid .secundumSe p ∧
      M.bonumEtMalumMoraleInPassionibus.secundumQuid .secundumQuodImperataeARatione p) ∧
    M.disputatioEdge ⟨"I-II.q24.a1"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q24.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q24.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have ⟨⟨_, _, hIP223, _, _⟩, _, _, ⟨⟨hBridge, hMor, hR1, hR2, hR3⟩, _, _, _⟩, _, _⟩ := hB
  have ⟨hImp, hPol⟩ := hBridge hIP223
  exact ⟨hImp, hPol, hMor, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q24.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Ratio", "Virtus", "MediumRationis"]
@english_summary "Against the Stoics who collapsed sensitive appetite into erratic reason (IP-0223), the Peripatetic doctrine holds that not every passion is morally evil: passions moderated by reason belong to virtue. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q24_a2 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    ¬ M.omnisPassioMalaStoicaSententia ∧
    M.sententiaPeripateticaModeratioRationis ∧
    M.passioModerataPertinetAdVirtutem ∧
    disputatio_3obj_refuted M "I-II.q24.a2" := by
  have ⟨⟨_, _, hIP223, _, _⟩, _, _, ⟨_, ⟨hBridge, hVirt, hDisp⟩, _, _⟩, _, _⟩ := hB
  have ⟨hNotStoic, hPerip⟩ := hBridge hIP223
  exact ⟨hNotStoic, hPerip, hVirt, hDisp⟩

/--
@provenance st_id="I-II.q24.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Ratio", "Virtus", "Electio", "ActusHumanus"]
@english_summary "Antecedent passion obscures rational judgment and diminishes the praiseworthiness/goodness of an act, whereas consequent passion (by overflow or by choice) increases the moral goodness of an act. [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q24_a3 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    M.passioObscuratIudiciumRationis .antecedens ∧
    M.passioDiminuitBonitatemVelLaudabilitatem .antecedens ∧
    ¬ M.passioAugmentatBonitatemActus .antecedens ∧
    M.passioAugmentatBonitatemActus .consequensPerModumRedundantiae ∧
    M.passioAugmentatBonitatemActus .consequensPerModumElectionis ∧
    M.disputatioEdge ⟨"I-II.q24.a3"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q24.a3"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q24.a3"⟩ .res3 .obj3 .refutedPremise := by
  have ⟨_, _, _, ⟨_, _, h24_3, _⟩, _, _⟩ := hB
  exact h24_3

/--
@provenance st_id="I-II.q24.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "ObiectumMorale", "Ratio", "Natura", "Virtus"]
@english_summary "In their natural genus passions are morally indifferent, but in their moral genus (ex obiecto) some passions are good ex sua specie (e.g., verecundia, misericordia) and others evil ex sua specie (e.g., invidia). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q24_a4 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    ¬ M.passioBonaVelMalaExSpecie .genusNaturae ∧
    M.passioBonaVelMalaExSpecie .genusMoris ∧
    M.verecundiaEtMisericordiaBonaExSpecieMoris ∧
    M.invidiaMalaExSpecieMoris ∧
    M.disputatioEdge ⟨"I-II.q24.a4"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q24.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q24.a4"⟩ .res3 .obj3 .refutedPremise := by
  have ⟨_, _, _, ⟨_, _, _, h24_4⟩, _, _⟩ := hB
  exact h24_4

/-! ## Question 25: De ordine passionum ad invicem (`I-II.q25.a1` – `I-II.q25.a4`) -/

/--
@provenance st_id="I-II.q25.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Simpliciter", "SecundumQuid", "Natura", "Motus"]
@english_summary "Concupiscible passions precede irascible passions simpliciter and naturally (IP-0224), because irascible passions arise from and terminate in concupiscible passions (love/desire through hope/fear to joy/sadness). Non-bijective Disputatio: 2 RES, DirectResp:OBJ_3. [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q25_a1 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    M.passionesConcupiscibilisPriorSimpliciterIrascibilibus ∧
    M.prioritasConcupiscibilium .simpliciterEtNature ∧
    M.irascibilesPraeordinanturAdConcupiscibiles ∧
    M.prioritasConcupiscibilium .ordineIntentionis ∧
    M.disputatioEdge ⟨"I-II.q25.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q25.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q25.a1"⟩ .respondeo .obj3 .directRespondeoResolution := by
  have ⟨⟨_, _, _, hIP224, _⟩, _, _, _, ⟨⟨hBridge, hPrae, hInt, hR1, hR2, hDR⟩, _, _, _⟩, _⟩ := hB
  have ⟨hPrior, hNat⟩ := hBridge hIP224
  exact ⟨hPrior, hNat, hPrae, hInt, hR1, hR2, hDR⟩

/--
@provenance st_id="I-II.q25.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Natura", "Fruitio"]
@english_summary "Because good naturally precedes evil (IP-0224), love (amor) is the first concupiscible passion in the order of generation and execution (preceding desire and joy as well as hatred, aversion, and sorrow), whereas joy is first in intention. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q25_a2 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    M.bonumPriusMaloNaturaliter ∧
    M.amorPrimaPassioConcupiscibilis .ordineGenerationisEtExecutionis ∧
    M.gaudiumPriusInOrdineIntentionis ∧
    M.disputatioEdge ⟨"I-II.q25.a2"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q25.a2"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q25.a2"⟩ .res3 .obj3 .refutedPremise := by
  have ⟨⟨_, _, _, hIP224, _⟩, _, _, _, ⟨_, ⟨hBridge, hR1, hR2, hR3⟩, _, _⟩, _⟩ := hB
  have ⟨hBon, hAm, hGau⟩ := hBridge hIP224
  exact ⟨hBon, hAm, hGau, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q25.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "PerSe", "PerAccidens"]
@english_summary "Because good precedes evil and approach (accessus) precedes withdrawal (recessus), hope (spes) is the first of all irascible passions. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q25_a3 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    M.spesPrimaPassioIrascibilis ∧
    M.accessusPriorRecessuInIrascibili ∧
    M.disputatioEdge ⟨"I-II.q25.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q25.a3"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q25.a3"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have ⟨_, _, _, _, ⟨_, _, h25_3, _⟩, _⟩ := hB
  exact h25_3

/--
@provenance st_id="I-II.q25.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Fruitio", "Natura"]
@english_summary "Joy (gaudium), sadness (tristitia), hope (spes), and fear (timor) are the four principal passions: the first two as completive rests in good and evil, the latter two as principal inchoative movements in the arduous order. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q25_a4 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    M.quattuorPrincipalesPassiones .gaudium ∧
    M.quattuorPrincipalesPassiones .tristitia ∧
    M.quattuorPrincipalesPassiones .spes ∧
    M.quattuorPrincipalesPassiones .timor ∧
    M.completivaFinisInPrincipales .gaudium ∧
    M.completivaFinisInPrincipales .tristitia ∧
    M.inchoativaMotusInPrincipales .spes ∧
    M.inchoativaMotusInPrincipales .timor ∧
    M.disputatioEdge ⟨"I-II.q25.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q25.a4"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q25.a4"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have ⟨_, _, _, _, ⟨_, _, _, h25_4⟩, _⟩ := hB
  exact h25_4

/-! ## Question 26: De passionibus animae in speciali, et primo de amore (`I-II.q26.a1` – `I-II.q26.a4`) -/

/--
@provenance st_id="I-II.q26.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Natura", "Ratio", "Simpliciter"]
@english_summary "Love (amor) belongs to the appetitive power because good is the object of both; since love regards good simpliciter rather than arduous good, it is in the concupiscible power (distinctly across natural, sensitive, and intellectual appetites). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q26_a1 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    M.amorPertinetAdAppetitum ∧
    M.amorInConcupiscibili ∧
    M.amorDistinctusPerGradus ∧
    disputatio_3obj_refuted M "I-II.q26.a1" := by
  have ⟨_, _, _, _, _, ⟨h26_1, _, _, _⟩⟩ := hB
  exact h26_1

/--
@provenance st_id="I-II.q26.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Motus", "Natura", "Conveniens"]
@english_summary "Because a natural agent first induces formal coaptation/complacency before actual movement (IP-0225), love (amor) is properly a passion in the sensitive appetite as the primary complacentia boni preceding desire. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q26_a2 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    M.amorEstComplacentiaBoni ∧
    M.amorEstPassioProprieInAppetituSensitivo ∧
    M.amorCoaptatioPrecedensMotumDesiderii ∧
    disputatio_3obj_refuted M "I-II.q26.a2" := by
  have ⟨⟨_, _, _, _, hIP225⟩, _, _, _, _, ⟨_, ⟨hBridge, hCoapt, hDisp⟩, _, _⟩⟩ := hB
  have ⟨hComp, hProp⟩ := hBridge hIP225
  exact ⟨hComp, hProp, hCoapt, hDisp⟩

/--
@provenance st_id="I-II.q26.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "Electio", "Habitus", "IdemRe", "DifferensRatione", "Ratio"]
@english_summary "Amor, dilectio, caritas, and amicitia differ conceptually (IP-0225): amor is widest (extending to sensitive passion), dilectio presupposes rational electio, caritas adds supreme valuation, and amicitia has the mode of a habit. Non-bijective Disputatio: 4 RES, RES_4->SC_1:QUALIFIED_SED_CONTRA. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q26_a3 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    M.amorCommuniorDilectione ∧
    M.dilectioPraesupponitElectionem ∧
    (M.quattuorNominaDistinctaRatione.idemRe .amor .dilectio ∧
      M.quattuorNominaDistinctaRatione.differensRatione .amor .dilectio) ∧
    M.caritasAdditPerfectionemSuperAmorem ∧
    M.amicitiaHabetModumHabitus ∧
    M.disputatioEdge ⟨"I-II.q26.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q26.a3"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q26.a3"⟩ .res3 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q26.a3"⟩ .res4 .sc1 .qualifiedSedContra := by
  have ⟨⟨_, _, _, _, hIP225⟩, _, _, _, _, ⟨_, _, ⟨hBridge, hId, hDiff, hCar, hAmic, hR1, hR2, hR3, hR4⟩, _⟩⟩ := hB
  have ⟨hComm, hElec⟩ := hBridge hIP225
  exact ⟨hComm, hElec, ⟨hId, hDiff⟩, hCar, hAmic, hR1, hR2, hR3, hR4⟩

/--
@provenance st_id="I-II.q26.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PassioAnimae", "AnalogiaEntis", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens"]
@english_summary "Following Aristotle's 'amare est velle alicui bonum' (IP-0225), love divides analogically into amor amicitiae (loved per se and simpliciter) and amor concupiscentiae (loved secundum quid for another). Non-bijective Disputatio: 2 RES (RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_3:REFUTED_PREMISE), DirectResp:OBJ_2."
-/
theorem thm_I_II_q26_a4 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    M.amareEstVelleAlicuiBonum ∧
    M.amorDividiturPerAmicitiamEtConcupiscentiam ∧
    M.analogiaDivisionisAmoris.simpliciter .amorAmicitiae ∧
    (¬ M.analogiaDivisionisAmoris.simpliciter .amorConcupiscentiae ∧
      M.analogiaDivisionisAmoris.secundumQuid .analogiaAttributionis .amorConcupiscentiae) ∧
    M.disputatioEdge ⟨"I-II.q26.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q26.a4"⟩ .res2 .obj3 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q26.a4"⟩ .respondeo .obj2 .directRespondeoResolution := by
  have ⟨⟨_, _, _, _, hIP225⟩, _, _, _, _, ⟨_, _, _, ⟨hVelle, hBridge, hSec, hR1, hR2, hDR⟩⟩⟩ := hB
  have ⟨hDiv, hAmic, hNotSimpConc⟩ := hBridge hIP225
  have hDist := distinguo_simpliciter_secundumQuid M.analogiaDivisionisAmoris .amorConcupiscentiae .analogiaAttributionis hNotSimpConc hSec
  exact ⟨hVelle, hDiv, hAmic, hDist, hR1, hR2, hDR⟩

/-! ## Landmark Non-Bijective *Disputatio*, Physics-Invariance, & Cluster Summary Theorems -/

/--
Certifies all six non-bijective *Disputatio* structures explicitly documented in the packet:
- 0-RES `DirectResp:OBJ_1,OBJ_2,OBJ_3`: `I-II.q23.a2`, `I-II.q23.a3`, `I-II.q23.a4`
- 2-RES + `DirectResp:OBJ_3`: `I-II.q25.a1`
- 4-RES + `RES_4->SC_1:QUALIFIED_SED_CONTRA`: `I-II.q26.a3`
- 2-RES (`RES_2->OBJ_3`) + `DirectResp:OBJ_2`: `I-II.q26.a4`
-/
theorem disputatio_all_6_non_bijective (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    disputatio_3obj_direct_respondeo M "I-II.q23.a2" ∧
    disputatio_3obj_direct_respondeo M "I-II.q23.a3" ∧
    disputatio_3obj_direct_respondeo M "I-II.q23.a4" ∧
    (M.disputatioEdge ⟨"I-II.q25.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
      M.disputatioEdge ⟨"I-II.q25.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
      M.disputatioEdge ⟨"I-II.q25.a1"⟩ .respondeo .obj3 .directRespondeoResolution) ∧
    (M.disputatioEdge ⟨"I-II.q26.a3"⟩ .res1 .obj1 .refutedPremise ∧
      M.disputatioEdge ⟨"I-II.q26.a3"⟩ .res2 .obj2 .refutedPremise ∧
      M.disputatioEdge ⟨"I-II.q26.a3"⟩ .res3 .obj3 .refutedPremise ∧
      M.disputatioEdge ⟨"I-II.q26.a3"⟩ .res4 .sc1 .qualifiedSedContra) ∧
    (M.disputatioEdge ⟨"I-II.q26.a4"⟩ .res1 .obj1 .refutedPremise ∧
      M.disputatioEdge ⟨"I-II.q26.a4"⟩ .res2 .obj3 .refutedPremise ∧
      M.disputatioEdge ⟨"I-II.q26.a4"⟩ .respondeo .obj2 .directRespondeoResolution) := by
  exact ⟨(thm_I_II_q23_a2 M hB).2.2.2.2.2,
         (thm_I_II_q23_a3 M hB).2.2.2.2,
         (thm_I_II_q23_a4 M hB).2.2.2.2.2.2.2,
         ⟨(thm_I_II_q25_a1 M hB).2.2.2.2.1,
          (thm_I_II_q25_a1 M hB).2.2.2.2.2.1,
          (thm_I_II_q25_a1 M hB).2.2.2.2.2.2⟩,
         ⟨(thm_I_II_q26_a3 M hB).2.2.2.2.2.1,
          (thm_I_II_q26_a3 M hB).2.2.2.2.2.2.1,
          (thm_I_II_q26_a3 M hB).2.2.2.2.2.2.2.1,
          (thm_I_II_q26_a3 M hB).2.2.2.2.2.2.2.2⟩,
         ⟨(thm_I_II_q26_a4 M hB).2.2.2.2.1,
          (thm_I_II_q26_a4 M hB).2.2.2.2.2.1,
          (thm_I_II_q26_a4 M hB).2.2.2.2.2.2⟩⟩

/--
Physics-invariance theorem: `RespondeoBody` and the core Thomistic psychology and morality
of the passions remain completely invariant under any `PhysicalCosmology` instance (including
`ModernDetachedCosmology` where `IP-PHYS-0221` fails).
-/
theorem passions_invariant_under_modern_cosmology
    [C : PhysicalCosmology]
    (_Pphys : @PhysicalCosmologyPremisesI_II_Q22_Q26_DePassionibus C)
    (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    M.passioProprieInAppetituSensitivo ∧
    M.passionesConcupiscibilisDiversaeAbIrascibili ∧
    ¬ M.omnisPassioMalaStoicaSententia ∧
    M.passionesConcupiscibilisPriorSimpliciterIrascibilibus ∧
    M.amorEstPassioProprieInAppetituSensitivo :=
  ⟨(thm_I_II_q22_a3 M hB).2.2.2.2.1,
   (thm_I_II_q23_a1 M hB).2.1,
   (thm_I_II_q24_a2 M hB).1,
   (thm_I_II_q25_a1 M hB).1,
   (thm_I_II_q26_a2 M hB).2.1⟩

/-- Aggregate certificate tying all 19 article theorems of `I_II_Q22_Q26_DePassionibus` together. -/
theorem thm_cluster_all_19 (M : I_II_Q22_Q26_DePassionibusState) (hB : RespondeoBody M) :
    (¬ M.passioInSubjecto.simpliciter .animaPerAccidens ∧ M.passioInSubjecto.simpliciter .coniunctumPerSe) ∧
    M.passioMagisProprieInAppetitivaQuamApprehensiva ∧
    M.passioProprieInAppetituSensitivo ∧
    M.passionesConcupiscibilisDiversaeAbIrascibili ∧
    M.contrarietasInIrascibili .secundumAccessumEtRecessum ∧
    ¬ M.habetContrariumPassio .ira ∧
    M.passionesEiusdemPotentiaeSpecieDiversaeNonContrariae ∧
    M.subdunturImperioRationisEtVoluntatis ∧
    ¬ M.omnisPassioMalaStoicaSententia ∧
    (M.passioDiminuitBonitatemVelLaudabilitatem .antecedens ∧
      M.passioAugmentatBonitatemActus .consequensPerModumElectionis) ∧
    (¬ M.passioBonaVelMalaExSpecie .genusNaturae ∧ M.passioBonaVelMalaExSpecie .genusMoris) ∧
    M.passionesConcupiscibilisPriorSimpliciterIrascibilibus ∧
    M.amorPrimaPassioConcupiscibilis .ordineGenerationisEtExecutionis ∧
    M.spesPrimaPassioIrascibilis ∧
    (M.quattuorPrincipalesPassiones .gaudium ∧ M.quattuorPrincipalesPassiones .tristitia ∧
      M.quattuorPrincipalesPassiones .spes ∧ M.quattuorPrincipalesPassiones .timor) ∧
    M.amorInConcupiscibili ∧
    M.amorEstPassioProprieInAppetituSensitivo ∧
    M.amorCommuniorDilectione ∧
    (M.analogiaDivisionisAmoris.simpliciter .amorAmicitiae ∧
      ¬ M.analogiaDivisionisAmoris.simpliciter .amorConcupiscentiae) := by
  exact ⟨⟨(thm_I_II_q22_a1 M hB).2.2.2.1.1, (thm_I_II_q22_a1 M hB).2.2.1⟩,
         (thm_I_II_q22_a2 M hB).2.2.1,
         (thm_I_II_q22_a3 M hB).2.2.2.2.1,
         (thm_I_II_q23_a1 M hB).2.1,
         (thm_I_II_q23_a2 M hB).2.2.1,
         (thm_I_II_q23_a3 M hB).1,
         (thm_I_II_q23_a4 M hB).1,
         (thm_I_II_q24_a1 M hB).1,
         (thm_I_II_q24_a2 M hB).1,
         ⟨(thm_I_II_q24_a3 M hB).2.1, (thm_I_II_q24_a3 M hB).2.2.2.2.1⟩,
         ⟨(thm_I_II_q24_a4 M hB).1, (thm_I_II_q24_a4 M hB).2.1⟩,
         (thm_I_II_q25_a1 M hB).1,
         (thm_I_II_q25_a2 M hB).2.1,
         (thm_I_II_q25_a3 M hB).1,
         ⟨(thm_I_II_q25_a4 M hB).1, (thm_I_II_q25_a4 M hB).2.1,
          (thm_I_II_q25_a4 M hB).2.2.1, (thm_I_II_q25_a4 M hB).2.2.2.1⟩,
         (thm_I_II_q26_a1 M hB).2.1,
         (thm_I_II_q26_a2 M hB).2.1,
         (thm_I_II_q26_a3 M hB).1,
         ⟨(thm_I_II_q26_a4 M hB).2.2.1, (thm_I_II_q26_a4 M hB).2.2.2.1.1⟩⟩

end FormalSumma.Adjudicated.I_II_Q22_Q26_DePassionibus
