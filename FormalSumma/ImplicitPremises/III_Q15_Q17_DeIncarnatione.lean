import FormalSumma.Kernel.Lexicon
import FormalSumma.Kernel.Distinctions
import FormalSumma.Kernel.Metaphysics
import FormalSumma.Kernel.Modality
import FormalSumma.Kernel.PhysicalCosmology

/-!
@provenance st_id="III.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Esse", "Virtus", "Ratio", "Accidens", "PerAccidens", "Motus", "Gratia", "Vitium", "Beatitudo", "Viator", "Natura", "Suppositum", "Persona", "Possibile", "Hypostasis", "SecundumQuid", "Substantia", "QuoIntelligitur", "Simpliciter", "PerSe", "SecundumSe", "Ens", "CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Explicit isolation of five unstated Scholastic, Aristotelian, and Patristic bridge assumptions (IP-0151, IP-0152, IP-0161, IP-0162, IP-0171) and the modular PhysicalCosmology hook (IP-PHYS-0151; zero flagged articles) for cluster III_Q15_Q17_DeIncarnatione (ST III, qq. 15-17, 24 articles)."
-/

namespace FormalSumma.ImplicitPremises.III_Q15_Q17_DeIncarnatione

open FormalSumma.Kernel

/-! ### Core Scholastic / Aristotelian / Patristic Bridge Premises (`IP-0151` .. `IP-0171`) -/

/--
@provenance st_id="III.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S1_METAPHYSICS
@latin_terms ["Natura", "Gratia", "Virtus", "Vitium", "Ratio", "Suppositum", "Hypostasis", "Persona", "Esse", "Simpliciter", "SecundumQuid", "PerSe", "PerAccidens", "Beatitudo", "Viator"]
@english_summary "Record isolating five unstated Scholastic, Aristotelian, and Patristic bridge premises required across ST III, qq. 15-17 (assumed defects of soul, communicatio idiomatum and reduplication, and unity of Christ in suppositum and esse) as plain Prop fields so inhabitation is directly witnessable without embedding them in Adjudicated theorems."
-/
structure ImplicitPremisesIII_Q15_Q17_DeIncarnatione where
  /--
  `IP-0151` (`ST III, q. 15, aa. 1-3, 9-10`; Council of Chalcedon; John Damascene
  *De Fide Orthodoxa* III.20):
  Soteriological fitness and perfection of grace exclude moral fault and privative
  defects — the Word assumed human penal defects only insofar as they subserve
  satisfaction, confirm real humanity, and exemplify virtue. Hence fullness of grace
  and virtue strictly excludes sin (*culpa*), the *fomes* of sin, privative ignorance,
  and vicious anger, while allowing bodily passibility and reason-governed *propassiones*.
  -/
  IP_0151_assumptio_defectuum_sine_culpa : Prop

  /--
  `IP-0152` (`ST III, q. 15, aa. 4-7, 10`; John Damascene
  *De Fide Orthodoxa* III.15, 19):
  Divine dispensation restraining natural redundancy (*dispensatio non redundantiae*) —
  by connatural order, beatific fruition in the higher intellective part of the soul
  overflows (*redundat*) into the sensitive appetite and body to remove suffering; by
  special divine dispensation during Christ's earthly life, that overflow was withheld,
  allowing Christ to be simultaneously *comprehensor* in his soul and *viator* suffering
  true sensible pain, sorrow, and fear in his lower powers and body.
  -/
  IP_0152_dispensatio_non_redundantiae_beatitudinis : Prop

  /--
  `IP-0161` (`ST III, q. 16, aa. 1-5, 8-9`; Aristotle *Categories* 5 & *Metaphysics* V.7;
  Cyril of Alexandria / Council of Ephesus):
  Supposital concrete predication and abstraction barrier (*communicatio idiomatum*) —
  concrete terms (*Deus*, *homo*, *Christus*) signify the subsisting *suppositum*
  indistinctly, licensing mutual predication of divine and human attributes of the one
  hypostasis of the Word; abstract terms (*divinitas*, *humanitas*) signify the formal
  nature precisely and block cross-predication between the two distinct natures.
  -/
  IP_0161_communicatio_idiomatum_in_concreto : Prop

  /--
  `IP-0162` (`ST III, q. 16, aa. 6-7, 10-12`; Aristotle *Metaphysics* V.15;
  Scholastic *suppositio* and reduplication logic):
  Reduplicative disambiguation and asymmetric becoming (*fieri sine mutatione divina*) —
  the qualifier *secundum quod homo* taken *ratione naturae* restricts predication to
  what follows *per se* from human nature, whereas taken *ratione suppositi* tracks the
  eternal Person; temporal becoming predicated of the immutable Son denotes a real
  relation of assumption on the created human side and only a *relatio rationis* in God.
  -/
  IP_0162_reduplicatio_et_fieri_sine_mutatione : Prop

  /--
  `IP-0171` (`ST III, q. 17, aa. 1-2`; Aristotle *Metaphysics* V.6;
  Thomistic real distinction of *essentia* and *esse*):
  Primacy of the *suppositum* in unqualified unity and personal *esse* — unity
  *simpliciter* and substantial *esse* belong properly and *per se* to the subsisting
  *suppositum* (not to abstract nature or to an added nature); therefore two distinct
  natures united in one hypostasis yield one Christ *simpliciter* and one personal
  substantial *esse*, with any *esse* linked to the human nature being *secundum quid*.
  -/
  IP_0171_unitas_et_esse_pertinent_ad_suppositum : Prop

/-- Canonical active inhabitant of `ImplicitPremisesIII_Q15_Q17_DeIncarnatione`
witnessing inhabitation across `IP-0151`..`IP-0171`. -/
def defaultIP : ImplicitPremisesIII_Q15_Q17_DeIncarnatione where
  IP_0151_assumptio_defectuum_sine_culpa           := True
  IP_0152_dispensatio_non_redundantiae_beatitudinis := True
  IP_0161_communicatio_idiomatum_in_concreto      := True
  IP_0162_reduplicatio_et_fieri_sine_mutatione     := True
  IP_0171_unitas_et_esse_pertinent_ad_suppositum   := True

/-- Suspended baseline withholding all five bridge premises (`IP-0151`..`IP-0171`)
to certify explicit separation from Adjudicated theorems. -/
def suspendedIP : ImplicitPremisesIII_Q15_Q17_DeIncarnatione where
  IP_0151_assumptio_defectuum_sine_culpa           := False
  IP_0152_dispensatio_non_redundantiae_beatitudinis := False
  IP_0161_communicatio_idiomatum_in_concreto      := False
  IP_0162_reduplicatio_et_fieri_sine_mutatione     := False
  IP_0171_unitas_et_esse_pertinent_ad_suppositum   := False

/-! ### Modular `PhysicalCosmology` Hook (`IP-PHYS-0151`; 0 Flagged Articles) -/

/--
@provenance st_id="III.q15.a1" locus="respondeo" authorship=AUTHENTIC_ST register=S5_EXEGETICAL_HISTORICAL
@latin_terms ["CorpusCaeleste", "MotusOrbiumCaelestium", "ElementumQuattuor", "LocusNaturalis"]
@english_summary "Modular PhysicalCosmology hook for cluster III_Q15_Q17_DeIncarnatione referencing IP-PHYS-0151. PhysicalCosmology flagged st_ids: none (0 articles in ST III, qq. 15-17 depend on 13th-century Aristotelian/Ptolemaic cosmology); this hook certifies invariance under ModernDetachedCosmology."
-/
structure PhysicalCosmologyPremisesIII_Q15_Q17_DeIncarnatione [PC : PhysicalCosmology] where
  /--
  `IP-PHYS-0151` (`ST III, qq. 15-17`; PhysicalCosmology flagged st_ids: none):
  No article in `III_Q15_Q17_DeIncarnatione` relies on 13th-century celestial or
  four-element physical hypotheses; this optional hook binds explicitly to the
  swappable `PhysicalCosmology` bundle so downstream proofs can verify detachment
  under `ModernDetachedCosmology`.
  -/
  IP_PHYS_0151_cosmologia_hook_inactiva : Prop

  /-- Explicit linkage binding `IP-PHYS-0151` to `PhysicalCosmology` fields. -/
  ip_phys_0151_iff_cosmologia :
    IP_PHYS_0151_cosmologia_hook_inactiva ↔
      (PC.corpusCaelesteIncorruptibile ∧
       PC.motusOrbiumCaelestium ∧
       PC.elementaQuattuorLocusNat)

/-- Historical 13th-century instantiation of `IP-PHYS-0151` under
`AristotelianPtolemaicCosmology`. -/
def historicalPhysIP :
    @PhysicalCosmologyPremisesIII_Q15_Q17_DeIncarnatione AristotelianPtolemaicCosmology :=
  @PhysicalCosmologyPremisesIII_Q15_Q17_DeIncarnatione.mk AristotelianPtolemaicCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium AristotelianPtolemaicCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat AristotelianPtolemaicCosmology)
    Iff.rfl

/-- Detached modern baseline of `IP-PHYS-0151` under `ModernDetachedCosmology`. -/
def detachedPhysIP :
    @PhysicalCosmologyPremisesIII_Q15_Q17_DeIncarnatione ModernDetachedCosmology :=
  @PhysicalCosmologyPremisesIII_Q15_Q17_DeIncarnatione.mk ModernDetachedCosmology
    (@PhysicalCosmology.corpusCaelesteIncorruptibile ModernDetachedCosmology ∧
     @PhysicalCosmology.motusOrbiumCaelestium ModernDetachedCosmology ∧
     @PhysicalCosmology.elementaQuattuorLocusNat ModernDetachedCosmology)
    Iff.rfl

/-! ### Inhabitation, Separation, and Physics-Detachment Witnesses -/

/-- `defaultIP` activates all five isolated bridge premises (`IP-0151`..`IP-0171`). -/
theorem defaultIP_conjunction :
    defaultIP.IP_0151_assumptio_defectuum_sine_culpa ∧
    defaultIP.IP_0152_dispensatio_non_redundantiae_beatitudinis ∧
    defaultIP.IP_0161_communicatio_idiomatum_in_concreto ∧
    defaultIP.IP_0162_reduplicatio_et_fieri_sine_mutatione ∧
    defaultIP.IP_0171_unitas_et_esse_pertinent_ad_suppositum :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

/-- `defaultIP` and `suspendedIP` are non-trivially distinct. -/
theorem defaultIP_ne_suspendedIP :
    defaultIP.IP_0151_assumptio_defectuum_sine_culpa ∧
    ¬ suspendedIP.IP_0151_assumptio_defectuum_sine_culpa :=
  ⟨trivial, id⟩

/-- `IP-PHYS-0151` holds under `AristotelianPtolemaicCosmology` and fails under
`ModernDetachedCosmology`, confirming clean isolation from core Christological premises. -/
theorem ip_phys_0151_cosmologia_discriminat :
    @PhysicalCosmologyPremisesIII_Q15_Q17_DeIncarnatione.IP_PHYS_0151_cosmologia_hook_inactiva
      AristotelianPtolemaicCosmology historicalPhysIP ∧
    ¬ @PhysicalCosmologyPremisesIII_Q15_Q17_DeIncarnatione.IP_PHYS_0151_cosmologia_hook_inactiva
      ModernDetachedCosmology detachedPhysIP :=
  ⟨⟨trivial, trivial, trivial⟩, fun h => h.1⟩

/-! ### Deductive Kernel Bridge Theorems (`bridge_ip_0151` .. `bridge_ip_0171`) -/

/-- Deductive bridge for `IP-0151`: voluntary assumption of sinless passibility holds by `conveniens → possibile` and separates `perSe` satisfaction from `perAccidens` defect. -/
theorem bridge_ip_0151_passibilitas_sine_peccato_modalis
    (P : ImplicitPremisesIII_Q15_Q17_DeIncarnatione) (M : OrdoModalis) (m : CausalitasModus) (pas : Prop)
    (hIP : P.IP_0151_assumptio_defectuum_sine_culpa)
    (hPas : P.IP_0151_assumptio_defectuum_sine_culpa →
      M.conveniens pas ∧ m = CausalitasModus.perSe) :
    M.possibile pas ∧ m ≠ CausalitasModus.perAccidens := by
  rcases hPas hIP with ⟨hConv, hm⟩
  rw [hm]
  exact ⟨M.conv_impl_poss pas hConv, by decide⟩

/-- Deductive bridge for `IP-0161`: *communicatio idiomatum* in the concrete vs. abstract nature obeys `distinguo_simpliciter_secundumQuid`. -/
theorem bridge_ip_0161_communicatio_idiomatum_distinguo
    {α Respectus : Type}
    (P : ImplicitPremisesIII_Q15_Q17_DeIncarnatione) (Q : QualifiedPred α Respectus) (x : α) (r : Respectus)
    (hIP : P.IP_0161_communicatio_idiomatum_in_concreto)
    (hCom : P.IP_0161_communicatio_idiomatum_in_concreto →
      ¬ Q.simpliciter x ∧ Q.secundumQuid r x) :
    ¬ Q.simpliciter x ∧ Q.secundumQuid r x := by
  rcases hCom hIP with ⟨hNS, hSec⟩
  exact distinguo_simpliciter_secundumQuid Q x r hNS hSec

/-- Deductive bridge for `IP-0171`: unity of personal `esse` in the Word preserves divine simplicity (`actusPurus_excludit_compositionem`) and rejects accidental union (`substantiaCompositaRationalis ≠ accidensInhaerens`). -/
theorem bridge_ip_0171_unum_esse_personale_non_accidens
    {U : Type}
    (P : ImplicitPremisesIII_Q15_Q17_DeIncarnatione) (O : OntologiaPrima U) (g : U)
    (hIP : P.IP_0171_unitas_et_esse_pertinent_ad_suppositum)
    (hUn : P.IP_0171_unitas_et_esse_pertinent_ad_suppositum →
      O.gradus g = GradusEntis.actusPurusDeus) :
    (O.esseIdemCumEssentia g ∧ ¬ O.habetPotentiamPass g ∧ ¬ O.materiaPrima g) ∧
    GradusEntis.substantiaCompositaRationalis ≠ GradusEntis.accidensInhaerens :=
  ⟨actusPurus_excludit_compositionem O g (hUn hIP), by decide⟩

end FormalSumma.ImplicitPremises.III_Q15_Q17_DeIncarnatione
