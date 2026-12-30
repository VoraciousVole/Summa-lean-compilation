import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Modality
import FormalSumma.ImplicitPremises.I_II_Q96_Q97_DeLege

/-!
@provenance st_id="I-II.q96.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Esse", "Lex", "BonumCommune", "Possibile", "Virtus", "LexHumana", "Ius", "Natura", "Simpliciter", "SecundumQuid", "Ratio", "Motus", "Conveniens", "PerSe", "PerAccidens", "ActusHumanus", "LexAeterna", "LexNaturalis"]
@english_summary "Adjudicated formalization of Summa Theologiae Prima Secundae, Questions 96-97 (I_II_Q96_Q97_DeLege, 10 articles): De potestate legis humanae (q. 96) and De mutatione legum (q. 97). Imports Kernel interfaces and ImplicitPremisesI_II_Q96_Q97_DeLege (IP-0961..IP-0965), explicitly represents the non-bijective Disputatio article I-II.q96.a4, and exposes open Prop fields for Ω₀ instantiation and counterfactual mutant verification."
-/

namespace FormalSumma.Adjudicated.I_II_Q96_Q97_DeLege

open FormalSumma.Kernel
open FormalSumma.ImplicitPremises.I_II_Q96_Q97_DeLege

/-! ## Adjudicated Cluster Vocabulary -/

/-- Scope of a human legal precept: general for the community vs. private singular command (`ST I-II, q. 96, a. 1`). -/
inductive AmbitusPraecepti where
  | inCommuniProMultitudine
  | proPersonaSingulariTantum
  deriving DecidableEq, Repr

/-- Class of vices considered with respect to prohibition by human law (`ST I-II, q. 96, a. 2`). -/
inductive GenusVitiorum where
  | omniaVitia
  | gravioraVitiaContraSocietatem
  deriving DecidableEq, Repr

/-- Aspect under which an act of any virtue can be considered relative to `BonumCommune` (`ST I-II, q. 96, a. 3`). -/
inductive AspectusActusVirtutis where
  | adBonumPrivatumTantum
  | referibileAdBonumCommune
  deriving DecidableEq, Repr

/-- Moral quality of human enactments with respect to justice and eternal law (`ST I-II, q. 96, a. 4`). -/
inductive SpeciesLegisHumanae where
  | iusta
  | iniustaContraBonumHumanum
  | iniustaContraBonumDivinum
  deriving DecidableEq, Repr

/-- Respectus qualifying binding in conscience *secundum quid* (`ST I-II, q. 96, a. 4`). -/
inductive RespectusObligationis where
  | propterScandalumEtTurbationemVitandam
  | exSeInForoConscientiae
  deriving DecidableEq, Repr

/-- Classes of persons relative to subjection under human law (`ST I-II, q. 96, a. 5`). -/
inductive SubiectumLegis where
  | subditusImperfectus
  | subditusVirtuosus
  | princepsLegislator
  deriving DecidableEq, Repr

/-- Dual force of law: rational direction (*vis directiva*) vs. penal coercion (*vis coactiva*) (`ST I-II, q. 96, a. 5`). -/
inductive VisLegis where
  | visDirectiva
  | visCoactiva
  deriving DecidableEq, Repr

/-- Circumstances governing action beside the letter of the law (*epieikeia*) (`ST I-II, q. 96, a. 6`). -/
inductive CasusPraeterVerba where
  | periculumSubitumEtCommunisSalus
  | arbitriumPrivatumSineNecessitate
  deriving DecidableEq, Repr

/-- Twofold source of just mutability in human law (`ST I-II, q. 97, a. 1`). -/
inductive CausaMutationisLegis where
  | progressusRationisHumanae
  | mutatioConditionumHominum
  deriving DecidableEq, Repr

/-- Conditions justifying abrogation or amendment of an existing human law (`ST I-II, q. 97, a. 2`). -/
inductive CondicioMutationis where
  | evidensEtMagnaUtilitasCommunis
  | levisMelioratioCumDamnoConsuetudinis
  deriving DecidableEq, Repr

/-- Functions of enduring custom (*consuetudo*) relative to human law (`ST I-II, q. 97, a. 3`). -/
inductive EffectusConsuetudinis where
  | obtinetVimLegisHumanae
  | aboletLegemHumanam
  | interpretaturLegem
  | aboletLegemNaturalemVelDivinam
  deriving DecidableEq, Repr

/-- Structural loci within an article's Scholastic *Disputatio*. -/
inductive LocusDisputationis where
  | obj1
  | obj2
  | obj3
  | sc1
  | sc2
  | res1
  | res2
  | res3
  deriving DecidableEq, Repr

/-- Dialectical relation tagging each many-to-many *Disputatio* edge. -/
inductive DisputatioRelatio where
  | refutedPremise
  | distinguishedSecundumQuid
  | qualifiedSedContra
  deriving DecidableEq, Repr

/-! ## Canonical Adjudicated State -/

/--
Open, universe-free carrier state for cluster `I_II_Q96_Q97_DeLege` (`ST I-II, qq. 96-97`).
Every doctrinal thesis is exposed as an independent `Prop` field (or Kernel `Prop`-valued
structure/predicate) alongside `ip : ImplicitPremisesI_II_Q96_Q97_DeLege`, enabling faithful
instantiation over `Ω₀` and single-field counterfactual mutant verification.
-/
structure I_II_Q96_Q97_DeLegeState where
  /-- Explicit Scholastic/Aristotelian/Patristic bridge premises (`IP-0961`..`IP-0965`). -/
  ip : ImplicitPremisesI_II_Q96_Q97_DeLege
  /-- Kernel four-condition `Lex` structure for `LexHumana`. -/
  lexHumana : Lex Unit
  /-- Three-tier Thomistic modality separating fittingness, suppositional necessity, and possibility. -/
  ordoModalis : OrdoModalis
  /-- Many-to-many *Disputatio* edge graph indexed by article `stId`. -/
  disputatioEdge : ArticulusId → LocusDisputationis → LocusDisputationis → DisputatioRelatio → Prop
  -- Q96 a.1: Framing of human law in communi
  lexHumanaEstVera : Prop
  ponendaSecundumAmbitum : QualifiedPred AmbitusPraecepti Unit
  -- Q96 a.2: Repression of vices according to possibility of the multitude
  cohibetGenusVitiorum : GenusVitiorum → Prop
  cohibereGravioraEstConveniens : Prop
  mensuraHomogeneaMultitudiniImperfectae : Prop
  -- Q96 a.3: Prescription of acts of all virtues insofar as referable to BonumCommune
  ordinatioVirtutis : DistinctioReEtRatione AspectusActusVirtutis
  praecipitActusOmniumVirtutum : QualifiedPred AspectusActusVirtutis Unit
  -- Q96 a.4: Binding in conscience (simpliciter vs. secundum quid)
  obligatInConscientia : QualifiedPred SpeciesLegisHumanae RespectusObligationis
  lexIniustaEstViolentiaPotiusQuamLex : Prop
  -- Q96 a.5: Subjection to human law (vis directiva vs. vis coactiva)
  subditurLegi : SubiectumLegis → VisLegis → Prop
  princepsSubditurDeoEtVoluntarieDirectivae : Prop
  -- Q96 a.6: Acting beside the letter of the law (epieikeia)
  licetAgerePraeterVerba : CasusPraeterVerba → Prop
  lexHumanaDeficitInCasuPerAccidens : Prop
  -- Q97 a.1: Mutability of human law
  lexHumanaEstMutabilis : CausaMutationisLegis → Prop
  lexNaturalisInPrincipiisImmutabilis : Prop
  -- Q97 a.2: When human law should be changed
  mutandaEstLex : CondicioMutationis → Prop
  mutatioPerSeDetrahitConsuetudini : Prop
  -- Q97 a.3: Custom obtaining force of law
  consuetudoManifestatConsensumPerActumHumanum : Prop
  consuetudoHabetEffectum : EffectusConsuetudinis → Prop
  -- Q97 a.4: Dispensation from human law by rulers
  rectorPotestDispensarePropterBonumCommune : Prop
  dispensatioSineAequitateEstInfidelisVelAcceptioPersonarum : Prop

/-! ## Shared Disputatio Pattern Helper -/

/-- Standard 3-objection refutation pattern (`RES_i -> OBJ_i : REFUTED_PREMISE`). -/
def disputatio_3obj_refuted (M : I_II_Q96_Q97_DeLegeState) (stId : String) : Prop :=
  M.disputatioEdge ⟨stId⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨stId⟩ .res3 .obj3 .refutedPremise

/-! ## Article-Level Clauses Composing `RespondeoBody` -/

/-- `I-II.q96.a1` core doctrinal clause: `LexHumana` must be framed *in communi* for `BonumCommune` (`IP-0961`). -/
def clause_q96_a1 (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  (M.ip.ip_0961_proportionalitas_finis_et_mensura_homogenea →
    M.lexHumanaEstVera ∧
    (M.lexHumanaEstVera → estLexVera M.lexHumana) ∧
    M.ponendaSecundumAmbitum.simpliciter .inCommuniProMultitudine ∧
    ¬ M.ponendaSecundumAmbitum.simpliciter .proPersonaSingulariTantum ∧
    M.ponendaSecundumAmbitum.secundumQuid () .proPersonaSingulariTantum) ∧
  M.disputatioEdge ⟨"I-II.q96.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q96.a1"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q96.a1"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q96.a2` core doctrinal clause: `LexHumana` does not repress all vices, only the graver ones `Possibile` for the multitude (`IP-0961`). -/
def clause_q96_a2 (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  (M.ip.ip_0961_proportionalitas_finis_et_mensura_homogenea →
    M.mensuraHomogeneaMultitudiniImperfectae ∧
    ¬ M.cohibetGenusVitiorum .omniaVitia ∧
    M.cohibetGenusVitiorum .gravioraVitiaContraSocietatem ∧
    M.ordoModalis.conveniens M.cohibereGravioraEstConveniens ∧
    M.cohibereGravioraEstConveniens) ∧
  disputatio_3obj_refuted M "I-II.q96.a2"

/-- `I-II.q96.a3` core doctrinal clause: `LexHumana` prescribes acts of all virtues insofar as referable to `BonumCommune` (`IP-0962`). -/
def clause_q96_a3 (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  (M.ip.ip_0962_specificatio_virtutum_et_ordinabilitas_ad_bonum_commune →
    M.ordinatioVirtutis.idemRe .adBonumPrivatumTantum .referibileAdBonumCommune ∧
    M.ordinatioVirtutis.differensRatione .adBonumPrivatumTantum .referibileAdBonumCommune ∧
    M.praecipitActusOmniumVirtutum.simpliciter .referibileAdBonumCommune ∧
    ¬ M.praecipitActusOmniumVirtutum.simpliciter .adBonumPrivatumTantum ∧
    M.praecipitActusOmniumVirtutum.secundumQuid () .referibileAdBonumCommune) ∧
  M.disputatioEdge ⟨"I-II.q96.a3"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q96.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q96.a3"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q96.a4` core doctrinal clause (non-bijective *Disputatio*): just human law binds in conscience *simpliciter*; unjust law does not bind *simpliciter* (`IP-0963`). -/
def clause_q96_a4 (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  (M.ip.ip_0963_participatio_legis_aeternae_et_vis_directiva_vs_coactiva →
    M.obligatInConscientia.simpliciter .iusta ∧
    ¬ M.obligatInConscientia.simpliciter .iniustaContraBonumHumanum ∧
    M.obligatInConscientia.secundumQuid .propterScandalumEtTurbationemVitandam .iniustaContraBonumHumanum ∧
    ¬ M.obligatInConscientia.simpliciter .iniustaContraBonumDivinum ∧
    ¬ M.obligatInConscientia.secundumQuid .propterScandalumEtTurbationemVitandam .iniustaContraBonumDivinum ∧
    M.lexIniustaEstViolentiaPotiusQuamLex) ∧
  M.disputatioEdge ⟨"I-II.q96.a4"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q96.a4"⟩ .res2 .obj2 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q96.a4"⟩ .res3 .sc1 .qualifiedSedContra

/-- `I-II.q96.a5` core doctrinal clause: subjection separated by *vis directiva* vs. *vis coactiva* (`IP-0963`). -/
def clause_q96_a5 (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  (M.ip.ip_0963_participatio_legis_aeternae_et_vis_directiva_vs_coactiva →
    M.subditurLegi .subditusImperfectus .visDirectiva ∧
    M.subditurLegi .subditusImperfectus .visCoactiva ∧
    M.subditurLegi .subditusVirtuosus .visDirectiva ∧
    ¬ M.subditurLegi .subditusVirtuosus .visCoactiva ∧
    M.subditurLegi .princepsLegislator .visDirectiva ∧
    ¬ M.subditurLegi .princepsLegislator .visCoactiva ∧
    M.princepsSubditurDeoEtVoluntarieDirectivae) ∧
  disputatio_3obj_refuted M "I-II.q96.a5"

/-- `I-II.q96.a6` core doctrinal clause: acting beside the letter (*epieikeia*) in sudden peril for `BonumCommune` (`IP-0964`). -/
def clause_q96_a6 (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  (M.ip.ip_0964_mutabilitas_rationis_epieikeia_et_stabilitas_consuetudinis →
    M.lexHumanaDeficitInCasuPerAccidens ∧
    M.licetAgerePraeterVerba .periculumSubitumEtCommunisSalus ∧
    ¬ M.licetAgerePraeterVerba .arbitriumPrivatumSineNecessitate) ∧
  M.disputatioEdge ⟨"I-II.q96.a6"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q96.a6"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q96.a6"⟩ .res3 .obj3 .refutedPremise

/-- `I-II.q97.a1` core doctrinal clause: `LexHumana` is mutable from progress of reason and changing human conditions (`IP-0964`). -/
def clause_q97_a1 (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  (M.ip.ip_0964_mutabilitas_rationis_epieikeia_et_stabilitas_consuetudinis →
    M.lexHumanaEstMutabilis .progressusRationisHumanae ∧
    M.lexHumanaEstMutabilis .mutatioConditionumHominum ∧
    M.lexNaturalisInPrincipiisImmutabilis) ∧
  M.disputatioEdge ⟨"I-II.q97.a1"⟩ .res1 .obj1 .refutedPremise ∧
  M.disputatioEdge ⟨"I-II.q97.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
  M.disputatioEdge ⟨"I-II.q97.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid

/-- `I-II.q97.a2` core doctrinal clause: `LexHumana` is changed only when clear compensatory utility outweighs the loss of custom (`IP-0964`). -/
def clause_q97_a2 (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  (M.ip.ip_0964_mutabilitas_rationis_epieikeia_et_stabilitas_consuetudinis →
    M.mutatioPerSeDetrahitConsuetudini ∧
    M.mutandaEstLex .evidensEtMagnaUtilitasCommunis ∧
    ¬ M.mutandaEstLex .levisMelioratioCumDamnoConsuetudinis) ∧
  disputatio_3obj_refuted M "I-II.q97.a2"

/-- `I-II.q97.a3` core doctrinal clause: repeated deliberate `ActusHumanus` custom can obtain/abolish/interpret human law (`IP-0965`). -/
def clause_q97_a3 (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  (M.ip.ip_0965_voluntas_legislatoris_consuetudo_et_dispensatio →
    M.consuetudoManifestatConsensumPerActumHumanum ∧
    M.consuetudoHabetEffectum .obtinetVimLegisHumanae ∧
    M.consuetudoHabetEffectum .aboletLegemHumanam ∧
    M.consuetudoHabetEffectum .interpretaturLegem ∧
    ¬ M.consuetudoHabetEffectum .aboletLegemNaturalemVelDivinam) ∧
  disputatio_3obj_refuted M "I-II.q97.a3"

/-- `I-II.q97.a4` core doctrinal clause: rulers can dispense from human laws for `BonumCommune` without partiality (`IP-0965`). -/
def clause_q97_a4 (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  (M.ip.ip_0965_voluntas_legislatoris_consuetudo_et_dispensatio →
    M.rectorPotestDispensarePropterBonumCommune ∧
    M.dispensatioSineAequitateEstInfidelisVelAcceptioPersonarum) ∧
  disputatio_3obj_refuted M "I-II.q97.a4"

/-! ## Master Cluster Body (`RespondeoBody`) -/

/-- Question 96 sub-conjunction (`I-II.q96.a1` – `I-II.q96.a6`). -/
def RespondeoBodyQ96 (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  clause_q96_a1 M ∧ clause_q96_a2 M ∧ clause_q96_a3 M ∧
  clause_q96_a4 M ∧ clause_q96_a5 M ∧ clause_q96_a6 M

/-- Question 97 sub-conjunction (`I-II.q97.a1` – `I-II.q97.a4`). -/
def RespondeoBodyQ97 (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  clause_q97_a1 M ∧ clause_q97_a2 M ∧ clause_q97_a3 M ∧ clause_q97_a4 M

/--
Restrictive conjunction encoding Aquinas's core doctrines across all 10 articles of
`ST I-II, qq. 96-97` together with explicit `IP-0961..IP-0965` bridge premises and full
bijective and non-bijective (`I-II.q96.a4`) *Disputatio* soundness.
Negating any individual conjunct yields a counterfeit-satisfiable mutant (`Mutant M ∧ ¬ RespondeoBody M`).
-/
def RespondeoBody (M : I_II_Q96_Q97_DeLegeState) : Prop :=
  allNonPhysicalIP M.ip ∧
  RespondeoBodyQ96 M ∧
  RespondeoBodyQ97 M

/-! ## Question 96: De potestate legis humanae (`I-II.q96.a1` – `I-II.q96.a6`) -/

/--
@provenance st_id="I-II.q96.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Lex", "LexHumana", "BonumCommune", "Simpliciter", "SecundumQuid"]
@english_summary "Human law must be framed in communi for the multitude rather than for a private individual, because every genuine law is proportionate to its end, the common good (IP-0961). [RES_1->OBJ_1:DISTINGUISHED_SECUNDUM_QUID; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q96_a1 (M : I_II_Q96_Q97_DeLegeState) (hB : RespondeoBody M) :
    M.lexHumanaEstVera ∧
    M.lexHumana.adBonumCommune ∧
    M.ponendaSecundumAmbitum.simpliciter .inCommuniProMultitudine ∧
    ¬ M.ponendaSecundumAmbitum.simpliciter .proPersonaSingulariTantum ∧
    M.ponendaSecundumAmbitum.secundumQuid () .proPersonaSingulariTantum ∧
    M.disputatioEdge ⟨"I-II.q96.a1"⟩ .res1 .obj1 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q96.a1"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q96.a1"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.1
  have ⟨hVera, hToEst, hComm, hNSing, hSecSing⟩ := hCore hIP
  have hAdBon := (M.ip.bridge_ip_0961_lex_et_possibile hIP).1 M.lexHumana (hToEst hVera)
  exact ⟨hVera, hAdBon, hComm, hNSing, hSecSing, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q96.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "Virtus", "Possibile", "Conveniens"]
@english_summary "Human law does not repress all vices, because as a rule and measure homogeneous with an imperfect multitude it forbids only the graver vices from which it is possible (possibile) for the majority to abstain (IP-0961). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q96_a2 (M : I_II_Q96_Q97_DeLegeState) (hB : RespondeoBody M) :
    M.mensuraHomogeneaMultitudiniImperfectae ∧
    ¬ M.cohibetGenusVitiorum .omniaVitia ∧
    M.cohibetGenusVitiorum .gravioraVitiaContraSocietatem ∧
    M.ordoModalis.possibile M.cohibereGravioraEstConveniens ∧
    M.cohibereGravioraEstConveniens ∧
    disputatio_3obj_refuted M "I-II.q96.a2" := by
  have hIP := hB.1.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.1
  have ⟨hHom, hNAll, hGrav, hConv, hHolds⟩ := hCore hIP
  have hPoss := (M.ip.bridge_ip_0961_lex_et_possibile hIP).2 M.ordoModalis M.cohibereGravioraEstConveniens hConv
  exact ⟨hHom, hNAll, hGrav, hPoss, hHolds, hDisp⟩

/--
@provenance st_id="I-II.q96.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "Virtus", "BonumCommune", "Simpliciter", "SecundumQuid"]
@english_summary "Human law prescribes acts of all the virtues insofar as every virtuous act can be referred to the common good, though it does not command every virtuous act in its private aspect (IP-0962). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q96_a3 (M : I_II_Q96_Q97_DeLegeState) (hB : RespondeoBody M) :
    M.ordinatioVirtutis.idemRe .adBonumPrivatumTantum .referibileAdBonumCommune ∧
    M.ordinatioVirtutis.differensRatione .adBonumPrivatumTantum .referibileAdBonumCommune ∧
    M.praecipitActusOmniumVirtutum.simpliciter .referibileAdBonumCommune ∧
    ¬ M.praecipitActusOmniumVirtutum.simpliciter .adBonumPrivatumTantum ∧
    M.praecipitActusOmniumVirtutum.secundumQuid () .referibileAdBonumCommune ∧
    M.disputatioEdge ⟨"I-II.q96.a3"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q96.a3"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q96.a3"⟩ .res3 .obj3 .refutedPremise := by
  have hIP := hB.1.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.2.1
  have ⟨hId, hDiff, hSimp, hNSimp, hSec⟩ := hCore hIP
  have hDist := M.ip.bridge_ip_0962_virtus_et_bonum_commune hIP
    M.ordinatioVirtutis .adBonumPrivatumTantum .referibileAdBonumCommune hId hDiff
  exact ⟨hDist.1, hDist.2, hSimp, hNSimp, hSec, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q96.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "LexAeterna", "Simpliciter", "SecundumQuid"]
@english_summary "Just human laws bind in conscience from the eternal law whence they are derived, whereas unjust laws do not bind simpliciter (binding only secundum quid to avoid scandal unless contrary to divine law) (IP-0963). Non-bijective Disputatio: 2 OBJ, 2 SC, 3 RES with RES_3 qualifying SC_1. [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->SC_1:QUALIFIED_SED_CONTRA]"
-/
theorem thm_I_II_q96_a4 (M : I_II_Q96_Q97_DeLegeState) (hB : RespondeoBody M) :
    (DerivatioLegis.conclusioExPrincipiis ≠ DerivatioLegis.determinatio) ∧
    M.obligatInConscientia.simpliciter .iusta ∧
    ¬ M.obligatInConscientia.simpliciter .iniustaContraBonumHumanum ∧
    M.obligatInConscientia.secundumQuid .propterScandalumEtTurbationemVitandam .iniustaContraBonumHumanum ∧
    ¬ M.obligatInConscientia.simpliciter .iniustaContraBonumDivinum ∧
    ¬ M.obligatInConscientia.secundumQuid .propterScandalumEtTurbationemVitandam .iniustaContraBonumDivinum ∧
    M.lexIniustaEstViolentiaPotiusQuamLex ∧
    M.disputatioEdge ⟨"I-II.q96.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q96.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q96.a4"⟩ .res3 .sc1 .qualifiedSedContra := by
  have hIP := hB.1.2.2.1
  have hBridge := M.ip.bridge_ip_0963_conscientia_et_derivatio hIP
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.1.2.2.2.1
  have ⟨hIusta, hNHumS, hHumSec, hNDivS, hNDivSec, hViol⟩ := hCore hIP
  have hQual := hBridge.1 M.obligatInConscientia .iniustaContraBonumHumanum
    .propterScandalumEtTurbationemVitandam hNHumS hHumSec
  exact ⟨hBridge.2, hIusta, hQual.1, hQual.2, hNDivS, hNDivSec, hViol, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q96.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "Ratio"]
@english_summary "All subjects are bound by human law's directive and coercive power, whereas the virtuous and the sovereign prince stand under its directive rule without coercive subjection (IP-0963). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q96_a5 (M : I_II_Q96_Q97_DeLegeState) (hB : RespondeoBody M) :
    M.subditurLegi .subditusImperfectus .visDirectiva ∧
    M.subditurLegi .subditusImperfectus .visCoactiva ∧
    M.subditurLegi .subditusVirtuosus .visDirectiva ∧
    ¬ M.subditurLegi .subditusVirtuosus .visCoactiva ∧
    M.subditurLegi .princepsLegislator .visDirectiva ∧
    ¬ M.subditurLegi .princepsLegislator .visCoactiva ∧
    M.princepsSubditurDeoEtVoluntarieDirectivae ∧
    disputatio_3obj_refuted M "I-II.q96.a5" := by
  have hIP := hB.1.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.1.2.2.2.2.1
  have ⟨hImpD, hImpC, hVirtD, hVirtNC, hPrD, hPrNC, hDeo⟩ := hCore hIP
  exact ⟨hImpD, hImpC, hVirtD, hVirtNC, hPrD, hPrNC, hDeo, hDisp⟩

/--
@provenance st_id="I-II.q96.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "BonumCommune", "Ratio", "PerSe", "PerAccidens"]
@english_summary "One under human law may act beside the letter of the law (epieikeia) only when a sudden emergency arises wherein literal observance would harm the common good, since universal statutes fail per accidens in singular contingencies (IP-0964). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q96_a6 (M : I_II_Q96_Q97_DeLegeState) (hB : RespondeoBody M) :
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    M.lexHumana.estOrdinatioRationis ∧
    M.lexHumana.adBonumCommune ∧
    M.lexHumanaDeficitInCasuPerAccidens ∧
    M.licetAgerePraeterVerba .periculumSubitumEtCommunisSalus ∧
    ¬ M.licetAgerePraeterVerba .arbitriumPrivatumSineNecessitate ∧
    M.disputatioEdge ⟨"I-II.q96.a6"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q96.a6"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q96.a6"⟩ .res3 .obj3 .refutedPremise := by
  have hIP1 := hB.1.1
  have hIP4 := hB.1.2.2.2.1
  have ⟨hCore1, _⟩ := hB.2.1.1
  have ⟨hVera, hToEst, _⟩ := hCore1 hIP1
  have hBridge4 := M.ip.bridge_ip_0964_mutatio_et_epieikeia hIP4
  have hLexOrd := hBridge4.1 M.lexHumana (hToEst hVera)
  have ⟨hCore6, hR1, hR2, hR3⟩ := hB.2.1.2.2.2.2.2
  have ⟨hDef, hPeric, hNArb⟩ := hCore6 hIP4
  exact ⟨hBridge4.2, hLexOrd.1, hLexOrd.2, hDef, hPeric, hNArb, hR1, hR2, hR3⟩

/-! ## Question 97: De mutatione legum (`I-II.q97.a1` – `I-II.q97.a4`) -/

/--
@provenance st_id="I-II.q97.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "LexNaturalis", "Ratio", "Motus"]
@english_summary "Human law is justly mutable both because human practical reason advances gradually from the imperfect to the more perfect and because human conditions undergo change, whereas the first principles of natural law remain immutable (IP-0964). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:DISTINGUISHED_SECUNDUM_QUID; RES_3->OBJ_3:DISTINGUISHED_SECUNDUM_QUID]"
-/
theorem thm_I_II_q97_a1 (M : I_II_Q96_Q97_DeLegeState) (hB : RespondeoBody M) :
    M.lexHumanaEstMutabilis .progressusRationisHumanae ∧
    M.lexHumanaEstMutabilis .mutatioConditionumHominum ∧
    M.lexNaturalisInPrincipiisImmutabilis ∧
    M.disputatioEdge ⟨"I-II.q97.a1"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q97.a1"⟩ .res2 .obj2 .distinguishedSecundumQuid ∧
    M.disputatioEdge ⟨"I-II.q97.a1"⟩ .res3 .obj3 .distinguishedSecundumQuid := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hR1, hR2, hR3⟩ := hB.2.2.1
  have ⟨hProg, hCond, hNat⟩ := hCore hIP
  exact ⟨hProg, hCond, hNat, hR1, hR2, hR3⟩

/--
@provenance st_id="I-II.q97.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "BonumCommune", "Esse"]
@english_summary "Human law should not be changed whenever any slight improvement appears, because mere change undermines the binding force of custom; it is changed rightly only for great and evident common utility (IP-0964). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q97_a2 (M : I_II_Q96_Q97_DeLegeState) (hB : RespondeoBody M) :
    M.mutatioPerSeDetrahitConsuetudini ∧
    M.mutandaEstLex .evidensEtMagnaUtilitasCommunis ∧
    ¬ M.mutandaEstLex .levisMelioratioCumDamnoConsuetudinis ∧
    disputatio_3obj_refuted M "I-II.q97.a2" := by
  have hIP := hB.1.2.2.2.1
  have ⟨hCore, hDisp⟩ := hB.2.2.2.1
  have ⟨hDetr, hEvid, hNLev⟩ := hCore hIP
  exact ⟨hDetr, hEvid, hNLev, hDisp⟩

/--
@provenance st_id="I-II.q97.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "LexNaturalis", "ActusHumanus", "Ius", "Ratio"]
@english_summary "Repeated deliberate human acts (ActusHumanus) manifest interior rational consent and thus enable custom to obtain the force of human law, abolish human law, and interpret law, without prevailing over natural or divine law (IP-0965). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q97_a3 (M : I_II_Q96_Q97_DeLegeState) (hB : RespondeoBody M) :
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis) ∧
    (SpeciesIuris.iusPositivum ≠ SpeciesIuris.iusNaturale) ∧
    M.consuetudoManifestatConsensumPerActumHumanum ∧
    M.consuetudoHabetEffectum .obtinetVimLegisHumanae ∧
    M.consuetudoHabetEffectum .aboletLegemHumanam ∧
    M.consuetudoHabetEffectum .interpretaturLegem ∧
    ¬ M.consuetudoHabetEffectum .aboletLegemNaturalemVelDivinam ∧
    disputatio_3obj_refuted M "I-II.q97.a3" := by
  have hIP := hB.1.2.2.2.2
  have hBridge := M.ip.bridge_ip_0965_consuetudo_et_dispensatio hIP
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.1
  have ⟨hManif, hObt, hAbol, hInterp, hNNat⟩ := hCore hIP
  exact ⟨hBridge.1, hBridge.2, hManif, hObt, hAbol, hInterp, hNNat, hDisp⟩

/--
@provenance st_id="I-II.q97.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["LexHumana", "BonumCommune", "Ratio"]
@english_summary "Rulers may dispense from human laws by commensurating a common statute to singular cases when the lawgiver's common-good intention demands it, whereas dispensing without equitable cause is unfaithful or respect of persons (IP-0965). [RES_1->OBJ_1:REFUTED_PREMISE; RES_2->OBJ_2:REFUTED_PREMISE; RES_3->OBJ_3:REFUTED_PREMISE]"
-/
theorem thm_I_II_q97_a4 (M : I_II_Q96_Q97_DeLegeState) (hB : RespondeoBody M) :
    M.rectorPotestDispensarePropterBonumCommune ∧
    M.dispensatioSineAequitateEstInfidelisVelAcceptioPersonarum ∧
    disputatio_3obj_refuted M "I-II.q97.a4" := by
  have hIP := hB.1.2.2.2.2
  have ⟨hCore, hDisp⟩ := hB.2.2.2.2.2
  have ⟨hDispR, hInf⟩ := hCore hIP
  exact ⟨hDispR, hInf, hDisp⟩

/-! ## Explicit Non-Bijective Disputatio Soundness & Cluster Summary -/

/-- Explicit certification of the non-bijective *Disputatio* signature (`I-II.q96.a4`: 2 OBJ, 2 SC, 3 RES). -/
theorem thm_non_bijective_disputatio_soundness (M : I_II_Q96_Q97_DeLegeState)
    (hB : RespondeoBody M) :
    M.disputatioEdge ⟨"I-II.q96.a4"⟩ .res1 .obj1 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q96.a4"⟩ .res2 .obj2 .refutedPremise ∧
    M.disputatioEdge ⟨"I-II.q96.a4"⟩ .res3 .sc1 .qualifiedSedContra := by
  have h96_4 := thm_I_II_q96_a4 M hB
  exact ⟨h96_4.2.2.2.2.2.2.2.1, h96_4.2.2.2.2.2.2.2.2.1, h96_4.2.2.2.2.2.2.2.2.2⟩

/-- Aggregate certificate tying all 10 article theorems of `I_II_Q96_Q97_DeLege` together. -/
theorem thm_cluster_all_10 (M : I_II_Q96_Q97_DeLegeState) (hB : RespondeoBody M) :
    M.ponendaSecundumAmbitum.simpliciter .inCommuniProMultitudine ∧
    (¬ M.cohibetGenusVitiorum .omniaVitia ∧
      M.cohibetGenusVitiorum .gravioraVitiaContraSocietatem) ∧
    M.praecipitActusOmniumVirtutum.simpliciter .referibileAdBonumCommune ∧
    (M.obligatInConscientia.simpliciter .iusta ∧
      ¬ M.obligatInConscientia.simpliciter .iniustaContraBonumHumanum ∧
      M.obligatInConscientia.secundumQuid .propterScandalumEtTurbationemVitandam .iniustaContraBonumHumanum) ∧
    (M.subditurLegi .subditusVirtuosus .visDirectiva ∧
      ¬ M.subditurLegi .subditusVirtuosus .visCoactiva ∧
      ¬ M.subditurLegi .princepsLegislator .visCoactiva) ∧
    (M.licetAgerePraeterVerba .periculumSubitumEtCommunisSalus ∧
      ¬ M.licetAgerePraeterVerba .arbitriumPrivatumSineNecessitate) ∧
    (M.lexHumanaEstMutabilis .progressusRationisHumanae ∧
      M.lexHumanaEstMutabilis .mutatioConditionumHominum) ∧
    (M.mutandaEstLex .evidensEtMagnaUtilitasCommunis ∧
      ¬ M.mutandaEstLex .levisMelioratioCumDamnoConsuetudinis) ∧
    (M.consuetudoHabetEffectum .obtinetVimLegisHumanae ∧
      ¬ M.consuetudoHabetEffectum .aboletLegemNaturalemVelDivinam) ∧
    M.rectorPotestDispensarePropterBonumCommune :=
  ⟨(thm_I_II_q96_a1 M hB).2.2.1,
   ⟨(thm_I_II_q96_a2 M hB).2.1, (thm_I_II_q96_a2 M hB).2.2.1⟩,
   (thm_I_II_q96_a3 M hB).2.2.1,
   ⟨(thm_I_II_q96_a4 M hB).2.1, (thm_I_II_q96_a4 M hB).2.2.1, (thm_I_II_q96_a4 M hB).2.2.2.1⟩,
   ⟨(thm_I_II_q96_a5 M hB).2.2.1, (thm_I_II_q96_a5 M hB).2.2.2.1, (thm_I_II_q96_a5 M hB).2.2.2.2.2.1⟩,
   ⟨(thm_I_II_q96_a6 M hB).2.2.2.2.1, (thm_I_II_q96_a6 M hB).2.2.2.2.2.1⟩,
   ⟨(thm_I_II_q97_a1 M hB).1, (thm_I_II_q97_a1 M hB).2.1⟩,
   ⟨(thm_I_II_q97_a2 M hB).2.1, (thm_I_II_q97_a2 M hB).2.2.1⟩,
   ⟨(thm_I_II_q97_a3 M hB).2.2.2.1, (thm_I_II_q97_a3 M hB).2.2.2.2.2.2.1⟩,
   (thm_I_II_q97_a4 M hB).1⟩

end FormalSumma.Adjudicated.I_II_Q96_Q97_DeLege
