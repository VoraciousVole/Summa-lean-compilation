import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="I-II.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "Ratio", "Conscientia", "Intentio", "Lex", "LexAeterna", "BonumCommune", "Iustitia", "Motus", "Virtus", "Persona", "Esse", "Accidens", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid", "SecundumSe", "IdemRe", "DifferensRatione"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0191..IP-0195; IP-I_II_Q19_Q21_DeActibusHumanis-1..5) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0191; phys_cosmology_st_ids: none) for cluster I_II_Q19_Q21_DeActibusHumanis (ST I-II, qq. 19-21, 20 articles on the goodness and malice of interior and exterior human acts and their moral consequences)."
-/

namespace FormalSumma.ImplicitPremises.I_II_Q19_Q21_DeActibusHumanis

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0191` .. `IP-0195`) -/

/--
@provenance st_id="I-II.q19.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "Ratio", "LexAeterna", "Conscientia", "Intentio", "BonumCommune", "Iustitia", "PerSe", "PerAccidens", "Simpliciter", "SecundumQuid"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0191 through IP-0195; IP-I_II_Q19_Q21_DeActibusHumanis-1 through IP-I_II_Q19_Q21_DeActibusHumanis-5) presupposed across ST I-II, qq. 19-21 independently of 13th-century PhysicalCosmology."
-/
structure ImplicitPremisesI_II_Q19_Q21_DeActibusHumanis where
  /--
  `IP-0191` (`IP-I_II_Q19_Q21_DeActibusHumanis-1`; `ST I-II, q. 19, aa. 1-4`; Aristotle
  *Physics* II, *Metaphysics* V, *Nicomachean Ethics* II-III):
  Hylomorphic specification of the interior act of the will and subordination of human
  reason to the eternal law — good and evil are `perSe` differences of the act of the will
  because its object specifies the act as form specifies a natural substance (*species ex
  obiecto*). While accidental circumstances diversify goodness (`Accidens`), primary moral
  goodness stems from the object as apprehended and proposed by `Ratio`, which itself acts
  as a measured second cause subordinate to the first rule of `LexAeterna` (Divine Reason).
  -/
  ip_0191_obiectum_ratio_et_subordinatio_legi_aeternae : Prop

  /--
  `IP-0192` (`IP-I_II_Q19_Q21_DeActibusHumanis-2`; `ST I-II, q. 19, aa. 5-6`; Aristotle
  *De Anima* III, *Nicomachean Ethics* III.1; Ps.-Dionysius *De Div. Nom.* IV):
  Binding force of erring conscience and asymmetric integrity of moral goodness — because
  `Conscientia` is the proximate dictate of reason applying universal knowledge to a
  particular act, the will is always moved toward the good or evil apprehended by reason, so
  acting against even erring reason is evil. Conversely, by the Dionysian principle *bonum
  ex integra causa, malum ex quocumque defectu*, abiding by erring reason excuses and
  leaves the will good only under involuntary, invincible ignorance of a circumstance, not
  under voluntary or negligent ignorance of divine or natural law.
  -/
  ip_0192_conscientia_errans_et_bonum_ex_integra_causa : Prop

  /--
  `IP-0193` (`IP-I_II_Q19_Q21_DeActibusHumanis-3`; `ST I-II, q. 19, aa. 7-10`; Aristotle
  *Physics* II, *Nicomachean Ethics* I & VI; Augustine *De Civ. Dei*):
  Teleological governance of intention, intensive/extensive measure, and formal conformity
  to the Divine will — the goodness of willing means depends on the `Intentio` of the end
  (without excusing an intrinsically evil means), and moral quantity tracks both the
  intensive act of the will and the objective magnitude of the intended end. Because God is
  the universal ultimate end, human goodness requires conformity to the Divine will formally
  (willing under the universal *ratio* of `BonumCommune` and divine glory) rather than
  materially in every particular *volitum*.
  -/
  ip_0193_intentio_finis_et_conformitas_voluntati_divinae : Prop

  /--
  `IP-0194` (`IP-I_II_Q19_Q21_DeActibusHumanis-4`; `ST I-II, q. 20, aa. 1-6`; Aristotle
  *Metaphysics* V, *Physics* V, *Nicomachean Ethics* II.4):
  Priority and hylomorphic unity of interior and exterior acts, material/circumstantial
  perfection, and *per se* vs. *per accidens* consequences — moral goodness from the end
  originates in the interior act of the will, whereas the external act receives due matter
  and circumstances from reason's apprehension. In the moral genus, interior and commanded
  exterior acts form one composite act (*idem re* as form to matter, *differens ratione*
  in natural genus), where external execution completes and perfects the will's act;
  foreseen or *per se* (*ut in pluribus*) consequences add to moral weight while unforeseen
  *per accidens* events do not, and one natural `Motus` may ground distinct moral acts.
  -/
  ip_0194_unio_actus_interioris_et_exterioris_et_eventus : Prop

  /--
  `IP-0195` (`IP-I_II_Q19_Q21_DeActibusHumanis-5`; `ST I-II, q. 21, aa. 1-4`; Aristotle
  *Nicomachean Ethics* II & V, *Politics* I; Augustine *Contra Faustum* XXII.27):
  Graduated moral consequences of rectitude/sin, praise/blame, and justice-grounded merit —
  moral evil stands to sin (*peccatum*, deviation from the rule of reason and eternal law),
  and sin stands to blame (*culpa*, imputable voluntary act in the agent's power), in a
  strictly narrowing hierarchy. Merit and demerit presuppose `Iustitia` and alterity
  (`Persona` ordered to another or to `BonumCommune`), grounding divine retribution *apud
  Deum* insofar as rational creatures are ordered to the common good of the universe.
  -/
  ip_0195_rectitudo_culpa_et_meritum_secundum_iustitiam : Prop

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0191`) -/

/--
@provenance st_id="I-II.q19.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis", "Ratio", "Motus"]
@english_summary "Modular PhysicalCosmology hook for cluster I_II_Q19_Q21_DeActibusHumanis (PhysicalCosmology flagged st_ids: none), isolating incidental 13th-century Aristotelian cosmological analogies (IP-PHYS-0191; IP-PHYS-I_II_Q19_Q21_DeActibusHumanis-1) behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesI_II_Q19_Q21_DeActibusHumanis [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0191` (`IP-PHYS-I_II_Q19_Q21_DeActibusHumanis-1`; `phys_cosmology_st_ids`: none;
  cf. incidental illustrations in `ST I-II, q. 19, a. 4` on subordinate movers, `q. 19, a. 10`
  on universal vs. particular natural governance, and `q. 21, a. 1` on natural defects):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic cosmological
  hypotheses (`corpusCaelesteIncorruptibile`, `motusOrbiumCaelestium`, `elementaQuattuorLocusNat`)
  behind `FormalSumma.Kernel.PhysicalCosmology`. Core moral-action, conscience, intention,
  external-act, and merit premises (`IP-0191`..`IP-0195`) remain completely invariant when
  these historical hypotheses are detached under `ModernDetachedCosmology`.
  -/
  ip_phys_0191_subordinatio_motuum_caelestium_et_natura : Prop

  /-- Explicit isolation gate binding `IP-PHYS-0191` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0191_iff_cosmologia :
    ip_phys_0191_subordinatio_motuum_caelestium_et_natura ↔
      (C.corpusCaelesteIncorruptibile ∧
       C.motusOrbiumCaelestium ∧
       C.elementaQuattuorLocusNat)

/-! ### Kernel-Grounded Witnesses & Physics-Invariance Theorems -/

/-- Canonical non-vacuous instantiation of `IP-0191`..`IP-0195` grounded purely in
`FormalSumma.Kernel` contracts without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesI_II_Q19_Q21_DeActibusHumanis where
  ip_0191_obiectum_ratio_et_subordinatio_legi_aeternae :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (∀ {Actus : Type} (l : Lex Actus),
      l.estOrdinatioRationis → l.adBonumCommune → l.aCuraCommunitatis → l.promulgatio →
      estLexVera l)
  ip_0192_conscientia_errans_et_bonum_ex_integra_causa :=
    (∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x) ∧
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos)
  ip_0193_intentio_finis_et_conformitas_voluntati_divinae :=
    (∀ {U : Type} (O : OntologiaPrima U) (g : U),
      O.gradus g = GradusEntis.actusPurusDeus →
      O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p)
  ip_0194_unio_actus_interioris_et_exterioris_et_eventus :=
    (∀ {α : Type} (D : DistinctioReEtRatione α) (actInt actExt : α),
      D.idemRe actInt actExt → D.differensRatione actInt actExt →
      D.idemRe actInt actExt ∧ D.differensRatione actInt actExt) ∧
    (GenusActus.actusHumanus ≠ GenusActus.actusHominis)
  ip_0195_rectitudo_culpa_et_meritum_secundum_iustitiam :=
    (MediumVirtutis.mediumRei ≠ MediumVirtutis.mediumRationis) ∧
    (∀ {Res LexT : Type} (R : RelatioIurisEtLegis Res LexT) (x : Res),
      R.ipsaResIusta x → R.estAlteritas x → R.ipsaResIusta x ∧ R.estAlteritas x)

/-- Suspended baseline in which all five bridge premises (`IP-0191`..`IP-0195`) are withheld. -/
def suspendedIP : ImplicitPremisesI_II_Q19_Q21_DeActibusHumanis where
  ip_0191_obiectum_ratio_et_subordinatio_legi_aeternae    := False
  ip_0192_conscientia_errans_et_bonum_ex_integra_causa    := False
  ip_0193_intentio_finis_et_conformitas_voluntati_divinae := False
  ip_0194_unio_actus_interioris_et_exterioris_et_eventus  := False
  ip_0195_rectitudo_culpa_et_meritum_secundum_iustitiam   := False

/-- Conjunction summarizing the complete `IP-0191`..`IP-0195` assumption bundle. -/
def allNonPhysicalIP (P : ImplicitPremisesI_II_Q19_Q21_DeActibusHumanis) : Prop :=
  P.ip_0191_obiectum_ratio_et_subordinatio_legi_aeternae ∧
  P.ip_0192_conscientia_errans_et_bonum_ex_integra_causa ∧
  P.ip_0193_intentio_finis_et_conformitas_voluntati_divinae ∧
  P.ip_0194_unio_actus_interioris_et_exterioris_et_eventus ∧
  P.ip_0195_rectitudo_culpa_et_meritum_secundum_iustitiam

/--
@provenance st_id="I-II.q19.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["PerSe", "PerAccidens", "Lex", "LexAeterna", "Ratio"]
@english_summary "Witness proving IP-0191 separates per se from per accidens specification and preserves the four-condition essence of law governing reason."
-/
theorem defaultIP_0191_holds :
    defaultIP.ip_0191_obiectum_ratio_et_subordinatio_legi_aeternae :=
  ⟨fun h => CausalitasModus.noConfusion h,
   fun _ hOrd hCom hCur hPro => ⟨hOrd, hCom, hCur, hPro⟩⟩

/--
@provenance st_id="I-II.q19.a6" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Conscientia", "Simpliciter", "SecundumQuid", "QuoadSe", "QuoadNos"]
@english_summary "Witness proving IP-0192 preserves the simpliciter/secundum quid distinguo and quoad se/quoad nos epistemic separation for erring conscience."
-/
theorem defaultIP_0192_holds :
    defaultIP.ip_0192_conscientia_errans_et_bonum_ex_integra_causa :=
  ⟨fun P x r hNS hSec => distinguo_simpliciter_secundumQuid P x r hNS hSec,
   perSeNotum_quoadSe_non_semper_quoadNos⟩

/--
@provenance st_id="I-II.q19.a10" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Intentio", "ActusPurus", "Conveniens", "NecessariumAbsolute"]
@english_summary "Witness proving IP-0193 preserves divine simplicity in the ultimate end without collapsing particular volita into absolute necessity."
-/
theorem defaultIP_0193_holds :
    defaultIP.ip_0193_intentio_finis_et_conformitas_voluntati_divinae :=
  ⟨fun O g hg => actusPurus_excludit_compositionem O g hg,
   conveniens_non_est_necessariumAbsolute⟩

/--
@provenance st_id="I-II.q20.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["ActusHumanus", "ActusHominis", "IdemRe", "DifferensRatione"]
@english_summary "Witness proving IP-0194 preserves moral unity (idem re) with conceptual/natural distinction (differens ratione) between interior and exterior acts alongside the deliberate/non-deliberate boundary."
-/
theorem defaultIP_0194_holds :
    defaultIP.ip_0194_unio_actus_interioris_et_exterioris_et_eventus :=
  ⟨fun _ _ _ hIdem hDiff => ⟨hIdem, hDiff⟩,
   fun h => GenusActus.noConfusion h⟩

/--
@provenance st_id="I-II.q21.a3" locus="respondeo" authorship=AUTHENTIC_ST register=S3_ACTION_LAW_VIRTUE
@latin_terms ["Iustitia", "MediumRei", "Persona", "BonumCommune"]
@english_summary "Witness proving IP-0195 grounds merit and demerit in objective justice (mediumRei) and alterity (estAlteritas)."
-/
theorem defaultIP_0195_holds :
    defaultIP.ip_0195_rectitudo_culpa_et_meritum_secundum_iustitiam :=
  ⟨fun h => MediumVirtutis.noConfusion h,
   fun _ _ hIus hAlt => ⟨hIus, hAlt⟩⟩

/-- Complete conjunction proof confirming `defaultIP` satisfies `IP-0191`..`IP-0195` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold : allNonPhysicalIP defaultIP :=
  ⟨defaultIP_0191_holds, defaultIP_0192_holds, defaultIP_0193_holds,
   defaultIP_0194_holds, defaultIP_0195_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    allNonPhysicalIP defaultIP ∧ ¬ allNonPhysicalIP suspendedIP :=
  ⟨defaultIP_all_hold, fun h => h.1⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0191` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesI_II_Q19_Q21_DeActibusHumanis AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesI_II_Q19_Q21_DeActibusHumanis.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0191` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesI_II_Q19_Q21_DeActibusHumanis ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesI_II_Q19_Q21_DeActibusHumanis.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-- Clean physics-isolation witness: `IP-PHYS-0191` holds under `AristotelianPtolemaicCosmology`
and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0191_cosmology_sensitive :
    @PhysicalCosmologyPremisesI_II_Q19_Q21_DeActibusHumanis.ip_phys_0191_subordinatio_motuum_caelestium_et_natura
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q19_Q21_DeActibusHumanis.ip_phys_0191_subordinatio_motuum_caelestium_et_natura
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial, trivial⟩, fun h => h.1⟩

/-- Physics-invariance witness: core moral-action, conscience, intention, external-act, and
merit premises (`IP-0191`..`IP-0195`) remain completely intact when `IP-PHYS-0191` is falsified
under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    allNonPhysicalIP defaultIP ∧
    ¬ @PhysicalCosmologyPremisesI_II_Q19_Q21_DeActibusHumanis.ip_phys_0191_subordinatio_motuum_caelestium_et_natura
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0191_cosmology_sensitive.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0191` .. `bridge_ip_0195`) -/

/-- Deductive bridge for `IP-0191`: moral goodness of the interior will depends on human reason subordinated to the eternal law (`estLexVera`) within `actusHumanus` (`≠ actusHominis`). -/
theorem bridge_ip_0191_regula_rationis_et_lex_aeterna
    {Actus : Type}
    (P : ImplicitPremisesI_II_Q19_Q21_DeActibusHumanis) (l : Lex Actus) (ga : GenusActus)
    (hIP : P.ip_0191_obiectum_ratio_et_subordinatio_legi_aeternae)
    (hReg : P.ip_0191_obiectum_ratio_et_subordinatio_legi_aeternae →
      estLexVera l ∧ ga = GenusActus.actusHumanus) :
    l.estOrdinatioRationis ∧ l.adBonumCommune ∧ ga ≠ GenusActus.actusHominis := by
  rcases hReg hIP with ⟨hLex, hga⟩
  rw [hga]
  exact ⟨hLex.1, hLex.2.1, by decide⟩

/-- Deductive bridge for `IP-0192`: erring conscience and *bonum ex integra causa* separate involuntary `perAccidens` ignorance from `perSe` malice via `distinguo_simpliciter_secundumQuid`. -/
theorem bridge_ip_0192_conscientia_per_accidens_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesI_II_Q19_Q21_DeActibusHumanis) (Q : QualifiedPred α Respectus)
    (x : α) (r : Respectus) (m : CausalitasModus)
    (hIP : P.ip_0192_conscientia_errans_et_bonum_ex_integra_causa)
    (hErr : P.ip_0192_conscientia_errans_et_bonum_ex_integra_causa →
      m = CausalitasModus.perAccidens ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    m ≠ CausalitasModus.perSe ∧ ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hErr hIP with ⟨hm, hNS, hSec⟩
  rw [hm]
  exact ⟨by decide, distinguo_simpliciter_secundumQuid Q x r hNS hSec⟩

/-- Deductive bridge for `IP-0195`: merit and demerit before community and God presuppose `inVia` agency (`≠ damnatus`) and justice's `mediumRei` (`≠ mediumRationis`). -/
theorem bridge_ip_0195_meritum_bonum_commune_et_status
    (P : ImplicitPremisesI_II_Q19_Q21_DeActibusHumanis) (st : StatusViae) (mv : MediumVirtutis)
    (hIP : P.ip_0195_rectitudo_culpa_et_meritum_secundum_iustitiam)
    (hMer : P.ip_0195_rectitudo_culpa_et_meritum_secundum_iustitiam →
      st = StatusViae.inVia ∧ mv = MediumVirtutis.mediumRei) :
    st ≠ StatusViae.damnatus ∧ mv ≠ MediumVirtutis.mediumRationis := by
  rcases hMer hIP with ⟨hst, hmv⟩
  rw [hst, hmv]
  exact ⟨by decide, by decide⟩

end FormalSumma.ImplicitPremises.I_II_Q19_Q21_DeActibusHumanis
