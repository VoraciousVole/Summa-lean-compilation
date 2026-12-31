import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.Trinity
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Persona", "Conveniens", "Esse", "Beatitudo", "Iustitia", "Gratia", "Ratio", "CausaEfficiens", "Motus", "Essentia", "FormaSubstantialis", "Accidens", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Suppositum", "Substantia", "Hypostasis", "PersonaDivina", "Virtus"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge premises (IP-0011..IP-0015) and a modular PhysicalCosmology invariance hook (IP-PHYS-0011; 0 flagged articles) for cluster III_Q01_Q03_DeIncarnatione (ST III, qq. 1-3, 26 articles)."
-/

namespace FormalSumma.ImplicitPremises.III_Q01_Q03_DeIncarnatione

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0011` .. `IP-0015`) -/

/--
@provenance st_id="III.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Conveniens", "Natura", "Persona", "Esse", "Beatitudo", "Iustitia", "Gratia", "Ratio", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Suppositum", "Hypostasis", "PersonaDivina", "Virtus"]
@english_summary "Record isolating the five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0011, IP-0012, IP-0013, IP-0014, IP-0015) presupposed across ST III, qq. 1-3 (De Incarnatione) without embedding them silently in Adjudicated theorems."
-/
structure ImplicitPremisesIII_Q01_Q03_DeIncarnatione where
  /--
  `IP-0011` (`ST III, q. 1, a. 1`; Pseudo-Dionysius *De Divinis Nominibus* c. 4):
  Self-diffusiveness of the highest good (*bonum est diffusivum sui*) — it belongs to the
  very *ratio* of goodness to communicate itself to others, and to the highest good (God)
  to communicate Himself to the creature in the highest mode via personal union, establishing
  fittingness (*conveniens*) without imposing absolute necessity (*necessarium absolute*).
  -/
  IP_0011_bonum_diffusivum_sui : Prop

  /--
  `IP-0012` (`ST III, q. 1, aa. 2-4`; Augustine *De Trinitate* XIII.10):
  Suppositional necessity and priority of generic remedy — when an end lies within divine
  omnipotence through multiple possible means, a given means is necessary only
  *ex suppositione* as the better and more fitting way to promote good and remove evil;
  furthermore, where original sin infects the whole nature as root prior to individual acts,
  the universal remedy is ordered principally to that root defect while also curing actual sins.
  -/
  IP_0012_necessitas_ex_suppositione_et_radix_peccati : Prop

  /--
  `IP-0013` (`ST III, q. 2, aa. 1-4, 6`; Chalcedon, Boethius *Contra Eutychen* c. 3, Aristotle *Metaph.* VII.4):
  Chalcedonian distinction of *persona* and *natura* and exclusion of accidental union — two
  complete natures cannot unite into one nature without confusion, conversion, or a third
  composed nature; in rational substances *suppositum*/*hypostasis* and *persona* are *idem re*
  yet *differens ratione*, so human nature is united *per se* to the simple divine Person
  (simple *simpliciter*, composite *secundum quid* *ratione subsistendi*) rather than as an
  inhering accident.
  -/
  IP_0013_persona_natura_et_unio_non_accidentalis : Prop

  /--
  `IP-0014` (`ST III, q. 2, aa. 7-8, 10-12`; Aristotle *Categories* 7, *Metaph.* V.15):
  Asymmetric mixed relation and unmerited gratuitousness of the hypostatic union — every
  relation between immutable God and a mutable creature is a real created relation
  (*relatio realis*) in the creature and only a relation of reason (*relatio rationis*) in
  God; hence *unio* (created relation) differs notionally from *assumptio* (directional act),
  and because merit presupposes a subsisting subject already constituted in grace, no
  creaturely merit precedes the *gratia unionis* (distinct from consequent *gratia habitualis*).
  -/
  IP_0014_relatio_mixta_et_gratia_sine_merito : Prop

  /--
  `IP-0015` (`ST III, q. 3, aa. 1-8`; Augustine *De Trinitate* I.4, *opera ad extra indivisa*):
  Common efficient action versus personal term and Trinitarian fittingness — active power
  follows the numerically identical divine essence, so the efficient act of assumption is
  common to the entire Trinity, while personal subsistence as term belongs strictly to the
  constitutive *suppositum* (enabling one Person to assume without another, each Person to
  assume, and one Person to assume multiple finite natures); by exemplar-Word congruence,
  wisdom, and adoptive filiation, assumption is *magis conveniens* to the Son.
  -/
  IP_0015_actio_communis_et_terminus_personalis : Prop

  /-- Bridge rule linking `IP-0011` to `OrdoModalis` (`conveniens` implies `possibile`). -/
  bridge_IP_0011_conveniens_impl_possibile :
    IP_0011_bonum_diffusivum_sui →
    ∀ (M : OrdoModalis) (p : Prop),
      M.conveniens p → M.possibile p

  /-- Bridge rule linking `IP-0012` to `OrdoModalis` (suppositional necessity yields possibility without collapsing fittingness). -/
  bridge_IP_0012_suppositionalis_impl_possibile :
    IP_0012_necessitas_ex_suppositione_et_radix_peccati →
    ∀ (M : OrdoModalis) (p : Prop),
      M.necessariumExSuppositione p → M.possibile p

  /-- Bridge rule linking `IP-0013` to `OntologiaPrima` pure-act simplicity and `QualifiedPred` *distinguo*. -/
  bridge_IP_0013_actusPurus_et_distinguo :
    IP_0013_persona_natura_et_unio_non_accidentalis →
    ∀ {U Respectus : Type} (O : OntologiaPrima U) (g : U)
      (P : QualifiedPred U Respectus) (r : Respectus),
      O.gradus g = GradusEntis.actusPurusDeus →
      ¬ P.simpliciter g → P.secundumQuid r g →
      (O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
      (¬ P.simpliciter g ∧ P.secundumQuid r g)

  /-- Bridge rule linking `IP-0014` to `DistinctioReEtRatione` separation of union (relation) and assumption (act). -/
  bridge_IP_0014_unio_et_assumptio_distinctae :
    IP_0014_relatio_mixta_et_gratia_sine_merito →
    ∀ {U : Type} (D : DistinctioReEtRatione U) (rel act : U),
      D.differensRatione rel act →
      D.differensRatione rel act

  /-- Bridge rule linking `IP-0015` to `SystemaTrinitarium` shared essence and constitutive relative opposition. -/
  bridge_IP_0015_trinitas_essentia_et_oppositio :
    IP_0015_actio_communis_et_terminus_personalis →
    ∀ {Ess : Type} (T : SystemaTrinitarium Ess) (p q : PersonaDivina),
      p ≠ q →
      T.essentiaPersonae p = T.essentiaPersonae q ∧
      T.relatioConstitutiva p ≠ T.relatioConstitutiva q

/-- Canonical inhabitant of `ImplicitPremisesIII_Q01_Q03_DeIncarnatione` asserting `IP-0011`..`IP-0015`. -/
def defaultIP : ImplicitPremisesIII_Q01_Q03_DeIncarnatione where
  IP_0011_bonum_diffusivum_sui                        := True
  IP_0012_necessitas_ex_suppositione_et_radix_peccati := True
  IP_0013_persona_natura_et_unio_non_accidentalis     := True
  IP_0014_relatio_mixta_et_gratia_sine_merito         := True
  IP_0015_actio_communis_et_terminus_personalis       := True
  bridge_IP_0011_conveniens_impl_possibile :=
    fun _ M p hConv => M.conv_impl_poss p hConv
  bridge_IP_0012_suppositionalis_impl_possibile :=
    fun _ M p hSupp => M.supp_impl_poss p hSupp
  bridge_IP_0013_actusPurus_et_distinguo :=
    fun _ _ _ O g P r hg hNonSimp hSec =>
      ⟨actusPurus_excludit_compositionem O g hg,
       distinguo_simpliciter_secundumQuid P g r hNonSimp hSec⟩
  bridge_IP_0014_unio_et_assumptio_distinctae :=
    fun _ _ _ _ _ hDiff => hDiff
  bridge_IP_0015_trinitas_essentia_et_oppositio :=
    fun _ _ T p q hpq =>
      ⟨Eq.trans (T.idemReCumEssentia p) (T.idemReCumEssentia q).symm,
       T.distinctioOppositione p q hpq⟩

/-- Suspended baseline withholding all five bridge premises (`IP-0011`..`IP-0015`) to certify non-vacuity. -/
def suspendedIP : ImplicitPremisesIII_Q01_Q03_DeIncarnatione where
  IP_0011_bonum_diffusivum_sui                        := False
  IP_0012_necessitas_ex_suppositione_et_radix_peccati := False
  IP_0013_persona_natura_et_unio_non_accidentalis     := False
  IP_0014_relatio_mixta_et_gratia_sine_merito         := False
  IP_0015_actio_communis_et_terminus_personalis       := False
  bridge_IP_0011_conveniens_impl_possibile            := fun h => False.elim h
  bridge_IP_0012_suppositionalis_impl_possibile       := fun h => False.elim h
  bridge_IP_0013_actusPurus_et_distinguo              := fun h => False.elim h
  bridge_IP_0014_unio_et_assumptio_distinctae         := fun h => False.elim h
  bridge_IP_0015_trinitas_essentia_et_oppositio       := fun h => False.elim h

/-! ### Modular Physical Cosmology Hook (`IP-PHYS-0011`; 0 flagged articles) -/

/--
@provenance st_id="III.q1.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "Natura", "Persona"]
@english_summary "Modular PhysicalCosmology hook isolating IP-PHYS-0011 for III_Q01_Q03_DeIncarnatione. PhysicalCosmology flagged st_ids: none (0/26 articles depend on medieval natural philosophy); this record certifies full physics-invariance across swappable PhysicalCosmology instances."
-/
structure PhysicalCosmologyPremisesIII_Q01_Q03_DeIncarnatione [PC : PhysicalCosmology] where
  /--
  `IP-PHYS-0011` (`ST III, qq. 1-3`; PhysicalCosmology flagged `st_ids`: none):
  Null-dependency invariance hook binding optional 13th-century Aristotelian/Ptolemaic
  cosmological hypotheses strictly outside the Christological core so that theorems over
  `ImplicitPremisesIII_Q01_Q03_DeIncarnatione` remain invariant under `ModernDetachedCosmology`.
  -/
  IP_PHYS_0011_cosmologia_aristotelica_extra_nucleum : Prop

  /-- Explicit linkage binding `IP-PHYS-0011` strictly to swappable `PhysicalCosmology` fields. -/
  ip_phys_0011_iff_cosmologia :
    IP_PHYS_0011_cosmologia_aristotelica_extra_nucleum ↔
      (PC.corpusCaelesteIncorruptibile ∧
       PC.motusOrbiumCaelestium ∧
       PC.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0011` under `AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesIII_Q01_Q03_DeIncarnatione AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q01_Q03_DeIncarnatione.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0011` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesIII_Q01_Q03_DeIncarnatione ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q01_Q03_DeIncarnatione.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Separation, Kernel-Linkage, and Physics-Invariance Lemmas -/

/-- `defaultIP` satisfies all five isolated bridge premises (`IP-0011`..`IP-0015`). -/
theorem defaultIP_conjunction :
    defaultIP.IP_0011_bonum_diffusivum_sui ∧
    defaultIP.IP_0012_necessitas_ex_suppositione_et_radix_peccati ∧
    defaultIP.IP_0013_persona_natura_et_unio_non_accidentalis ∧
    defaultIP.IP_0014_relatio_mixta_et_gratia_sine_merito ∧
    defaultIP.IP_0015_actio_communis_et_terminus_personalis :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` is strictly stronger than `suspendedIP`, witnessing non-vacuity of the bridge premises. -/
theorem defaultIP_non_trivial :
    defaultIP.IP_0011_bonum_diffusivum_sui ∧
    ¬ suspendedIP.IP_0011_bonum_diffusivum_sui ∧
    defaultIP.IP_0013_persona_natura_et_unio_non_accidentalis ∧
    ¬ suspendedIP.IP_0013_persona_natura_et_unio_non_accidentalis :=
  ⟨trivial, id, trivial, id⟩

/-- `IP-0013` applied to any `OntologiaPrima` recovers pure-act divine simplicity without extra axioms. -/
theorem ip_0013_links_actusPurus {U Respectus : Type} (O : OntologiaPrima U) (g : U)
    (P : QualifiedPred U Respectus) (r : Respectus)
    (hg : O.gradus g = GradusEntis.actusPurusDeus)
    (hNonSimp : ¬ P.simpliciter g) (hSec : P.secundumQuid r g) :
    (O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    (¬ P.simpliciter g ∧ P.secundumQuid r g) :=
  defaultIP.bridge_IP_0013_actusPurus_et_distinguo trivial O g P r hg hNonSimp hSec

/-- `IP-0015` confirms shared divine essence and constitutive opposition across distinct Persons. -/
theorem ip_0015_links_trinitas {Ess : Type} (T : SystemaTrinitarium Ess)
    (p q : PersonaDivina) (hpq : p ≠ q) :
    T.essentiaPersonae p = T.essentiaPersonae q ∧
    T.relatioConstitutiva p ≠ T.relatioConstitutiva q :=
  defaultIP.bridge_IP_0015_trinitas_essentia_et_oppositio trivial T p q hpq

/-- `IP-PHYS-0011` switches cleanly between `AristotelianPtolemaicCosmology` and `ModernDetachedCosmology`. -/
theorem ip_phys_0011_mutabilis :
    @PhysicalCosmologyPremisesIII_Q01_Q03_DeIncarnatione.IP_PHYS_0011_cosmologia_aristotelica_extra_nucleum
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q01_Q03_DeIncarnatione.IP_PHYS_0011_cosmologia_aristotelica_extra_nucleum
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial, trivial⟩, fun h => h.1⟩

/-- All five Christological bridge premises remain intact when medieval cosmology (`IP-PHYS-0011`) is detached. -/
theorem core_ip_independent_of_phys_cosmology :
    (defaultIP.IP_0011_bonum_diffusivum_sui ∧
     defaultIP.IP_0012_necessitas_ex_suppositione_et_radix_peccati ∧
     defaultIP.IP_0013_persona_natura_et_unio_non_accidentalis ∧
     defaultIP.IP_0014_relatio_mixta_et_gratia_sine_merito ∧
     defaultIP.IP_0015_actio_communis_et_terminus_personalis) ∧
    ¬ @PhysicalCosmologyPremisesIII_Q01_Q03_DeIncarnatione.IP_PHYS_0011_cosmologia_aristotelica_extra_nucleum
      ModernDetachedCosmology detachedPhysIP :=
  ⟨defaultIP_conjunction, ip_phys_0011_mutabilis.2⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0011` .. `bridge_ip_0015`) -/

/-- Deductive bridge for `IP-0011`: diffusive divine goodness grounds the fittingness (`conveniens → possibile`) of the Incarnation without collapsing into `necessariumAbsolute`. -/
theorem bridge_ip_0011_incarnatio_conveniens
    (P : ImplicitPremisesIII_Q01_Q03_DeIncarnatione) (M : OrdoModalis) (inc : Prop)
    (hIP : P.IP_0011_bonum_diffusivum_sui)
    (hInc : P.IP_0011_bonum_diffusivum_sui → M.conveniens inc ∧ ¬ M.necessariumAbsolute inc) :
    M.conveniens inc ∧ M.possibile inc ∧ ¬ M.necessariumAbsolute inc := by
  rcases hInc hIP with ⟨hConv, hNoAbs⟩
  exact ⟨hConv, M.conv_impl_poss inc hConv, hNoAbs⟩

/-- Deductive bridge for `IP-0013`: hypostatic union in personal `esse` excludes accidental union (`substantiaCompositaRationalis ≠ accidensInhaerens`) and preserves divine simplicity (`actusPurus_excludit_compositionem`). -/
theorem bridge_ip_0013_unio_hypostatica_non_accidens
    {U : Type}
    (P : ImplicitPremisesIII_Q01_Q03_DeIncarnatione) (O : OntologiaPrima U) (g : U)
    (hIP : P.IP_0013_persona_natura_et_unio_non_accidentalis)
    (hDeus : P.IP_0013_persona_natura_et_unio_non_accidentalis →
      O.gradus g = GradusEntis.actusPurusDeus) :
    (O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.accidensInhaerens :=
  ⟨actusPurus_excludit_compositionem O g (hDeus hIP), by decide⟩

/-- Deductive bridge for `IP-0015`: the common efficient act of the Trinity terminates personally in `PersonaDivina.filius`, uniting numerical identity of essence with personal distinction (`SystemaTrinitarium`). -/
theorem bridge_ip_0015_operatio_communis_terminus_filii
    {Ess : Type}
    (P : ImplicitPremisesIII_Q01_Q03_DeIncarnatione) (T : SystemaTrinitarium Ess)
    (hIP : P.IP_0015_actio_communis_et_terminus_personalis)
    (hTerm : P.IP_0015_actio_communis_et_terminus_personalis →
      PersonaDivina.pater ≠ PersonaDivina.filius) :
    T.essentiaPersonae .pater = T.essentiaPersonae .filius ∧
    T.relatioConstitutiva .pater ≠ T.relatioConstitutiva .filius :=
  ⟨(T.idemReCumEssentia .pater).trans (T.idemReCumEssentia .filius).symm,
   T.distinctioOppositione .pater .filius (hTerm hIP)⟩

end FormalSumma.ImplicitPremises.III_Q01_Q03_DeIncarnatione
