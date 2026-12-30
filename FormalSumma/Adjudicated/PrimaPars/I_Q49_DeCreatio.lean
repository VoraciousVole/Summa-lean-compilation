import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology
import FormalSumma.ImplicitPremises.I_Q49_DeCreatio

/-!
@provenance st_id="I.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Accidens", "PerSe", "PerAccidens", "Ratio", "Virtus", "ActusPurus", "CausaEfficiens", "CausaMaterialis", "CausaFormalis", "CausaFinalis", "PotentiaPassiva", "Simpliciter", "SecundumQuid"]
@english_summary "Adjudicated Stage 1b formalization of Summa Theologiae, Prima Pars, q. 49 (I_Q49_DeCreatio, 3 articles: De causa mali). Formalizes good as material and accidental efficient cause of evil (a. 1), God as author of malum poenae and ex consequenti of natural corruptions via the order of the universe while immune from malum culpae (a. 2), and the impossibility of a supreme first principle of evil (a. 3). Integrates Kernel interfaces, isolates IP-0491..IP-0495 explicitly, encodes all 3 bijective Disputatio maps (0 non-bijective), and verifies physics-invariance against PhysicalCosmology (IP-PHYS-0491)."
-/

namespace FormalSumma.Adjudicated.I_Q49_DeCreatio

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_Q49_DeCreatio

/-! ## Auxiliary Structural & Disputatio Types -/

/-- Canonical identifiers for all 3 articles in cluster `I_Q49_DeCreatio`. -/
inductive ArticulusCluster where
  | I_q49_a1
  | I_q49_a2
  | I_q49_a3
  deriving DecidableEq, Repr

/-- Maps each cluster article constructor to its kernel `ArticulusId` provenance tag. -/
def articulusIdOf : ArticulusCluster → ArticulusId
  | .I_q49_a1 => ⟨"I.q49.a1"⟩
  | .I_q49_a2 => ⟨"I.q49.a2"⟩
  | .I_q49_a3 => ⟨"I.q49.a3"⟩

/-- Objection tags up to the maximum objection count in this cluster (6 in `I.q49.a3`). -/
inductive ObjectionTag where
  | obj1 | obj2 | obj3 | obj4 | obj5 | obj6
  deriving DecidableEq, Repr

/-- Reply tags (`Ad primum` .. `Ad sextum`) up to the maximum reply count in this cluster. -/
inductive ReplyTag where
  | res1 | res2 | res3 | res4 | res5 | res6
  deriving DecidableEq, Repr

/-- Sed contra tags (each article in `I_Q49_DeCreatio` carries 1 `Sed contra`). -/
inductive SedContraTag where
  | sc1
  deriving DecidableEq, Repr

/-- Dialectical resolution strategy recorded in the cluster *Disputatio* map. -/
inductive ResolutionMode where
  | refutedPremise
  | distinguishedSecundumQuid
  deriving DecidableEq, Repr

/-- Pure data record describing the *Disputatio* structure of one article in `I_Q49_DeCreatio`. -/
structure DisputatioSignature where
  articulus      : ArticulusCluster
  objectionCount : Nat
  sedContraCount : Nat
  replyCount     : Nat
  bijective      : Bool
  replyMappings  : List (ReplyTag × ObjectionTag × ResolutionMode)
  deriving DecidableEq, Repr

/-- Exact packet-grounded *Disputatio* signature for all 3 articles in `I_Q49_DeCreatio`. -/
def disputatioOf : ArticulusCluster → DisputatioSignature
  | .I_q49_a1 => ⟨.I_q49_a1, 4, 1, 4, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .distinguishedSecundumQuid)]⟩
  | .I_q49_a2 => ⟨.I_q49_a2, 3, 1, 3, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .refutedPremise),
       (.res3, .obj3, .refutedPremise)]⟩
  | .I_q49_a3 => ⟨.I_q49_a3, 6, 1, 6, true,
      [(.res1, .obj1, .refutedPremise),
       (.res2, .obj2, .distinguishedSecundumQuid),
       (.res3, .obj3, .refutedPremise),
       (.res4, .obj4, .refutedPremise),
       (.res5, .obj5, .distinguishedSecundumQuid),
       (.res6, .obj6, .distinguishedSecundumQuid)]⟩

/-- Non-bijective *Disputatio* articles in `I_Q49_DeCreatio`: none (all 3 articles are bijective). -/
def nonBijectiveArticles : List ArticulusCluster := []

/-- Pure relational predicate characterizing a bijective reply-to-objection mapping. -/
def estBijectiva {ResIdx ObjIdx : Type} (rel : ResIdx → ObjIdx → Prop) : Prop :=
  (∀ o : ObjIdx, ∃ r : ResIdx, rel r o ∧ ∀ r' : ResIdx, rel r' o → r' = r) ∧
  (∀ r : ResIdx, ∃ o : ObjIdx, rel r o ∧ ∀ o' : ObjIdx, rel r o' → o' = o)

/-- Relational edge view extracted from `disputatioOf`. -/
def disputatioEdge (a : ArticulusCluster) (r : ReplyTag) (o : ObjectionTag) : Prop :=
  ∃ m : ResolutionMode, (r, o, m) ∈ (disputatioOf a).replyMappings

/-- Every article in `I_Q49_DeCreatio` has `bijective = true` and is absent from `nonBijectiveArticles`. -/
theorem all_articles_bijective_disputatio (a : ArticulusCluster) :
    (disputatioOf a).bijective = true ∧ a ∉ nonBijectiveArticles := by
  cases a <;> simp [disputatioOf, nonBijectiveArticles]

/-! ## Domain-Specific Scholastic Enumerations (`ST I, q. 49`) -/

/-- Four Aristotelian-Thomistic genera of causality (`ST I, q. 49, a. 1`). -/
inductive GenusCausae where
  | causaMaterialis
  | causaFormalis
  | causaFinalis
  | causaEfficiens
  deriving DecidableEq, Repr

/-- Threefold division of evil with respect to divine causality (`ST I, q. 49, a. 2`). -/
inductive GenusMali where
  | malumCulpae
  | malumPoenae
  | malumNaturae
  deriving DecidableEq, Repr

/-- Specific respects in which God or a good creature may be called cause of evil (`ST I, q. 49, aa. 1-2`). -/
inductive RespectusCausalitatisMali where
  | perModumCausaeMaterialis
  | perModumAgentisPerAccidens
  | exConsequentiOrdoUniversi
  | auctorMaliPoenae
  deriving DecidableEq, Repr

/-- Modes of pre-moral vs. moral defect in voluntary agency (`ST I, q. 49, a. 1, ad 3`). -/
inductive RespectusDefectusVoluntatis where
  | nonConsideratioRegulaeAnteActum
  | operatioCumDefectuCulpa
  deriving DecidableEq, Repr

/-- Mode in which a thing is denominated evil (`ST I, q. 49, a. 3, ad 4`). -/
inductive ModusDenominationisMali where
  | perEssentiam
  | perParticipationem
  | perPrivationemParticipationis
  deriving DecidableEq, Repr

/-! ## Canonical Open State Record (`I_Q49_DeCreatioState`) -/

/--
@provenance st_id="I.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Esse", "Accidens", "PerSe", "PerAccidens", "Ratio", "Virtus", "ActusPurus", "CausaEfficiens", "CausaMaterialis", "CausaFormalis", "CausaFinalis", "PotentiaPassiva"]
@english_summary "Open canonical state record for ST I, q. 49 (3 articles: De causa mali). All substantive Thomistic claims are deferred to RespondeoBody so a separate Verifier can instantiate Ω₀ directly and flip individual Prop fields to test counterfeit-satisfiable mutants."
-/
structure I_Q49_DeCreatioState where
  -- Explicit isolated bridge assumptions (IP-0491..IP-0495)
  ip                              : ImplicitPremisesI_Q49_DeCreatio
  -- Kernel backbones
  U                               : Type
  ontologia                       : OntologiaPrima U
  ordoModalis                     : OrdoModalis
  deus                            : U
  -- Bijective Disputatio interface
  hasObjection                    : ArticulusCluster → ObjectionTag → Prop
  hasSedContra                    : ArticulusCluster → SedContraTag → Prop
  hasReply                        : ArticulusCluster → ReplyTag → Prop
  replyResolvesObjection          : ArticulusCluster → ReplyTag → ObjectionTag → ResolutionMode → Prop
  -- Foundational ontology of ens, bonum, and malum (q. 49, aa. 1-3)
  ens                             : U → Prop
  bonum                           : U → Prop
  malum                           : U → Prop
  subiectumMali                   : U → U → Prop
  defectusBoniDebiti              : U → Prop
  privatioFormae                  : U → Prop
  privatioOrdinisAdFinem          : U → Prop
  -- Article 1: Whether good can be the cause of evil?
  causaMali                       : U → U → Prop
  causaMaliSecundumGenus          : GenusCausae → U → U → Prop
  causaMaliModus                  : U → U → CausalitasModus → Prop
  bonumCausaMaliQual              : QualifiedPred (U × U) RespectusCausalitatisMali
  defectusActionisExAgente        : U → Prop
  defectusEffectusExVirtute       : U → U → Prop
  defectusVoluntatisQual          : QualifiedPred U RespectusDefectusVoluntatis
  creaturaRationalis              : U → Prop
  bonumCausaContrariiSibi         : U → U → Prop
  -- Article 2: Whether the supreme good, God, is the cause of evil?
  summaPerfectio                  : U → Prop
  habetDefectum                   : U → Prop
  genusMali                       : GenusMali → U → Prop
  deusCausaMali                   : GenusMali → U → Prop
  deusCausaMaliQual               : QualifiedPred (U × U) RespectusCausalitatisMali
  bonumOrdinisUniversi            : Prop
  requiritPossibiliaDeficere      : Prop
  ordoIustitiae                   : Prop
  causaSecundaDeficiens           : U → Prop
  habetEntitatemEtActionem        : U → Prop
  reduciturInDeum                 : U → Prop
  defectusExCausaSecunda          : U → Prop
  -- Article 3: Whether there is one supreme evil, first cause of all evils?
  primaCausaOmniumBonorum         : U → Prop
  bonumPerEssentiam               : U → Prop
  summumMalum                     : U → Prop
  primaCausaOmniumMalorum         : U → Prop
  denominatioMali                 : ModusDenominationisMali → U → Prop
  diminuitBonumNonConsumpsitTotum : U → Prop
  siMalumIntegrumSeipsumDestruet  : Prop
  perAccidensPosteriorPerSe       : Prop
  privatioOpponiturPotentiae      : U → Prop
  privatioOpponiturActuiPuro      : Prop
  intensioPerRecessumNonAccessum  : Prop
  regressusInInfinitumMalorum     : Prop
  defectusInPaucioribusInNatura   : Prop

/-! ## Explicit Bridge, Disputatio, and Doctrinal Clauses -/

/-- Activates all five isolated bridge assumptions (`IP-0491`..`IP-0495`). -/
def ImplicitPremisesActive (M : I_Q49_DeCreatioState) : Prop :=
  M.ip.IP_0491_privatio_boni_et_causalitas_per_accidens ∧
  M.ip.IP_0492_defectus_voluntatis_ante_culpam ∧
  M.ip.IP_0493_immunitas_actus_puri_et_reductio_entitatis ∧
  M.ip.IP_0494_ordo_universi_et_malum_poenae ∧
  M.ip.IP_0495_impossibilitas_summi_mali_et_prioritas_per_se

/-- Packet-faithful *Disputatio* soundness for all 3 bijective articles in `I_Q49_DeCreatio`
(`I.q49.a1`: 4 OBJ/1 SC/4 RES; `I.q49.a2`: 3 OBJ/1 SC/3 RES; `I.q49.a3`: 6 OBJ/1 SC/6 RES; 0 non-bijective). -/
def DisputatioWellFormed (M : I_Q49_DeCreatioState) : Prop :=
  -- Exact reply-to-objection bijection soundness across all 3 articles
  (∀ a r o m, M.replyResolvesObjection a r o m ↔ (r, o, m) ∈ (disputatioOf a).replyMappings) ∧
  -- I.q49.a1: 4 OBJ, 1 SC, 4 RES
  (M.hasObjection .I_q49_a1 .obj1 ∧ M.hasObjection .I_q49_a1 .obj2 ∧
   M.hasObjection .I_q49_a1 .obj3 ∧ M.hasObjection .I_q49_a1 .obj4 ∧
   M.hasSedContra .I_q49_a1 .sc1 ∧
   M.hasReply .I_q49_a1 .res1 ∧ M.hasReply .I_q49_a1 .res2 ∧
   M.hasReply .I_q49_a1 .res3 ∧ M.hasReply .I_q49_a1 .res4) ∧
  -- I.q49.a2: 3 OBJ, 1 SC, 3 RES
  (M.hasObjection .I_q49_a2 .obj1 ∧ M.hasObjection .I_q49_a2 .obj2 ∧
   M.hasObjection .I_q49_a2 .obj3 ∧
   M.hasSedContra .I_q49_a2 .sc1 ∧
   M.hasReply .I_q49_a2 .res1 ∧ M.hasReply .I_q49_a2 .res2 ∧ M.hasReply .I_q49_a2 .res3) ∧
  -- I.q49.a3: 6 OBJ, 1 SC, 6 RES
  (M.hasObjection .I_q49_a3 .obj1 ∧ M.hasObjection .I_q49_a3 .obj2 ∧
   M.hasObjection .I_q49_a3 .obj3 ∧ M.hasObjection .I_q49_a3 .obj4 ∧
   M.hasObjection .I_q49_a3 .obj5 ∧ M.hasObjection .I_q49_a3 .obj6 ∧
   M.hasSedContra .I_q49_a3 .sc1 ∧
   M.hasReply .I_q49_a3 .res1 ∧ M.hasReply .I_q49_a3 .res2 ∧ M.hasReply .I_q49_a3 .res3 ∧
   M.hasReply .I_q49_a3 .res4 ∧ M.hasReply .I_q49_a3 .res5 ∧ M.hasReply .I_q49_a3 .res6) ∧
  -- No non-bijective articles in this block
  (∀ a, (disputatioOf a).bijective = true ∧ a ∉ nonBijectiveArticles)

/-- `I.q49.a1`: Good is the cause of evil only materially (as subject) and efficiently *per accidens*. -/
def Prop_I_q49_a1 (M : I_Q49_DeCreatioState) : Prop :=
  -- Every being is good; evil is privation of due good in a good subject
  (∀ x, M.ens x → M.bonum x) ∧
  (∀ e, M.malum e →
    M.defectusBoniDebiti e ∧
    M.privatioFormae e ∧
    M.privatioOrdinisAdFinem e ∧
    (∃ c, M.causaMali c e ∧ M.subiectumMali c e)) ∧
  -- Only good (insofar as it is ens) can be a cause of evil
  (∀ c e, M.causaMali c e → M.ens c ∧ M.bonum c) ∧
  -- Four-cause asymmetry: material yes, formal/final no, efficient per accidens only
  (∀ c e, M.causaMali c e →
    (M.subiectumMali c e → M.causaMaliSecundumGenus .causaMaterialis c e) ∧
    ¬ M.causaMaliSecundumGenus .causaFormalis c e ∧
    ¬ M.causaMaliSecundumGenus .causaFinalis c e ∧
    M.causaMaliModus c e CausalitasModus.perAccidens ∧
    ¬ M.causaMaliModus c e CausalitasModus.perSe ∧
    ¬ M.bonumCausaMaliQual.simpliciter (c, e) ∧
    M.bonumCausaMaliQual.secundumQuid .perModumAgentisPerAccidens (c, e)) ∧
  -- Good does not cause the evil contrary to itself (ad 2)
  (∀ c e, M.bonum c → M.malum e → ¬ M.bonumCausaContrariiSibi c e) ∧
  -- Voluntary defect of non-consideration precedes fault without itself being culpa (ad 3)
  (∀ w, M.creaturaRationalis w →
    ¬ M.defectusVoluntatisQual.simpliciter w ∧
    M.defectusVoluntatisQual.secundumQuid .nonConsideratioRegulaeAnteActum w) ∧
  -- Non-vacuous witness of evil caused per accidens by good
  (∃ c e, M.bonum c ∧ M.malum e ∧ M.causaMali c e ∧ M.defectusEffectusExVirtute c e)

/-- `I.q49.a2`: God is never the cause of *malum culpae*, though author of *malum poenae* and
*ex consequenti* cause of natural corruptions via the order of the universe. -/
def Prop_I_q49_a2 (M : I_Q49_DeCreatioState) : Prop :=
  -- God is Actus Purus with highest perfection and zero defect
  M.ontologia.gradus M.deus = GradusEntis.actusPurusDeus ∧
  M.summaPerfectio M.deus ∧
  ¬ M.habetDefectum M.deus ∧
  -- Evil of action / fault stems from defect of agent, so God never causes malum culpae
  (∀ x, M.genusMali .malumCulpae x →
    M.defectusActionisExAgente x ∧ ¬ M.deusCausaMali .malumCulpae x) ∧
  -- God is not cause of evil simpliciter, though cause secundum quid of penalty & natural corruption
  (∀ e, M.malum e →
    ¬ M.deusCausaMaliQual.simpliciter (M.deus, e) ∧
    (M.genusMali .malumPoenae e →
      M.deusCausaMali .malumPoenae e ∧
      M.deusCausaMaliQual.secundumQuid .auctorMaliPoenae (M.deus, e)) ∧
    (M.genusMali .malumNaturae e →
      M.deusCausaMali .malumNaturae e ∧
      M.deusCausaMaliQual.secundumQuid .exConsequentiOrdoUniversi (M.deus, e))) ∧
  -- Intentional primacy of universal order and order of justice (suppositionally necessary)
  M.bonumOrdinisUniversi ∧
  M.requiritPossibiliaDeficere ∧
  M.ordoIustitiae ∧
  M.ordoModalis.necessariumExSuppositione M.requiritPossibiliaDeficere ∧
  -- Reduction of entity/action to God, defect to deficient secondary cause (ad 2)
  (∀ a, M.causaSecundaDeficiens a →
    (M.habetEntitatemEtActionem a → M.reduciturInDeum a) ∧
    M.defectusExCausaSecunda a)

/-- `I.q49.a3`: There is no supreme evil as first principle of all evils, in contrast to the one
first principle of all good (`Deus`). -/
def Prop_I_q49_a3 (M : I_Q49_DeCreatioState) : Prop :=
  -- God is the first principle of all good and essentially good
  M.primaCausaOmniumBonorum M.deus ∧
  M.bonumPerEssentiam M.deus ∧
  -- No supreme evil and no first principle of all evils
  (∀ x, ¬ (M.summumMalum x ∧ M.primaCausaOmniumMalorum x)) ∧
  (∀ x, ¬ M.summumMalum x) ∧
  -- Nothing is evil per essentiam or per participationem, only per privationem participationis (ad 4)
  (∀ x, ¬ M.denominatioMali .perEssentiam x ∧
        ¬ M.denominatioMali .perParticipationem x ∧
        (M.malum x → M.denominatioMali .perPrivationemParticipationis x)) ∧
  -- Evil diminishes good without consuming it wholly; integral evil would destroy itself
  (∀ e, M.malum e → M.diminuitBonumNonConsumpsitTotum e) ∧
  M.siMalumIntegrumSeipsumDestruet ∧
  -- Per accidens is posterior to per se; privation opposes potentia, never Actus Purus (ad 2)
  M.perAccidensPosteriorPerSe ∧
  (∀ x, M.privatioOpponiturPotentiae x → M.ontologia.habetPotentiamPass x) ∧
  ¬ M.privatioOpponiturActuiPuro ∧
  -- Intensity by recessus (ad 3), no infinite regress (ad 6), natural defect in the minority (ad 5)
  M.intensioPerRecessumNonAccessum ∧
  ¬ M.regressusInInfinitumMalorum ∧
  M.defectusInPaucioribusInNatura

/-- Restrictive block-level *Respondeo* hypothesis conjoining explicit `IP-0491`..`IP-0495`,
exact *Disputatio* soundness, and all core doctrinal theses of `ST I, q. 49` (`aa. 1-3`). -/
def RespondeoBody (M : I_Q49_DeCreatioState) : Prop :=
  ImplicitPremisesActive M ∧
  DisputatioWellFormed M ∧
  Prop_I_q49_a1 M ∧
  Prop_I_q49_a2 M ∧
  Prop_I_q49_a3 M

/-! ## Adjudicated Article Theorems (`I.q49.a1` .. `I.q49.a3`, 3 Articles) -/

/--
@provenance st_id="I.q49.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "Accidens", "PerSe", "PerAccidens", "CausaMaterialis", "CausaFormalis", "CausaFinalis", "CausaEfficiens", "Simpliciter", "SecundumQuid"]
@english_summary "Good is the cause of evil only materially (as its subject) and efficiently per accidens, never as formal or final cause nor per se (IP-0491); in voluntary agents pre-moral non-consideration of the rule precedes fault without itself being culpa (IP-0492)."
-/
theorem thm_I_q49_a1 (M : I_Q49_DeCreatioState) (hB : RespondeoBody M) :
    (∀ e, M.malum e →
      M.defectusBoniDebiti e ∧
      ∃ c, M.ens c ∧ M.bonum c ∧
        M.causaMaliSecundumGenus .causaMaterialis c e ∧
        ¬ M.causaMaliSecundumGenus .causaFormalis c e ∧
        ¬ M.causaMaliSecundumGenus .causaFinalis c e ∧
        M.causaMaliModus c e CausalitasModus.perAccidens ∧
        CausalitasModus.perAccidens ≠ CausalitasModus.perSe ∧
        ¬ M.causaMaliModus c e CausalitasModus.perSe ∧
        ¬ M.bonumCausaMaliQual.simpliciter (c, e) ∧
        M.bonumCausaMaliQual.secundumQuid .perModumAgentisPerAccidens (c, e)) ∧
    (∀ w, M.creaturaRationalis w →
      ¬ M.defectusVoluntatisQual.simpliciter w ∧
      M.defectusVoluntatisQual.secundumQuid .nonConsideratioRegulaeAnteActum w) ∧
    (∃ c e, M.bonum c ∧ M.malum e ∧ M.causaMali c e ∧ M.defectusEffectusExVirtute c e) ∧
    (M.replyResolvesObjection .I_q49_a1 .res1 .obj1 .refutedPremise ∧
     M.replyResolvesObjection .I_q49_a1 .res2 .obj2 .distinguishedSecundumQuid ∧
     M.replyResolvesObjection .I_q49_a1 .res3 .obj3 .refutedPremise ∧
     M.replyResolvesObjection .I_q49_a1 .res4 .obj4 .distinguishedSecundumQuid) := by
  obtain ⟨hIP, hDisp, hA1, _, _⟩ := hB
  obtain ⟨_, hMalDef, hOnlyGood, hCauses, _, hVol, hWit⟩ := hA1
  have hModNe : CausalitasModus.perAccidens ≠ CausalitasModus.perSe :=
    M.ip.bridge_IP_0491_causalitas_per_accidens hIP.1 CausalitasModus.perAccidens rfl
  refine ⟨?_, ?_, hWit, ?_⟩
  · intro e he
    obtain ⟨hDef, _, _, c, hCausa, hSubj⟩ := hMalDef e he
    obtain ⟨hEnsC, hBonC⟩ := hOnlyGood c e hCausa
    obtain ⟨hMat, hNoForm, hNoFin, hPerAcc, hNotPerSe, hNotSimp, hSec⟩ := hCauses c e hCausa
    exact ⟨hDef, c, hEnsC, hBonC, hMat hSubj, hNoForm, hNoFin, hPerAcc, hModNe, hNotPerSe, hNotSimp, hSec⟩
  · intro w hw
    obtain ⟨hNotSimp, hSec⟩ := hVol w hw
    exact M.ip.bridge_IP_0492_distinguo_defectus hIP.2.1
      M.defectusVoluntatisQual w .nonConsideratioRegulaeAnteActum hNotSimp hSec
  · refine ⟨?_, ?_, ?_, ?_⟩
    · exact (hDisp.1 .I_q49_a1 .res1 .obj1 .refutedPremise).mpr (by simp [disputatioOf])
    · exact (hDisp.1 .I_q49_a1 .res2 .obj2 .distinguishedSecundumQuid).mpr (by simp [disputatioOf])
    · exact (hDisp.1 .I_q49_a1 .res3 .obj3 .refutedPremise).mpr (by simp [disputatioOf])
    · exact (hDisp.1 .I_q49_a1 .res4 .obj4 .distinguishedSecundumQuid).mpr (by simp [disputatioOf])

/--
@provenance st_id="I.q49.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["ActusPurus", "Esse", "Accidens", "PerAccidens", "Simpliciter", "SecundumQuid", "PotentiaPassiva"]
@english_summary "Because God is ActusPurus with supreme perfection and zero defect (IP-0493), He is never the cause of malum culpae; in intending the good of universal order and justice (IP-0494), He is author of malum poenae and ex consequenti cause of natural corruptions while defect reduces solely to deficient secondary causes."
-/
theorem thm_I_q49_a2 (M : I_Q49_DeCreatioState) (hB : RespondeoBody M) :
    (M.ontologia.esseIdemCumEssentia M.deus ∧
     ¬ M.ontologia.habetPotentiamPass M.deus ∧
     ¬ M.ontologia.materiaPrima M.deus ∧
     M.summaPerfectio M.deus ∧
     ¬ M.habetDefectum M.deus) ∧
    (∀ x, M.genusMali .malumCulpae x → ¬ M.deusCausaMali .malumCulpae x) ∧
    (∀ e, M.malum e →
      ¬ M.deusCausaMaliQual.simpliciter (M.deus, e) ∧
      (M.genusMali .malumPoenae e →
        M.deusCausaMali .malumPoenae e ∧
        M.deusCausaMaliQual.secundumQuid .auctorMaliPoenae (M.deus, e)) ∧
      (M.genusMali .malumNaturae e →
        M.deusCausaMali .malumNaturae e ∧
        M.deusCausaMaliQual.secundumQuid .exConsequentiOrdoUniversi (M.deus, e))) ∧
    (M.bonumOrdinisUniversi ∧
     M.ordoModalis.possibile M.requiritPossibiliaDeficere ∧
     M.ordoIustitiae) ∧
    (∀ a, M.causaSecundaDeficiens a →
      (M.habetEntitatemEtActionem a → M.reduciturInDeum a) ∧
      M.defectusExCausaSecunda a) ∧
    (M.replyResolvesObjection .I_q49_a2 .res1 .obj1 .refutedPremise ∧
     M.replyResolvesObjection .I_q49_a2 .res2 .obj2 .refutedPremise ∧
     M.replyResolvesObjection .I_q49_a2 .res3 .obj3 .refutedPremise) := by
  obtain ⟨hIP, hDisp, _, hA2, _⟩ := hB
  obtain ⟨hGradus, hPerf, hNoDef, hNoCulpa, hQual, hOrd, hReq, hIust, hSupp, hRed⟩ := hA2
  obtain ⟨hEsse, hNoPot, hNoMat⟩ :=
    M.ip.bridge_IP_0493_actusPurus_immunitas hIP.2.2.1 M.ontologia M.deus hGradus
  have hPoss : M.ordoModalis.possibile M.requiritPossibiliaDeficere :=
    M.ip.bridge_IP_0494_ordo_modalis hIP.2.2.2.1 M.ordoModalis M.requiritPossibiliaDeficere hSupp
  refine ⟨⟨hEsse, hNoPot, hNoMat, hPerf, hNoDef⟩, ?_, hQual, ⟨hOrd, hPoss, hIust⟩, hRed, ?_⟩
  · intro x hx
    exact (hNoCulpa x hx).2
  · refine ⟨?_, ?_, ?_⟩
    · exact (hDisp.1 .I_q49_a2 .res1 .obj1 .refutedPremise).mpr (by simp [disputatioOf])
    · exact (hDisp.1 .I_q49_a2 .res2 .obj2 .refutedPremise).mpr (by simp [disputatioOf])
    · exact (hDisp.1 .I_q49_a2 .res3 .obj3 .refutedPremise).mpr (by simp [disputatioOf])

/--
@provenance st_id="I.q49.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Ens", "PerSe", "PerAccidens", "ActusPurus", "PotentiaPassiva", "Ratio", "Virtus"]
@english_summary "There is no supreme evil as first principle of all evils, contrary to the one first principle of good (God): nothing is evil per essentiam, evil never wholly consumes good (integral evil would destroy itself), and per accidens causality is posterior to per se causality (IP-0495). Privation opposes ens in potentia, never ActusPurus; this core metaphysical refutation of dualism holds invariantly across any PhysicalCosmology."
-/
theorem thm_I_q49_a3 (M : I_Q49_DeCreatioState) (hB : RespondeoBody M) :
    (M.primaCausaOmniumBonorum M.deus ∧ M.bonumPerEssentiam M.deus) ∧
    (∀ x, ¬ M.summumMalum x ∧ ¬ (M.summumMalum x ∧ M.primaCausaOmniumMalorum x)) ∧
    (∀ x, ¬ M.denominatioMali .perEssentiam x ∧
          ¬ M.denominatioMali .perParticipationem x ∧
          (M.malum x → M.denominatioMali .perPrivationemParticipationis x)) ∧
    (M.siMalumIntegrumSeipsumDestruet ∧
     M.perAccidensPosteriorPerSe ∧
     ¬ M.ontologia.habetPotentiamPass M.deus ∧
     ¬ M.privatioOpponiturActuiPuro ∧
     M.intensioPerRecessumNonAccessum ∧
     ¬ M.regressusInInfinitumMalorum) ∧
    (∀ (PC : PhysicalCosmology),
      (@PhysicalCosmology.corpusCaelesteIncorruptibile PC ∨
       ¬ @PhysicalCosmology.corpusCaelesteIncorruptibile PC) →
      ∀ x, ¬ M.summumMalum x) ∧
    (M.replyResolvesObjection .I_q49_a3 .res1 .obj1 .refutedPremise ∧
     M.replyResolvesObjection .I_q49_a3 .res2 .obj2 .distinguishedSecundumQuid ∧
     M.replyResolvesObjection .I_q49_a3 .res3 .obj3 .refutedPremise ∧
     M.replyResolvesObjection .I_q49_a3 .res4 .obj4 .refutedPremise ∧
     M.replyResolvesObjection .I_q49_a3 .res5 .obj5 .distinguishedSecundumQuid ∧
     M.replyResolvesObjection .I_q49_a3 .res6 .obj6 .distinguishedSecundumQuid) := by
  obtain ⟨hIP, hDisp, _, hA2, hA3⟩ := hB
  obtain ⟨hGradus, _⟩ := hA2
  obtain ⟨hPrimBon, hBonEss, hNoFirst, hNoSum, hDenom, _, hSelfDest, hPost, _, hNotActPur, hRecess, hNoInf, _⟩ := hA3
  have hNoPot : ¬ M.ontologia.habetPotentiamPass M.deus :=
    M.ip.bridge_IP_0495_privatio_non_opponitur_actui_puro hIP.2.2.2.2 M.ontologia M.deus hGradus
  have hInv : ∀ (PC : PhysicalCosmology),
      (@PhysicalCosmology.corpusCaelesteIncorruptibile PC ∨
       ¬ @PhysicalCosmology.corpusCaelesteIncorruptibile PC) →
      ∀ x, ¬ M.summumMalum x :=
    fun _ _ x => hNoSum x
  refine ⟨⟨hPrimBon, hBonEss⟩, ?_, hDenom, ⟨hSelfDest, hPost, hNoPot, hNotActPur, hRecess, hNoInf⟩, hInv, ?_⟩
  · intro x
    exact ⟨hNoSum x, hNoFirst x⟩
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact (hDisp.1 .I_q49_a3 .res1 .obj1 .refutedPremise).mpr (by simp [disputatioOf])
    · exact (hDisp.1 .I_q49_a3 .res2 .obj2 .distinguishedSecundumQuid).mpr (by simp [disputatioOf])
    · exact (hDisp.1 .I_q49_a3 .res3 .obj3 .refutedPremise).mpr (by simp [disputatioOf])
    · exact (hDisp.1 .I_q49_a3 .res4 .obj4 .refutedPremise).mpr (by simp [disputatioOf])
    · exact (hDisp.1 .I_q49_a3 .res5 .obj5 .distinguishedSecundumQuid).mpr (by simp [disputatioOf])
    · exact (hDisp.1 .I_q49_a3 .res6 .obj6 .distinguishedSecundumQuid).mpr (by simp [disputatioOf])

/-- Auxiliary physics-invariance witness confirming `I.q49.a3` rejects a supreme evil whether
`IP-PHYS-0491` holds (`AristotelianPtolemaicCosmology`) or fails (`ModernDetachedCosmology`). -/
theorem thm_I_q49_a3_phys_invariant (M : I_Q49_DeCreatioState) (hB : RespondeoBody M) :
    (∀ x, ¬ M.summumMalum x) ∧
    @PhysicalCosmologyPremisesI_Q49_DeCreatio.IP_PHYS_0491_virtus_caelestis_et_elementa_sublunaria
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_Q49_DeCreatio.IP_PHYS_0491_virtus_caelestis_et_elementa_sublunaria
      ModernDetachedCosmology detachedPhysIP :=
  ⟨fun x => (thm_I_q49_a3 M hB).2.1 x |>.1, ip_phys_0491_mutabilis.1, ip_phys_0491_mutabilis.2⟩

end FormalSumma.Adjudicated.I_Q49_DeCreatio
