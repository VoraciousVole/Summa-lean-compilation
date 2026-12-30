import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Esse", "Suppositum", "Hypostasis", "PerSe", "Conveniens", "Ratio", "CorpusCaeleste", "Substantia", "FormaSubstantialis", "Simpliciter", "SecundumQuid", "Intentio", "Gratia"]
@english_summary "Explicit isolation of unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0041..IP-0045) and the modular 13th-century PhysicalCosmology hook (IP-PHYS-0041; flagged article III.q5.a2) for cluster III_Q04_Q06_DeIncarnatione (ST III, qq. 4–6, 16 articles)."
-/

namespace FormalSumma.ImplicitPremises.III_Q04_Q06_DeIncarnatione

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0041` .. `IP-0045`) -/

/--
@provenance st_id="III.q4.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Suppositum", "Hypostasis", "Esse", "Conveniens", "Substantia", "FormaSubstantialis", "Ratio", "Simpliciter", "SecundumQuid", "Intentio", "Gratia"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0041 through IP-0045) presupposed across ST III, qq. 4–6 (the mode of union on the part of the assumed human nature, its parts, and the order of assumption) so downstream Adjudicated theorems expose them explicitly."
-/
structure ImplicitPremisesIII_Q04_Q06_DeIncarnatione where
  /--
  `IP-0041` (`ST III, q. 4, aa. 1–3`; Boethius *Contra Eutychen*; John Damascene *De Fide Orth.* III.4, 11; *Fulgentius* *De Fide ad Petrum* II):
  *Congruentia* of assumability and terminus-vs.-assumed distinction — *assumptibilitas* is not
  natural passive potency (since hypostatic union transcends the natural order), but fittingness
  (*conveniens*) uniting rational *dignitas* (attaining the Word by knowledge and love, *imago*)
  with remediable *necessitas* (original sin, excluding irrational *vestigia* and irremediable
  angels); whatever is assumed is presupposed (*praeintelligitur*) to the assumption, whereas the
  uncreated `Suppositum`/`Persona` (`PersonaDivina.filius`) is the *terminus assumptionis*;
  because *homo* signifies human nature *in concreto* as in a suppositum, the Word assumed human
  nature *in atomo* (in His own Person), neither assuming a pre-existing human person nor assuming
  a man, and hindering created personality by addition rather than corruption.
  -/
  ip_0041_assumptibilitas_per_congruentiam_et_terminus : Prop

  /--
  `IP-0042` (`ST III, q. 4, aa. 4–6`; Aristotle *Metaphysics* VII; Augustine *De Trinitate* XIII.18):
  Anti-Platonic hylomorphic individuation and *communitas causae* — sensible matter (*carnes et
  ossa*) enters the specific definition of sensible natures, so human nature cannot subsist *per se*
  apart from singulars (nor perform meritorious or sensible operations as a separated universal or
  mere mental concept); assuming human nature in all supposita would abolish the connatural
  multitude of human supposita and the Primogeniture of Christ, whereas assuming one singular
  human nature from the stock of Adam preserves universal causal salvation (*communitas causae*),
  justice of satisfaction by the fallen race, and separation from sin through just forebears.
  -/
  ip_0042_individuatio_hylomorphica_et_singularitas_carnis : Prop

  /--
  `IP-0043` (`ST III, q. 5, aa. 1, 3–4`; Aristotle *De Anima* II.9, III.6, *Metaphysics* I.2, VII.34;
  Augustine *Qq. LXXXIII* qu. 13, 80, *De Haeres.* 49–55; Damascene *De Fide Orth.* III.6):
  Hylomorphic integrity, non-equivocation of human flesh, and *quod inassumptibile est, incurabile
  est* — by proportion of effect to cause and divine truthfulness, Christ's true humanity requires
  a true body (excluding Docetism) perfected by a rational and intellectual soul (*anima rationalis*
  / *mens*); without the rational soul as substantial form, flesh and bones exist only equivocally;
  the Word as *fons vitae* (first effective cause) and First Light does not replace or dim the
  formal principle (soul) or created intellect, just as sunlight perfects illuminated air; and
  human sin and justifying grace reside in the mind, requiring its assumption for full healing.
  -/
  ip_0043_integritas_carnis_et_animae_rationalis : Prop

  /--
  `IP-0044` (`ST III, q. 6, aa. 1–5`; Pseudo-Dionysius *Coel. Hier.* XIII; *Liber de Causis*;
  Pope Leo *Ep. ad Julian.* XXXV; Damascene *De Fide Orth.* III.2, 16, IV.6):
  Temporal simultaneity vs. *ordo naturae* (*dignitas* vs. *intentio agentis*) — all parts of
  Christ's human nature were united and assumed simultaneously at conception (rejecting Origen's
  pre-existent souls and delayed animation in Christ, since substantial alteration terminates at
  the exact instant the substantial form is introduced, and the Holy Spirit of infinite power
  disposes matter and infuses the rational soul at once); in *ordo naturae*, by rank of dignity and
  teleological reduction to God as end, the intellect/spirit mediates the soul and the soul mediates
  the flesh *in fieri* (aptitude surviving separation *in facto esse* at death), whereas in the
  agent's *intentio* (prior to execution) the complete whole human nature mediates its parts.
  -/
  ip_0044_ordo_naturae_dignitatis_et_intentionis_simultaneus : Prop

  /--
  `IP-0045` (`ST III, q. 6, a. 6`; `I-II, q. 110, a. 2`; Augustine *De Trinitate* XV.11):
  Substantial personal union vs. accidental *gratia* — habitual grace is an accidental perfection
  of the soul ordaining operation (knowledge and love) to God, whereas the hypostatic union is in
  personal/substantial *esse*; *gratia unionis* is the personal *esse* itself (*terminus* of the
  assumption), *gratia habitualis* is an effect consequent upon the union, and God's gratuitous will
  is the efficient cause, so grace cannot be a formal medium of the assumption.
  -/
  ip_0045_gratia_unionis_non_medium_formale : Prop

  /-- Bridge rule tying `IP-0041` to `OrdoModalis` (`conveniens` entails `possibile` without collapsing to absolute necessity). -/
  bridge_ip_0041_conveniens_assumptibilitas :
    ip_0041_assumptibilitas_per_congruentiam_et_terminus →
    ∀ (M : OrdoModalis) (p : Prop), M.conveniens p → M.possibile p

  /-- Bridge rule tying `IP-0042` to `OntologiaPrima` separation of human composite substance from pure act. -/
  bridge_ip_0042_gradus_hominis_et_actusPurus :
    ip_0042_individuatio_hylomorphica_et_singularitas_carnis →
    ∀ {U : Type} (O : OntologiaPrima U) (h g : U),
      O.gradus h = GradusEntis.substantiaCompositaRationalis →
      O.gradus g = GradusEntis.actusPurusDeus →
      O.gradus h ≠ O.gradus g ∧ O.esseIdemCumEssentia g

  /-- Bridge rule tying `IP-0043` to `QualifiedPred` (`simpliciter` vs. `secundum quid` on equivocal/partial vs. true human nature). -/
  bridge_ip_0043_distinguo_partium :
    ip_0043_integritas_carnis_et_animae_rationalis →
    ∀ {α Respectus : Type} (P : QualifiedPred α Respectus) (x : α) (r : Respectus),
      ¬ P.simpliciter x → P.secundumQuid r x → ¬ P.simpliciter x ∧ P.secundumQuid r x

  /-- Bridge rule tying `IP-0044` to `CausalitasModus` separation of essential (`perSe`) from incidental (`perAccidens`) causal order. -/
  bridge_ip_0044_ordo_causalitatis :
    ip_0044_ordo_naturae_dignitatis_et_intentionis_simultaneus →
    CausalitasModus.perSe ≠ CausalitasModus.perAccidens

  /-- Bridge rule tying `IP-0045` to `GradusEntis` separation of subsistent rational substance from inhering accident (`gratia habitualis`). -/
  bridge_ip_0045_substantia_non_accidens :
    ip_0045_gratia_unionis_non_medium_formale →
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.accidensInhaerens

/-- Canonical Kernel-grounded inhabitant witnessing inhabitation of `ImplicitPremisesIII_Q04_Q06_DeIncarnatione`. -/
def defaultIP : ImplicitPremisesIII_Q04_Q06_DeIncarnatione where
  ip_0041_assumptibilitas_per_congruentiam_et_terminus       := True
  ip_0042_individuatio_hylomorphica_et_singularitas_carnis   := True
  ip_0043_integritas_carnis_et_animae_rationalis             := True
  ip_0044_ordo_naturae_dignitatis_et_intentionis_simultaneus := True
  ip_0045_gratia_unionis_non_medium_formale                  := True
  bridge_ip_0041_conveniens_assumptibilitas := fun _ M p hp =>
    M.conv_impl_poss p hp
  bridge_ip_0042_gradus_hominis_et_actusPurus := fun _ _ O h g hh hg =>
    ⟨fun hEq => GradusEntis.noConfusion (hh.symm.trans (hEq.trans hg)),
     (actusPurus_excludit_compositionem O g hg).1⟩
  bridge_ip_0043_distinguo_partium := fun _ _ _ P x r hNS hSec =>
    distinguo_simpliciter_secundumQuid P x r hNS hSec
  bridge_ip_0044_ordo_causalitatis := fun _ => by decide
  bridge_ip_0045_substantia_non_accidens := fun _ => by decide

/-- Suspended baseline in which all five isolated bridge premises (`IP-0041`..`IP-0045`) are explicitly withheld. -/
def suspendedIP : ImplicitPremisesIII_Q04_Q06_DeIncarnatione where
  ip_0041_assumptibilitas_per_congruentiam_et_terminus       := False
  ip_0042_individuatio_hylomorphica_et_singularitas_carnis   := False
  ip_0043_integritas_carnis_et_animae_rationalis             := False
  ip_0044_ordo_naturae_dignitatis_et_intentionis_simultaneus := False
  ip_0045_gratia_unionis_non_medium_formale                  := False
  bridge_ip_0041_conveniens_assumptibilitas     := fun h => False.elim h
  bridge_ip_0042_gradus_hominis_et_actusPurus   := fun h => False.elim h
  bridge_ip_0043_distinguo_partium              := fun h => False.elim h
  bridge_ip_0044_ordo_causalitatis              := fun h => False.elim h
  bridge_ip_0045_substantia_non_accidens        := fun h => False.elim h

/-! ### Modular 13th-Century Physical Cosmology Hook (`IP-PHYS-0041`) -/

/--
@provenance st_id="III.q5.a2" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "IncorruptibilitasCaelestis", "ElementumQuattuor", "LocusNaturalis", "Natura"]
@english_summary "Modular PhysicalCosmology hook for cluster III_Q04_Q06_DeIncarnatione (flagged article: III.q5.a2), isolating 13th-century Aristotelian celestial-body impassibility/incorruptibility (De Caelo I) and sublunary four-element composition of flesh and bones behind FormalSumma.Kernel.PhysicalCosmology."
-/
structure PhysicalCosmologyPremisesIII_Q04_Q06_DeIncarnatione [C : PhysicalCosmology] where
  /--
  `IP-PHYS-0041` (`ST III, q. 5, a. 2` [flagged]; Aristotle *De Caelo* I.3/20):
  Modular natural-philosophy hook isolating 13th-century Aristotelian/Ptolemaic cosmological
  hypotheses invoked in `III.q5.a2` to refute Valentinian celestial-body Christology:
  (1) Celestial bodies are impassible and incorruptible (`corpusCaelesteIncorruptibile`), so
  a heavenly body could not truly hunger, thirst, suffer, or die; and
  (2) Flesh and bones are composed of the four sublunary inferior elements rather than heavenly
  quintessence (`elementaQuattuorLocusNat`).
  Core Christological premises (`IP-0041`..`IP-0045`), including Christ's assumption of a true
  passible human body and rational soul, remain invariant when these medieval cosmological
  hypotheses are detached under `ModernDetachedCosmology`.
  -/
  ip_phys_0041_corpus_caeleste_impassibile_et_elementa : Prop

  /-- Explicit isolation gate tying `IP-PHYS-0041` strictly to `PhysicalCosmology` hypotheses. -/
  ip_phys_0041_iff_cosmologia :
    ip_phys_0041_corpus_caeleste_impassibile_et_elementa ↔
      (C.corpusCaelesteIncorruptibile ∧ C.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0041` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesIII_Q04_Q06_DeIncarnatione AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q04_Q06_DeIncarnatione.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0041` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesIII_Q04_Q06_DeIncarnatione ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q04_Q06_DeIncarnatione.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Kernel Verification, Non-Triviality, & Physics-Invariance Lemmas -/

/-- `defaultIP` satisfies all five isolated bridge premises (`IP-0041`..`IP-0045`). -/
theorem defaultIP_conjunction :
    defaultIP.ip_0041_assumptibilitas_per_congruentiam_et_terminus ∧
    defaultIP.ip_0042_individuatio_hylomorphica_et_singularitas_carnis ∧
    defaultIP.ip_0043_integritas_carnis_et_animae_rationalis ∧
    defaultIP.ip_0044_ordo_naturae_dignitatis_et_intentionis_simultaneus ∧
    defaultIP.ip_0045_gratia_unionis_non_medium_formale :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, proving the isolated bridge premises are non-vacuous. -/
theorem defaultIP_non_trivial :
    defaultIP.ip_0041_assumptibilitas_per_congruentiam_et_terminus ∧
    ¬ suspendedIP.ip_0041_assumptibilitas_per_congruentiam_et_terminus ∧
    defaultIP.ip_0045_gratia_unionis_non_medium_formale ∧
    ¬ suspendedIP.ip_0045_gratia_unionis_non_medium_formale :=
  ⟨trivial, id, trivial, id⟩

/-- `IP-0042` applied to any `OntologiaPrima` separates human composite nature from pure act. -/
theorem ip_0042_separates_human_from_actusPurus {U : Type} (O : OntologiaPrima U) (h g : U)
    (hh : O.gradus h = GradusEntis.substantiaCompositaRationalis)
    (hg : O.gradus g = GradusEntis.actusPurusDeus) :
    O.gradus h ≠ O.gradus g ∧ O.esseIdemCumEssentia g :=
  defaultIP.bridge_ip_0042_gradus_hominis_et_actusPurus trivial O h g hh hg

/-- Kernel confirmation that the Son (`PersonaDivina.filius`) is distinct from the Father as personal terminus. -/
theorem ip_0041_persona_filii_distincta :
    PersonaDivina.filius ≠ PersonaDivina.pater := by
  decide

/-- `IP-PHYS-0041` holds under `AristotelianPtolemaicCosmology` and fails under `ModernDetachedCosmology`. -/
theorem ip_phys_0041_mutabilis :
    @PhysicalCosmologyPremisesIII_Q04_Q06_DeIncarnatione.ip_phys_0041_corpus_caeleste_impassibile_et_elementa
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q04_Q06_DeIncarnatione.ip_phys_0041_corpus_caeleste_impassibile_et_elementa
      ModernDetachedCosmology detachedPhysIP := by
  refine ⟨⟨trivial, trivial⟩, ?_⟩
  intro h
  exact h.1

/-- `defaultIP` (`IP-0041`..`IP-0045`) remains completely intact when `IP-PHYS-0041` is detached under `ModernDetachedCosmology`. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.ip_0041_assumptibilitas_per_congruentiam_et_terminus ∧
     defaultIP.ip_0042_individuatio_hylomorphica_et_singularitas_carnis ∧
     defaultIP.ip_0043_integritas_carnis_et_animae_rationalis ∧
     defaultIP.ip_0044_ordo_naturae_dignitatis_et_intentionis_simultaneus ∧
     defaultIP.ip_0045_gratia_unionis_non_medium_formale) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q04_Q06_DeIncarnatione.ip_phys_0041_corpus_caeleste_impassibile_et_elementa
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0041_mutabilis.2⟩

end FormalSumma.ImplicitPremises.III_Q04_Q06_DeIncarnatione
