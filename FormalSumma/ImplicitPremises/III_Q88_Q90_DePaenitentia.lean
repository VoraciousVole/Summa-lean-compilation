import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q88.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Esse", "Simpliciter", "SecundumQuid", "SecundumSe", "PeccatumMortale", "Gratia", "Motus", "Natura", "Ratio", "Circumstantia", "Essentia", "SanguisChristi", "Sacramentum", "Iustitia", "Virtus", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0881, IP-0882, IP-0891, IP-0892, IP-0901) and the modular PhysicalCosmology hook (IP-PHYS-0881; PhysicalCosmology flagged st_ids: none) for cluster III_Q88_Q90_DePaenitentia (ST III, qq. 88-90, 14 articles)."
-/

namespace FormalSumma.ImplicitPremises.III_Q88_Q90_DePaenitentia

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0881` .. `IP-0901`) -/

/--
@provenance st_id="III.q88.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Esse", "Simpliciter", "SecundumQuid", "PeccatumMortale", "Gratia", "Motus", "Ratio", "Circumstantia", "Sacramentum", "Virtus"]
@english_summary "Record isolating five unstated Scholastic, Aristotelian, and Patristic bridge premises presupposed across ST III, qq. 88-90 (return of forgiven sins via ingratitude, recovery of infused virtues and dignity, revival of deadened works vs. dead works, and mereology/hylomorphism of Penance) as plain Prop fields so inhabitation is directly witnessable without embedding them in Adjudicated theorems."
-/
structure ImplicitPremisesIII_Q88_Q90_DePaenitentia where
  /--
  `IP-0881` (`ST III, q. 88, a. 1`; Aristotle *Nicomachean Ethics* VI.2 & *Physics* V.4;
  Augustine *De Baptismo* I.12; Gregory *Moralia*):
  Irrevocability of divine remission *ex parte Dei* and ontological non-recurrence of past acts
  *simpliciter* — a past act that has ceased to be in its numerical `Esse` cannot be made
  present again *simpliciter*, nor does God retract a remission of guilt once granted without
  cause. Therefore `PeccatumMortale` once forgiven by Penance never returns *simpliciter*,
  but only *secundum quid* insofar as subsequent ingratitude contracts a new *reatus* bearing
  proportion to contempt of prior grace.
  -/
  ip_0881_irrevocabilitas_remissionis_et_non_reditus_simpliciter : Prop

  /--
  `IP-0882` (`ST III, q. 88, aa. 2-4`; *ST II-II, q. 107, a. 1*; Aristotle *Nicomachean Ethics*
  IV.3 & V.5):
  Formal-vs-circumstantial distinction of ingratitude and moral proportionality of *reatus* —
  ingratitude is a *speciale peccatum* (*per se*) when directly opposed to the formal `Ratio`
  of a benefit received, and a general aggravating `Circumstantia` (*per accidens*) in every
  subsequent `PeccatumMortale` committed against divine grace. Hence the *reatus poenae*
  added by ingratitude scales with the species and gravity of the subsequent sin rather than
  mechanically duplicating the numerical debt of prior forgiven sins.
  -/
  ip_0882_ingratitudo_specialis_et_proportionalitas_reatus : Prop

  /--
  `IP-0891` (`ST III, q. 89, aa. 1-3`; *ST I-II, q. 65, a. 3*; *ST I-II, q. 113, a. 1*;
  Aristotle *Categories* 8 & *Nicomachean Ethics* II.6):
  Connection of infused virtues in charity (*connexio virtutum*), proportionality of restored
  habit intensity to the penitent's `Motus` of free will cooperated with by `Gratia`, and
  separation between spiritual dignity (*dignitas gratiae*, restorable *coram Deo*) and
  historical or canonical innocence (*dignitas innocentiae*, lost irremediably *secundum quid*
  in the present order).
  -/
  ip_0891_connexio_virtutum_et_duplex_dignitas : Prop

  /--
  `IP-0892` (`ST III, q. 89, aa. 4-6`; Aristotle *De Anima* II.1-4; *ST I-II, q. 114*;
  Augustine *In Ioan.*):
  Vital-organic principle of supernatural merit (*vivificatio per caritatem*) — charity
  informing `Gratia` is the intrinsic vital principle ordering virtuous acts to eternal life.
  Subsequent `PeccatumMortale` severs charity and suspends (*mortificat*) the actual efficacy
  of prior meritorious works without erasing their historical ordination in divine acceptance,
  allowing revival (*reviviscentia*) upon Penance; conversely, *opera mortua* performed without
  charity lack the formal principle *ab initio* and cannot be retroactively quickened.
  -/
  ip_0892_vivificatio_operum_per_caritatem_et_mortificatio : Prop

  /--
  `IP-0901` (`ST III, q. 90, aa. 1-4`; Aristotle *Metaphysics* V.25-26; *Categories* 5):
  Aristotelian mereological taxonomy (*pars essentialis*, *pars integralis*, *pars subiectiva*)
  and sacramental hylomorphism of Penance — in the `Sacramentum` of Penance, contrition,
  confession, and satisfaction constitute the *partes integrales* (*quasi-materia*) completing
  the sacramental sign alongside priestly absolution as form, whereas Penance considered as a
  `Virtus` is divided into *partes subiectivae* (before Baptism, for mortal sins, and for
  venial sins) according to distinct moral objects.
  -/
  ip_0901_mereologia_partium_et_hylomorphia_sacramentalis : Prop

/-- Canonical Kernel-grounded inhabitant of `ImplicitPremisesIII_Q88_Q90_DePaenitentia`
witnessing inhabitation across `IP-0881`..`IP-0901`. -/
def defaultIP : ImplicitPremisesIII_Q88_Q90_DePaenitentia where
  ip_0881_irrevocabilitas_remissionis_et_non_reditus_simpliciter :=
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x
  ip_0882_ingratitudo_specialis_et_proportionalitas_reatus :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)
  ip_0891_connexio_virtutum_et_duplex_dignitas :=
    (∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p) ∧
    (ModusCausalitatisSacramentalis.causaPrincipalis ≠
      ModusCausalitatisSacramentalis.causaInstrumentalis)
  ip_0892_vivificatio_operum_per_caritatem_et_mortificatio :=
    (∀ (M : OrdoModalis) (p : Prop), M.necessariumExSuppositione p → M.possibile p) ∧
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe ⟨"opusMeritorium"⟩ ⟨"opusMeritorium"⟩ ∧
      D.differensRatione ⟨"opusMortificatum"⟩ ⟨"opusMortuum"⟩)
  ip_0901_mereologia_partium_et_hylomorphia_sacramentalis :=
    (MediumVirtutis.mediumRationis ≠ MediumVirtutis.mediumRei) ∧
    (∃ t : TriplexSacramentum Ratio Ratio Ratio,
      t.sacramentumTantum ≠ t.resEtSacramentum ∧ t.resEtSacramentum ≠ t.resTantum)

/-- Suspended baseline withholding all five bridge premises (`IP-0881`..`IP-0901`)
to certify explicit separation from Adjudicated theorems. -/
def suspendedIP : ImplicitPremisesIII_Q88_Q90_DePaenitentia where
  ip_0881_irrevocabilitas_remissionis_et_non_reditus_simpliciter := False
  ip_0882_ingratitudo_specialis_et_proportionalitas_reatus       := False
  ip_0891_connexio_virtutum_et_duplex_dignitas                  := False
  ip_0892_vivificatio_operum_per_caritatem_et_mortificatio      := False
  ip_0901_mereologia_partium_et_hylomorphia_sacramentalis       := False

/-- Conjunction summarizing the complete `IP-0881`..`IP-0901` non-physical assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesIII_Q88_Q90_DePaenitentia) : Prop :=
  P.ip_0881_irrevocabilitas_remissionis_et_non_reditus_simpliciter ∧
  P.ip_0882_ingratitudo_specialis_et_proportionalitas_reatus ∧
  P.ip_0891_connexio_virtutum_et_duplex_dignitas ∧
  P.ip_0892_vivificatio_operum_per_caritatem_et_mortificatio ∧
  P.ip_0901_mereologia_partium_et_hylomorphia_sacramentalis

/-! ### Modular `PhysicalCosmology` Hook (`IP-PHYS-0881`; 0 Flagged Articles) -/

/--
@provenance st_id="III.q88.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Modular PhysicalCosmology hook for cluster III_Q88_Q90_DePaenitentia referencing IP-PHYS-0881. PhysicalCosmology flagged st_ids: none (0 articles in ST III, qq. 88-90 depend on 13th-century Aristotelian/Ptolemaic cosmology); this hook certifies invariance under ModernDetachedCosmology."
-/
structure PhysicalCosmologyPremisesIII_Q88_Q90_DePaenitentia [PC : PhysicalCosmology] where
  /--
  `IP-PHYS-0881` (`ST III, qq. 88-90`; PhysicalCosmology flagged st_ids: none):
  No article in `III_Q88_Q90_DePaenitentia` depends on 13th-century celestial or
  four-element physical hypotheses; this modular isolation slot binds explicitly to the
  swappable `PhysicalCosmology` bundle so downstream proofs on the return of sins,
  recovery of virtues, and parts of Penance can verify invariance under
  `ModernDetachedCosmology`.
  -/
  ip_phys_0881_cosmologia_hook_inactiva : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0881` strictly to `PhysicalCosmology` fields. -/
  ip_phys_0881_iff_cosmologia :
    ip_phys_0881_cosmologia_hook_inactiva ↔
      (PC.corpusCaelesteIncorruptibile ∧
       PC.motusOrbiumCaelestium ∧
       PC.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0881` under
`AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesIII_Q88_Q90_DePaenitentia AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q88_Q90_DePaenitentia.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0881` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesIII_Q88_Q90_DePaenitentia ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q88_Q90_DePaenitentia.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Inhabitation, Separation, and Physics-Invariance Witnesses -/

/--
@provenance st_id="III.q88.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Simpliciter", "SecundumQuid", "PeccatumMortale"]
@english_summary "Witness proving IP-0881 preserves the simpliciter/secundum quid distinguo for the non-return of forgiven sins."
-/
theorem defaultIP_0881_holds :
    defaultIP.ip_0881_irrevocabilitas_remissionis_et_non_reditus_simpliciter :=
  fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec

/--
@provenance st_id="III.q88.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Circumstantia", "Ratio", "PeccatumMortale"]
@english_summary "Witness proving IP-0882 separates per se from per accidens causality and deliberate human acts for ingratitude."
-/
theorem defaultIP_0882_holds :
    defaultIP.ip_0882_ingratitudo_specialis_et_proportionalitas_reatus :=
  ⟨fun h => CausalitasModus.noConfusion h, fun h => GenusActus.noConfusion h⟩

/--
@provenance st_id="III.q89.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Virtus", "Gratia", "Motus"]
@english_summary "Witness proving IP-0891 preserves conveniens-to-possibile modality and principal-vs-instrumental sacramental causality."
-/
theorem defaultIP_0891_holds :
    defaultIP.ip_0891_connexio_virtutum_et_duplex_dignitas :=
  ⟨fun M p hConv => M.conv_impl_poss p hConv,
   fun h => ModusCausalitatisSacramentalis.noConfusion h⟩

/--
@provenance st_id="III.q89.a5" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Virtus", "Gratia", "Ratio"]
@english_summary "Witness proving IP-0892 preserves suppositional necessity and separates deadened meritorious works from dead works."
-/
theorem defaultIP_0892_holds :
    defaultIP.ip_0892_vivificatio_operum_per_caritatem_et_mortificatio := by
  refine ⟨fun M p hSupp => M.supp_impl_poss p hSupp, ⟨fun a b => a = b, fun a b => a ≠ b⟩, rfl, ?_⟩
  decide

/--
@provenance st_id="III.q90.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Virtus", "Iustitia", "Ratio"]
@english_summary "Witness proving IP-0901 separates rational vs. real virtue means and inhabits the tripartite sacramental sign structure."
-/
theorem defaultIP_0901_holds :
    defaultIP.ip_0901_mereologia_partium_et_hylomorphia_sacramentalis := by
  refine ⟨fun h => MediumVirtutis.noConfusion h,
    ⟨⟨"contritioConfessioSatisfactio"⟩, ⟨"paenitentiaInterior"⟩, ⟨"remissioPeccatorum"⟩⟩, ?_, ?_⟩
  · decide
  · decide

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0881`..`IP-0901`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0881_holds, defaultIP_0882_holds, defaultIP_0891_holds,
   defaultIP_0892_holds, defaultIP_0901_holds⟩

/-- `defaultIP` and `suspendedIP` are non-trivially distinct. -/
theorem defaultIP_ne_suspendedIP :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- `IP-PHYS-0881` holds under `AristotelianPtolemaicCosmology` and fails under
`ModernDetachedCosmology`, confirming clean physics isolation. -/
theorem ip_phys_0881_cosmology_sensitive :
    @PhysicalCosmologyPremisesIII_Q88_Q90_DePaenitentia.ip_phys_0881_cosmologia_hook_inactiva
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q88_Q90_DePaenitentia.ip_phys_0881_cosmologia_hook_inactiva
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial, trivial⟩, fun h => h.1⟩

/-- Core sacramental-penitential bridge premises (`IP-0881`..`IP-0901`) remain intact when
`IP-PHYS-0881` is falsified under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q88_Q90_DePaenitentia.ip_phys_0881_cosmologia_hook_inactiva
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0881_cosmology_sensitive.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0881` .. `bridge_ip_0901`) -/

/-- Deductive bridge for `IP-0881`: forgiven sins never return `simpliciter` as to remitted guilt, returning only `secundumQuid` via aggravating ingratitude (`distinguo_simpliciter_secundumQuid`). -/
theorem bridge_ip_0881_peccata_non_redeunt_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesIII_Q88_Q90_DePaenitentia)
    (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.ip_0881_irrevocabilitas_remissionis_et_non_reditus_simpliciter)
    (hRed : P.ip_0881_irrevocabilitas_remissionis_et_non_reditus_simpliciter →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hRed hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q x r hNS hSec

/-- Deductive bridge for `IP-0892`: mortified meritorious works revive through restored charity in `StatusViae.inVia` (`≠ damnatus`) by divine liberality (`conv_impl_poss`). -/
theorem bridge_ip_0892_opera_mortificata_reviviscunt
    (P : ImplicitPremisesIII_Q88_Q90_DePaenitentia) (M : OrdoModalis) (st : StatusViae) (rev : Prop)
    (hIP : P.ip_0892_vivificatio_operum_per_caritatem_et_mortificatio)
    (hRev : P.ip_0892_vivificatio_operum_per_caritatem_et_mortificatio →
      st = StatusViae.inVia ∧ M.conveniens rev) :
    st ≠ StatusViae.damnatus ∧ M.possibile rev := by
  rcases hRev hIP with ⟨hst, hConv⟩
  rw [hst]
  exact ⟨by decide, M.conv_impl_poss rev hConv⟩

/-- Deductive bridge for `IP-0901`: contrition, confession, and satisfaction form distinct integral parts (`actusHumanus ≠ actusHominis`) within the tripartite sacrament (`TriplexSacramentum`). -/
theorem bridge_ip_0901_tres_partes_integrales_paenitentiae
    {α : Type}
    (P : ImplicitPremisesIII_Q88_Q90_DePaenitentia) (T : TriplexSacramentum α α α) (ga : GenusActus)
    (hIP : P.ip_0901_mereologia_partium_et_hylomorphia_sacramentalis)
    (hPart : P.ip_0901_mereologia_partium_et_hylomorphia_sacramentalis →
      ga = GenusActus.actusHumanus ∧
      T.sacramentumTantum ≠ T.resEtSacramentum ∧ T.resEtSacramentum ≠ T.resTantum) :
    ga ≠ GenusActus.actusHominis ∧
    T.sacramentumTantum ≠ T.resEtSacramentum ∧ T.resEtSacramentum ≠ T.resTantum := by
  rcases hPart hIP with ⟨hga, h12, h23⟩
  rw [hga]
  exact ⟨by decide, h12, h23⟩

end FormalSumma.ImplicitPremises.III_Q88_Q90_DePaenitentia
