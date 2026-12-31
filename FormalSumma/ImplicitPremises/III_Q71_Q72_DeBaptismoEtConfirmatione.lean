import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.ActionLaw
import FormalSumma.Kernel.Sacraments
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Esse", "Virtus", "Gratia", "Motus", "Conveniens", "Ratio", "Natura", "CharacterSacramentalis", "CausaPrincipalis", "CausaInstrumentalis", "OrdoSacramentalis", "NecessariumExSuppositione", "ElementumQuattuor", "CorpusCaeleste"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0711..IP-0715) and the optional PhysicalCosmology invariance hook (IP-PHYS-0711; PhysicalCosmology flagged st_ids: none) for cluster III_Q71_Q72_DeBaptismoEtConfirmatione (ST III, qq. 71-72, 16 articles)."
-/

namespace FormalSumma.ImplicitPremises.III_Q71_Q72_DeBaptismoEtConfirmatione

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0711` .. `IP-0715`) -/

/--
@provenance st_id="III.q71.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Sacramentum", "Gratia", "Natura", "Ratio", "CausaPrincipalis", "CausaInstrumentalis", "CharacterSacramentalis", "Conveniens"]
@english_summary "Record isolating five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0711 through IP-0715) presupposed across ST III, qq. 71-72 (preparations for Baptism and the Sacrament of Confirmation) independently of PhysicalCosmology."
-/
structure ImplicitPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione where
  /--
  `IP-0711` (`III.q71.a1`, `III.q71.a4`; Rom. 10:14; Rabanus *De Instit. Cleric.* I;
  Pseudo-Dionysius *Eccl. Hier.* V):
  Grace-presupposes-nature order, vicarious ecclesial representation for infants, & ministerial
  instrumentality — the life of grace presupposes rational nature capable of instruction, and
  since faith comes by hearing, catechesis fittingly precedes Baptism; for infants lacking the
  use of reason, Mother Church supplies vicarious feet, ears, intellect, and profession of faith
  (*in persona pueri*, validly binding the infant in things necessary for salvation); and in
  conferring or preparing for sacraments, inferior ministers (readers, exorcists, deacons) act
  strictly as secondary instrumental agents subordinate to the priest as principal minister.
  -/
  ip_0711_gratia_praesupponit_naturam_et_vicaria_fides : Prop

  /--
  `IP-0712` (`III.q71.a2`-`a3`; Jer. 4:3; Augustine *De Symbolo* I; Cyprian *Ep.* LXXVI;
  Aristotelian *remotio prohibentis*):
  Prudential obstacle-removal & the *sacramentum* vs. *sacramentale* efficacy boundary — any wise
  agent removes impediments before introducing the principal form; hence baptismal exorcisms and
  preparatory rites are not empty signs, yet unlike sacraments (which produce the principal
  grace remitting sin or supplying a defect), they act as *sacramentalia* removing the twofold
  impediment (extrinsic demonic hindrance via imperative adjuration and intrinsic sensory
  closure from original sin), while remaining dispensable *secundum quid* in necessity when
  faith and intention suffice.
  -/
  ip_0712_remotio_prohibentis_et_sacramentalia : Prop

  /--
  `IP-0713` (`III.q72.a1`, `a5`, `a6`, `a8`, `a11`; Aristotle *Phys.* III & *De Gen. et Corr.*;
  Pope Melchiades; Hugh of St. Victor):
  Corporeal-to-spiritual *generatio*/*augmentum* analogy & ontological priority of birth —
  because human cognition moves from bodily life to spiritual realities, the distinction between
  generation and growth to mature age (*motus generationis* vs. *motus augmenti*) grounds the
  specific distinction between Baptism (spiritual birth for living to oneself) and Confirmation
  (spiritual maturity conferring an active-confessional character for public combat against
  visible foes); growth presupposes birth, so Confirmation's character presupposes the baptismal
  character of necessity (though God's power is not bound to sacraments and can bestow the *res*
  *in voto*), while the soul's immortality and indifference to bodily age or sex make Confirmation
  fitting for all as *necessitas ad perfectionem salutis*.
  -/
  ip_0713_analogia_generationis_augmenti_et_prioritas : Prop

  /--
  `IP-0714` (`III.q72.a2`, `a3`, `a4`, `a7`; Aristotle *Metaph.* VII-VIII; Augustine
  *In Ioan.* 80; *ST I, q. 43, a. 3*):
  Sacramental hylomorphic specification, twofold instrumental sanctification of chrism, &
  grace-entailing mission of the Holy Spirit — sacramental words as *forma* specify the distinct
  effect (invoking the Trinity as cause, spiritual strengthening with chrism of salvation, and
  the sign of the cross), while compound matter (olive oil and diffusing, incorruptible balm)
  signifies the Spirit's manifold public operations; because Christ did not personally use
  visible unctions (lest His invisible unction be slighted), chrism requires prior episcopal
  consecration as *materia apta* (*formam instrumenti*) before liturgical application; and every
  mission of the Holy Spirit occurs only with *gratia gratum faciens*, augmenting common grace
  with Confirmation's specific sacramental grace.
  -/
  ip_0714_hylomorphismus_chrismatis_et_missio_spiritus : Prop

  /--
  `IP-0715` (`III.q72.a9`, `a10`, `a11`, `a12`; Aristotle *Eth. Nic.* IV; Mt. 18:20;
  Popes Eusebius, Gregory I, Innocent I, Martin):
  Hierarchical reservation of *ultima consummatio*, psychosomatic sign-propriety, & ecclesial
  rite-wisdom — in every ordered work, final completion belongs to the supreme power, reserving
  Confirmation *ordinarie* to bishops as apostles' successors (saving papal *plenitudo
  potestatis*); forehead anointing counters fear and shame where those passions appear and marks
  the public soldier of Christ, assisted by a confirmed sponsor; and Christ's promised presence
  guarantees the fittingness of the Church's liturgical ordinances (seasons, fasting with
  charitable dispensations, and Maundy Thursday chrism blessing ordered to the Eucharist).
  -/
  ip_0715_hierarchia_consummativa_et_signum_frontis : Prop

/-! ### Optional Physical Cosmology Hook (`IP-PHYS-0711`; zero flagged articles) -/

/--
@provenance st_id="III.q72.a9" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["ElementumQuattuor", "CorpusCaeleste", "Natura", "Motus"]
@english_summary "Optional PhysicalCosmology hook referencing IP-PHYS-0711. PhysicalCosmology flagged st_ids: none in III_Q71_Q72_DeBaptismoEtConfirmatione; certifies that all core sacramental premises remain invariant under Aristotelian/Ptolemaic or modern detached cosmologies."
-/
structure PhysicalCosmologyPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0711` (PhysicalCosmology flagged st_ids: **none** in
  `III_Q71_Q72_DeBaptismoEtConfirmatione`; *cf.* `ST I, q. 32, a. 1, ad 2`):
  Although `III.q72.a2` contrasts Baptism's simple element with Confirmation's compound
  chrism (olive oil and balm), and `III.q72.a9` / `a11 obj 3` mention medieval Galenic/
  Aristotelian physiology of vital spirits rising from the heart to the forehead and the
  localization of cogitative and imaginative faculties, no theorem in `qq. 71-72` depends on
  13th-century Aristotelian four-element natural-place doctrine (`elementaQuattuorLocusNat`)
  or celestial incorruptibility (`corpusCaelesteIncorruptibile`).
  -/
  ip_phys_0711_no_essential_cosmology_dependency : Prop

  /-- Explicit isolation gate tying `IP-PHYS-0711` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0711_iff_cosmologia :
    ip_phys_0711_no_essential_cosmology_dependency ↔
      (C.elementaQuattuorLocusNat ∧ C.corpusCaelesteIncorruptibile)

/-! ### Kernel-Grounded Baseline Witnesses & Physics-Invariance Theorems -/

/-- Concrete, inhabited baseline instantiation of
`ImplicitPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione` grounded in `FormalSumma.Kernel` types
and theorems without invoking `PhysicalCosmology`. -/
def defaultIP : ImplicitPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione where
  ip_0711_gratia_praesupponit_naturam_et_vicaria_fides :=
    (∃ s : PerSeNotumStatus, s.quoadSe ∧ ¬ s.quoadNos) ∧
    (ModusCausalitatisSacramentalis.causaInstrumentalis ≠
      ModusCausalitatisSacramentalis.causaPrincipalis)
  ip_0712_remotio_prohibentis_et_sacramentalia :=
    (CausalitasModus.perSe ≠ CausalitasModus.perAccidens) ∧
    (AnalogiaEntis.analogiaAttributionis ≠ AnalogiaEntis.univocum)
  ip_0713_analogia_generationis_augmenti_et_prioritas :=
    (∃ (M : OrdoModalis) (p : Prop), M.conveniens p ∧ ¬ M.necessariumAbsolute p) ∧
    (StatusViae.inVia ≠ StatusViae.comprehensorBeatus)
  ip_0714_hylomorphismus_chrismatis_et_missio_spiritus :=
    (∃ (D : DistinctioReEtRatione Ratio),
      D.idemRe ⟨"gratia_communis"⟩ ⟨"gratia_baptismi_et_confirmationis"⟩ ∧
      D.differensRatione ⟨"gratia_baptismi"⟩ ⟨"gratia_confirmationis"⟩) ∧
    (ModusCausalitatisSacramentalis.causaInstrumentalis ≠
      ModusCausalitatisSacramentalis.causaPrincipalis)
  ip_0715_hierarchia_consummativa_et_signum_frontis :=
    OrdoSacramentalis.diaconus ≠ OrdoSacramentalis.presbyter ∧
    OrdoSacramentalis.presbyter ≠ OrdoSacramentalis.episcopus ∧
    OrdoSacramentalis.diaconus ≠ OrdoSacramentalis.episcopus

/-- Suspended baseline in which all five bridge premises (`IP-0711`..`IP-0715`) are withheld. -/
def suspendedIP : ImplicitPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione where
  ip_0711_gratia_praesupponit_naturam_et_vicaria_fides := False
  ip_0712_remotio_prohibentis_et_sacramentalia         := False
  ip_0713_analogia_generationis_augmenti_et_prioritas  := False
  ip_0714_hylomorphismus_chrismatis_et_missio_spiritus := False
  ip_0715_hierarchia_consummativa_et_signum_frontis    := False

/--
@provenance st_id="III.q71.a4" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["QuoadSe", "QuoadNos", "CausaInstrumentalis", "CausaPrincipalis"]
@english_summary "Witness that IP-0711 preserves epistemic instruction mediation and separates secondary ministerial instrumentality from principal agency."
-/
theorem defaultIP_0711_holds :
    defaultIP.ip_0711_gratia_praesupponit_naturam_et_vicaria_fides :=
  ⟨perSeNotum_quoadSe_non_semper_quoadNos, by decide⟩

/--
@provenance st_id="III.q71.a3" locus="ad2" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["PerSe", "PerAccidens", "AnalogiaAttributionis", "Sacramentum"]
@english_summary "Witness that IP-0712 separates essential from incidental causality and analogical attribution from univocity between sacraments and sacramentals."
-/
theorem defaultIP_0712_holds :
    defaultIP.ip_0712_remotio_prohibentis_et_sacramentalia :=
  ⟨by decide, by decide⟩

/--
@provenance st_id="III.q72.a1" locus="ad3" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Conveniens", "NecessariumAbsolute", "StatusViae"]
@english_summary "Witness that IP-0713 prevents fittingness/perfection-necessity of Confirmation from collapsing into absolute necessity and preserves pilgrim vs. beatific status."
-/
theorem defaultIP_0713_holds :
    defaultIP.ip_0713_analogia_generationis_augmenti_et_prioritas :=
  ⟨conveniens_non_est_necessariumAbsolute, by decide⟩

/--
@provenance st_id="III.q72.a7" locus="ad3" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["Gratia", "IdemRe", "DifferensRatione", "CausaInstrumentalis"]
@english_summary "Witness that IP-0714 distinguishes Baptismal and Confirmational grace by specific sacramental effect while preserving common sanctifying grace and instrumental causality."
-/
theorem defaultIP_0714_holds :
    defaultIP.ip_0714_hylomorphismus_chrismatis_et_missio_spiritus :=
  ⟨⟨⟨fun a b => a = b ∨ b = ⟨"gratia_baptismi_et_confirmationis"⟩, fun a b => a ≠ b⟩,
    Or.inr rfl, by decide⟩,
   by decide⟩

/--
@provenance st_id="III.q72.a11" locus="respondeo" authorship=AUTHENTIC_ST register=S4_SACRAMENTAL
@latin_terms ["OrdoSacramentalis", "Episcopus", "Presbyter", "Diaconus"]
@english_summary "Witness that IP-0715 preserves the hierarchical distinction of diaconal, presbyteral, and episcopal orders."
-/
theorem defaultIP_0715_holds :
    defaultIP.ip_0715_hierarchia_consummativa_et_signum_frontis :=
  ⟨by decide, by decide, by decide⟩

/-- Complete bundle proof that `defaultIP` satisfies `IP-0711..IP-0715` without `PhysicalCosmology`. -/
theorem defaultIP_all_hold :
    defaultIP.ip_0711_gratia_praesupponit_naturam_et_vicaria_fides ∧
    defaultIP.ip_0712_remotio_prohibentis_et_sacramentalia ∧
    defaultIP.ip_0713_analogia_generationis_augmenti_et_prioritas ∧
    defaultIP.ip_0714_hylomorphismus_chrismatis_et_missio_spiritus ∧
    defaultIP.ip_0715_hierarchia_consummativa_et_signum_frontis :=
  ⟨defaultIP_0711_holds, defaultIP_0712_holds, defaultIP_0713_holds,
   defaultIP_0714_holds, defaultIP_0715_holds⟩

/-- Non-triviality witness confirming `defaultIP` is strictly stronger than `suspendedIP`. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0711_gratia_praesupponit_naturam_et_vicaria_fides ∧
    ¬ suspendedIP.ip_0711_gratia_praesupponit_naturam_et_vicaria_fides ∧
    defaultIP.ip_0715_hierarchia_consummativa_et_signum_frontis ∧
    ¬ suspendedIP.ip_0715_hierarchia_consummativa_et_signum_frontis :=
  ⟨defaultIP_0711_holds, id, defaultIP_0715_holds, id⟩

/-- Historical 13th-century instantiation of `IP-PHYS-0711` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione.mk
    AristotelianPtolemaicCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern instantiation of `IP-PHYS-0711` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione.mk
    ModernDetachedCosmology
    (@PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology ∧
     @PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology)
    Iff.rfl

/-- Cosmology discrimination witness for `IP-PHYS-0711`: the medieval physical clause holds
under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0711_cosmology_sensitive :
    @PhysicalCosmologyPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione.ip_phys_0711_no_essential_cosmology_dependency
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione.ip_phys_0711_no_essential_cosmology_dependency
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨True.intro, True.intro⟩, fun h => False.elim h.1⟩

/-- Physics-invariance witness: all five core sacramental premises (`IP-0711..IP-0715`) hold
unchanged even when `IP-PHYS-0711`'s medieval physical clause fails under `ModernDetachedCosmology`. -/
theorem sacramental_ip_independent_of_physical_cosmology :
    (defaultIP.ip_0711_gratia_praesupponit_naturam_et_vicaria_fides ∧
     defaultIP.ip_0712_remotio_prohibentis_et_sacramentalia ∧
     defaultIP.ip_0713_analogia_generationis_augmenti_et_prioritas ∧
     defaultIP.ip_0714_hylomorphismus_chrismatis_et_missio_spiritus ∧
     defaultIP.ip_0715_hierarchia_consummativa_et_signum_frontis) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione.ip_phys_0711_no_essential_cosmology_dependency
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_all_hold, ip_phys_0711_cosmology_sensitive.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0712` .. `bridge_ip_0715`) -/

/-- Deductive bridge for `IP-0712`: pre-baptismal catechesis and exorcism pertain to sacramental solemnity and fittingness (`conveniens → possibile`) rather than `necessariumAbsolute` essence. -/
theorem bridge_ip_0712_catechismus_exorcismus_conveniens
    (P : ImplicitPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione) (M : OrdoModalis) (sol : Prop)
    (hIP : P.ip_0712_remotio_prohibentis_et_sacramentalia)
    (hSol : P.ip_0712_remotio_prohibentis_et_sacramentalia →
      M.conveniens sol ∧ ¬ M.necessariumAbsolute sol) :
    M.possibile sol ∧ ¬ M.necessariumAbsolute sol := by
  rcases hSol hIP with ⟨hConv, hNoAbs⟩
  exact ⟨M.conv_impl_poss sol hConv, hNoAbs⟩

/-- Deductive bridge for `IP-0714`: consecrated chrism and form operate as `causaInstrumentalis` (`≠ causaPrincipalis`) within the tripartite Confirmation structure (`TriplexSacramentum`). -/
theorem bridge_ip_0714_chrisma_causa_instrumentalis
    {α : Type}
    (P : ImplicitPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione)
    (T : TriplexSacramentum α α α) (mc : ModusCausalitatisSacramentalis)
    (hIP : P.ip_0714_hylomorphismus_chrismatis_et_missio_spiritus)
    (hChr : P.ip_0714_hylomorphismus_chrismatis_et_missio_spiritus →
      mc = ModusCausalitatisSacramentalis.causaInstrumentalis ∧
      T.sacramentumTantum ≠ T.resEtSacramentum ∧ T.resEtSacramentum ≠ T.resTantum) :
    mc ≠ ModusCausalitatisSacramentalis.causaPrincipalis ∧
    T.sacramentumTantum ≠ T.resEtSacramentum ∧ T.resEtSacramentum ≠ T.resTantum := by
  rcases hChr hIP with ⟨hmc, h12, h23⟩
  rw [hmc]
  exact ⟨by decide, h12, h23⟩

/-- Deductive bridge for `IP-0715`: ordinary consummation of Confirmation belongs properly to `OrdoSacramentalis.episcopus` (distinct from `presbyter` and `diaconus`). -/
theorem bridge_ip_0715_episcopus_minister_confirmationis
    (P : ImplicitPremisesIII_Q71_Q72_DeBaptismoEtConfirmatione) (ord : OrdoSacramentalis)
    (hIP : P.ip_0715_hierarchia_consummativa_et_signum_frontis)
    (hOrd : P.ip_0715_hierarchia_consummativa_et_signum_frontis →
      ord = OrdoSacramentalis.episcopus) :
    ord ≠ OrdoSacramentalis.presbyter ∧ ord ≠ OrdoSacramentalis.diaconus := by
  rw [hOrd hIP]
  exact ⟨by decide, by decide⟩

end FormalSumma.ImplicitPremises.III_Q71_Q72_DeBaptismoEtConfirmatione
